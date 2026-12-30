local _, ns = ...

-- [scrollType] = { classes = "ALL" or { classToken, ... }, items = { ... }, conflictSpells = { ... } }
ns.SCROLL_DATA = {
	Agility = {
		classes = { "DRUID", "HUNTER", "PALADIN", "ROGUE", "WARRIOR" },
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10309, 12174, 55, 17 }, -- Scroll of Agility IV
			{ 4425, 8117, 40, 13 }, -- Scroll of Agility III
			{ 1477, 8116, 25, 9 }, -- Scroll of Agility II
			{ 3012, 8115, 10, 5 }, -- Scroll of Agility
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[1250918] = 25, -- Elixir of Cunning
			[11334] = 25, -- Elixir of Greater Agility
			[17538] = 25, -- Elixir of the Mongoose
			[10669] = 25, -- Ground Scorpok Assay
			[1250985] = 18, -- Elixir of Ferocity
			[11328] = 15, -- Elixir of Agility
			[3160] = 8, -- Elixir of Lesser Agility
			[2374] = 4, -- Elixir of Minor Agility
		},
	},
	Intellect = {
		classes = { "DRUID", "HUNTER", "MAGE", "PALADIN", "PRIEST", "SHAMAN", "WARLOCK" },
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10308, 12176, 50, 16 }, -- Scroll of Intellect IV
			{ 4419, 8098, 35, 12 }, -- Scroll of Intellect III
			{ 2290, 8097, 20, 8 }, -- Scroll of Intellect II
			{ 955, 8096, 5, 4 }, -- Scroll of Intellect
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[23028] = 31, -- Arcane Brilliance
			[10157] = 31, -- Arcane Intellect (Rank 5)
			[10156] = 22, -- Arcane Intellect (Rank 4)
			[1461] = 15, -- Arcane Intellect (Rank 3)
			[1460] = 7, -- Arcane Intellect (Rank 2)
			[1459] = 2, -- Arcane Intellect (Rank 1)
			[16327] = 30, -- Juju Guile
			[10692] = 25, -- Cerebral Cortex Compound
			[1250918] = 25, -- Elixir of Cunning
			[11396] = 25, -- Elixir of Greater Intellect
			[1250940] = 25, -- Elixir of the Owl
			[17535] = 18, -- Elixir of the Sages
			[1250989] = 10, -- Elixir of Intellect
			[1250988] = 6, -- Elixir of Lesser Intellect
			[3166] = 3, -- Elixir of Wisdom
		},
	},
	Protection = {
		classes = "ALL",
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10305, 12175, 45, 240 }, -- Scroll of Protection IV
			{ 4421, 8095, 30, 180 }, -- Scroll of Protection III
			{ 1478, 8094, 15, 120 }, -- Scroll of Protection II
			{ 3013, 8091, 1, 60 }, -- Scroll of Protection
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[1250920] = 500, -- Elixir of the Phalanx
			[11348] = 450, -- Elixir of Greater Defense
			[11349] = 250, -- Elixir of Defense
			[15233] = 200, -- Crystal Ward
			[3220] = 150, -- Elixir of Lesser Defense
			[673] = 50, -- Elixir of Minor Defense
		},
	},
	Stamina = {
		classes = "ALL",
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10307, 12178, 50, 16 }, -- Scroll of Stamina IV
			{ 4422, 8101, 35, 12 }, -- Scroll of Stamina III
			{ 1711, 8100, 20, 8 }, -- Scroll of Stamina II
			{ 1180, 8099, 5, 4 }, -- Scroll of Stamina
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[10938] = 70, -- Power Word: Fortitude (Rank 6)
			[21564] = 70, -- Prayer of Fortitude (Rank 2)
			[10937] = 56, -- Power Word: Fortitude (Rank 5)
			[21562] = 56, -- Prayer of Fortitude (Rank 1)
			[2791] = 42, -- Power Word: Fortitude (Rank 4)
			[1245] = 26, -- Power Word: Fortitude (Rank 3)
			[1244] = 10, -- Power Word: Fortitude (Rank 2)
			[1243] = 4, -- Power Word: Fortitude (Rank 1)
			[1293740] = 30, -- Flask of Natural Accuracy
			[1293741] = 30, -- Flask of Natural Aggression
			[1293742] = 30, -- Flask of Natural Precision
			[1293743] = 30, -- Flask of Natural Swiftness
			[24382] = 50, -- Spirit of Zanza
			[10668] = 25, -- Lung Juice Cocktail
			[17537] = 18, -- Elixir of Brute Force
		},
	},
	Spirit = {
		classes = { "DRUID", "MAGE", "PALADIN", "PRIEST", "SHAMAN" },
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10306, 12177, 45, 15 }, -- Scroll of Spirit IV
			{ 4424, 8114, 30, 11 }, -- Scroll of Spirit III
			{ 1712, 8113, 15, 7 }, -- Scroll of Spirit II
			{ 1181, 8112, 1, 3 }, -- Scroll of Spirit
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[27841] = 40, -- Divine Spirit (Rank 4)
			[27681] = 40, -- Prayer of Spirit (Rank 1)
			[14819] = 33, -- Divine Spirit (Rank 3)
			[14818] = 23, -- Divine Spirit (Rank 2)
			[14752] = 17, -- Divine Spirit (Rank 1)
			[24382] = 50, -- Spirit of Zanza
			[15231] = 30, -- Crystal Force
			[1250941] = 25, -- Elixir of Sages
			[1250981] = 25, -- Elixir of the Whale
			[10693] = 25, -- Gizzard Gum
			[1250979] = 18, -- Elixir of Greater Spirit
			[17535] = 18, -- Elixir of the Sages
			[1250978] = 10, -- Elixir of Spirit
			[1250976] = 6, -- Elixir of Lesser Spirit
			[1250974] = 3, -- Elixir of Minor Spirit
		},
	},
	Strength = {
		classes = { "DRUID", "PALADIN", "SHAMAN", "WARRIOR" },
		-- {itemID, buffID, requiredLevel, amount}, -- Name
		items = {
			{ 10310, 12179, 55, 17 }, -- Scroll of Strength IV
			{ 4426, 8120, 40, 13 }, -- Scroll of Strength III
			{ 2289, 8119, 25, 9 }, -- Scroll of Strength II
			{ 954, 8118, 10, 5 }, -- Scroll of Strength
		},
		-- [spellID] = amount, -- Name
		conflictSpells = {
			[16323] = 30, -- Juju Power
			[11405] = 25, -- Elixir of Greater Strength
			[1250986] = 25, -- Elixir of the Grizzly
			[10667] = 25, -- R.O.I.D.S.
			[17537] = 18, -- Elixir of Brute Force
			[1250985] = 18, -- Elixir of Ferocity
			[1250984] = 10, -- Elixir of Strength
			[8212] = 8, -- Elixir of Giant Growth
			[3164] = 8, -- Elixir of Ogre Strength
			[2367] = 4, -- Elixir of Minor Strength
		},
	},
}

