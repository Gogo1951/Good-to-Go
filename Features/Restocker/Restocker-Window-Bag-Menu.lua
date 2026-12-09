local _, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Add Item From Bags
--------------------------------------------------------------------------------

--[[
    [Add Item From Bags      v]

    The control row's menu: everything in the character's bags that the list
    does not hold yet, by name, and a click adds it. What a player is already
    carrying is most of what a list starts from, and this puts it on the list
    without dragging it out of a bag or looking up its item ID.

    A pick lands like any other add (ns.AddRestockItem in Restocker-List.lua):
    one stack to keep, every switch on except Extra, first in the New group. The menu closes
    on the pick, as a menu does, and the item is not in it the next time.

    Built on every open rather than kept, from the bags as they are then and
    the list in use, so nothing has to be kept in step with either.

    The field is the window's own (ns.CreateRestockMenuField in
    Restocker-Window-Widgets.lua). Restocker-Window-Header.lua places the field
    on the row and sizes it.
]]
local ARROW_SIZE = 16 -- the height of the row's fields

--------------------------------------------------------------------------------
-- Items
--------------------------------------------------------------------------------

local function ItemsToAdd()
	local settings = ns.restockSettings
	local list = settings.lists[settings.currentList]

	local items = {}
	for _, item in ipairs(ns.GetRestockBagItems()) do
		if list[item.itemID] == nil then
			items[#items + 1] = item
		end
	end

	table.sort(items, function(a, b)
		local left, right = a.name or "", b.name or ""
		if left ~= right then
			return left < right
		end
		return a.itemID < b.itemID
	end)
	return items
end

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

--[[
    The Restock List's one kit menu (ns.RestockMenu), hanging under the field:
    it grows to fit every item and scrolls only past the screen. Each row is
    the kit's item row: its icon, its name in its quality color, and the count
    carried. A pick adds the item and closes the menu.
]]
local bagField

local function CloseBagMenu()
	if bagField and ns.RestockMenu:IsOpenFor(bagField) then
		ns.RestockMenu:Close()
	end
end

ns.CloseRestockBagMenu = CloseBagMenu

local function BagEntries()
	local entries = {}
	for _, item in ipairs(ItemsToAdd()) do
		local itemID = item.itemID
		entries[#entries + 1] = {
			kind = "item",
			itemID = itemID,
			link = item.link,
			count = C_Item.GetItemCount(itemID, false, false) or 0,
			onClick = function()
				ns.AddRestockItem(itemID)
			end,
		}
	end
	-- Still opens, on a line that can't be picked, so the click doesn't look broken.
	if not entries[1] then
		entries[1] = { kind = "note", left = L["RESTOCKER_ADD_FROM_BAGS_NONE"] }
	end
	return entries
end

--[[
    The field and its arrow open the menu, and close it again when it is already
    open. With an item in hand a click there is a drop instead, which the field
    itself takes (ns.CreateRestockMenuField).
]]
local function ToggleBagMenu(anchor)
	if ns.RestockMenu:IsOpenFor(anchor) then
		ns.RestockMenu:Close()
		return
	end
	-- One menu at a time: each open clears the rest.
	ns.CloseRestockMenus()
	bagField = anchor
	-- The control's own tooltip would sit over the menu it opened.
	GameTooltip:Hide()
	ns.RestockMenu:Open(anchor, BagEntries())
end

--------------------------------------------------------------------------------
-- Widget
--------------------------------------------------------------------------------

function ns.CreateRestockBagMenu(addonFrame, parent)
	local field = ns.CreateRestockMenuField(parent, ARROW_SIZE, ToggleBagMenu)

	--[[
	    The caption is all the field ever shows: a pick is carried out, never
	    held, so there is no chosen value for it to give way to. It is drawn in
	    white, as the filter's hint is (the maintainer's ruling): a menu reads
	    as something to open, where the add box's gray reads as somewhere to
	    type. Anchored on both sides with no wrap, as the placeholders are, so a
	    longer caption in another locale truncates inside the field instead of
	    running under the arrow.
	]]
	local caption = field:CreateFontString(nil, "OVERLAY")
	caption:SetFontObject("GameFontHighlight")
	caption:SetPoint("LEFT", field, "LEFT", 4, 0)
	caption:SetPoint("RIGHT", field.arrow, "LEFT", -2, 0)
	caption:SetJustifyH("LEFT")
	caption:SetWordWrap(false)
	caption:SetText(L["RESTOCKER_ADD_FROM_BAGS"])
	field.caption = caption

	ns.SetupRestockerTooltip(field, L["RESTOCKER_ADD_FROM_BAGS"], L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"])

	addonFrame.bagMenu = field
	return field
end
