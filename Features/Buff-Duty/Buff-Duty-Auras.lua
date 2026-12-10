local _, ns = ...

local BuffDuty = ns.BuffDuty
local buffs = BuffDuty.buffs
local selfBuffs = BuffDuty.selfBuffs
local exclusiveIds = BuffDuty.exclusiveIds
local RankFor = BuffDuty.RankFor

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

--[[
    Each unit's buffs as last read, keyed by GUID so an aura change reported on
    any of a player's tokens marks the one record. A record is read again only
    once its GUID is marked dirty, a MarkAllAurasDirty has passed since its
    read, or its unit has died, revived or changed connection, so a raid's aura
    traffic re-reads only the members it touched.
]]
local auraCache = {}
local dirtyGUIDs = {}
local generation = 0

local function NewRecord()
	return { expires = {}, durations = {}, strengths = {}, firsts = {}, mine = {} }
end

-- Read fresh every time: a unit whose GUID can't be read has no record to keep.
local uncachedRecord = NewRecord()

-- The record ReadAuras last selected, which Has reads.
local auraExpires, auraDurations, auraStrengths, auraFirsts, auraMine =
	uncachedRecord.expires,
	uncachedRecord.durations,
	uncachedRecord.strengths,
	uncachedRecord.firsts,
	uncachedRecord.mine

--[[
    Whether the record ReadAuras last selected skipped an aura it couldn't
    read (a secret spell id on WoW Forever). Its buffs can't be told apart,
    so a missing one there may only be one we can't see.
]]
local auraUnreadable = false

--[[
    Spell id -> the strength your own cast of it landed with, learned from
    every aura of yours ReadAuras sees, on anyone. Talents raise it (Improved
    Mark of the Wild), so it is only known once you have cast that rank this
    session; until then Has falls back to comparing ranks.
]]
local myStrengths = {}

--[[
    Spell id -> the full duration your own cast of it landed with, learned the
    same way. Kept across talent changes: they change strength, not time.
]]
local myDurations = {}

-- Talents and new ranks change what your casts land with, so it is learned again.
function BuffDuty.ForgetMyStrengths()
	wipe(myStrengths)
end

--[[
    GUID -> buff key -> { aura id -> expiration time }: the versions of a buff
    the game refused to cast over ("A more powerful spell is already active").
    Classic Era and TBC Anniversary give no strength for another caster's buff,
    so a stronger talented one only shows itself this way. Has counts the
    buff as had while that same version, by its expiration time, is still on
    them; a refresh or a new one is looked at afresh.
]]
local bounced = {}

-- The GUID whose record ReadAuras last selected, nil for an uncached one.
local auraGUID

--[[
    How strong an aura is: the sum of its effect values (`points`), the armor,
    stats or attack power it gives, talents included. Every version of a buff
    -- its ranks, its group and Greater versions -- shares one effect layout,
    so the sums compare across them. Nil when the client gives no values, or
    only zeros, or keeps them secret.
]]
local function AuraStrength(points)
	if not ns.IsPlain(points) or type(points) ~= "table" then
		return nil
	end
	local total = 0
	for _, value in ipairs(points) do
		if not ns.IsPlain(value) or type(value) ~= "number" then
			return nil
		end
		total = total + value
	end
	return total > 0 and total or nil
end

-- The first effect's amount alone, where a rival's level shows (armor, on a Mark of the Wild layout).
local function FirstPoints(points)
	if not ns.IsPlain(points) or type(points) ~= "table" then
		return nil
	end
	local value = points[1]
	if ns.IsPlain(value) and type(value) == "number" and value > 0 then
		return value
	end
	return nil
end

--[[
    Every record goes stale, to be read again on its next use; nothing is dropped,
    so the bounces a stronger buff caused are still known after a loading screen
    or a spell change. BuffDuty.PruneAuraCache keeps both tables to the players
    the window still looks at.
]]
function BuffDuty.MarkAllAurasDirty()
	wipe(dirtyGUIDs)
	generation = generation + 1
end

--[[
    Drops the records of players the window no longer looks at: anyone outside
    your group, your target, and their pets. One dropped by mistake is only read
    again, so this keeps the cache bounded without marking anyone stale.
]]
function BuffDuty.PruneAuraCache()
	local keep = {}
	local function Keep(unit)
		local guid = unit and UnitGUID(unit)
		if ns.IsPlain(guid) and guid then
			keep[guid] = true
		end
	end
	Keep("pet")
	Keep("target")
	Keep("targetpet")
	for _, member in ipairs(BuffDuty.GroupMembers()) do
		Keep(member.unit)
		Keep(BuffDuty.PetUnitOf(member.unit))
	end
	for guid in pairs(auraCache) do
		if not keep[guid] then
			auraCache[guid] = nil
			dirtyGUIDs[guid] = nil
		end
	end
	for guid in pairs(bounced) do
		if not keep[guid] then
			bounced[guid] = nil
		end
	end
	BuffDuty.PrunePetHolds(keep)
	BuffDuty.PruneNPCCycles(keep)
