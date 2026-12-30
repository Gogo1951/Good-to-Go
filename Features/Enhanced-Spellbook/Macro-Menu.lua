local _, ns = ...
local L = ns.L

local OptionNote = ns.MenuOptionNote

--[[
	A page macro's right-click options menu, opened from its button on the page (Features/Enhanced-Spellbook/Macro-Button.lua).
	The options themselves live in Features/Enhanced-Spellbook/Macro-Options.lua, their kinds' defaults in
	Features/Enhanced-Spellbook/Macro-Kinds.lua. Its submenu layout and option tables are shared with a category's
	menu, in Features/Enhanced-Spellbook/Menu-Utilities.lua. The sections from Conditionals to Error Messages are built in
	Features/Enhanced-Spellbook/Macro-Menu-Sections.lua, and the helpers both use live in Features/Enhanced-Spellbook/Macro-Menu-Utilities.lua.
	A consumable's macro has no options here; its menu opens the options page with its settings, and the Ignore List.
]]

local function ShowConsumableMenu(button)
	local macro = button.macro
	local pageKey, pageName = ns.ConsumableSettingsPage(macro.type)
	ns.OpenMacroMenuPanels(button, function(_, root)
		root:CreateHeader(macro.name, L["ADDON_SHORT_NAME"])
		root:CreateButton(L["MENU_CONSUMABLE_SETTINGS"]:format(pageName), function()
			ns:OpenOptionsPanel(pageKey)
		end)
		root:CreateButton(L["TAB_IGNORE_LIST"], function()
			ns:OpenOptionsPanel("IgnoreList")
		end)
	end)
end

