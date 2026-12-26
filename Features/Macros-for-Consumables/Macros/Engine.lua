local _, ns = ...
local MACRO_CONFIG = ns.MACRO_CONFIG

--[[
    Engine -- the shared macro-writing machinery. Owns the update loop that
    drives one registered definition per macro, and the switch setter that
    rebuilds them. Beside it: the definition protocol and registry
    (Definitions.lua), target and group signatures (Signatures.lua), conjure
    rank resolution (Smart-Spell.lua), macro create/edit/delete (Writer.lua),
    and the standard-body, conjure-block and state-key builders with the
    macro-length trim (Body-Builder.lua).

    The macro-callback globals (GtGFire, GtGTip,
    GtGTipIf, GtGNoItem, GtGReplace, GtGMoving) and the state they share live in
    Features/Macros-for-Consumables/Macros/Runtime.lua, which loads immediately after this file.
    Body-Builder.lua writes the `/run GtG...` lines into macro bodies
    at update time, long after load, so the later load order is safe --
    nothing calls those globals while the files are being read.
]]

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

local currentMacroState = {}

-- The last pass's scan, so a start or stop of movement rewrites without one.
local lastBest

--------------------------------------------------------------------------------
-- Macro Enablement
--------------------------------------------------------------------------------

--[[
    Which macros the account wants. Account-wide to match the macros themselves,
    which live in the shared General tab (see ns.TryCreateMacro in Writer.lua), so
    a character switch never adds or removes a macro -- it only rewrites the
    shared bodies to that character's best items.
]]
function ns.IsMacroEnabled(typeName)
	local enabled = ns.db and ns.db.global.enabledMacros
	if not enabled then
		return true
	end
	return enabled[typeName] ~= false
end

local function DeleteMacroIfExists(macroName, typeName)
	ns.DeleteMacroByName(macroName)
	currentMacroState[typeName] = nil
end

--------------------------------------------------------------------------------
-- Macro Writing
--------------------------------------------------------------------------------

-- The state key is recorded only when the write landed, or a full tab would block every retry.
local function WriteMacro(macroName, body, stateKey, typeName)
	if ns.WriteMacroBody(macroName, body) then
		currentMacroState[typeName] = stateKey
	else
		currentMacroState[typeName] = nil
	end
end

--------------------------------------------------------------------------------
-- Macro Update Loop
--------------------------------------------------------------------------------

--[[
    One-time OnHide hook on the Blizzard Macro UI. MacroFrame saves its edit box
    back over the selected macro when the selection changes and when it hides,
    so a Consumable Macros macro the user had selected may just have been reverted to
    the text from when the frame opened. The state keys can't see that -- they
    track what WE last wrote, and after a revert they match a body that is no
    longer there -- so drop them all and rebuild from scratch.

    The frame is load-on-demand, so this can only run once Blizzard_MacroUI has
    loaded. UpdateMacros calls it on EVERY pass rather than only from the
    frame-is-shown deferral below: installed from that branch alone, the hook
    arms only when an update happens to land while the frame is open, and a
    short visit that requests no update never arms it at all -- leaving exactly
    the stale-macro case this hook exists to close.

    One gap survives by design: a first open-and-close with no macro update in
    between still misses the hook, because the frame does not exist until the
    open and nothing runs before the close.
]]
local macroUIHooked = false

local function EnsureMacroUIHook()
	if macroUIHooked or not MacroFrame then
		return
	end
	macroUIHooked = true
	MacroFrame:HookScript("OnHide", function()
		ns.ResetMacroState()
		ns.RequestUpdate()
	end)
end

-- A body eats or drinks a stillOnly pick: its own, or another type's out of combat.
local function UsesStillOnlyPick(definition)
	if definition.stillOnly then
		return true
	end
	local source = definition.outOfCombatTypeName and ns.MacroDefinitionByType(definition.outOfCombatTypeName)
	return source and source.stillOnly or false
end