end

function BuffDuty.MarkAurasDirty(unit)
	local guid = UnitGUID(unit)
	if ns.IsPlain(guid) and guid then
		dirtyGUIDs[guid] = true
	else
		BuffDuty.MarkAllAurasDirty()
	end
end

-- A death, revive or dropped connection may reach the window with no aura event, so each one re-reads.
function BuffDuty.ReadAuras(unit)
	local guid = UnitGUID(unit)
	local record = uncachedRecord
	auraGUID = nil
	if ns.IsPlain(guid) and guid then
		auraGUID = guid
		local dead = UnitIsDeadOrGhost(unit) and true or false
		local connected = UnitIsConnected(unit) and true or false
		record = auraCache[guid]
		if
			record
			and record.generation == generation
			and not dirtyGUIDs[guid]
			and record.dead == dead
			and record.connected == connected
		then
			auraExpires, auraDurations, auraStrengths, auraFirsts, auraMine =
				record.expires, record.durations, record.strengths, record.firsts, record.mine
			auraUnreadable = record.unreadable or false
			return
		end
		record = record or NewRecord()
		record.generation = generation
		record.dead = dead
		record.connected = connected
		auraCache[guid] = record
		dirtyGUIDs[guid] = nil
	end

	auraExpires, auraDurations, auraStrengths, auraFirsts, auraMine =
		record.expires, record.durations, record.strengths, record.firsts, record.mine
	wipe(auraExpires)
	wipe(auraDurations)
	wipe(auraStrengths)
	wipe(auraFirsts)
	wipe(auraMine)
	record.unreadable = false
	auraUnreadable = false
	for i = 1, 40 do
		local data = C_UnitAuras.GetBuffDataByIndex(unit, i, "HELPFUL")
		if not data then
			return
		end
		if not ns.IsPlain(data.spellId) then
			record.unreadable = true
			auraUnreadable = true
		elseif data.spellId then
			local expires, duration = data.expirationTime, data.duration
			auraExpires[data.spellId] = ns.IsPlain(expires) and expires or 0
			auraDurations[data.spellId] = ns.IsPlain(duration) and duration or 0
			local strength = AuraStrength(data.points)
			auraStrengths[data.spellId] = strength
			auraFirsts[data.spellId] = FirstPoints(data.points)
			local source = data.sourceUnit
			if ns.IsPlain(source) and source == "player" then
				auraMine[data.spellId] = true
				myStrengths[data.spellId] = strength or myStrengths[data.spellId]
				if auraDurations[data.spellId] > 0 then
					myDurations[data.spellId] = auraDurations[data.spellId]
				end
			end
		end
	end
end

-- Asked after ReadAuras(unit): whether every aura on the unit could be read.
function BuffDuty.AurasReadable()
	return not auraUnreadable
end

function BuffDuty.MyDuration(buff)
	local longest
	for id in pairs(buff.auraIds) do
		local duration = myDurations[id]
		if duration and (not longest or duration > longest) then
			longest = duration
		end
	end
	return longest
end

