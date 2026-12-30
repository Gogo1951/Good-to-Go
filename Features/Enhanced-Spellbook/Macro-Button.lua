local _, ns = ...
local BODY = ns.COLORS_RGB.BODY
local L = ns.L
local GetColor = ns.GetColor
local HideTooltip = ns.HideTooltip

--[[
	One macro's tile on the spellbook page: its icon, its name with its note under it (the rank and the options
	that are on, worded by Features/Enhanced-Spellbook/Macro-Button-Notes.lua), the glow while it isn't on the bars, its tooltip, and the click, drag and right-click that
	place it or open its menu (Features/Enhanced-Spellbook/Macro-Menu.lua). Features/Enhanced-Spellbook/Spellbook-Page.lua lays the tiles out.
]]

local TILE_WIDTH, TILE_HEIGHT, ICON_SIZE = 224, 32, 32
ns.TILE_WIDTH, ns.TILE_HEIGHT = TILE_WIDTH, TILE_HEIGHT

local INK_COLOR = ns.INK_COLOR
local INFO = ns.COLORS_RGB.INFO
local EDITING_FILL_ALPHA = 0.12 -- the wash inside the outline on the tile the Conditionals panel is open for
local PICK_DIMMED_ALPHA = 0.35 -- a tile pick mode can't take
local FADED_INK_COLOR = ns.FADED_INK_COLOR

--[[
	The native spell item's atlases (Camelot's SpellBookItemTemplate, read in game), whose anchors are offsets
	from its icon. Each falls back to an old file texture, sized from the icon, if this build lacks the atlas.
]]
local ATLAS_FRAME = "spellbook-item-iconframe"
local ATLAS_FRAME_INACTIVE = "spellbook-item-iconframe-inactive"
local ATLAS_FRAME_HOVER = "spellbook-item-iconframe-hover"
local ATLAS_GLOW = "spellbook-item-unassigned-glow"
local ATLAS_MASK = "spellbook-item-spellicon-mask"

local function HasAtlas(atlas)
	return C_Texture.GetAtlasInfo(atlas) ~= nil
end

-- Stretches texture over the icon, grown by the given insets (left, top, right, bottom).
local function SetAroundIcon(texture, icon, left, top, right, bottom)
	texture:ClearAllPoints()
	texture:SetPoint("TOPLEFT", icon, "TOPLEFT", -left, top)
	texture:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", right, -bottom)
end

-- Returns true when the atlas was used.
local function SetAtlasOr(texture, atlas, file, scale, icon)
	if HasAtlas(atlas) then
		texture:SetAtlas(atlas, false)
		return true
	end
	if file then
		texture:SetTexture(file)
		texture:SetSize(ICON_SIZE * scale, ICON_SIZE * scale)
		texture:SetPoint("CENTER", icon)
	end
	return false
end

--[[
	The spell whose own tooltip heads the macro's: the rank a macro is fixed to (ns.FixedRankID: a rank's own
	macro, or one set to a rank in its options), else a learned spell by name, so its highest known rank, an
	unlearned one by its ID. Nil when there's none, as for a consumable, which leads with its item's. The ranks
	the tooltip lists (ns.AddSpellRanksTooltip) mark this one.
]]
local function TooltipSpellID(macro)
	if macro.consumable then
		return nil
	elseif macro.unlearned then
		return macro.spellID
	end
	local fixedID = not macro.rangedAttacks and ns.FixedRankID(macro)
	if fixedID then
		return fixedID
	end
	local name = macro.name
	if macro.rangedAttacks then
		name = ns.CastSpellName(macro) -- the Shoot macro shows the attack for the weapon equipped
	end
	local info = name and C_Spell.GetSpellInfo(name)
	return info and info.spellID or macro.spellID
end

local function MenuOpen()
	return ns.IsMacroMenuPanelsShown() or (Menu ~= nil and Menu.GetManager ~= nil and Menu.GetManager():IsAnyMenuOpen())
end

