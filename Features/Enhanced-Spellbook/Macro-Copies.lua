local _, ns = ...

local SpellSettings = ns.SpellSettings
local SettingsKey = ns.SettingsKey
local MacroSpellKey = ns.MacroSpellKey
local CopySettingsKey = ns.CopySettingsKey

local NO_COPIES = {}

--[[
	Duplicate lists a spell macro again as "Drain Soul 2", "Drain Soul 3" and so on: a copy casting the same
	spell, with options of its own and a WoW macro of its own. ns.db.profile.macroCopies holds each spell's
	copy numbers, by its spell key (ns.MacroSpellKey, its Rank 1 ID), in the order made; a number removed is never reused while a later one stands,
	so a copy keeps its name. A copy offers every option its spell does.
]]
local COPIED_SETTINGS = {
	"pet",
	"stance",
	"fixedRank",
	"useItems",
	"groupedSpells",
	"targetPriority",
	"conditionals",
	"castSequence",
	"castSequenceEnd",
	"castSequenceReset",
}
for _, key in ipairs(ns.DEFAULTABLE_OPTIONS) do
	COPIED_SETTINGS[#COPIED_SETTINGS + 1] = key
end

--[[
	Where the macro's WoW macro is kept (see Features/Enhanced-Spellbook/Macro-Tab.lua): copied, moved and
	dropped with the options, but kept by the middle-click reset, which leaves the WoW macro where it is.
]]
local KEPT_SETTINGS = { "macroTab" }
local OWN_SETTINGS = {}
for _, key in ipairs(COPIED_SETTINGS) do
	OWN_SETTINGS[#OWN_SETTINGS + 1] = key
end
for _, key in ipairs(KEPT_SETTINGS) do
	OWN_SETTINGS[#OWN_SETTINGS + 1] = key
end

-- The copy numbers made of a spell's macro, by its spell key, lowest first. Don't modify it.
function ns.MacroCopies(spellKey)
	return ns.db.profile.macroCopies[spellKey] or NO_COPIES
end

-- A learned spell's own macro or one of its copies, never a rank's.
function ns.OffersDuplicate(macro)
	return not macro.unlearned and not macro.rank
end

-- Adds the next copy of the macro's spell, starting with the settings the macro has now.
function ns.DuplicateMacro(macro)
	local copies, spellKey = ns.db.profile.macroCopies, MacroSpellKey(macro)
	local list = copies[spellKey] or {}
	local number = (list[#list] or 1) + 1
	list[#list + 1] = number
	copies[spellKey] = list
	local from, to = SettingsKey(macro), CopySettingsKey(spellKey, number)
	for _, key in ipairs(OWN_SETTINGS) do
		local value = SpellSettings(key)[from]
		if type(value) == "table" then
			local slots = {}
			for i, slot in ipairs(value) do
				slots[i] = slot
			end
			value = slots
		end
		SpellSettings(key)[to] = value
	end
end

--[[
	Drops every setting of the macro's own, so it follows its kind's defaults again, as the menu's Delete
	does: a spell's under its settings key.
]]
function ns.ResetMacroOptions(macro)
	local key = SettingsKey(macro)
	for _, setting in ipairs(OWN_SETTINGS) do
		SpellSettings(setting)[key] = nil
	end
end

--[[
	Drops the options the macro set for itself, so it follows its kind's defaults again: the middle-click reset
	on a tile, the spell menu's Reset Macro Options, and a category's reset.
]]
function ns.ResetMacroSettings(macro)
	local key = SettingsKey(macro)
	for _, setting in ipairs(COPIED_SETTINGS) do
		SpellSettings(setting)[key] = nil
	end
end

-- Moves each listed setting from one settings key to another where the second has none, and drops the first's.
local function MoveSettings(keys, from, to)
	for _, key in ipairs(keys) do
		local settings = SpellSettings(key)
		if settings[to] == nil then
			settings[to] = settings[from]
		end
		settings[from] = nil
	end
end

--[[
	Hands a spell's settings to the spell that replaced it in its group (see ns.HandOverMacro), setting by
	setting where the new spell has none of its own, and drops the old spell's. Its Duplicates go with
	it, each Duplicate keeping its number and its own settings, unless the new spell has
	Duplicates of its own. fromID and toID are the spells' Rank 1 IDs.
]]
function ns.MoveSpellSettings(fromID, toID)
	local from, to = MacroSpellKey({ baseID = fromID }), MacroSpellKey({ baseID = toID })
	MoveSettings(OWN_SETTINGS, from, to)
	local copies = ns.db.profile.macroCopies
	if copies[from] and not copies[to] then
		for _, number in ipairs(copies[from]) do
			MoveSettings(OWN_SETTINGS, CopySettingsKey(from, number), CopySettingsKey(to, number))
		end
		copies[to], copies[from] = copies[from], nil
	end
end

-- Takes a copy off the page and drops its settings.
function ns.RemoveMacroCopy(macro)
	local copies, spellKey = ns.db.profile.macroCopies, MacroSpellKey(macro)
	local list = copies[spellKey] or {}
	for i = #list, 1, -1 do
		if list[i] == macro.copy then
			table.remove(list, i)
		end
	end
	copies[spellKey] = #list > 0 and list or nil
	local key = SettingsKey(macro)
	for _, setting in ipairs(OWN_SETTINGS) do
		SpellSettings(setting)[key] = nil
	end
end
