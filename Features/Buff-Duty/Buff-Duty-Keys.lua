local _, ns = ...
local L = ns.L

--[[
    The Buff Key: a key binding that casts the next buff on Buff Duty's list,
    one press at a time, the way Pally Power's auto-buff keys do. A
    resurrection on your dead target, then on your group's dead, then your
    target, Return the Favor, your group -- your target's party first -- and
    your self-buffs, with forms such as Shadowform and druid forms held until
    the rest are out, then scrolls. A cast on someone else goes straight at them, as
    a click on their window icon does, except Return the Favor, whose macro
    targets the stranger. A press can also whisper your target an ask for a buff of
    theirs you're missing (Buff-Duty-Asks.lua), in the same press as the
    buff it casts on them. For each buff a party is missing, the key casts the group
    version when it costs less mana than buffing everyone it would reach one
    at a time, and the single one otherwise (AddParty, in
    Buff-Duty-Key-Picker.lua, which makes the pick).

    The key is a hidden SecureActionButtonTemplate button bound by
    Bindings.xml ("CLICK <button>:LeftButton"), and a macro reaches the same
    button with "/click GtGBuffKey" -- the way Pally Power's macros
    click its buttons. The name is case-sensitive. A slash command of our own
    can't do it: the game only lets its own secure code cast, and an add-on's
    command never is. Casting from a key press is
    protected, so the pick happens in PreClick: it reads the group fresh,
    builds the same sections the window draws (ns.BuffDuty.BuildSections),
    writes the first castable icon's attributes onto the button, and the
    secure template casts it. PostClick clears them again. All of it needs
    combat to be over -- a secure button's attributes are locked in combat
    -- so a press mid-fight does nothing, except the buff a Bloodrage-first
    press left on the button (OnKeyPostClick), which it then casts. So does a press while you're eating
    or drinking, casting or channeling (Busy): it would start the meal over,
    stand you up, or cut the cast short.
]]

local BuffDuty = ns.BuffDuty

-- A macro's /click finds the button by this exact, case-sensitive name.
local KEY_BUTTON = "GtGBuffKey"

-- The binding command, as Bindings.xml names it; the options panel binds keys to it.
ns.BUFF_KEY_COMMAND = "CLICK " .. KEY_BUTTON .. ":LeftButton"

ns.BUFF_KEY_MACRO = "/click " .. KEY_BUTTON

-- The name the game's Key Bindings list shows (the add-on's header is set in Features/Key-Bindings.lua).
_G["BINDING_NAME_" .. ns.BUFF_KEY_COMMAND] = L["BUFF_KEY"]

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

--[[
    How long a cast the key just made keeps it off that player and buff.
    A buff only needs to bridge the moment before its aura shows up; a
    resurrection waits out the minute its target has to accept it.
]]
local BUFF_SKIP_SECONDS = 3
local RESURRECTION_SKIP_SECONDS = 60
--[[
    A Return the Favor icon targets the stranger by name, and simply fails
    when they've moved off. The key moves past them for this long after a
    press, so one stranger out of reach doesn't stall the list; a cast that
    does go off is then held for BUFF_SKIP_SECONDS like any other
    (ns.OnBuffKeyCastSucceeded).
]]
local FAVOR_RETRY_SECONDS = 30
-- How long a press waits to hear its cast went off; a Resurrection takes 10 seconds.
local PENDING_SECONDS = 15

--[[
    A target a press's cast failed on for line of sight or range: never
    skipped by time, but tried after everything else, until a cast on them
    goes off or the group changes.
]]
local OUT_OF_REACH = math.huge

-- "<GUID or party>:<spell name>" -> GetTime() it stops being skipped; "reach:<target>" -> OUT_OF_REACH
local recent = {}
local pending -- { key, reachKey, ids, seconds, expires, targetName }: the last press, until its cast goes off

--------------------------------------------------------------------------------
-- Skipping
--------------------------------------------------------------------------------

--[[
    What a press remembers a cast by: who it went on (a party, for a group
    buff) and the spell's name. An item the key uses (a scroll, buff food, a
    poison, a Soulstone) by the item and the weapon slot it went on, so a
    scroll read a moment ago isn't read again before its aura shows.
]]
local function SkipKey(spec)
	local name = spec.spellName
	if not name then
		if spec.itemId then
			return "item:" .. spec.itemId .. ":" .. tostring(spec.targetSlot or "")
		end
		return nil
	end
	if spec.subgroup then
		return "party" .. spec.subgroup .. ":" .. name
	end
	--[[
	    Its own key: the favor's macro targets the stranger, and if the cast
	    then fails (a press inside the global cooldown) the Target section's
	    icon for them shouldn't wait out the favor's retry.
	]]
	if spec.favorGUID then
		return "favor:" .. spec.favorGUID .. ":" .. name
	end
	local guid = spec.unit and UnitGUID(spec.unit)
	if ns.IsPlain(guid) and guid then
		return guid .. ":" .. name
	end
	return nil
