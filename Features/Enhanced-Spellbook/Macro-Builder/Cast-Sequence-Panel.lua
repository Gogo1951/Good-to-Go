local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor
local HideTooltip = ns.HideTooltip
local SettingsKey = ns.SettingsKey
local Docked = ns.DockedPanel
local Widgets = ns.PanelWidgets
local Kit = ns.MenuKit
local Box, ShowTip = Widgets.Box, Widgets.ShowTip

--[[
	The Cast Sequence panel, docked against the Spellbook window's right edge where the Conditionals panel docks
	(one at a time), and opened from a macro's menu.

	A step's spell slot takes a spell as a Conditionals row's does, by pick mode or a drag
	(Features/Enhanced-Spellbook/Macro-Builder/Spell-Pick.lua). Every change rebuilds the page (ns.RefreshSpellbookPage), which
	rewrites the macro; the panel holds its macro's settings key and finds it again after each refresh.
	The frame, its heading and footer are Features/Enhanced-Spellbook/Macro-Builder/Docked-Panel.lua, shared with the
	Conditionals panel, as are the controls in Features/Enhanced-Spellbook/Macro-Builder/Panel-Widgets.lua.

	The panel is as tall as the window and its footer grows with the macro text, so when the added steps don't all
	fit between the two, whole steps scroll by the mouse wheel, with a thumb beside them, as a long menu's rows do.
]]

local INNER_WIDTH = Docked.INNER_WIDTH
local SLOT_ICON = Widgets.SLOT_ICON
-- a 26 slot with 8 above and below; a tighter gap than a Conditionals row's, to leave the footer more room
local ROW_HEIGHT, ROW_GAP = 42, 4
local ROW_PITCH = ROW_HEIGHT + ROW_GAP
local NUMBER_WIDTH = 16
local SLOT_HEIGHT = Widgets.FIELD_HEIGHT -- as tall as the dropdowns under the steps
local SETTING_HEIGHT, SETTING_GAP, SETTING_LABEL_WIDTH = Widgets.FIELD_HEIGHT, 8, 160
local ADD_HEIGHT = 24
local ADD_TOP, ADD_BOTTOM = 4, 16 -- around the add button, the first on top of the last step's ROW_GAP
local WARNING_GAP = 8 -- the last setting to the warning under it
local FOOTER_CLEAR = 8 -- kept clear above the footer
local THUMB_WIDTH = 4

local COLORS = Widgets.COLORS
local PANEL_FILL = COLORS.PANEL_FILL
local ROW_FILL, ROW_EDGE = COLORS.ROW_FILL, COLORS.ROW_EDGE
local MUTED_INK, THUMB_INK = COLORS.MUTED_INK, COLORS.ARROW_INK
local BLOCKED_ALPHA = 0.5 -- the steps while something keeps the sequence from writing (ns.CastSequenceBlockReason)

local panel

--------------------------------------------------------------------------------
-- Changes
--------------------------------------------------------------------------------

-- The page macro the panel is open for, found again by its settings key, or nil once it has left the page.
local function CurrentMacro()
	return Docked.CurrentMacro(panel, ns.OffersCastSequence)
end

-- Runs a setter on the macro, set(macro), and rebuilds the page, which rewrites the macro and redraws the panel.
local function Change(set)
	Docked.Change(panel, ns.OffersCastSequence, set)
end

-- Whether the panel is open for a page macro, so its tile is outlined on the page.
function ns.IsCastSequencePanelFor(macro)
	return panel ~= nil and panel:IsShown() and ns.OffersCastSequence(macro) and SettingsKey(macro) == panel.key
end

-- Redraws the page's tiles, for their outline and pick-mode dimming, without rebuilding its macros.
local function RedrawPage()
	Docked.RedrawPage(panel)
end

local Update -- below; the rows and pick mode call it

-- The panel as pick mode's owner (Features/Enhanced-Spellbook/Macro-Builder/Spell-Pick.lua): a step's spell slot.
local owner = {
	actionKey = "CAST_SEQUENCE_ACTION_USE",
	cannotPickKey = "CAST_SEQUENCE_CANNOT_PICK",
	pickOf = function(macro)
		return ns.CastSequenceSpellOf(macro)
	end,
	apply = function(index, pick)
		Change(function(macro)
			ns.SetCastSequenceStepSpell(macro, index, pick)
		end)
	end,
	redraw = function()
		RedrawPage()
	end,
	update = function()
		Update()
	end,
}

