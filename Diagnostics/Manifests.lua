local _, ns = ...

--------------------------------------------------------------------------------
-- Manifests
--------------------------------------------------------------------------------

--[[
    What Diagnostics-Kit (Diagnostics/Diagnostics-Kit.lua, loaded just before
    this) reads about Good to Go. Each feature's Diagnostics/Manifests-<Feature>.lua
    appends its own rows and builds its own probe, so every report covers the
    whole add-on and a feature's rows sit beside the probe that describes it:

      ns.DIAGNOSTIC_API_CHECKS     { label, check } per API the add-on calls or guards
      ns.DIAGNOSTIC_SPELLS         the spells the context probes report on
      ns.DIAGNOSTIC_NAME_LOOKUPS   every game record a player sees named by ID
      ns.DIAGNOSTIC_DATA_SOURCES   one Validate Data report per data file

    Two features shipping tables in one data file (Game-IDs) each name it with
    the same label, and their rows become one report: the later row's sources
    join the earlier one's.
]]
ns.DIAGNOSTIC_API_CHECKS = {}
ns.DIAGNOSTIC_SPELLS = {}
ns.DIAGNOSTIC_NAME_LOOKUPS = {}
ns.DIAGNOSTIC_DATA_SOURCES = {}

--[[
    What the add-on fills in itself, counted on Saved Variables rather than
    printed: inventory, the Inventory Report's record of every character's bags
    and bank; the Spellbook's ownedMacros and macroTags, the WoW macros it
    created and tagged, and trainerSpells, what it recorded at trainers; and
    Rank Watch's announced, every low rank already reported.
]]
ns.DIAGNOSTIC_SAVED_SUMMARIES = {
	inventory = "recorded characters",
	ownedMacros = "macros created",
	macroTags = "tagged macros",
	trainerSpells = "recorded classes",
	announced = "reported casts",
}

-- An API check already added under the same label is skipped, so a function two features call prints once.
local function IsRepeatedApiCheck(target, row)
	if type(row) ~= "table" or type(row[1]) ~= "string" or type(row[2]) ~= "function" then
		return false
	end
	for _, existing in ipairs(target) do
		if type(existing) == "table" and existing[1] == row[1] and type(existing[2]) == "function" then
			return true
		end
	end
	return false
end

