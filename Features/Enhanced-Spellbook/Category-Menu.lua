local _, ns = ...
local L = ns.L
-- Shared with the macro's own menu (Features/Enhanced-Spellbook/Menu-Utilities.lua, loaded before both).
local OptionNote, NOTES = ns.MenuOptionNote, ns.MENU_NOTES
local COMBAT, REPEAT, FIRST, ERRORS = ns.MENU_COMBAT, ns.MENU_REPEAT, ns.MENU_FIRST, ns.MENU_ERRORS

--[[
	A category's options menu, from the gear on its header. The submenu layout and the option tables it shares
	with a macro's own right-click menu live in Features/Enhanced-Spellbook/Menu-Utilities.lua.
]]

-- A category's name for its menu's header: "All 6 Heals", or the spell's own name for one.
function ns.CategoryMenuTitle(name, macros)
	if #macros == 1 then
		return macros[1].label or macros[1].name
	end
	return L["MENU_CATEGORY_TITLE"]:format(#macros, name)
end

--[[
	A category's menu, from the gear on its header (Features/Enhanced-Spellbook/Spellbook-Page.lua): the right-click menu's
	options, each applied to every macro in the category that offers it, so Hide Errors can go on all of them at
	once. A checkbox is ticked, or a choice picked, only when every one of those macros has it. The spells'
	own choices (a fixed rank, the grouped spells, the pet ability, the stance) and the actions
	stay on each macro's own menu. A macro not on the bars yet only has its settings stored; its WoW macro is
	made with them when it is first placed. onChange runs after each change, to redraw the page. Drawn into
	root, the category gear's menu; nothing when no macro here has options.
]]
function ns.BuildCategoryMenu(root, name, macros, onChange)
	local list = {}
	for _, macro in ipairs(macros) do
		if ns.HasOptions(macro) then
			list[#list + 1] = macro
		end
	end
	if #list == 0 then
		return
	end
	local function offering(test)
		local found = {}
		for _, macro in ipairs(list) do
			if test(macro) then
				found[#found + 1] = macro
			end
		end
		return found
	end
	local function offeringOption(key)
		return offering(function(macro)
			return ns.OffersOption(macro, key)
		end)
	end
	local function all(targets, test)
		for _, macro in ipairs(targets) do
			if not test(macro) then
				return false
			end
		end
		return true
	end
	-- one redraw for all: it rewrites every macro already made, so none is rewritten on its own first
	local function apply(targets, set)
		for _, macro in ipairs(targets) do
			set(macro)
		end
		onChange()
	end

	root:CreateHeader(ns.CategoryMenuTitle(name, macros), L["ADDON_SHORT_NAME"])
	-- groups of rows sit apart by a gap, as the mini-map menu's do; the reset sits under a line as well
	local function gap()
		root:CreateSpacer()
	end

	--[[
		what each submenu holds that is ticked or picked on every macro, by label, so its button can show them
		on the right as the single-spell menu does (ns.MacroMenuGroupValue: the one label, or a count)
	]]
	local picked = {}
	local function track(menu, label, isOn)
		picked[menu] = picked[menu] or {}
		table.insert(picked[menu], { label = label, isOn = isOn })
	end
	local function pickedLabels(menu)
		local labels = {}
		for _, entry in ipairs(picked[menu] or {}) do
			if entry.isOn() then
				labels[#labels + 1] = entry.label
			end
		end
		return labels
	end

	--[[
		a submenu button: its label, and what's on in it on the right, read each time the menu
		redraws; labelsOf lists those labels, its own picks unless given
	]]
	local function submenu(parent, label, labelsOf)
		local button = parent:CreateButton(label)
		button:SetValue(function()
			return ns.MacroMenuGroupValue((labelsOf or pickedLabels)(button))
		end)
		return button
	end

	-- on every macro offering it, or on targets when given; returns whether it was added
	local function checkbox(menu, key, label, targets)
		targets = targets or offeringOption(key)
		if #targets == 0 then
			return false
		end
		local function isOn()
			return all(targets, function(macro)
				return ns.IsOptionOn(macro, key)
			end)
		end
		menu:CreateCheckbox(label, isOn, function()
			local on = not isOn()
			apply(targets, function(macro)
				ns.SetOption(macro, key, on)
			end)
		end)
		OptionNote(menu, key)
		track(menu, label, isOn)
		return true
	end
	-- a choice of one for targets: picked when each of them has it, and set on all of them
	local function radio(menu, label, targets, isOn, set)
		local function isPicked()
			return all(targets, isOn)
		end
		menu:CreateRadio(label, isPicked, function()
			apply(targets, set)
			return MenuResponse.Refresh
		end)
		track(menu, label, isPicked)
	end
	local function anyOffered(options)
		for _, option in ipairs(options) do
			if option[2] and #offeringOption(option[1]) > 0 then
				return true
			end
		end
		return false
	end

	local above = false
	for _, option in ipairs({ { "cursor", L["MENU_CAST_AT_CURSOR"] }, { "noToggle", L["MENU_NEVER_TURN_OFF"] } }) do
		above = checkbox(root, option[1], option[2]) or above
	end
	-- Target, Grouped and Rank are one group, opened by a gap below the checkboxes
	local opened = false
	local function section()
		if above and not opened then
			gap()
		end
		above, opened = true, true
	end

	local prioritized = offering(ns.OffersTargetPriority)
	if #prioritized > 0 then
		section()
		local slotMenus = {}
		-- a picker row as the single-spell menu's: its value names only the first target every macro shares
		local targetMenu = submenu(root, L["MENU_GROUP_TARGET"], function()
			local first = slotMenus[1] and pickedLabels(slotMenus[1])[1]
			return first and { first } or {}
		end)
		targetMenu:SetSetting()
		for place = 1, ns.TARGET_PRIORITY_SLOTS do
			local placeKey = "MENU_PRIORITY_" .. place
			local slotMenu = submenu(targetMenu, L[placeKey])
			slotMenu:SetSetting()
			slotMenus[place] = slotMenu
			if place > 1 then
				radio(slotMenu, L["MENU_UNIT_NONE"], prioritized, function(macro)
					return ns.TargetPriority(macro)[place] == nil
				end, function(macro)
					ns.SetTargetPriorityUnit(macro, place, nil)
				end)
			end
			for _, row in ipairs(ns.TARGET_UNITS) do
				local unit = row[1]
				local targets = offering(function(macro)
					return ns.OffersTargetPriority(macro) and ns.KindOffersUnit(macro.kind, unit)
				end)
				if #targets > 0 then
					radio(slotMenu, L[row[2]], targets, function(macro)
						return ns.TargetPriority(macro)[place] == unit
					end, function(macro)
						ns.SetTargetPriorityUnit(macro, place, unit)
					end)
				end
			end
		end
	end

	-- Grouped: skips macros with a Right-Click Conditional, as the single-spell menu does
	local rightClick = offering(function(macro)
		return ns.OffersOption(macro, "groupVersion") and not ns.ConditionalsUseRightClick(macro)
	end)
	if #rightClick > 0 then
		section()
		-- the kit's switch, as the single-spell menu draws it: On when every macro here has it
		local groupedMenu = submenu(root, L["MENU_GROUP_GROUPED"])
		groupedMenu:SetToggle(function()
			return all(rightClick, function(macro)
				return ns.IsOptionOn(macro, "groupVersion")
			end)
		end)
		checkbox(groupedMenu, "groupVersion", L["MENU_RIGHT_CLICK_GROUP"], rightClick)
	end

	-- Rank: Highest or Dynamic only
	local ranked = offering(function(macro)
		return ns.OffersFixedRank(macro) or ns.OffersTargetRank(macro)
	end)
	if #ranked > 0 then
		section()
		local rankMenu = submenu(root, L["MENU_GROUP_RANK"])
		rankMenu:SetSetting()
		radio(rankMenu, L["MENU_HIGHEST"], ranked, function(macro)
			return ns.AbilityRank(macro) == nil
		end, function(macro)
			ns.SetAbilityRank(macro, nil)
		end)
		local dynamic = offering(ns.OffersTargetRank)
		if #dynamic > 0 then
			local function isDynamic(macro)
				return ns.AbilityRank(macro) == "targetRank"
			end
			-- under the Rank row while Dynamic Rank is picked, as in the single-spell menu, re-read on each redraw
			root:CreateNote(function()
				if all(dynamic, isDynamic) then
					return L[NOTES.targetRank]
				end
			end)
			radio(rankMenu, L["MENU_DYNAMIC_RANK"], dynamic, isDynamic, function(macro)
				ns.SetAbilityRank(macro, "targetRank")
			end)
		end
	end
	if above then
		gap()
	end

	-- When, First, Then and Error Messages each open a list of choices, so their rows read as settings' rows
	local whenMenu = submenu(root, L["MENU_GROUP_WHEN"])
	whenMenu:SetSetting()
	local checked = offeringOption("combatOnly")
	for _, choice in ipairs(COMBAT) do
		local check = choice[1]
		radio(whenMenu, L[choice[2]], checked, function(macro)
			return ns.CombatCheck(macro) == check
		end, function(macro)
			ns.SetCombatCheck(macro, check)
		end)
	end
	local repeating = offeringOption("oncePerTarget")
	if #repeating > 0 then
		whenMenu:CreateSpacer()
		for _, choice in ipairs(REPEAT) do
			local rule = choice[1]
			radio(whenMenu, L[choice[2]], repeating, function(macro)
				return ns.RepeatRule(macro) == rule
			end, function(macro)
				ns.SetRepeatRule(macro, rule)
			end)
		end
	end
	whenMenu:CreateSpacer()
	checkbox(whenMenu, "stopIfChanneling", L["MENU_STOP_IF_CHANNELING"])
	checkbox(whenMenu, "stopIfStealthed", L["MENU_STOP_IF_STEALTHED"])

	-- First, a group apart from When
	local itemUsers = offering(ns.OffersUseItems)
	local slots = #itemUsers > 0 and ns.UsableSlots() or {}
	if anyOffered(FIRST) or #slots > 0 then
		gap()
		local firstMenu = submenu(root, L["MENU_GROUP_FIRST"])
		firstMenu:SetSetting()
		local offered = false
		for _, option in ipairs(FIRST) do
			offered = checkbox(firstMenu, option[1], L[option[2]]) or offered
		end
		if offered and #slots > 0 then
			firstMenu:CreateSpacer()
		end
		for _, usable in ipairs(slots) do
			local slot = usable.slot
			local function isOn()
				return all(itemUsers, function(macro)
					return ns.IsUsingSlot(macro, slot) ~= nil
				end)
			end
			local icon = GetInventoryItemTexture("player", slot)
			local label = (icon and "|T" .. icon .. ":0|t " or "") .. ns.SlotLabel(slot)
			firstMenu:CreateCheckbox(label, isOn, function()
				local on = not isOn()
				apply(itemUsers, function(macro)
					if (ns.IsUsingSlot(macro, slot) ~= nil) ~= on then
						ns.ToggleUseSlot(macro, slot)
					end
				end)
			end)
			track(firstMenu, ns.SlotLabel(slot), isOn)
		end
	end

	local THEN = ns.MenuThenOptions()
	if anyOffered(THEN) then
		local thenMenu = submenu(root, L["MENU_GROUP_THEN"])
		thenMenu:SetSetting()
		for _, option in ipairs(THEN) do
			if option[2] then
				checkbox(thenMenu, option[1], option[2])
			end
		end
	end

	gap()
	local errorsMenu = submenu(root, L["MENU_GROUP_ERRORS"])
	errorsMenu:SetSetting()
	for _, option in ipairs(ERRORS) do
		checkbox(errorsMenu, option[1], L[option[2]])
	end

	-- last, apart from the options: every macro here back to its kind's defaults, as a tile's middle-click
	gap()
	root:CreateDivider()
	--[[
		blue, as the single-spell menu's reset is; always asks first, then says so in one chat line. The macros are
		found again on the answer (ns.PageMacroByKey)
	]]
	local resetLabel = #macros == 1 and L["TOOLTIP_ACTION_RESET_OPTIONS"]
		or L["TOOLTIP_ACTION_RESET_CATEGORY"]:format(#macros, name)
	root:CreateButton(resetLabel, function()
		local keys, builtByHand = {}, false
		for _, macro in ipairs(list) do
			keys[#keys + 1] = ns.SettingsKey(macro)
			builtByHand = builtByHand or #ns.Conditionals(macro) > 0 or #ns.CastSequenceSteps(macro) > 0
		end
		local question = L["POPUP_RESET_CATEGORY"]:format(name)
		ns.AskBeforeMacroReset(question, builtByHand and L["POPUP_RESET_CATEGORY_NOTE"] or nil, function()
			for _, key in ipairs(keys) do
				local macro = ns.PageMacroByKey(key)
				if macro then
					ns.ResetMacroSettings(macro)
				end
			end
			onChange()
			ns:PrintMessage(L["CHAT_CATEGORY_OPTIONS_RESET"]:format(name))
		end)
	end)
end
