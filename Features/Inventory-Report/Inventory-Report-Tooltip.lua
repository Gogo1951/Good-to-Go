local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

-- The Inventory Report's lines in item tooltips; what it shows and why is in Inventory-Report-Recording.lua.

--[[
    How long after login the tooltips are hooked, in seconds. A tooltip's add-on
    lines appear in the order their hooks were installed, and this block belongs
    under the others', so it goes in after the add-ons that hook at load, at
    login, or a few staged seconds into it have all had their turn. The cost is
    that an item hovered in the first moments of a session shows no report.
    Best effort: an add-on that loads on demand later still lands below.
]]
local TOOLTIP_HOOK_DELAY = 5

-- Leading pad on each row under the header, matching the other add-ons' tooltip blocks (Water Dispenser's).
local ROW_INDENT = " "

--------------------------------------------------------------------------------
-- Report
--------------------------------------------------------------------------------

--[[
    The other characters on this realm, unpacked once per login. They are
    logged out, so nothing in game can change them during this session; a new
    login binds a new record, which rebuilds the list, and the panel's Forget
    drops it (ns.ResetInventoryReportOthers).
]]
local others, othersRecord

-- Drops the unpacked list, so the next tooltip rebuilds it without a character the panel forgot.
function ns.ResetInventoryReportOthers()
	others, othersRecord = nil, nil
end

local function OtherCharacters()
	local record = ns.GetInventoryRecord()
	if others and othersRecord == record then
		return others
	end

	others, othersRecord = {}, record
	local realm = GetRealmName()
	for key, entry in pairs(ns.db.global.inventory) do
		if entry ~= record and entry.realm == realm and entry.name then
			others[#others + 1] = {
				key = key,
				name = entry.name,
				class = entry.class,
				bags = ns.UnpackInventoryCounts(entry.bags),
				bank = entry.bank and ns.UnpackInventoryCounts(entry.bank) or nil,
			}
		end
	end

	-- Alphabetical by name; the key only settles two characters that share one.
	table.sort(others, function(a, b)
		local left, right = a.name:lower(), b.name:lower()
		if left ~= right then
			return left < right
		end
		return a.key < b.key
	end)
	return others
end

-- The Keep amount of this item on the current Restock List, or nil when it is not on it or keeps none.
local function KeepAmount(itemID)
	local settings = ns.restockSettings
	local list = settings and settings.lists and settings.lists[settings.currentList]
	local row = list and list[itemID]
	-- A "Food" or "Water" row's Keep is for its whole kind, not for the item it is keyed by.
	if type(row) == "table" and not row.anyKind and (row.amount or 0) > 0 then
		return row.amount
	end
end

local TEXT_COLOR = GetColor("TEXT")

--[[
    The header line, built once: it says the same thing on every tooltip. It is
    the shape of the add-on's other tooltip blocks ("Fireball Ranks … GtG"):
    the title in gold, the add-on's short name in gray at the right edge.
]]
local REPORT_HEADER = {
	GetColor("TITLE") .. L["INVENTORY_REPORT_TITLE"] .. "|r",
	GetColor("MUTED") .. L["ADDON_SHORT_NAME"] .. "|r",
}

--[[
    The counts put their words (Bag, Bank, Total) in gray and every number in
    white, so the numbers stand out. The gray picks up again after each number,
    for the words behind it.
]]
local LABEL_COLOR = GetColor("MUTED")

local function Count(value)
	return TEXT_COLOR .. value .. "|r" .. LABEL_COLOR
end

-- Only the places holding some: "7 Bag, 18 Bank", "7 Bag" or "18 Bank", and nil when both are 0.
local function Counts(bags, bank)
	if bags > 0 and bank > 0 then
		return format(L["INVENTORY_REPORT_COUNTS"], Count(bags), Count(bank))
	elseif bags > 0 then
		return format(L["INVENTORY_REPORT_BAG"], Count(bags))
	elseif bank > 0 then
		return format(L["INVENTORY_REPORT_BANK"], Count(bank))
	end
end

--[[
    A character's row: its name one space in and in its class color, its
    counts at the right edge. A character holding none (this one can lead the
    block that way) is the name alone.
]]
local function CharacterRow(name, class, bags, bank)
	local counts = Counts(bags, bank)
	return {
		ROW_INDENT .. (ns.GetClassColor(class) or TEXT_COLOR) .. name .. "|r",
		counts and (LABEL_COLOR .. counts .. "|r"),
	}
end

