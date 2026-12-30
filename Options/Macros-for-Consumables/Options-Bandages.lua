local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit
local GetColor = ns.GetColor

local Desc = Kit.Desc
local Spacer = Kit.Spacer

local MacroOptions = ns.MacroOptions

--[[
    The Bandages page under Consumable Macros. It opens with what its macros
    do, then the settings that shape them; the macros themselves are
    switched on and off on Consumable Macros. Every setting lives on the
    AceDB profile. The page carries the off line while Consumable Macros is
    off (MacroOptions.Page), and its settings stay editable so they can be
    set up first. Registered as a builder function (Options/Options.lua), so
    AceConfig rebuilds it on every open and NotifyChange.
]]
function ns.BuildBandagesOptions()
	local summary = L["OPTIONS_BANDAGES_SUMMARY"]
	-- Only WoW Forever's Trolls have the spell.
	if ns.RAPID_REGENERATION_SPELL_ID then
		summary = summary .. " " .. L["OPTIONS_BANDAGES_RAPID_REGENERATION"]
	end
	local args = {
		descIntro = Desc(L["OPTIONS_BANDAGES_DESCRIPTION"], 1),
		spaceIntro = Spacer(2),
		descWhere = Desc(GetColor("BODY") .. summary .. "|r", 3),
	}
	MacroOptions.MacroOffLines(args, { { "Bandage", "NOTE_MACRO_BANDAGE" } }, 1.5)
	return MacroOptions.Page(L["TAB_BANDAGES"], args)
end
