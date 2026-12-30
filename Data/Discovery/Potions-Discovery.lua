local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- [ID] = {Healing Amount, Mana Amount, {Allowed Zones} or nil, requiredAlchemy or nil, Min Level, Vendor Price, Max Stack, Bind Type}, -- Name
ns.POTIONS = {
	[18839] = { 700, 0, nil, nil, 35, 250, 5, 1 }, -- Combat Healing Potion
	[18841] = { 0, 900, nil, nil, 41, 275, 5, 1 }, -- Combat Mana Potion
	[23578] = { 0, 1350, nil, nil, 49, 0, 10, 0 }, -- Diet McWeaksauce
	[4596] = { 140, 0, nil, nil, 5, 25, 5, 0 }, -- Discolored Healing Potion
	[1072] = { 0, 280, nil, nil, 0, 62, 10, 0 }, -- Full Moonshine
	[1710] = { 455, 0, nil, nil, 21, 125, 5, 0 }, -- Greater Healing Potion
	[223914] = { 585, 0, { 1425, 1431, 1440, 1444 }, nil, 20, 125, 5, 1 }, -- Greater Healing Potion
	[6149] = { 0, 700, nil, nil, 31, 120, 5, 0 }, -- Greater Mana Potion
	[929] = { 280, 0, nil, nil, 12, 75, 5, 0 }, -- Healing Potion
	[858] = { 140, 0, nil, nil, 3, 25, 5, 0 }, -- Lesser Healing Potion
	[3385] = { 0, 280, nil, nil, 14, 30, 5, 0 }, -- Lesser Mana Potion
	[241650] = { 3750, 0, nil, nil, 60, 25, 5, 0 }, -- Major Discolored Healing Potion
	[17348] = { 980, 0, { 1459, 1460, 1461 }, nil, 45, 250, 10, 1 }, -- Major Healing Draught
	[13446] = { 1050, 0, nil, nil, 45, 1000, 5, 0 }, -- Major Healing Potion
	[223913] = { 1350, 0, { 1425, 1431, 1440, 1444 }, nil, 40, 750, 5, 1 }, -- Major Healing Potion
	[17351] = { 0, 980, { 1459, 1460, 1461 }, nil, 45, 250, 10, 1 }, -- Major Mana Draught
	[13444] = { 0, 1350, nil, nil, 49, 1500, 5, 0 }, -- Major Mana Potion
	[18253] = { 1440, 1440, nil, nil, 50, 15, 5, 0 }, -- Major Rejuvenation Potion
	[3827] = { 0, 455, nil, nil, 22, 120, 5, 0 }, -- Mana Potion
	[118] = { 70, 0, nil, nil, 1, 5, 5, 0 }, -- Minor Healing Potion
	[2455] = { 0, 140, nil, nil, 5, 10, 5, 0 }, -- Minor Mana Potion
	[2456] = { 90, 90, nil, nil, 5, 15, 5, 0 }, -- Minor Rejuvenation Potion
	[3087] = { 0, 140, nil, nil, 0, 11, 10, 0 }, -- Mug of Shimmer Stout
	[17349] = { 560, 0, { 1459, 1460, 1461 }, nil, 35, 125, 10, 1 }, -- Superior Healing Draught
	[3928] = { 700, 0, nil, nil, 35, 250, 5, 0 }, -- Superior Healing Potion
	[17352] = { 0, 560, { 1459, 1460, 1461 }, nil, 35, 125, 10, 1 }, -- Superior Mana Draught
	[13443] = { 0, 900, nil, nil, 41, 400, 5, 0 }, -- Superior Mana Potion
	[23579] = { 1050, 0, nil, nil, 45, 0, 10, 0 }, -- The McWeaksauce Classic
	-- Whipper Root Tuber (11951) is absent on purpose: its live row is in Healthstones-Discovery.lua, sharing the Healthstone cooldown category.
	[9144] = { 1, 1, nil, nil, 35, 250, 5, 0 }, -- Wildvine Potion
}

