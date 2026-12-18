local _, ns = ...

--[[
    Buff-Duty-Key-Picker -- which icon the Buff Key casts next: every icon it
    could cast, in order (Candidates), weighed for readiness, cooldowns, mana
    and reach, and the first that will go off (BuffDuty.PickBuffKeySpec).
    Buff-Duty-Keys.lua owns the button that casts it and the memory of what a
    press just cast, which it lends this file as BuffDuty.BuffKeySkipped.
]]

local BuffDuty = ns.BuffDuty

local GetItemCooldown = C_Container.GetItemCooldown
local IsSpellUsable = C_Spell.IsSpellUsable
local GetSpellPowerCost = C_Spell.GetSpellPowerCost

-- Looked up at call time: Buff-Duty-Keys.lua loads after this file.
local function Skipped(spec, now)
	return BuffDuty.BuffKeySkipped(spec, now)
end

local function Deferred(spec)
	return BuffDuty.BuffKeyDeferred(spec)
end

--------------------------------------------------------------------------------
-- Readiness
--------------------------------------------------------------------------------

local function OnlyGlobalCooldown(spellId)
	if not GetSpellBaseCooldown then
		return false
	end
	local cooldown, globalCooldown = GetSpellBaseCooldown(spellId)
	if not (ns.IsPlain(cooldown) and ns.IsPlain(globalCooldown)) then
		return false
	end
	return cooldown == 0 and (globalCooldown or 0) > 0
end

local globalCooldownReference

--[[
    The spell whose cooldown is the global one: ns.GLOBAL_COOLDOWN_SPELL_ID
    where this client's data folder carries it (the clients with spell 61304).
    Classic Era, Season of Discovery and TBC have no such spell, so there it is
    the first of the player's own Buff Duty spells, buffs and self buffs, that
    the global cooldown holds up and nothing else does. nil when the player
    knows none.
]]
local function GlobalCooldownSpell()
	local fixed = ns.GLOBAL_COOLDOWN_SPELL_ID
	if fixed and C_Spell.DoesSpellExist(fixed) then
		return fixed
	end
	if globalCooldownReference and ns.IsPlayerSpell(globalCooldownReference) then
		return globalCooldownReference
	end
	globalCooldownReference = nil
	local _, playerClass = UnitClass("player")
	for _, rows in ipairs({ ns.BUFF_DUTY_SPELLS, ns.BUFF_DUTY_SELF_SPELLS }) do
		for _, row in ipairs(rows) do
			if row.class == playerClass then
				for _, rank in ipairs(row.single or row.ranks or {}) do
					local spellId = rank[1]
					if ns.IsPlayerSpell(spellId) and OnlyGlobalCooldown(spellId) then
						globalCooldownReference = spellId
						return spellId
					end
				end
			end
		end
	end
	return nil
end

-- When the running global cooldown ends, or 0 when none is running or the client won't say. Buff-Duty-Rage.lua reads it too.
function BuffDuty.GlobalCooldownEnd()
	local spellId = GlobalCooldownSpell()
	local info = spellId and C_Spell.GetSpellCooldown(spellId)
	local start, duration = info and info.startTime, info and info.duration
	if not (ns.IsPlain(start) and ns.IsPlain(duration) and start and duration and duration > 0) then
		return 0
	end
	return start + duration
end

--[[
    A spell or item on the global cooldown reports it as a short cooldown of its
    own, so a real cooldown is one that runs past the global one's end. Haste
    shortens the global cooldown, so it is read, never assumed.
]]
local function OnCooldown(start, duration)
	if not (ns.IsPlain(start) and ns.IsPlain(duration) and start and duration and duration > 0) then
		return false
	end
	local ends = start + duration
	return ends > GetTime() and ends > BuffDuty.GlobalCooldownEnd()
end

