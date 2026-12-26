local _, ns = ...
local Data = ns.Data

local BuffDuty = ns.BuffDuty
local RankFor = BuffDuty.RankFor

--------------------------------------------------------------------------------
-- Unit Reads
--------------------------------------------------------------------------------

-- Skip Offline Players off lets a player who isn't connected through.
function BuffDuty.CanBuff(unit)
	return UnitExists(unit)
		and UnitIsPlayer(unit)
		and (UnitIsConnected(unit) or not ns.db.global.buffWindow.skipOffline)
		and not UnitIsDeadOrGhost(unit)
end

local heldMembers

--[[
    Your group as { unit, subgroup, isPlayer }: the raid by roster order, or you
    and your party. isPlayer marks your own entry; a raid token the client won't
    compare plainly counts as someone else. In a raid, a group switched off under
    Raid Groups is left out; you are always kept. Read only; see
    HoldGroupMembers.
]]
function BuffDuty.GroupMembers()
	if heldMembers then
		return heldMembers
	end
	local members = {}
	if IsInRaid() then
		local raidGroups = ns.db.global.buffWindow.raidGroups
		for i = 1, GetNumGroupMembers() do
			local _, _, subgroup = GetRaidRosterInfo(i)
			if subgroup then
				local unit = "raid" .. i
				local isPlayer = UnitIsUnit(unit, "player")
				isPlayer = ns.IsPlain(isPlayer) and isPlayer or false
				if isPlayer or raidGroups[subgroup] ~= false then
					members[#members + 1] = { unit = unit, subgroup = subgroup, isPlayer = isPlayer }
				end
			end
		end
	else
		members[1] = { unit = "player", subgroup = 1, isPlayer = true }
		for i = 1, 4 do
			if UnitExists("party" .. i) then
				members[#members + 1] = { unit = "party" .. i, subgroup = 1 }
			end
		end
	end
	return members
end

--[[
    While held, BuffDuty.GroupMembers hands every caller one reading of the
    roster, so a redraw, whose sections each walk the group, reads it once.
    Held only around one redraw, inside a single frame, where the roster
    can't change.
]]
function BuffDuty.HoldGroupMembers(hold)
	heldMembers = nil
	if hold then
		heldMembers = BuffDuty.GroupMembers()
	end
end

--[[
    Whether a Count as Tanks entry (a class token, or Data.TANK_WHEN_PET)
    applies right now; SOLO is the Solo group context. Someone outside your
    group is judged as when you're solo, so your own group doesn't change what
    they're offered.
]]
local function CountsAsTank(key)
	local when = key and ns.db.global.buffWindow.tankWhen[key]
	local solo = BuffDuty.judgingOutsiders or ns.GetGroupContext() == "solo"
	return when == Data.TANK_WHEN.ALWAYS or (when == Data.TANK_WHEN.SOLO and solo)
end
BuffDuty.CountsAsTank = CountsAsTank

--[[
    The role a player is buffed as, for a buff offered to Tanks or Healers: the
    raid's Main Tank mark, then the role assigned in the group finder (damage
    included, so an assigned role always beats a ticked box). For you alone,
    with no role assigned, the roles ticked in the group finder's own listing (Era's solo
    Tank / Healer / DPS boxes, which never assign a role), the first ticked of
    Tank, then Healer -- a tank's buffs matter most. Anyone with none of these -- a
    low-level player who can't pick a role yet, a group that never set one, or
    a stranger (`unit` nil when out of sight) -- counts as a tank when the
    player's Count as Tanks setting says their `class` does right now, and
    otherwise as damage. An actual role always wins over the class setting.
    In a raid only the Main Tank mark makes a tank: a Tank role or box there is
    one a player ticked for themselves in the group finder, not the raid's
    call. The mark is asked for exactly -- without that, GetPartyAssignment
    also says yes to anyone whose role is Tank. A client without one of the
    group calls answers nil from its accessor, so it simply skips to the next.
]]
function BuffDuty.RoleOf(unit, class)
	if unit then
		if ns.GetPartyAssignment("MAINTANK", unit, true) then
			return "TANK"
		end
		local inRaid = IsInRaid()
		local role = ns.UnitGroupRolesAssigned(unit)
		if ns.IsPlain(role) and ((role == "TANK" and not inRaid) or role == "HEALER" or role == "DAMAGER") then
			return role
		end
		if ns.IsPlainTrue(UnitIsUnit(unit, "player")) then
			local _, tank, healer = ns.GetLFGRoles()
			if tank and not inRaid then
				return "TANK"
			elseif healer then
				return "HEALER"
			end
		end
	end
	if CountsAsTank(class) then
		return "TANK"
	end
	return "DAMAGER"
