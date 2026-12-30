local _, ns = ...

-- [ID] = {Bandage Amount, First Aid Skill, Vendor Value, {Allowed Zones}, Min Level, Vendor Price, Max Stack, Bind Type}, -- Name
ns.BANDAGES = {
	[19307] = { 2504, 225, 100, { 1459 }, 0, 100, 100, 1 }, -- Alterac Heavy Runecloth Bandage
	[20065] = { 1384, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Arathi Basin Mageweave Bandage
	[20066] = { 2504, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Arathi Basin Runecloth Bandage
	[20067] = { 800, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Arathi Basin Silk Bandage
	[23684] = { 3130, 225, 1500, nil, 0, 1500, 20, 0 }, -- Crystal Infused Bandage
	[272057] = { 1384, 175, 75, { 2524 }, 35, 75, 20, 1 }, -- Darkspear Islands Mageweave Bandage
	[272058] = { 2504, 225, 100, { 2524 }, 45, 100, 20, 1 }, -- Darkspear Islands Runecloth Bandage
	[272056] = { 800, 125, 50, { 2524 }, 25, 50, 20, 1 }, -- Darkspear Islands Silk Bandage
	[20232] = { 1384, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Defiler's Mageweave Bandage
	[20234] = { 2504, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Defiler's Runecloth Bandage
	[20235] = { 800, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Defiler's Silk Bandage
	-- Dense Runecloth Bandage (232433) is deliberately absent; it is a Season of Discovery item that Validate Data still reports OK on Forever.
	[2581] = { 144, 20, 20, nil, 0, 20, 20, 0 }, -- Heavy Linen Bandage
	[8545] = { 1384, 175, 600, nil, 0, 600, 20, 0 }, -- Heavy Mageweave Bandage
	[14530] = { 2504, 225, 1000, nil, 0, 1000, 20, 0 }, -- Heavy Runecloth Bandage
	[6451] = { 800, 125, 400, nil, 0, 400, 20, 0 }, -- Heavy Silk Bandage
	[3531] = { 378, 75, 57, nil, 0, 57, 20, 0 }, -- Heavy Wool Bandage
	[20237] = { 1384, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Highlander's Mageweave Bandage
	[20243] = { 2504, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Highlander's Runecloth Bandage
	[20244] = { 800, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Highlander's Silk Bandage
	[1251] = { 84, 1, 10, nil, 0, 10, 20, 0 }, -- Linen Bandage
	[8544] = { 1000, 150, 400, nil, 0, 400, 20, 0 }, -- Mageweave Bandage
	[14529] = { 1704, 200, 500, nil, 0, 500, 20, 0 }, -- Runecloth Bandage
	[6450] = { 504, 100, 200, nil, 0, 200, 20, 0 }, -- Silk Bandage
	[19067] = { 1384, 175, 75, { 1460 }, 35, 75, 20, 1 }, -- Warsong Gulch Mageweave Bandage
	[19066] = { 2504, 225, 100, { 1460 }, 45, 100, 20, 1 }, -- Warsong Gulch Runecloth Bandage
	[19068] = { 800, 125, 50, { 1460 }, 25, 50, 20, 1 }, -- Warsong Gulch Silk Bandage
	[3530] = { 203, 50, 28, nil, 0, 28, 20, 0 }, -- Wool Bandage
	-- Dense Frostweave Bandage (38640) and Dalaran Bandage (44646) are deliberately absent; the query above excludes them too, so a regeneration will not bring them back.
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Every First Aid bandage on this client, read by the item cache (Features/Macros-for-Consumables/Item-Cache.lua) to rank the Bandage macro's picks.
	- Bandage Amount is the whole heal over the channel, the per-tick heal times the ticks. First Aid Skill is the rank the tooltip requires (0 when it names none). Vendor Value is the sell price in copper.
	- Allowed Zones are uiMapIDs: 1459 Alterac Valley, 1460 Warsong Gulch, 1461 Arathi Basin, 2524 Darkspear Islands (area 16606). Each battleground bandage's tooltip says where it works ("Usable only inside Arathi Basin"; Alterac's says "May only be used in Alterac Valley"), and the item is offered nowhere else.
	- Dense Frostweave Bandage (38640) and Dalaran Bandage (44646) are Wrath items, left out; the query below excludes them too.
	- This client's anti-venoms, poultices and tourniquets share the bandage cooldown but cure poisons, diseases and bleeds rather than heal, so they are not bandages here.
	- Season of Discovery items are left out even though this client knows many of their IDs (any ID of 200000 or more that the Classic Era tables also hold): they live only in Data/Discovery/. Where a table would otherwise pick one up, a deliberately-absent line in the table says so.

SQL (CMaNGOS)
	Database not recorded.

	SELECT
	    CONCAT(
	        '    [',
	        it.entry, '] = {',

	        -- Dynamically calculates the Total Heal amount!
	        (st.EffectBasePoints1 + 1) *
	        CASE
	            WHEN it.RequiredSkillRank < 50 THEN 6   -- Linen (6 ticks)
	            WHEN it.RequiredSkillRank < 100 THEN 7  -- Wool (7 ticks)
	            ELSE 8                                  -- Silk and above (8 ticks)
	        END,

	        ', ', it.RequiredSkillRank,
	        ', ', it.SellPrice,

	        -- Appends the optional Zone restrictions for Battlegrounds
	        CASE
	            WHEN it.entry IN (19307) THEN ', {1459}'
	            WHEN it.entry IN (20065, 20066, 20067, 20232, 20234, 20235, 20237, 20243, 20244) THEN ', {1461}'
	            WHEN it.entry IN (19066, 19067, 19068) THEN ', {1460}'
	            ELSE ''
	        END,

	        '}, -- ', it.name
	    ) AS `ns.RAW_DATA.Bandage`
	FROM item_template it
	JOIN spell_template st ON it.spellid_1 = st.Id
	WHERE it.class = 0
	  AND it.subclass = 7
	  AND it.spellid_1 > 0
	  AND st.EffectBasePoints1 > 0
	  AND it.entry NOT IN (38640, 44646)
	ORDER BY
	  it.RequiredSkillRank DESC,
	  it.entry DESC;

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
	https://wago.tools/db2/SpellCastingRequirements?build=1.60.1.70450
	https://wago.tools/db2/AreaGroupMember?build=1.60.1.70450
	https://wago.tools/db2/UiMapAssignment?build=1.60.1.70450
	https://wago.tools/db2/Item?build=1.60.1.70862
	https://wago.tools/db2/ItemSparse?build=1.60.1.70862
	https://wago.tools/db2/ItemEffect?build=1.60.1.70862
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellEffect?build=1.60.1.70862
	https://wago.tools/db2/SpellMisc?build=1.60.1.70862
	https://wago.tools/db2/SpellDuration?build=1.60.1.70862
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
	https://wago.tools/db2/SpellMisc?build=1.60.1.71309
	https://wago.tools/db2/SpellDuration?build=1.60.1.71309
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/SpellMisc?build=1.60.1.71346
	https://wago.tools/db2/SpellDuration?build=1.60.1.71346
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
]]
