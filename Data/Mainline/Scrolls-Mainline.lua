local _, ns = ...

-- [scrollType] = { items = { ... }, conflictSpells = { ... } }
ns.SCROLL_DATA = {}

-- { itemID, requiredLevel, requiredComprehension, kind, enchantID or buffID, weaponSubclassMask or nil }, -- Name
ns.MAGE_SCROLL_DATA = {}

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