end

function BuffDuty.Wants(buff, class, role)
	if buff.manaOnly and Data.NO_MANA_CLASSES[class] then
		return false
	end
	if buff.noCasters and Data.CASTER_CLASSES[class] then
		return false
	end
	if buff.audience == Data.BUFF_AUDIENCE.TANK then
		return role == "TANK"
	elseif buff.audience == Data.BUFF_AUDIENCE.HEALER then
		return role == "HEALER"
	end
	return true
end

--[[
    Duration of a HELPFUL aura on `unit` for `spellId`, or nil when absent. A live
    buff can legitimately report 0 (no timer), so callers must nil-check the result,
    not test it for truthiness. 40 is the aura cap the client exposes.
]]
local function GetBuffDuration(unit, spellId)
	for i = 1, 40 do
		local data = C_UnitAuras.GetBuffDataByIndex(unit, i, "HELPFUL")
		if not data then
			return nil
		end
		if ns.IsPlain(data.spellId) and data.spellId == spellId then
			return data.duration or 0
		end
	end
	return nil
end

--[[
    A pet in Phase Shift (a warlock's imp) can't be targeted, so no buff
    reaches it until it phases back in, however close it stands. Secret auras
    on WoW Forever read as not shifted. Each unit's answer is kept for the
    frame it was read in: the range ticker asks once per icon, and one pet can
    have several.
]]
local phaseShifted, phaseShiftedAt = {}, nil

local function IsPhaseShifted(unit)
	local spellId = ns.GAME_IDS.PHASE_SHIFT_SPELL_ID
	if not spellId or ns.AreAurasSecret() then
		return false
	end
	local isPlayer = UnitIsPlayer(unit)
	if not ns.IsPlain(isPlayer) or isPlayer then
		return false
	end
	local now = GetTime()
	if phaseShiftedAt ~= now then
		wipe(phaseShifted)
		phaseShiftedAt = now
	end
	if phaseShifted[unit] == nil then
		phaseShifted[unit] = GetBuffDuration(unit, spellId) ~= nil
	end
	return phaseShifted[unit]
end
BuffDuty.IsPhaseShifted = IsPhaseShifted

--------------------------------------------------------------------------------
-- PvP Flags
--------------------------------------------------------------------------------

local function FlaggedName(unit)
	if not unit or not UnitExists(unit) then
		return nil
	end
	local isSelf = UnitIsUnit(unit, "player")
	if not ns.IsPlain(isSelf) or isSelf then
		return nil
	end
	local flagged = UnitIsPVP(unit)
	if not ns.IsPlain(flagged) or not flagged then
		return nil
	end
	-- In class color, as every player's name in a printed line.
	local name = GetUnitName(unit, false)
	if not ns.IsPlain(name) then
		return nil
	end
	local _, class = UnitClass(unit)
	return ns.ClassColoredName(name, class)
end

--[[
    Buffing a PvP-flagged player flags you too. While you aren't flagged, the
    name of a flagged player a cast would reach: who it's aimed at; for a
    group buff anyone in that party, since it lands on all of them; and for a
    self-buff that reaches your party (Battle Shout), anyone in yours. Nil
    when you're flagged already, the Buff PvP-Flagged Players setting is on,
    or the cast reaches no one flagged. A stranger buffed by name with no unit
    token (a favor out of sight) can't be asked.
]]
function BuffDuty.PvPFlaggedTarget(spec)
	if not spec or spec.ask or ns.db.global.buffWindow.buffPvPFlagged then
		return nil
	end
	local mine = UnitIsPVP("player")
	if not ns.IsPlain(mine) or mine then
		return nil
	end
	local subgroup = spec.isGroup and spec.subgroup
	if spec.party then
		for _, member in ipairs(BuffDuty.GroupMembers()) do
			if member.isPlayer then
				subgroup = member.subgroup
			end
		end
	end
	if subgroup then
		for _, member in ipairs(BuffDuty.GroupMembers()) do
			if member.subgroup == subgroup and not member.isPlayer then
				local name = FlaggedName(member.unit)
				if name then
					return name
				end
			end
		end
	end
	return FlaggedName(spec.unit)
end

--[[
    Is `unit` close enough to take `spellName`? A phase-shifted pet never is.
    Otherwise the spell's own range check first; when it has no answer, a unit
    out of sight (UnitIsVisible) reads as out of range, and one in sight takes
    UnitInRange's group-wide ~40 yards, which only knows about group members.
    A unit we can't ask about reads as in range, and so does any secret answer
    (WoW Forever's for a stranger): the fade is a hint, and a wrong "out of
    range" would hide a buff the player could have cast.
]]
function ns.IsBuffInRange(unit, spellName)
	if not unit or not ns.CanCompareUnitTokens(unit, "player") then
		return true
	end
	local isPlayer = UnitIsUnit(unit, "player")
	if not ns.IsPlain(isPlayer) or isPlayer then
		return true
	end
	if IsPhaseShifted(unit) then
		return false
	end
	if spellName then
		local inRange = C_Spell.IsSpellInRange(spellName, unit)
		if ns.IsPlain(inRange) and inRange ~= nil then
			return inRange and true or false
		end
	end
	local visible = UnitIsVisible(unit)
	if not ns.IsPlain(visible) then
		return true
	end
	if not visible then
		return false
	end
	local inRange, checked = UnitInRange(unit)
	if ns.IsPlain(checked) and ns.IsPlain(inRange) and checked then
		return inRange and true or false
	end
	return true
end

--------------------------------------------------------------------------------
-- Labels
--------------------------------------------------------------------------------

-- Cut from the 64-pixel sheet in pixels, as the |T escape wants: left, right, top, bottom.
local ROLE_ICON_SHEET = "Interface/LFGFrame/UI-LFG-ICON-PORTRAITROLES"
local ROLE_ICON_COORDS = {
	TANK = "0:19:22:41",
	HEALER = "20:39:1:20",
	DAMAGER = "20:39:22:41",
}

local function RoleIcon(role)
	return ("|T%s:%d:%d:0:0:64:64:%s|t "):format(
		ROLE_ICON_SHEET,
		Data.BUFF_DUTY_LABEL_ICON_SIZE,
		Data.BUFF_DUTY_LABEL_ICON_SIZE,
		ROLE_ICON_COORDS[role]
	)
end

--[[
    The name a row shows: the first name only. WoW Forever names players
    "First Last" with no realm, so this drops a realm and then everything after
    the first space; a realm client's short name has no space and comes through
    whole. A secret name is passed through untouched.
]]
function BuffDuty.FirstName(name)
	if type(name) ~= "string" or not ns.IsPlain(name) then
		return name
	end
	local short = Ambiguate(name, "short")
	return short:match("^[^ ]+") or short
end

--[[
    A player's row label: role icon, then the first name in its class color --
    the color already says the class, so the icon says the role. `unit` is nil
    for a stranger out of sight, who is shown as damage.
]]
function BuffDuty.PlayerLabel(name, class, unit)
	return RoleIcon(BuffDuty.RoleOf(unit, class))
		.. (ns.GetClassColor(class) or ns.GetColor("TEXT"))
		.. BuffDuty.FirstName(name)
		.. "|r"
end

--------------------------------------------------------------------------------
-- Icons
--------------------------------------------------------------------------------

--[[
    /targetexact finds a nearby player by name with no unit token, and a miss
    leaves the old target in place. Clearing first means a miss leaves nothing
    targeted, so [help] stops the cast instead of falling through to whoever
    you had targeted or to yourself. Leaving the found player targeted is
    deliberate: it is how the window sees the buff land and drops the icon.
]]
local function TargetMacro(name, castText)
	return "/cleartarget\n/targetexact " .. name .. "\n/cast [help] " .. castText
end

--[[
    One single-target icon, sized to the target: `unit` is who it is for (nil
    when out of sight), `castUnit` the token the button casts at. Without a
    castUnit the button targets `fullName` by macro instead. The button casts
    the chosen rank by its rank text, "Power Word: Fortitude(Rank 2)": a bare
    name casts your highest rank and fails on anyone too low for it, and a
    spell ID did nothing at all on Classic Era. Nil when the target is too low
    for any rank, or Shadowform shuts the spell out (BuffDuty.ShutOut).
]]
local function SingleIcon(buff, unit, castUnit, targetName, fullName, favorGUID)
	if BuffDuty.ShutOut(buff) then
		return nil
	end
	local rank = RankFor(buff, unit and UnitLevel(unit))
	if not rank then
		return nil
	end
	return {
		spellId = rank.id,
		column = buff.column,
		spellName = rank.name,
		castSpell = rank.castText,
		unit = castUnit,
		targetName = targetName,
		macrotext = not castUnit and TargetMacro(fullName, rank.castText) or nil,
		favorGUID = favorGUID,
		buffKey = buff.key,
	}
end
BuffDuty.SingleIcon = SingleIcon

--[[
    Stamps an icon with the version running low that Has reported, so the
    window draws how much of it is left; an icon for a buff that is gone
    entirely carries none and draws whole. Returns the icon.
]]
function BuffDuty.WithTimeLeft(icon, expires, duration)
	if icon and expires and duration and duration > 0 then
		icon.buffExpires, icon.buffDuration = expires, duration
	end
	return icon
end
