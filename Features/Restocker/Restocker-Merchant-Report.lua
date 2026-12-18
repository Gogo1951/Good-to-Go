local _, ns = ...
local L = ns.L
local COPPER_PER_GOLD = ns.COPPER_PER_GOLD

--[[
    What a merchant run prints, and the wait for its buys to land before it
    does. Restocker-Merchant.lua sends the run and hands it over through
    ns.AwaitMerchantRun.
]]

--[[
    The line a merchant run prints when gold turned a chunk away. money is the
    purse before the run. When the Gold Reserve is on and the purse started at
    or below it, the line says buying waits on the reserve, naming it, so a
    player who forgot setting it knows why the vendor was skipped; a purse above
    the reserve that simply ran short gets the plain line. The Restocker panel's
    Example draws it too.
]]
function ns.BuildOutOfGoldLine(settings, money)
	if settings.goldReserve and (money or 0) <= (settings.goldReserveAmount or 0) * COPPER_PER_GOLD then
		local reserve = ns.ChatMoney(settings.goldReserveAmount * COPPER_PER_GOLD)
		return string.format(L["RESTOCKER_OUT_OF_GOLD_RESERVE"], reserve)
	end
	return L["RESTOCKER_OUT_OF_GOLD"]
end

--[[
    One line: the counts, then what arrived and its cost. "1 restocking order
    filled. Purchased [Item] x10 for 9s 30c." Each order lists the units that
    reached the bags, not the units sent. Shared with the Restocker page's Example.
]]
function ns.BuildRestockSummaryLine(ordersFilled, ordersPartlyFilled, purchased, cost)
	local sentences = {}
	if ordersFilled == 1 then
		sentences[#sentences + 1] = L["RESTOCKER_RESTOCKED_ONE"]
	elseif ordersFilled > 1 then
		sentences[#sentences + 1] = string.format(L["RESTOCKER_RESTOCKED_MANY"], ordersFilled)
	end
	if ordersPartlyFilled == 1 then
		sentences[#sentences + 1] = L["RESTOCKER_RESTOCKED_PARTIAL_ONE"]
	elseif ordersPartlyFilled > 1 then
		sentences[#sentences + 1] = string.format(L["RESTOCKER_RESTOCKED_PARTIAL_MANY"], ordersPartlyFilled)
	end
	if #purchased > 0 then
		local items = ns.JoinNames(purchased)
		sentences[#sentences + 1] = string.format(L["RESTOCKER_PURCHASED"], items, ns.ChatMoney(cost))
	end
	local line = sentences[1]
	for i = 2, #sentences do
		line = string.format(L["RESTOCKER_SUMMARY_FORMAT"], line, sentences[i])
	end
	return line
end

function ns.RestockPurchasedItemText(order, units)
	local itemInfo = ns.GetItemData(order.itemID)
	local link = itemInfo and itemInfo.itemLink or string.format(L["LOADING_ITEM"], order.itemID)
	return string.format(L["RESTOCKER_PURCHASED_ITEM"], link, units)
end

--------------------------------------------------------------------------------
-- Waiting For The Buys
--------------------------------------------------------------------------------

--[[
    The server answers a run's buys after the run has been sent, and may turn
    some away (a limited slot emptied by someone else, a stack refused), so the
    summary waits for the bags: each BAG_UPDATE_DELAYED checks whether every
    order's buys have arrived, and BUY_SETTLE_TIMEOUT seconds report whatever
    has, which is what catches a buy that never comes.
]]
local BUY_SETTLE_TIMEOUT = 3

local pendingRun

local function OrderDelivered(order)
	return math.max(0, (C_Item.GetItemCount(order.itemID, false, false) or 0) - order.startCount)
end

-- What was sent is priced per unit, so a buy the server turned away is not counted as spent.
local function DeliveredCost(order, units)
	return math.floor(order.spent * units / order.bought + 0.5)
end

local function AllBuysLanded(run)
	for _, order in pairs(run.orders) do
		if order.bought > 0 and OrderDelivered(order) < order.bought then
			return false
		end
	end
	return true
end

local function ReportRun(run)
	if pendingRun == run then
		pendingRun = nil
	end

	--[[
	    Each order counts once, however many slots it bought from. The > 0 test
	    matters for a zero-amount order, which both the crafting-reagent path and a
	    fully stocked Extra row can create: nothing arriving must never read as an
	    order filled. An Extra row that did clear a slot passes on the same test,
	    since anything at all covers a zero target.
	]]
	local ordersFilled = 0
	local ordersPartlyFilled = 0
	local delivered = {}
	for _, order in pairs(run.orders) do
		local units = order.bought > 0 and math.min(OrderDelivered(order), order.bought) or 0
		if units > 0 then
			if OrderDelivered(order) >= order.amount then
				ordersFilled = ordersFilled + 1
			else
				ordersPartlyFilled = ordersPartlyFilled + 1
			end
			delivered[#delivered + 1] = { order = order, units = units }
		end
	end

	table.sort(delivered, function(a, b)
		return (a.order.sequence or 0) < (b.order.sequence or 0)
	end)
	local purchased, cost = {}, 0
	for _, entry in ipairs(delivered) do
		purchased[#purchased + 1] = ns.RestockPurchasedItemText(entry.order, entry.units)
		cost = cost + DeliveredCost(entry.order, entry.units)
	end

	--[[
	    Report this run, and nothing more. What is still outstanding is the
	    closing reminder's job (ns.RemindRestockShortfallAfterVisit) and the
	    mini-map's Restocker Report's, so the summary never repeats them.
	]]
	local summary = ns.BuildRestockSummaryLine(ordersFilled, ordersPartlyFilled, purchased, cost)
	if summary then
		ns:PrintMessage(summary)
	end

	-- Silent unless gold actually turned a chunk away, so a vendor that stocks nothing on the list says nothing.
	if run.outOfGold then
		ns:PrintMessage(ns.BuildOutOfGoldLine(run.settings, run.startingMoney))
	end

	if run.outOfSpace then
		ns:PrintMessage(L["RESTOCKER_BAGS_FULL_PARTIAL"])
	end

	for _, callback in ipairs(run.waiters) do
		callback()
	end
end

-- Called on BAG_UPDATE_DELAYED (Restocker-Events.lua): reports the pending run once all its buys are in.
function ns.SettleMerchantBuys()
	if pendingRun and AllBuysLanded(pendingRun) then
		ReportRun(pendingRun)
	end
end

-- Runs callback once the pending run has reported, or now when none is pending.
function ns.AfterMerchantBuysLand(callback)
	if pendingRun then
		pendingRun.waiters[#pendingRun.waiters + 1] = callback
	else
		callback()
	end
end

-- A run still waiting on its buys reports now, so its counts aren't read against the next run's.
function ns.ReportPendingMerchantRun()
	if pendingRun then
		ReportRun(pendingRun)
	end
end

--[[
    A run ns.RestockFromMerchant has just sent waits here for its buys to land,
    and reports at once when it sent none.
]]
function ns.AwaitMerchantRun(run)
	local anySent = false
	for _, order in pairs(run.orders) do
		if order.bought > 0 then
			anySent = true
		end
	end
	if not anySent then
		ReportRun(run)
		return
	end
	pendingRun = run
	C_Timer.After(BUY_SETTLE_TIMEOUT, function()
		if pendingRun == run then
			ReportRun(run)
		end
	end)
end
