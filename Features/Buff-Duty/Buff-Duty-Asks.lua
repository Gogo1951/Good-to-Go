local _, ns = ...
local Data = ns.Data
local L = ns.L

--[[
    One Blessing at most, the first your settings want. Your own class's
    buffs are yours to cast, so they're never asked for, nor is a buff its
    caster keeps for one player at a time (noAsk: Fear Ward, Earth Shield).

    Manners: no ask while either of you is in combat, or while they're AFK
    or DND, and each player is asked for each buff at most once every
    ASK_COOLDOWN; the icon shows the wait as a cooldown swipe. Nothing is
    printed: the whisper itself shows in your chat.
]]

local BuffDuty = ns.BuffDuty
-- a secret answer on WoW Forever counts as no, rather than erroring when tested
local Yes = ns.IsPlainYes

-- How long a player waits before they can be asked for the same buff again.
local ASK_COOLDOWN = 300
BuffDuty.ASK_TARGET_COOLDOWN = ASK_COOLDOWN

local asked = {} -- "<GUID>:<buff key>" -> GetTime() of the ask

--------------------------------------------------------------------------------
-- Cooldown
--------------------------------------------------------------------------------

local function AskKey(guid, key)
	return guid .. ":" .. key
end

function BuffDuty.AskedAt(guid, key)
	local at = asked[AskKey(guid, key)]
	if at and GetTime() - at < ASK_COOLDOWN then
		return at
	end
	return nil
end

-- Whether an ask icon's buff can be asked for now. The Buff Key passes over one that can't.
function BuffDuty.CanAskTarget(spec)
	local ask = spec and spec.ask
	return ask ~= nil and not InCombatLockdown() and not BuffDuty.AskedAt(ask.guid, spec.askKey)
end

--------------------------------------------------------------------------------
-- Which Buffs
--------------------------------------------------------------------------------

local function Approachable(unit)
	return not Yes(UnitAffectingCombat(unit))
		and not Yes(UnitAffectingCombat("player"))
		and not Yes(UnitIsAFK(unit))
		and not (UnitIsDND and Yes(UnitIsDND(unit)))
end

-- Whether a player of `level` has learned the buff's lowest rank (BuffDuty.BuildLookup sorts them); an unknown level (UnitLevel's -1) may have.
local function LevelAllows(entry, level)
	local lowest = entry.ranks[1]
	if not lowest or not ns.IsPlain(level) or not level or level <= 0 then
		return true
	end
	return level >= lowest.level
end

