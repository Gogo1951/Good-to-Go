local _, ns = ...

--------------------------------------------------------------------------------
-- Menus and Drops
--------------------------------------------------------------------------------

-- Every Restock List menu: each closes the others as it opens, and the window's hide closes all.
function ns.CloseRestockMenus()
	ns.CloseReputationMenu()
	ns.CloseRestockColumnMenu()
	ns.CloseRestockListMenus()
	ns.CloseRestockManageMenu()
	ns.CloseRestockBagMenu()
end

--[[
    Add the item on the cursor to the list, and say whether there was one.
    Shared by the add box, the window and every control on a row, so a drop
    lands the same way wherever it falls. The cursor is cleared either way the
    add goes: a duplicate is already on the list, and leaving it on the cursor
    would read as the drop having missed.
]]
function ns.AddRestockItemFromCursor()
	local infoType, _, itemLink = GetCursorInfo()
	if infoType ~= "item" then
		return false
	end
	ns.AddRestockItem(itemLink)
	ClearCursor()
	return true
end

--[[
    A control's click, or the script standing in for one, set so that an item
    carried onto the control is dropped on the list instead, as it would be on
    any bare part of the window; a drag let go over the control is taken the
    same way. onClick runs only for a click that brought no item, and a control
    that only explains itself on hover passes none.
]]
function ns.SetRestockControlClick(control, onClick, script)
	control:SetScript(script or "OnClick", function(...)
		if not ns.AddRestockItemFromCursor() and onClick then
			onClick(...)
		end
	end)
	control:SetScript("OnReceiveDrag", function()
		ns.AddRestockItemFromCursor()
	end)
end

--------------------------------------------------------------------------------
-- Menu Fields
--------------------------------------------------------------------------------

--[[
    A closed menu, as the list selector and the bag menu both draw one: an
    InputBoxTemplate field with a menu arrow inside its right edge, calling
    onToggle with the field when either is clicked with nothing in hand; with
    an item in hand the click is a drop. The caller places it, sizes it, and
    says what it shows.

    Read-only -- keyboard is off and focus bounces straight back out, so it
    renders as a field but behaves as a button. Why a field and not an AceGUI
    Dropdown is in Restocker-Window-List-Bar.lua.

    The arrow is the same three textures Blizzard's own UIDropDownMenuTemplate
    puts on its button, so the control opens with the chevron players already
    read as "this is a menu" rather than a generic arrow painted into a text
    field. A real Button rather than a texture, so it presses and highlights
    like one.

    noItemDrop (Staples) opens the menu on every click instead of taking an
    item off the cursor, since that window has no list to drop onto.
]]
function ns.CreateRestockMenuField(parent, arrowSize, onToggle, noItemDrop)
	local field = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
	field:SetFontObject("GameFontHighlight") -- the rows' font, not the template's larger chat font
	field:SetAutoFocus(false)
	field:EnableKeyboard(false)
	field:SetScript("OnEditFocusGained", function(self)
		self:ClearFocus()
	end)
	if noItemDrop then
		field:SetScript("OnMouseDown", onToggle)
	else
		ns.SetRestockControlClick(field, onToggle, "OnMouseDown")
	end

	local arrow = CreateFrame("Button", nil, field)
	arrow:SetSize(arrowSize, arrowSize)
	arrow:SetPoint("RIGHT", field, "RIGHT", -4, 0)
	arrow:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
	arrow:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Down")
	arrow:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
	local function ToggleFromArrow()
		onToggle(field)
	end
	if noItemDrop then
		arrow:SetScript("OnClick", ToggleFromArrow)
	else
		ns.SetRestockControlClick(arrow, ToggleFromArrow)
	end
	field.arrow = arrow
	return field
end

--------------------------------------------------------------------------------
-- Tooltips
--------------------------------------------------------------------------------

--[[
    Every explanatory tooltip in the Restocker window routes through here, so the
    colors, the spacing, and the wrap all live in one place. A one-argument call
    is a whole tooltip in one line, and renders as the title.

    The house shape: the title, its body lines, then one blank line and the
    hints. Colors are passed explicitly: SetText defaults to gold and AddLine
    to white, so leaving them out swaps title and body. The trailing `true` is
    textWrap, so the client breaks lines at its own width, correct even in
    locales without spaces; nothing hand-measures a width. A line given as
    `{ click = job, key = clickName }` is a hint, drawn as every other
    tooltip's click line (ns.AddSpellbookClickLine): the job on the left, the
    click gray on the right.
]]
local TOOLTIP_TITLE = ns.COLORS_RGB.TITLE
local TOOLTIP_BODY = ns.COLORS_RGB.TEXT

function ns.ShowRestockerTooltip(owner, title, ...)
	ns.SetTooltipOwner(owner)
	GameTooltip:SetText(title, TOOLTIP_TITLE.r, TOOLTIP_TITLE.g, TOOLTIP_TITLE.b, 1, true)
	local hints = {}
	for i = 1, select("#", ...) do
		local line = select(i, ...)
		if type(line) == "table" then
			hints[#hints + 1] = line
		elseif line then
			GameTooltip:AddLine(line, TOOLTIP_BODY.r, TOOLTIP_BODY.g, TOOLTIP_BODY.b, true)
		end
	end
	if hints[1] then
		GameTooltip:AddLine(" ")
		for _, hint in ipairs(hints) do
			ns.AddSpellbookClickLine(hint.click, hint.key)
		end
	end
	GameTooltip:Show()
end

function ns.SetupRestockerTooltip(control, title, ...)
	local body = { ... }
	control:SetScript("OnEnter", function(self)
		ns.ShowRestockerTooltip(self, title, unpack(body))
	end)
	control:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
end