--[[
    Asked after ReadAuras(unit) for the same unit. A buff about to run out --
    under the player's "Refresh Under" time -- counts as missing, so it
    can be topped up before it drops. A buff with no timer never runs out, and
    one whose whole duration is no longer than that time only counts once it is
    gone: otherwise a 10-minute Thorns under a 10-minute setting would read as
    missing the moment it landed, and never stop.

    Strength comes first, once both sides are known: the version on them
    against what your cast of the rank you'd use landed with (myStrengths). A
    stronger one -- another caster's talents, or a rank you don't have -- counts
    as had however little is left, since the game refuses to cast over it ("A
    more powerful spell is already active"). A weaker one counts as missing
    however much is left, so your talented version replaces it. An equal one
    goes by time, as above. A stronger version or rival counts as had
    however little is left: the game refuses to cast over it.

    Thorns counts as had while an Imp is out: its Fire Shield takes Thorns'
    place, shown or not. While BuffDuty.refreshFraction is set (your target,
    with Refresh Under 50% on), a buff counts as had until it's down to that
    share of its time.

    With either side unknown, ranks decide instead. A single-target rank lower
    than the one you would cast on `unit` -- the highest you know that their
    level can take -- counts as missing, so a stranger's Rank 2 Arcane
    Intellect doesn't hide your Rank 5, and a higher one counts as had however
    little is left. Group and Greater versions go by time: they aren't ranked
    against the single ones.

    A version the game already refused to cast over (BuffDuty.NoteBounce)
    counts as had, by either rule, for as long as it stays on them. A refusal
    with no known version on them was caused by a buff this data doesn't list,
    so the buff counts as had until one of the buffs they carried then ends or
    is refreshed.

    An exclusive buff (a blessing) also counts as had when the unit carries
    ANOTHER of yours from the same family, even one running low: you can only
    have one on them, so casting this one would replace yours rather than add
    to it. With none of yours on them, every one you turned on is offered.

    When it counts as missing because a version is running low, the second and
    third returns are that version's expiration time and full duration, which
    the window draws as the time left on the icon.
]]
local function Has(buff, unit)
	if buff.yieldsToImp and BuffDuty.ImpOut() then
		return true
	end
	local now = GetTime()
	-- A self buff carries its own time; every other buff uses the window's.
	local threshold = buff.refreshSeconds or BuffDuty.refreshSeconds
	local best = RankFor(buff, unit and UnitLevel(unit))
	if best and best.amount and buff.rivals then
		local rival = BuffDuty.RivalStrength(buff.rivals)
		if rival and rival >= best.amount then
			return true
		end
	end
	local mine = (best and myStrengths[best.id]) or (buff.groupId and myStrengths[buff.groupId])
	local bounce = auraGUID and bounced[auraGUID] and bounced[auraGUID][buff.key]
	if bounce and bounce.others then
		local unchanged = true
		for id, expires in pairs(bounce.others) do
			if auraExpires[id] ~= expires then
				unchanged = false
				break
			end
		end
		if unchanged then
			return true
		end
	end
	local versions = bounce and bounce.versions
	local lowExpires, lowDuration
	for id in pairs(buff.auraIds) do
		local expires = auraExpires[id]
		if expires then
			if versions and versions[id] == expires then
				return true
			end
			local level = buff.rankLevels[id]
			local strength = auraStrengths[id]
			local counts
			if mine and strength then
				if strength > mine then
					return true
				end
				counts = strength == mine
			elseif best and level and level > best.level then
				return true
			else
				counts = not (best and level and level < best.level)
			end
			if counts then
				local fraction = BuffDuty.refreshFraction
				if fraction then
					if expires == 0 or expires - now >= auraDurations[id] * fraction then
						return true
					end
				elseif expires == 0 or auraDurations[id] <= threshold or expires - now >= threshold then
					return true
				end
				if not lowExpires or expires > lowExpires then
					lowExpires, lowDuration = expires, auraDurations[id]
				end
			end
		end
	end
	if buff.exclusive then
		for id in pairs(exclusiveIds[buff.exclusive]) do
			if auraMine[id] and not buff.auraIds[id] then
				return true
			end
		end
	end
	return false, lowExpires, lowDuration
end
BuffDuty.Has = Has

--[[
    Asked after ReadAuras(unit): the strongest rival carried. A campfire perk
    grows with the campfire's level under the one spell id, so the aura's own
    first effect is read, measured as the buff's ranks are measured (the sum
    of every effect isn't: the Lute's attributes and resistances would count).
    The data's amount, the spell's base, stands in when the game hides it.
]]
function BuffDuty.RivalStrength(rivals)
	local strongest
	for id, listed in pairs(rivals or {}) do
		local amount = auraFirsts[id] or listed
		if auraExpires[id] and (not strongest or amount > strongest) then
			strongest = amount
		end
	end
	return strongest
end

--[[
    Asked after ReadAuras(unit), like Has: whether the unit carries any
    version of the buff at all, however little is left or whoever cast it.
]]
function BuffDuty.Carries(buff)
	for id in pairs(buff.auraIds) do
		if auraExpires[id] then
			return true
		end
	end
	return false
end

--[[
    The game refused a cast of the buff with this key on `unit`: record every
    version of it they carry now, so Has leaves them alone until it changes.
    With no version of it on them, the stronger buff is one this data doesn't
    list, so every buff they carry is recorded instead. Read straight off the
    unit rather than the cache, which may be older.
]]
function BuffDuty.NoteBounce(unit, buffKey)
	if ns.AreAurasSecret() then
		return
	end
	local guid = UnitGUID(unit)
	if not ns.IsPlain(guid) or not guid then
		return
	end
	-- A group buff turned off for others is still offered to you, from Self Buffs.
	for _, list in ipairs({ buffs, selfBuffs }) do
		for _, buff in ipairs(list) do
			if buff.key == buffKey then
				local seen, others = {}, {}
				for i = 1, 40 do
					local data = C_UnitAuras.GetBuffDataByIndex(unit, i, "HELPFUL")
					if not data then
						break
					end
					local id, expires = data.spellId, data.expirationTime
					if ns.IsPlain(id) and id then
						-- Kept as ReadAuras keeps it, so Has compares like with like.
						expires = ns.IsPlain(expires) and expires or 0
						others[id] = expires
						if buff.auraIds[id] then
							seen[id] = expires
						end
					end
				end
				local record
				if next(seen) then
					record = { versions = seen }
				elseif next(others) then
					record = { others = others }
				end
				if record then
					bounced[guid] = bounced[guid] or {}
					bounced[guid][buffKey] = record
					dirtyGUIDs[guid] = true
				end
				return
			end
		end
	end
end
