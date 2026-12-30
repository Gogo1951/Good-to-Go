local _, ns = ...

--------------------------------------------------------------------------------
-- Control Sizes
--------------------------------------------------------------------------------

--[[
    The sizes every control in the Restock List and Staples windows takes,
    which are the options panel's: AceGUI's text field, dropdown, button and
    checkbox. A window's control looks and sits like the same control in the
    options panel, with ElvUI or without.

    A band or row holding controls is the tallest of them with NEAR above and
    below, so nothing in it touches the band's edge or the row beside it.
]]
local CONTROL = {
	FIELD_HEIGHT = 20, -- AceGUI's text field: InputBoxTemplate's own art
	DROPDOWN_HEIGHT = 26, -- AceGUI's dropdown with no label
	BUTTON_HEIGHT = 24, -- AceGUI's button
	CHECK_SIZE = 24, -- AceGUI's checkbox
	NEAR = 8, -- a control to its own label, or to the button bolted to it
	APART = 16, -- between two controls that do different jobs
}
CONTROL.BAND_HEIGHT = CONTROL.DROPDOWN_HEIGHT + 2 * CONTROL.NEAR
ns.RESTOCK_CONTROL = CONTROL

--------------------------------------------------------------------------------
-- Window Frame
--------------------------------------------------------------------------------

--[[
    The frame the Restock List and the Staples window share, on the menu
    plate as Buff Duty and Currency Replenish are (Style Guide → WINDOWS →
    Large Windows): the title at the left and the close button at the right
    on its line (Menu-Kit's Kit.AddWindowHeader), then the bands below. No
    portrait, inset borders or resize grip. Parented to UIParent and anchored
    by the caller, so nothing Blizzard owns is written to.

      title     TITLE_HEIGHT across the top: the title's line, WINDOW_EDGE
                down, ending where the header's band starts, so the header's
                controls start at the plate's body top (Kit.WINDOW_BODY_TOP)
      header    CONTROLS_HEIGHT under it, from CONTROLS_LEFT to the frame's
                right: the window's buttons and its filter
      body      a plain frame from under the header to the footer, INSET_LEFT
                and INSET_RIGHT in from the plate's sides
      footer    FOOTER_HEIGHT along the bottom, FRAME_BORDER up from the
                plate's edge; the Restock List's List row, its status at the right

    The header and footer are each a band of controls (CONTROL.BAND_HEIGHT).
    A band's own NEAR above and below brings its controls WINDOW_EDGE from the
    plate's edge, as a menu's text sits, so FRAME_BORDER is WINDOW_EDGE less
    NEAR; the header's controls start WINDOW_EDGE in (CONTROLS_LEFT), and the
    body sits WINDOW_EDGE less NEAR in, its own content padding taking it the
    rest of the way.
]]
local Kit = ns.MenuKit

ns.RESTOCK_WINDOW_BANDS = {
	TITLE_HEIGHT = Kit.WINDOW_BODY_TOP - CONTROL.NEAR,
	CONTROLS_HEIGHT = CONTROL.BAND_HEIGHT,
	CONTROLS_LEFT = Kit.WINDOW_EDGE,
	FOOTER_HEIGHT = CONTROL.BAND_HEIGHT,
	FRAME_BORDER = Kit.WINDOW_EDGE - CONTROL.NEAR,
	INSET_LEFT = Kit.WINDOW_EDGE - CONTROL.NEAR,
	INSET_RIGHT = Kit.WINDOW_EDGE - CONTROL.NEAR,
}

local BANDS = ns.RESTOCK_WINDOW_BANDS

-- The list bar's left edge, and the Staples window's footer's: the plate's text edge.
ns.RESTOCK_FOOTER_X = Kit.WINDOW_EDGE

ns.RESTOCK_HEADER_CENTER_Y = -(BANDS.TITLE_HEIGHT + BANDS.CONTROLS_HEIGHT / 2)

--[[
    A window named name on the menu plate, titled "<title> // GtG" by the
    Menu-Kit's window header: the window's own name white, the slashes gray,
    the Short Name blue. Its close button hides it, so Escape and the button
    close it alike (UISpecialFrames, set by the caller).
]]
function ns.CreateRestockerPlateFrame(name, title)
	local frame = CreateFrame("Frame", name, UIParent)
	Kit.AddPlate(frame)
	frame.titleText, frame.closeButton = Kit.AddWindowHeader(frame, title, function()
		frame:Hide()
	end)
	return frame
end

--------------------------------------------------------------------------------
-- Hover Highlights
--------------------------------------------------------------------------------

--[[
    The Restock List takes focus (ns.GoldBorderWhenActive): a button in it
    lights under the cursor only while the window is active
    (Kit.IsWindowActive), as Buff Duty's buttons do (Buff-Duty-Icons.lua). One
    plain frame follows the button under the cursor, so the highlight comes on
    once a rest or a click makes the window active, and goes off if it turns
    inactive. The button's own click and tooltip work either way. A cell that
    can't be set on its row (highlightOff, set by its paint) stays dark even
    then. The window is looked up when the cursor arrives, since its controls
    are made before ns.restockWindow is set.
]]
local hovered = CreateFrame("Frame")
hovered:Hide()

local function MatchHighlight(button)
	local highlight = button:GetHighlightTexture()
	if highlight then
		local lit = Kit.IsWindowActive(ns.restockWindow) and not button.highlightOff
		highlight:SetAlpha(lit and 1 or 0)
	end
end
ns.MatchRestockHighlight = MatchHighlight

hovered:SetScript("OnUpdate", function(self)
	local button = self.button
	if not (button and button:IsVisible() and button:IsMouseOver()) then
		self.button = nil
		self:Hide()
		return
	end
	MatchHighlight(button)
end)

local function OnGatedEnter(self)
	MatchHighlight(self)
	hovered.button = self
	hovered:Show()
end

local function OnGatedLeave(self)
	if hovered.button == self then
		hovered.button = nil
		hovered:Hide()
	end
end

-- Call after the button's own OnEnter and OnLeave are set.
function ns.GateRestockHighlight(button)
	button:HookScript("OnEnter", OnGatedEnter)
	button:HookScript("OnLeave", OnGatedLeave)
end

-- A row under the cursor: gold at this strength across it (Style Guide → WINDOWS → Tables).
ns.RESTOCK_ROW_HOVER_ALPHA = 0.16

--[[
    An item row lights across its whole width (row.hoverLight) while the
    cursor is anywhere on it, its controls included, and only while the window
    is active, as the buttons above do. One plain frame follows the row under
    the cursor. The row itself hears the cursor in the gaps between its
    controls, but takes no clicks, so a click or a dropped item there still
    reaches the window under it.
]]
local rowLight = CreateFrame("Frame")
rowLight:Hide()

local function DarkenRow()
	if rowLight.row then
		rowLight.row.hoverLight:Hide()
		rowLight.row = nil
	end
	rowLight:Hide()
end

local function MatchRowLight(row)
	row.hoverLight:SetShown(Kit.IsWindowActive(ns.restockWindow))
end

rowLight:SetScript("OnUpdate", function(self)
	local row = self.row
	if not (row and row:IsVisible() and row:IsMouseOver()) then
		DarkenRow()
		return
	end
	MatchRowLight(row)
end)

-- Call once the row's controls, and their own OnEnter, are set.
function ns.LightRestockRowOnHover(row, controls)
	local function OnRowEnter()
		if rowLight.row ~= row then
			DarkenRow()
			rowLight.row = row
		end
		MatchRowLight(row)
		rowLight:Show()
	end
	row:SetMouseMotionEnabled(true)
	row:SetMouseClickEnabled(false)
	row:SetScript("OnEnter", OnRowEnter)
	for _, control in ipairs(controls) do
		control:HookScript("OnEnter", OnRowEnter)
	end
end

-- noControls (Staples) puts the body straight under the title's band.
function ns.CreateRestockerBodyInset(frame, noControls)
	local inset = CreateFrame("Frame", nil, frame)
	local top = BANDS.TITLE_HEIGHT + (noControls and 0 or BANDS.CONTROLS_HEIGHT)
	local bottom = BANDS.FRAME_BORDER + BANDS.FOOTER_HEIGHT
	inset:SetPoint("TOPLEFT", frame, "TOPLEFT", BANDS.INSET_LEFT, -top)
	inset:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -BANDS.INSET_RIGHT, bottom)
	return inset
