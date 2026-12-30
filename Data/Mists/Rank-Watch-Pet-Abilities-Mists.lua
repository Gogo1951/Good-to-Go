local _, ns = ...

-- [ownerClassToken] = { { { id, rank, level }, ... }, ... }, -- each pet ability's ranks, lowest first
ns.RANK_WATCH_PET_ABILITIES = {}

--[[
How We Got the Data

Last Validated
	2026-12-30, wago.tools, Mists of Pandaria Classic 5.5.4.71317

Notes
	- Empty: this flavor's pets learn their abilities as they level, with no ranks to train, or no TOC lists this folder.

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