local function WriteStandardMacro(definition, best, forced)
	local typeName = definition.typeName
	local config = MACRO_CONFIG[typeName]
	local bestEntry = best[typeName]
	local itemID = bestEntry and bestEntry.id

	-- Definition hook: swap the scanned item (Food's pet-buff override).
	if definition.modifyItem then
		itemID = definition.modifyItem(itemID)
	end

	--[[
	    Definition hook: the Cannibalize line, for a body that uses the
	    scanned pick (or has none). A swapped item, Food's pet-buff
	    override, feeds the pet, so it gets no line.
	]]
	local corpseCast
	if definition.corpseSpell and itemID == (bestEntry and bestEntry.id) then
		corpseCast = definition.corpseSpell(bestEntry)
	end

	-- Definition hook: a spell a press out of combat casts instead (Bandage's Rapid Regeneration), same rule.
	local leadCast
	if definition.leadSpell and itemID == (bestEntry and bestEntry.id) then
		leadCast = definition.leadSpell(bestEntry)
	end

	-- Definition hook: a spell a press in combat casts instead (Food's Rapid Regeneration), same rule.
	local combatCast
	if definition.combatSpell and itemID == (bestEntry and bestEntry.id) then
		combatCast = definition.combatSpell(bestEntry)
	end

	--[[
	    Ranked /use list for multi-use types; topIDs[1] is itemID
	    itself, so the list only adds fallback lines below it.
	]]
	local useIDs
	if itemID and ns.MULTI_USE_MACRO_TYPES[typeName] and bestEntry.topIDs and #bestEntry.topIDs > 0 then
		useIDs = bestEntry.topIDs
	end

	--[[
	    Definition hook: ranked ids appended below the main block
	    (Health Potion's healthstone stacking). With no main item they
	    become the whole body instead -- a Health Potion macro with no
	    potion, which is every TBC arena, still uses the stones -- and
	    the DruidMacroHelper guards follow what the body now uses.
	]]
	local stackIDs
	local overrideTypeName = typeName
	if definition.getStackIDs then
		local stacked = definition.getStackIDs(best)
		if itemID then
			stackIDs = stacked
		elseif stacked and #stacked > 0 then
			itemID, useIDs = stacked[1], stacked
			overrideTypeName = definition.stackTypeName or typeName
		end
	end

	--[[
	    Definition field: the food or water a potion macro uses out
	    of combat. It is the scanner's pick for that type as it
	    stands, buff food included, whether or not that type's own
	    macro is enabled; none in bags leaves the body as it was.
	]]
	local outOfCombatID, outOfCombatStealth, outOfCombatCorpse, outOfCombatMoving
	if definition.outOfCombatTypeName and ns.db.profile[definition.outOfCombatSetting] then
		local outOfCombatEntry = best[definition.outOfCombatTypeName]
		outOfCombatID = outOfCombatEntry and outOfCombatEntry.id

		--[[
		    Its own macro's stealth and Cannibalize, so eating from the
		    potion macro hides you, or cannibalizes, the same way.
		]]
		local source = ns.MacroDefinitionByType(definition.outOfCombatTypeName)
		-- No stealth either: with nothing eaten, it would only hide the player.
		outOfCombatMoving = outOfCombatID and source and source.stillOnly and ns.isPlayerMoving or nil
		if outOfCombatID and source and source.stealthSpell and not outOfCombatMoving then
			outOfCombatStealth = source.stealthSpell()
		end
		if outOfCombatID and source and source.corpseSpell then
			outOfCombatCorpse = source.corpseSpell(outOfCombatEntry)
		end
	end

	--[[
	    Class-specific macro overrides. The Druid builder owns the
	    DMH-wrap path (HP/MP/HS). Returns nil here means "no override
	    for this type/item" — fall through to the standard body.
	]]
	local classBody, classStateID
	if itemID then
		classBody, classStateID = ns.BuildDruidMacroOverride(
			overrideTypeName,
			itemID,
			useIDs,
			stackIDs,
			outOfCombatID,
			outOfCombatStealth,
			outOfCombatMoving
		)
	end

	if classBody then
		--[[
		    Class-override mode. The class builder produced a fully
		    formed macro body and a state key it owns; we just write
		    it. State keys from class builders MUST be prefixed
		    distinctly (e.g. "DMH:") so they cannot collide with the
		    standard keys — a transition into or out
		    of override mode always triggers a rewrite.
		]]
		if currentMacroState[typeName] ~= classStateID or forced then
			WriteMacro(config.macro, classBody, classStateID, typeName)
		end
	else
		local conjureInfo = definition.conjure and definition.conjure() or nil

		local appendText, appendFlag
		if definition.appendBlock then
			appendText, appendFlag = definition.appendBlock(itemID)
		end

		local stateID = ns.BuildStateKey(
			definition,
			itemID,
			useIDs,
			stackIDs,
			conjureInfo,
			appendFlag,
			outOfCombatID,
			outOfCombatStealth,
			corpseCast,
			outOfCombatCorpse,
			leadCast,
			combatCast,
			outOfCombatMoving
		)

		if currentMacroState[typeName] ~= stateID or forced then
			local body = ns.BuildStandardBody(
				definition,
				itemID,
				useIDs,
				stackIDs,
				conjureInfo,
				appendText,
				outOfCombatID,
				outOfCombatStealth,
				corpseCast,
				outOfCombatCorpse,
				leadCast,
				combatCast,
				outOfCombatMoving
			)
			WriteMacro(config.macro, body, stateID, typeName)
		end
	end
end

-- stillOnlyPass skips every body a start or stop of movement leaves as it was.
local function WriteStandardMacros(best, forced, stillOnlyPass)
	for _, definition in ipairs(ns.REGISTERED_MACRO_DEFINITIONS) do
		local typeName = definition.typeName
		if not ns.IsMacroEnabled(typeName) then
			if not stillOnlyPass then
				DeleteMacroIfExists(MACRO_CONFIG[typeName].macro, typeName)
			end
		elseif not stillOnlyPass or UsesStillOnlyPick(definition) then
			WriteStandardMacro(definition, best, forced)
		end
	end
end

function ns.UpdateMacros(forced)
	EnsureMacroUIHook()

	--[[
	    The wipe runs ahead of the deferral guards so a forced rebuild that
	    arrives in combat or with the Macro UI open keeps its force: the
	    deferred pass runs unforced, and only the wiped state guarantees it
	    rewrites bodies whose state key did not change.
	]]
	if forced then
		wipe(currentMacroState)
	end

	if InCombatLockdown() then
		ns.RequestUpdate()
		return
	end

	--[[
	    Writing while the Blizzard Macro UI is open is worse than useless: the
	    open frame never refreshes (the user stares at the old body and
	    concludes the rebuild is broken), and its save-back then reverts the
	    write -- leaving currentMacroState recording a body the macro no longer
	    has, which blocks every later rewrite whose state key matches (the
	    "stale macros until something else changes" failure). Leave the work
	    pending without re-arming the throttle: the OnHide hook above replays it
	    as a full rebuild the moment the frame closes, and it is always armed by
	    now, since EnsureMacroUIHook ran first and the frame exists.
	]]
	if MacroFrame and MacroFrame:IsShown() then
		ns.MarkUpdatePending()
		return
	end

	local best, dataRetry = ns.ScanBags()

	if dataRetry then
		ns.RegisterDataRetry()
	else
		ns.UnregisterDataRetry()
	end

	-- Off, the macros stay as they are, but the scan still feeds the Readiness Report and the mini-map.
	if not ns.db.global.macrosEnabled then
		if ns.isHunter then
			ns.ScanPetFood()
		end
		-- A body written on the move refuses to eat, so the standing one goes back before the macros are let go.
		if lastBest and not ns.isPlayerMoving then
			WriteStandardMacros(lastBest, false, true)
			lastBest = nil
		end
		ns.UpdateMinimapIcon()
		ns.RefreshMenu()
		return
	end

	lastBest = best
	WriteStandardMacros(best, forced)

	for _, definition in ipairs(ns.REGISTERED_CUSTOM_MACRO_DEFINITIONS) do
		definition.customUpdate(forced)
	end

	-- The button shows the food just picked, and an open mini-map menu redraws with the new items.
	ns.UpdateMinimapIcon()
	ns.RefreshMenu()
end

--[[
    Macros can't test movement, so a start or stop rewrites the eating bodies
    at once from the last scan: the throttled pass would leave half a second
    where a press still spends the food or water. In combat it waits for the
    next pass. With the macros switched off only a stop writes, to put back a
    standing body.
]]
function ns.OnPlayerMovingChanged(isMoving)
	ns.isPlayerMoving = isMoving
	if not lastBest then
		return
	end
	if isMoving and not ns.db.global.macrosEnabled then
		return
	end
	if InCombatLockdown() then
		ns.RequestUpdate()
		return
	end
	if MacroFrame and MacroFrame:IsShown() then
		ns.MarkUpdatePending()
		return
	end
	WriteStandardMacros(lastBest, false, true)
end

function ns.ResetMacroState()
	wipe(currentMacroState)
	ns.ResetHunterMacroState()
	ns.ResetPoisonMacroState()
	ns.ResetFishingLureMacroState()
	ns.ResetScrollBuffTracking()
	ns.ResetTargetTracking()
end

--------------------------------------------------------------------------------
-- Feature Toggles
--------------------------------------------------------------------------------

--[[
    ns.ToggleMacroSetting is the setter the profile switches that reshape
    macro bodies use: the Consumable Macros options panels' checkboxes and
    Buff Duty's options flyout (Buff-Duty-Options-Menu.lua). The panels
    repaint either way, since a flyout click has nothing else to ask for one
    while a panel is open.
]]
function ns.ToggleMacroSetting(key, value)
	ns.db.profile[key] = value
	ns.ResetMacroState()
	ns.RequestUpdate()
	ns.RefreshSettings()
end

--[[
    Whether the player's own cast changes what the macros hold: a conjure spell
    in ns.spellCache, Cannibalize, whose cooldown takes its line out of the
    Food and Water macros, or Rapid Regeneration, whose cooldown hands the
    Bandage macro back to bandaging.
]]
function ns.SpellCastChangesMacros(spellID)
	return (ns.spellCache ~= nil and ns.spellCache[spellID] ~= nil)
		or (ns.isForsaken and spellID == ns.CANNIBALIZE_SPELL_ID)
		or (ns.isTroll and spellID == ns.RAPID_REGENERATION_SPELL_ID)
		or false
end

--[[
    The Macros master switch. Back on, every body is rewritten from the bags as
    they are now. Off, one last pass puts back any body written on the move.
]]
function ns.SetMacrosEnabled(value)
	ns.db.global.macrosEnabled = value
	if value then
		ns.ResetMacroState()
	end
	ns.RequestUpdate()
end