end

--[[
    A panel button for a header or footer, sized to its caption the way the
    Spell Book's Mark All Spells As Placed button is: its text plus room for the
    art's ends, at the options panel's button height.
]]
local HEADER_BUTTON_HEIGHT = CONTROL.BUTTON_HEIGHT
local HEADER_BUTTON_PADDING = 32

function ns.CreateRestockerHeaderButton(parent, text)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetText(text)
	button:SetHeight(HEADER_BUTTON_HEIGHT)
	ns.FitRestockerHeaderButton(button)
	return button
end

--[[
    Sized here and again wherever the caption may have changed: a font not yet
    resolved at login measures as nothing, so a width of zero is left alone
    rather than collapsing the button. The caption and its padding round up to
    the Spacing Scale's 16.
]]
function ns.FitRestockerHeaderButton(button)
	local width = button:GetFontString() and button:GetFontString():GetStringWidth() or 0
	if width > 0 then
		button:SetWidth(math.ceil((width + HEADER_BUTTON_PADDING) / 16) * 16)
	end
end

--------------------------------------------------------------------------------
-- ElvUI
--------------------------------------------------------------------------------

--[[
    With ElvUI loaded, its Skins module dresses a window's buttons and fields
    as it dresses Blizzard's, so they match the rest of that UI rather than the
    default art, as the Spell Book's controls do. The module is another
    add-on's API, so each call is guarded: a change to it leaves a control in
    the default art instead of breaking the window. Without ElvUI this does
    nothing.
]]
function ns.ApplyRestockerElvUISkin(editBoxes, buttons, checkBoxes)
	local elv = ElvUI and ElvUI[1]
	local skins = elv and elv.GetModule and elv:GetModule("Skins", true)
	if not skins then
		return
	end
	for _, box in ipairs(editBoxes or {}) do
		pcall(skins.HandleEditBox, skins, box)
	end
	for _, button in ipairs(buttons or {}) do
		pcall(skins.HandleButton, skins, button)
	end
	for _, checkBox in ipairs(checkBoxes or {}) do
		pcall(skins.HandleCheckBox, skins, checkBox)
	end
end
