local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

local Header = Kit.Header
local Desc = Kit.Desc
local Spacer = Kit.Spacer

local MacroOptions = ns.MacroOptions
local BodyToggle = MacroOptions.BodyToggle

--[[
    The Potions & Mana Gems page under Consumable Macros. It opens with what
    its macros do, then a Healing Potions section and a Mana Potions section
    with the settings that shape each; the macros themselves are switched on
    and off on Consumable Macros. Every setting lives on the AceDB profile.
    The page carries the off line while Consumable Macros is off
    (MacroOptions.Page), and its settings stay editable so they can be set up
    first. Registered as a builder function (Options/Options.lua), so
    AceConfig rebuilds it on every open and NotifyChange.
]]
function ns.BuildPotionsManaGemsOptions()
	local args = {
		descIntro = Desc(L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"], 1),

		spaceHealing0 = Spacer(10),
		headerHealing = Header(L["OPTIONS_HEALING_POTIONS_HEADER"], 11),
		spaceHealing1 = Spacer(12),
		togglePotionsUseFood = BodyToggle(
			"potionsUseFood",
			L["OPTIONS_POTIONS_USE_FOOD"],
			L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"],
			13
		),
		spaceHealing2 = Spacer(14),
		toggleHealthSideEffects = BodyToggle(
			"healthPotionsSideEffects",
			L["OPTIONS_POTIONS_SIDE_EFFECTS"],
			L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"],
			15
		),

		spaceMana0 = Spacer(20),
		headerMana = Header(L["OPTIONS_MANA_POTIONS_HEADER"], 21),
		spaceMana1 = Spacer(22),
		toggleIncludeManaRunes = BodyToggle(
			"includeManaRunes",
			L["OPTIONS_INCLUDE_MANA_RUNES"],
			MacroOptions.ManaRuneText("OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"),
			23
		),
		spaceMana2 = Spacer(24),
		togglePotionsUseWater = BodyToggle(
			"potionsUseWater",
			L["OPTIONS_POTIONS_USE_WATER"],
			L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"],
			25
		),
		spaceMana3 = Spacer(26),
		toggleManaSideEffects = BodyToggle(
			"manaPotionsSideEffects",
			L["OPTIONS_POTIONS_SIDE_EFFECTS"],
			L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"],
			27
		),
	}
	MacroOptions.MacroOffLines(args, {
		{ "Health Potion", "NOTE_MACRO_HEALTH_POTION" },
		{ "Mana Potion", "NOTE_MACRO_MANA_POTION" },
		{ "Mana Gem", "NOTE_MACRO_MANA_GEM" },
	}, 1.5)
	return MacroOptions.Page(L["TAB_POTIONS_MANA_GEMS"], args)
end
