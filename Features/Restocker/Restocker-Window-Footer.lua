local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- Status Line
--------------------------------------------------------------------------------

--[[
    A table's status: its own line under the list bar, at the left, gray while
    short and green once stocked, as Currency Replenish's is. Anchor footer
    controls to the row, never the window, or they land mid-window behind the list.
]]
local FOOTER_X = ns.RESTOCK_FOOTER_X
local FOOTER_RIGHT_INSET = 32 -- clear of the resize grip
local STATUS_LINE_HEIGHT = ns.RESTOCK_STATUS_LINE_HEIGHT
local FOOTER_Y = ns.RESTOCK_WINDOW_BANDS.FRAME_BORDER

-- The most short items the hover lists one per row; past it, one closing line counts the rest.
local ORDERS_TOOLTIP_MAX_ROWS = 20

local TITLE = ns.COLORS_RGB.TITLE

--------------------------------------------------------------------------------
-- Orders Tooltip
--------------------------------------------------------------------------------

local UNKNOWN_ICON = ns.QUESTION_MARK_ICON

local function ItemWithIcon(itemID)
	local icon = itemID and C_Item.GetItemIconByID(itemID) or UNKNOWN_ICON
	return string.format("|T%s:16:16|t %s", icon, ns.GetItemLabel(itemID))
end

-- Built on hover, so it is as current as the bags. Nothing to list draws no tooltip.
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
			ItemWithIcon(entry.itemID),
			GetColor("BODY") .. string.format(L["MINIMAP_RESTOCKER_ITEM_COUNT"], entry.have, entry.wanted) .. "|r"
		)
	end
	if #groceries > ORDERS_TOOLTIP_MAX_ROWS then
		GameTooltip:AddLine(
			GetColor("MUTED") .. string.format(L["LIST_MORE_SENTENCE"], #groceries - ORDERS_TOOLTIP_MAX_ROWS) .. "|r"
		)
	end
	GameTooltip:Show()
end

--------------------------------------------------------------------------------
-- Status Text
--------------------------------------------------------------------------------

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

-- Sized to its text, so the hover sits on the words.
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

function ns.CreateRestockWindowFooter(addonFrame)
	local footer = CreateFrame("Frame", nil, addonFrame)
	footer:SetPoint("BOTTOMLEFT", addonFrame, "BOTTOMLEFT", FOOTER_X, FOOTER_Y)
	footer:SetPoint("BOTTOMRIGHT", addonFrame, "BOTTOMRIGHT", -FOOTER_RIGHT_INSET, FOOTER_Y)
	footer:SetHeight(STATUS_LINE_HEIGHT)

	-- A button only so it can be hovered: a FontString takes no mouse.
	local status = CreateFrame("Button", nil, footer)
	status:SetPoint("LEFT", footer, "LEFT", 0, 0)
	status:SetHeight(STATUS_LINE_HEIGHT)
	local statusText = status:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	statusText:SetPoint("LEFT", status, "LEFT", 0, 0)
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
