local _, ns = ...

-- [ID] = {Healing Amount, Mana Amount, {Allowed Zones} or nil, requiredAlchemy or nil}, -- Name
ns.POTIONS = {}

--[[
    Potions whose use also does something unwanted. The Health Potion and
    Mana Potion macros leave them out unless Include Potions with Side
    Effects is on in that macro's section.
]]
ns.POTION_SIDE_EFFECTS = {}

--[[
How We Got the Data

Last Validated
	Never.

Notes
	- Declared empty because Retail ships no TOC yet, so feature code can read the table without checking which flavor built it. The rows come when this flavor's data is built from a Validate Data report on a Retail client.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	None.

QuestieDB
	None.
]]
