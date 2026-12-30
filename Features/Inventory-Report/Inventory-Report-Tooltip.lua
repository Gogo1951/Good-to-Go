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

-- Leading pad on each row under the header.
local ROW_INDENT = "  "

-- Between one place's column and the next.
local COLUMN_GAP = "    "

--------------------------------------------------------------------------------
-- Report
--------------------------------------------------------------------------------

--[[
    The other characters on this realm, unpacked once and kept. A new login
    binds a new record, which rebuilds the list. Mail sent to one of them and
    Remove Character change the records during a session, and both drop the
    list (ns.ResetInventoryReportOthers).
]]
local others, othersRecord

-- Drops the unpacked list, so the next tooltip rebuilds it from the records as they are now.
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
				-- Each nil while never opened.
				bank = entry.bank and ns.UnpackInventoryCounts(entry.bank),
				mail = entry.mail and ns.UnpackInventoryCounts(entry.mail),
				mailSentOnly = entry.mailSentOnly,
			}
		end
	end

	-- Alphabetical by name; the key only settles two characters that share one.
	table.sort(others, function(a, b)
		local left, right = ns.LowerLatin(a.name), ns.LowerLatin(b.name)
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
	if type(row) == "table" and (row.amount or 0) > 0 then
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
    The counts put their words (Mail, Bag, Bank) in gray and every number in
    white, so the numbers stand out. The gray picks up again after each number,
    for the words behind it. A place never recorded is a gray "?".
]]
local LABEL_COLOR = GetColor("MUTED")

local function Count(value)
	if not value then
		return "?"
	end
	return TEXT_COLOR .. value .. "|r" .. LABEL_COLOR
end

-- A character's places, left to right.
local PLACES = {
	{ key = "mail", text = L["INVENTORY_REPORT_MAIL"] },
	{ key = "bags", text = L["INVENTORY_REPORT_BAG"] },
	{ key = "bank", text = L["INVENTORY_REPORT_BANK"] },
}

local measure

local function TextWidth(text)
	if not measure then
		measure = UIParent:CreateFontString(nil, "ARTWORK", "GameTooltipText")
		measure:Hide()
	end
	measure:SetText(text)
	return measure:GetStringWidth() or 0
end

-- A see-through icon that many points wide: a tooltip has no columns, and spaces can't match a number's width.
local function Pad(width)
	width = math.floor(width + 0.5)
	return width > 0 and ("|TInterface\\Common\\spacer:1:%d|t"):format(width) or ""
end

--[[
    Each row's counts as one text, "3 Mail    12 Bag     0 Bank", every place
    shown even at 0, and a bank or mailbox never opened as "?". Each count is padded
    on its left to its column's widest, and to two digits at least, so the
    columns line up from row to row at the tooltip's right edge.
]]
local function CountColumns(rows)
	local texts = {}
	for placeIndex, place in ipairs(PLACES) do
		local cells, widths = {}, {}
		local widest = TextWidth(format(place.text, "00"))
		for index, row in ipairs(rows) do
			cells[index] = LABEL_COLOR .. format(place.text, Count(row[place.key])) .. "|r"
			widths[index] = TextWidth(cells[index])
			widest = math.max(widest, widths[index])
		end
		for index, cell in ipairs(cells) do
			local before = placeIndex > 1 and (texts[index] .. COLUMN_GAP) or ""
			texts[index] = before .. Pad(widest - widths[index]) .. cell
		end
	end
	return texts
end

--[[
    How many of an item a character's mail holds, or nil when that isn't known:
    the mailbox was never opened, and nothing of it was sent from here. sentOnly
    marks counts that are only what this account's characters sent.
]]
local function MailCount(counts, sentOnly, itemID)
	if not counts then
		return nil
	end
	return counts[itemID] or (not sentOnly and 0 or nil)
end

-- How many of an item another character holds in all its places, then in each; bank and mail are nil while unknown.
local function Held(character, itemID)
	local mail = MailCount(character.mail, character.mailSentOnly, itemID)
	local bags = character.bags[itemID] or 0
	local bank = character.bank and (character.bank[itemID] or 0)
	return (mail or 0) + bags + (bank or 0), mail, bags, bank
end

-- A blank line between the block's parts.
local SPACER = { " " }

--[[
    The report's lines, ready to add, or nil when there is nothing to say: the
    report is off, or nobody on the realm holds the item and it is not on the
    Restock List either. An item on the list always reports, so a list item
    nobody holds says so rather than saying nothing.

    Each line is { left, right }. A line with both goes in as a double line, a
    label with its count at the tooltip's right edge; one with only a left is a
    plain line.

    This character leads, whatever it holds; the others follow, only those
    holding some, and "Total … 37" is the last row. A blank line sets each part
    apart.

    Published for the tooltip hooks below, and for the panel's Example, which
    passes `always` so an item nobody holds still draws: the Example shows
    while the report is on, and has to show something then.
]]
function ns.GetInventoryReportLines(itemID, always)
	local record = ns.GetInventoryRecord()
	if not (record and ns.db and ns.db.global.inventoryReport) then
		return nil
	end

	local bankCounts, mailCounts = ns.GetInventoryBankCounts(), ns.GetInventoryMailCounts()
	local own = {
		name = record.name,
		class = record.class,
		-- Mail and bank are nil while never opened.
		mail = MailCount(mailCounts, record.mailSentOnly, itemID),
		bags = C_Item.GetItemCount(itemID, false) or 0,
		bank = bankCounts and (bankCounts[itemID] or 0),
	}
	local total = (own.mail or 0) + own.bags + (own.bank or 0)

	local rows = { own }
	for _, other in ipairs(OtherCharacters()) do
		local held, mail, bags, bank = Held(other, itemID)
		if held > 0 then
			rows[#rows + 1] = { name = other.name, class = other.class, mail = mail, bags = bags, bank = bank }
			total = total + held
		end
	end

	local keep = KeepAmount(itemID)
	if total == 0 and not keep and not always then
		return nil
	end

	local lines = { REPORT_HEADER, SPACER }
	local counts = CountColumns(rows)
	for index, row in ipairs(rows) do
		lines[#lines + 1] = {
			ROW_INDENT .. (ns.GetClassColor(row.class) or TEXT_COLOR) .. row.name .. "|r",
			counts[index],
		}
		-- After this character, and after the last of the others.
		if index == 1 or index == #rows then
			lines[#lines + 1] = SPACER
		end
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
			local held = Held(other, itemID)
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
	-- Sets the block apart from whatever another add-on adds under it, such as an Item ID line.
	tooltip:AddLine(" ")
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
