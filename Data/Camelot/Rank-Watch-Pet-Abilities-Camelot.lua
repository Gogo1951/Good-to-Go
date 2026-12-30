local _, ns = ...

-- [ownerClassToken] = { { { id, rank, level }, ... }, ... }, -- each pet ability's ranks, lowest first
ns.RANK_WATCH_PET_ABILITIES = {
	HUNTER = {
		{
			{ id = 17253, rank = 1, level = 1 },
			{ id = 17255, rank = 2, level = 8 },
			{ id = 17256, rank = 3, level = 16 },
			{ id = 17257, rank = 4, level = 24 },
			{ id = 17258, rank = 5, level = 32 },
			{ id = 17259, rank = 6, level = 40 },
			{ id = 17260, rank = 7, level = 48 },
			{ id = 17261, rank = 8, level = 56 },
		}, -- Bite
		{
			{ id = 7371, rank = 1, level = 1 },
			{ id = 26177, rank = 2, level = 12 },
			{ id = 26178, rank = 3, level = 24 },
			{ id = 26179, rank = 4, level = 36 },
			{ id = 26201, rank = 5, level = 48 },
			{ id = 27685, rank = 6, level = 60 },
		}, -- Charge
		{
			{ id = 16827, rank = 1, level = 1 },
			{ id = 16828, rank = 2, level = 8 },
			{ id = 16829, rank = 3, level = 16 },
			{ id = 16830, rank = 4, level = 24 },
			{ id = 16831, rank = 5, level = 32 },
			{ id = 16832, rank = 6, level = 40 },
			{ id = 3010, rank = 7, level = 48 },
			{ id = 3009, rank = 8, level = 56 },
		}, -- Claw
		{
			{ id = 1742, rank = 1, level = 5 },
			{ id = 1753, rank = 2, level = 15 },
			{ id = 1754, rank = 3, level = 25 },
			{ id = 1755, rank = 4, level = 35 },
			{ id = 1756, rank = 5, level = 45 },
			{ id = 16697, rank = 6, level = 55 },
		}, -- Cower
		{
			{ id = 23099, rank = 1, level = 30 },
			{ id = 23109, rank = 2, level = 40 },
			{ id = 23110, rank = 3, level = 50 },
		}, -- Dash
		{
			{ id = 24423, rank = 1, level = 8 },
			{ id = 24577, rank = 2, level = 24 },
			{ id = 24578, rank = 3, level = 48 },
			{ id = 24579, rank = 4, level = 56 },
		}, -- Demoralizing Screech
		{
			{ id = 1264758, rank = 1, level = 12 },
			{ id = 1264927, rank = 2, level = 24 },
			{ id = 1264929, rank = 3, level = 36 },
			{ id = 1264930, rank = 4, level = 48 },
			{ id = 1264933, rank = 5, level = 60 },
		}, -- Dismember
		{
			{ id = 23145, rank = 1, level = 30 },
			{ id = 23147, rank = 2, level = 40 },
			{ id = 23148, rank = 3, level = 50 },
		}, -- Dive
		{
			{ id = 1265899, rank = 1, level = 12 },
			{ id = 1265901, rank = 2, level = 24 },
			{ id = 1265902, rank = 3, level = 36 },
			{ id = 1265903, rank = 4, level = 48 },
			{ id = 1265904, rank = 5, level = 60 },
		}, -- Dust Cloud
		{
			{ id = 24604, rank = 1, level = 10 },
			{ id = 24605, rank = 2, level = 24 },
			{ id = 24603, rank = 3, level = 40 },
			{ id = 24597, rank = 4, level = 56 },
		}, -- Furious Howl
		{
			{ id = 2649, rank = 1, level = 1 },
			{ id = 14916, rank = 2, level = 10 },
			{ id = 14917, rank = 3, level = 20 },
			{ id = 14918, rank = 4, level = 30 },
			{ id = 14919, rank = 5, level = 40 },
			{ id = 14920, rank = 6, level = 50 },
			{ id = 14921, rank = 7, level = 60 },
		}, -- Growl
		{
			{ id = 24844, rank = 1, level = 1 },
			{ id = 25008, rank = 2, level = 12 },
			{ id = 25009, rank = 3, level = 24 },
			{ id = 25010, rank = 4, level = 36 },
			{ id = 25011, rank = 5, level = 48 },
			{ id = 25012, rank = 6, level = 60 },
		}, -- Lightning Breath
		{
			{ id = 1265054, rank = 1, level = 10 },
			{ id = 1265055, rank = 2, level = 20 },
			{ id = 1265056, rank = 3, level = 30 },
			{ id = 1265057, rank = 4, level = 40 },
			{ id = 1265058, rank = 5, level = 50 },
		}, -- Mine!
		{
			{ id = 1264735, rank = 1, level = 12 },
			{ id = 1264736, rank = 2, level = 24 },
			{ id = 1264739, rank = 3, level = 36 },
			{ id = 1264741, rank = 4, level = 48 },
			{ id = 1264742, rank = 5, level = 60 },
		}, -- Pinch
		{
			{ id = 24450, rank = 1, level = 30 },
			{ id = 24452, rank = 2, level = 40 },
			{ id = 24453, rank = 3, level = 50 },
		}, -- Prowl
		{
			{ id = 1265065, rank = 1, level = 12 },
			{ id = 1265066, rank = 2, level = 24 },
			{ id = 1265067, rank = 3, level = 36 },
			{ id = 1265068, rank = 4, level = 48 },
			{ id = 1265069, rank = 5, level = 60 },
		}, -- Savage Rend
		{
			{ id = 24640, rank = 1, level = 8 },
			{ id = 24583, rank = 2, level = 24 },
			{ id = 24586, rank = 3, level = 40 },
			{ id = 24587, rank = 4, level = 56 },
		}, -- Scorpid Poison
		{
			{ id = 1264478, rank = 1, level = 12 },
			{ id = 1264479, rank = 2, level = 24 },
			{ id = 1264480, rank = 3, level = 36 },
			{ id = 1264481, rank = 4, level = 48 },
			{ id = 1264482, rank = 5, level = 60 },
		}, -- Sonic Blast
		{
			{ id = 1264494, rank = 1, level = 12 },
			{ id = 1264497, rank = 2, level = 24 },
			{ id = 1264498, rank = 3, level = 36 },
			{ id = 1264501, rank = 4, level = 48 },
			{ id = 1264502, rank = 5, level = 60 },
		}, -- Swipe
		{
			{ id = 1265038, rank = 1, level = 12 },
			{ id = 1265039, rank = 2, level = 24 },
			{ id = 1265040, rank = 3, level = 36 },
			{ id = 1265041, rank = 4, level = 48 },
			{ id = 1265042, rank = 5, level = 60 },
		}, -- Tendon Rip
		{
			{ id = 26090, rank = 1, level = 30 },
			{ id = 26187, rank = 2, level = 40 },
			{ id = 26188, rank = 3, level = 50 },
			{ id = 1264455, rank = 4, level = 60 },
		}, -- Thunderstomp
		{
			{ id = 1265843, rank = 1, level = 12 },
			{ id = 1265878, rank = 2, level = 24 },
			{ id = 1265880, rank = 3, level = 36 },
			{ id = 1265881, rank = 4, level = 48 },
			{ id = 1265883, rank = 5, level = 60 },
		}, -- Web
	},
	WARLOCK = {
		{
			{ id = 6307, rank = 1, level = 4 },
			{ id = 7804, rank = 2, level = 14 },
			{ id = 7805, rank = 3, level = 26 },
			{ id = 11766, rank = 4, level = 38 },
			{ id = 11767, rank = 5, level = 50 },
		}, -- Blood Pact
		{
			{ id = 17767, rank = 1, level = 18 },
			{ id = 17850, rank = 2, level = 26 },
			{ id = 17851, rank = 3, level = 34 },
			{ id = 17852, rank = 4, level = 42 },
			{ id = 17853, rank = 5, level = 50 },
			{ id = 17854, rank = 6, level = 58 },
		}, -- Consume Shadows
		{
			{ id = 19505, rank = 1, level = 30 },
			{ id = 19731, rank = 2, level = 38 },
			{ id = 19734, rank = 3, level = 46 },
			{ id = 19736, rank = 4, level = 54 },
		}, -- Devour Magic
		{
			{ id = 2947, rank = 1, level = 14 },
			{ id = 8316, rank = 2, level = 24 },
			{ id = 8317, rank = 3, level = 34 },
			{ id = 11770, rank = 4, level = 44 },
			{ id = 11771, rank = 5, level = 54 },
		}, -- Fire Shield
		{
			{ id = 3110, rank = 1, level = 1 },
			{ id = 7799, rank = 2, level = 8 },
			{ id = 7800, rank = 3, level = 18 },
			{ id = 7801, rank = 4, level = 28 },
			{ id = 7802, rank = 5, level = 38 },
			{ id = 11762, rank = 6, level = 48 },
			{ id = 11763, rank = 7, level = 58 },
		}, -- Firebolt
		{
			{ id = 7814, rank = 1, level = 20 },
			{ id = 7815, rank = 2, level = 28 },
			{ id = 7816, rank = 3, level = 36 },
			{ id = 11778, rank = 4, level = 44 },
			{ id = 11779, rank = 5, level = 52 },
			{ id = 11780, rank = 6, level = 60 },
		}, -- Lash of Pain
		{
			{ id = 7812, rank = 1, level = 16 },
			{ id = 19438, rank = 2, level = 24 },
			{ id = 19440, rank = 3, level = 32 },
			{ id = 19441, rank = 4, level = 40 },
			{ id = 19442, rank = 5, level = 48 },
			{ id = 19443, rank = 6, level = 56 },
		}, -- Sacrifice
		{
			{ id = 6360, rank = 1, level = 22 },
			{ id = 7813, rank = 2, level = 34 },
			{ id = 11784, rank = 3, level = 46 },
			{ id = 11785, rank = 4, level = 58 },
		}, -- Soothing Kiss
		{
			{ id = 19244, rank = 1, level = 36 },
			{ id = 19647, rank = 2, level = 52 },
		}, -- Spell Lock
		{
			{ id = 17735, rank = 1, level = 24 },
			{ id = 17750, rank = 2, level = 36 },
			{ id = 17751, rank = 3, level = 48 },
			{ id = 17752, rank = 4, level = 60 },
		}, -- Suffering
		{
			{ id = 19478, rank = 1, level = 32 },
			{ id = 19655, rank = 2, level = 40 },
			{ id = 19656, rank = 3, level = 48 },
			{ id = 19660, rank = 4, level = 56 },
		}, -- Tainted Blood
		{
			{ id = 3716, rank = 1, level = 10 },
			{ id = 7809, rank = 2, level = 20 },
			{ id = 7810, rank = 3, level = 30 },
			{ id = 7811, rank = 4, level = 40 },
			{ id = 11774, rank = 5, level = 50 },
			{ id = 11775, rank = 6, level = 60 },
		}, -- Torment
	},
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Built by Tools/Build-Rank-Watch-Pet-Abilities.py --wago from the client's own DB2 tables: every ranked spell on a pet skill line in SkillLineAbility (each beast family's "Pet - " line and Pet - Generic under HUNTER, the Imp, Felhunter, Voidwalker, Succubus, Infernal, Doomguard and Felguard lines under WARLOCK), its rank from Spell's subtext and its level from SpellLevels.
	- level is the rank's SpellLevels level: the pet's level, a demon's being its warlock's. WoW Forever's pets don't rank up on their own as they level: with no Beast Training or grimoires, a hunter's pet has the ranks its hunter trainer teaches it and the ones it knew when tamed (Pet-Abilities-Camelot.lua).
	- Passive abilities (the resistances, Great Stamina, Natural Armor), Beast Training's old pet talents, Devour Magic Effect, Lava Breath and abilities with one rank are left out. A rank this client lacks is dropped at login (Rank-Watch-Lookups.lua OnClient).

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.70450
	https://wago.tools/db2/SpellName?build=1.60.1.70450
	https://wago.tools/db2/Spell?build=1.60.1.70450
	https://wago.tools/db2/SpellLevels?build=1.60.1.70450
	https://wago.tools/db2/Spell?build=1.60.1.70862
	https://wago.tools/db2/SpellLevels?build=1.60.1.70862
	https://wago.tools/db2/SpellMisc?build=1.60.1.70862
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.70862
	https://wago.tools/db2/SkillLine?build=1.60.1.70862
	https://wago.tools/db2/SpellName?build=1.60.1.70959
	https://wago.tools/db2/Spell?build=1.60.1.70959
	https://wago.tools/db2/SpellMisc?build=1.60.1.70959
	https://wago.tools/db2/SpellEffect?build=1.60.1.70959
	https://wago.tools/db2/SpellLevels?build=1.60.1.70959
	https://wago.tools/db2/SpellName?build=1.60.1.71037
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71139
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/Spell?build=1.60.1.71139
	https://wago.tools/db2/SpellLevels?build=1.60.1.71139
	https://wago.tools/db2/SpellMisc?build=1.60.1.71139
	https://wago.tools/db2/SkillLine?build=1.60.1.71139
	https://wago.tools/db2/SpellEffect?build=1.60.1.71139
	https://wago.tools/db2/SpellName?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619
	https://wago.tools/db2/SpellLevels?build=1.60.1.71619

QuestieDB
	None.
]]
