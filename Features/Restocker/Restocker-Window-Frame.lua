local _, ns = ...

--------------------------------------------------------------------------------
-- Window Frame
--------------------------------------------------------------------------------

--[[
    The frame the Restock List and the Staples window share, matching the
    Spellbook's window (Features/Enhanced-Spellbook/Spellbook-Window.lua
    and Spellbook-Page.lua): the Blizzard portrait frame, the title in the
    add-ons' shared colors, then the bands below.
    Parented to UIParent and anchored by the caller, so nothing Blizzard owns is
    written to.

      title     TITLE_HEIGHT across the top, the frame's own title bar
      header    CONTROLS_HEIGHT under it, on the dark frame, from clear of the
                portrait (CONTROLS_LEFT) to the frame's right: the window's
                buttons and its filter, as the Spell Book's controls row
      body      an inset from under the header to the footer
      footer    FOOTER_HEIGHT along the bottom, inside FRAME_BORDER; the
                Restock List adds its status line, STATUS_LINE_HEIGHT, under it
]]
ns.RESTOCK_WINDOW_BANDS = {
	TITLE_HEIGHT = 24,
	CONTROLS_HEIGHT = 32,
	CONTROLS_LEFT = 64,
	FOOTER_HEIGHT = 32,
	FRAME_BORDER = 4,
	INSET_LEFT = 4, -- the portrait frame's border, as ButtonFrameTemplate places its own inset
	INSET_RIGHT = 4,
}

local BANDS = ns.RESTOCK_WINDOW_BANDS

-- Shared by the list bar and the status line under it.
ns.RESTOCK_FOOTER_X = 16
-- The Restock List's status line, a table row's height, under the list bar.
ns.RESTOCK_STATUS_LINE_HEIGHT = 28

ns.RESTOCK_HEADER_CENTER_Y = -(BANDS.TITLE_HEIGHT + BANDS.CONTROLS_HEIGHT / 2)

--[[
    A portrait frame named name, titled "<title> // GtG" by the Menu-Kit's
    window title, read as the frame is made: the window's own name white, the
    slashes gray, the Short Name blue, as the Spell Book's title is. A client
    without the portrait template gets the plain frame and no portrait.
]]
function ns.CreateRestockerPortraitFrame(name, title)
	local template = ns.HasTemplate("PortraitFrameTemplate") and "PortraitFrameTemplate" or "BasicFrameTemplate"
	local frame = CreateFrame("Frame", name, UIParent, template)
	local text = ns.MenuKit.WindowTitle(title)
	if frame.SetTitle then
		frame:SetTitle(text)
	elseif frame.TitleText then
		frame.TitleText:SetText(text)
	end
	if frame.SetPortraitToAsset then
		frame:SetPortraitToAsset(ns.ICON_RESTOCKER)
	end
	return frame
end

-- noControls (Staples) puts the inset straight under the title bar; statusLine (Restock List) leaves room for it.
function ns.CreateRestockerBodyInset(frame, noControls, statusLine)
	local inset = CreateFrame("Frame", nil, frame, "InsetFrameTemplate3")
	local top = BANDS.TITLE_HEIGHT + (noControls and 0 or BANDS.CONTROLS_HEIGHT)
	local bottom = BANDS.FRAME_BORDER + BANDS.FOOTER_HEIGHT + (statusLine and ns.RESTOCK_STATUS_LINE_HEIGHT or 0)
	inset:SetPoint("TOPLEFT", frame, "TOPLEFT", BANDS.INSET_LEFT, -top)
	inset:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -BANDS.INSET_RIGHT, bottom)
	return inset
end

--[[
    A panel button for a header or footer, sized to its caption the way the
    Spell Book's Mark All Spells As Placed button is: its text plus room for the
    art's ends, at the controls row's height.
]]
local HEADER_BUTTON_HEIGHT = 22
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
    rather than collapsing the button.
]]
function ns.FitRestockerHeaderButton(button)
	local width = button:GetFontString() and button:GetFontString():GetStringWidth() or 0
	if width > 0 then
		button:SetWidth(width + HEADER_BUTTON_PADDING)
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