function ns.AppendDiagnosticRows(target, rows)
	for _, row in ipairs(rows) do
		local merged = IsRepeatedApiCheck(target, row)
		if not merged and type(row) == "table" and row.label and row.sources then
			for _, existing in ipairs(target) do
				if existing.label == row.label and existing.sources then
					for _, source in ipairs(row.sources) do
						existing.sources[#existing.sources + 1] = source
					end
					merged = true
					break
				end
			end
		end
		if not merged then
			target[#target + 1] = row
		end
	end
end

--------------------------------------------------------------------------------
-- Restocker Trace
--------------------------------------------------------------------------------

-- The Restock List's bank trace (ns.RestockerDebug), written into the event log while it runs.
local TRACE_STRINGS = {
	TRACE_PUT_CURSOR_ITEM = "PutCursorItem(%s) bag=%s slot=%s",
	TRACE_PUT_CURSOR_NO_SLOT = "PutCursorItem(%s) bag=%s -- no empty slot",
	TRACE_BANK_NO_ROOM = "PutItemInBank: no room to drop, clearing cursor",
	TRACE_BAG_NO_ROOM = "PutItemInPlayerBag: no room to drop, clearing cursor",
	TRACE_USE_FROM_BANK = "Use %s from bank, bag=%s, slot=%s",
	TRACE_OVERSHOOT_FROM_BANK = "Overshoot %s from bank (split not landing), bag=%s, slot=%s",
	TRACE_SPLIT_FROM_BANK = "Split %s from bank, bag=%s, slot=%s",
	TRACE_BEST_FIT_NO_STACKS = "BestFit: no existing stacks for merging %s x%s",
	TRACE_BEST_FIT_NO_CANDIDATES = "BestFit: found stacks but no candidates for merging %s x%s",
	TRACE_BEST_FIT_CANDIDATE = "BestFit: candidate for merging %s x%s is %s:%s",
	TRACE_CURSOR_FOREIGN_ITEM = "Cursor holds an item we do not maintain, waiting (%d/%d)",
	TRACE_TOO_MANY = "Too many %s in bag (%d need %d)",
	TRACE_TOO_FEW = "Too few %s in bag (%d need %d)",
	TRACE_CONSOLIDATE = "Consolidate %s: %d from %s:%s -> %s:%s",
	TRACE_TOP_OFF = "Top off %s: %d from %s:%s -> %s:%s",
	TRACE_MERCHANT_OPEN = "Merchant open -- aborting bank restock so UseContainerItem can never sell",
	TRACE_IN_TRANSIT = "%s in transit (bag+bank %d, was %d), waiting",
	TRACE_CREATE_COROUTINE = "Maintain: create coro",
}

for key, text in pairs(TRACE_STRINGS) do
	ns.DiagnosticsStrings[key] = text
end

--------------------------------------------------------------------------------
-- Reports
--------------------------------------------------------------------------------

local D = ns.DiagnosticsStrings
local MESSAGES_COUNT = { "OVER", D.MESSAGES_ALL_FIT, D.MESSAGES_SOME_OVER }

--[[
    Good to Go's own reports, by tab. Each build is looked up when it runs, so
    the probe files that define them can load after this one.
]]
ns.DIAGNOSTIC_REPORTS_OWN = {
	settings = {
		{
			id = "context",
			title = "Consumable Macros Context",
			description = "Shows every reason a macro can sit still: its switches, combat, whether you're moving, the macro book, each macro's tab and body length, your group, level and skills, scroll buffs already on you, class and race extras, the Fishing Lure macro's gear, food and lure steps and whether it says you're all set, a replaced add-on's settings import, what the last scan picked, what the mini-map button's icon, rows and clicks would show and do, and the spells it checks.",
			build = function()
				return ns:BuildConnoisseurContextReport()
			end,
		},
		{
			id = "selection",
			title = "Item Selection",
			description = "Shows what each macro picked and which runners-up it beat, naming the ranking step that decided each one, every consumable in your bags with the gate that keeps it out, and any food, drink, potion or bandage in your bags that no macro knows. Runners-up are only kept while these tools are on, so trigger a rescan (loot something, or change zone) after turning them on.",
			build = function()
				return ns:BuildSelectionReport()
			end,
		},
		{
			id = "restocker",
			title = "Restocker Context",
			description = "Shows where the Restocker and the Inventory Report stand: their switches, the list in use and its rows, the rows due an upgrade, ammo the Ammo Check is holding back and why, what a merchant would buy and an open bank would move, food in your bags standing in for a list food, your gold and bag space, open windows, items not yet loaded, the reminders, what one would name now and the sound settings that could silence them, the Staples offer, /restock and which handler runs it, the tooltip hook, the lines it would add, this character's record and what's recorded for your others on this realm.",
			build = function()
				return ns:BuildRestockerContextReport()
			end,
		},
		{
			id = "currencyReplenish",
			title = "Currency Replenish Context",
			description = "Shows where Currency Replenish stands: its switches, this character and the bank picked for your realm and faction, whether you're at a mailbox and which mail window the tab sits beside, the tab and the window, the bank's gold waiting in your inbox, the postage, what Send Excess or Replenish would mail now and why the button can't be pressed, and every character it can mail with their gold, what they keep and what's on its way.",
			build = function()
				return ns:BuildCurrencyReplenishContextReport()
			end,
		},
		{
			id = "readiness",
			title = "Readiness Report",
			description = "Shows whether the Readiness Report can run on a ready check or when you walk into a dungeon or raid (its switch, your group, restricted aura data, the event on this client, whether this dungeon already had its report and the chat frame it prints to), what it would print right now, what each line reads (buffs, weapon enchants, items carried, durability, gear), which of its switches are on, and its durability and expiring thresholds.",
			build = function()
				return ns:BuildReadinessDiagnosticReport()
			end,
		},
		{
			id = "buffDuty",
			title = "Buff Duty Context",
			description = "Shows every switch and gate that can keep the Buff Duty window hidden, whether its Options flyout is open, each buff your class can give with who it's offered to, the ranks you know, their mana cost and whether the Buff Key would find it ready, your self buffs and a warrior's Bloodrage, each weapon with what fits it and what your bags hold for it, the Soulstone and who already carries one, your consumables (Well Fed's buff food, each scroll type, a Mage's scrolls with the level and Comprehension each needs, and your flasks or elixirs, what you carry, what you've turned off and why each shows or doesn't), each category's settings, the Buff Key's binding, anything overriding it, what its last press set it to cast, whether a cast, a spell awaiting a target, a meal or moving is holding it back, what a priest's Shadowform shuts out, and who it is passing over for now, the Raid Groups and Skip Offline Players choices, every group member, their pet and your target as the window reads them, who of them and you is PvP-flagged, with which of your buffs each has on or is missing, any campfire perk standing in for one and where the window counts one differently, what a pet or friendly NPC is held off or takes, which of a stranger target's buffs you'd ask them for, what Missing Party Buffs would show, and how many strangers Return the Favor is keeping.",
			build = function()
				return ns:BuildBuffDutyContextReport()
			end,
		},
		{
			id = "page",
			title = "Page Context",
			description = "Shows your class and flavor, which spellbook the page attaches to, what hides its tab and where it sits, the class lists this client resolved, your spellbook's spells and what the page leaves out, every page setting and filter and the page showing, spells still waiting on data, the What's Next? and pet tabs, the ranks under spell tooltips, the key binding, and what the page lists in each section.",
			build = function()
				return ns:BuildPageContextReport()
			end,
		},
		{
			id = "macros",
			title = "Macro Context",
			description = "Shows whether the Spellbook is on, your free macro slots and whether a new macro can be made, whether the game's macro window is open, which macros the page made and for which character, any macro holding a page macro's name or tag, Conditionals rows and Cast Sequence steps left out, each Dynamic Rank macro with where it's placed and the units it ranks for, what's on your action bars, what Delete Macros would remove, the equipped items it offers, the Mute Errors sound settings, the trainer spells it recorded, with what an open trainer's window would add, whether Train All would show and what it would cost, and the new ranks waiting to go onto your action bars, and how many bar buttons Update Old Ranks on Your Bars would update.",
			build = function()
				return ns:BuildMacroContextReport()
			end,
		},
		{
			id = "rankWatch",
			title = "Rank Watch Context",
			description = "Shows every switch and gate that keeps Rank Watch quiet, who whispers for your group, how this client sees casts, what it watches and the casts already reported, who /gtg ignore would add, each group member's level and anything that would drop their casts, the rank your level allows for each of your abilities, and what Ability Alerts While Leveling would name at your next level.",
			build = function()
				return ns:BuildRankWatchContextReport()
			end,
		},
		{
			id = "display",
			title = "Display Context",
			description = "Shows your screen size, UI scale, the mini-map button's saved position and whether its menu can open, the Buff Duty window's saved position, whether it is on screen and how solid its background is, where the Restock List and Staples windows sit, where the Currency Replenish tab and window sit beside the mail window, and where the spellbook, the page's tab, the page itself and its docked panels sit.",
			build = function()
				return ns:BuildDisplayContextReport()
			end,
		},
	},
	localization = {
		{
			id = "messages",
			title = "Message Length: Consumable Macros",
			description = "Builds every consumable macro Good to Go writes at its longest, with your client's spell names, and checks each against the 255-byte limit. Nothing is written.",
			build = function()
				return ns:BuildConnoisseurMessageLengthReport()
			end,
			count = MESSAGES_COUNT,
		},
		{
			id = "messagesBuffDuty",
			title = "Message Length: Buff Duty",
			description = "Builds every buff ask and Return the Favor macro Buff Duty sends or writes, with the longest names in your language, and checks each one fits. Nothing is sent.",
			build = function()
				return ns:BuildBuffDutyMessageLengthReport()
			end,
			count = MESSAGES_COUNT,
		},
		{
			id = "messagesSpellbook",
			title = "Message Length: Spellbook Macros",
			description = "Builds every macro the Spellbook page lists for your class, with every option it offers turned on, and shows each one's length against the macro limit. Nothing is written.",
			build = function()
				return ns:BuildSpellbookMessageLengthReport()
			end,
			count = MESSAGES_COUNT,
		},
		{
			id = "messagesRankWatch",
			title = "Message Length: Rank Watch",
			description = "Builds every whisper Rank Watch sends, with the longest spell names in your language, and checks each one fits. Nothing is sent.",
			build = function()
				return ns:BuildRankWatchMessageLengthReport()
			end,
			count = MESSAGES_COUNT,
		},
	},
}

--------------------------------------------------------------------------------
-- Event Log
--------------------------------------------------------------------------------

-- The reports the Event Log is best for, after its shared intro.
ns.DIAGNOSTIC_EVENT_EXAMPLES = "The best tool for 'my macro didn't update' reports."
	.. " "
	.. "Best for 'a Buff Key keeps casting the same buff' reports: it records every cast of a spell Buff Duty offers."
	.. " "
	.. "Best for 'the page never fills in', 'a macro doesn't update' or 'the glow is wrong' reports."

--[[
    Deliberately empty. The dispatcher only ever hands the log the events the
    add-on registers (Core's ns.EVENT_NAMES), and every firehose among them is
    sometimes signal, so each is classified per firing below, never dropped.
]]
ns.DIAGNOSTIC_EVENT_EXCLUDE = {}

--[[
    A secret value (WoW Forever) errors when compared, concatenated or used as
    a table key, so the filters never turn one into text.
]]
local IsPlain = ns.IsDiagnosticPlain

-- Whether Rank Watch is loaded on this flavor and watching right now (Features/Rank-Watch/Rank-Watch-Core.lua).
local function RankWatchListening()
	return ns.db ~= nil and ns.IsRankWatchActive ~= nil and ns.IsRankWatchActive()
end

-- A Rank Watch rank with a higher one above it, the only casts Rank Watch's detection ever acts on.
local function IsRankWatchReportable(spellID)
	return IsPlain(spellID) and type(spellID) == "number" and ns.RankWatchReportableLookup(spellID) ~= nil
end

local band = bit.band
local GROUP_AFFILIATION = 0x00000007 -- COMBATLOG_OBJECT_AFFILIATION_MINE, _PARTY and _RAID

-- The combat-log firings a handler acts on, decoded: Buff Duty's resurrects and strangers' buffs, Rank Watch's casts.
local function DecodeCombatLog()
	local _, subevent, _, sourceGUID, sourceName, sourceFlags, _, destGUID, destName, _, _, spellID, spellName, _, auraType =
		CombatLogGetCurrentEventInfo()
	local flags = sourceFlags or 0
	if ns.db ~= nil and ns.IsBuffDutyTrackingForClass() and ns.IsBuffDutyReady() then
		if subevent == "SPELL_RESURRECT" then
			return { n = 5, "Buff Duty", subevent, sourceName, destName, spellName }
		end
		if
			(subevent == "SPELL_AURA_APPLIED" or subevent == "SPELL_AURA_REFRESH")
			and auraType == "BUFF"
			and sourceGUID
			and sourceGUID ~= destGUID
			and destGUID == UnitGUID("player")
			and band(flags, COMBATLOG_OBJECT_REACTION_FRIENDLY) ~= 0
			and band(flags, COMBATLOG_OBJECT_AFFILIATION_OUTSIDER) ~= 0
		then
			return { n = 5, "Buff Duty", subevent, sourceName, destName, spellName }
		end
	end
	if
		subevent == "SPELL_CAST_SUCCESS"
		and band(flags, GROUP_AFFILIATION) ~= 0
		and RankWatchListening()
		and IsRankWatchReportable(spellID)
	then
		return { n = 6, "Rank Watch", subevent, sourceName, destName, spellID, spellName }
	end
	return nil
end

-- A group member's unit token, the only bearers Rank Watch's aura detection reads.
local function IsGroupUnit(unit)
	return unit == "player" or unit:find("^party%d$") ~= nil or unit:find("^raid%d+$") ~= nil
end

-- On WoW Forever, the ranks Rank Watch watches among a group member's added auras, each with who cast it.
local function DecodeRankWatchAuras(unit, updateInfo)
	if ns.FLAVOR ~= "Camelot" or not RankWatchListening() then
		return nil
	end
	if not IsPlain(unit) or type(unit) ~= "string" or not IsGroupUnit(unit) then
		return nil
	end
	if ns.AreAurasSecret() or not IsPlain(updateInfo) or type(updateInfo) ~= "table" then
		return nil
	end
	local added = updateInfo.addedAuras
	if not IsPlain(added) or type(added) ~= "table" then
		return nil
	end
	local found = {}
	for _, aura in ipairs(added) do
		if type(aura) == "table" then
			local spellID, source = aura.spellId, aura.sourceUnit
			if IsPlain(source) and type(source) == "string" and IsRankWatchReportable(spellID) then
				found[#found + 1] = spellID .. " from " .. source
			end
		end
	end
	if #found == 0 then
		return nil
	end
	return { n = 3, "Rank Watch", unit, table.concat(found, "; ") }
end

-- Whether Bloodrage was on its own cooldown at the last SPELL_UPDATE_COOLDOWN read, so a change stands out.
local bloodrageCooling

-- A cooldown longer than any global cooldown is the spell's own.
local GLOBAL_COOLDOWN_MAX = 1.5

--[[
    The SPELL_UPDATE_COOLDOWN firings Buff Duty acts on beyond a cooldown
    swipe: Bloodrage starting or ending its own cooldown, which can put it in
    front of a warrior's rage-costing self buff on the window and the Buff
    Key (BuffDuty.CheckRageFirst, Buff-Duty-Rage.lua).
]]
local function DecodeBloodrageCooldown()
	if ns.db == nil or not ns.IsBuffDutyTrackingForClass() then
		return nil
	end
	local spellID = ns.BLOODRAGE_SPELL_ID
	if not spellID or not ns.IsPlayerSpell(spellID) or ns.AreCooldownsSecret() then
		return nil
	end
	local info = C_Spell.GetSpellCooldown(spellID)
	local duration = info and info.duration
	if not IsPlain(duration) then
		return nil
	end
	local cooling = type(duration) == "number" and duration > GLOBAL_COOLDOWN_MAX
	if cooling == bloodrageCooling then
		return nil
	end
	bloodrageCooling = cooling
	return { n = 2, "Buff Duty", cooling and "Bloodrage on cooldown" or "Bloodrage off cooldown" }
end

-- Each watched unit's PvP flag at its last UNIT_FLAGS firing, so a change stands out.
local pvpFlags = {}

--[[
    The UNIT_FLAGS firings Buff Duty acts on: a PvP flag going up or down on
    you, your target or a group member, which holds their icons back or lets
    them cast again (OnUnitFlags in Buff-Duty-Events.lua, BuffDuty.PvPFlaggedTarget).
    Its own record of each unit's flag is private to that file, so this keeps
    one alongside it.
]]
local function DecodePvPFlag(unit)
	if not IsPlain(unit) or type(unit) ~= "string" then
		return nil
	end
	if not (unit == "player" or unit == "target" or unit:find("^party%d") or unit:find("^raid%d")) then
		return nil
	end
	local flagged = UnitIsPVP(unit)
	if not IsPlain(flagged) then
		return nil
	end
	flagged = flagged and true or false
	if pvpFlags[unit] == flagged then
		return nil
	end
	pvpFlags[unit] = flagged
	return { n = 3, "Buff Duty", unit, flagged and "PvP flag up" or "PvP flag down" }
end

--[[
    Firehoses that carry no id, each with the test its handler makes before
    acting on a firing. A firing the handler would ignore is counted under
    its reason. One it acts on logs in full, or, for an event whose arguments
    say nothing as text, is written decoded, led by the feature that acts on
    it.

    - UPDATE_MOUSEOVER_UNIT fires for every unit the cursor crosses, and the
      Spellbook's Features/Enhanced-Spellbook/Dynamic-Rank.lua queues a
      rewrite only while the Spellbook is on, out of combat, and any macro has
      Dynamic Rank on, by its own setting or its kind's default (its
      RanksRewritable), so the test makes those same calls. RanksRewritable's
      last check, a placed macro that tries the mouseover, is private to that
      file, so a firing it would still turn away logs in full rather than
      being lost.
    - COMBAT_LOG_EVENT_UNFILTERED, registered on every flavor but Forever while
      Rank Watch is on, or Buff Duty is with Return the Favor on or a
      resurrection known, carries its payload in
      CombatLogGetCurrentEventInfo: Buff Duty acts on a resurrect and on a
      stranger's buff landing on you (Buff-Duty-Events.lua,
      ns.NoteFavorFromCombatLog), Rank Watch on a group member's cast of a
      rank it watches (Rank-Watch-Detection-Combat-Log.lua).
    - UNIT_AURA, registered for every unit while Buff Duty or Rank Watch is on,
      and by Consumable Macros for you and your pet while a macro needs it:
      its update table can't be logged as text. On Forever, Rank Watch reads
      the ranks it watches among a group member's added auras
      (Rank-Watch-Detection-Forever.lua). Consumable Macros logs each firing
      that changes a macro itself (ns.OnUnitAura in Scanner-Auras.lua), and
      the Buff Duty window's reads show on the Buff Duty Context report.
    - CHAT_MSG_ADDON fires for every add-on message any add-on in the group
      sends; Rank Watch reads only its own prefix (Rank-Watch-Cluster.lua).
    - SPELL_UPDATE_COOLDOWN fires on every global cooldown while Buff Duty is
      on for your class. Most firings only move the window's cooldown swipes;
      Bloodrage starting or ending its own cooldown is written decoded.
    - UNIT_FLAGS fires for every flag change on every unit, combat's and
      nameplates' included, while Buff Duty is on for your class. A PvP flag
      changing on you, your target or a group member is written decoded.
]]
ns.DIAGNOSTIC_GATED_EVENTS = {
	UPDATE_MOUSEOVER_UNIT = {
		reason = "Spellbook off, in combat, or no Dynamic Rank macro",
		acts = function()
			return ns.db ~= nil and ns.IsSpellbookEnabled() and not InCombatLockdown() and ns.AnyTargetRank()
		end,
	},
	COMBAT_LOG_EVENT_UNFILTERED = {
		reason = "not a resurrect, a stranger's buff on you, or a Rank Watch cast",
		decode = DecodeCombatLog,
	},
	UNIT_AURA = {
		reason = "no Rank Watch rank added (Consumable Macros logs its own)",
		decode = DecodeRankWatchAuras,
	},
	CHAT_MSG_ADDON = {
		reason = "another add-on's message",
		acts = function(prefix)
			return RankWatchListening() and IsPlain(prefix) and prefix == ns.Data.RANK_WATCH.COMM_PREFIX
		end,
	},
	SPELL_UPDATE_COOLDOWN = {
		reason = "a cooldown swipe only; Bloodrage's own cooldown didn't change",
		decode = DecodeBloodrageCooldown,
	},
	UNIT_FLAGS = {
		reason = "not a PvP flag change on you, your target or your group",
		decode = DecodePvPFlag,
	},
}

--[[
    Currency Replenish's correlation, the test its live handler makes
    (Features/Currency-Replenish/Currency-Replenish-Mailer.lua): while a run
    of mail is going out, an error whose text is one of the game's ERR_MAIL
    strings, or the wrong-faction refusal, is a mail's answer. The strings
    are gathered as the handler gathers them, once, on first use; one with a
    %s in it arrives filled in, so it is left out.
]]
local mailErrors

local function IsMailError(text)
	if not mailErrors then
		mailErrors = {}
		for name, value in pairs(_G) do
			if
				type(name) == "string"
				and type(value) == "string"
				and name:find("^ERR_MAIL")
				and not value:find("%%")
			then
				mailErrors[value] = true
			end
		end
		local wrongFaction = _G.ERR_PLAYER_WRONG_FACTION
		if type(wrongFaction) == "string" and not wrongFaction:find("%%") then
			mailErrors[wrongFaction] = true
		end
	end
	return mailErrors[text] == true
end

local function CurrencyReplenishSending()
	local replenish = ns.CurrencyReplenish
	return replenish ~= nil and replenish.Mailer ~= nil and replenish.Mailer.busy == true
end

--[[
    Events that carry an id worth classifying, the argument position it
    arrives in, and the exact test each live handler makes before acting on a
    firing. One any feature correlates logs in full (Buff Duty's
    ns.IsCorrelatedMessage first, then the others' own); every other firing is
    counted.

    - UNIT_SPELLCAST_SUCCEEDED fires for every unit the client tracks, so in a
      group or a city it is a firehose; its id is the spell id. Consumable
      Macros acts on a cast of the player's that changes what a macro holds
      (ns.SpellCastChangesMacros), and on WoW Forever Rank Watch on your own
      and your pet's cast of a rank it watches
      (Rank-Watch-Detection-Forever.lua).
    - GET_ITEM_INFO_RECEIVED fires for every item any add-on or the game's own
      UI loads, so a bag or auction add-on can send hundreds; its id is the
      item id, and only a consumable's matters (ns.HasRawData).
    - UI_ERROR_MESSAGE fires on every red error the game shows; its id is the
      error type. "A more powerful spell is already active" matters, which
      Buff Duty acts on; so do the two errors the consumable macros read by
      text, ERR_ITEM_WRONG_ZONE (Features/Macros-for-Consumables/Macros/Runtime.lua)
      and SPELL_FAILED_TARGETS_DEAD (Features/Macros-for-Consumables/Macros/Tools-Hunters.lua),
      and the mail refusals Currency Replenish reads by text during a send.
]]
ns.DIAGNOSTIC_MESSAGE_EVENTS = {
	UNIT_SPELLCAST_SUCCEEDED = {
		id = 3,
		correlates = function(id)
			return ns.IsCorrelatedMessage("UNIT_SPELLCAST_SUCCEEDED", id)
				or ns.SpellCastChangesMacros(id)
				or (ns.FLAVOR == "Camelot" and RankWatchListening() and IsRankWatchReportable(id))
		end,
	},
	GET_ITEM_INFO_RECEIVED = {
		id = 1,
		correlates = function(id)
			return ns.IsCorrelatedMessage("GET_ITEM_INFO_RECEIVED", id) or ns.HasRawData(id)
		end,
	},
	UI_ERROR_MESSAGE = {
		id = 1,
		correlates = function(id, text)
			if ns.IsCorrelatedMessage("UI_ERROR_MESSAGE", id) then
				return true
			end
			if not IsPlain(text) or type(text) ~= "string" then
				return false
			end
			return text == ERR_ITEM_WRONG_ZONE
				or text == SPELL_FAILED_TARGETS_DEAD
				or (CurrencyReplenishSending() and IsMailError(text))
		end,
	},
}