end

-- Who a cast is aimed at, whatever the buff: out of sight for one buff is out of sight for all of them.
local function ReachKey(spec)
	if spec.subgroup then
		return "reach:party" .. spec.subgroup
	end
	if spec.favorGUID then
		return "reach:favor:" .. spec.favorGUID
	end
	local guid = spec.unit and UnitGUID(spec.unit)
	if ns.IsPlain(guid) and guid then
		return "reach:" .. guid
	end
	return nil
end

local function Skipped(spec, now)
	local key = SkipKey(spec)
	return key and recent[key] and recent[key] > now
end
BuffDuty.BuffKeySkipped = Skipped

-- Read-only, for Diagnostics' Buff Duty Context.
function BuffDuty.BuffKeyRecent()
	return recent
end

-- Out of reach moves a target to the end of the key's queue rather than skipping it.
function BuffDuty.BuffKeyDeferred(spec)
	local key = ReachKey(spec)
	return key ~= nil and recent[key] == OUT_OF_REACH
end

-- A cast that goes off on them, from the key or the window.
function BuffDuty.ClearBuffKeyDeferred(spec)
	local key = ReachKey(spec)
	if key then
		recent[key] = nil
	end
end

-- A changed group gives everyone out of reach another turn.
function BuffDuty.ClearBuffKeyDeferrals()
	for key, expires in pairs(recent) do
		if expires == OUT_OF_REACH then
			recent[key] = nil
		end
	end
end

--------------------------------------------------------------------------------
-- Remembering Casts
--------------------------------------------------------------------------------

local function Remember(spec)
	local now = GetTime()
	for key, expires in pairs(recent) do
		if expires <= now then
			recent[key] = nil
		end
	end
	local key = SkipKey(spec)
	if not key then
		pending = nil
		return
	end
	if spec.favorGUID then
		recent[key] = now + FAVOR_RETRY_SECONDS
	end
	local ids = {}
	for _, id in ipairs(spec.castIds or { spec.spellId }) do
		ids[id] = true
	end
	-- An item's cast goes off as the item's own spell.
	if spec.itemId and not spec.spellId then
		local _, itemSpellId = C_Item.GetItemSpell(spec.itemId)
		if ns.IsPlain(itemSpellId) and itemSpellId then
			ids[itemSpellId] = true
		end
	end
	pending = {
		key = key,
		reachKey = ReachKey(spec),
		ids = ids,
		seconds = spec.isResurrection and RESURRECTION_SKIP_SECONDS or BUFF_SKIP_SECONDS,
		expires = now + PENDING_SECONDS,
		targetName = spec.targetName,
	}
end

-- Someone other than you the next press goes to, by name; nil when nobody else is left.
local function NextTargetName(skippedKey, skippedName)
	local spec = BuffDuty.PickBuffKeySpec()
	if not spec or spec.ask or ReachKey(spec) == skippedKey then
		return nil
	end
	local name = spec.targetName
	if not ns.IsPlain(name) or not name or name == "" or name == skippedName then
		return nil
	end
	if spec.favorGUID then
		return name
	end
	local isSelf = spec.unit and UnitIsUnit(spec.unit, "player")
	if spec.unit and ns.IsPlain(isSelf) and not isSelf then
		return name
	end
	return nil
end

--[[
    The last press's cast failed for line of sight or range: its target goes
    to the end of the queue, and the middle of the screen says who's next.
]]
function ns.OnBuffKeyCastOutOfReach(outOfSight)
	local press = pending
	pending = nil
	if not press or not press.reachKey or GetTime() > press.expires then
		return
	end
	recent[press.reachKey] = OUT_OF_REACH
	local name = press.targetName
	if not ns.IsPlain(name) or not name or name == "" then
		return
	end
	local notice = L[outOfSight and "BUFF_KEY_OUT_OF_SIGHT" or "BUFF_KEY_OUT_OF_RANGE"]:format(name)
	local nextName = NextTargetName(press.reachKey, name)
	if nextName then
		notice = notice .. " " .. L["BUFF_KEY_MOVING_ON"]:format(nextName)
	end
	ns.ShowUINotice(notice)