--[[
    The report's lines, ready to add, or nil when there is nothing to say: the
    report is off, or nobody on the realm holds the item and it is not on the
    Restock List either. An item on the list always reports, so a list item
    nobody holds says so rather than saying nothing.

    Each line is { left, right }. A line with both goes in as a double line, a
    label with its count at the tooltip's right edge; one with only a left is a
    plain line.

    This character leads when it holds some, or when nobody does, so the block
    still names someone; the others follow, only those holding some, and
    "Total … 37" is the last row.

    Published for the tooltip hooks below, and for the panel's Example, which
    passes `always` so an item nobody holds still draws: the Example shows
    while the report is on, and has to show something then.
]]
function ns.GetInventoryReportLines(itemID, always)
	local record = ns.GetInventoryRecord()
	if not (record and ns.db and ns.db.global.inventoryReport) then
		return nil
	end

	local bankCounts = ns.GetInventoryBankCounts()
	local bags = C_Item.GetItemCount(itemID, false) or 0
	local bank = bankCounts and bankCounts[itemID] or 0
	local total = bags + bank

	local holders = {}
	for _, other in ipairs(OtherCharacters()) do
		local otherBags = other.bags[itemID] or 0
		local otherBank = other.bank and other.bank[itemID] or 0
		if otherBags + otherBank > 0 then
			holders[#holders + 1] = { character = other, bags = otherBags, bank = otherBank }
			total = total + otherBags + otherBank
		end
	end

	local keep = KeepAmount(itemID)
	if total == 0 and not keep and not always then
		return nil
	end

	local lines = { REPORT_HEADER }

	-- Your own row only when you hold some, or when nobody does, so the block still names someone.
	if bags + bank > 0 or #holders == 0 then
		lines[#lines + 1] = CharacterRow(record.name, record.class, bags, bank)
	end

	for _, holder in ipairs(holders) do
		lines[#lines + 1] = CharacterRow(holder.character.name, holder.character.class, holder.bags, holder.bank)
	end

	lines[#lines + 1] = {
		ROW_INDENT .. GetColor("BODY") .. L["INVENTORY_REPORT_TOTAL"] .. "|r",
		TEXT_COLOR .. total .. "|r",
	}

	return lines
end

--------------------------------------------------------------------------------
-- Example Item
--------------------------------------------------------------------------------

local CONSUMABLE_CLASS_ID = Enum.ItemClass and Enum.ItemClass.Consumable or 0

--[[
    The item the panel's Example reports on: a consumable in this character's
    bags, the one the most characters on the realm hold (then the most of it,
    then the lowest id, so it holds still between draws), so the Example shows
    off the block's other rows where it can. A Hearthstone when the bags hold
    no consumable.
]]
function ns.GetInventoryReportExampleItem()
	local carried = {}
	for _, bagID in ipairs(ns.CARRIED_BAG_IDS) do
		for slot = 1, C_Container.GetContainerNumSlots(bagID) do
			local itemID = C_Container.GetContainerItemID(bagID, slot)
			if itemID and not carried[itemID] then
				local classID = select(6, C_Item.GetItemInfoInstant(itemID))
				if classID == CONSUMABLE_CLASS_ID then
					carried[itemID] = true
				end
			end
		end
	end

	local bestID, bestHolders, bestCount
	for itemID in pairs(carried) do
		local holders, count = 1, C_Item.GetItemCount(itemID, false) or 0
		for _, other in ipairs(OtherCharacters()) do
			local held = (other.bags[itemID] or 0) + (other.bank and other.bank[itemID] or 0)
			if held > 0 then
				holders, count = holders + 1, count + held
			end
		end
		local better = not bestID
			or holders > bestHolders
			or (holders == bestHolders and (count > bestCount or (count == bestCount and itemID < bestID)))
		if better then
			bestID, bestHolders, bestCount = itemID, holders, count
		end
	end
	return bestID or ns.HEARTHSTONE_ITEM_ID
end

--------------------------------------------------------------------------------
-- Tooltip Hooks
--------------------------------------------------------------------------------

--[[
    Which tooltips already carry a report for what they are showing. Era can
    fire OnTooltipSetItem more than once for one item (a recipe and the item it
    makes), and a second block under the first is the bug this prevents.
    Cleared with the tooltip's lines. Weak-keyed, though only the two tooltips
    below ever land in it.
]]
local reported = setmetatable({}, { __mode = "k" })

local function AddReport(tooltip, itemID)
	if not itemID or reported[tooltip] or ns.IsSecretValue(itemID) then
		return
	end
	if tooltip.IsForbidden and tooltip:IsForbidden() then
		return
	end

	local lines = ns.GetInventoryReportLines(itemID)
	if not lines then
		return
	end

	reported[tooltip] = true
	tooltip:AddLine(" ")
	for _, line in ipairs(lines) do
		if line[2] then
			tooltip:AddDoubleLine(line[1], line[2], 1, 1, 1, 1, 1, 1)
		else
			tooltip:AddLine(line[1], 1, 1, 1)
		end
	end
	-- Resizes the tooltip to fit the lines just added.
	tooltip:Show()
end

local function OnTooltipCleared(tooltip)
	reported[tooltip] = nil
end

-- A hook cannot be removed, so it is installed once however often login runs.
local tooltipsHooked = false

--[[
    Only the main tooltip and the clicked-link one are reported on: the
    comparison tooltips beside them would only repeat the same block. How each
    client hands over an item tooltip is ns.AddItemTooltipPostCall's business.
]]
local function HookTooltips()
	if tooltipsHooked then
		return
	end
	tooltipsHooked = true

	local tooltips = { GameTooltip, ItemRefTooltip }
	for _, tooltip in ipairs(tooltips) do
		tooltip:HookScript("OnTooltipCleared", OnTooltipCleared)
	end

	ns.AddItemTooltipPostCall(tooltips, AddReport)
end

-- Called at login (ns.InitializeInventoryReport) to hook the tooltips once TOOLTIP_HOOK_DELAY has passed.
function ns.HookInventoryReportTooltipsLater()
	C_Timer.After(TOOLTIP_HOOK_DELAY, HookTooltips)
end
