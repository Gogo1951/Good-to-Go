local _, ns = ...
local Data = ns.Data

local ALL, TANK, OFF = Data.BUFF_AUDIENCE.ALL, Data.BUFF_AUDIENCE.TANK, Data.BUFF_AUDIENCE.OFF
local BLESSING = "BLESSING"
local ASPECT, MAGE_ARMOR, PALADIN_AURA = "ASPECT", "MAGE_ARMOR", "PALADIN_AURA"
local SHAMAN_SHIELD, WARLOCK_ARMOR, WARLOCK_DEMON = "SHAMAN_SHIELD", "WARLOCK_ARMOR", "WARLOCK_DEMON"
local MISSING = Data.SELF_REFRESH_MISSING
local MAIN, OFF_HAND = "MAIN", "OFF"

-- On this client a pet takes no stat buffs: Buff Duty offers a pet only the rows marked pets = true.
ns.BUFF_DUTY_PETS_FLAGGED_ONLY = true

-- Whether Well Fed and Scrolls show on the Self-Buffs list When Missing by default (else Off).
ns.BUFF_DUTY_ITEM_BUFFS_SHOWN = true

-- { class, single = { { spell id, level learned } }, group = { spell ids }, greater = { spell ids }, exclusive, manaOnly, noCasters, pets, yieldsToImp, talent, noAsk, noShadowform, default, selfDefault }, -- Name
ns.BUFF_DUTY_SPELLS = {
	-- Druid ---------------------------------------------------------------------
	{
		class = "DRUID",
		single = {
			{ 1126, 1, 34 },
			{ 5232, 10, 88 },
			{ 6756, 20, 142 },
			{ 5234, 30, 203 },
			{ 8907, 40, 263 },
			{ 9884, 50, 324 },
			{ 9885, 60, 385 },
		},
		group = { 21849, 21850 },
		rivals = {
			[1230653] = 308, -- Boosted Stats (a campfire's Enchanted Lute)
		},
		default = ALL,
	}, -- Mark of the Wild
	{
		class = "DRUID",
		single = { { 467, 6 }, { 782, 14 }, { 1075, 24 }, { 8914, 34 }, { 9756, 44 }, { 9910, 54 } },
		pets = true,
		yieldsToImp = true,
		default = TANK,
		selfDefault = MISSING,
	}, -- Thorns
	-- Mage ----------------------------------------------------------------------
	{
		class = "MAGE",
		single = { { 1459, 1, 2 }, { 1460, 14, 7 }, { 1461, 28, 15 }, { 10156, 42, 22 }, { 10157, 56, 31 } },
		group = { 23028 },
		rivals = {
			[1229513] = 25, -- Boosted Intellect (a campfire's Incense Candle)
		},
		manaOnly = true,
		default = ALL,
	}, -- Arcane Intellect
	{
		class = "MAGE",
		single = { { 1008, 18 }, { 8455, 30 }, { 10169, 42 }, { 10170, 54 } },
		default = OFF,
	}, -- Amplify Magic
	{
		class = "MAGE",
		single = { { 604, 12 }, { 8450, 24 }, { 8451, 36 }, { 10173, 48 }, { 10174, 60 } },
		default = OFF,
	}, -- Dampen Magic
	-- Paladin -------------------------------------------------------------------
	{
		class = "PALADIN",
		single = { { 20217, 20, 10 } },
		greater = { 25898 },
		rivals = {
			[1230098] = 8, -- Boosted Stats (a campfire's Fish Bowl)
		},
		exclusive = BLESSING,
		default = ALL,
	}, -- Blessing of Kings
	{
		class = "PALADIN",
		single = {
			{ 19742, 14, 12 },
			{ 19850, 24, 18 },
			{ 19852, 34, 24 },
			{ 19853, 44, 30 },
			{ 19854, 54, 36 },
			{ 25290, 60, 40 },
		},
		greater = { 25894, 25918 },
		rivals = {
			[1230587] = 29, -- Boosted Mana Regeneration (a campfire's Mana Well)
		},
		exclusive = BLESSING,
		manaOnly = true,
		default = ALL,
	}, -- Blessing of Wisdom
	{
		class = "PALADIN",
		single = {
			{ 19740, 4, 14 },
			{ 19834, 12, 25 },
			{ 19835, 22, 40 },
			{ 19836, 32, 61 },
			{ 19837, 42, 83 },
			{ 19838, 52, 112 },
			{ 25291, 60, 133 },
		},
		greater = { 25782, 25916 },
		rivals = {
			[1230164] = 90, -- Boosted Attack Power (a campfire's Lodestone)
		},
		exclusive = BLESSING,
		noCasters = true,
		default = ALL,
	}, -- Blessing of Might
	-- Priest --------------------------------------------------------------------
	{
		class = "PRIEST",
		single = {
			{ 1243, 1, 4 },
			{ 1244, 12, 10 },
			{ 1245, 24, 26 },
			{ 2791, 36, 42 },
			{ 10937, 48, 56 },
			{ 10938, 60, 70 },
		},
		group = { 21562, 21564 },
		rivals = {
			[1230124] = 56, -- Boosted Stamina (a campfire's First Aid Kit)
		},
		default = ALL,
	}, -- Power Word: Fortitude
	{
		class = "PRIEST",
		single = { { 14752, 30, 17 }, { 14818, 40, 23 }, { 14819, 50, 33 }, { 27841, 60, 40 } },
		group = { 27681 },
		rivals = {
			[1229718] = 32, -- Boosted Spirit (a campfire's Faction Banner)
		},
		manaOnly = true,
		talent = true,
		default = ALL,
	}, -- Divine Spirit
	{
		class = "PRIEST",
		single = { { 976, 30 }, { 10957, 42 }, { 10958, 56 } },
		group = { 27683 },
		default = OFF,
	}, -- Shadow Protection
	{
		class = "PRIEST",
		single = { { 6346, 20 } },
		noAsk = true,
		default = TANK,
	}, -- Fear Ward
	-- Shaman --------------------------------------------------------------------
	{
		class = "SHAMAN",
		single = { { 131, 22 } },
		default = OFF,
	}, -- Water Breathing
	{
		class = "SHAMAN",
		single = { { 546, 28 } },
		default = OFF,
	}, -- Water Walking
	-- Warlock -------------------------------------------------------------------
	{
		class = "WARLOCK",
		single = { { 5697, 16 } },
		default = OFF,
	}, -- Unending Breath
	{
		class = "WARLOCK",
		single = { { 132, 26 }, { 2970, 38 }, { 11743, 50 } },
		default = OFF,
	}, -- Detect Invisibility
}

-- { beast = spell id, demons = { [npc id] = spell id } }: the icon a pet's row wears, from its summoning spell
ns.BUFF_DUTY_PET_ICONS = {
	beast = 883, -- Call Pet
	demons = {
		[416] = 688, -- Imp: Summon Imp
		[1860] = 697, -- Voidwalker: Summon Voidwalker
		[1863] = 712, -- Succubus: Summon Succubus
		[417] = 691, -- Felhunter: Summon Felhunter
	},
}

-- { class, ranks = { { spell id, level learned } }, auras, exclusive, needsPet, castLast, noShadowform, party (it lands on your party too), pickOne, selfType, default (minutes left, MISSING or OFF) }, -- Name
-- selfType: the window's type for a buff its exclusive family doesn't name, as the spellbook heads it (Features/Buff-Duty/Buff-Duty-Lookups.lua).
-- pickOne: a family the player picks one of, or none (the druid forms you stay in), and only that one is offered.
ns.BUFF_DUTY_SELF_SPELLS = {
	-- Druid ---------------------------------------------------------------------
	{
		class = "DRUID",
		ranks = { { 5487, 10 }, { 9634, 40 } },
		castLast = true,
		pickOne = "DRUID_FORM",
		selfType = "forms",
		default = OFF,
	}, -- Bear Form, Dire Bear Form
	{
		class = "DRUID",
		ranks = { { 768, 20 } },
		castLast = true,
		pickOne = "DRUID_FORM",
		selfType = "forms",
		default = OFF,
	}, -- Cat Form
	{
		class = "DRUID",
		ranks = { { 24858, 40 } },
		castLast = true,
		pickOne = "DRUID_FORM",
		selfType = "forms",
		default = OFF,
	}, -- Moonkin Form
	-- Hunter --------------------------------------------------------------------
	{
		class = "HUNTER",
		ranks = { { 19506, 40 }, { 20905, 50 }, { 20906, 60 }, { 1299346, 25 }, { 1299348, 32 } },
		default = 3,
		selfType = "buffs",
	}, -- Trueshot Aura
	{
		class = "HUNTER",
		ranks = {
			{ 13165, 10 },
			{ 14318, 18 },
			{ 14319, 28 },
			{ 14320, 38 },
			{ 14321, 48 },
			{ 14322, 58 },
			{ 25296, 60 },
		},
		exclusive = ASPECT,
		default = MISSING,
	}, -- Aspect of the Hawk
	{
		class = "HUNTER",
		ranks = { { 13163, 4 } },
		exclusive = ASPECT,
		default = OFF,
	}, -- Aspect of the Monkey
	{
		class = "HUNTER",
		ranks = { { 5118, 20 } },
		exclusive = ASPECT,
		default = OFF,
	}, -- Aspect of the Cheetah
	{
		class = "HUNTER",
		ranks = { { 13161, 30 }, { 1299445, 40 }, { 1299446, 50 }, { 1299447, 60 } },
		exclusive = ASPECT,
		default = OFF,
	}, -- Aspect of the Beast
	{
		class = "HUNTER",
		ranks = { { 13159, 40 } },
		exclusive = ASPECT,
		default = OFF,
	}, -- Aspect of the Pack
	{
		class = "HUNTER",
		ranks = { { 20043, 46 }, { 20190, 56 } },
		exclusive = ASPECT,
		default = OFF,
	}, -- Aspect of the Wild
	-- Mage ----------------------------------------------------------------------
	{
		class = "MAGE",
		ranks = { { 168, 1 }, { 7300, 10 }, { 7301, 20 }, { 7302, 30 }, { 7320, 40 }, { 10219, 50 }, { 10220, 60 } },
		exclusive = MAGE_ARMOR,
		default = 3,
	}, -- Frost Armor, Ice Armor
	{
		class = "MAGE",
		ranks = { { 6117, 34 }, { 22782, 46 }, { 22783, 58 } },
		exclusive = MAGE_ARMOR,
		default = 3,
	}, -- Mage Armor
	-- Paladin -------------------------------------------------------------------
	{
		class = "PALADIN",
		ranks = { { 465, 1 }, { 10290, 10 }, { 643, 20 }, { 10291, 30 }, { 1032, 40 }, { 10292, 50 }, { 10293, 60 } },
		exclusive = PALADIN_AURA,
		default = MISSING,
	}, -- Devotion Aura
	{
		class = "PALADIN",
		ranks = { { 7294, 16 }, { 10298, 26 }, { 10299, 36 }, { 10300, 46 }, { 10301, 56 } },
		exclusive = PALADIN_AURA,
		default = MISSING,
	}, -- Retribution Aura
	{
		class = "PALADIN",
		ranks = { { 19746, 22 } },
		exclusive = PALADIN_AURA,
		default = MISSING,
	}, -- Concentration Aura
	{
		class = "PALADIN",
		ranks = { { 19876, 28 }, { 19895, 40 }, { 19896, 52 } },
		exclusive = PALADIN_AURA,
		default = OFF,
	}, -- Shadow Resistance Aura
	{
		class = "PALADIN",
		ranks = { { 19888, 32 }, { 19897, 44 }, { 19898, 56 } },
		exclusive = PALADIN_AURA,
		default = OFF,
	}, -- Frost Resistance Aura
	{
		class = "PALADIN",
		ranks = { { 19891, 36 }, { 19899, 48 }, { 19900, 60 } },
		exclusive = PALADIN_AURA,
		default = OFF,
	}, -- Fire Resistance Aura
	{
		class = "PALADIN",
		ranks = { { 20218, 30 } },
		exclusive = PALADIN_AURA,
		default = MISSING,
	}, -- Sanctity Aura
	{
		class = "PALADIN",
		ranks = { { 25780, 10 } },
		default = OFF,
		selfType = "threat",
	}, -- Righteous Fury
	-- Priest --------------------------------------------------------------------
	{
		class = "PRIEST",
		ranks = { { 588, 12 }, { 7128, 20 }, { 602, 30 }, { 1006, 40 }, { 10951, 50 }, { 10952, 60 } },
		default = 3,
	}, -- Inner Fire
	{
		class = "PRIEST",
		ranks = { { 18137, 20 }, { 19308, 28 }, { 19309, 36 }, { 19310, 44 }, { 19311, 52 }, { 19312, 60 } },
		default = 3,
	}, -- Shadowguard
	{
		class = "PRIEST",
		ranks = { { 2652, 10 }, { 19261, 20 }, { 19262, 30 }, { 19264, 40 }, { 19265, 50 }, { 19266, 60 } },
		default = 3,
	}, -- Touch of Weakness
	{
		class = "PRIEST",
		ranks = { { 15473, 40 } },
		default = MISSING,
		castLast = true,
		selfType = "forms",
	}, -- Shadowform
	-- Shaman --------------------------------------------------------------------
	{
		class = "SHAMAN",
		ranks = { { 324, 8 }, { 325, 16 }, { 905, 24 }, { 945, 32 }, { 8134, 40 }, { 10431, 48 }, { 10432, 56 } },
		exclusive = SHAMAN_SHIELD,
		default = 3,
	}, -- Lightning Shield
	{
		class = "SHAMAN",
		ranks = { { 408510, 20 } },
		exclusive = SHAMAN_SHIELD,
		default = 3,
	}, -- Water Shield
	-- Warlock -------------------------------------------------------------------
	{
		class = "WARLOCK",
		ranks = { { 687, 1 }, { 696, 10 }, { 706, 20 }, { 1086, 30 }, { 11733, 40 }, { 11734, 50 }, { 11735, 60 } },
		exclusive = WARLOCK_ARMOR,
		default = 3,
	}, -- Demon Skin, Demon Armor
	{
		class = "WARLOCK",
		ranks = { { 18788, 30 } },
		auras = { 18789, 18790, 18791, 18792 },
		exclusive = WARLOCK_DEMON,
		default = MISSING,
		selfType = "pets",
	}, -- Demonic Sacrifice
	{
		class = "WARLOCK",
		ranks = { { 19028, 40 } },
		auras = { 25228 },
		exclusive = WARLOCK_DEMON,
		needsPet = true,
		default = OFF,
	}, -- Soul Link
	-- Warrior -------------------------------------------------------------------
	{
		class = "WARRIOR",
		ranks = { { 6673, 1 }, { 5242, 12 }, { 6192, 22 }, { 11549, 32 }, { 11550, 42 }, { 11551, 52 }, { 25289, 60 } },
		party = true,
		default = MISSING,
		selfType = "buffs",
	}, -- Battle Shout
}

-- { class, duration (minutes), ranks = { { spell id, level learned, enchant id } } or items = { { item id, level required, enchant id } }, create = { { spell id, level learned } } }, -- Name
ns.BUFF_DUTY_WEAPON_ENCHANTS = {
	-- Rogue ---------------------------------------------------------------------
	{
		class = "ROGUE",
		items = { { 3775, 20, 22 }, { 3776, 50, 603 } },
	}, -- Crippling Poison
	{
		class = "ROGUE",
		items = { { 2892, 30, 7 }, { 2893, 38, 8 }, { 8984, 46, 626 }, { 8985, 54, 627 }, { 20844, 60, 2630 } },
	}, -- Deadly Poison
	{
		class = "ROGUE",
		items = {
			{ 6947, 20, 323 },
			{ 5654, 24, 42 },
			{ 6949, 28, 324 },
			{ 6950, 36, 325 },
			{ 8926, 44, 623 },
			{ 8927, 52, 624 },
			{ 8928, 60, 625 },
		},
	}, -- Instant Poison, Instant Toxin
	{
		class = "ROGUE",
		items = { { 5237, 24, 35 }, { 6951, 38, 23 }, { 9186, 52, 643 } },
	}, -- Mind-numbing Poison
	{
		class = "ROGUE",
		items = { { 10918, 32, 703 }, { 10920, 40, 704 }, { 10921, 48, 705 }, { 10922, 56, 706 } },
	}, -- Wound Poison
	-- Shaman --------------------------------------------------------------------
	{
		class = "SHAMAN",
		duration = 60,
		ranks = {
			{ 8024, 10, 5 },
			{ 8027, 18, 4 },
			{ 8030, 26, 3 },
			{ 16339, 36, 523 },
			{ 16341, 46, 1665 },
			{ 16342, 56, 1666 },
		},
	}, -- Flametongue Weapon
	{
		class = "SHAMAN",
		duration = 60,
		ranks = { { 8033, 20, 2 }, { 8038, 28, 12 }, { 10456, 38, 524 }, { 16355, 48, 1667 }, { 16356, 58, 1668 } },
	}, -- Frostbrand Weapon
	{
		class = "SHAMAN",
		duration = 60,
		ranks = {
			{ 8017, 1, 29 },
			{ 8018, 8, 6 },
			{ 8019, 16, 1 },
			{ 10399, 24, 503 },
			{ 16314, 34, 1663 },
			{ 16315, 44, 683 },
			{ 16316, 54, 1664 },
		},
	}, -- Rockbiter Weapon
	{
		class = "SHAMAN",
		duration = 60,
		ranks = { { 8232, 30, 283 }, { 8235, 40, 284 }, { 10486, 50, 525 }, { 16362, 60, 1669 } },
	}, -- Windfury Weapon
	-- Warlock -------------------------------------------------------------------
	{
		class = "WARLOCK",
		items = { { 13699, 36, 1823 }, { 1254, 28, 1803 }, { 13700, 46, 1824 }, { 13701, 56, 1825 } },
		create = { { 6366, 28 }, { 17951, 36 }, { 17952, 46 }, { 17953, 56 } },
	}, -- Firestone
	{
		class = "WARLOCK",
		items = { { 5522, 36, 8059 }, { 13602, 48, 8060 }, { 13603, 60, 8061 } },
		create = { { 2362, 36 }, { 17727, 48 }, { 17728, 60 } },
	}, -- Spellstone
}

-- The weapons each class keeps a poison or imbue on. Only a rogue dual wields here.
ns.BUFF_DUTY_WEAPON_HANDS = {
	ROGUE = { MAIN, OFF_HAND },
	SHAMAN = { MAIN },
	WARLOCK = { MAIN },
}

local OIL, STONE, LURE = "OIL", "STONE", "LURE"
local IN_BLACKFATHOM_DEEPS = { instances = { 48 } } -- Blackfathom Deeps

-- { item id, level required, enchant id, weapon types, kind, item level, zones }, -- Name
ns.BUFF_DUTY_WEAPON_ITEMS = {
	{ 268880, 0, 263, 1048576, LURE, 10 }, -- "Secret" Bait
	{ 6533, 0, 266, 1048576, LURE, 30 }, -- Aquadynamic Fish Attractor
	{ 6811, 0, 264, 1048576, LURE, 20 }, -- Aquadynamic Fish Lens
	{ 211845, 0, 7098, 42483, STONE, 25, IN_BLACKFATHOM_DEEPS }, -- Blackfathom Sharpening Stone
	{ 23123, 50, 2685, 0, OIL, 55 }, -- Blessed Wizard Oil
	{ 6532, 0, 265, 1048576, LURE, 30 }, -- Bright Baubles
	{ 20748, 45, 2629, 0, OIL, 55 }, -- Brilliant Mana Oil
	{ 20749, 45, 2628, 0, OIL, 55 }, -- Brilliant Wizard Oil
	{ 291005, 0, 8773, 1048576, LURE, 20 }, -- Camper's Lure
	{ 2863, 5, 13, 33219, STONE, 15 }, -- Coarse Sharpening Stone
	{ 3240, 5, 20, 9264, STONE, 15 }, -- Coarse Weightstone
	{ 23122, 50, 2684, 1097203, STONE, 55 }, -- Consecrated Sharpening Stone
	{ 12404, 35, 1643, 33219, STONE, 45 }, -- Dense Sharpening Stone
	{ 12643, 35, 1703, 9264, STONE, 45 }, -- Dense Weightstone
	{ 18262, 50, 2506, 42483, STONE, 60 }, -- Elemental Sharpening Stone
	{ 287980, 1, 2506, 42483, STONE, 60 }, -- Elemental Sharpening Stone
	{ 7307, 0, 265, 1048576, LURE, 30 }, -- Flesh Eating Worm
	{ 3829, 30, 26, 173555, OIL, 40 }, -- Frost Oil
	{ 2871, 15, 14, 33219, STONE, 25 }, -- Heavy Sharpening Stone
	{ 3241, 15, 21, 9264, STONE, 25 }, -- Heavy Weightstone
	{ 20747, 40, 2625, 0, OIL, 50 }, -- Lesser Mana Oil
	{ 20746, 30, 2626, 0, OIL, 40 }, -- Lesser Wizard Oil
	{ 287979, 1, 2626, 0, OIL, 40 }, -- Lesser Wizard Oil
	{ 20745, 20, 2624, 0, OIL, 30 }, -- Minor Mana Oil
	{ 20744, 5, 2623, 0, OIL, 15 }, -- Minor Wizard Oil
	{ 6530, 0, 264, 1048576, LURE, 20 }, -- Nightcrawlers
	{ 2862, 1, 40, 33219, STONE, 5 }, -- Rough Sharpening Stone
	{ 287978, 1, 40, 33219, STONE, 5 }, -- Rough Sharpening Stone
	{ 3239, 1, 19, 9264, STONE, 5 }, -- Rough Weightstone
	{ 275067, 5, 8698, 32768, OIL, 15 }, -- Scroll of Imbue Chillknife
	{ 274947, 5, 8700, 1024, OIL, 15 }, -- Scroll of Imbue Lesser Flame
	{ 277489, 16, 8707, 128, OIL, 25 }, -- Scroll of Imbue Spark
	{ 277486, 16, 8708, 1024, OIL, 25 }, -- Scroll of Imbue Striking
	{ 3824, 24, 25, 173555, OIL, 34 }, -- Shadow Oil
	{ 6529, 0, 263, 1048576, LURE, 10 }, -- Shiny Bauble
	{ 7964, 25, 483, 33219, STONE, 35 }, -- Solid Sharpening Stone
	{ 7965, 25, 484, 9264, STONE, 35 }, -- Solid Weightstone
	{ 20750, 40, 2627, 0, OIL, 50 }, -- Wizard Oil
}

ns.WEAPON_ENCHANTS_STACK = true

-- The weapon items whose enchant goes in the imbue layer, beside a poison's, a shaman imbue's or a warlock stone's.
ns.BUFF_DUTY_WEAPON_IMBUE_ITEMS = {
	275067, -- Scroll of Imbue Chillknife
	274947, -- Scroll of Imbue Lesser Flame
	277489, -- Scroll of Imbue Spark
	277486, -- Scroll of Imbue Striking
}

-- { item id, auras = { spell ids }, default (minutes left, MISSING or OFF) }, -- Name
ns.BUFF_DUTY_SELF_ITEMS = {
	{ 12820, auras = { 17038 }, default = MISSING }, -- Winterfall Firewater
}

-- { class, create = { { spell id, level learned } }, auras, items = { { item id, level its create rank is learned } }, default }
ns.BUFF_DUTY_SOULSTONE = {
	class = "WARLOCK",
	create = { { 693, 18 }, { 20752, 30 }, { 20755, 40 }, { 20756, 50 }, { 20757, 60 } },
	auras = { 20707, 20762, 20763, 20764, 20765 },
	items = { { 5232, 18 }, { 16892, 30 }, { 16893, 40 }, { 16895, 50 }, { 16896, 60 } },
	default = 3,
}

-- { class, ranks = { spell ids }, noShadowform }, -- Name
ns.BUFF_DUTY_RESURRECTIONS = {
	{ class = "PALADIN", ranks = { 7328, 10322, 10324, 20772, 20773 } }, -- Redemption
	{ class = "PRIEST", ranks = { 2006, 2010, 10880, 10881, 20770 }, noShadowform = true }, -- Resurrection
	{ class = "SHAMAN", ranks = { 2008, 20609, 20610, 20776, 20777 } }, -- Ancestral Spirit
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Every buff one player can put on another that lasts more than two minutes: the ones worth keeping up on a group, and the ones a player may want to hand out on request. Only the rows for the player's own class are read, and only the ranks the player knows are cast.
	- Paladin blessings share exclusive = BLESSING: a target holds one blessing from each paladin, and a second replaces the first. So once one of yours is on a player, the window stops offering your others to them, and only offers that one again when it runs low. With none of yours on them, every blessing you turned on is offered and you pick.
	- greater lists every rank of a blessing's Greater version. It only counts toward "already has it" -- a Greater Blessing covers a class across the raid, not a party, so it is never offered as a party's group icon.
	- noCasters drops the buff for the classes in Data.CASTER_CLASSES, who get nothing from melee attack power (Blessing of Might).
	- pets marks the buffs a hunter's or warlock's pet can take here. Blizzard's Hunter and Druid deep dive for WoW Forever says pets "can no longer receive player buffs that increase their stats" (they draw stats from their owner instead), so with BUFF_DUTY_PETS_FLAGGED_ONLY set a pet is offered only these. Thorns is the one marked: it adds no stats, and a player reported casting it on hunter and warlock pets (issue #43). Mark of the Wild, Intellect, Spirit, Fortitude and the Blessings stay off pets. Pets take Tanks buffs per Count as Tanks > Pets, as on the other clients.
	- yieldsToImp marks Thorns, which can't sit on a player beside the Imp's Fire Shield, and the Imp casts its shield again on its own, so with an Imp out anywhere in the group Thorns isn't offered to anyone, with or without a Fire Shield up at the moment. A player reported a Thorns cast replaced by Fire Shield, then offered again the moment the shield faded after combat.
	- Left out for lasting two minutes or less: Power Infusion, Innervate, Levitate, Slow Fall. Battle Shout lasts three minutes on this client, but it's shouted for the whole party rather than cast on one target, so a warrior keeps it up as a self buff instead, below. Left out for being item uses rather than spells: the stat scrolls. The Soulstone has a table of its own, below.
	- single is every rank of the single-target buff, and group every rank of its party-wide version. A player counts as buffed by any rank of either, because each rank's aura carries its own ID.
	- Each single-target rank carries the level it is learned at, because Classic doesn't pick a rank for the target: casting a rank on a player more than 10 levels below its learn level fails with "Target is too low level". The button casts the highest known rank the target can take, by its rank text ("Name(Rank 2)"), and offers nothing when even rank 1 is too high. Group versions always cast their highest rank, by name.
	- The learn levels are the client's own, checked against the SPELL_LEVEL_LEARNED column of a Validate Data run from this client.
	- rivals names buffs from elsewhere that take the class buff's place, with the base amount each gives, and a single rank's third column is the amount that rank gives, measured the same way. A rival counts as the class buff cast by a higher-level player: one carried at least as strong as the best rank another player could put on you (their highest learned by their level, and one you're not too low for) means you aren't asked to that player for it (Ask Your Target), and one at least as strong as the rank you'd cast on them means they aren't listed as needing yours. The rivals are a WoW Forever campfire's benefits (Camp Benefits, 1229741), each one the same kind of effect as the class buff it stands in for. On 2026-11-28 a player carrying the First Aid Kit asked a priest for Fortitude, and the priest's cast was refused with "more powerful spell active"; the rest follow the same pattern without an in-game check. A campfire has levels, and the maintainer confirmed in game (issue #84) that a higher-level campfire perk can outdo a lower rank of the class buff. The game data has one spell id per perk, so the amount is read off the aura's first effect where the game shows it, and the base amount here stands in where it doesn't.
	- The pairs, with amounts from SpellEffect's EffectBasePointsF on build 1.60.1.71139: First Aid Kit, Boosted Stamina (1230124) +56 Stamina, against Fortitude 4/10/26/42/56/70 (as Scrolls-Camelot.lua has them). Incense Candle, Boosted Intellect (1229513) +25 Intellect, against Arcane Intellect 2/7/15/22/31. Faction Banner, Boosted Spirit (1229718) +32 Spirit, against Divine Spirit 17/23/33/40. Enchanted Lute, Boosted Stats (1230653), which has Mark of the Wild's layout (armor, all attributes, all resistances), against Mark of the Wild by its armor, the one effect every rank has: 308 against 34/88/142/203/263/324/385 (its +13 attributes falls between the same two ranks, 11 and 14). Fish Bowl, Boosted Stats (1230098) +8% all stats, against Blessing of Kings' 10%, so Kings is still asked for unless a higher-level campfire's Fish Bowl reaches 10%. Mana Well, Boosted Mana Regeneration (1230587) 29 mana every 5 seconds, against Blessing of Wisdom 12/18/24/30/36/40 (the same effect and period). Lodestone, Boosted Attack Power (1230164) +90 melee attack power, against Blessing of Might 14/25/40/61/83/112/133.
	- Left without a pair: Sharpening Wheel (Extra Strength, 1230172, +34 Strength) and Camp Chair (Boosted Critical Chance, 1229519, +2% crit), whose matching class buffs (Strength of Earth Totem, Leader of the Pack) aren't buffs this table asks for.
	- manaOnly drops the buff for classes with no mana (Data.NO_MANA_CLASSES), where Intellect and Spirit do nothing worth a reagent or a global cooldown.
	- default is who the buff is offered to until the player picks: ALL, TANK, HEALER or OFF, from Data.BUFF_AUDIENCE in Data/Data.lua. The everyday raid buffs start on ALL (Kings, Wisdom and Might among them, since not every paladin has Kings), Thorns and Fear Ward on TANK, and the situational ones OFF. A player's own choice is never overwritten.
	- selfDefault is when a group buff shows on the caster themselves, on the Self-Buffs panel, until the player picks: the window offers your own group buffs under Self Buffs, timed per buff, and leaves you off your party row. Without one it's 3 minutes for a buff that starts on ALL and OFF for the rest, from default. Thorns starts on MISSING (When Missing): it's short, and a druid keeps it up on themselves while soloing (issue #42).
	- Blessing of Sanctuary, Blessing of Salvation and Blessing of Light, with their Greater versions, are left out because this client doesn't have them.
	- Amplify and Dampen Magic replace each other on the target, so turning both on offers each to everyone carrying the other.
	- The setting is keyed by the first single-target ID, the lowest rank.
	- BUFF_DUTY_PET_ICONS picks the icon in front of a pet's name: a warlock demon wears its own summoning spell's icon, found by the creature ID inside the pet's GUID, and any other pet wears Call Pet's. Only the spell IDs are stored; the icons come from the client.
	- BUFF_DUTY_SELF_SPELLS are the long buffs a player can only put on themselves, behind the window's Self Buffs row: armors, shields, Inner Fire, Trueshot Aura, Shadowform, Demonic Sacrifice, Soul Link, the paladin auras and hunter aspects, which have no timer and only need to be up, and Battle Shout, which a warrior shouts for the group but is listed here to keep up on themselves; a rogue's poisons are weapon enchants, below.
	- Talent buffs (Trueshot Aura, Shadowform, Demonic Sacrifice, Soul Link) carry the level their talent tier opens at, and a row only shows for a player who took the talent.
	- auras names the buffs a cast leaves when they aren't the cast's own ID: Demonic Sacrifice leaves one of four, by the demon sacrificed (Burning Wish, Fel Stamina, Touch of Shadow, Fel Energy), and Soul Link's cast is a dummy that puts up 25228.
	- Demonic Sacrifice and Soul Link share exclusive = WARLOCK_DEMON: a Soul Link warlock keeps a demon out, so with Soul Link up the sacrifice stops asking, and the other way round. Soul Link starts OFF, and needsPet keeps it from asking while there is no demon to link to.
	- castLast puts a self buff after every other cast of yours on the Buff Key.
	- noShadowform marks a spell Shadowform shuts out: its icons stay hidden while you are in the form. Unlike Era, this client lets a priest in Shadowform cast Power Word: Fortitude, Divine Spirit, Fear Ward and Inner Fire (a player's report and the maintainer, issue 86), so none of them carries the flag. Resurrection keeps it, by the maintainer's choice.
	- ranks is every rank, with the level it is learned at; the row casts the highest one known. Where ranks change name (Frost Armor into Ice Armor, Demon Skin into Demon Armor) they share a row, since they are one line of the same buff.
	- exclusive groups the self buffs only one of which can be up at a time (an armor, a paladin aura, an aspect, a shaman shield): with any one of yours up, the rest of its family stop asking. Turn on every one you might use, and the window offers them all only when none is up.
	- default is when the self buff shows until the player picks: minutes left (3) to recast before it drops, MISSING for one with no timer (an aura or aspect is either up or not), or OFF. Battle Shout starts on MISSING too: it lasts three minutes on this client (Wowhead's WoW Forever page, spell 25289), so a three-minute or longer choice would ask the moment it's shouted. Every aspect but Hawk starts off: Cheetah and the rest are swapped in for a moment, and Hawk is the one to come back to. A player's own choice is never overwritten.
	- The self-buff learn levels are checked the same way.
	- Shadowguard (Troll) and Touch of Weakness (Undead) are priest racial self buffs. Only a priest of that race knows them, and a row offers only the ranks the player knows. Their learn levels come from SpellLevels.
	- Left out of the self buffs: tracking, stealth, mounts, pet spells, Feign Death, totems, and cooldowns spent on the next action (Presence of Mind, Nature's Swiftness, Inner Focus, Cold Blood, Divine Favor, Elemental Mastery, Combustion). Moonkin Aura is left out because Moonkin Form puts it up, not a cast. Omen of Clarity is left out because it's passive on this client: a trained spell with no duration or cost, flagged Passive on Wowhead's WoW Forever page (spell 16864), where Classic Era's is a 10-minute buff. So druids have nothing to keep up.
	- BUFF_DUTY_WEAPON_ENCHANTS are the rogue poisons, shaman imbues and warlock stones. Each hand has its own timing per row on the Self-Buffs panel, and every row starts on for every hand: the window only offers an imbue you know or a poison in your bags, so a row you can't use yet stays out of the way.
	- A poison row is every item of its line with the level it requires, from Consumable Connoisseur's Poisons-Camelot.lua (validated 2026-10-16 on this client); Instant Toxin is a lower Instant Poison and shares its row. The button uses the best one in the rogue's bags they can use, on that hand's slot. The setting is keyed by the first item ID.
	- An imbue row is every rank, as a self buff's, and its duration: 60 minutes on this client, as each rank's tooltip states. A row's duration only matters once it's no longer than a Reapply choice, when the imbue is offered only once it's gone (a poison lasts longer than any, so carries none).
	- Each poison item and imbue rank carries the enchant id it puts on the weapon, which is what GetWeaponEnchantInfo reports, so the window can tell which of the player's picks a hand holds. Pulled from this client's SpellEffect (the ENCHANT_ITEM_TEMPORARY effect's misc value) and ItemEffect tables on wago.tools.
	- The warlock rows are the Firestone and Spellstone lines, which this client makes weapon imbues (Blizzard's Rogue and Warlock class deep dive, below). Like a poison row, items is every stone of the line, and the button applies the best one in the bags to the main hand. Unlike a poison, the warlock conjures them: create is every rank of Create Firestone or Create Spellstone with its learn level, and with no stone of the line in the bags the button casts it instead, by its bare name, which fires the best rank known as Create Soulstone's does. The stones need no level (ItemSparse), so each item's level column is the learn level of the rank that makes it (Trainer-Spells-Camelot.lua), which only orders them best first: Lesser Firestone 1254 from Create Firestone 6366 (28), Firestone 13699 from 17951 (36), Greater 13700 from 17952 (46), Major 13701 from 17953 (56); Spellstone 5522 from Create Spellstone 2362 (36), Greater 13602 from 17727 (48), Major 13603 from 17728 (60). Each row's first item is the plain Firestone or Spellstone, so the panel names the line by it. They moved here from the weapon items, below, which offered them to every class and never conjured; a conjured stone is soulbound, so no other class holds one. A stone needs a Soul Shard to create, which the button doesn't check, as with the Soulstone.
	- BUFF_DUTY_WEAPON_HANDS is which hands each class is asked about: a shaman only the main hand, since nothing here teaches one to dual wield, and a warlock only the main hand, since a warlock can't dual wield.
	- BUFF_DUTY_SOULSTONE is the Soulstone reminder: create is every Create Soulstone rank (cast by its bare name), auras the Soulstone Resurrection buff each stone leaves, and items the stones, lowest first, the same lists as Consumable Connoisseur's Soulstones-Camelot.lua and Conjure-Spells-Camelot.lua.
	- BUFF_DUTY_SELF_ITEMS are the consumables any class keeps up on itself, offered under Self Buffs while one is in your bags and its buff is missing (issue #40): each item id, the aura ids its use leaves, and when it shows by default. Winterfall Firewater (item 12820) leaves Winterfall Firewater (17038), +35 melee attack power for 30 minutes (build 1.60.1.71619; it was 20 on 1.60.1.71139), the same aura the Elixirs table lists. Its default is When Missing, since the request was to show it once the buff is gone.
	- BUFF_DUTY_RESURRECTIONS is what the Buff Key casts first, on a dead target: every rank of each class's resurrection, cast by its bare name, which resolves to the highest known. Paladins, priests and shamans are listed.
	- Water Shield (408510) is learned at 20 on this client, and its text is WoW Forever's own. Aspect of the Beast ranks 2 to 4 (1299445 to 1299447) are WoW Forever's new ranks, learned at 40, 50 and 60.
	- Trueshot Aura's ranks 1 and 2 (1299346 and 1299348) are WoW Forever's new ranks, learned at 25 and 32, below the talent rank (19506) at 40. They're listed after the talent's ranks so the row keeps 19506 as its key, and with it each player's saved choice; the row casts the highest rank known whatever the order.
	- Season of Discovery's rune buffs sit in this client's tables unchanged (Beacon of Light, Earth Shield, Spirit of the Alpha, Fel Armor, Aspect of the Viper, Aspect of the Falcon, Heart of the Lion, the second Righteous Fury) with no learn level, as does Commanding Shout. WoW Forever has no runes to teach them, so they're left out. Swift Judgement is left out because it's spent on the next Judgement.
	- BUFF_DUTY_WEAPON_ITEMS is every other temporary weapon enchant, offered to any class: each item with the level it requires, the enchant id it puts on (SpellEffect's ENCHANT_ITEM_TEMPORARY misc value, through ItemXItemEffect), and the weapon types its spell takes (SpellEquippedItems' EquippedItemSubclass mask, 0 for any weapon). kind files it under Oils, Stones or Lures on the Weapon Buffs panel: LURE for a fishing pole's, STONE for a sharpening stone or weightstone, OIL for the rest (oils, coatings, Bloodboil Poison, Scourgebane, the Weapon Cleaning Cloth, and here the Scrolls of Imbue). item level (ItemSparse) ranks them, strongest first: it orders a line Rough to Dense where the required level can't (every lure needs level 0). Fishing lures take only a fishing pole, a sharpening stone only a bladed weapon, a weightstone only a blunt one. Picked from the IDs supplied on 2026-10-19, keeping only items whose spell enchants a hand weapon or fishing pole. Left out: rogue-only poisons (the rogue rows above), armor runes and other enchants that go on armor, shield coatings, and test or placeholder items. zones, on an item whose tooltip says it only works in certain places, names those places: instances by the map ID GetInstanceInfo reports and outdoor zones by the UiMap ID C_Map.GetBestMapForUnit reports, both from this client's Map and UiMap tables. The window offers such an item only there (Features/Buff-Duty/Buff-Duty-Self.lua); an item without zones, anywhere. Here the Blackfathom Sharpening Stone carries one: Blackfathom Deeps (Map 48).
	- The weapon items were then checked against this client's tables: every item whose use spell puts a temporary enchant on a hand weapon or fishing pole (SpellEffect 54, or 360, which this client's rogue poisons use with the same enchant ids). That turned up the warlock's Firestones and Spellstones, which this client makes weapon enchants (Create Firestone and Create Spellstone make them) and which now sit in the warlock rows above, and added the Scrolls of Imbue that QuestieDB has dropping from a Bundle of Scrolls (Lesser Flame, Chillknife, and on 2026-11-27 Spark and Striking).
	- Left out from that check: the other twelve Scrolls of Imbue, which only a Mage can use (ItemSparse AllowableClass) and which Buff Duty's Mage Scrolls row already offers from MAGE_SCROLL_DATA (Data/Camelot/Scrolls-Camelot.lua), all but Spellbreak. On 2026-12-30 Wowhead listed a Contained in source for eleven of them (277485, 277487, 277488, 277494, 277495, 277496, 277497, 277498, 277500, 277501, 277502) and none for Spellbreak (277503); Creeping Anguish and Creeping Torment, poisons whose creating spells nobody can learn; Season of Discovery's poisons (Sebacious, Numbing, Atrophic, Occult) and its other weapon items, whose IDs this client's tables carry just as the Classic Era client's do; and the Wide-Brimmed Fishing Hat, whose lure only works while the hat is worn, and which using from the bags would put on instead.
	- Camper's Lure (291005) is new in build 1.60.1.71037: its spell (1331725) enchants a fishing pole (enchant 8773, Fishing +60 for 5 minutes), and QuestieDB has it dropping from two objects (612090, 612092). Like Nightcrawlers it needs Fishing 50, which no lure row records. It binds when picked up.
	- WEAPON_ENCHANTS_STACK and BUFF_DUTY_WEAPON_IMBUE_ITEMS: on this client a weapon carries an imbue and an oil or stone at once. Blizzard's Rogue and Warlock class deep dive says poisons "can now be applied to weapons at the same time as temporary enchantments like Weightstones and Sharpening Stones", and that Firestone and Spellstone now apply weapon imbues that stack with Wizard Oil. Shaman guides (Conquest Capped, LFCarry, 2026-11-07) say the four imbues stack with sharpening stones, weightstones and wizard oils. This client's C_Item.GetWeaponEnchantInfo(weaponSlot) returns a list per hand, each entry with an enchantType (Temporary or Imbue). The window files each enchant by the row that puts it on (imbue for the poisons, shaman imbues, warlock stones and the items listed, temporary for every other weapon item), and by enchantType for an enchant no row names. The Scrolls of Imbue are filed with the imbues as ForeverAuras files them; not yet checked in game.
	- BUFF_DUTY_WEAPON_ITEMS holds the temporary weapon enchants that come from items, for any class: oils, sharpening stones, weightstones, fishing lures. weapon types is the item spell's weapon-subclass mask (0 for any weapon but a fishing pole); kind is the Weapon Buffs panel group it's listed under, and item level ranks it there and in the window, strongest first.
	- WEAPON_ENCHANTS_STACK: a weapon here carries two temporary enchants at once: an imbue (a poison, a shaman imbue, or one of the BUFF_DUTY_WEAPON_IMBUE_ITEMS) and an oil or stone. Each hand is asked about the two separately. Unset on every other client, where a weapon holds one.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	https://www.wowhead.com/forever/item=277485
	https://www.wowhead.com/forever/item=277487
	https://www.wowhead.com/forever/item=277488
	https://www.wowhead.com/forever/item=277494
	https://www.wowhead.com/forever/item=277495
	https://www.wowhead.com/forever/item=277496
	https://www.wowhead.com/forever/item=277497
	https://www.wowhead.com/forever/item=277498
	https://www.wowhead.com/forever/item=277500
	https://www.wowhead.com/forever/item=277501
	https://www.wowhead.com/forever/item=277502
	https://www.wowhead.com/forever/item=277503

wago.tools
	https://wago.tools/db2/SpellName?build=1.60.1.70450
	https://wago.tools/db2/Spell?build=1.60.1.70450
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.70450
	https://wago.tools/db2/SkillLine?build=1.60.1.70450
	https://wago.tools/db2/SpellLevels?build=1.60.1.70450
	https://wago.tools/db2/SpellEffect?build=1.60.1.70450
	https://wago.tools/db2/SpellMisc?build=1.60.1.70450
	https://wago.tools/db2/SpellDuration?build=1.60.1.70450
	https://wago.tools/db2/ItemEffect?build=1.60.1.70450
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70450
	https://wago.tools/db2/ItemSparse?build=1.60.1.70450
	https://wago.tools/db2/SpellEquippedItems?build=1.60.1.70450
	https://wago.tools/db2/Item?build=1.60.1.70450
	https://wago.tools/db2/Talent?build=1.60.1.70450
	https://wago.tools/db2/Map?build=1.60.1.70450
	https://wago.tools/db2/Item?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70862
	https://wago.tools/db2/ItemEffect?build=1.60.1.70862
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70862
	https://wago.tools/db2/Spell?build=1.60.1.70862
	https://wago.tools/db2/SpellName?build=1.60.1.70862
	https://wago.tools/db2/SpellEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellLevels?build=1.60.1.70862
	https://wago.tools/db2/SpellMisc?build=1.60.1.70862
	https://wago.tools/db2/SpellDuration?build=1.60.1.70862
	https://wago.tools/db2/SpellEquippedItems?build=1.60.1.70862
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.70862
	https://wago.tools/db2/Item?build=1.60.1.70959
	https://wago.tools/db2/SpellName?build=1.60.1.70959
	https://wago.tools/db2/ItemSparse?build=1.60.1.70959
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70959
	https://wago.tools/db2/Spell?build=1.60.1.70959
	https://wago.tools/db2/SpellMisc?build=1.60.1.70959
	https://wago.tools/db2/SpellEffect?build=1.60.1.70959
	https://wago.tools/db2/SpellLevels?build=1.60.1.70959
	https://wago.tools/db2/ItemEffect?build=1.60.1.70959
	https://wago.tools/db2/Item?build=1.60.1.71037
	https://wago.tools/db2/ItemSparse?build=1.60.1.71037
	https://wago.tools/db2/ItemEffect?build=1.60.1.71037
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71037
	https://wago.tools/db2/Spell?build=1.60.1.71037
	https://wago.tools/db2/SpellName?build=1.60.1.71037
	https://wago.tools/db2/SpellEffect?build=1.60.1.71037
	https://wago.tools/db2/SpellEquippedItems?build=1.60.1.71037
	https://wago.tools/db2/SpellLevels?build=1.60.1.71037
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71139
	https://wago.tools/db2/SkillLine?build=1.60.1.71139
	https://wago.tools/db2/SpellLevels?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellMisc?build=1.60.1.71139
	https://wago.tools/db2/SpellDuration?build=1.60.1.71139
	https://wago.tools/db2/ItemEffect?build=1.60.1.71139
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71139
	https://wago.tools/db2/ItemSparse?build=1.60.1.71139
	https://wago.tools/db2/SpellEquippedItems?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71139
	https://wago.tools/db2/Talent?build=1.60.1.71139
	https://wago.tools/db2/Map?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71309
	https://wago.tools/db2/SpellName?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71619
	https://wago.tools/db2/ItemEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellEffect?build=1.60.1.71619
	https://wago.tools/db2/SpellMisc?build=1.60.1.71619
	https://wago.tools/db2/SpellDuration?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
