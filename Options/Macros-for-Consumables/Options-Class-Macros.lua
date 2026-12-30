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

local function DruidMacroHelperActive()
	local settings = GetSettings()
	return settings and settings.enableDruidMacroHelper
end

local function NoPetBuffFoods()
	return next(ns.PET_BUFF_FOODS) == nil
end

-- Only WoW Forever's pet food data marks crafting reagents, so the row has nothing to do elsewhere.
local NO_REAGENT_PET_FOODS = true
for _, row in pairs(ns.PET_FOOD_DATA) do
	if row[5] then
		NO_REAGENT_PET_FOODS = false
		break
	end
end

local function NoReagentPetFoods()
	return NO_REAGENT_PET_FOODS
end

--[[
    Big Bear Meat and Oily Blackmouth, in the client's own language. C_Item.GetItemInfo
    asks the server for an item it hasn't cached, so a later hover names them;
    until then the hover text names no examples.
]]
local function PetFoodAvoidReagentsDescription()
	local meatName = C_Item.GetItemInfo(ns.BIG_BEAR_MEAT_ITEM_ID)
	local fishName = C_Item.GetItemInfo(ns.OILY_BLACKMOUTH_ITEM_ID)
	if meatName and fishName then
		return string.format(L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"], meatName, fishName)
	end
	return L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"]
end

local function NoHunterOptions()
	return NoPetBuffFoods() and NO_REAGENT_PET_FOODS
end

local function PetBuffActive()
	local settings = GetSettings()
	return not NoPetBuffFoods() and settings and settings.usePetBuffFood
end

-- Mists has no Poisons skill, so no Poisons macro.
local NO_POISONS = ns.POISONS_SPELL_ID == nil

local function PoisonsMacroOff()
	return not ns.IsMacroEnabled("Poisons")
end

--------------------------------------------------------------------------------
-- Shared Widget Factories
--------------------------------------------------------------------------------

--[[
    Poison-group dropdown shared by the Main Hand and Off Hand rows. Values
    resolve through ns.GetPoisonGroupName each time the dialog renders, and any
    base item still uncached is warmed so the panel repaints with the client's
    own names. The order and the values both come from
    ns.POISON_GROUP_BASE_ITEMS, so a group the loaded data folder has no base
    item for is never offered.
]]
local function PoisonHandDropdown(description, settingKey)
	local sorting = {}
	for groupID in pairs(ns.POISON_GROUP_BASE_ITEMS) do
		sorting[#sorting + 1] = groupID
	end
	table.sort(sorting)

	return {
		type = "select",
		desc = description,
		values = function()
			local values = {}
			local coldItemIDs = {}
			for groupID, baseItem in pairs(ns.POISON_GROUP_BASE_ITEMS) do
				values[groupID] = ns.GetPoisonGroupName(groupID) or Kit.ItemName(baseItem)
				if not C_Item.GetItemInfo(baseItem) then
					coldItemIDs[#coldItemIDs + 1] = baseItem
				end
			end
			Kit.WarmItems(coldItemIDs, ns.OPTIONS_REGISTRY.ClassMacros)
			return values
		end,
		sorting = sorting,
		get = function()
			return ns.db.profile[settingKey]
		end,
		set = function(_, value)
			ns.db.profile[settingKey] = value
			MacroOptions.Changed()
		end,
	}
end

--[[
    One pet food toggle per row of the flavor folder's ns.PET_BUFF_FOODS, best
    rank first. Each stands for an item, so it wears the item's icon on the
    icon checkbox (Options-Widgets.lua) and names it in its quality color,
    as the Which Macros to Create rows do. A name still uncached shows as loading text
    and is warmed so the panel repaints.
]]
local function PetBuffTypeToggles()
	local foods = {}
	for itemID, row in pairs(ns.PET_BUFF_FOODS) do
		foods[#foods + 1] = { itemID = itemID, rank = row[2], settingKey = row[3] }
	end
	table.sort(foods, function(a, b)
		return a.rank > b.rank
	end)

	local toggles = {}
	local coldItemIDs = {}
	for order, food in ipairs(foods) do
		local label
		if C_Item.GetItemInfo(food.itemID) then
			label = ns.GetItemLabel(food.itemID)
		else
			coldItemIDs[#coldItemIDs + 1] = food.itemID
			label = Kit.ItemName(food.itemID)
		end
		local key = food.settingKey
		toggles["pet" .. key] = {
			type = "toggle",
			name = label,
			desc = string.format(L["OPTIONS_BUFF_TYPE_DESCRIPTION"], label),
			order = order,
			image = C_Item.GetItemIconByID(food.itemID),
			imageCoords = ns.OPTIONS_ICON_TEXCOORDS,
			dialogControl = ns.ICON_CHECKBOX_WIDGET_TYPE,
			get = function()
				local types = ns.db.profile.petBuffTypes
				return types and types[key]
			end,
			set = function(_, value)
				ns.db.profile.petBuffTypes[key] = value
				MacroOptions.Changed()
			end,
		}
	end
	Kit.WarmItems(coldItemIDs, ns.OPTIONS_REGISTRY.ClassMacros)
	return toggles
end

--------------------------------------------------------------------------------
-- Class Macros Panel
--------------------------------------------------------------------------------

--[[
    The macro options that belong to one class, nested under Consumable
    Macros (Options/Options.lua): Druid (DruidMacroHelper on the potion and
    Healthstone macros), Hunter (Pet Food Buffs in the Food macro), and Rogue
    (the Poisons macro's hands). When a food buff counts as worn off is on Food
    & Drinks.
    The Feed Pet, Soulstone and Poisons macros themselves are switched on and
    off on Consumable Macros; Stealth Eating is with the food, on Food &
    Drinks. Every section shows on every character, the maintainer's choice;
    the only gates are flavor ones (no pet buff food, no Poisons skill). While
    the Poisons macro is off, the Rogue section keeps its rows under a line
    saying so, as every sub-page keeps its settings.

    Order values are spaced blocks so a section can be reordered or extended
    without renumbering its neighbors. Registered as this builder function
    rather than a built table (see Options/Options.lua), so AceConfig
    re-invokes it on every open and every NotifyChange.
]]
function ns.BuildClassMacrosOptions()
	local args = {
		descIntro = Desc(L["OPTIONS_CLASS_MACROS_DESCRIPTION"], 1),

		-- Druids, with a spacer above as every class section has; the return form sits beside the switch.
		spaceDruid0 = Spacer(9),
		headerDruid = Header(L["OPTIONS_CLASS_HEADER_FORMAT"]:format(LOCALIZED_CLASS_NAMES_MALE.DRUID), 10),
		spaceDruid1 = Spacer(11),
		descDruid = Desc(GetColor("BODY") .. L["OPTIONS_DRUID_DESCRIPTION"] .. "|r", 12),
		spaceDruid2 = Spacer(13),
		toggleDruidMacroHelper = Kit.ToggleRow(14, {
			type = "toggle",
			name = L["OPTIONS_DRUID_MACRO_HELPER"],
			desc = L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"],
			get = function()
				return DruidMacroHelperActive()
			end,
			set = function(_, value)
				ns.ToggleMacroSetting("enableDruidMacroHelper", value)
			end,
		}, {
			control = {
				type = "select",
				desc = L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"],
				values = {
					bear = L["DRUID_FORM_BEAR"],
					cat = L["DRUID_FORM_CAT"],
				},
				sorting = { "bear", "cat" },
				get = function()
					return ns.db.profile.druidReturnForm
				end,
				set = function(_, value)
					ns.db.profile.druidReturnForm = value
					MacroOptions.Changed()
				end,
			},
			title = L["OPTIONS_DRUID_MACRO_HELPER"],
		}),

		spaceHunter0 = Spacer(20, NoHunterOptions),
		headerHunter = Header(
			L["OPTIONS_CLASS_HEADER_FORMAT"]:format(LOCALIZED_CLASS_NAMES_MALE.HUNTER),
			21,
			NoHunterOptions
		),
		spaceHunter1 = Spacer(22, NoHunterOptions),
		-- A client with pet buff foods keeps the Well Fed summary; one with only Feed Pet's row gets its own.
		descHunter = Desc(
			GetColor("BODY")
				.. L[NoPetBuffFoods() and "OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY" or "OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"]
				.. "|r",
			22.3,
			NoHunterOptions
		),
		spaceHunter2 = Spacer(22.6, NoHunterOptions),
		togglePetFoodAvoidReagents = MacroOptions.Toggle(
			"petFoodAvoidReagents",
			L["OPTIONS_PET_FOOD_AVOID_REAGENTS"],
			PetFoodAvoidReagentsDescription,
			22.8,
			NoReagentPetFoods
		),
		-- Feed Pet's switch and Pet Food Buffs' are separate settings, so a spacer parts them.
		spacePetBuffs = Spacer(22.9, function()
			return NoReagentPetFoods() or NoPetBuffFoods()
		end),
		--[[
		    Hunters -- Pet Food Buffs: pet buff food in the Food macro while the
		    pet lacks the buff, with its When to Use and the food types. Hidden
		    where the flavor has no pet buff food.
		]]
		togglePetBuffs = {
			type = "toggle",
			name = L["OPTIONS_USE_PET_BUFFS"],
			desc = SpellDescription("OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT", ns.WELL_FED_SPELL_ID),
			order = 23,
			width = "full",
			hidden = NoPetBuffFoods,
			get = function()
				return PetBuffActive()
			end,
			set = function(_, value)
				ns.db.profile.usePetBuffFood = value
				ns.UpdateAuraTracking()
				MacroOptions.Changed()
			end,
		},
		petBuffFoodLevel = MacroOptions.ModeSubRow(
			"petBuffFood",
			MacroOptions.ModeDescription(L["OPTIONS_PET_HEADER"]),
			PetBuffActive,
			24
		),
		spacePetTypes0 = Spacer(25, function()
			return not PetBuffActive()
		end),
		petTypesGroup = {
			type = "group",
			name = L["OPTIONS_PET_BUFF_TYPES"],
			order = 26,
			inline = true,
			hidden = function()
				return not PetBuffActive()
			end,
			args = PetBuffTypeToggles(),
		},

		--[[
		    Rogues -- the Poisons macro's poison group per weapon hand. Group
		    names come from the client's own item names
		    (ns.GetPoisonGroupName), so the dropdown labels localize for free.
		    Where the flavor has no Poisons skill (Mists) there is no Poisons
		    macro, so the section hides. While the Poisons macro is off, its
		    rows stay, under a line saying where to switch it on.
		]]
		spaceRogue0 = Spacer(40, NO_POISONS),
		headerRogue = Header(L["OPTIONS_CLASS_HEADER_FORMAT"]:format(LOCALIZED_CLASS_NAMES_MALE.ROGUE), 41, NO_POISONS),
		spaceRogue1 = Spacer(42, NO_POISONS),
		poisonsOff = Kit.StatusLine(function()
			if NO_POISONS or not PoisonsMacroOff() then
				return nil
			end
			return ns.OptionsSwitchOffStatus(L["NOTE_MACRO_POISONS"], L["TAB_CONSUMABLE_MACROS"])
		end, 42.5),
		-- the status line's gap, shown and hidden with it
		spacePoisonsOff = Spacer(42.6, function()
			return NO_POISONS or not PoisonsMacroOff()
		end),
		descPoisons = Desc(GetColor("BODY") .. L["OPTIONS_POISONS_DESCRIPTION"] .. "|r", 43, NO_POISONS),
		spaceRogue2 = Spacer(44, NO_POISONS),
		-- Label-beside-control rows: the caption, then the unlabeled dropdown, one row wide together.
		mainHandPoison = Kit.LabelRow(
			45,
			NO_POISONS,
			GetColor("BODY") .. L["OPTIONS_POISON_MAIN_HAND"] .. "|r",
			PoisonHandDropdown(L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"], "mainHandPoisonGroup")
		),
		spaceRogue3 = Spacer(47, NO_POISONS),
		offHandPoison = Kit.LabelRow(
			48,
			NO_POISONS,
			GetColor("BODY") .. L["OPTIONS_POISON_OFF_HAND"] .. "|r",
			PoisonHandDropdown(L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"], "offHandPoisonGroup")
		),
	}

	-- Pet Food Buffs' group context checkboxes, under its level filter.
	MacroOptions.UseWhenGroups(args, "petBuffFood", PetBuffActive, 24.5)

	return MacroOptions.Page(L["TAB_CLASS_MACROS"], args)
end
