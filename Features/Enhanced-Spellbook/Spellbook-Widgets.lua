local _, ns = ...
local TEXT = ns.COLORS_RGB.TEXT
local HasTemplate = ns.HasTemplate

--[[
	The controls both of the Spell Book window's controls rows are built from: the Spell Book page's
	(Features/Enhanced-Spellbook/Spellbook-Controls.lua) and the What's Next? tab's
	(Features/Enhanced-Spellbook/Whats-Next/Whats-Next-Controls.lua).
]]

-- The window's bands, in UI units from its edges, as Features/Enhanced-Spellbook/Spellbook-Page.lua sets them.
local TITLE_HEIGHT, CONTROLS_HEIGHT = ns.SPELLBOOK_TITLE_HEIGHT, ns.SPELLBOOK_CONTROLS_HEIGHT
local CONTROLS_LEFT = ns.MenuKit.WINDOW_EDGE -- the plate's text edge

--[[
	ElvUI's Skins module is another add-on's API, so each call is guarded: a change to it leaves a control in
	the default art instead of breaking the page.
]]
local function ApplyElvUISkin(page)
	local elv = ElvUI and ElvUI[1]
	local skins = elv and elv.GetModule and elv:GetModule("Skins", true)
	if not skins then
		return
	end
	pcall(skins.HandleEditBox, skins, page.filterBox)
	pcall(skins.HandleButton, skins, page.markPlaced)
	pcall(skins.HandleButton, skins, page.trainAll)
end

--[[
	setup(owner, root) lists the choices with root:CreateRadio(label, isOn, onPick), and root:CreateSpacer() for a gap
	between them, as the game's menus are described.
]]
local function Choices(owner, setup)
	local entries, root = {}, {}
	function root.CreateRadio(_, label, isOn, onPick)
		entries[#entries + 1] = { kind = "choice", left = label, selected = isOn() and true or false, onClick = onPick }
	end
	function root.CreateSpacer()
		entries[#entries + 1] = { kind = "spacer" }
	end
	setup(owner, root)
	return entries
end

-- The kit's own field and list (Kit.CreateDropdownField); the caller writes the pick on it with SetText.
local function CreateDropdown(parent, width, setup)
	local field
	field = ns.MenuKit.CreateDropdownField(parent, width, function()
		return Choices(field, setup)
	end)
	return field
end

--[[
	The filter box at the controls row's left, with hint as its hint, calling onChange(text) with the trimmed
	text as it is typed. Its hint is white, readable on the dark box ElvUI or the default art gives it, and
	clears as soon as the box takes the cursor rather than once something is typed.
]]
local function CreateFilterBox(page, hint, onChange)
	local filterBox
	if HasTemplate("SearchBoxTemplate") then
		filterBox = CreateFrame("EditBox", nil, page, "SearchBoxTemplate")
	else
		filterBox = CreateFrame("EditBox", nil, page, "InputBoxTemplate")
	end
	filterBox:SetAutoFocus(false)
	filterBox:SetSize(160, 20)
	filterBox:SetPoint("LEFT", page, "TOPLEFT", CONTROLS_LEFT, -(TITLE_HEIGHT + CONTROLS_HEIGHT / 2))
	local instructions = filterBox.Instructions
	if instructions then
		instructions:SetText(hint)
		instructions:SetTextColor(TEXT.r, TEXT.g, TEXT.b)
		filterBox:HookScript("OnEditFocusGained", function()
			instructions:Hide()
		end)
		filterBox:HookScript("OnEditFocusLost", function(self)
			instructions:SetShown(self:GetText() == "")
		end)
	end
	filterBox:HookScript("OnTextChanged", function(self)
		-- the template shows the hint again whenever the box empties, even with the cursor in it
		if instructions and self:HasFocus() then
			instructions:Hide()
		end
		onChange(ns.TrimText(self:GetText()))
	end)
	return filterBox
end

ns.CreateSpellbookFilterBox = CreateFilterBox
ns.CreateSpellbookDropdown = CreateDropdown
ns.ApplySpellbookElvUISkin = ApplyElvUISkin
