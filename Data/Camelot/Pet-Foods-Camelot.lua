local _, ns = ...

-- [itemID] = { itemLevel, dietID, sellPrice, questIDs or nil, isReagent or nil }, -- Name
ns.PET_FOOD_DATA = {
	-- Meat
	[5051] = { 1, 1, 1, { 862 }, true }, -- Dig Rat
	[11409] = { 1, 1, 503, nil }, -- Bear Flank
	[11410] = { 1, 1, 578, nil }, -- Savage Bear Claw
	[11414] = { 1, 1, 1828, nil }, -- Grizzled Mane
	[117] = { 5, 1, 1, nil }, -- Tough Jerky
	[769] = { 5, 1, 3, { 86, 317, 95162 }, true }, -- Chunk of Boar Meat
	[2672] = { 5, 1, 4, nil, true }, -- Stringy Wolf Meat
	[252022] = { 5, 1, 1, nil }, -- Galestrider Jerky
	[2679] = { 10, 1, 5, nil }, -- Charred Wolf Meat
	[2886] = { 5, 1, 5, { 384 }, true }, -- Crag Boar Rib
	[5465] = { 5, 1, 3, { 4161 }, true }, -- Small Spider Leg
	[7097] = { 5, 1, 1, nil }, -- Leg Meat
	[19223] = { 5, 1, 1, nil }, -- Darkmoon Dog
	[729] = { 10, 1, 17, { 38 }, true }, -- Stringy Vulture Meat
	[2673] = { 10, 1, 10, nil, true }, -- Coyote Meat
	[5467] = { 10, 1, 7, nil, true }, -- Kodo Meat
	[5469] = { 10, 1, 9, { 2178, 92553 }, true }, -- Strider Meat
	[5473] = { 10, 1, 10, nil }, -- Scorpid Surprise
	[3173] = { 11, 1, 15, { 418 }, true }, -- Bear Meat
	[723] = { 12, 1, 15, { 22 }, true }, -- Goretusk Liver
	[2677] = { 14, 1, 15, nil, true }, -- Boar Ribs
	[2924] = { 14, 1, 16, { 385 }, true }, -- Crocolisk Meat
	[1081] = { 15, 1, 50, { 92 }, true }, -- Crisp Spider Meat
	[2287] = { 15, 1, 6, nil }, -- Haunch of Meat
	[17119] = { 15, 1, 6, nil }, -- Deeprun Rat Kabob
	[19304] = { 15, 1, 6, nil }, -- Spiced Beef Jerky
	[1080] = { 15, 1, 78, { 92 }, true }, -- Tough Condor Meat
	[18633] = { 15, 1, 6, nil }, -- Styleen's Sour Suckerpop
	[252029] = { 15, 1, 30, nil }, -- Hippogryph Flank
	[278117] = { 15, 1, 6, nil }, -- Hard Boiled Eggs
	[1015] = { 19, 1, 24, { 90 }, true }, -- Lean Wolf Flank
	[5478] = { 25, 1, 70, nil }, -- Dig Rat Stew
	[3730] = { 21, 1, 45, nil, true }, -- Big Bear Meat
	[5470] = { 22, 1, 28, nil, true }, -- Thunder Lizard Tail
	[3667] = { 23, 1, 25, nil, true }, -- Tender Crocolisk Meat
	[3731] = { 23, 1, 55, nil, true }, -- Lion Meat
	[5471] = { 23, 1, 30, nil, true }, -- Stag Meat
	[3770] = { 25, 1, 25, nil }, -- Mutton Chop
	[19305] = { 25, 1, 25, nil }, -- Pickled Kodo Foot
	[278121] = { 25, 1, 25, nil }, -- Smoked Sausage
	[3712] = { 30, 1, 87, { 555, 7321 }, true }, -- Turtle Meat
	[12037] = { 30, 1, 87, nil, true }, -- Mystery Meat
	[12184] = { 30, 1, 87, nil, true }, -- Raptor Flesh
	[12202] = { 30, 1, 87, nil, true }, -- Tiger Meat
	[12203] = { 30, 1, 87, nil, true }, -- Red Wolf Meat
	[3404] = { 35, 1, 181, { 703 }, true }, -- Buzzard Wing
	[3771] = { 35, 1, 50, nil }, -- Wild Hog Shank
	[12204] = { 35, 1, 112, nil, true }, -- Heavy Kodo Meat
	[19224] = { 35, 1, 50, nil }, -- Red Hot Wings
	[17407] = { 35, 1, 50, nil }, -- Graccu's Homemade Meat Pie
	[278118] = { 35, 1, 62, nil }, -- Rich Broth
	[12205] = { 40, 1, 112, nil, true }, -- White Spider Meat
	[12206] = { 40, 1, 112, nil, true }, -- Tender Crab Meat
	[12208] = { 40, 1, 150, nil, true }, -- Tender Wolf Meat
	[4599] = { 45, 1, 100, nil }, -- Cured Ham Steak
	[19306] = { 45, 1, 100, nil }, -- Crunchy Frog
	[17408] = { 45, 1, 100, nil }, -- Spicy Beefstick
	[18635] = { 45, 1, 100, nil }, -- Bellara's Nutterbar
	[8952] = { 55, 1, 200, nil }, -- Roasted Quail
	[287963] = { 55, 1, 200, nil }, -- Roasted Quail
	[11444] = { 55, 1, 200, nil }, -- Grim Guzzler Boar
	[20424] = { 55, 1, 175, nil, true }, -- Sandworm Meat
	[262433] = { 60, 1, 200, nil }, -- Ketharas' Hyjal Stew
	-- Fish
	[6299] = { 5, 2, 1, nil }, -- Sickly Looking Fish
	[6291] = { 5, 2, 1, nil, true }, -- Raw Brilliant Smallfish
	[6303] = { 5, 2, 1, nil, true }, -- Raw Slitherskin Mackerel
	[5525] = { 10, 2, 20, nil }, -- Boiled Clams
	[251525] = { 10, 2, 5, nil }, -- Savory Whimsyfin Delight
	[2608] = { 10, 2, 63, nil }, -- Threshadon Ambergris
	[2675] = { 13, 2, 11, nil, true }, -- Crawler Claw
	[2674] = { 13, 2, 12, nil, true }, -- Crawler Meat
	[5503] = { 14, 2, 16, nil, true }, -- Clam Meat
	[1326] = { 15, 2, 10, nil }, -- Sauteed Sunfish
	[5468] = { 15, 2, 12, nil, true }, -- Soft Frenzy Flesh
	[6289] = { 15, 2, 1, nil, true }, -- Raw Longjaw Mud Snapper
	[6317] = { 15, 2, 2, nil, true }, -- Raw Loch Frenzy
	[6358] = { 15, 2, 4, nil, true }, -- Oily Blackmouth
	[6361] = { 15, 2, 2, nil, true }, -- Raw Rainbow Fin Albacore
	[6458] = { 15, 2, 1, nil }, -- Oil Covered Fish
	[6522] = { 15, 2, 4, nil, true }, -- Deviate Fish
	[12238] = { 15, 2, 2, { 1141 } }, -- Darkshore Grouper
	[5526] = { 15, 2, 75, nil }, -- Clam Chowder
	[21071] = { 20, 2, 25, nil, true }, -- Raw Sagefish
	[5504] = { 23, 2, 22, nil, true }, -- Tangy Clam Meat
	[6308] = { 25, 2, 2, nil, true }, -- Raw Bristle Whisker Catfish
	[6359] = { 25, 2, 5, nil, true }, -- Firefin Snapper
	[4655] = { 35, 2, 71, nil, true }, -- Giant Clam Meat
	[6362] = { 35, 2, 4, nil, true }, -- Raw Rockscale Cod
	[8365] = { 35, 2, 4, nil, true }, -- Raw Mithril Head Trout
	[13546] = { 35, 2, 62, { 5386 } }, -- Bloodbelly Fish
	[21153] = { 40, 2, 125, nil, true }, -- Raw Greater Sagefish
	[4603] = { 45, 2, 4, nil, true }, -- Raw Spotted Yellowtail
	[7974] = { 45, 2, 50, { 6610 }, true }, -- Zesty Clam Meat
	[13422] = { 45, 2, 10, nil, true }, -- Stonescale Eel
	[13754] = { 45, 2, 6, nil, true }, -- Raw Glossy Mightfish
	[13755] = { 45, 2, 7, { 89228, 91610 }, true }, -- Raw Winter Squid
	[13756] = { 45, 2, 9, nil, true }, -- Raw Summer Bass
	[13758] = { 45, 2, 4, nil, true }, -- Raw Redgill
	[13759] = { 45, 2, 10, nil, true }, -- Raw Nightfin Snapper
	[13760] = { 45, 2, 10, nil, true }, -- Raw Sunscale Salmon
	[16766] = { 45, 2, 100, nil }, -- Undermine Clam Chowder
	[21552] = { 45, 2, 5, nil }, -- Striped Yellowtail
	[9681] = { 45, 2, 50, nil }, -- Grilled King Crawler Legs
	[8959] = { 55, 2, 160, nil, true }, -- Raw Spinefin Halibut
	[13888] = { 55, 2, 12, nil, true }, -- Darkclaw Lobster
	[13889] = { 55, 2, 5, nil, true }, -- Raw Whitescale Salmon
	[13893] = { 55, 2, 15, nil, true }, -- Large Raw Mightfish
	[18255] = { 55, 2, 15, nil, true }, -- Runn Tum Tuber
	[250081] = { 55, 2, 10, nil }, -- Clam Linguine
	-- Bread
	[4540] = { 5, 3, 1, nil }, -- Tough Hunk of Bread
	[5349] = { 5, 3, 0, nil }, -- Conjured Muffin
	[11109] = { 5, 3, 6, { 3861 } }, -- Special Chicken Feed
	[16166] = { 5, 3, 1, nil }, -- Bean Soup
	[17344] = { 5, 3, 1, nil }, -- Candy Cane
	[252028] = { 5, 3, 1, nil }, -- Fresh Gustberry Bread
	[278119] = { 5, 3, 1, nil }, -- Bread with Butter
	[1113] = { 15, 3, 0, nil }, -- Conjured Bread
	[4541] = { 15, 3, 6, nil }, -- Freshly Baked Bread
	[252026] = { 15, 3, 6, nil }, -- Gustberry Pie
	[1114] = { 25, 3, 0, nil }, -- Conjured Rye
	[4542] = { 25, 3, 25, nil }, -- Moist Cornbread
	[1487] = { 35, 3, 0, nil }, -- Conjured Pumpernickel
	[4544] = { 35, 3, 50, nil }, -- Mulgore Spice Bread
	[16169] = { 35, 3, 62, nil }, -- Wild Ricecake
	[18632] = { 35, 3, 50, nil }, -- Moonbrook Riot Taffy
	[260623] = { 35, 3, 62, nil }, -- Candied Fruit Sampler
	[4601] = { 45, 3, 100, nil }, -- Soft Banana Bread
	[8075] = { 45, 3, 0, nil }, -- Conjured Sourdough
	[8076] = { 55, 3, 0, nil }, -- Conjured Sweet Roll
	[23160] = { 55, 3, 200, nil }, -- Friendship Bread
	[13724] = { 55, 3, 300, { 7645 } }, -- Enriched Manna Biscuit
	[19301] = { 60, 3, 350, nil }, -- Alterac Manna Biscuit
	[22895] = { 65, 3, 0, nil }, -- Conjured Cinnamon Roll
	-- Cheese
	[2070] = { 5, 4, 1, nil }, -- Darnassian Bleu
	[252023] = { 5, 4, 1, nil }, -- Zaalanarr Sharp
	[278569] = { 5, 4, 1, nil }, -- Yesterday's Leftovers
	[414] = { 15, 4, 6, nil }, -- Dalaran Sharp
	[17406] = { 15, 4, 6, nil }, -- Holiday Cheesewheel
	[16167] = { 15, 4, 6, nil }, -- Versicolor Treat
	[252030] = { 15, 4, 6, nil }, -- Pungent Skycheddar
	[422] = { 25, 4, 25, nil }, -- Dwarven Mild
	[1707] = { 35, 4, 62, nil }, -- Stormwind Brie
	[3927] = { 45, 4, 150, nil }, -- Fine Aged Cheddar
	[8932] = { 55, 4, 200, { 6610 } }, -- Alterac Swiss
	-- Fruit
	[4536] = { 5, 5, 1, { 91736 }, true }, -- Shiny Red Apple
	[4656] = { 5, 5, 1, nil }, -- Small Pumpkin
	[5057] = { 5, 5, 1, nil }, -- Ripe Watermelon
	[251917] = { 5, 5, 1, nil }, -- Falorne's Homemade Tart
	[4537] = { 15, 5, 6, nil }, -- Tel'Abim Banana
	[252032] = { 15, 5, 30, nil }, -- Red Delicious Stormapple
	[4538] = { 25, 5, 25, nil }, -- Snapvine Watermelon
	[16170] = { 25, 5, 25, nil }, -- Steamed Mandu
	[4539] = { 35, 5, 50, nil }, -- Goldenbark Apple
	[278120] = { 35, 5, 50, nil }, -- Fruit Platter
	[4602] = { 45, 5, 100, nil }, -- Moon Harvest Pumpkin
	[16168] = { 45, 5, 100, nil }, -- Heaven Peach
	[21030] = { 45, 5, 100, nil }, -- Darnassus Kimchi Pie
	[260624] = { 45, 5, 100, nil }, -- Pristine Peach
	[260625] = { 45, 5, 100, nil }, -- Garnished Rice Cake
	[8950] = { 55, 3, 200, nil }, -- Homemade Cherry Pie (bread, diet 3: the database files it as fruit)
	[8953] = { 55, 5, 200, nil }, -- Deep Fried Plantains
	[21031] = { 55, 5, 200, nil }, -- Cabbage Kimchi
	[21033] = { 55, 5, 200, nil }, -- Radish Kimchi
	[11415] = { 55, 5, 200, nil }, -- Mixed Berries
	[12763] = { 55, 5, 200, nil }, -- Un'Goro Etherfruit
	[16171] = { 55, 5, 200, nil }, -- Shinsollo
	[22324] = { 55, 5, 200, nil }, -- Winter Kimchi
	[249796] = { 55, 5, 100, nil, true }, -- Hyjal Berries
	[260627] = { 55, 5, 200, nil }, -- Savory Shen'dralar Steak
	[260628] = { 55, 5, 200, nil }, -- Stuffed Pumpkin
	[278122] = { 55, 5, 200, nil }, -- Carrot Salad
	-- Fungus
	[4604] = { 5, 6, 1, nil }, -- Forest Mushroom Cap
	[267474] = { 5, 6, 1, nil }, -- Galeswept Forestshroom
	[4605] = { 15, 6, 6, nil, true }, -- Red-speckled Mushroom
	[5569] = { 20, 6, 203, nil }, -- Seaweed
	[4606] = { 25, 6, 25, nil }, -- Spongy Morel
	[4607] = { 35, 6, 50, nil }, -- Delicious Cave Mold
	[4608] = { 45, 6, 100, nil }, -- Raw Black Truffle
	[17747] = { 50, 6, 500, nil }, -- Razorlash Root
	[8948] = { 55, 6, 200, nil }, -- Dried King Bolete
	-- Goretusk Snout (731), Senggin Root (3448), Plainstrider Meat (4739), Meaty Bat Wing (12223) and Soft-shelled Clam Meat (15924) are deliberately absent; WoW Forever gives them no pet diet (ItemPetFoodID, wago.tools build 1.60.1.70124).
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- The foods a hunter's pet eats, for Feed Pet support (Features/Macros-for-Consumables/Macros/Tools-Hunters-Pet-Food.lua). Diet IDs follow ns.PET_DIET_MAP in Data/Data.lua: 1 Meat, 2 Fish, 3 Bread, 4 Cheese, 5 Fruit, 6 Fungus.
	- itemLevel is the item level, which decides how happy the food keeps a pet of a given level: Feed Pet takes the lowest-level food that still gives full happiness, then the cheapest, then the one with the fewest in the bags. sellPrice is the vendor sell value per unit in copper. questIDs lists the quests that take the item as an objective, or nil.
	- Left out on purpose: foods Feed Pet would waste, even where the client gives them a pet diet. That is special foods that sell for nothing (Whipper Root Tuber, Essence Mango, holiday foods) and battleground or zone rations (including the Darkspear Islands rations). Feed Pet feeds the cheapest food first, so it would spend those before ordinary food.
	- Foods that give the player a Well Fed buff are left out on purpose, on every client: they are cooked or bought for the player, and Feed Pet must never eat them. Raw meat and fish and plain food feed the pet. Pet buff foods (Sporeling Snack, Kibler's Bits) are a separate list, ns.PET_BUFF_FOODS in Game-IDs-Camelot.lua; no client capped at level 60 has any. WoW Forever's rework turned these into Well Fed foods, so they left this table on 2026-10-16: Roasted Boar Meat (2681), Westfall Stew (733), Smoked Bear Meat (6890), Succulent Pork Ribs (2685), Slitherskin Mackerel (787), Brilliant Smallfish (6290), Cooked Crab Claw (2682), Longjaw Mud Snapper (4592), Rainbow Fin Albacore (5095), Loch Frenzy Delight (6316), Bristle Whisker Catfish (4593), Rockscale Cod (4594), Mithril Head Trout (8364), Spotted Yellowtail (6887), Filet of Redgill (13930), Spinefin Halibut (8957), Lobster Stew (13933), Baked Salmon (13935).
	- Diets on this client come from ItemPetFoodID in its own tables, numbered 1 Meat, 2 Fish, 3 Cheese, 4 Bread, 5 Fungus, 6 Fruit, so 3 and 4 and 5 and 6 swap on the way in. Those tables hold no quest objectives, so every row's questIDs were checked against QuestieDB's Classic quest table and its Forever quest base. On 2026-11-27 that added WoW Forever's own quests: Paletusk Harvesting (95162) to Chunk of Boar Meat, Restocking the Larders (92553) to Strider Meat, the two Winter Frontier Fishery quests (89228, 91610) to Raw Winter Squid, and Applejack Still (91736) to Shiny Red Apple.
	- Roasted Quail's level-1 copy (287963) carries the original's row, which Validate Data confirmed on build 1.60.1.70450.
	- Season of Discovery items are left out even though this client knows many of their IDs (any ID of 200000 or more that the Classic Era tables also hold): they live only in Data/Discovery/. Where a table would otherwise pick one up, a deliberately-absent line in the table says so.
	- Deviate Fish (6522) and Scorpid Surprise (5473) carry a pet diet on this client and have a source (fished from Deviate pools; cooked), so they are rows here. Savory Deviate Delight (6657) and Dragonbreath Chili (12217) are left out: they are cooked for what they do to the player, so Feed Pet would waste them. Items with ItemPetFoodID 7 (Pound of Flesh, Chunk of Flesh, Rabbit's Foot and the like) are left out because no pet family's PetFoodMask on this client eats that diet.
	- isReagent is true for an item a profession recipe takes as a reagent (SpellReagents joined to SkillLineAbility, wago.tools build 1.60.1.71139): 65 cooking ingredients, from Big Bear Meat (3730) to Raw Redgill (13758), plus the fishing reagents Oily Blackmouth (6358), Firefin Snapper (6359) and Stonescale Eel (13422), which make Blackmouth Oil, Fire Oil and Stonescale Oil. Feed Pet skips these while Avoid Crafting Reagents is on, its default (the maintainer's call, 2026-11-29, issue #82); off, it feeds them. Before 2026-11-29 the three oil fish were left out of this table altogether. Recipes on spells that aren't a profession's are not counted: Tel'Abim Banana (4537) and Soft Banana Bread (4601) feed only Tame Groddoc Infant, Enriched Manna Biscuit (13724) only a plain Food spell, and Undermine Clam Chowder (16766) only Replace Supplies. Red-speckled Mushroom (4605) is counted: Enchanting's Mystic Mushroom takes it.
	- Feed Pet never feeds an item that is part of a quest in the quest log (the maintainer's rule, 2026-11-27). The vendor junk this client gives a pet diet, Bear Flank (11409), Savage Bear Claw (11410), Grizzled Mane (11414), Threshadon Ambergris (2608) and Seaweed (5569), are rows with no isReagent: no spell takes them as a reagent on build 1.60.1.71139, and neither QuestieDB's Classic nor Forever quest table lists them as an objective. Their item level, diet and sell price come from ItemSparse and Item on the same build, as do the three oil fish's. Truskis' Cheesecake Slice (287416) is left out: no spell makes it and QuestieDB lists no source for it.

SQL (CMaNGOS)
	Database not recorded.

	SELECT entry, name, ItemLevel, FoodType, SellPrice
	FROM item_template
	WHERE class = 0 AND subclass = 5 AND FoodType > 0
	ORDER BY FoodType, ItemLevel, entry;

	Quest objective IDs come from quest_template (RequiredItemId1-6).

Wowhead
	None.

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
	https://wago.tools/db2/CreatureFamily?build=1.60.1.70862
	https://wago.tools/db2/SpellEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellReagents?build=1.60.1.70862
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
	https://wago.tools/db2/CreatureFamily?build=1.60.1.71139
	https://wago.tools/db2/SpellReagents?build=1.60.1.71139
	https://wago.tools/db2/SpellName?build=1.60.1.71139
	https://wago.tools/db2/SkillLineAbility?build=1.60.1.71139
	https://wago.tools/db2/SkillLine?build=1.60.1.71139
	https://wago.tools/db2/Item?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71542
	https://wago.tools/db2/ItemSparse?build=1.60.1.71542
	https://wago.tools/db2/SpellName?build=1.60.1.71542
	https://wago.tools/db2/Item?build=1.60.1.71619
	https://wago.tools/db2/ItemSparse?build=1.60.1.71619
	https://wago.tools/db2/SpellName?build=1.60.1.71619

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverQuestDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Forever/foreverItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicQuestDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
]]
