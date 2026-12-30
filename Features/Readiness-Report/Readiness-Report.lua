local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor
local GroupHasClass = ns.GroupHasClass
local PartyHasClass = ns.PartyHasClass

--[[
    Readiness -- the Readiness Report. When a ready check starts, and when you
    enter a dungeon or raid, prints a private list of what still needs fixing.
    The mini-map menu's Print Readiness Report prints it on demand. Nothing is
    ever sent to group chat: every line is a print to the player alone.

    SILENCE IS THE DEFAULT OUTPUT of the automatic reports. A section with
    nothing wrong is not printed, and a report with no sections is not printed at
    all. That is the whole reason the report can afford to cover this much: a
    prepared player sees nothing, so the only reports anyone reads are the ones
    that need reading. Never add a line to them that fires when something is FINE.
    The all-clear prints only when the player asks, since silence would then read
    as a button that did nothing.

    Shape, one print per line, each dropped when empty:

        GtG // Readiness Report
        GtG // Missing Buffs : ... . Expiring Soon : ...
        GtG // Missing Items : ... . Damaged Gear : ...
        GtG // Character : ... . Non-combat Gear Equipped : ...

    Every line goes through ns.PrintMessage, so every line carries the brand --
    the same shape the Restock List's own reports print in, where a headline is
    followed by branded detail lines. A report is several prints rather than one
    message, and a chat window interleaves other add-ons between them, so a body
    line with no brand on it reads as coming from somewhere else.

    Each category answers to its own account-wide switch, all of them dead while
    the master switch is off; see Data/Default-Settings.lua for the defaults.

    Inside a PvP Arena the report drops its buff, expiring and missing-item
    clauses and keeps what the prep room can still fix; see
    ns.BuildReadinessLines.
]]

--------------------------------------------------------------------------------
-- Line Assembly
--------------------------------------------------------------------------------

-- Shared with the panel's Example (Readiness-Report-Example.lua), so both read the same.

--[[
    One "Label : a, b, c" clause. ns.ReadinessLine joins clauses with
    READINESS_CLAUSE_SEPARATOR, so a clause never carries its own trailing stop.
]]
function ns.ReadinessClause(label, values)
	if #values == 0 then
		return nil
	end
	return string.format(
		L["READINESS_CLAUSE_FORMAT"],
		GetColor("TITLE") .. label .. "|r",
		GetColor("TEXT") .. table.concat(values, L["LIST_SEPARATOR"]) .. "|r"
	)
end

