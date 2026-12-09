local _, ns = ...
local L = ns.L

--[[
	What a macro's menu (Features/Enhanced-Spellbook/Macro-Menu.lua, with Macro-Menu-Sections.lua and
	Macro-Menu-Utilities.lua) and a category's menu (Features/Enhanced-Spellbook/Category-Menu.lua) share: the
	option tables of the When, First and Error Messages groups.
]]

-- The help a player needs to use an option, for the two that need it.
local NOTES = { targetRank = "MENU_DYNAMIC_RANK_NOTE", stopCast = "MENU_STOP_CASTING_NOTE" }
ns.MENU_NOTES = NOTES

-- An option's help as a gray note row under it, in the menu that holds it.
local function OptionNote(menu, key)
	if NOTES[key] then
		menu:CreateNote(L[NOTES[key]])
	end
end

ns.MenuOptionNote = OptionNote

-- The ranged attack's label for the player's class: Start Wand, or Start Auto Shot.
local function AutoShotLabel()
	return L[ns.AutoShotLabelKey() or "MENU_START_AUTO_SHOT"]
end

ns.MenuAutoShotLabel = AutoShotLabel

--[[
	The Then group's options, what runs after the cast, as { option key, label }: a label is nil for an option the
	player's class can't use. Read when a menu opens, since the ranged attack's label waits on the class lists.
]]
function ns.MenuThenOptions()
	return {
		{ "startAttack", L["MENU_START_AUTO_ATTACK"] },
		{ "autoShot", ns.AutoShotLabelKey() and AutoShotLabel() },
		{ "petAttack", L["MENU_START_PET_ATTACK"] },
	}
end

-- The When group's two choices of one, as { option key or nil for the default, label key }.
local COMBAT = {
	{ nil, "MENU_ANY_TIME" },
	{ "combatOnly", "MENU_IN_COMBAT" },
	{ "noCombat", "SUBTEXT_NO_COMBAT" },
}
local REPEAT = {
	{ nil, "MENU_EVERY_PRESS" },
	{ "oncePerTarget", "MENU_ONCE_PER_TARGET" },
	{ "oncePerCombat", "MENU_ONCE_PER_COMBAT" },
}
-- The First group's checkboxes, before the items, and the Error Messages group's, as { option key, label key }.
local FIRST = {
	{ "stopCast", "MENU_STOP_CASTING" },
	{ "stopAttack", "MENU_STOP_ATTACK" },
	{ "cancelForm", "MENU_LEAVE_FORM_BEFORE" },
	{ "targetEnemy", "MENU_TARGET_NEAREST_ENEMY" },
	{ "targetFriend", "MENU_TARGET_NEAREST_FRIEND" },
}
local ERRORS = { { "hideErrors", "MENU_HIDE_ERRORS" }, { "muteErrors", "MENU_MUTE_ERRORS" } }
ns.MENU_COMBAT, ns.MENU_REPEAT, ns.MENU_FIRST, ns.MENU_ERRORS = COMBAT, REPEAT, FIRST, ERRORS
