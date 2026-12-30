local _, ns = ...

-- [spellId] = { source, level }, -- Spell Name
ns.EXTRA_SPELL_SOURCES = {}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, Mists of Pandaria Classic 5.5.4.71317

Notes
	- Empty on purpose. Where each class list's extraSpells entry is learned, for the What's Next? tab (Features/Enhanced-Spellbook/Whats-Next/Whats-Next.lua), which no TOC for this client loads yet. Data/Vanilla/ has the full notes.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=5.5.4.71317
	https://wago.tools/db2/SpellName?build=5.5.4.71317
	https://wago.tools/db2/ItemSparse?build=5.5.4.71317

QuestieDB
	None.
]]
