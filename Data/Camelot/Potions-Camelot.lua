local _, ns = ...

-- [ID] = {Healing Amount, Mana Amount, {Allowed Zones} or nil, requiredAlchemy or nil, Min Level, Vendor Price, Max Stack, Bind Type}, -- Name
ns.POTIONS = {
	[18839] = { 875, 0, nil, nil, 35, 250, 5, 1 }, -- Combat Healing Potion
	[18841] = { 0, 900, nil, nil, 41, 275, 5, 1 }, -- Combat Mana Potion
	[23578] = { 0, 1350, nil, nil, 49, 0, 10, 0 }, -- Diet McWeaksauce
	[247240] = { 750, 0, nil, nil, 12, 75, 5, 0 }, -- Discolored Healing Potion
	[1072] = { 0, 280, nil, nil, 0, 62, 10, 0 }, -- Full Moonshine
	[247241] = { 1219, 0, nil, nil, 21, 125, 5, 0 }, -- Greater Discolored Healing Potion
	[1710] = { 569, 0, nil, nil, 21, 125, 5, 0 }, -- Greater Healing Potion
	[287977] = { 569, 0, nil, nil, 1, 125, 20, 1 }, -- Greater Healing Potion
	[6149] = { 0, 700, nil, nil, 31, 120, 5, 0 }, -- Greater Mana Potion
	[929] = { 350, 0, nil, nil, 12, 75, 5, 0 }, -- Healing Potion
	[247239] = { 375, 0, nil, nil, 3, 25, 5, 0 }, -- Lesser Discolored Healing Potion
	[858] = { 175, 0, nil, nil, 3, 25, 5, 0 }, -- Lesser Healing Potion
	[287967] = { 175, 0, nil, nil, 1, 25, 20, 1 }, -- Lesser Healing Potion
	[3385] = { 0, 280, nil, nil, 14, 30, 5, 0 }, -- Lesser Mana Potion
	[287969] = { 0, 280, nil, nil, 1, 30, 20, 1 }, -- Lesser Mana Potion
	[17348] = { 1225, 0, { 1459, 1460, 1461 }, nil, 45, 250, 10, 1 }, -- Major Healing Draught
	[13446] = { 1313, 0, nil, nil, 45, 1000, 5, 0 }, -- Major Healing Potion
	[17351] = { 0, 980, { 1459, 1460, 1461 }, nil, 45, 250, 10, 1 }, -- Major Mana Draught
	[13444] = { 0, 1350, nil, nil, 49, 1500, 5, 0 }, -- Major Mana Potion
	[18253] = { 1800, 1440, nil, nil, 50, 15, 5, 0 }, -- Major Rejuvenation Potion
	[3827] = { 0, 455, nil, nil, 22, 120, 5, 0 }, -- Mana Potion
	[4596] = { 188, 0, nil, nil, 5, 25, 5, 0 }, -- Minor Discolored Healing Potion
	[118] = { 88, 0, nil, nil, 1, 5, 5, 0 }, -- Minor Healing Potion
	[287966] = { 88, 0, nil, nil, 1, 5, 20, 1 }, -- Minor Healing Potion
	[2455] = { 0, 140, nil, nil, 5, 10, 5, 0 }, -- Minor Mana Potion
	[287968] = { 0, 140, nil, nil, 1, 10, 20, 1 }, -- Minor Mana Potion
	[2456] = { 113, 90, nil, nil, 5, 15, 5, 0 }, -- Minor Rejuvenation Potion
	[3087] = { 0, 140, nil, nil, 0, 11, 10, 0 }, -- Mug of Shimmer Stout
	[268883] = { 350, 0, nil, nil, 12, 0, 5, 0 }, -- Perishable Healing Potion
	[268882] = { 175, 0, nil, nil, 3, 0, 5, 0 }, -- Perishable Lesser Healing Potion
	[268881] = { 88, 0, nil, nil, 1, 0, 5, 0 }, -- Perishable Minor Healing Potion
	[247242] = { 1875, 0, nil, nil, 35, 250, 5, 0 }, -- Superior Discolored Healing Potion
	[17349] = { 700, 0, { 1459, 1460, 1461 }, nil, 35, 125, 10, 1 }, -- Superior Healing Draught
	[3928] = { 875, 0, nil, nil, 35, 250, 5, 0 }, -- Superior Healing Potion
	[17352] = { 0, 560, { 1459, 1460, 1461 }, nil, 35, 125, 10, 1 }, -- Superior Mana Draught
	[13443] = { 0, 900, nil, nil, 41, 400, 5, 0 }, -- Superior Mana Potion
	[274935] = { 900, 720, nil, nil, 35, 150, 5, 1 }, -- Tessa's Tonic
	[23579] = { 1313, 0, nil, nil, 45, 0, 10, 0 }, -- The McWeaksauce Classic
	[9144] = { 1, 1, nil, nil, 35, 250, 5, 0 }, -- Wildvine Potion
	[255663] = { 32, 21, { 2521 }, nil, 0, 4, 50, 0 }, -- Windstone
	-- Whipper Root Tuber (11951) is absent on purpose: its live row is in Healthstones-Camelot.lua, sharing the Healthstone cooldown category.
	-- Major Discolored Healing Potion (241650) is deliberately absent; it is a Season of Discovery item the Forever client still knows.
}

