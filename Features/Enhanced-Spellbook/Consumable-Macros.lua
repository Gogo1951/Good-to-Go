local _, ns = ...
local L = ns.L

--[[
	Consumable Macros' macros on the page: the consumable macros it keeps pointed at the best item in the bags.
	Consumable Macros writes and owns those WoW macros (Features/Macros-for-Consumables/Macros); the page only
	shows the ones that exist and picks them up, so nothing here creates, rewrites or tags one. A tile's icon is
	the item the macro uses now, read again whenever the tile is drawn, as Consumable Macros rewrites the macro
	when the bags change; its note is Dynamic Item rather than the item's name, which changes with the bags.
]]

-- In the order the Consumable Macros panel's Which Macros to Create toggles list them, keyed by ns.MACRO_CONFIG's type.
local TYPES = {
	"Bandage",
	"Explosive",
	"Feed Pet",
	"Fishing Lure",
	"Food",
	"Health Potion",
	"Healthstone",
	"Mana Gem",
	"Mana Potion",
	"Poisons",
	"Soulstone",
	"Water",
}

--[[
	The options page with each type's settings, as { registry key, the name Options/Options.lua registers it with }, for
	its tile's right-click menu. The Soulstone macro has only its switch, on Consumable Macros itself.
]]
local FOOD_DRINKS = { "FoodDrinks", "OPTIONS_FOOD_WATER_HEADER" }
local POTIONS_MANA_GEMS = { "PotionsManaGems", "TAB_POTIONS_MANA_GEMS" }
local CLASS_MACROS = { "ClassMacros", "TAB_CLASS_MACROS" }
local SETTINGS_PAGES = {
	["Bandage"] = { "Bandages", "TAB_BANDAGES" },
	["Explosive"] = { "Explosives", "OPTIONS_EXPLOSIVES_HEADER" },
	["Feed Pet"] = CLASS_MACROS,
	["Fishing Lure"] = { "FishingLure", "TAB_FISHING_LURE" },
	["Food"] = FOOD_DRINKS,
	["Health Potion"] = POTIONS_MANA_GEMS,
	["Healthstone"] = { "Healthstone", "TAB_HEALTHSTONE" },
	["Mana Gem"] = POTIONS_MANA_GEMS,
	["Mana Potion"] = POTIONS_MANA_GEMS,
	["Poisons"] = CLASS_MACROS,
	["Soulstone"] = { "Macros", "TAB_CONSUMABLE_MACROS" },
	["Water"] = FOOD_DRINKS,
}

-- The registry key and name of the options page with a type's settings.
function ns.ConsumableSettingsPage(macroType)
	local page = SETTINGS_PAGES[macroType]
	return page[1], L[page[2]]
end

-- For these classes the macro also casts a ranked spell, so the note reads Dynamic Rank too.
local SPELL_CLASSES = {
	["Feed Pet"] = "HUNTER",
	["Food"] = "MAGE",
	["Healthstone"] = "WARLOCK",
	["Mana Gem"] = "MAGE",
	["Soulstone"] = "WARLOCK",
	["Water"] = "MAGE",
}

-- The type's default item's icon while the bags hold nothing it can use.
function ns.ReadConsumableMacro(macro)
	local index = GetMacroIndexByName(macro.wowName)
	local body = index > 0 and GetMacroBody(index) or nil
	local itemName, itemLink
	if index > 0 then
		itemName, itemLink = GetMacroItem(index)
	end
	local defaultItem = ns.MACRO_DEFAULT_ITEM_IDS[macro.type]
	macro.body = body or ""
	macro.itemName, macro.itemLink = itemName, itemLink
	macro.icon = (itemLink and C_Item.GetItemIconByID(itemLink))
		or (defaultItem and C_Item.GetItemIconByID(defaultItem))
		or ns.QUESTION_MARK_ICON
end

--[[
	The page macros for the Consumable Macros macros that exist, in TYPES' order. Each carries consumable = true, its
	WoW macro's name as wowName (Consumable Macros' own, "- Food", in place of the page's prefix), and its name as
	the Consumable Macros panel shows it, without the dash. dynamicRank marks a type the player's class can also cast
	(SPELL_CLASSES).
]]
function ns.ConsumablePageMacros()
	local macros = {}
	local playerClass = select(2, UnitClass("player"))
	for position, macroType in ipairs(TYPES) do
		local config = ns.MACRO_CONFIG[macroType]
		if config and GetMacroIndexByName(config.macro) > 0 then
			local macro = {
				consumable = true,
				type = macroType,
				name = (config.macro:gsub("^%- ", "")),
				wowName = config.macro,
				macroName = config.macro,
				category = L["SECTION_CONSUMABLES"],
				priority = position,
				dynamicRank = SPELL_CLASSES[macroType] == playerClass,
			}
			ns.ReadConsumableMacro(macro)
			macros[#macros + 1] = macro
		end
	end
	return macros
end
