local _, ns = ...

-- Stealth Abilities
ns.SHADOWMELD_SPELL_ID = 20580

ns.STEALTH_SPELL_ID = 1784

-- Cannibalize (Forsaken)
ns.CANNIBALIZE_SPELL_ID = 20577
ns.CANNIBALIZE_CREATURE_TYPE_IDS = { 6, 7 }
ns.CANNIBALIZE_RESTORES_MANA = true

-- Rapid Regeneration (Troll)
ns.RAPID_REGENERATION_SPELL_ID = 1260270

-- Races
ns.NIGHT_ELF_RACE_ID = 4
ns.UNDEAD_RACE_ID = 5
ns.TROLL_RACE_ID = 8

-- Druid Forms
ns.DRUID_DIRE_BEAR_FORM_SPELL_ID = 9634
ns.DRUID_BEAR_FORM_SPELL_ID = 5487
ns.DRUID_CAT_FORM_SPELL_ID = 768

-- Rogue Poisons Skill
ns.POISONS_SPELL_ID = 2842

-- Hunter Pet Spells
ns.CALL_PET_SPELL_ID = 883
ns.DISMISS_PET_SPELL_ID = 2641
ns.FEED_PET_SPELL_ID = 6991
ns.MEND_PET_SPELL_ID = 136
ns.REVIVE_PET_SPELL_ID = 982

-- Well Fed Buff
-- A "Well Fed" food buff, read for the buff's name; it is named Well Fed in every locale on every client.
ns.WELL_FED_SPELL_ID = 19705

-- Ranged Attack
-- Shoot, read for the one label the page gives its folded ranged-attack macro.
ns.SHOOT_SPELL_ID = 5019

-- Auto Attacks
-- Attack, Auto Shot, Shoot (a wand), Shoot Bow, Shoot Gun, Shoot Crossbow and Throw: the page's Basic Attacks.
ns.BASIC_ATTACK_SPELL_IDS = { 6603, 75, 5019, 2480, 7918, 7919, 2764 }

