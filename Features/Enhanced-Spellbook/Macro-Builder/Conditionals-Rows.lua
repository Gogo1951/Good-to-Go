local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor
local HideTooltip = ns.HideTooltip
local Widgets = ns.PanelWidgets
local Kit = ns.MenuKit
local Box, ShowTip = Widgets.Box, Widgets.ShowTip
local UI = ns.ConditionalsUI
local CurrentMacro, Change, RedrawPage, Update = UI.CurrentMacro, UI.Change, UI.RedrawPage, UI.Update

--[[
	The Conditionals panel's rows (Features/Enhanced-Spellbook/Macro-Builder/Conditionals-Panel.lua): a grip to drag a row up or down,
	one condition dropdown and a "+ And" button, or two joined by "and" with a button to remove the second, the
	spell the row casts and its remove button.
]]

local INNER_WIDTH = ns.DockedPanel.INNER_WIDTH
local ROW_HEIGHT, ROW_GAP = UI.ROW_HEIGHT, UI.ROW_GAP
local SLOT_ICON, TEXTURE_ARROW = Widgets.SLOT_ICON, UI.TEXTURE_ARROW
local DROPDOWN_MIN_WIDTH = 64
local SLOT_HEIGHT = Widgets.FIELD_HEIGHT -- as tall as the dropdowns beside it

local COLORS = Widgets.COLORS
local ROW_FILL, ROW_EDGE = COLORS.ROW_FILL, COLORS.ROW_EDGE
local ARROW_INK = COLORS.ARROW_INK
local SKIPPED_ALPHA = 0.5 -- a row the macro text leaves out (ns.ConditionalSkipReason)

-- The Conditionals panel as pick mode's owner (Features/Enhanced-Spellbook/Macro-Builder/Spell-Pick.lua): a row's spell slot, filled by ns.SetConditionalSpell.
local conditionals = {
	actionKey = "CONDITIONALS_ACTION_USE",
	cannotPickKey = "CONDITIONALS_CANNOT_PICK",
	pickOf = function(macro)
		return ns.ConditionalSpellOf(macro)
	end,
	apply = function(index, pick)
		Change(function(own)
			ns.SetConditionalSpell(own, index, pick)
		end)
	end,
	redraw = function()
		RedrawPage()
	end,
	update = function()
		Update()
	end,
}

--[[
	The owner reads the panel when pick mode starts: Conditionals-Panel.lua loads first, but builds its frame
	(UI.panel) only when the panel first opens.
]]
local function Conditionals()
	conditionals.panel = UI.panel
	return conditionals
end

function UI.IsPicking(index)
	return ns.IsPickingSpellFor(conditionals, index)
end

UI.SetPicking = function(index)
	ns.SetSpellPicking(index, Conditionals())
end
UI.PickOwner = Conditionals

-- A condition's label, or a question mark for a key this client doesn't know.
local function ConditionLabel(key)
	local condition = ns.ConditionRow(key)
	return condition and L[condition.labelKey] or "?"
end

local function RowAt(index)
	local macro = CurrentMacro()
	return macro, macro and ns.Conditionals(macro)[index]
end