-- Their highest rank learned by their level (the top one at an unknown level) that you're not too low for.
local function BestRank(entry, level)
	local known = ns.IsPlain(level) and level and level > 0
	local ranks = {}
	for index = #entry.ranks, 1, -1 do
		local rank = entry.ranks[index]
		if not known or level >= rank.level then
			ranks[#ranks + 1] = rank
		end
	end
	return BuffDuty.RankFor({ ranks = ranks }, UnitLevel("player"))
end

-- nil when there is no rank, or its amount isn't known.
local function BestAmount(entry, level)
	local rank = BestRank(entry, level)
	return rank and rank.amount
end

-- The level a group or Greater version is learned at; nil when the game gives 0 or nothing, so it's judged by time left.
local function LearnedLevel(id)
	local level = C_Spell.GetSpellLevelLearned(id)
	if ns.IsPlain(level) and type(level) == "number" and level > 0 then
		return level
	end
end

-- So a version on you stronger than the rank they'd give counts as had: the game refuses to cast over it.
local function VersionLevels(entry)
	local levels = {}
	for id in pairs(entry.auraIds) do
		levels[id] = entry.rankLevels[id] or LearnedLevel(id)
	end
	return levels
end

-- Asked after ReadAuras("player"): a rival buff you carry that's at least as strong leaves them nothing to give.
local function Outranked(entry, level)
	local rival = entry.row.rivals and BuffDuty.RivalStrength(entry.row.rivals)
	if not rival then
		return false
	end
	local best = BestAmount(entry, level)
	return best ~= nil and rival >= best
end

--[[
    Shaped like a castable buff for Wants and Has, its one rank the one
    they'd give. A buff you're too low for in every rank is left out: it can't
    land on you, and as a Blessing it would take the one ask from another that can.
]]
local function Candidates(class, level)
	local audience = ns.db.global.buffWindow.audience
	local candidates = {}
	for _, entry in ipairs(BuffDuty.entries) do
		local row = entry.row
		local who = audience[entry.key]
		if
			row.class == class
			and not row.noAsk
			and who
			and who ~= Data.BUFF_AUDIENCE.OFF
			and LevelAllows(entry, level)
		then
			local rank = BestRank(entry, level)
			if rank then
				candidates[#candidates + 1] = {
					entry = entry,
					buff = {
						key = entry.key,
						audience = who,
						auraIds = entry.auraIds,
						rankLevels = VersionLevels(entry),
						ranks = { rank },
						manaOnly = row.manaOnly,
						noCasters = row.noCasters,
						yieldsToImp = row.yieldsToImp,
					},
				}
			end
		end
	end
	return candidates
end

--[[
    The Target section's ask row for your target, or nil when there is
    nothing to ask them for. `class` and `short` are theirs. Asked while
    BuildSections runs, which sets the Refresh Under time Has reads.
]]
function BuffDuty.TargetAskRow(class, short)
	local db = ns.db.global.buffWindow
	if not db.askTarget or not class then
		return nil
	end
	local _, playerClass = UnitClass("player")
	if class == playerClass or not Approachable("target") then
		return nil
	end
	local guid = UnitGUID("target")
	local fullName = GetUnitName("target", true)
	if not (ns.IsPlain(guid) and guid and ns.IsPlain(fullName) and fullName) then
		return nil
	end
	local level = UnitLevel("target")
	local candidates = Candidates(class, level)
	if not candidates[1] then
		return nil
	end

	-- What they carry first: a talent buff is only theirs to give once it's on them.
	BuffDuty.ReadAuras("target")
	for _, candidate in ipairs(candidates) do
		candidate.carried = BuffDuty.Carries(candidate.buff)
	end

	BuffDuty.ReadAuras("player")
	-- Refresh Under 50% is for your target's buffs: yours count by the window's refresh time.
	local fraction = BuffDuty.refreshFraction
	BuffDuty.refreshFraction = nil
	-- You're in your own group, so your role counts as it does there, not as an outsider's.
	local judgingOutsiders = BuffDuty.judgingOutsiders
	BuffDuty.judgingOutsiders = nil
	local role = BuffDuty.RoleOf("player", playerClass)
	BuffDuty.judgingOutsiders = judgingOutsiders
	-- Shared by the row's icons: a click on any one asks for all of them.
	local ask = { guid = guid, name = fullName, short = short, specs = {} }
	local picked = {} -- exclusive family -> true once one of it is on the row
	for _, candidate in ipairs(candidates) do
		local entry, buff = candidate.entry, candidate.buff
		local family = entry.row.exclusive
		if
			(candidate.carried or not entry.row.talent)
			and not (family and picked[family])
			and BuffDuty.Wants(buff, playerClass, role)
		then
			local has, expires, duration = BuffDuty.Has(buff, "player")
			if not has and not Outranked(entry, level) then
				if family then
					picked[family] = true
				end
				-- The top rank (the ids are sorted lowest first), for the icon, its tooltip and the whisper's link.
				local spellId = entry.ids[#entry.ids]
				ask.specs[#ask.specs + 1] = BuffDuty.WithTimeLeft({
					ask = ask,
					askKey = buff.key,
					buffKey = buff.key,
					spellId = spellId,
					spellName = C_Spell.GetSpellName(spellId),
					column = #ask.specs + 1,
					unit = "target",
					targetName = short,
				}, expires, duration)
			end
		end
	end
	BuffDuty.refreshFraction = fraction
	if not ask.specs[1] then
		return nil
	end
	local label = L["BUFF_DUTY_ASK_TARGET_ROW"]:format(
		(ns.GetClassColor(class) or ns.GetColor("TEXT")) .. BuffDuty.FirstName(short) .. "|r"
	)
	-- A grid of its own: its columns are their class's buffs, not the ones you cast.
	return { label = label, icons = ask.specs, grid = "ask" }
end

--------------------------------------------------------------------------------
-- Asking
--------------------------------------------------------------------------------

--[[
    An ask icon's click and the Buff Key: one whisper naming every buff on
    the row not asked for in the last ASK_COOLDOWN, in the player's own
    words (the Buff Duty panel's composer) or the chosen language's default.
    Linked buffs that won't fit the chat ceiling go by name instead. An
    emptied whisper sends nothing. Only while they're still your target,
    out of combat. Returns whether it sent.
]]
function ns.AskTargetForBuffs(spec)
	local ask = spec and spec.ask
	if not ask or InCombatLockdown() then
		return false
	end
	local guid = UnitGUID("target")
	if not ns.IsPlain(guid) or guid ~= ask.guid then
		return false
	end
	local links, names, keys = {}, {}, {}
	for _, icon in ipairs(ask.specs) do
		if not BuffDuty.AskedAt(ask.guid, icon.askKey) then
			names[#names + 1] = icon.spellName or ""
			links[#links + 1] = ns.GetSpellLink(icon.spellId) or names[#names]
			keys[#keys + 1] = icon.askKey
		end
	end
	if not keys[1] then
		return false
	end
	local template = ns.GetMessageText("buffAskTarget")
	local message = ns:BuildBuffAskTargetWhisper(template, ask.short, links)
		or ns:BuildBuffAskTargetWhisper(template, ask.short, names)
	if not message then
		return false
	end
	local now = GetTime()
	for _, key in ipairs(keys) do
		asked[AskKey(ask.guid, key)] = now
	end
	ns:QueueAutomatedWhisper(ask.name, message)
	-- The wait shows at once as each icon's cooldown swipe.
	ns.UpdateBuffDutyCooldowns()
	return true
end