-- Ranged Weapon Attacks
-- { id = spellId, subclass = the weapon's Enum.ItemWeaponSubclass }, in the order the Shoot macro tries them.
ns.RANGED_ATTACKS = {
	{ id = 2764, subclass = 16 }, -- Throw
	{ id = 2480, subclass = 2 }, -- Shoot Bow
	{ id = 7918, subclass = 3 }, -- Shoot Gun
	{ id = 7919, subclass = 18 }, -- Shoot Crossbow
}

-- Call Pet Flyout
-- MoP Classic's spellbook holds Call Pet as this flyout; a book without one never matches it.
ns.CALL_PET_FLYOUT_ID = 9

-- Season of Discovery Spells
-- Season of Discovery's spell IDs start here, the same cut the Vanilla data tables make.
ns.SOD_FIRST_SPELL_ID = 300000

-- Restocker Example
-- Refreshing Spring Water, the staple the Restocker page's Example lines show short.
ns.SAMPLE_RESTOCK_ITEM_ID = 159

-- Mana Runes
-- The two runes the Mana Gem panel names, read for their names.
ns.DEMONIC_RUNE_ITEM_ID = 12662
ns.DARK_RUNE_ITEM_ID = 20520

-- Options Examples
-- Renew (Rank 6), the Swap New Ranks Example's spell, with Rank 5 as the rank it replaced.
ns.RANK_SWAP_SAMPLE_SPELL_ID = 6078
-- The two pet foods the Avoid Crafting Reagents tooltip names, read for their names.
ns.BIG_BEAR_MEAT_ITEM_ID = 3730
ns.OILY_BLACKMOUTH_ITEM_ID = 6358

-- Pet Buff Food
-- [itemID] = { buffSpellID, rank, settingKey, requiredLevel }, -- Item Name
ns.PET_BUFF_FOODS = {}

-- Professions
-- The profession skill lines the usability gates read ranks from. Each is found
-- in the skill list by the name the client gives its ID.
ns.FIRST_AID_SKILL_LINE_ID = 129
ns.ALCHEMY_SKILL_LINE_ID = 171
ns.ENGINEERING_SKILL_LINE_ID = 202
ns.FISHING_SKILL_LINE_ID = 356

-- The Mage's Comprehension skill, which Mage Scrolls read a scroll's tier against.
ns.COMPREHENSION_SKILL_LINE_ID = 3012
-- Scroll of Comprehension, whose buff Buff Duty's Mage Scrolls row shows for its icon.
ns.COMPREHENSION_SCROLL_ITEM_ID = 215257

-- The Engineering specialization Diagnostics checks the player for.
ns.GOBLIN_ENGINEER_SPELL_ID = 20222

-- The creature family the Rank Watch Example names a warlock's demon by.
ns.IMP_CREATURE_FAMILY_ID = 23 -- Imp

-- The Inventory Report Example's item when the bags hold no consumable: every character carries one.
ns.HEARTHSTONE_ITEM_ID = 6948 -- Hearthstone

-- Buff Duty
-- [constant] = spell or creature id, -- Name
ns.GAME_IDS = {
	PHASE_SHIFT_SPELL_ID = 4511, -- Phase Shift
	SHADOWFORM_SPELL_ID = 15473, -- Shadowform
	IMP_NPC_ID = 416, -- Imp (creature id)
}

-- Buff Duty: the generic eating and drinking auras, and Bloodrage
ns.FOOD_SPELL_ID = 433
ns.DRINK_SPELL_ID = 430
ns.BLOODRAGE_SPELL_ID = 2687

-- [spellID] = true, keyed by each ladder's first rank
ns.RANK_WATCH_WORN_DAMAGE_SPELL_IDS = {
	[467] = true, -- Thorns
	[7294] = true, -- Retribution Aura
	[2947] = true, -- Fire Shield
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Single spell, item, race and skill-line IDs the feature code reads by name, grouped by use. The client supplies every name the player sees from these IDs.
	- Shadowmeld and Stealth are the spells the Food and Water macros cast for Stealth Eating and Shadowmeld Drinking. Stealth is rank 1: C_Spell.GetSpellName resolves the base name "Stealth", which a bare /cast fires at the highest rank the rogue knows.
	- Cannibalize is the Forsaken racial, which channels off a corpse of the creature types listed (6 Undead, 7 Humanoid). It restores health and mana on this client, 7% of each every 2 sec, so CANNIBALIZE_RESTORES_MANA decides whether the Water macro may cast it.
	- Rapid Regeneration is the Troll racial on this client. The Food macro casts it in combat in place of eating, and the Bandage macro out of combat in place of bandaging while it is off cooldown (Tools-Troll.lua); the other clients have no such spell, so the constant is left nil there and the Class & Race panel hides the Troll section.
	- Poisons (2842) is the rogue poison-crafting skill, the same ID on Era and TBC. Knowing it gates the Poisons macro (a rogue without it can't apply poisons at all) and provides the middle-click crafting branch.
	- Well Fed (19705) is read for the buff's name, which is Well Fed in every locale on every client. The two mana runes are read for the names the Mana Gem panel shows.
	- The Options Examples: RANK_SWAP_SAMPLE_SPELL_ID is Renew (Rank 6, 6078), which the Swap New Ranks Example shows replacing Rank 5 (6077); both ranks are in this client's spell tables (Spell, build 1.60.1.71309). Big Bear Meat (3730) and Oily Blackmouth (6358) are the two pet foods the Avoid Crafting Reagents tooltip names, read for their names.
	- ns.PET_BUFF_FOODS holds the Hunter and Warlock pet buff foods: the pet-buff override offers the highest rank the bags hold, settingKey names each food's petBuffTypes toggle, and requiredLevel is the level a player needs before the food is offered. This client has none.
	- There is no GLOBAL_COOLDOWN_SPELL_ID: this client has no Global Cooldown spell (61304), so the Buff Duty key picker reads the global cooldown from one of the player's own Buff Duty spells, one with no cooldown of its own.
	- The profession skill lines are the ones the usability gates read ranks from; each is found in the skill list by the name the client gives its ID. The Goblin Engineer specialization is what Diagnostics checks the player for.
	- Comprehension (3012) is the Mage skill on this client that Buff Duty's Mage Scrolls read against each scroll's tier (Features/Buff-Duty/Buff-Duty-Scrolls.lua); SkillLine names it Comprehension.
	- RANK_WATCH_WORN_DAMAGE_SPELL_IDS lists the buffs that hit back, keyed by each Rank Watch ladder's first rank: the damage meter books their damage to whoever wears them, so Features/Rank-Watch/Rank-Watch-Detection-Forever.lua ignores their meter rows. They are every Rank Watch spell with a Damage Shield aura (SpellEffect EffectAura 15) on this build: Thorns, Retribution Aura and the Imp's Fire Shield.
	- Buff Duty: SHADOWFORM_SPELL_ID is Shadowform's aura, which Features/Buff-Duty/Buff-Duty.lua (InShadowform) looks for on the player, so the Holy buffs marked noShadowform are left out while it's up. IMP_NPC_ID is the warlock Imp's creature ID, the one inside a pet's GUID, which Features/Buff-Duty/Buff-Duty-Pets.lua (ImpOut) matches to tell whether an Imp is out in the group. It is a creature ID, a kind the client's tables don't hold, so wago.tools can't check it.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=1.60.1.70450
	https://wago.tools/db2/ItemSparse?build=1.60.1.70450
	https://wago.tools/db2/ManifestInterfaceData?build=1.60.1.70450
	https://wago.tools/db2/SpellName?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70862
	https://wago.tools/db2/Item?build=1.60.1.70959
	https://wago.tools/db2/SpellName?build=1.60.1.70959
	https://wago.tools/db2/ItemSparse?build=1.60.1.70959
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70959
	https://wago.tools/db2/Spell?build=1.60.1.70959
	https://wago.tools/db2/SpellMisc?build=1.60.1.70959
	https://wago.tools/db2/SpellEffect?build=1.60.1.70959
	https://wago.tools/db2/SpellLevels?build=1.60.1.70959
	https://wago.tools/db2/CreatureFamily?build=1.60.1.70959
	https://wago.tools/db2/Item?build=1.60.1.71037
	https://wago.tools/db2/ItemSparse?build=1.60.1.71037
	https://wago.tools/db2/SpellName?build=1.60.1.71037
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/ItemSparse?build=1.60.1.71139
	https://wago.tools/db2/ManifestInterfaceData?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71139
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SpellMisc?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellLevels?build=1.60.1.71139
	https://wago.tools/db2/CreatureFamily?build=1.60.1.71139
	https://wago.tools/db2/SkillLine?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71309
	https://wago.tools/db2/SpellName?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/SkillLine?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619


QuestieDB
	None.
]]