-- The choices for a row's condition at place at: leaves out its other one and the one that can never match beside it.
local function ConditionChoices(index, at, closes)
	local macro, row = RowAt(index)
	if not row then
		return {}
	end
	local entries = {}
	local other = row.when[at == 1 and 2 or 1]
	local opposite = other and ns.ConditionRow(other) and ns.ConditionRow(other).opposite
	for _, condition in ipairs(ns.CONDITIONS) do
		local key = condition.key
		local current = row.when[at] == key
		if (current or ns.OffersCondition(key)) and key ~= other and key ~= opposite then
			local entry = {
				kind = "choice",
				left = ns.ConditionMenuLabel(condition),
				selected = current,
				closes = closes,
				onClick = function()
					Change(function(own)
						ns.SetConditionalCondition(own, index, at, key)
					end)
				end,
			}
			entries[#entries + 1] = entry
			-- gray while something else keeps it from being picked; a dropdown's list holds only its choices
			if not current and ns.ConditionBlockReason(macro, key) then
				entry.disabled = true
			end
		end
	end
	return entries
end

-- Read afresh each time the list opens; a pick closes it and the row redraws.
local function ConditionEntries(index, place)
	return ConditionChoices(index, place)
end

--[[
	The "+ And" button's list of choices for a second condition: Menu-Kit's dropdown list (Kit.CreateDropdownMenu),
	as the condition dropdowns open, made the first time it opens.
]]
local andMenu
local function OpenAndMenu(button, index)
	andMenu = andMenu or Kit.CreateDropdownMenu("GoodToGoConditionalsAndMenu")
	andMenu:Open(button, ConditionChoices(index, 2, true))
end

-- As wide as its name needs, so "Out Of Combat" reads whole and the spell slot keeps the rest of the row.
local function FitDropdown(width)
	return math.max(DROPDOWN_MIN_WIDTH, width)
end

local function CreateDropdown(row, place)
	local dropdown = Kit.CreateDropdownField(row, DROPDOWN_MIN_WIDTH, function()
		return ConditionEntries(row.index, place)
	end)
	dropdown:SetHeight(Widgets.FIELD_HEIGHT)
	dropdown:HookScript("OnClick", HideTooltip)
	dropdown:SetScript("OnEnter", function(self)
		local macro, conditional = RowAt(row.index)
		local key = conditional and conditional.when[place]
		local condition = key and ns.ConditionRow(key)
		if condition then
			local reason = ns.ConditionBlockReason(macro, key) or ns.ConditionalSkipReason(macro, row.index)
			ShowTip(self, L[condition.labelKey], L[condition.descKey], reason)
		end
	end)
	dropdown:SetScript("OnLeave", HideTooltip)
	return dropdown
end

local function CreateSlot(row)
	local slot = Widgets.CreateSlot(row, SLOT_HEIGHT, SLOT_ICON, 8, UI.PickOwner)
	--[[
		the spell's own tooltip, as a tile shows it, or what to do while the slot is empty; then why the row never
		casts, if it doesn't, and the clicks
	]]
	slot:SetScript("OnEnter", function(self)
		local macro, conditional = RowAt(row.index)
		if not conditional then
			return
		end
		local spellID = ns.ConditionalSpellID(conditional)
		if spellID then
			ns.SetTooltipOwner(self)
			GameTooltip:SetSpellByID(spellID)
		else
			Widgets.ShowSlotTip(self, L["CONDITIONALS_PICK_SPELL"], L["CONDITIONALS_SLOT_DESCRIPTION"])
		end
		local reason = ns.ConditionalSkipReason(macro, row.index)
		if reason then
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(GetColor("OFF") .. reason .. "|r", nil, nil, nil, true)
		end
		Widgets.AddSlotHints(UI.IsPicking(row.index), "CONDITIONALS_ACTION_DROP")
	end)
	return slot
end

-- The "+ And" text button after a row's one condition; a click lists the choices for a second.
local function CreateAddAnd(row)
	local button = CreateFrame("Button", nil, row)
	button.text = button:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	button.text:SetPoint("LEFT")
	button.text:SetText(GetColor("INFO") .. L["CONDITIONALS_AND_ADD"] .. "|r")
	button:SetSize(math.ceil(button.text:GetStringWidth()), Kit.ROW_HEIGHT)
	button:SetScript("OnClick", function(self)
		HideTooltip(self)
		OpenAndMenu(self, row.index)
	end)
	return button
end

local function CreateRow(parent, index)
	local row = CreateFrame("Frame", nil, parent)
	row.index = index
	row:SetHeight(ROW_HEIGHT)
	row:SetWidth(INNER_WIDTH)
	ns.DockedPanel.SetRowPoint(parent, row, (index - 1) * (ROW_HEIGHT + ROW_GAP))
	Box(row, ROW_FILL, ROW_EDGE)
	row.drop = Widgets.CreateDropWash(row)
	row.grip = Widgets.CreateGrip(row, UI.panel, "CONDITIONALS_REORDER_DESCRIPTION", function(from, to)
		Change(function(macro)
			ns.MoveConditional(macro, from, to)
		end)
	end, Update)
	row.first = CreateDropdown(row, 1)
	row.first:SetPoint("LEFT", row.grip, "RIGHT", 8, 0)
	row.addAnd = CreateAddAnd(row)
	row.addAnd:SetPoint("LEFT", row.first, "RIGHT", 8, 0)
	row.andText = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	row.andText:SetTextColor(unpack(ARROW_INK))
	row.andText:SetPoint("LEFT", row.first, "RIGHT", 8, 0)
	row.andText:SetText(L["CONDITIONALS_AND"])
	row.second = CreateDropdown(row, 2)
	row.second:SetPoint("LEFT", row.andText, "RIGHT", 8, 0)
	row.dropSecond = Widgets.CreateRemove(row, "CONDITIONALS_DROP_SECOND_DESCRIPTION", function()
		Change(function(own)
			ns.SetConditionalCondition(own, index, 2, nil)
		end)
	end)
	row.dropSecond:ClearAllPoints()
	row.dropSecond:SetPoint("LEFT", row.second, "RIGHT", 8, 0)
	row.arrow = row:CreateTexture(nil, "ARTWORK")
	row.arrow:SetTexture(TEXTURE_ARROW)
	row.arrow:SetVertexColor(unpack(ARROW_INK))
	row.arrow:SetSize(16, 16)
	row.remove = Widgets.CreateRemove(row, "CONDITIONALS_REMOVE_DESCRIPTION", function()
		Change(function(macro)
			ns.RemoveConditional(macro, index)
		end)
	end)
	row.slot = CreateSlot(row)
	row.slot:SetPoint("LEFT", row.arrow, "RIGHT", 8, 0)
	row.slot:SetPoint("RIGHT", row.remove, "LEFT", -4, 0)
	return row
end

--[[
	Draws a row: its conditions, "+ And" when it has one, the "and", second dropdown and its remove button when it
	has two, and its spell, or the slot waiting in pick mode, or the slot asking for one. A row the macro text
	leaves out (ns.ConditionalSkipReason) is drawn faded; its tooltips say why.
]]
local function UpdateRow(row, macro, conditional)
	row:SetAlpha(ns.ConditionalSkipReason(macro, row.index) and SKIPPED_ALPHA or 1)
	local when = conditional.when or {}
	Widgets.SetFieldLabel(row.first, ConditionLabel(when[1]), FitDropdown)
	local two = when[2] ~= nil
	row.addAnd:SetShown(not two)
	row.andText:SetShown(two)
	row.second:SetShown(two)
	row.dropSecond:SetShown(two)
	Widgets.SetFieldLabel(row.second, two and ConditionLabel(when[2]) or "", FitDropdown)
	row.arrow:ClearAllPoints()
	row.arrow:SetPoint("LEFT", two and row.dropSecond or row.addAnd, "RIGHT", 8, 0)
	local slot = row.slot
	if UI.IsPicking(row.index) then
		Widgets.DrawPickingSlot(slot)
	elseif ns.ConditionalHasSpell(conditional) then
		local name, rank = ns.ConditionalSpellName(conditional)
		local spellID = ns.ConditionalSpellID(conditional)
		Widgets.DrawSpellSlot(slot, spellID, name, rank)
	else
		Widgets.DrawEmptySlot(slot)
	end
end

UI.CreateRow, UI.UpdateRow = CreateRow, UpdateRow