--[[
    A report line from its clauses, or nil when every one of them was empty.

    A |r resets to the default, not the enclosing color, so each clause re-opens
    TEXT after its label instead of relying on ns.PrintMessage's wrapper.
]]
function ns.ReadinessLine(...)
	local clauses = {}
	for index = 1, select("#", ...) do
		local clause = select(index, ...)
		if clause then
			clauses[#clauses + 1] = clause
		end
	end
	if #clauses == 0 then
		return nil
	end
	return table.concat(clauses, GetColor("SEPARATOR") .. L["READINESS_CLAUSE_SEPARATOR"] .. "|r")
end

local Clause = ns.ReadinessClause
local Line = ns.ReadinessLine

--------------------------------------------------------------------------------
-- Which Lines Can Show
--------------------------------------------------------------------------------

--[[
    Whether the report asks about each of these at all, before it looks at the
    player's buffs or bags. Shared with the panel's Example, so the Example
    never shows a line the real report would keep quiet about.
]]
function ns.ReadinessAsksWellFed(_, reports)
	return reports.readinessWellFed and true or false
end

-- Only while some scroll type is ticked (scrollTypes), since those are the scrolls you'd read.
function ns.ReadinessAsksScrolls(settings, reports)
	if not reports.readinessScrolls then
		return false
	end
	for _, enabled in pairs(settings.scrollTypes or {}) do
		if enabled then
			return true
		end
	end
	return false
end

function ns.ReadinessAsksSoulstone(reports)
	return reports.readinessSoulstone and ns.isWarlock and ns.KnowsAny(ns.CONJURE_SPELLS.WarlockCreateSoulstone)
		or false
end

function ns.ReadinessAsksManaGem(reports)
	return reports.readinessManaGem and ns.isMage and ns.KnowsAny(ns.CONJURE_SPELLS.MageCreateManaGem) or false
end

--------------------------------------------------------------------------------
-- Missing Buffs
--------------------------------------------------------------------------------

--[[
    A buff with a macro behind it answers to TWO switches: the profile's
    macro switch saying the character uses the thing at all, and the
    account-wide report switch saying to mention it. Both must be on, because
    reporting a buff the character never applies would be noise whatever the
    report is set to. Flask, Well Fed, scrolls, weapon buffs and the group
    soulstone have no macro behind them (Buff Duty offers the food and the
    scrolls), so they answer to their report switch alone; scrolls keep to
    the scroll types ticked.
]]
local function BuildMissingBuffs(settings, reports)
	local missing = {}
	-- One walk of your buffs serves the Well Fed and scroll checks below.
	local snapshot = ns.GetPlayerBuffSnapshot()

	--[[
	    TBC and later, which is a maintainer decision rather than a data one: Era
	    and Forever have flasks and elixirs, but they are not what an Era raid
	    runs on, so the line would be wrong for most of the people it fired at.
	    The option hides itself on Era and Forever to match
	    (Options/Readiness-Report/Options-Readiness-Report.lua).
	]]
	if reports.readinessFlask and ns.EXPANSION >= 2 and not ns.HasFlaskOrElixirs() then
		missing[#missing + 1] = L["READINESS_FLASK"]
	end

	if ns.ReadinessAsksWellFed(settings, reports) and snapshot.wellFedExpiration == nil then
		missing[#missing + 1] = ns.GetWellFedName()
	end

	--[[
	    The same gate the macro uses, so the report can only ask for a buff the
	    add-on would actually apply -- never from a Hunter too low for the food
	    to exist, and never for a dead pet, which is a resurrection problem
	    rather than a feeding one.
	]]
	if reports.readinessPetWellFed and ns.ShouldTrackPetFood() and ns.GetPetFoodBuffExpiration() == nil then
		missing[#missing + 1] = string.format(L["READINESS_PET_FORMAT"], ns.GetWellFedName())
	end

	--[[
	    Coverage is settled from the aura snapshot, never from the scrolls in
	    the bags alone (ns.FindMissingScrolls): someone missing the buffs with
	    no scrolls to read would read as covered. A type counts as covered by
	    its own scroll buff or by a conflicting class buff or elixir; a weaker
	    one with a stronger scroll in the bags still asks.
	]]
	if ns.ReadinessAsksScrolls(settings, reports) then
		local uncovered = false
		for scrollType, enabled in pairs(settings.scrollTypes or {}) do
			if enabled then
				local entry = snapshot.scrolls[scrollType]
				if not (entry and (entry.expiration or entry.conflictAmount)) then
					uncovered = true
				end
			end
		end
		if uncovered or ns.FindMissingScrolls(ns.scannedItemCounts, snapshot) then
			missing[#missing + 1] = L["READINESS_SCROLLS"]
		end
	end

	--[[
	    The one entry that asks the GROUP rather than the player: is a stone up
	    on anyone. Only a Warlock who knows Create Soulstone sees it, because
	    only they can put one up, and only while the stones' cooldown lets them.
	    Anyone else would be reading a nag they cannot clear.
	]]
	if ns.ReadinessAsksSoulstone(reports) and not ns.GroupHasSoulstone() and not ns.SoulstonesOnCooldown() then
		missing[#missing + 1] = L["READINESS_SOULSTONE"]
	end

	--[[
	    Any temporary enchant counts -- a stone, an oil, a poison, a shaman
	    imbue -- without caring which. On WoW Forever, where an imbue sits
	    beside an oil or stone, a Rogue's hands and a Shaman's main hand want
	    one of each (ns.GetMissingWeaponBuffs counts them).

	    A SHAMAN IN THE PLAYER'S OWN PARTY SATISFIES THE MAIN HAND, and only the
	    main hand: that is the slot their totem answers for, and it reaches only
	    their party, so with one there the line stops being a thing the player
	    has to act on. The off hand asks the
	    same question with no such exemption. Not on WoW Forever, where
	    Windfury Totem is a group buff that leaves the weapon alone. Resolved
	    once for the pair rather than per slot, so the group walk runs at most
	    once per report.
	]]
	if reports.readinessMainHandBuff or reports.readinessOffHandBuff then
		local mainHandMissing, offHandMissing = ns.GetMissingWeaponBuffs()
		local totemCovers = not ns.WEAPON_ENCHANTS_STACK and PartyHasClass("SHAMAN")
		if reports.readinessMainHandBuff and mainHandMissing and not totemCovers then
			missing[#missing + 1] = MAINHANDSLOT
		end
		if reports.readinessOffHandBuff and offHandMissing then
			missing[#missing + 1] = SECONDARYHANDSLOT
		end
	end

	return missing
end

--[[
    Buffs about to lapse, named with whole minutes left. Under a minute reads as
    its own phrase rather than "0 min", which would look like a bug.
]]
local function BuildExpiring(reports)
	local expiring = {}

	if not reports.readinessExpiring then
		return expiring
	end

	local threshold = reports.readinessExpiringThreshold
	for _, entry in ipairs(ns.GetExpiringBuffs(threshold)) do
		if entry.remaining < 60 then
			expiring[#expiring + 1] = string.format(L["READINESS_TIME_EXPIRING"], entry.name)
		else
			expiring[#expiring + 1] =
				string.format(L["READINESS_TIME_MINUTES"], entry.name, math.floor(entry.remaining / 60))
		end
	end

	return expiring
end

--------------------------------------------------------------------------------
-- Missing Items
--------------------------------------------------------------------------------

--[[
    Reads the winners from the last ScanBags pass (ns.bestSelection) rather than
    rescanning: the scan re-runs on every bag change under its own throttle, so
    the result is already current. A nil id means nothing usable was found.

    ScanBags fills every category whether or not its macro is enabled -- the
    enabled check lives in the macro writer, not the scanner -- so these read
    real bag contents, and a player who turned a macro off still gets a truthful
    answer about what they are carrying. An item on either Ignore List counts as
    carried too (ns.scannedIgnoredTypes): the report never names something the
    player has in their bags.
]]
local function CarryingNone(typeName)
	local selection = ns.bestSelection
	local entry = selection and selection[typeName]
	return entry ~= nil and entry.id == nil and not ns.scannedIgnoredTypes[typeName]
end

--[[
    The Mana Gem category can be won by a rune once the player adds runes to
    that macro, and a rune is not the gem this line asks a Mage to conjure, while
    enough runes can push a held gem out of the ranked slots. So the line looks
    for any gem in the last scan's bag counts instead. Silent before the first
    scan, like every item line.
]]
local function CarryingNoManaGem()
	local selection = ns.bestSelection
	if not (selection and selection["Mana Gem"]) then
		return false
	end
	local counts = ns.scannedItemCounts
	for gemID in pairs(ns.MANA_GEMS) do
		if (counts[gemID] or 0) > 0 then
			return false
		end
	end
	return true
end

local function BuildMissingItems(reports)
	local missing = {}

	--[[
	    The Healthstone carries a Warlock gate on top of its switch: with no Warlock
	    present to ask, a missing stone is not something the player can act on.
	]]
	if reports.readinessHealthstone and CarryingNone("Healthstone") and GroupHasClass("WARLOCK") then
		missing[#missing + 1] = L["READINESS_HEALTHSTONE"]
	end

	-- A Mage who can conjure one: anyone else could only ever read "missing".
	if ns.ReadinessAsksManaGem(reports) and CarryingNoManaGem() then
		missing[#missing + 1] = L["READINESS_MANA_GEM"]
	end

	if reports.readinessHealingPotion and CarryingNone("Health Potion") then
		missing[#missing + 1] = L["READINESS_HEALING_POTION"]
	end

	if reports.readinessManaPotion and ns.PlayerUsesMana() and CarryingNone("Mana Potion") then
		missing[#missing + 1] = L["READINESS_MANA_POTION"]
	end

	if reports.readinessBandages and CarryingNone("Bandage") then
		missing[#missing + 1] = L["READINESS_BANDAGES"]
	end

	return missing
end

--------------------------------------------------------------------------------
-- Character
--------------------------------------------------------------------------------

local function BuildCharacter(reports, inArena)
	local entries = {}

	if reports.readinessSpec then
		local spec = ns.GetCurrentSpecializationLabel()
		if spec then
			entries[#entries + 1] = spec
		end
		local unspent = ns.GetUnspentTalentPoints()
		if unspent == 1 then
			entries[#entries + 1] = L["READINESS_UNSPENT_TALENTS_ONE"]
		elseif unspent then
			entries[#entries + 1] = string.format(L["READINESS_UNSPENT_TALENTS_MANY"], unspent)
		end
	end

	-- Arenas and battlegrounds flag everyone, so the warning would be one nobody can clear.
	if reports.readinessPvP and not inArena and select(2, IsInInstance()) ~= "pvp" and ns.IsPvPFlagged() then
		entries[#entries + 1] = L["READINESS_PVP_ON"]
	end

	return entries
end

--------------------------------------------------------------------------------
-- Readiness Report
--------------------------------------------------------------------------------

--[[
    The report's body lines, or nil when there is nothing to say.

    Split from the printing so Diagnostic Tools can render the same answer on
    demand, without waiting for a ready check. That is the only way to tell the
    report's two silences apart -- "you are ready" and "it never ran" look
    identical in a chat window, which is exactly how long a silent failure can
    hide.

    Deliberately ignores the master switch: this answers what the report WOULD
    say, and the caller decides whether it is allowed to say it.

    inArena applies the arena rule. Arenas block potions, buff food and
    scrolls, and flag every player for PvP. The Missing Buffs, Expiring Soon
    and Missing Items clauses and the PvP entry drop there; damaged gear, the
    spec and unspent points, and non-combat gear stay, because the prep room
    can still fix them.
]]
function ns.BuildReadinessLines(inArena)
	local reports = ns.db and ns.db.global
	local settings = ns.db and ns.db.profile
	if not (reports and settings) then
		return nil
	end

	local buffsLine
	local missingItems = {}
	if not inArena then
		buffsLine = Line(
			Clause(L["READINESS_MISSING_BUFFS"], BuildMissingBuffs(settings, reports)),
			Clause(L["READINESS_EXPIRING"], BuildExpiring(reports))
		)
		missingItems = BuildMissingItems(reports)
	end

	local damaged = reports.readinessDurability and ns.GetDamagedGear(reports.readinessDurabilityThreshold) or {}
	local itemsLine =
		Line(Clause(L["READINESS_MISSING_ITEMS"], missingItems), Clause(L["READINESS_DAMAGED_GEAR"], damaged))

	local questionable = reports.readinessQuestionableGear and ns.GetQuestionableEquipment() or {}
	local characterLine = Line(
		Clause(L["READINESS_CHARACTER"], BuildCharacter(reports, inArena)),
		Clause(L["READINESS_QUESTIONABLE_GEAR"], questionable)
	)

	--[[
	    Nothing wrong, nothing said. nil rather than an empty table, so a caller
	    cannot accidentally print a header over no lines. The all-clear is
	    PrintReport's, for a report the player asked for; see the note at the
	    top of this file.
	]]
	if not (buffsLine or itemsLine or characterLine) then
		return nil
	end

	--[[
	    Appended one at a time, never gathered with ipairs over a literal holding
	    all three: any of them can be nil, and ipairs stops dead at the first
	    hole -- so a report whose Buffs line was empty would return the Items and
	    Character lines as an EMPTY list, print its header, and say nothing under
	    it. The guard above already guarantees at least one survives.
	]]
	local lines = {}
	if buffsLine then
		lines[#lines + 1] = buffsLine
	end
	if itemsLine then
		lines[#lines + 1] = itemsLine
	end
	if characterLine then
		lines[#lines + 1] = characterLine
	end
	return lines
end

--[[
    Called on READY_CHECK and once per dungeon or raid entry
    (ns.OnReadinessEnteringWorld), both from this file's own event module
    below, and with asked from the mini-map menu (ns.PrintReadinessReport).
    Owns the master switch, the gate that decides whether the report is
    allowed to speak at all, and hands ns.BuildReadinessLines the live arena
    test; what it would say is that function's business.

    There is no group test: every group-dependent entry already gates on the
    relevant class being present.

    While the client restricts aura data (Forever, typically a ready check
    fired mid-pull), every aura field comes back secret and comparing one
    errors, so the report stays silent and the next ready check reports.

    A report the player asked for always answers: with nothing to fix it says
    so, and while auras are secret it says why it can't check them.
]]
local function PrintReport(asked)
	local reports = ns.db and ns.db.global
	if not (reports and reports.readinessReportEnabled) then
		return
	end

	local lines, answer
	if ns.AreAurasSecret() then
		answer = L["READINESS_AURAS_HIDDEN"]
	else
		lines = ns.BuildReadinessLines(select(2, IsInInstance()) == "arena")
		answer = L["READINESS_ALL_CLEAR"]
	end
	if not lines then
		if not asked then
			return
		end
		lines = { answer }
	end

	ns:PrintMessage(L["READINESS_TITLE"])
	for _, line in ipairs(lines) do
		ns:PrintMessage(line)
	end
end

-- The mini-map menu's Print Readiness Report (Features/Minimap-Menu.lua).
function ns.PrintReadinessReport()
	PrintReport(true)
end

function ns.OnReadyCheck()
	PrintReport()
end

--[[
    Walking into a dungeon or raid prints the report once for that entry: the
    instance is remembered until you leave it, so a loading screen inside it
    (a portal) doesn't print it again, and neither does a reload there. A
    released ghost loads outside but hasn't left, so running back in doesn't
    print it again either. It waits ENTRY_DELAY seconds after the loading screen
    so auras and bags have been read, and prints only if you're still in that
    instance.
]]
local ENTRY_DELAY = 3
local enteredInstance -- the instance this entry's report was for, until you leave it

-- Read-only, for Diagnostics: the dungeon or raid this entry's report was for, nil once you leave it alive.
function ns.ReadinessEnteredInstance()
	return enteredInstance
end

local function CurrentInstance()
	local inInstance, instanceType = IsInInstance()
	if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then
		return nil
	end
	local _, _, _, _, _, _, _, instanceID = GetInstanceInfo()
	return instanceID
end

function ns.OnReadinessEnteringWorld(_, isReloadingUi)
	local instance = CurrentInstance()
	if instance == enteredInstance or (not instance and UnitIsDeadOrGhost("player")) then
		return
	end
	enteredInstance = instance
	if not instance or isReloadingUi then
		return
	end
	C_Timer.After(ENTRY_DELAY, function()
		if CurrentInstance() == instance then
			PrintReport()
		end
	end)
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

--[[
    The report's own event module, so it hears READY_CHECK and
    PLAYER_ENTERING_WORLD only while its switch is on and whether or not the
    Macros feature is. Nothing here waits
    for combat to end: a ready check routinely fires with the raid already
    pulling, and the report only reads auras and the last bag scan before
    printing, so it touches nothing protected.
]]
local MODULE = "ReadinessReport"

-- Called at login and by the report's switch (Options/Options-Feature-Switches.lua).
function ns.SyncReadinessReportEvents()
	local reports = ns.db and ns.db.global
	local enabled = reports and reports.readinessReportEnabled and true or false
	ns.SetModuleEvent(MODULE, "READY_CHECK", enabled)
	ns.SetModuleEvent(MODULE, "PLAYER_ENTERING_WORLD", enabled)
end

ns.RegisterEventModule(MODULE, function(event, ...)
	if event == "PLAYER_LOGIN" then
		ns.SyncReadinessReportEvents()
	elseif event == "READY_CHECK" then
		ns.OnReadyCheck()
	elseif event == "PLAYER_ENTERING_WORLD" then
		ns.OnReadinessEnteringWorld(...)
	end
end)

ns.SetModuleEvent(MODULE, "PLAYER_LOGIN", true)
