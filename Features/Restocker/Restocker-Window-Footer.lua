local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- Status Line
--------------------------------------------------------------------------------

--[[
    A table's status: on the List row, at its right, gray while short and green
    once stocked, as Currency Replenish's is. Anchor footer controls to the row,
    never the window, or they land mid-window behind the list.
]]
-- The most short items the hover lists one per row; past it, one closing line counts the rest.
local ORDERS_TOOLTIP_MAX_ROWS = 20

local TITLE = ns.COLORS_RGB.TITLE

--------------------------------------------------------------------------------
-- Orders Tooltip
--------------------------------------------------------------------------------

--[[
    An item as this line and its tooltip name one: its icon, then its name in
    its quality color, with no brackets (ns.GetItemLabel, which shows the
    loading placeholder while the cache is cold).
]]
local UNKNOWN_ICON = ns.QUESTION_MARK_ICON

local function ItemWithIcon(itemID, anyKindLabel)
	local icon = itemID and C_Item.GetItemIconByID(itemID) or UNKNOWN_ICON
	-- A "Food" or "Water" row goes by its kind, not by the item it is keyed by (ns.RestockAnyKindLabel).
	return string.format("|T%s:16:16|t %s", icon, anyKindLabel or ns.GetItemLabel(itemID))
end

--[[
    Every short item, Buy on or off, in the mini-map Restocker Report's row form
    under "Short Items": the item, then have/keep, the ratio the verbose
    reminder prints.

    Built on hover rather than kept, so it is as current as the bags are.
    Nothing to list draws no tooltip: the line above has already said so.
]]
local function ShowOrdersTooltip(owner)
	local groceries = ns.BuildRestockShortfallList()
	if #groceries == 0 then
		return
	end

	ns.SetTooltipOwner(owner)
	GameTooltip:SetText(L["RESTOCKER_SHORT_ITEMS_TITLE"], TITLE.r, TITLE.g, TITLE.b)
	for index = 1, math.min(#groceries, ORDERS_TOOLTIP_MAX_ROWS) do
		local entry = groceries[index]
		GameTooltip:AddDoubleLine(
			ItemWithIcon(entry.itemID, entry.anyKind and entry.itemName),
			GetColor("BODY") .. string.format(L["RESTOCKER_SHORT_ITEMS_COUNT"], entry.have, entry.wanted) .. "|r"
		)
	end
	-- Closed as Menu-Kit closes a list cut short: "4 more", gray.
	if #groceries > ORDERS_TOOLTIP_MAX_ROWS then
		GameTooltip:AddLine(
			GetColor("MUTED") .. string.format(L["MENU_MORE"], #groceries - ORDERS_TOOLTIP_MAX_ROWS) .. "|r"
		)
	end
	GameTooltip:Show()
end

--------------------------------------------------------------------------------
-- Status Text
--------------------------------------------------------------------------------

-- Every short row, Buy or not, as the rows' Keep marks show, and how many of them it buys.
local function StatusText(list)
	if next(list) == nil then
		return ""
	end

	local orders, short = ns.CountRestockOrders(list)
	if short > 0 then
		return GetColor("MUTED") .. ns.RestockShortfallHeadline(short, orders) .. "|r"
	end
	return GetColor("ON") .. L["MINIMAP_RESTOCKER_STOCKED"] .. "|r"
end

--[[
    Repaint the line. Called at the end of every redraw, and on its own wherever
    the count can move without the rows moving: a Buy cell clicked, a Keep amount
    typed, the bags changing with the window open.

    The count's button is sized to its text, so the hover is over the words
    and not over the empty run of footer beside them.
]]
function ns.UpdateRestockStatus()
	local window = ns.restockWindow
	local footer = window.footer
	local settings = ns.restockSettings

	local text = StatusText(settings.lists[settings.currentList])
	footer.statusText:SetText(text)
	footer.status:SetWidth(math.max(1, footer.statusText:GetStringWidth()))
end

--------------------------------------------------------------------------------
-- Assembly
--------------------------------------------------------------------------------

--[[
    On the List row (ns.CreateRestockListBar, made first), whose characters'
    line now stops short of it, ending at the row's right, the plate's text edge.
]]
function ns.CreateRestockWindowFooter(addonFrame)
	local bar = addonFrame.listBar
	local footer = CreateFrame("Frame", nil, bar)
	footer:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
	footer:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 0, 0)

	--[[
	    A button only so it can be hovered: a FontString takes no mouse. A click
	    does nothing but take an item dropped on it.
	]]
	local status = CreateFrame("Button", nil, footer)
	status:SetPoint("RIGHT", footer, "RIGHT", 0, 0)
	status:SetHeight(ns.RESTOCK_BAR_HEIGHT)
	local statusText = status:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	statusText:SetPoint("RIGHT", status, "RIGHT", 0, 0)
	bar.users:SetPoint("RIGHT", status, "LEFT", -ns.RESTOCK_LIST_BAR_ITEM_GAP, 0)
	status:SetScript("OnEnter", ShowOrdersTooltip)
	status:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	ns.SetRestockControlClick(status)

	footer.status = status
	footer.statusText = statusText
	addonFrame.footer = footer
	return footer
end
