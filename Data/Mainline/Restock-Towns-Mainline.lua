local _, ns = ...

-- [areaID] = true, -- City
ns.RESTOCK_CITY_AREAS = {}

-- [areaID] = true, -- Town (Zone), and each area inside it
ns.RESTOCK_TOWN_AREAS = {}

--[[
How We Got the Data

Last Validated
	Never.

Notes
	- Declared empty because Mainline ships no TOC yet, so feature code can read the tables without checking which flavor built it. With no towns, the in-town reminder falls back to the game's resting status (Features/Restocker/Restocker-Town-Reminder.lua).

SQL (CMaNGOS)
	None.

Wowhead
	None.

wago.tools
	None.

QuestieDB
	None.
]]