end

--[[
    Called from Buff-Duty-Events.lua's UNIT_SPELLCAST_SUCCEEDED handler. The
    cast is matched by spell ID against every rank the press could go off as:
    a group buff's castIds list every group rank, and a resurrection's list
    every rank of it, whichever one its rank text casts.
]]
function ns.OnBuffKeyCastSucceeded(unit, spellID)
	if not pending or not ns.IsPlain(unit) or unit ~= "player" or not ns.IsPlain(spellID) then
		return
	end
	local now = GetTime()
	if now > pending.expires then
		pending = nil
		return
	end
	if pending.ids[spellID] then
		recent[pending.key] = now + pending.seconds
		if pending.reachKey then
			recent[pending.reachKey] = nil
		end
		pending = nil
	end
end

--------------------------------------------------------------------------------
-- Buttons
--------------------------------------------------------------------------------

--[[
    A key press reaches the button twice, down and up, while a macro's
    /click sends a single up. The button sets useOnKeyDown to false (below),
    so the secure template acts on the up half for both, whatever
    ActionButtonUseKeyDown says -- otherwise a key-down player's /click
    would cast nothing. Both halves write the attributes, so a client that
    acted on the other half would still cast; only the up half remembers
    the cast and shows a message.

    A pick reads the whole group, so a press picks once: the up half reuses
    the down half's pick, nothing having been cast in between, unless the key
    was held longer than PRESS_REUSE_SECONDS. A /click's lone up picks for
    itself.
]]
local PRESS_REUSE_SECONDS = 1
local downPick -- { at, spec, waitingOn, flagged, askSpec, movingFood }: the down half's pick, until its up half

local function PickForPress(down)
	local now = GetTime()
	local earlier = downPick
	downPick = nil
	if not down and earlier and now - earlier.at <= PRESS_REUSE_SECONDS then
		return earlier.spec, earlier.waitingOn, earlier.flagged, earlier.askSpec, earlier.movingFood
	end
	local spec, waitingOn, flagged, askSpec, movingFood = BuffDuty.PickBuffKeySpec()
	if down then
		downPick = {
			at = now,
			spec = spec,
			waitingOn = waitingOn,
			flagged = flagged,
			askSpec = askSpec,
			movingFood = movingFood,
		}
	end
	return spec, waitingOn, flagged, askSpec, movingFood
end

--[[
    Eating or drinking, casting, channeling, or the cursor waiting on a
    target (a poison used from your bags, waiting on a weapon): a press would
    restart a meal, stand you up or cut a cast. A cast or channel that can't
    be read counts as one, so a doubtful press stays quiet.
]]
local function Busy()
	if SpellIsTargeting() then
		return true
	end
	local casting = UnitCastingInfo("player")
	if not ns.IsPlain(casting) or casting then
		return true
	end
	local channeling = UnitChannelInfo("player")
	if not ns.IsPlain(channeling) or channeling then
		return true
	end
	return BuffDuty.IsEating() and true or false
end

local function OnKeyPreClick(self, _, down)
	local acting = not down
	if InCombatLockdown() then
		--[[
		    Silent, like a busy press below. The button is locked as it was left:
		    empty, but for a Bloodrage-first press's buff (OnKeyPostClick).
		]]
		downPick = nil
		return
	end
	if Busy() then
		-- Nothing on the button, so the template casts nothing, and no message.
		downPick = nil
		ns.SetBuffButtonAttributes(self, nil)
		self.lastSpec = nil
		return
	end
	local spec, waitingOn, flagged, askSpec, movingFood = PickForPress(down)
	ns.SetBuffButtonAttributes(self, spec)
	ns.AimAtFewestCharges(self, spec)
	self.lastSpec = spec
	if not acting then
		return
	end
	-- The ask's whisper goes out here, and the same press casts the buff picked alongside it.
	local asked = askSpec and ns.AskTargetForBuffs(askSpec)
	if spec then
		-- A weapon buff's "replace your enchant?" is answered, as for a click on its icon.
		if spec.confirmReplace then
			ns.ExpectReplaceEnchant()
		end
		Remember(spec)
		ns.NoteBuffCastAttempt(spec, true)
	elseif asked then
		-- The whisper was the press: nothing left to cast, and no notice over it.
		return
	elseif movingFood then
		ns.ShowUIError(SPELL_FAILED_MOVING)
	elseif flagged then
		-- Only a cast held back from a PvP-flagged player is left (BuffDuty.PvPFlaggedTarget).
		ns.PrintBuffDutyPvPSkipped(flagged)
	elseif waitingOn then
		ns.ShowUINotice(L["BUFF_KEY_WAITING"]:format(waitingOn))
	elseif not BuffDuty.isSetUp or not ns.IsBuffDutyTrackingForClass() then
		ns.ShowUINotice(L["BUFF_KEY_OFF"])
	elseif ns.AreAurasSecret() then
		ns.ShowUINotice(L["BUFF_DUTY_AURAS_HIDDEN"])
	elseif BuffDuty.ShowsHere() and not UnitIsDeadOrGhost("player") then
		-- Done only when the list was there to finish; hidden here or dead, the key stays quiet.
		ns.ShowUINotice(L["BUFF_KEY_DONE"])
	end