-- [itemId] = true, -- Name: what else it does
ns.POTION_SIDE_EFFECTS = {
	[4596] = true, -- Minor Discolored Healing Potion: heals, then hurts you for 75% of that over time as a poison or disease
	[247239] = true, -- Lesser Discolored Healing Potion: heals, then hurts you for 75% of that over time as a poison or disease
	[247240] = true, -- Discolored Healing Potion: heals, then hurts you for 75% of that over time as a poison or disease
	[247241] = true, -- Greater Discolored Healing Potion: heals, then hurts you for 75% of that over time as a poison or disease
	[247242] = true, -- Superior Discolored Healing Potion: heals, then hurts you for 75% of that over time as a poison or disease
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Every potion this client knows that restores health or mana instantly on the potion cooldown, read by the item cache (Features/Macros-for-Consumables/Item-Cache.lua) for the Health Potion and Mana Potion macros. Healing Amount and Mana Amount are each effect's low end (SpellEffect's EffectBasePointsF times 1 minus half its Variance, to the nearest whole point); requiredAlchemy is the Alchemy rank the tooltip requires.
	- Allowed Zones are uiMapIDs. The draughts' text says they work only in PvP battlegrounds: 1459 Alterac Valley, 1460 Warsong Gulch, 1461 Arathi Basin.
	- Holy Spring Water (737) is left out on purpose, an oddball on the potion cooldown. Potions that do something else (rage, speed, protection, invisibility) are not in this table.
	- Windstone's spell requires area 16593 (Zephras Isle), which UiMapAssignment maps to uiMap 2521; its text says it can't be used outside Skywall. Wildvine Potion's 0 to 1,875 health and mana is entered as 1 and 1, as in Vanilla and TBC, so it ranks below every other potion.
	- Minor and Lesser Healing, Minor and Lesser Mana, and Greater Healing (287966-287969, 287977) are WoW Forever's level-1 copies of the originals, with the same use spells and the originals' values, which Validate Data confirmed on build 1.60.1.70450.
	- Superior Healing Potion (288896) and Superior Mana Potion (288897) are WoW Forever level-1 copies like the ones above, but no spell on this client creates them and QuestieDB's Forever item base lists no drop, vendor or quest for them, so they are left out as likely unobtainable. Their Wowhead pages (read 2026-12-30) list no source either. (QuestieDB lists none for the copies above either; those rows predate this test.)
	- Season of Discovery items are left out even though this client knows many of their IDs (any ID of 200000 or more that the Classic Era tables also hold): they live only in Data/Discovery/. Where a table would otherwise pick one up, a deliberately-absent line in the table says so.
	- 17350, a nameless item that restores mana on the potion cooldown, is left out as likely unobtainable: it has no ItemSparse row on this build, no spell makes it, QuestieDB lists no source, and Wowhead has no page for it (2026-12-30).
	- POTION_SIDE_EFFECTS lists the potions in POTIONS whose use spell's text says it also harms you or has side effects. Features/Macros-for-Consumables/Item-Cache.lua reads it (hasSideEffects), and the Health Potion and Mana Potion macros leave these out unless Include Potions with Side Effects is on in that macro's section. The Discolored Healing Potions' use spells say they heal, then hurt you over time as a poison or disease; SpellEffect's second effect puts that at 75% of the heal.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/forever/item=288896
	https://www.wowhead.com/forever/item=288897
	https://www.wowhead.com/forever/item=274935

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.70450
	https://wago.tools/db2/ItemSparse?build=1.60.1.70450
	https://wago.tools/db2/ItemEffect?build=1.60.1.70450
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70450
	https://wago.tools/db2/Spell?build=1.60.1.70450
	https://wago.tools/db2/SpellEffect?build=1.60.1.70450
	https://wago.tools/db2/SpellMisc?build=1.60.1.70450
	https://wago.tools/db2/SpellDuration?build=1.60.1.70450
	https://wago.tools/db2/SpellCastingRequirements?build=1.60.1.70450
	https://wago.tools/db2/AreaGroupMember?build=1.60.1.70450
	https://wago.tools/db2/UiMapAssignment?build=1.60.1.70450
	https://wago.tools/db2/Item?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70862
	https://wago.tools/db2/ItemEffect?build=1.60.1.70862
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellEffect?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70938
	https://wago.tools/db2/Item?build=1.60.1.70938
	https://wago.tools/db2/ItemEffect?build=1.60.1.70938
	https://wago.tools/db2/SpellEffect?build=1.60.1.70938
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70938
	https://wago.tools/db2/Item?build=1.60.1.70959
	https://wago.tools/db2/ItemSparse?build=1.60.1.70959
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70959
	https://wago.tools/db2/Item?build=1.60.1.71037
	https://wago.tools/db2/ItemSparse?build=1.60.1.71037
	https://wago.tools/db2/Item?build=1.60.1.71139
	https://wago.tools/db2/ItemSparse?build=1.60.1.71139
	https://wago.tools/db2/ItemEffect?build=1.60.1.71139
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellMisc?build=1.60.1.71139
	https://wago.tools/db2/SpellDuration?build=1.60.1.71139
	https://wago.tools/db2/SpellCastingRequirements?build=1.60.1.71139
	https://wago.tools/db2/AreaGroupMember?build=1.60.1.71139
	https://wago.tools/db2/UiMapAssignment?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71309
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71309
	https://wago.tools/db2/ItemEffect?build=1.60.1.71309
	https://wago.tools/db2/SpellEffect?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemSparse?build=1.60.1.71346
	https://wago.tools/db2/Spell?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619
	https://wago.tools/db2/ItemEffect?build=1.60.1.71619
	https://wago.tools/db2/Spell?build=1.60.1.71619
	https://wago.tools/db2/SpellEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellMisc?build=1.60.1.71619
	https://wago.tools/db2/SpellDuration?build=1.60.1.71619
	https://wago.tools/db2/SpellCastingRequirements?build=1.60.1.71619
	https://wago.tools/db2/AreaGroupMember?build=1.60.1.71619
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
