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
-- Dropdowns
--------------------------------------------------------------------------------

--[[
    A closed dropdown, as the list selector, the bag menu and each staple's
    count draw one: AceGUI's own Dropdown, the one the options panel draws, so
    it is the same box, arrow and font there and here, and a skin (ElvUI) that
    dresses the options panel's dresses this one the same way.

    Only its closed box is AceGUI's. A click opens the window's kit menu
    (ns.RestockMenu) instead of AceGUI's own list, as every menu the add-on
    opens is the kit's (Style Guide → MENUS); onToggle gets the dropdown's
    frame, which is the menu's anchor. With an item in hand the click is a
    drop instead, unless noItemDrop (Staples, which has no list to drop onto).

    The widget is taken from AceGUI's pool once and never handed back: its
    click is rewired here, so it must never return to the pool for the
    options panel to draw with.

    Returns the widget's frame, carrying SetText to show a value and
    SetTooltip(show) to call show(frame) on hover.
]]
local AceGUI = LibStub("AceGUI-3.0")

-- Each child a level over its parent, as AceGUI levels its own: the widget was made on UIParent, not here.
local function RaiseChildren(frame)
	for _, child in ipairs({ frame:GetChildren() }) do
		child:SetFrameLevel(frame:GetFrameLevel() + 1)
		RaiseChildren(child)
	end
end

function ns.CreateRestockDropdown(parent, width, onToggle, noItemDrop)
	local widget = AceGUI:Create("Dropdown")
	widget:SetLabel()
	widget:SetWidth(width)
	local frame = widget.frame
	frame:SetParent(parent)
	frame:SetFrameLevel(parent:GetFrameLevel() + 2)
	RaiseChildren(frame)
	frame:ClearAllPoints()
	frame:Show()

	local function Toggle()
		onToggle(frame)
	end
	for _, control in ipairs({ widget.button, widget.button_cover }) do
		if noItemDrop then
			control:SetScript("OnClick", Toggle)
		else
			ns.SetRestockControlClick(control, Toggle)
		end
	end

	function frame:SetText(text)
		widget:SetText(text)
	end

	function frame:SetTooltip(show)
		widget:SetCallback("OnEnter", function()
			show(frame)
		end)
		widget:SetCallback("OnLeave", function()
			GameTooltip:Hide()
		end)
	end

	frame.widget = widget
	return frame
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