--[[
    "cooldown" for a spell or item that can't go off for a while yet (a used
    Soulstone, Fear Ward), "unusable" for one the client refuses for any
    reason but mana (no reagent, no Soul Shard), otherwise "ready". Short on
    mana still counts as ready: the cast's own error says so.
]]
local function Readiness(spec)
	if spec.itemId then
		if OnCooldown(GetItemCooldown(spec.itemId)) then
			return "cooldown"
		end
		return "ready"
	end
	local info = C_Spell.GetSpellCooldown(spec.spellId)
	if info and OnCooldown(info.startTime, info.duration) then
		return "cooldown"
	end
	local usable, noMana = IsSpellUsable(spec.spellId)
	if ns.IsPlain(usable) and ns.IsPlain(noMana) and not usable and not noMana then
		return "unusable"
	end
	return "ready"
end

--[[
    Whether a spell has a cooldown of its own beyond the global one (Fear
    Ward), ready or not. The key is for buffs you can cast again and again,
    so one with a cooldown is left to its icon. An item's cooldown is the
    item's, not its spell's, so an item says so itself (a Soulstone's
    hasCooldown). A cooldown no longer than the spell's own global cooldown
    (Shadowform's 1.5 seconds on WoW Forever, by a player's report, issue
    119) holds nothing up past the next cast, so it doesn't count; Readiness
    still waits it out.
]]
local function HasCooldown(spec)
	if spec.itemId then
		return spec.hasCooldown or false
	end
	if not spec.spellId or not GetSpellBaseCooldown then
		return false
	end
	local milliseconds, globalMilliseconds = GetSpellBaseCooldown(spec.spellId)
	if not (ns.IsPlain(milliseconds) and milliseconds) then
		return false
	end
	if not (ns.IsPlain(globalMilliseconds) and globalMilliseconds) then
		globalMilliseconds = 0
	end
	return milliseconds > globalMilliseconds
end

local function ManaCost(spellId)
	local costs = spellId and GetSpellPowerCost(spellId)
	if type(costs) ~= "table" then
		return nil
	end
	for _, cost in ipairs(costs) do
		if ns.IsPlain(cost.type) and cost.type == Enum.PowerType.Mana and ns.IsPlain(cost.cost) then
			return cost.cost
		end
	end
	return nil
end

--------------------------------------------------------------------------------
-- Candidates
--------------------------------------------------------------------------------

--[[
    Your target, if they're a friendly dead player you can bring back -- in
    your group or not, even with the Target list off.
    BuffDuty.ResurrectionIcon says who can take one.
]]
local function ResurrectionSpec()
	if not UnitExists("target") or not ns.IsPlainYes(UnitIsFriend("player", "target")) then
		return nil
	end
	return BuffDuty.ResurrectionIcon("target", "target", GetUnitName("target", false) or "")
end

local function TargetSubgroup()
	if not UnitExists("target") then
		return nil
	end
	for _, member in ipairs(BuffDuty.GroupMembers()) do
		if ns.IsPlainYes(UnitIsUnit(member.unit, "target")) then
			return member.subgroup
		end
	end
	return nil
end

