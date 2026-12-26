local _, ns = ...

--[[
    Restocker-Bank-Tidy -- merging the partial stacks of maintained items that a
    bank run leaves behind. ns.StepRestockTidy is one merge and the watchdog over
    it; the own bank's run (Restocker-Bank-Visit.lua) steps it over the bags and
    the bank before it ends. The bag tidy at the foot of this file steps it over
    the bags alone, for the visits that end without that: an own bank closed
    mid-run, and the guild bank (Restocker-Guild-Bank.lua).
]]

--------------------------------------------------------------------------------
-- Merging
--------------------------------------------------------------------------------

--[[
    The largest stack an item allows, or nil when it doesn't stack (or isn't cached yet),
    which the tidy phase reads as "leave it alone".
]]
local function MaxStackOf(itemID)
	local info = ns.GetItemData(itemID)
	local maxStack = info and info.itemStackCount
	if maxStack and maxStack > 1 then
		return maxStack
	end
	return nil
end

--[[
    How many PARTIAL stacks of maintained items these inventories hold, used as the tidy's
    progress signal. Every tidy move leaves at least one fewer partial stack behind -- a
    whole-stack merge empties one, a top-off fills one -- so this strictly decreases while
    consolidation is making headway and plateaus when a merge bounces. Counting all stacks
    would miss a top-off, which fills one stack without removing any.
]]
local function CountPartialStacks(inventories)
	local partials = 0
	for _, inventory in ipairs(inventories) do
		for itemID, slots in pairs(inventory.slots) do
			local maxStack = MaxStackOf(itemID)
			if maxStack then
				for _, slot in ipairs(slots) do
					if slot.count < maxStack then
						partials = partials + 1
					end
				end
			end
		end
	end
	return partials
end

