local _, ns = ...
local L = ns.L

--[[
	The helpers of a page macro's right-click menu (Features/Enhanced-Spellbook/Macro-Menu.lua and its sections in
	Features/Enhanced-Spellbook/Macro-Menu-Sections.lua).
]]

local AutoShotLabel = ns.MenuAutoShotLabel

-- the classes whose enemy spells offer Start Pet Attack at the top, since their pet is always out
local PET_CLASSES = { HUNTER = true, WARLOCK = true }

--[[
	What is on in a group, its value: "In Combat" for one, "2 Options" for more, nil for none, so a group left
	alone says nothing.
]]
local function GroupValue(on)
	if #on == 0 then
		return nil
	end
	return #on == 1 and on[1] or L["MENU_OPTIONS_COUNT"]:format(#on)
end

--[[
	The macro text's lines, for the Macro Text submenu, with pipes escaped so the text shows as written. The
	tag line is left out, though the length counts it.
]]
local function BodyLines(macro)
	local lines = {}
	for line in (ns.UntaggedBody(macro.body) .. "\n"):gmatch("([^\n]*)\n") do
		lines[#lines + 1] = line:gsub("|", "||")
	end
	return lines
end

--[[
	The options a macro's kind is for, shown at the top as checkboxes, as { key, label }: Cast At Cursor
	(who it casts on is the Target submenu's), the spell's own extras (pet ability, stance, Never Turn Off) and, on an enemy spell,
	the wand or Auto Shot and, for a class with a pet, Start Pet Attack.
]]
local function FeaturedOptions(macro)
	local featured = {}
	local function add(key, label)
		if ns.OffersOption(macro, key) then
			featured[#featured + 1] = { key, label }
		end
	end
	add("cursor", L["MENU_CAST_AT_CURSOR"])
	if macro.petAbility then
		add("pet", L["MENU_CAST_IF_SUMMONED"]:format(macro.petAbility))
	end
	if macro.stances then
		add("stance", L["MENU_SWITCH_TO"]:format(macro.stances[1]))
	end
	add("noToggle", L["MENU_NEVER_TURN_OFF"])
	if macro.kind == "enemy" then
		if ns.AutoShotLabelKey() then
			add("autoShot", AutoShotLabel())
		end
		if PET_CLASSES[select(2, UnitClass("player"))] then
			add("petAttack", L["MENU_START_PET_ATTACK"])
		end
	end
	return featured
end

--[[
	The page's macro with this settings key, nil where there is none any more. A rebuild replaces every entry in
	ns.macros, so anything that waits (an open menu, a question) finds its macro again by key. A spell learned
	with no page open leaves the list empty, so it is collected again first.
]]
function ns.PageMacroByKey(key)
	if #ns.macros == 0 then
		ns.CollectMacros()
	end
	for _, macro in ipairs(ns.macros) do
		if ns.SettingsKey(macro) == key then
			return macro
		end
	end
	return nil
end

-- The page's macro for the one a menu was opened on. The old entry where the rebuild dropped it.
local function RebuiltMacro(old)
	return ns.PageMacroByKey(ns.SettingsKey(old)) or old
end

ns.MacroMenuGroupValue, ns.MacroMenuBodyLines = GroupValue, BodyLines
ns.MacroMenuFeaturedOptions = FeaturedOptions
ns.MacroMenuRebuiltMacro = RebuiltMacro
