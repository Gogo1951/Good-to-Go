local _, ns = ...
local L = ns.L
local MAX_STUCK_STEPS = ns.RESTOCK_MAX_STUCK_STEPS

--[[
    Restocker-Guild-Bank -- Take reaches the guild bank too, on a client that
    has one (ns.HAS_GUILD_BANK, Features/Core.lua). The same Take switch as the
    own bank: no column or switch of its own. At the guild bank, every item on
    the list with Take on is topped up to its Keep amount from the tabs this
    character may withdraw from. Nothing is ever put in the guild bank: Store
    stays the own bank's alone.

    One move per tick, paced like the own bank's run (Restocker-Bank-Visit.lua)
    but slower, since the guild bank answers more slowly. A move that doesn't
    land (a withdrawal limit, full bags, a slot another guild member took) is
    tried again each tick, and the run stops once MAX_STUCK_STEPS ticks pass
    without the shortfall changing. However a run that took something ends, the
    bags are tidied after it (Restocker-Bank-Tidy.lua). Shift held as the guild
    bank opens skips the visit.
]]

local GUILD_BANKER = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.GuildBanker

-- Tab contents arrive after the open (QueryGuildBankTab), so a run may not finish this soon.
local SETTLE_DELAY = 1.5
local MIN_INTERVAL = 0.5

ns.guildBankIsOpen = false

local run = nil
local updateFrame = CreateFrame("Frame")
updateFrame:Hide()

--------------------------------------------------------------------------------
-- Reading the Guild Bank
--------------------------------------------------------------------------------

-- With the Ammo Check's held ammo left in the bank (Restocker-Ammo-Check.lua); this run only takes.
local function CurrentList()
	local settings = ns.restockSettings
	return settings and ns.RestockBankWorkList(settings.lists[settings.currentList])
end

local function BagCount(itemID)
	return C_Item.GetItemCount(itemID, false, false) or 0
end

-- A tab this character can see and still take an item from today; -1 is no limit.
local function CanWithdrawFrom(tab)
	local _, _, isViewable, _, numWithdrawals, remainingWithdrawals = GetGuildBankTabInfo(tab)
	if not isViewable or numWithdrawals == 0 then
		return false
	end
	return remainingWithdrawals == nil or remainingWithdrawals ~= 0
end

local function SlotItemID(tab, slot)
	local link = GetGuildBankItemLink(tab, slot)
	return link and C_Item.GetItemInfoInstant(link)
end

--[[
    The first unlocked guild slot holding itemID on a tab this character may take
    from, and whether any slot holding it is still locked (a move of ours not yet
    settled, so the caller waits a tick).
]]
local function FindSlot(itemID)
	local anyLocked = false
	for tab = 1, GetNumGuildBankTabs() do
		if CanWithdrawFrom(tab) then
			for slot = 1, MAX_GUILDBANK_SLOTS_PER_TAB or 98 do
				local _, count, locked = GetGuildBankItemInfo(tab, slot)
				if count and count > 0 and SlotItemID(tab, slot) == itemID then
					if locked then
						anyLocked = true
					else
						return tab, slot, count, anyLocked
					end
				end
			end
		end
	end
	return nil, nil, nil, anyLocked
end

-- What Take still wants in the bags, across the list: the watchdog's measure of progress.
local function Shortfall(list)
	local total = 0
	for itemID, eachItem in pairs(list) do
		if eachItem.restockFromBank then
			local short = (run.amounts[itemID] or eachItem.amount or 0) - BagCount(itemID)
			if short > 0 then
				total = total + short
			end
		end
	end
	return total
end

--------------------------------------------------------------------------------
-- Moving Items
--------------------------------------------------------------------------------

-- Drops a split stack on the cursor into the first free bag slot that takes it; false, and the cursor cleared, when none does.
local function PutCursorInBags(itemID)
	local itemInfo = ns.GetItemData(itemID)
	for _, bag in ipairs(ns.restockPlayerBags) do
		if bag:CanAcceptItem(itemInfo) then
			bag:PutCursorItem()
			if not CursorHasItem() then
				return true
			end
		end
	end
	ClearCursor()
	return false
end