-- { itemID, requiredLevel, requiredComprehension, kind, enchantID or buffID, weaponSubclassMask or nil }, -- Name
ns.MAGE_SCROLL_DATA = {
	{ 215257, 0, 1, "buff", 435563 }, -- Scroll of Comprehension
	{ 275067, 5, 1, "imbue", 8698, 32768 }, -- Scroll of Imbue Chillknife
	{ 274947, 5, 1, "imbue", 8700, 1024 }, -- Scroll of Imbue Lesser Flame
	{ 275069, 5, 1, "familiar", 1296202 }, -- Scroll of Rat Familiar
	{ 277487, 16, 15, "imbue", 8706, 1024 }, -- Scroll of Imbue Baleflame
	{ 277485, 16, 15, "imbue", 8709, 1024 }, -- Scroll of Imbue Frost
	{ 277488, 16, 15, "imbue", 8710, 32768 }, -- Scroll of Imbue Iceknife
	{ 277489, 16, 15, "imbue", 8707, 128 }, -- Scroll of Imbue Spark
	{ 277486, 16, 15, "imbue", 8708, 1024 }, -- Scroll of Imbue Striking
	{ 277483, 16, 15, "familiar", 1302285 }, -- Scroll of Frog Familiar
	{ 277494, 25, 50, "imbue", 8711, 1024 }, -- Scroll of Imbue Accuracy
	{ 277496, 25, 50, "imbue", 8714, 1024 }, -- Scroll of Imbue Balefrost
	{ 277497, 25, 50, "imbue", 8713, 1024 }, -- Scroll of Imbue Flame
	{ 277498, 25, 50, "imbue", 8715, 32768 }, -- Scroll of Imbue Manablade
	{ 277495, 25, 50, "imbue", 8712, 1024 }, -- Scroll of Imbue Quickening
	{ 277493, 25, 50, "familiar", 1302303 }, -- Scroll of Cat Familiar
	{ 277500, 46, 175, "imbue", 8716, 1024 }, -- Scroll of Imbue Greater Flame
	{ 277501, 46, 175, "imbue", 8717, 1024 }, -- Scroll of Imbue Greater Frost
	{ 277502, 46, 175, "imbue", 8718, 1024 }, -- Scroll of Imbue Precision
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- The stat scrolls, read by Features/Macros-for-Consumables/Scanner/Scanner-Auras.lua (FindBestScroll) to pick a scroll whose buff the player lacks. Each type lists its scrolls as { itemID, buffID, requiredLevel, amount }: the buff is the aura the scroll leaves, requiredLevel the level the tooltip requires, amount the stat it grants.
	- classes is who the type is on for by default (Data/Default-Settings.lua, scrollTypes): "ALL", or the class tokens whose characters get use from the stat, by class and never by spec. It follows Play It Forward's CONSUMABLE_CLASSES (Data/{Game}/Match-Classes-{Game}.lua there), the stat each class's gear wants, with Paladins added to Agility: Stamina and Protection go to everyone; Strength to Druids, Paladins, Shamans and Warriors; Agility to Druids, Hunters, Paladins, Rogues and Warriors; Intellect to every mana user, Hunters included; Spirit to Druids, Mages, Paladins, Priests and Shamans. The player can still tick any type on or off.
	- conflictSpells lists the buffs a scroll can't stack with, keyed by spell ID, with the amount each grants; a scroll is skipped while the player has a conflicting buff at least as strong. Class buffs come first. Agility, Protection and Strength list no class buffs; Protection stacks with Devotion Aura, Stoneskin and the like.
	- After the class buffs come every elixir, flask and other consumable buff in ns.ELIXIR_BUFF_IDS and ns.FLASK_BUFF_IDS (Data/{Game}/Elixirs-{Game}.lua) that raises the same stat: a SpellEffect Mod Stat aura (29) for the stat, or aura 674 on armor (this client's armor aura) for Protection, at its amount on this build. A buff that raises two stats, such as Elixir of the Sages, is listed under both. Only Elixir of the Mongoose blocking Scroll of Agility is confirmed in game (GitHub issue #3); the rest follow the same rule without an in-game check. That errs toward skipping a scroll that would have stacked rather than building a scroll line that fails on use.
	- A row may carry a fifth column, a class token, for a scroll only that class can read; FindBestScroll skips it for every other class. No row uses it today.
	- stacksWith is optional on any type: items lists the scrolls, spells the conflictSpells they stack with. Every other conflict still covers those scrolls, and the listed spells still cover the type's other scrolls. No type uses it today.
	- MAGE_SCROLL_DATA lists the Mage scrolls from https://www.warcrafttavern.com/forever/guides/mage-scrolls/ (read 2026-12-10) whose use leaves something that lasts, read by Features/Buff-Duty/Buff-Duty-Scrolls.lua. requiredLevel is ItemSparse RequiredLevel. requiredComprehension is the guide's tier: 1 (the skill learned), 15, 50 or 175; the items name no RequiredSkill, so the tier is the guide's word, not the client's. The Imbue scrolls' use spell is SpellEffect 360 on the caster with the enchant in EffectMiscValue_0, a SpellItemEnchantment lasting 3600 seconds; the familiars' is a summon and a Mod Stat aura (29) on Intellect for an hour; Scroll of Comprehension's is a Mod Skill aura (30) on skill line 3012 for an hour. The familiars moved here from Intellect at the maintainer's word, so they show whatever other Intellect buff is up.
	- Left out: the Mage scrolls whose use leaves nothing to see afterward, as SpellEffect shows. Cryoblast and Greater Cryoblast deal damage (2), Confuse Beast and Rebuke Elemental put a 20-second aura on the target, Khadgar's Unlocking opens a lock (33), Liminal Passage teleports (3), Minor Evocation channels for 4 seconds, and Saber, Blade and Wit create an item (24). Scroll of Imbue Spellbreak (277503) is left out too: the guide doesn't list it, QuestieDB names no source, and on this build its use spell is Imbue Lesser Flame's (1295720), which reads as a placeholder. Its Wowhead page, checked on 2026-12-30, lists no source either.
	- weaponSubclassMask is the weapon an Imbue scroll's spell needs, from SpellEquippedItems EquippedItemSubclass, one bit per weapon subclass; Buff Duty offers the scroll only while the main hand holds that weapon. A staff (1024) for Lesser Flame, Baleflame, Frost, Striking, Accuracy, Balefrost, Flame, Quickening, Greater Flame, Greater Frost and Precision; a dagger (32768) for Chillknife, Iceknife and Manablade; a one-handed sword (128) for Spark.
	- Unchecked in game: that a weapon holds one Mage imbue at a time, and that one familiar replaces another. Either way a scroll whose kind is already up stays hidden, which never builds a line that fails.
	- WoW Forever raised Power Word: Fortitude and Prayer of Fortitude (4/10/26/42/56/70 by rank); the conflict amounts follow.
	- MAGE_SCROLL_DATA's kind says what to look for: "imbue" an enchant on a weapon (any of these covers every imbue scroll), "familiar" a familiar's buff (any familiar covers every familiar scroll), "buff" the scroll's own buff. Buff Duty's Mage Scrolls row takes Scroll of Comprehension's buff for the panel icon, finding its row by ns.COMPREHENSION_SCROLL_ITEM_ID (Data/Camelot/Game-IDs-Camelot.lua).

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/forever/item=277503

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.70450
	https://wago.tools/db2/ItemSparse?build=1.60.1.70450
	https://wago.tools/db2/ItemEffect?build=1.60.1.70450
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70450
	https://wago.tools/db2/Spell?build=1.60.1.70450
	https://wago.tools/db2/SpellEffect?build=1.60.1.70450
	https://wago.tools/db2/SpellMisc?build=1.60.1.70450
	https://wago.tools/db2/SpellDuration?build=1.60.1.70450
	https://wago.tools/db2/Item?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70862
	https://wago.tools/db2/ItemEffect?build=1.60.1.70862
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellName?build=1.60.1.70862
	https://wago.tools/db2/SpellEffect?build=1.60.1.70862
	https://wago.tools/db2/Item?build=1.60.1.70959
	https://wago.tools/db2/SpellName?build=1.60.1.70959
	https://wago.tools/db2/ItemSparse?build=1.60.1.70959
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70959
	https://wago.tools/db2/Spell?build=1.60.1.70959
	https://wago.tools/db2/SpellMisc?build=1.60.1.70959
	https://wago.tools/db2/SpellEffect?build=1.60.1.70959
	https://wago.tools/db2/SpellLevels?build=1.60.1.70959
	https://wago.tools/db2/Item?build=1.60.1.71037
	https://wago.tools/db2/ItemSparse?build=1.60.1.71037
	https://wago.tools/db2/SpellName?build=1.60.1.71037
	https://wago.tools/db2/Item?build=1.60.1.71139
	https://wago.tools/db2/ItemSparse?build=1.60.1.71139
	https://wago.tools/db2/ItemEffect?build=1.60.1.71139
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellMisc?build=1.60.1.71139
	https://wago.tools/db2/SpellDuration?build=1.60.1.71139
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/SpellLevels?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71309
	https://wago.tools/db2/SpellName?build=1.60.1.71309
	https://wago.tools/db2/ItemSparse?build=1.60.1.71309
	https://wago.tools/db2/ItemEffect?build=1.60.1.71309
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71309
	https://wago.tools/db2/SpellEffect?build=1.60.1.71309
	https://wago.tools/db2/SpellMisc?build=1.60.1.71309
	https://wago.tools/db2/SpellDuration?build=1.60.1.71309
	https://wago.tools/db2/SpellItemEnchantment?build=1.60.1.71309
	https://wago.tools/db2/SkillLine?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/ItemSparse?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/SpellMisc?build=1.60.1.71346
	https://wago.tools/db2/SpellDuration?build=1.60.1.71346
	https://wago.tools/db2/SpellItemEnchantment?build=1.60.1.71346
	https://wago.tools/db2/SkillLine?build=1.60.1.71346
	https://wago.tools/db2/Spell?build=1.60.1.71346
	https://wago.tools/db2/SpellEquippedItems?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71619
	https://wago.tools/db2/ItemEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellEffect?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