-- [itemId] = true, -- Name: what else it does
ns.POTION_SIDE_EFFECTS = {
	[241650] = true, -- Major Discolored Healing Potion: heals, then hurts you for a share of that over time as a poison or disease
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, Season of Discovery 1.15.9.71313

Notes
	- Every potion this client knows that restores health or mana instantly on the potion cooldown, read by the item cache (Features/Macros-for-Consumables/Item-Cache.lua) for the Health Potion and Mana Potion macros. Healing Amount and Mana Amount are each effect's low end; requiredAlchemy is the Alchemy rank the tooltip requires.
	- Allowed Zones are uiMapIDs. The draughts' text says they work only in PvP battlegrounds: 1459 Alterac Valley, 1460 Warsong Gulch, 1461 Arathi Basin. Season of Discovery's Greater and Major Healing Potions (223914, 223913) carry a required area group (8228) their text doesn't mention: 1425 The Hinterlands, 1431 Duskwood, 1440 Ashenvale, 1444 Feralas.
	- Holy Spring Water (737) is left out on purpose, an oddball on the potion cooldown. Potions that do something else (rage, speed, protection, invisibility) are not in this table.
	- The family is every item whose use spell is on the potion cooldown (category 4) and heals or restores mana. Beyond these rows that finds Holy Spring Water, the rage potions, Deprecated Potion of Lesser Invulnerability (Fix) (2462), and 17350, a mana potion with no ItemSparse row (no name) and no source in QuestieDB's Classic items or Season of Discovery item base, so likely unobtainable; none is added.
	- Eye of the Storm (1956) is not a zone here: this client has none, and the draughts' text says only PvP battlegrounds.
	- Wildvine Potion (9144) is a Classic Era item the Classic Era report confirms, copied in; its 0 to 1,500 health and mana is entered as 1 and 1 so it ranks below every other potion. Season of Discovery's Greater and Major Healing Potions (223914, 223913) and Major Discolored Healing Potion (241650) came from the Classic Era tables on wago.tools (build 1.15.9.70003), and the Season of Discovery report's tooltips confirm their amounts.
	- POTION_SIDE_EFFECTS lists the potions in POTIONS whose use spell's text says it also harms you or has side effects. Features/Macros-for-Consumables/Item-Cache.lua reads it (hasSideEffects), and the Health Potion and Mana Potion macros leave these out unless Include Potions with Side Effects is on in that macro's section. Major Discolored Healing Potion's use spell says it heals, then hurts you for a share of that over time as a poison or disease. This build's SpellEffect holds 0 for both amounts, so the share isn't given here.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.15.9.70003
	https://wago.tools/db2/ItemSparse?build=1.15.9.70003
	https://wago.tools/db2/ItemEffect?build=1.15.9.70003
	https://wago.tools/db2/Spell?build=1.15.9.70003
	https://wago.tools/db2/SpellEffect?build=1.15.9.70003
	https://wago.tools/db2/SpellMisc?build=1.15.9.70003
	https://wago.tools/db2/SpellDuration?build=1.15.9.70003
	https://wago.tools/db2/SpellCastingRequirements?build=1.15.9.70003
	https://wago.tools/db2/AreaGroupMember?build=1.15.9.70003
	https://wago.tools/db2/UiMapAssignment?build=1.15.9.70003
	https://wago.tools/db2/ItemSparse?build=1.15.9.70576
	https://wago.tools/db2/Item?build=1.15.9.70576
	https://wago.tools/db2/ItemEffect?build=1.15.9.70576
	https://wago.tools/db2/SpellEffect?build=1.15.9.70576
	https://wago.tools/db2/Spell?build=1.15.9.70576
	https://wago.tools/db2/SpellMisc?build=1.15.9.70576
	https://wago.tools/db2/SpellDuration?build=1.15.9.70576
	https://wago.tools/db2/Item?build=1.15.9.71313
	https://wago.tools/db2/SpellName?build=1.15.9.71313
	https://wago.tools/db2/ItemSparse?build=1.15.9.71313
	https://wago.tools/db2/ItemEffect?build=1.15.9.71313
	https://wago.tools/db2/Spell?build=1.15.9.71313
	https://wago.tools/db2/SpellEffect?build=1.15.9.71313
	https://wago.tools/db2/SpellMisc?build=1.15.9.71313
	https://wago.tools/db2/SpellDuration?build=1.15.9.71313
	https://wago.tools/db2/SpellCastingRequirements?build=1.15.9.71313
	https://wago.tools/db2/AreaGroupMember?build=1.15.9.71313

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Sod/sodBaseItems.lua
]]
