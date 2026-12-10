local _, ns = ...
local L = ns.L

--[[
	What the action bars hold, so the page can mark which of its macros the player has placed.
]]

local NO_INDEXES = {}

local MAX_ACTION_SLOTS = 180 -- Classic has 120; empty or missing slots return nil

-- GetActionInfo gives a spell-showing macro's spell ID, not its index, so the name comes from GetActionText.
function ns.ActionMacroName(slot)
	local actionType, id, subType = GetActionInfo(slot)
	if actionType ~= "macro" then
		return nil
	end
	return GetActionText(slot) or (subType ~= "spell" and GetMacroInfo(id)) or nil
end

-- By tag, so a macro the player renamed is still found.
function ns.MacroNameTag(name)
	return ns.BodyTag(GetMacroBody(name))
end

--[[
	By index where the slot gives one: names are cut to 16 bytes, so two macros can share one
	("-Greater Blessin"), and a lookup by name finds only the first.
]]
function ns.ActionMacroTag(slot)
	local actionType, id, subType = GetActionInfo(slot)
	if actionType ~= "macro" then
		return nil
	end
	if subType ~= "spell" and id then
		return ns.BodyTag(GetMacroBody(id))
	end
	local name = ns.ActionMacroName(slot)
	return name and ns.MacroNameTag(name)
end

function ns.BarMacroNames()
	local names = {}
	for slot = 1, MAX_ACTION_SLOTS do
		names[slot] = ns.ActionMacroName(slot)
	end
	return names
end

-- {macros = {[macro name] = true}, spells = {[spell name] = true}, tags = {[tag] = true}}
function ns.ScanActionBars()
	local bars = { macros = {}, spells = {}, tags = {} }
	for slot = 1, MAX_ACTION_SLOTS do
		local actionType, id = GetActionInfo(slot)
		if actionType == "macro" then
			-- a tagged macro counts only by its tag: its name may be shared by another cut to the same 16 bytes
			local tag = ns.ActionMacroTag(slot)
			if tag then
				bars.tags[tag] = true
			else
				local name = ns.ActionMacroName(slot)
				if name then
					bars.macros[name] = true
				end
			end
		elseif actionType == "spell" and id then
			-- by name, not ID: the bar can hold any rank of a spell, and every rank has its own ID
			local name = C_Spell.GetSpellName(id)
			if name then
				bars.spells[name] = true
			end
		end
	end
	return bars
end