--[[
    Issues at most one move: the first item on the list that Take wants more of
    and the guild bank holds. A whole stack that fits the shortfall goes
    straight to the bags; a bigger one is split. Returns "moved", "wait" (a slot
    of ours still locked) or "none".
]]
local function TakeOne(list)
	local waiting = false
	for itemID, eachItem in pairs(list) do
		if eachItem.restockFromBank then
			run.amounts[itemID] = run.amounts[itemID] or eachItem.amount or 0
			local short = run.amounts[itemID] - BagCount(itemID)
			if short > 0 then
				local tab, slot, count, locked = FindSlot(itemID)
				waiting = waiting or locked
				if tab then
					if run.before[itemID] == nil then
						run.before[itemID] = BagCount(itemID)
					end
					if count <= short then
						AutoStoreGuildBankItem(tab, slot)
					else
						SplitGuildBankItem(tab, slot, short)
						if not PutCursorInBags(itemID) then
							return "none"
						end
					end
					return "moved"
				end
			end
		end
	end
	return waiting and "wait" or "none"
end

--------------------------------------------------------------------------------
-- The Run
--------------------------------------------------------------------------------

-- One line per item the visit took; nothing when it took nothing.
local function ReportTaken()
	for itemID, before in pairs(run.before) do
		local taken = BagCount(itemID) - before
		if taken > 0 then
			local item = string.format(L["RESTOCKER_STUCK_ITEM_FORMAT"], ns.GetItemHyperlink(itemID), taken)
			ns:PrintMessage(string.format(L["RESTOCKER_GUILD_BANK_TOOK"], item))
		end
	end
end

local function Finish(report)
	updateFrame:Hide()
	if run and report then
		ReportTaken()
		-- A split lands in a free slot, so what was taken still needs stacking.
		if next(run.before) ~= nil then
			ns.StartRestockBagTidy(CurrentList())
		end
	end
	run = nil
end

local function Step()
	local list = CurrentList()
	if not list or next(list) == nil then
		Finish(true)
		return
	end
	-- The player's own drag, or a split that hasn't landed: never act across a held item.
	if CursorHasItem() then
		run.stuckSteps = run.stuckSteps + 1
		if run.stuckSteps >= MAX_STUCK_STEPS then
			Finish(true)
		end
		return
	end

	local shortfall = Shortfall(list)
	if shortfall == run.lastShortfall then
		run.stuckSteps = run.stuckSteps + 1
	else
		run.stuckSteps = 0
	end
	run.lastShortfall = shortfall
	if run.stuckSteps >= MAX_STUCK_STEPS then
		Finish(true)
		return
	end

	local result = TakeOne(list)
	if result == "none" and GetTime() - run.startedAt >= SETTLE_DELAY then
		Finish(true)
	end
end

local elapsedSinceStep = 0

updateFrame:SetScript("OnUpdate", function(_, elapsed)
	if not ns.guildBankIsOpen or not run then
		Finish(false)
		return
	end
	elapsedSinceStep = elapsedSinceStep + elapsed
	if elapsedSinceStep < run.interval then
		return
	end
	elapsedSinceStep = 0
	Step()
end)

local function StartRun()
	local list = CurrentList()
	if not list or next(list) == nil then
		return
	end
	-- Asks the server for every tab's contents; they arrive while the run settles.
	for tab = 1, GetNumGuildBankTabs() do
		QueryGuildBankTab(tab)
	end
	local _, _, pingHome, pingWorld = GetNetStats()
	run = {
		startedAt = GetTime(),
		interval = math.max(MIN_INTERVAL, math.max(pingHome, pingWorld) * 3 / 1000),
		amounts = {},
		before = {},
		stuckSteps = 0,
		lastShortfall = nil,
	}
	elapsedSinceStep = 0
	ns.StopRestockBagTidy()
	updateFrame:Show()
end

--------------------------------------------------------------------------------
-- The Guild Bank Window
--------------------------------------------------------------------------------

function ns.OnRestockerInteractionShow(interactionType)
	if not GUILD_BANKER or interactionType ~= GUILD_BANKER then
		return
	end
	ns.guildBankIsOpen = true
	if IsShiftKeyDown() then
		return
	end
	StartRun()
end

-- Closing ends the visit: whatever it took so far is reported.
function ns.OnRestockerInteractionHide(interactionType)
	if not GUILD_BANKER or interactionType ~= GUILD_BANKER then
		return
	end
	ns.guildBankIsOpen = false
	Finish(true)
end

-- The run in progress, or nil, for Diagnostics' Restocker Context. Read-only.
function ns.RestockGuildBankRun()
	return run
end

-- The Restocker switched off mid-visit: no hide event will reach the switched-off handlers.
function ns.EndRestockGuildBankVisit()
	ns.guildBankIsOpen = false
	Finish(false)
end