--[[
    The group buffs worth casting on a party, and the buff columns they
    cover. For each buff it is missing: the members who'd take it, less any
    just given the single version. Range doesn't thin them out: a group buff
    waits for its whole party (Reachable), so it is weighed against buffing
    all of them one at a time. The group version goes out
    when it costs less mana than their single casts together, or when one of
    them is too low for any single rank you know; a client that names no
    costs counts the group version as cheaper once it reaches two. Otherwise,
    or with no reagent for it, the members keep their single icons. A group
    version with no single one to fall back on is always kept, so the key
    can say who it waits on. A group buff a press just cast covers its
    column until the aura shows, so its members aren't given singles over
    it. Pets take singles all the same: the group versions are cast to be
    sure of the players.

    The window asks too, with no `now` (BuffDuty.AddGroupSections): in a
    raid it shows only the casts chosen here, so it skips the press memory
    and weighs only mana and reagents.
]]
local function GroupChoices(section, now)
	local chosen, covered = {}, {}
	for _, group in ipairs(section.icons) do
		-- A folded raid group's header also holds single casts (Buff-Duty-Groups.lua's FoldedIcons): nothing to weigh.
		if group.isGroup then
			local singles = {}
			for _, row in ipairs(section.rows) do
				if not row.pet then
					for _, spec in ipairs(row.icons) do
						if spec.column == group.column and spec.unit then
							singles[spec.unit] = spec
						end
					end
				end
			end
			if now and Skipped(group, now) then
				covered[group.column] = true
			else
				local reach, singleCost, groupOnly = 0, 0, false
				for _, unit in ipairs(group.members) do
					local single = singles[unit]
					if not (single and now and Skipped(single, now)) then
						reach = reach + 1
						if single then
							local cost = ManaCost(single.spellId)
							singleCost = singleCost and cost and singleCost + cost or nil
						else
							groupOnly = true
						end
					end
				end
				local groupCost = ManaCost(group.spellId)
				local cheaper
				if groupOnly then
					cheaper = true
				elseif singleCost and groupCost then
					cheaper = groupCost < singleCost
				else
					cheaper = reach >= 2
				end
				if not next(singles) or (reach > 0 and cheaper and Readiness(group) ~= "unusable") then
					chosen[#chosen + 1] = group
					covered[group.column] = true
				end
			end
		end
	end
	return chosen, covered
end

BuffDuty.GroupChoices = GroupChoices

--[[
    Every icon the key could cast, in the order it should:
      1. Resurrections: your dead target, then your group's dead.
      2. Asking your target for their buffs (a whisper, so it costs no cast,
         and goes out with the same press's cast: PickNext).
      3. Your own casts: the buffs you can give your target, Return the
         Favor, then each party -- your target's first -- with its group
         buffs (GroupChoices) and then its members' single ones, less those
         a group buff covers, then your self-buffs. Shadowform and the
         druid forms come last of all (castLast).
      4. Scrolls.
      5. Weapon buffs: main hand's row, then off hand's, best first.
      6. Elixirs, then Other Buffs (Winterfall Firewater).
      7. Buff food for Well Fed.
      8. A targeted friendly NPC.
    A category whose Use with Cast Next Buff is off (BuffDuty.RowOnKey;
    Flasks or Elixirs and Other Buffs start off) gives none of its icons,
    which stay a click on the window.
]]
local function Candidates(sections, now)
	local list, added = {}, {}
	-- Consumables and weapon buffs are each added in their own place below, never with the casts.
	local function Add(spec, allowItem)
		if
			spec
			and (allowItem or not (spec.weapon or spec.selfItem))
			and not added[spec]
			and not (spec.dutyRow and not BuffDuty.RowOnKey(spec.dutyRow))
		then
			added[spec] = true
			list[#list + 1] = spec
		end
	end
	local function AddRows(section)
		for _, row in ipairs(section.rows) do
			for _, spec in ipairs(row.icons) do
				Add(spec)
			end
		end
	end
	local function Each(kind, handler)
		for _, section in ipairs(sections) do
			if section.kind == kind then
				handler(section)
			end
		end
	end
	-- Every icon in your own sections (Self-Buffs, Well Fed, Weapon Buffs, Scrolls, Flasks or Elixirs, Other Buffs).
	local function EachSelfIcon(test)
		Each("self", function(section)
			for _, spec in ipairs(section.icons) do
				if test(spec) then
					Add(spec, true)
				end
			end
			for _, row in ipairs(section.rows) do
				for _, spec in ipairs(row.icons) do
					if test(spec) then
						Add(spec, true)
					end
				end
			end
		end)
	end

	-- 1. Resurrections before anything else: your dead target, then your group's dead.
	Add(ResurrectionSpec())
	Each("party", function(section)
		for _, row in ipairs(section.rows) do
			for _, spec in ipairs(row.icons) do
				if spec.isResurrection then
					Add(spec)
				end
			end
		end
	end)

	-- 2. Asking your target for their buffs (Buff-Duty-Asks.lua): a whisper, sent with the press's cast.
	Each("target", function(section)
		for _, row in ipairs(section.rows) do
			for _, spec in ipairs(row.icons) do
				if spec.ask then
					Add(spec)
				end
			end
		end
	end)

	--[[
	    3. Your own casts, your target first. A targeted player's icons leave
	    once their buffs land, so the key then moves on. Return the Favor comes
	    after them: its macro clears your target to find the stranger by name.
	]]
	Each("target", function(section)
		for _, row in ipairs(section.rows) do
			if not row.npc then
				for _, spec in ipairs(row.icons) do
					Add(spec)
				end
			end
		end
	end)
	Each("favor", AddRows)

	-- Party buffs before your self-buffs: they cost more and reach more people, and a self-buff is cheap to put back after a drink.
	local function AddParty(section)
		local chosen, covered = GroupChoices(section, now)
		for _, spec in ipairs(chosen) do
			Add(spec)
		end
		-- A folded raid group's counted single casts (Thorns) sit on its header.
		for _, spec in ipairs(section.icons) do
			if not spec.isGroup then
				Add(spec)
			end
		end
		for _, row in ipairs(section.rows) do
			for _, spec in ipairs(row.icons) do
				if row.pet or not covered[spec.column] then
					Add(spec)
				end
			end
		end
	end
	local targetSubgroup = TargetSubgroup()
	Each("party", function(section)
		if section.subgroup == targetSubgroup then
			AddParty(section)
		end
	end)
	Each("party", function(section)
		if section.subgroup ~= targetSubgroup then
			AddParty(section)
		end
	end)

	-- Self-Buffs: every type's icons together, in the order the buffs were built (their columns), not line by line.
	Each("self", function(section)
		for _, spec in ipairs(section.icons) do
			if not spec.castLast then
				Add(spec)
			end
		end
		local typed = {}
		for _, row in ipairs(section.rows) do
			if row.selfType then
				for _, spec in ipairs(row.icons) do
					if not spec.castLast then
						typed[#typed + 1] = spec
					end
				end
			end
		end
		table.sort(typed, function(a, b)
			return a.column < b.column
		end)
		for _, spec in ipairs(typed) do
			Add(spec)
		end
	end)

	-- Shadowform shuts out Holy spells, so it goes up once the rest are out.
	EachSelfIcon(function(spec)
		return spec.castLast
	end)

	-- 4. Scrolls, in the window's order.
	EachSelfIcon(function(spec)
		return spec.scroll
	end)

	--[[
	    5. Weapon buffs: each hand's row, its best icon first. The game's
	    "replace your enchant?" question is answered for the key as for a
	    click (Buff-Duty-Keys.lua).
	]]
	Each("self", function(section)
		for _, row in ipairs(section.rows) do
			for _, spec in ipairs(row.icons) do
				if spec.weapon then
					Add(spec, true)
				end
			end
		end
	end)

	-- 6. Elixirs, then Other Buffs, each while its category is on the key.
	EachSelfIcon(function(spec)
		return spec.dutyRow == "elixirs"
	end)
	EachSelfIcon(function(spec)
		return spec.dutyRow == "other"
	end)

	--[[
	    7. Well Fed after the casts: eating sits you down, and the next cast
	    would stand you back up. Its icon leaves while you eat, so another
	    press doesn't take a second bite.
	]]
	EachSelfIcon(function(spec)
		return spec.wellFed
	end)

	--[[
	    8. A targeted NPC's row cycles forever (BuffDuty.NPCRow), so it waits
	    until the very end: any sooner, it would keep the key from ever
	    reaching what comes after it.
	]]
	Each("target", function(section)
		for _, row in ipairs(section.rows) do
			if row.npc then
				for _, spec in ipairs(row.icons) do
					Add(spec)
				end
			end
		end
	end)
	return list
end

--[[
    The key's order, for the window: Buff-Duty-Frame.lua lines up the icons on
    Self-Buffs, Target and Return the Favor in it, the next cast leftmost. No
    `now`, as the window's own GroupChoices call, so no press memory.
]]
function BuffDuty.CastOrder(sections)
	return Candidates(sections)
end

--------------------------------------------------------------------------------
-- Picking
--------------------------------------------------------------------------------

--[[
    Pally Power's test for a member a group buff would miss: out of sight,
    yet neither AFK nor offline (an offline member never gets this far:
    BuffDuty.CanBuff leaves them off the list). One the client won't say
    about doesn't hold anything up.
]]
local function OutOfSight(unit)
	local visible, afk = UnitIsVisible(unit), UnitIsAFK(unit)
	return ns.IsPlain(visible) and ns.IsPlain(afk) and not visible and not afk or false
end

--[[
    Whether the cast can reach anyone it's for, and if not, the name of
    someone it's waiting on. A group buff waits, as Pally Power's Greater
    Blessings do, until every member missing it is in sight -- it reaches
    the whole party, so going out early would leave whoever's away to be
    buffed again by hand -- and then needs one of them in range to cast it
    on.
]]
local function Reachable(spec)
	if spec.members then
		for _, unit in ipairs(spec.members) do
			if OutOfSight(unit) then
				return false, GetUnitName(unit, false)
			end
		end
		for _, unit in ipairs(spec.members) do
			if ns.IsBuffInRange(unit, spec.spellName) then
				return true
			end
		end
		return false, GetUnitName(spec.members[1], false)
	end
	if ns.IsBuffSpecInRange(spec) then
		return true
	end
	return false, spec.targetName
end

--[[
    The first candidate that is ready and in reach. With none, the first one
    the client refuses, so its own error ("Missing reagent") says why the key
    did nothing; failing that, nil and whoever the list is waiting on. A cast
    that would flag you for PvP (BuffDuty.PvPFlaggedTarget) is passed over,
    and the flagged player's name comes back third. Fourth, the ask icon
    whose whisper goes out with the same press, if one can be asked, so one
    press both whispers and casts. Fifth, true when food was passed over
    because the player is moving. A buff with a cooldown of its own
    (HasCooldown) is never a candidate, ready or not.
]]
local function PickNext()
	local db = ns.db and ns.db.global.buffWindow
	if not BuffDuty.isSetUp or not db or not db.enabled or ns.AreAurasSecret() then
		return nil
	end
	if not BuffDuty.ShowsHere() then
		return nil
	end
	if UnitIsDeadOrGhost("player") then
		return nil
	end

	local now = GetTime()
	-- A target a cast just failed on for line of sight or range goes to the end of the queue.
	local candidates, later = {}, {}
	for _, spec in ipairs(Candidates(BuffDuty.BuildSections(), now)) do
		if not spec.ask and Deferred(spec) then
			later[#later + 1] = spec
		else
			candidates[#candidates + 1] = spec
		end
	end
	for _, spec in ipairs(later) do
		candidates[#candidates + 1] = spec
	end
	local refused, waitingOn, flagged, askSpec, movingFood
	for _, spec in ipairs(candidates) do
		local flaggedName = not spec.ask and BuffDuty.PvPFlaggedTarget(spec)
		--[[
		    An ask (Buff-Duty-Asks.lua) is a whisper, not a cast: no range,
		    mana or cooldown of yours to wait on, only that player's own wait
		    since they were last asked for it. It rides along with the press's
		    cast, so one press both asks and buffs.
		]]
		if spec.ask then
			if not askSpec and BuffDuty.CanAskTarget(spec) then
				askSpec = spec
			end
		elseif flaggedName then
			-- Passed over so it can't hold up the rest; the press names them if nothing else is left.
			flagged = flagged or flaggedName
		elseif spec.wellFed and ns.isPlayerMoving then
			-- Eaten on the move, the food is spent for nothing; the casts still go.
			movingFood = true
		elseif not Skipped(spec, now) and not HasCooldown(spec) then
			local readiness = Readiness(spec)
			if readiness ~= "cooldown" then
				local inReach, waiting = Reachable(spec)
				if not inReach then
					waitingOn = waitingOn or waiting
				elseif readiness == "ready" then
					return spec, nil, nil, askSpec
				else
					refused = refused or spec
				end
			end
		end
	end
	return refused, waitingOn, flagged, askSpec, movingFood
end

BuffDuty.PickBuffKeySpec = PickNext
