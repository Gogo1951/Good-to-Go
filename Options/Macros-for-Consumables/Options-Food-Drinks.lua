local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit
local GetColor = ns.GetColor

local Header = Kit.Header
local Desc = Kit.Desc
local Spacer = Kit.Spacer

local MacroOptions = ns.MacroOptions
local SpellDescription = ns.OptionsSpellDescription

--[[
    Every setting here lives on the AceDB profile, which is the character's own
    unless the player put it on another, and reads the settings table that
    InitializeDatabase in Features/Core.lua guarantees.
]]

--------------------------------------------------------------------------------
-- Active-State Predicates
--------------------------------------------------------------------------------

local GetSettings = ns.OptionsProfileSettings

local function ConjuredFirstActive()
	local settings = GetSettings()
	return settings and settings.useConjuredFirst
end

local function BuffFoodWhenMissingOff()
	local settings = GetSettings()
	return not (settings and settings.useBuffFoodWhenMissing)
end

local function ReapplyActive()
	local settings = GetSettings()
	return settings and settings.earlyReapply
end

-- Cannibalize restores health only on Classic Era and TBC Anniversary.
local function NoCannibalizeDrinking()
	return not ns.CANNIBALIZE_RESTORES_MANA
end

-- Rapid Regeneration exists only on WoW Forever.
local function NoRapidRegeneration()
	return not ns.RAPID_REGENERATION_SPELL_ID
end

--------------------------------------------------------------------------------
-- Shared Widget Factories
--------------------------------------------------------------------------------

local REAPPLY_SECONDS = { 60, 120, 180, 240, 300 }

local function ReapplyThresholdValues()
	local values = { [60] = L["REAPPLY_THRESHOLD_ONE"] }
	for index = 2, #REAPPLY_SECONDS do
		local seconds = REAPPLY_SECONDS[index]
		values[seconds] = string.format(L["REAPPLY_THRESHOLD_MANY"], seconds / 60)
	end
	return values
end

--------------------------------------------------------------------------------
-- Food & Drinks Panel
--------------------------------------------------------------------------------