-- Asks before a reset that clears what was built by hand; the reset itself is the popup's data.
StaticPopupDialogs.GOODTOGO_RESET_MACRO = {
	text = "%s",
	button1 = RESET,
	button2 = CANCEL,
	OnAccept = function(_self, reset)
		reset()
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

-- Asks before a delete that clears what was built by hand or removes a Duplicate; the delete itself is the popup's data.
StaticPopupDialogs.GOODTOGO_DELETE_MACRO = {
	text = "%s",
	button1 = L["MENU_DELETE"],
	button2 = CANCEL,
	OnAccept = function(_self, delete)
		delete()
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

-- The question and what else goes with it, a blank line between, or the question alone with no note; reset runs on Reset.
function ns.AskBeforeMacroReset(question, note, reset)
	StaticPopup_Show("GOODTOGO_RESET_MACRO", note and question .. "\n\n" .. note or question, nil, reset)
end

-- What a reset or a delete clears that the player built by hand, as the popup's note; nil for neither.
local function BuiltByHandNote(macro)
	local conditionals = #ns.Conditionals(macro) > 0
	local sequence = #ns.CastSequenceSteps(macro) > 0
	if conditionals and sequence then
		return L["POPUP_RESET_MACRO_BOTH"]
	elseif conditionals then
		return L["POPUP_RESET_MACRO_CONDITIONALS"]
	elseif sequence then
		return L["POPUP_RESET_MACRO_SEQUENCE"]
	end
	return nil
end

--[[
	Middle-click's reset and the spell menu's Reset Macro Options: at once, with one chat line saying so. A macro
	with Conditionals or a Cast Sequence asks first, and is found again on the answer (ns.PageMacroByKey).
]]
function ns.ResetMacroToDefaults(macro)
	local name = macro.label or macro.name
	local function reset(target)
		ns.ResetMacroSettings(target)
		ns:RefreshMacros()
		ns:PrintMessage(L["CHAT_MACRO_OPTIONS_RESET"]:format(name))
	end
	local note = BuiltByHandNote(macro)
	if not note then
		reset(macro)
		return
	end
	local key = ns.SettingsKey(macro)
	ns.AskBeforeMacroReset(L["POPUP_RESET_MACRO"]:format(name), note, function()
		local target = ns.PageMacroByKey(key)
		if target then
			reset(target)
		end
	end)
end

--[[
	The spell menu's Delete, on page: at once, unless the macro has Conditionals or a Cast Sequence or is a
	Duplicate, which asks first and is found again on the answer (ns.PageMacroByKey). A delete that can't run now
	says so instead of asking (ns.IsMacroDeleteRefused).
]]
function ns.DeleteMacroFromMenu(macro, page)
	local function delete(target)
		ns.DeletePageMacro(target)
		ns.RefreshSpellbookPage(page)
	end
	local note = BuiltByHandNote(macro)
	if not (note or macro.copy) then
		delete(macro)
		return
	end
	if ns.IsMacroDeleteRefused() then
		return
	end
	local question = L["POPUP_DELETE_MACRO"]:format(macro.label or macro.name)
	if note then
		question = question .. "\n\n" .. note
	end
	local key = ns.SettingsKey(macro)
	StaticPopup_Show("GOODTOGO_DELETE_MACRO", question, nil, function()
		local target = ns.PageMacroByKey(key)
		if target then
			delete(target)
		end
	end)
end

-- Tiles are reused across refreshes; SetMacro points one at a macro.
local function CreateMacroButton(parent)
	local button = CreateFrame("Button", nil, parent)
	button:SetSize(TILE_WIDTH, TILE_HEIGHT)
	button.icon = button:CreateTexture(nil, "ARTWORK", nil, -1)
	button.icon:SetSize(ICON_SIZE, ICON_SIZE)
	button.icon:SetPoint("LEFT", 0, 0)
	if HasAtlas(ATLAS_MASK) then
		local mask = button:CreateMaskTexture()
		mask:SetAtlas(ATLAS_MASK, false)
		mask:SetAllPoints(button.icon)
		button.icon:AddMaskTexture(mask)
	end
	-- the frame's curl hangs off the icon's bottom left
	button.border = button:CreateTexture(nil, "OVERLAY", nil, 1)
	if SetAtlasOr(button.border, ATLAS_FRAME, "Interface\\Buttons\\UI-Quickslot2", 1.6, button.icon) then
		SetAroundIcon(button.border, button.icon, 11, 3, 3, 8)
	end
	-- glow on a macro that isn't on the action bars yet, like the native page's unassigned spells
	button.glow = button:CreateTexture(nil, "OVERLAY", nil, 5)
	if SetAtlasOr(button.glow, ATLAS_GLOW, "Interface\\Buttons\\UI-ActionButton-Border", 1.8, button.icon) then
		SetAroundIcon(button.glow, button.icon, 5, 4, 4, 4)
	else
		button.glow:SetBlendMode("ADD")
		button.glow:SetVertexColor(1, 0.82, 0) -- the texture is white; Blizzard tints it per use
	end
	button.glow:Hide()
	--[[
		the outline and wash on the tile the Conditionals or Cast Sequence panel is open for
		(Features/Enhanced-Spellbook/Macro-Builder/Conditionals-Panel.lua, Features/Enhanced-Spellbook/Macro-Builder/Cast-Sequence-Panel.lua), as textures of the
		tile's own, so the wash sits under its icon and name
	]]
	button.editing = {}
	local wash = button:CreateTexture(nil, "BACKGROUND", nil, -8)
	wash:SetColorTexture(INFO.r, INFO.g, INFO.b, EDITING_FILL_ALPHA)
	wash:SetPoint("TOPLEFT", -4, 4)
	wash:SetPoint("BOTTOMRIGHT", 4, -4)
	button.editing[1] = wash
	for _, edge in ipairs({
		{ "TOPLEFT", "TOPRIGHT", "SetHeight" },
		{ "BOTTOMLEFT", "BOTTOMRIGHT", "SetHeight" },
		{ "TOPLEFT", "BOTTOMLEFT", "SetWidth" },
		{ "TOPRIGHT", "BOTTOMRIGHT", "SetWidth" },
	}) do
		local line = button:CreateTexture(nil, "OVERLAY", nil, 7)
		line:SetColorTexture(INFO.r, INFO.g, INFO.b)
		line:SetPoint(edge[1], wash, edge[1])
		line:SetPoint(edge[2], wash, edge[2])
		line[edge[3]](line, 2)
		button.editing[#button.editing + 1] = line
	end
	-- fades in and out like the spellbook's glow on new spells; UpdateGlow starts it
	button.pulse = button.glow:CreateAnimationGroup()
	button.pulse:SetLooping("BOUNCE")
	local fade = button.pulse:CreateAnimation("Alpha")
	fade:SetFromAlpha(1)
	fade:SetToAlpha(0.2)
	fade:SetDuration(0.5)
	fade:SetSmoothing("IN_OUT")
	local highlight = button:CreateTexture(nil, "HIGHLIGHT")
	if HasAtlas(ATLAS_FRAME_HOVER) then
		highlight:SetAtlas(ATLAS_FRAME_HOVER, false)
	else
		highlight:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
		highlight:SetBlendMode("ADD")
	end
	SetAroundIcon(highlight, button.icon, 2, 2, 2, 2)

	--[[
		the name in dark ink, without the font's shadow, which reads as a smudge on parchment; always high by the
		icon, so it sits in the same place with a note under it or none
	]]
	button.name = button:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	button.name:SetShadowOffset(0, 0)
	button.name:SetPoint("TOPLEFT", button.icon, "TOPRIGHT", 8, -2)
	button.name:SetPoint("TOPRIGHT", button, "TOPRIGHT", 0, -2)
	button.name:SetJustifyH("LEFT")
	button.name:SetWordWrap(false)
	--[[
		the note under it, in faded ink on the parchment, its line's box level with the icon's bottom
	]]
	button.subText = button:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	button.subText:SetShadowOffset(0, 0)
	button.subText:SetPoint("BOTTOMLEFT", button.icon, "BOTTOMRIGHT", 8, 0)
	button.subText:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 0, 0)
	button.subText:SetJustifyH("LEFT")
	button.subText:SetWordWrap(false)

	button:RegisterForDrag("LeftButton")
	button:SetScript("OnDragStart", function(self)
		ns.PickupMacro(self.macro)
	end)
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
	button:SetScript("OnClick", function(self, mouseButton)
		--[[
			while the Conditionals or Cast Sequence panel waits for a spell (Features/Enhanced-Spellbook/Macro-Builder/Spell-Pick.lua),
			a click gives it this one and any other button cancels; a drag still places the macro
		]]
		if ns.IsPickingSpell() then
			HideTooltip(self)
			if mouseButton == "LeftButton" then
				ns.PickSpell(self.macro)
			else
				ns.CancelSpellPick()
			end
			return
		end
		if mouseButton == "RightButton" then
			HideTooltip(self)
			ns.ShowMacroMenu(self)
		elseif mouseButton == "MiddleButton" then
			if ns.HasOptions(self.macro) then
				HideTooltip(self)
				ns.ResetMacroToDefaults(self.macro)
			end
		else
			ns.PickupMacro(self.macro)
		end
	end)
	button:SetScript("OnEnter", function(self)
		-- an open menu stands alone: no macro's tooltip shows over or beside it
		if MenuOpen() then
			return
		end
		ns.SetTooltipOwner(self)
		--[[
			the spell's own tooltip (a consumable's item's) comes first, then its ranks and the level each needs
			("Immolate Ranks … GtG", Features/Enhanced-Spellbook/Spell-Ranks-Tooltip.lua), then the macro as a block of our own
			("Immolate Macro … GtG")
		]]
		local spellID = TooltipSpellID(self.macro)
		if self.macro.itemLink then
			GameTooltip:SetHyperlink(self.macro.itemLink)
		elseif spellID then
			-- the tile adds its own ranks, marking the rank it casts, so the tooltip hook (Spell-Ranks-Tooltip.lua) stays out
			ns.spellTooltipHasOwnRanks = true
			GameTooltip:SetSpellByID(spellID)
			if GameTooltip:NumLines() == 0 then
				GameTooltip:SetHyperlink("spell:" .. spellID)
			end
			ns.spellTooltipHasOwnRanks = nil
			if not self.macro.consumable and ns.AddSpellRanksTooltip then
				ns.AddSpellRanksTooltip(spellID, nil, GameTooltip:NumLines() > 0)
			end
		end
		if GameTooltip:NumLines() > 0 then
			GameTooltip:AddLine(" ")
		end
		ns.AddSpellbookTooltipTitle(L["TOOLTIP_MACRO_HEADING"]:format(self.macro.label or self.macro.name))
		-- the body, straight under the title: what the macro does beyond its text, then the text
		local notes = {}
		if not self.macro.consumable then
			notes[#notes + 1] = ns.MacroOptionsOnLine(self.macro)
		end
		for _, note in ipairs(notes) do
			GameTooltip:AddLine(note, nil, nil, nil, true)
		end
		GameTooltip:AddLine(ns.UntaggedBody(self.macro.body), BODY.r, BODY.g, BODY.b, true)
		GameTooltip:AddLine(" ")
		-- a consumable's class notes, as the mini-map button's tooltip shows them ("Mage", Food & Water Macros)
		if self.macro.consumable and ns.AddConsumableMacroNotes(GameTooltip, self.macro.type) then
			GameTooltip:AddLine(" ")
		end
		if self.blockReason == "long" then
			local line = L["TOOLTIP_TOO_LONG"]:format(self.blockLength, ns.MACRO_BODY_MAX_LENGTH)
			GameTooltip:AddLine(GetColor("OFF") .. line .. "|r", nil, nil, nil, true)
			GameTooltip:AddLine(" ")
		elseif self.macro.unlearned then
			GameTooltip:AddLine(GetColor("OFF") .. L["TOOLTIP_NOT_LEARNED"] .. "|r", nil, nil, nil, true)
			local when = self.macro.learnTalent and L["TOOLTIP_LEARN_TALENT"]
				or self.macro.learnLevel and L["TOOLTIP_LEARN_LEVEL"]:format(self.macro.learnLevel)
			if when then
				GameTooltip:AddLine(GetColor("HELP") .. when .. "|r", nil, nil, nil, true)
			end
			GameTooltip:AddLine(" ")
		elseif self.glow:IsShown() then
			GameTooltip:AddLine(GetColor("HELP") .. L["TOOLTIP_NOT_ON_BARS"] .. "|r", nil, nil, nil, true)
			GameTooltip:AddLine(" ")
		end
		-- in pick mode a click picks the spell, or can't, and a right-click cancels
		if ns.IsPickingSpell() then
			if ns.PickSpellOf(self.macro) then
				ns.AddSpellbookClickLine(ns.PickActionText(), L["TOOLTIP_KEY_CLICK"])
			else
				GameTooltip:AddLine(GetColor("OFF") .. ns.CannotPickText() .. "|r", nil, nil, nil, true)
			end
			ns.AddSpellbookClickLine(L["CONDITIONALS_ACTION_CANCEL"], L["TOOLTIP_KEY_RIGHT_CLICK"])
			GameTooltip:Show()
			return
		end
		ns.AddSpellbookClickLine(L["TOOLTIP_ACTION_PLACE_ON_BAR"], L["TOOLTIP_KEY_CLICK_DRAG"])
		if ns.HasOptions(self.macro) then
			ns.AddSpellbookClickLine(L["TOOLTIP_ACTION_MACRO_OPTIONS"], L["TOOLTIP_KEY_RIGHT_CLICK"])
			ns.AddSpellbookClickLine(L["TOOLTIP_ACTION_RESET_OPTIONS"], L["TOOLTIP_KEY_MIDDLE_CLICK"])
		elseif self.macro.consumable then
			ns.AddSpellbookClickLine(L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"], L["TOOLTIP_KEY_RIGHT_CLICK"])
		end
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", HideTooltip)
	button:SetScript("OnHide", HideTooltip)
	return button
end

--[[
	Whether a macro glows: learned but not on the bars (from ns.ScanActionBars). The stance bar's forms
	(noGlow) and macros marked placed never glow.
]]
function ns.MacroGlows(macro, bars)
	return not macro.noGlow
		and not macro.unlearned
		and not ns.IsMarkedPlaced(macro)
		and not ns.IsOnActionBars(macro, bars)
end

--[[
	Whether any macro the page can list glows, on any page, which is when Mark All Spells as Placed has work to
	do. A hidden one (a replaced spell in its group, a folded profession or ranged attack) is on no page.
]]
function ns.AnyMacroGlows(bars)
	for _, macro in ipairs(ns.macros) do
		if not macro.hidden and ns.MacroGlows(macro, bars) then
			return true
		end
	end
	for _, macro in ipairs(ns.ConsumablePageMacros()) do
		if ns.MacroGlows(macro, bars) then
			return true
		end
	end
	return false
end

local function UpdateGlow(button, bars)
	local shown = ns.MacroGlows(button.macro, bars)
	button.glow:SetShown(shown)
	if not shown then
		button.pulse:Stop()
	elseif not button.pulse:IsPlaying() then
		button.pulse:Play()
	end
end

--[[
	The note under the name, or nil for none: why the page can't place the macro, in red; else a consumable's
	Dynamic Item (and Dynamic Rank, when the class also casts it),
	the rank and the options that are on (ns.MacroOptionSubText in Macro-Button-Notes.lua), when an unlearned spell can be learned, or the spell's own subtext as the game's spellbook shows it ("Racial").
]]
local function NoteText(button, macro)
	if button.blockReason then
		return GetColor("OFF") .. L["SUBTEXT_TOO_LONG"] .. "|r"
	elseif macro.consumable then
		return L[macro.dynamicRank and "SUBTEXT_DYNAMIC_RANK_ITEM" or "SUBTEXT_DYNAMIC_ITEM"]
	end
	--[[
		a learned spell with ranks ("Rank 4") leads with "Max Rank", since the macro casts the highest rank known,
		unless it is set to a fixed or dynamic rank, which names its own
	]]
	local spellID = TooltipSpellID(macro)
	local spellSubText = spellID and C_Spell.GetSpellSubtext(spellID) or ""
	local maxRank = not macro.unlearned
		and spellSubText:match("%d")
		and not ns.FixedRank(macro)
		and not ns.IsOptionOn(macro, "targetRank")
	local lead = maxRank and (ns.LearnableRankNote(macro) or L["SUBTEXT_MAX_RANK"]) or nil
	local subText = ns.MacroOptionSubText(macro, lead)
	if subText then
		return subText
	elseif macro.unlearned and (macro.learnTalent or macro.learnLevel) then
		-- when it can be learned, in place of its "Rank 1"
		return macro.learnTalent and L["SUBTEXT_TALENT"] or L["SUBTEXT_LEARN_LEVEL"]:format(macro.learnLevel)
	elseif spellSubText ~= "" then
		return spellSubText
	end
	return nil
end

--[[
	bars is a ns.ScanActionBars() result, read here when nil. A spell's rank macros share its name, told
	apart by their notes ("Rank 3").
]]
local function SetMacro(button, macro, bars)
	-- Consumable Macros rewrites a consumable's macro as the bags change, so its item is read again at each draw
	if macro.consumable then
		ns.ReadConsumableMacro(macro)
	end
	button.macro = macro
	button.blockReason, button.blockLength = ns.MacroBlockReason(macro)
	UpdateGlow(button, bars or ns.ScanActionBars())
	button.icon:SetTexture(macro.icon)
	button.icon:SetDesaturated(macro.unlearned == true)
	local frameAtlas = macro.unlearned and ATLAS_FRAME_INACTIVE or ATLAS_FRAME
	if HasAtlas(frameAtlas) then
		button.border:SetAtlas(frameAtlas, false)
	end
	-- a Duplicate copy shows its number, a profession its specialization; rank versions keep the spell's name
	button.name:SetText(macro.label or macro.name)
	button.name:SetTextColor(unpack(macro.unlearned and FADED_INK_COLOR or INK_COLOR))
	button.subText:SetText(NoteText(button, macro))
	button.subText:SetTextColor(unpack(FADED_INK_COLOR))
	local editing = ns.IsConditionalsPanelFor(macro) or (ns.IsCastSequencePanelFor and ns.IsCastSequencePanelFor(macro))
	for _, texture in ipairs(button.editing) do
		texture:SetShown(editing)
	end
	button:SetAlpha(ns.IsPickingSpell() and not ns.PickSpellOf(macro) and PICK_DIMMED_ALPHA or 1)
end

ns.CreateMacroButton = CreateMacroButton
ns.UpdateMacroGlow = UpdateGlow
ns.SetMacroButton = SetMacro