--[[
	The action slots that hold the WoW macro at index. A tagged macro is matched by its tag, as
	ns.ScanActionBars matches; an untagged one by the name GetActionText gives, or by the index where the slot
	gives one rather than the spell's.
]]
function ns.MacroBarSlots(index)
	local name, _, body = GetMacroInfo(index)
	local tag, slots = ns.BodyTag(body), {}
	for slot = 1, MAX_ACTION_SLOTS do
		local actionType, id, subType = GetActionInfo(slot)
		if actionType == "macro" then
			local matches
			if tag then
				matches = ns.ActionMacroTag(slot) == tag
			else
				matches = GetActionText(slot) == name or (subType ~= "spell" and id == index)
			end
			if matches then
				slots[#slots + 1] = slot
			end
		end
	end
	return slots
end

function ns.MacroBarCount(index)
	return #ns.MacroBarSlots(index)
end

--[[
	Whether a page macro is on the action bars, scanned by ns.ScanActionBars. A spell macro with no
	options on also counts when its plain spell is on a bar, and with ns.CountsSpellsOnBars() any spell
	macro does. A Duplicate or a rank counts only as its own macro. The Shoot macro's plain spell
	is any of the ranged attacks it stands for.
]]
function ns.IsOnActionBars(macro, bars)
	if bars.macros[ns.WowMacroName(macro)] or bars.tags[ns.MacroTag(macro)] then
		return true
	end
	-- a consumable is placed only as its macro: Feed Pet the spell on a bar is not the Feed Pet macro
	if macro.consumable then
		return false
	end
	local spell = bars.spells[macro.name] and macro.name
	for name in pairs(macro.rangedAttacks or NO_INDEXES) do
		spell = spell or bars.spells[name] and name
	end
	if macro.copy or macro.rank or not spell then
		return false
	end
	return ns.CountsSpellsOnBars() or macro.body == ns.TaggedBody(macro, ns.BareBody(spell))
end

--------------------------------------------------------------------------------
-- New Ranks onto Bars
--------------------------------------------------------------------------------

function ns.SwapsNewRanks()
	return ns.db.profile.swapNewRanks
end

function ns.SetSwapsNewRanks(on)
	ns.db.profile.swapNewRanks = on
end

-- The number in a spell's rank text ("Rank 6"), so any locale's wording compares; nil for a spell with no rank.
local function RankNumber(id)
	local subtext = C_Spell.GetSpellSubtext(id)
	return subtext and tonumber(subtext:match("%d+"))
end

-- Shared with the options panel's Example. oldRank is the first replaced slot's, when they differ.
function ns.BuildRankSwapLine(spells, slots, link, oldRank, newRank)
	if spells > 1 then
		return L["SPELLBOOK_RANK_SWAP_SPELLS"]:format(spells, slots)
	elseif slots == 1 then
		return L["SPELLBOOK_RANK_SWAP_ONE_BAR"]:format(link, oldRank, newRank)
	end
	return L["SPELLBOOK_RANK_SWAP_BARS"]:format(link, oldRank, newRank, slots)
end

local held = {} -- spells learned at a trainer that closed in combat, swapped once it ends
local heldUpdate = false -- Update Old Ranks on Your Bars, clicked in combat, run once it ends

-- Read-only, for Diagnostics' Macro Context.
function ns.HeldRankSwaps()
	return held
end

-- Read-only, for Diagnostics: whether Update Old Ranks on Your Bars was clicked in combat and waits for it to end.
function ns.OldRanksUpdateHeld()
	return heldUpdate
end

--[[
	learned is a set of spell IDs. The spell buttons (not macros) a swap would change: each slot holding a lower
	rank of one of them, with that spell's highest rank in learned and the slot's own rank; a higher rank already on
	a bar stays.
]]
local function SwapPlan(learned)
	local newest = {}
	for id in pairs(learned) do
		local name, rank = C_Spell.GetSpellName(id), RankNumber(id)
		if name and rank and (not newest[name] or rank > newest[name].rank) then
			newest[name] = { id = id, rank = rank }
		end
	end
	local plan = {}
	for slot = 1, MAX_ACTION_SLOTS do
		local actionType, id = GetActionInfo(slot)
		local new = actionType == "spell" and id and newest[C_Spell.GetSpellName(id) or ""]
		local oldRank = new and RankNumber(id)
		if oldRank and oldRank < new.rank then
			plan[#plan + 1] = { slot = slot, new = new, oldRank = oldRank }
		end
	end
	return plan
end

local function Swap(learned)
	local swapped, count, slots, first = {}, 0, 0, nil
	ClearCursor()
	for _, step in ipairs(SwapPlan(learned)) do
		local new = step.new
		C_Spell.PickupSpell(new.id)
		PlaceAction(step.slot)
		ClearCursor()
		slots = slots + 1
		if not swapped[new.id] then
			swapped[new.id] = true
			count = count + 1
			first = first or { id = new.id, oldRank = step.oldRank, newRank = new.rank }
		end
	end
	if slots > 0 then
		local link = ns.GetSpellLink(first.id) or C_Spell.GetSpellName(first.id)
		ns:PrintMessage(ns.BuildRankSwapLine(count, slots, link, first.oldRank, first.newRank))
	end
end

-- On a trainer's TRAINER_CLOSED (Trainer-Recording.lua), with what that visit taught; bars can't change in combat.
function ns.SwapNewRanksOnBars(learned)
	if not ns.SwapsNewRanks() then
		return
	end
	if InCombatLockdown() then
		for id in pairs(learned) do
			held[id] = true
		end
		return
	end
	Swap(learned)
end

--[[
	Every spell the spellbook lists, as a set of IDs. Its book lists each spell's highest known rank (unless Show
	All Spell Ranks is ticked, which adds the lower ones), so a swap from it places that rank.
]]
local function KnownSpells()
	local known = {}
	ns.ForEachClassSpell(function(_, _, id)
		if id then
			known[id] = true
		end
	end)
	return known
end

-- For the spellbook gear menu's Update Old Ranks on Your Bars: how many spell buttons hold a lower rank than known.
function ns.OldRankButtonCount()
	return #SwapPlan(KnownSpells())
end

-- Update Old Ranks on Your Bars: every spell button to its highest known rank, whatever Swap New Ranks is set to.
function ns.UpdateOldRanksOnBars()
	if InCombatLockdown() then
		heldUpdate = true
		return
	end
	Swap(KnownSpells())
end

-- From PLAYER_REGEN_ENABLED (Macro-Sync.lua).
function ns.SwapHeldRanks()
	if heldUpdate then
		heldUpdate = false
		held = {}
		Swap(KnownSpells())
		return
	end
	if next(held) and ns.SwapsNewRanks() then
		local learned = held
		held = {}
		Swap(learned)
	end
end