end

local function OnKeyPostClick(self, _, down)
	if InCombatLockdown() then
		return
	end
	local spec = not down and self.lastSpec
	--[[
	    A Bloodrage-first press (rageFirst) leaves its buff's own cast on the
	    button: Bloodrage can start combat, which locks the button, and the
	    next press then casts the buff.
	]]
	if spec and spec.rageFirst then
		ns.SetBuffButtonAttributes(self, { spellName = spec.spellName, castSpell = spec.castSpell, unit = spec.unit })
	else
		ns.SetBuffButtonAttributes(self, nil)
	end
end

local keyButton = CreateFrame("Button", KEY_BUTTON, UIParent, "SecureActionButtonTemplate")
-- Both halves, or the button is dead for players who cast on key down.
keyButton:RegisterForClicks("AnyUp", "AnyDown")
keyButton:SetAttribute("useOnKeyDown", false)
keyButton:SetScript("PreClick", OnKeyPreClick)
keyButton:SetScript("PostClick", OnKeyPostClick)
keyButton:Hide()

--------------------------------------------------------------------------------
-- The Buff Duty Macro
--------------------------------------------------------------------------------

--[[
    The window's Put Buff Duty on Your Bars row (Buff-Duty-Frame.lua) puts
    this macro on the cursor, ready for a bar, making it first in the shared
    General tab when it's missing. A macro of that name already there is
    picked up as it is, whatever the player changed in it. The row shows
    while Show Macro Reminder is on (macroReminder), until the key has a
    binding or this macro sits on one of this character's action bars. The
    player's own macros that click the key don't hide it: only this one, by
    the maintainer's call.
]]
ns.BUFF_KEY_MACRO_NAME = "- Buff Duty"

local MAX_ACTION_SLOTS = 180 -- Classic has 120; the slots past them read as empty

-- Whether the Buff Duty macro is on this character's bars; nil until read, and again after Buff Duty was off.
local macroOnBars

local function ClicksKey(body)
	return type(body) == "string" and body:find(ns.BUFF_KEY_MACRO, 1, true) ~= nil
end

--[[
    Found by the name on the slot, compared as text. Never by a body looked
    up by that name: in game, a macro named only with digits ("3", "003")
    read back the body of the macro at that place in the list, which passed
    the player's own macros off as this one.
]]
local function SlotHoldsMacro(slot)
	return GetActionInfo(slot) == "macro" and GetActionText(slot) == ns.BUFF_KEY_MACRO_NAME
end

local function MacroOnBars()
	if macroOnBars == nil then
		macroOnBars = false
		for slot = 1, MAX_ACTION_SLOTS do
			if SlotHoldsMacro(slot) then
				macroOnBars = true
				break
			end
		end
	end
	return macroOnBars
end

function ns.ShowsBuffDutyMacroRow()
	if not ns.db.global.buffWindow.macroReminder or GetBindingKey(ns.BUFF_KEY_COMMAND) then
		return false
	end
	return not MacroOnBars()
end

-- Buff Duty turning back on: the bars may have changed while its events went unheard (ns.UpdateBuffDutyEvents).
function ns.ForgetBuffDutyMacroBars()
	macroOnBars = nil
end

--[[
    A form or stance change rewrites a whole bar, a slot at a time, so the
    changes are read once they settle, and the window redraws only when the
    answer changed. Unread, the next draw reads them itself.
]]
local BARS_SETTLE_SECONDS = 0.2
local barsCheckQueued = false

