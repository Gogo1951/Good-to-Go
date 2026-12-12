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
    the list in use, so nothing has to be kept in step with either. With
    nothing left to add, the field is gray and opens nothing; hovering it says
    why (ns.RefreshRestockBagMenu).

    The field is the window's dropdown (ns.CreateRestockDropdown in
    Restocker-Window-Widgets.lua). Restocker-Window-Header.lua says how wide it
    is and places it on the row.
]]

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

-- Only ever opened with something to add: with nothing, the field is gray and opens nothing (ns.RefreshRestockBagMenu).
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
	return entries
end

--[[
    The field and its arrow open the menu, and close it again when it is already
    open. With an item in hand a click there is a drop instead, which the field
    itself takes (ns.CreateRestockDropdown).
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

function ns.CreateRestockBagMenu(addonFrame, parent, width)
	local field = ns.CreateRestockDropdown(parent, width, ToggleBagMenu)

	--[[
	    The caption is all the field ever shows: a pick is carried out, never
	    held, so there is no chosen value for it to give way to. It is the
	    dropdown's own text, white as the options panel's are (the maintainer's
	    ruling: a menu reads as something to open, where the add box's gray
	    reads as somewhere to type).
	]]
	field:SetText(L["RESTOCKER_ADD_FROM_BAGS"])
	field:SetTooltip(function(owner)
		local body = field.nothingToAdd and L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"]
			or L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"]
		ns.ShowRestockerTooltip(owner, L["RESTOCKER_ADD_FROM_BAGS"], body)
	end)
	--[[
	    A disabled button runs no hover scripts unless told to, and the gray
	    field still has to say why it's gray.
	]]
	for _, control in ipairs({ field.widget.button, field.widget.button_cover }) do
		if control.SetMotionScriptsWhileDisabled then
			control:SetMotionScriptsWhileDisabled(true)
		end
	end

	addonFrame.bagMenu = field
	return field
end

--[[
    Gray while everything in the bags is already on the list, so the field
    never opens onto an empty menu (Style Guide → MENUS: a control you can't
    use right now is gray). Rechecked on every list redraw and every bag
    change while the window is open, so it lights again as soon as something
    new lands in the bags.
]]
function ns.RefreshRestockBagMenu()
	local field = ns.restockWindow and ns.restockWindow.bagMenu
	if not field then
		return
	end
	local nothingToAdd = ItemsToAdd()[1] == nil
	field.nothingToAdd = nothingToAdd
	field.widget:SetDisabled(nothingToAdd)
	if nothingToAdd then
		CloseBagMenu()
	end
end
