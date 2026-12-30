local _, ns = ...

-- [areaID] = true, -- City
ns.RESTOCK_CITY_AREAS = {
	[1657] = true, -- Darnassus
	[1537] = true, -- Ironforge
	[1637] = true, -- Orgrimmar
	[1519] = true, -- Stormwind City
	[1638] = true, -- Thunder Bluff
	[1497] = true, -- Undercity
}

-- [areaID] = true, -- Town (Zone), and each area inside it
ns.RESTOCK_TOWN_AREAS = {
	[321] = true, -- Hammerfall (Arathi Highlands)
	[320] = true, -- Refuge Pointe (Arathi Highlands)
	[415] = true, -- Astranaar (Ashenvale)
	[431] = true, -- Splintertree Post (Ashenvale)
	[2897] = true, -- Zoram'gar Outpost (Ashenvale)
	[3137] = true, -- Talrendis Point (Azshara)
	[1237] = true, -- Valormok (Azshara)
	[340] = true, -- Kargath (Badlands)
	[1438] = true, -- Nethergarde Keep (Blasted Lands)
	[251] = true, -- Flame Crest (Burning Steppes)
	[2418] = true, -- Morgan's Vigil (Burning Steppes)
	[442] = true, -- Auberdine (Darkshore)
	[608] = true, -- Nijel's Point (Desolace)
	[2408] = true, -- Shadowprey Village (Desolace)
	[131] = true, -- Kharanos (Dun Morogh)
	[2102] = true, -- Thunderbrew Distillery, in Kharanos (Dun Morogh)
	[362] = true, -- Razor Hill (Durotar)
	[42] = true, -- Darkshire (Duskwood)
	[496] = true, -- Brackenwall Village (Dustwallow Marsh)
	[513] = true, -- Theramore Isle (Dustwallow Marsh)
	[2268] = true, -- Light's Hope Chapel (Eastern Plaguelands)
	[87] = true, -- Goldshire (Elwynn Forest)
	[1997] = true, -- Bloodvenom Post (Felwood)
	[1998] = true, -- Talonbranch Glade (Felwood)
	[1099] = true, -- Camp Mojache (Feralas)
	[1116] = true, -- Feathermoon Stronghold (Feralas)
	[489] = true, -- Thalanaar (Feralas)
	[271] = true, -- Southshore (Hillsbrad Foothills)
	[272] = true, -- Tarren Mill (Hillsbrad Foothills)
	[144] = true, -- Thelsamar (Loch Modan)
	[2101] = true, -- Stoutlager Inn, in Thelsamar (Loch Modan)
	[2361] = true, -- Nighthaven (Moonglade)
	[222] = true, -- Bloodhoof Village (Mulgore)
	[69] = true, -- Lakeshire (Redridge Mountains)
	[1446] = true, -- Thorium Point (Searing Gorge)
	[3425] = true, -- Cenarion Hold (Silithus)
	[228] = true, -- The Sepulcher (Silverpine Forest)
	[467] = true, -- Stonetalon Peak (Stonetalon Mountains)
	[460] = true, -- Sun Rock Retreat (Stonetalon Mountains)
	[35] = true, -- Booty Bay (Stranglethorn Vale)
	[117] = true, -- Grom'gol Base Camp (Stranglethorn Vale)
	[75] = true, -- Stonard (Swamp of Sorrows)
	[976] = true, -- Gadgetzan (Tanaris)
	[186] = true, -- Dolanaar (Teldrassil)
	[378] = true, -- Camp Taurajo (The Barrens)
	[392] = true, -- Ratchet (The Barrens)
	[380] = true, -- The Crossroads (The Barrens)
	[348] = true, -- Aerie Peak (The Hinterlands)
	[3317] = true, -- Revantusk Village (The Hinterlands)
	[484] = true, -- Freewind Post (Thousand Needles)
	[159] = true, -- Brill (Tirisfal Glades)
	[2119] = true, -- Gallows' End Tavern, in Brill (Tirisfal Glades)
	[541] = true, -- Marshal's Refuge (Un'Goro Crater)
	[3197] = true, -- Chillwind Camp (Western Plaguelands)
	[108] = true, -- Sentinel Hill (Westfall)
	[150] = true, -- Menethil Harbor (Wetlands)
	[2104] = true, -- Deepwater Tavern, in Menethil Harbor (Wetlands)
	[2255] = true, -- Everlook (Winterspring)
}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, WoW Forever 1.60.1.71619

Notes
	- Where the Restocker's in-town reminder counts as town (Features/Restocker/Restocker-Town-Reminder.lua). A city counts anywhere inside it; a town counts inside its own area. Resting alone can't tell: a Sleeping Bag rests you anywhere in the world.
	- The towns are the places with an inn, a mailbox and vendors, picked by hand and checked against this client's AreaTable, each under the zone the table files it in. An inn the table files beside its town rather than inside it (Thunderbrew Distillery, Stoutlager Inn, Gallows' End Tavern, Deepwater Tavern) is listed with that town.
	- The client gives no area ID for where the player stands, only names, so the reminder reads each ID's name in the player's own language (C_Map.GetAreaInfo) and matches a city against the zone and a town against the subzone and the minimap's area.
	- Every row resolves to the same area ID as on Classic Era.

SQL (CMaNGOS)
	None.

Wowhead
	None.

wago.tools
	https://wago.tools/db2/AreaTable?build=1.60.1.71346
	https://wago.tools/db2/AreaTable?build=1.60.1.71542
	https://wago.tools/db2/AreaTable?build=1.60.1.71619

QuestieDB
	None.
]]