--[[
    Merge one pair of partial stacks of a maintained item within one inventory (the player
    bags or the bank, never across), to undo the fragmentation that free-slot-first placement
    and exact splits leave behind -- in the bags 10 + 9 + 1 -> 20, and in the bank the
    5 + 5 + 4 + 2 a run of small pulls carves out of full stacks. Items in `skipped` are left
    alone. Returns the item it tried, or nil when nothing is left to merge.

    The smallest partial stack is the source. A whole-stack merge comes first: pick it all up
    and drop it onto the largest partial that has room for ALL of it, no split involved --
    the reliable manual consolidation move. Only when no stack can take it whole (4 + 2 with
    a stack size of 5) does it top off the largest partial with an exact split, which the
    server can bounce; a bounce is caught by the tidy watchdog, and the cursor is never left
    holding the split.
]]
local function ConsolidateOne(inventory, skipped)
	for itemID, slots in pairs(inventory.slots) do
		local maxStack = not skipped[itemID] and MaxStackOf(itemID)
		if maxStack then
			-- Slots are sorted smallest first (SortSlots), so partials are too.
			local partials = {}
			for _, slot in ipairs(slots) do
				if slot.count < maxStack then
					partials[#partials + 1] = slot
				end
			end

			if #partials >= 2 then
				local source = partials[1]
				for i = #partials, 2, -1 do
					local destination = partials[i]
					if source.count + destination.count <= maxStack then
						ns.RestockerDebug(
							"TRACE_CONSOLIDATE",
							tostring(itemID),
							source.count,
							source.bag,
							source.slot,
							destination.bag,
							destination.slot
						)
						C_Container.PickupContainerItem(source.bag, source.slot)
						C_Container.PickupContainerItem(destination.bag, destination.slot)
						if CursorHasItem() then
							ClearCursor() -- a refused drop must not strand the stack for the next move
						end
						return itemID
					end
				end

				local destination = partials[#partials]
				local room = maxStack - destination.count
				ns.RestockerDebug(
					"TRACE_TOP_OFF",
					tostring(itemID),
					room,
					source.bag,
					source.slot,
					destination.bag,
					destination.slot
				)
				C_Container.SplitContainerItem(source.bag, source.slot, room)
				C_Container.PickupContainerItem(destination.bag, destination.slot)
				if CursorHasItem() then
					ClearCursor() -- a bounced drop must not strand the split for the next move
				end
				return itemID
			end
		end
	end

	return nil
end

-- One tidy's bookkeeping: the last partial count, the merge last tried, and the items given up on, per inventory.
function ns.NewRestockTidy()
	return { partials = math.huge, stuckSteps = 0, skipped = {} }
end

--[[
    One tidy step over freshly scanned inventories, always passed in the same order: at most
    one merge. False once nothing is left to merge. A merge that hasn't landed after
    RESTOCK_MAX_STUCK_STEPS steps gives up on that item in that inventory alone, so one item
    that won't merge never leaves the rest in pieces.
]]
function ns.StepRestockTidy(tidy, inventories)
	local partials = CountPartialStacks(inventories)
	if partials < tidy.partials then
		tidy.stuckSteps = 0
	else
		tidy.stuckSteps = tidy.stuckSteps + 1
		if tidy.triedItem and tidy.stuckSteps >= ns.RESTOCK_MAX_STUCK_STEPS then
			tidy.skipped[tidy.triedInventory][tidy.triedItem] = true
			tidy.stuckSteps = 0
		end
	end
	tidy.partials = partials

	for index, inventory in ipairs(inventories) do
		tidy.skipped[index] = tidy.skipped[index] or {}
		local itemID = ConsolidateOne(inventory, tidy.skipped[index])
		if itemID then
			tidy.triedInventory, tidy.triedItem = index, itemID
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- Bag Tidy
--------------------------------------------------------------------------------

--[[
    What a visit pulled can still be landing as it ends, so the bag tidy may not finish this
    soon after it starts. Paced like the guild bank's run, the slower of the two it follows.
]]
local BAG_TIDY_SETTLE_DELAY = 1.5
local BAG_TIDY_MIN_INTERVAL = 0.5

local bagTidy = nil
local bagTidyFrame = CreateFrame("Frame")
bagTidyFrame:Hide()

function ns.StopRestockBagTidy()
	bagTidy = nil
	bagTidyFrame:Hide()
end

--[[
    A held item is the player's own by now, so it is waited out and never cleared; one of
    ours still locked is waited out too. Either one held for RESTOCK_MAX_STUCK_STEPS steps
    in a row ends the tidy.
]]
local function StepBagTidy()
	if CursorHasItem() or ns.IsRestockBagItemLocked(bagTidy.list) then
		bagTidy.waitedSteps = bagTidy.waitedSteps + 1
		if bagTidy.waitedSteps >= ns.RESTOCK_MAX_STUCK_STEPS then
			ns.StopRestockBagTidy()
		end
		return
	end
	bagTidy.waitedSteps = 0

	local list = bagTidy.list
	local bags = ns.GetRestockItemsInBags(function(itemID)
		return list[itemID] ~= nil
	end)
	if not ns.StepRestockTidy(bagTidy.tidy, { bags }) and GetTime() - bagTidy.startedAt >= BAG_TIDY_SETTLE_DELAY then
		ns.StopRestockBagTidy()
	end
end

bagTidyFrame:SetScript("OnUpdate", function(_, elapsed)
	bagTidy.elapsed = bagTidy.elapsed + elapsed
	if bagTidy.elapsed >= bagTidy.interval then
		bagTidy.elapsed = 0
		StepBagTidy()
	end
end)

--[[
    Merges the list's partial stacks in the bags, with no bank needed. It only ever picks up
    and drops within the bags, so unlike the bank run it is safe at a merchant. A new bank or
    guild bank run stops it, and tidies when it ends in its turn.
]]
function ns.StartRestockBagTidy(list)
	if not list or next(list) == nil then
		return
	end
	local _, _, pingHome, pingWorld = GetNetStats()
	bagTidy = {
		list = list,
		tidy = ns.NewRestockTidy(),
		startedAt = GetTime(),
		interval = math.max(BAG_TIDY_MIN_INTERVAL, math.max(pingHome, pingWorld) * 3 / 1000),
		elapsed = 0,
		waitedSteps = 0,
	}
	bagTidyFrame:Show()
end