local function OnBarsChanged()
	if barsCheckQueued then
		return
	end
	barsCheckQueued = true
	C_Timer.After(BARS_SETTLE_SECONDS, function()
		barsCheckQueued = false
		local was = macroOnBars
		macroOnBars = nil
		if was ~= nil and MacroOnBars() ~= was then
			ns.RequestBuffDutyRefresh()
		end
	end)
end
ns.SetBuffDutyEventHandler("ACTIONBAR_SLOT_CHANGED", OnBarsChanged)
ns.SetBuffDutyEventHandler("UPDATE_MACROS", OnBarsChanged)

--[[
    The macro's first line names what the next press would cast, so its icon
    and its tooltip on a bar show it: "#showtooltip" and the spell, by its
    rank text as the key casts it, or the item. A Return the Favor press
    shows its spell. Only a macro with the question-mark icon follows the
    line, so the macro wears that icon while there's something to cast and
    IDLE_ICON, the maintainer's pick, with a bare line while there's nothing.
]]
local SHOW_TOOLTIP = "#showtooltip"
local IDLE_ICON = 134144

local function TooltipLine(spec)
	if not spec or spec.ask or spec.pvpFlagged then
		return SHOW_TOOLTIP
	end
	local what
	if spec.macrotext then
		what = spec.spellName
	elseif spec.item then
		what = spec.itemId and "item:" .. spec.itemId or spec.item
	else
		what = spec.castSpell or spec.spellName
	end
	if not ns.IsPlain(what) or type(what) ~= "string" or what == "" then
		return SHOW_TOOLTIP
	end
	return SHOW_TOOLTIP .. " " .. what
end

--[[
    Rewritten after each of the window's refreshes (Buff-Duty.lua), only when
    the line or the icon changed; the icon is written once a session too,
    since the macro may come in wearing another. Never in combat, where a
    macro can't change, so it keeps its last pick until combat ends; never
    while the game's macro window is open, which would save its own copy
    back over it. The first line and the icon are the add-on's: the rest
    stays as the player has it, and a macro that no longer clicks the key is
    left alone. The pick is the key's own (BuffDuty.PickBuffKeySpec), so the
    line and a press agree.
]]
local writtenIcon -- the icon last written this session

function ns.UpdateBuffDutyMacro()
	if InCombatLockdown() or (MacroFrame and MacroFrame:IsShown()) then
		return
	end
	local index = GetMacroIndexByName(ns.BUFF_KEY_MACRO_NAME)
	if not index or index == 0 then
		return
	end
	local body = GetMacroBody(index)
	if not ClicksKey(body) then
		return
	end
	local rest = body:match("^#[Ss][Hh][Oo][Ww][Tt][Oo][Oo][Ll][Tt][Ii][Pp][^\n]*\n(.*)$") or body
	local line = TooltipLine(BuffDuty.PickBuffKeySpec())
	local newBody = line .. "\n" .. rest
	local icon = line == SHOW_TOOLTIP and IDLE_ICON or ns.QUESTION_MARK_ICON
	if newBody ~= body or icon ~= writtenIcon then
		-- nil keeps the name the macro has.
		EditMacro(index, nil, icon, newBody)
		writtenIcon = icon
	end
end

-- The macro's index, made first when there's none; nil when the General tab has no free slot.
local function FindOrMakeMacro()
	local index = GetMacroIndexByName(ns.BUFF_KEY_MACRO_NAME)
	if index and index > 0 then
		return index
	end
	if GetNumMacros() >= (MAX_ACCOUNT_MACROS or 120) then
		return nil
	end
	-- No perCharacter argument: the General tab, shared by every character (Macros/Writer.lua says why).
	local ok, newIndex = pcall(CreateMacro, ns.BUFF_KEY_MACRO_NAME, ns.QUESTION_MARK_ICON, ns.BUFF_KEY_MACRO)
	if not (ok and newIndex) then
		return nil
	end
	ns.UpdateBuffDutyMacro()
	return GetMacroIndexByName(ns.BUFF_KEY_MACRO_NAME)
end

-- The row's click. Macros can't be made in combat, so a click then does nothing.
function ns.PickUpBuffDutyMacro()
	if InCombatLockdown() then
		return
	end
	local index = FindOrMakeMacro()
	if not index or index == 0 then
		ns.ShowUIError(L["BUFF_KEY_MACRO_SLOTS_FULL"]:format(ns.BUFF_KEY_MACRO_NAME))
		return
	end
	PickupMacro(index)
end