--------------------------------------------------------------------------------
-- Pieces
--------------------------------------------------------------------------------

local function NumberText(row, number)
	local text = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	text:SetTextColor(unpack(MUTED_INK))
	text:SetWidth(NUMBER_WIDTH)
	text:SetJustifyH("CENTER")
	text:SetText(number)
	return text
end

-- entries() lists the field's choices as Menu-Kit entries, read each time its list opens.
local function CreateSetting(parent, labelKey, entries)
	local setting = CreateFrame("Frame", nil, parent)
	setting:SetSize(INNER_WIDTH, SETTING_HEIGHT)
	local label = setting:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	label:SetPoint("LEFT")
	label:SetWidth(SETTING_LABEL_WIDTH)
	label:SetJustifyH("LEFT")
	label:SetText(GetColor("TITLE") .. L[labelKey] .. "|r")
	local maxWidth = INNER_WIDTH - SETTING_LABEL_WIDTH
	setting.dropdown = Kit.CreateDropdownField(setting, maxWidth, entries)
	setting.dropdown:SetHeight(Widgets.FIELD_HEIGHT)
	setting.dropdown:SetPoint("LEFT", label, "RIGHT", 0, 0)
	setting.dropdown:HookScript("OnClick", HideTooltip)
	function setting:SetLabel(text)
		Widgets.SetFieldLabel(self.dropdown, text, function(width)
			return math.min(maxWidth, width)
		end)
	end
	return setting
end

--------------------------------------------------------------------------------
-- Menus
--------------------------------------------------------------------------------

local function EndEntries()
	local macro = CurrentMacro()
	if not macro then
		return {}
	end
	local entries = {}
	for _, choice in ipairs({
		{ false, "CAST_SEQUENCE_END_LOOP" },
		{ true, "CAST_SEQUENCE_END_STOP" },
	}) do
		local stops = choice[1]
		entries[#entries + 1] = {
			kind = "choice",
			left = L[choice[2]],
			selected = ns.CastSequenceStops(macro) == stops,
			onClick = function()
				Change(function(own)
					ns.SetCastSequenceStops(own, stops)
				end)
			end,
		}
	end
	return entries
end

local function SecondsLabel(seconds)
	return seconds and L["CAST_SEQUENCE_RESET_SECONDS_VALUE"]:format(seconds) or L["CAST_SEQUENCE_RESET_SECONDS_OFF"]
end