--[[
    Everything that decides what the Food and Water macros eat and drink, on a
    page of its own under Consumable Macros:

      Which Food Comes First -- conjured food and water first, Restock List
        food and water last, and whether buff food comes first while you're
        missing Well Fed, with a sub-option for eating it once fed.
      Refresh Food Buffs Under -- when Well Fed, a pet's food buff and scroll
        buffs count as worn off, on every flavor.
      Stealth and racial eating -- Rogue and Night Elf Stealth Eating,
        Night Elf Stealth Drinking, Forsaken Cannibalize, Troll Rapid
        Regeneration (in the Food and Bandage macros), each under its
        class's or race's header.

    Buff food for the buff and scrolls are Buff Duty's; the Food macro only
    eats. Every section shows on every character; the only gates are flavor
    ones. Opens with the off line while Consumable Macros is off; the settings
    stay editable so they can be set up first. Order values are spaced blocks
    so a row can be added without renumbering its neighbors. Registered as this
    builder function, so AceConfig rebuilds it on every open and NotifyChange.
]]
function ns.BuildFoodDrinksOptions()
	local args = {
		descIntro = Desc(L["OPTIONS_FOOD_DRINKS_DESCRIPTION"], 1),

		spaceOrder0 = Spacer(10),
		headerOrder = Header(L["OPTIONS_FOOD_ORDER_HEADER"], 11),
		spaceOrder1 = Spacer(12),
		descOrder = Desc(GetColor("BODY") .. L["OPTIONS_FOOD_ORDER_DESCRIPTION"] .. "|r", 13),
		spaceOrder2 = Spacer(14),
		toggleConjuredFirst = Kit.ToggleRow(20, {
			type = "toggle",
			name = L["OPTIONS_CONJURED_FIRST"],
			desc = SpellDescription("OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT", ns.WELL_FED_SPELL_ID),
			get = function()
				return ConjuredFirstActive()
			end,
			set = function(_, value)
				ns.ToggleMacroSetting("useConjuredFirst", value)
			end,
		}),
		-- Its level filter on a row of its own under the switch, then the group checkboxes under that.
		modeConjuredFirst = MacroOptions.ModeSubRow(
			"conjuredFirst",
			L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"],
			ConjuredFirstActive,
			20.5
		),
		spaceConjuredFirst = Spacer(22),
		toggleRestockLast = MacroOptions.Toggle(
			"useRestockLast",
			L["OPTIONS_RESTOCK_LAST"],
			L["OPTIONS_RESTOCK_LAST_DESCRIPTION"],
			23
		),
		spaceRestockLast = Spacer(24),
		toggleBuffFoodWhenMissing = MacroOptions.Toggle(
			"useBuffFoodWhenMissing",
			L["OPTIONS_BUFF_FOOD_WHEN_MISSING"],
			SpellDescription("OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT", ns.WELL_FED_SPELL_ID),
			24.5
		),
		-- Shown only while the box above is on: with it off, buff food is always last.
		toggleBuffFoodWhenFed = Kit.SubToggleRow(
			25,
			BuffFoodWhenMissingOff,
			MacroOptions.Toggle(
				"useBuffFoodWhenFed",
				L["OPTIONS_BUFF_FOOD_WHEN_FED"],
				SpellDescription("OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT", ns.WELL_FED_SPELL_ID)
			)
		),
		spaceReapply = Spacer(26),
		-- Its dropdown keys are the threshold in seconds, stored directly in earlyReapplyThreshold.
		toggleReapply = Kit.ToggleRow(27, {
			type = "toggle",
			name = L["OPTIONS_REAPPLY"],
			desc = SpellDescription("OPTIONS_REAPPLY_DESCRIPTION_FORMAT", ns.WELL_FED_SPELL_ID),
			get = function()
				return ReapplyActive()
			end,
			set = function(_, value)
				ns.db.profile.earlyReapply = value
				MacroOptions.Changed()
			end,
		}, {
			control = {
				type = "select",
				desc = L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"],
				values = ReapplyThresholdValues(),
				sorting = REAPPLY_SECONDS,
				get = function()
					return ns.db.profile.earlyReapplyThreshold
				end,
				set = function(_, value)
					ns.db.profile.earlyReapplyThreshold = value
					MacroOptions.Changed()
				end,
			},
			title = L["OPTIONS_REAPPLY"],
		}),

		-- Rogues: Stealth Eating, a setting of its own, apart from the Night Elf pair below.
		spaceRogue0 = Spacer(30),
		headerRogue = Header(L["OPTIONS_CLASS_HEADER_FORMAT"]:format(LOCALIZED_CLASS_NAMES_MALE.ROGUE), 31),
		spaceRogue1 = Spacer(32),
		descRogue = Desc(GetColor("BODY") .. L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] .. "|r", 32.3),
		spaceRogue2 = Spacer(32.6),
		toggleStealthEatingRogue = MacroOptions.Toggle(
			"enableRogueStealthEating",
			L["OPTIONS_STEALTH_EATING"],
			SpellDescription("OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION", ns.STEALTH_SPELL_ID),
			33
		),

		--[[
		    Forsaken -- Cannibalize in the Food macro, and in the Water macro
		    where it restores mana. Headed with the client's name for the race,
		    which is Undead.
		]]
		spaceForsaken0 = Spacer(40),
		headerForsaken = Header(
			L["OPTIONS_RACE_HEADER_FORMAT"]:format(C_CreatureInfo.GetRaceInfo(ns.UNDEAD_RACE_ID).raceName),
			41
		),
		spaceForsaken1 = Spacer(42),
		descCannibalize = Desc(function()
			return GetColor("BODY")
				.. SpellDescription("OPTIONS_CANNIBALIZE_DESCRIPTION", ns.CANNIBALIZE_SPELL_ID)()
				.. "|r"
		end, 43),
		spaceForsaken2 = Spacer(44),
		toggleCannibalizeEating = MacroOptions.Toggle(
			"enableCannibalizeEating",
			SpellDescription("OPTIONS_CANNIBALIZE_EATING", ns.CANNIBALIZE_SPELL_ID),
			SpellDescription("OPTIONS_CANNIBALIZE_EATING_DESCRIPTION", ns.CANNIBALIZE_SPELL_ID),
			45
		),
		spaceCannibalize = Spacer(45.5, NoCannibalizeDrinking),
		toggleCannibalizeDrinking = MacroOptions.Toggle(
			"enableCannibalizeDrinking",
			SpellDescription("OPTIONS_CANNIBALIZE_DRINKING", ns.CANNIBALIZE_SPELL_ID),
			SpellDescription("OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION", ns.CANNIBALIZE_SPELL_ID),
			46,
			NoCannibalizeDrinking
		),

		--[[
		    Night Elves: Shadowmeld while drinking or eating. Eating or
		    drinking after you stealth breaks it, so only one of the two can be
		    on: checking either unchecks the other. The header and pick-one
		    summary are added below, at 50.
		]]
		toggleShadowmeldDrinking = MacroOptions.Toggle(
			"enableShadowmeldDrinking",
			L["OPTIONS_STEALTH_DRINKING"],
			SpellDescription("OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION", ns.SHADOWMELD_SPELL_ID),
			55,
			nil,
			"enableShadowmeldEating"
		),
		spaceStealthNightElf = Spacer(55.5),
		toggleStealthEatingNightElf = MacroOptions.Toggle(
			"enableShadowmeldEating",
			L["OPTIONS_STEALTH_EATING"],
			SpellDescription("OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION", ns.SHADOWMELD_SPELL_ID),
			56,
			nil,
			"enableShadowmeldDrinking"
		),

		-- Trolls -- Rapid Regeneration in the Food and Bandage macros, on WoW Forever only.
		spaceTroll0 = Spacer(60, NoRapidRegeneration),
		headerTroll = Header(
			L["OPTIONS_RACE_HEADER_FORMAT"]:format(C_CreatureInfo.GetRaceInfo(ns.TROLL_RACE_ID).raceName),
			61,
			NoRapidRegeneration
		),
		spaceTroll1 = Spacer(62, NoRapidRegeneration),
		descRapidRegeneration = Desc(function()
			return GetColor("BODY")
				.. SpellDescription("OPTIONS_RAPID_REGENERATION_DESCRIPTION", ns.RAPID_REGENERATION_SPELL_ID)()
				.. "|r"
		end, 63, NoRapidRegeneration),
		spaceTroll2 = Spacer(64, NoRapidRegeneration),
		toggleRapidRegenerationEating = MacroOptions.Toggle(
			"enableRapidRegenerationEating",
			SpellDescription("OPTIONS_RAPID_REGENERATION_EATING", ns.RAPID_REGENERATION_SPELL_ID),
			SpellDescription("OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION", ns.RAPID_REGENERATION_SPELL_ID),
			65,
			NoRapidRegeneration
		),
		spaceRapidRegeneration = Spacer(65.5, NoRapidRegeneration),
		toggleRapidRegenerationBandage = MacroOptions.Toggle(
			"enableRapidRegenerationBandage",
			SpellDescription("OPTIONS_RAPID_REGENERATION_BANDAGE", ns.RAPID_REGENERATION_SPELL_ID),
			SpellDescription("OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION", ns.RAPID_REGENERATION_SPELL_ID),
			66,
			NoRapidRegeneration
		),
	}

	Kit.Section(
		args,
		"nightElf",
		50,
		L["OPTIONS_RACE_HEADER_FORMAT"]:format(C_CreatureInfo.GetRaceInfo(ns.NIGHT_ELF_RACE_ID).raceName),
		L["OPTIONS_STEALTH_PICK_ONE"]
	)

	-- Conjured first's group context checkboxes, under its level filter.
	MacroOptions.UseWhenGroups(args, "conjuredFirst", ConjuredFirstActive, 21)

	MacroOptions.MacroOffLines(args, { { "Food", "NOTE_MACRO_FOOD" }, { "Water", "NOTE_MACRO_WATER" } }, 1.5)
	return MacroOptions.Page(L["OPTIONS_FOOD_WATER_HEADER"], args)
end