function ns.ShowMacroMenu(button)
	local macro = button.macro
	if macro.consumable then
		ShowConsumableMenu(button)
		return
	end
	if not ns.HasOptions(macro) then
		return
	end
	local page = button.page
	-- the menu its sections build (Features/Enhanced-Spellbook/Macro-Menu-Sections.lua), its macro kept current by change
	local menuState = { button = button, page = page, macro = macro }
	-- the rebuild replaces every macro entry, so the menu re-finds its own
	local function change(set)
		set()
		ns.RefreshSpellbookPage(page)
		macro = ns.MacroMenuRebuiltMacro(macro)
		menuState.macro = macro
	end
	menuState.change = change

	-- drawn on Menu-Kit's panels (Features/Enhanced-Spellbook/Macro-Menu-Panels.lua), described as the game's menus are
	ns.OpenMacroMenuPanels(button, function(_, root)
		root:CreateHeader(macro.label or macro.name, L["ADDON_SHORT_NAME"])
		-- each group of rows opens with its gold heading; the actions sit apart under a line
		local function gap()
			root:CreateSpacer()
		end
		--[[
			a group's heading waits for its first row, so a group with nothing to show has no heading. A group whose
			one row would only repeat its heading is set apart by a gap instead, which waits the same way; one that
			opens the menu needs no gap, and drops a heading still waiting.
		]]
		local GAP = {}
		local pending, shown
		local function heading(labelKey)
			pending = labelKey
		end
		local function apart()
			pending = shown and GAP or nil
		end
		local function section()
			if pending == GAP then
				gap()
			elseif pending then
				root:CreateTitle(L[pending])
			end
			pending, shown = nil, true
		end

		local function checkbox(menu, key, label)
			local element = menu:CreateCheckbox(label, function()
				return ns.IsOptionOn(macro, key)
			end, function()
				change(function()
					ns.ToggleOption(macro, key)
				end)
			end)
			OptionNote(menu, key)
			return element
		end
		-- a choice of one: radio buttons that keep the menu open
		local function radio(menu, label, isOn, set)
			return menu:CreateRadio(label, isOn, function()
				change(set)
				return MenuResponse.Refresh
			end)
		end
		-- onLabels lists what is on, re-read on each redraw
		local function group(labelKey, onLabels)
			section()
			local menu = root:CreateButton(L[labelKey])
			menu:SetSetting()
			menu:SetValue(function()
				return ns.MacroMenuGroupValue(onLabels())
			end)
			return menu
		end
		local function addMacroText()
			local menu = root:CreateButton(L["MACRO_TEXT"])
			menu:SetSetting()
			menu:SetValue(function()
				return L["MENU_MACRO_LENGTH"]:format(#macro.body, ns.MACRO_BODY_MAX_LENGTH)
			end)
			menu:CreateText(function()
				return table.concat(ns.MacroMenuBodyLines(macro), "\n")
			end)
			-- Too long reads as a note under the row, never as a red value
			root:CreateNote(function()
				local length = #macro.body
				if length > ns.MACRO_BODY_MAX_LENGTH then
					return L["TOOLTIP_TOO_LONG"]:format(length, ns.MACRO_BODY_MAX_LENGTH)
				end
			end)
		end

		--[[
			Macro Storage: which macro list the WoW macro is kept in, the character's own or General, as radio
			buttons; choosing one moves the WoW macro there now (ns.SetMacroTab)
		]]
		local function addMacroStorage()
			local menu = group("MENU_GROUP_MACRO_STORAGE", function()
				local general = ns.MacroTab(macro) == ns.MACRO_TAB_GENERAL
				return { L[general and "MENU_MACRO_TAB_GENERAL" or "MENU_MACRO_TAB_CHARACTER"] }
			end)
			for _, choice in ipairs({
				{ ns.MACRO_TAB_CHARACTER, "MENU_MACRO_TAB_CHARACTER" },
				{ ns.MACRO_TAB_GENERAL, "MENU_MACRO_TAB_GENERAL" },
			}) do
				local tab, labelKey = choice[1], choice[2]
				radio(menu, L[labelKey], function()
					return ns.MacroTab(macro) == tab
				end, function()
					ns.SetMacroTab(macro, tab)
				end)
			end
			menu:CreateNote(L["MENU_MACRO_TAB_NOTE"])
		end

		--[[
			the red row last under the line; its value says how many bars it comes off. It deletes the WoW macro and
			resets every option, so the macro starts over (a Duplicate copy leaves the page): at once, or asking first
			(ns.DeleteMacroFromMenu).
		]]
		local function addDelete()
			local index = ns.FindMacroIndex(macro)
			local used = index ~= 0 and ns.MacroBarCount(index) or 0
			local note = used == 1 and L["MENU_DELETE_USED_ONE"] or used > 1 and L["MENU_DELETE_USED"]:format(used)
			local element = root:CreateButton(L["MENU_DELETE"], function()
				ns.DeleteMacroFromMenu(macro, page)
			end)
			element:SetValue(note)
			element:SetDestructive()
		end

		local isFeatured = {}
		menuState.root, menuState.checkbox, menuState.radio, menuState.group, menuState.section =
			root, checkbox, radio, group, section
		menuState.isFeatured = isFeatured

		heading("MENU_HEADING_CAST")
		ns.MacroMenuConditionals(menuState)
		ns.MacroMenuCastSequence(menuState)

		-- what this kind of spell is for, one click away
		for _, option in ipairs(ns.MacroMenuFeaturedOptions(macro)) do
			local key, label = option[1], option[2]
			section()
			isFeatured[key] = true
			root:CreateCheckbox(label, function()
				return ns.IsOptionOn(macro, key)
			end, function()
				change(function()
					ns.ToggleOption(macro, key)
				end)
			end)
			OptionNote(root, key)
		end

		ns.MacroMenuTarget(menuState)
		ns.MacroMenuGroupedSpells(menuState)
		ns.MacroMenuRank(menuState)
		-- When alone, First and Then together, Error Messages alone: each set apart by a gap, never a heading
		apart()
		ns.MacroMenuWhen(menuState)
		apart()
		ns.MacroMenuFirst(menuState)
		ns.MacroMenuThen(menuState)
		apart()
		ns.MacroMenuErrorMessages(menuState)

		heading("MENU_HEADING_MACRO")
		addMacroStorage()
		addMacroText()

		--[[
			the actions: Duplicate adds a macro to the page, and Delete takes this one's WoW macro off the bars (and a
			Duplicate copy off the page)
		]]
		gap()
		root:CreateDivider()
		if ns.OffersDuplicate(macro) then
			root:CreateButton(L["MENU_DUPLICATE"], function()
				ns.DuplicateMacro(macro)
				ns.RefreshSpellbookPage(page)
			end)
		end
		-- as a tile's middle-click: at once, or asking first (ns.ResetMacroToDefaults); blue, so Delete is the one red row
		root:CreateButton(L["TOOLTIP_ACTION_RESET_OPTIONS"], function()
			ns.ResetMacroToDefaults(macro)
		end)
		addDelete()
	end)
end