-- Most to least, as the field reads them, then Off gray under a gap, last.
local function SecondsEntries()
	local macro = CurrentMacro()
	if not macro then
		return {}
	end
	local current = ns.CastSequenceSeconds(macro) or false
	local function choice(seconds)
		local entry = {
			kind = "choice",
			left = SecondsLabel(seconds),
			selected = current == seconds,
			onClick = function()
				Change(function(own)
					ns.SetCastSequenceSeconds(own, seconds or nil)
				end)
			end,
		}
		if not seconds then
			entry.leftColor = "MUTED"
		end
		return entry
	end
	local entries = {}
	for index = #ns.CAST_SEQUENCE_SECONDS, 1, -1 do
		entries[#entries + 1] = choice(ns.CAST_SEQUENCE_SECONDS[index])
	end
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = choice(false)
	return entries
end

local function ResetEntries()
	local macro = CurrentMacro()
	if not macro then
		return {}
	end
	local entries = {}
	for _, reset in ipairs(ns.CAST_SEQUENCE_RESETS) do
		local key = reset.key
		entries[#entries + 1] = {
			kind = "toggle",
			left = L[reset.labelKey],
			on = ns.IsCastSequenceReset(macro, key),
			onClick = function()
				Change(function(own)
					ns.ToggleCastSequenceReset(own, key)
				end)
			end,
		}
	end
	return entries
end

-- The switches that are on, by their labels ("Target Changes, Combat Ends"); the seconds have their own row.
local function ResetLabel(macro)
	local labels = {}
	for _, reset in ipairs(ns.CAST_SEQUENCE_RESETS) do
		if ns.IsCastSequenceReset(macro, reset.key) then
			labels[#labels + 1] = L[reset.labelKey]
		end
	end
	return #labels > 0 and table.concat(labels, L["LIST_SEPARATOR"]) or L["CAST_SEQUENCE_RESET_NEVER"]
end

--------------------------------------------------------------------------------
-- Steps
--------------------------------------------------------------------------------

local function StepAt(index)
	local macro = CurrentMacro()
	return macro, macro and ns.CastSequenceSteps(macro)[index]
end

-- The first step, the macro's own spell: drawn muted, with no controls.
local function CreateFirst(parent)
	local row = CreateFrame("Frame", nil, parent)
	row:SetSize(INNER_WIDTH, ROW_HEIGHT)
	Docked.SetRowPoint(parent, row, 0)
	row:SetAlpha(0.8)
	row:EnableMouse(true)
	Box(row, PANEL_FILL, ROW_EDGE)
	local number = NumberText(row, "1")
	number:SetPoint("LEFT", Widgets.ROW_EDGE + Widgets.GRIP_WIDTH + 8, 0) -- in line with the steps' numbers, after their grips
	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(SLOT_ICON, SLOT_ICON)
	row.icon:SetPoint("LEFT", number, "RIGHT", 8, 0)
	local first = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	first:SetTextColor(unpack(MUTED_INK))
	first:SetPoint("RIGHT", -8, 0)
	first:SetText(L["CAST_SEQUENCE_FIRST"])
	row.text = row:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	row.text:SetPoint("LEFT", row.icon, "RIGHT", 8, 0)
	row.text:SetPoint("RIGHT", first, "LEFT", -8, 0)
	row.text:SetJustifyH("LEFT")
	row.text:SetWordWrap(false)
	row:SetScript("OnEnter", function(self)
		ShowTip(self, L["CAST_SEQUENCE_FIRST"], L["CAST_SEQUENCE_FIRST_DESCRIPTION"])
	end)
	row:SetScript("OnLeave", HideTooltip)
	return row
end

local function CreateSlot(row)
	local slot = Widgets.CreateSlot(row, SLOT_HEIGHT, SLOT_ICON, 8, function()
		return owner
	end)
	slot:SetScript("OnEnter", function(self)
		local _, step = StepAt(row.index)
		if not step then
			return
		end
		if step.spellID then
			ns.SetTooltipOwner(self)
			GameTooltip:SetSpellByID(step.spellID)
		else
			Widgets.ShowSlotTip(self, L["CONDITIONALS_PICK_SPELL"], L["CAST_SEQUENCE_SLOT_DESCRIPTION"])
		end
		Widgets.AddSlotHints(ns.IsPickingSpellFor(owner, row.index), "CAST_SEQUENCE_ACTION_DROP")
	end)
	return slot
end

local function CreateStep(parent, index)
	local row = CreateFrame("Frame", nil, parent)
	row.index = index
	row:SetSize(INNER_WIDTH, ROW_HEIGHT)
	Box(row, ROW_FILL, ROW_EDGE)
	row.drop = Widgets.CreateDropWash(row)
	row.grip = Widgets.CreateGrip(row, panel, "CAST_SEQUENCE_REORDER_DESCRIPTION", function(from, to)
		Change(function(macro)
			ns.MoveCastSequenceStep(macro, from, to)
		end)
	end, Update)
	local number = NumberText(row, tostring(index + 1))
	number:SetPoint("LEFT", row.grip, "RIGHT", 8, 0)
	row.remove = Widgets.CreateRemove(row, "CAST_SEQUENCE_REMOVE_DESCRIPTION", function()
		Change(function(macro)
			ns.RemoveCastSequenceStep(macro, index)
		end)
	end)
	row.slot = CreateSlot(row)
	row.slot:SetPoint("LEFT", number, "RIGHT", 8, 0)
	row.slot:SetPoint("RIGHT", row.remove, "LEFT", -4, 0)
	return row
end

local function UpdateStep(row, step, blocked)
	row:SetAlpha(blocked and BLOCKED_ALPHA or 1)
	local slot = row.slot
	if ns.IsPickingSpellFor(owner, row.index) then
		Widgets.DrawPickingSlot(slot)
	elseif step.spellID then
		local name, rank = ns.ConditionalSpellName(step)
		Widgets.DrawSpellSlot(slot, step.spellID, name, rank)
	else
		Widgets.DrawEmptySlot(slot)
	end
end

--[[
	Places the steps the panel has room for, from panel.scroll on, and hides the rest. below is the height of what
	sits between the steps and the footer. Returns how many it shows; all of them until the panel has been laid out.
]]
local function LayoutSteps(count, below)
	local shown = count
	local top, bottom = panel.first:GetTop(), panel.footer:GetTop()
	if top and bottom then
		local room = top - bottom - ROW_PITCH - below
		shown = math.min(count, math.max(1, math.floor(room / ROW_PITCH)))
	end
	local first = math.max(1, math.min(panel.scroll, count - shown + 1))
	panel.scroll = first
	for i, row in ipairs(panel.rows) do
		local visible = i >= first and i < first + shown
		row:SetShown(visible)
		if visible then
			Docked.SetRowPoint(panel, row, (i - first + 1) * ROW_PITCH)
		end
	end
	panel.scrolls = shown < count
	panel.thumb:SetShown(panel.scrolls)
	if panel.scrolls then
		local view = shown * ROW_PITCH - ROW_GAP
		panel.thumb:SetPoint(
			"TOPLEFT",
			panel.first,
			"BOTTOMRIGHT",
			(Docked.PADDING - THUMB_WIDTH) / 2,
			-(ROW_GAP + view * (first - 1) / count)
		)
		panel.thumb:SetHeight(view * shown / count)
	end
	return shown
end

--------------------------------------------------------------------------------
-- Panel
--------------------------------------------------------------------------------

-- Closes the panel once its macro has left the page.
Update = function()
	if not panel or not panel:IsShown() then
		return
	end
	local macro = CurrentMacro()
	if not macro then
		panel:Hide()
		return
	end
	Docked.SetHeading(panel, macro, "CAST_SEQUENCE_TITLE")
	local blocked = ns.CastSequenceBlockReason(macro)
	local own = ns.CastSpellName(macro)
	panel.first.icon:SetTexture(C_Spell.GetSpellTexture(own) or macro.icon or ns.QUESTION_MARK_ICON)
	panel.first.text:SetText(GetColor("TITLE") .. own .. "|r")
	local steps = ns.CastSequenceSteps(macro)
	for i, step in ipairs(steps) do
		UpdateStep(panel.rows[i], step, blocked)
	end
	local warning = blocked
		or (ns.CastSequenceStops(macro) and not ns.CastSequenceResetText(macro) and L["CAST_SEQUENCE_STOP_NO_RESET"])
	panel.warning:SetShown(warning ~= nil and warning ~= false)
	panel.warning:SetText(warning and GetColor("OFF") .. warning .. "|r" or "")
	-- before the steps, which get the room it leaves
	Docked.UpdateFooter(panel.footer, macro)

	local below = ADD_TOP + ADD_HEIGHT + ADD_BOTTOM + 3 * SETTING_HEIGHT + 2 * SETTING_GAP + FOOTER_CLEAR
	if warning then
		below = below + WARNING_GAP + math.ceil(panel.warning:GetStringHeight())
	end
	local y = (LayoutSteps(#steps, below) + 1) * ROW_PITCH + ADD_TOP
	Docked.SetRowPoint(panel, panel.add, y)
	panel.add:SetEnabled(#steps < ns.CAST_SEQUENCE_MAX_STEPS)
	y = y + ADD_HEIGHT + ADD_BOTTOM
	Docked.SetRowPoint(panel, panel.finish, y)
	panel.finish:SetLabel(L[ns.CastSequenceStops(macro) and "CAST_SEQUENCE_END_STOP" or "CAST_SEQUENCE_END_LOOP"])
	y = y + SETTING_HEIGHT + SETTING_GAP
	Docked.SetRowPoint(panel, panel.reset, y)
	panel.reset:SetLabel(ResetLabel(macro))
	y = y + SETTING_HEIGHT + SETTING_GAP
	Docked.SetRowPoint(panel, panel.seconds, y)
	panel.seconds:SetLabel(SecondsLabel(ns.CastSequenceSeconds(macro)))
	Docked.SetRowPoint(panel, panel.warning, y + SETTING_HEIGHT + WARNING_GAP)
end

local function CreatePanel(page)
	panel = Docked.Create(page, "GoodToGoCastSequencePanel", "CAST_SEQUENCE_HINT")
	owner.panel = panel

	panel.first = CreateFirst(panel)
	panel.rows = {}
	for i = 1, ns.CAST_SEQUENCE_MAX_STEPS do
		panel.rows[i] = CreateStep(panel, i)
	end
	panel.scroll = 1 -- the first added step shown
	panel.thumb = panel:CreateTexture(nil, "ARTWORK")
	panel.thumb:SetWidth(THUMB_WIDTH)
	panel.thumb:SetColorTexture(unpack(THUMB_INK))
	panel:EnableMouseWheel(true)
	-- not while a step is dragged, whose row would move out from under the cursor
	panel:SetScript("OnMouseWheel", function(self, delta)
		if self.scrolls and not self.dragFrom then
			self.scroll = self.scroll - delta
			Update()
		end
	end)
	panel.add = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	panel.add:SetSize(160, ADD_HEIGHT)
	panel.add:SetText(L["CAST_SEQUENCE_ADD"])
	panel.add:SetMotionScriptsWhileDisabled(true)
	-- the new step has no spell yet, so pick mode starts for it at once
	panel.add:SetScript("OnClick", function()
		ns.CancelSpellPick()
		panel.scroll = ns.CAST_SEQUENCE_MAX_STEPS -- the end, so the new step is in view
		Change(ns.AddCastSequenceStep)
		local macro = CurrentMacro()
		local steps = macro and ns.CastSequenceSteps(macro) or {}
		if #steps > 0 and not steps[#steps].spellID and not InCombatLockdown() then
			ns.StartSpellPick(owner, #steps)
		end
	end)
	panel.add:SetScript("OnEnter", function(self)
		ShowTip(
			self,
			L["CAST_SEQUENCE_ADD"],
			L["CAST_SEQUENCE_ADD_DESCRIPTION"],
			L["CAST_SEQUENCE_ADD_LIMIT"]:format(ns.CAST_SEQUENCE_MAX_STEPS),
			-- silver while there's room, red once the panel is full
			self:IsEnabled() and "HELP" or "OFF"
		)
	end)
	panel.add:SetScript("OnLeave", HideTooltip)
	panel.finish = CreateSetting(panel, "CAST_SEQUENCE_END", EndEntries)
	panel.reset = CreateSetting(panel, "CAST_SEQUENCE_RESET", ResetEntries)
	panel.seconds = CreateSetting(panel, "CAST_SEQUENCE_RESET_SECONDS_MENU", SecondsEntries)
	panel.warning = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	panel.warning:SetWidth(INNER_WIDTH)
	panel.warning:SetJustifyH("LEFT")
	panel.footer = Docked.CreateFooter(panel)
end

-- Opens the panel for a page macro (from its menu), or moves it to that macro when it is open for another.
function ns.ShowCastSequencePanel(macro, page)
	if not ns.OffersCastSequence(macro) then
		return
	end
	if not panel then
		CreatePanel(page)
	end
	ns.CancelSpellPick()
	-- one panel docks at a time: the Conditionals panel makes way
	ns.HideConditionalsPanel()
	panel.key = SettingsKey(macro)
	panel.scroll = 1
	panel:Show()
	RedrawPage()
	Update()
end

-- Closes the panel, for the window's switch to another tab and the Conditionals panel opening.
function ns.HideCastSequencePanel()
	if panel then
		panel:Hide()
	end
end

-- The rebuild makes the page's macros afresh.
ns.OnSpellbookPageRefreshed(function(page)
	if panel and panel.page == page then
		Update()
	end
end)
