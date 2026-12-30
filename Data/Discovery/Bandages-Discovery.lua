local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- [ID] = {Bandage Amount, First Aid Skill, Vendor Value, {Allowed Zones}, Min Level, Vendor Price, Max Stack, Bind Type}, -- Name
ns.BANDAGES = {
	[19307] = { 2000, 225, 100, { 1459 }, 0, 100, 100, 1 }, -- Alterac Heavy Runecloth Bandage
	[20065] = { 1104, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Arathi Basin Mageweave Bandage
	[20066] = { 2000, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Arathi Basin Runecloth Bandage
	[20067] = { 640, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Arathi Basin Silk Bandage
	[23684] = { 2500, 225, 1500, nil, 0, 1500, 20, 0 }, -- Crystal Infused Bandage
	[20232] = { 1104, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Defiler's Mageweave Bandage
	[20234] = { 2000, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Defiler's Runecloth Bandage
	[20235] = { 640, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Defiler's Silk Bandage
	[232433] = { 3400, 300, 2000, nil, 50, 2000, 20, 0 }, -- Dense Runecloth Bandage
	[2581] = { 114, 20, 20, nil, 0, 20, 20, 0 }, -- Heavy Linen Bandage
	[8545] = { 1104, 175, 600, nil, 0, 600, 20, 0 }, -- Heavy Mageweave Bandage
	[14530] = { 2000, 225, 1000, nil, 0, 1000, 20, 0 }, -- Heavy Runecloth Bandage
	[6451] = { 640, 125, 400, nil, 0, 400, 20, 0 }, -- Heavy Silk Bandage
	[3531] = { 301, 75, 57, nil, 0, 57, 20, 0 }, -- Heavy Wool Bandage
	[20237] = { 1104, 175, 75, { 1461 }, 35, 75, 20, 1 }, -- Highlander's Mageweave Bandage
	[20243] = { 2000, 225, 100, { 1461 }, 45, 100, 20, 1 }, -- Highlander's Runecloth Bandage
	[20244] = { 640, 125, 50, { 1461 }, 25, 50, 20, 1 }, -- Highlander's Silk Bandage
	[1251] = { 66, 1, 10, nil, 0, 10, 20, 0 }, -- Linen Bandage
	[8544] = { 800, 150, 400, nil, 0, 400, 20, 0 }, -- Mageweave Bandage
	[14529] = { 1360, 200, 500, nil, 0, 500, 20, 0 }, -- Runecloth Bandage
	[6450] = { 400, 100, 200, nil, 0, 200, 20, 0 }, -- Silk Bandage
	[19067] = { 1104, 175, 75, { 1460 }, 35, 75, 20, 1 }, -- Warsong Gulch Mageweave Bandage
	[19066] = { 2000, 225, 100, { 1460 }, 45, 100, 20, 1 }, -- Warsong Gulch Runecloth Bandage
	[19068] = { 640, 125, 50, { 1460 }, 25, 50, 20, 1 }, -- Warsong Gulch Silk Bandage
	[3530] = { 161, 50, 28, nil, 0, 28, 20, 0 }, -- Wool Bandage
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, Season of Discovery 1.15.9.71313

Notes
	- Every First Aid bandage on this client, read by the item cache (Features/Macros-for-Consumables/Item-Cache.lua) to rank the Bandage macro's picks.
	- Bandage Amount is the whole heal over the channel, the per-tick heal times the ticks. First Aid Skill is the rank the tooltip requires (0 when it names none). Vendor Value is the sell price in copper.
	- Allowed Zones are uiMapIDs: 1459 Alterac Valley, 1460 Warsong Gulch, 1461 Arathi Basin. Each battleground bandage's tooltip says where it works ("Usable only inside Arathi Basin"; Alterac's says "May only be used in Alterac Valley"), and the item is offered nowhere else.
	- Dense Frostweave Bandage (38640) and Dalaran Bandage (44646) are Wrath items, left out; the query below excludes them too, so a regeneration will not bring them back.
	- Crystal Infused Bandage (23684) came from the Classic Era tables on wago.tools (build 1.15.9.70003); this client's tables at 1.15.9.70576 hold it with the same heal, skill and price.
	- The family is every item whose use spell is First Aid, which is also every First Aid item that isn't a manual, recipe, anti-venom or smelling salts.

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
	None.
]]
