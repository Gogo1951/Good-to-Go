local _, ns = ...

--------------------------------------------------------------------------------
-- Profile Changes
--------------------------------------------------------------------------------

--[[
	A profile switch, reset or copy changes every macro option and the What's Next? sort, so the page, the
	macros it made and an open What's Next? tab follow it.
]]
function ns.ApplySpellbookProfile()
	if ns.IsSpellbookEnabled() then
		ns.InvalidateSpellRankRows()
		ns:RefreshMacros()
		ns.RefreshWhatsNext()
	end
end

--------------------------------------------------------------------------------
-- Master Switch
--------------------------------------------------------------------------------

local SubscribeSpellbookEvents -- defined with the events below

function ns.IsSpellbookEnabled()
	return ns.db ~= nil and ns.db.global.spellbookEnabled
end

--[[
	Off closes the window and hides its tab in the game's spellbook, and the events below are dropped, so
	nothing rewrites its macros: they stay as they last were. On brings the macros up to date at once,
	as the events missed while off would have.
]]
function ns.SetSpellbookEnabled(value)
	ns.db.global.spellbookEnabled = value
	SubscribeSpellbookEvents(value)
	if value then
		-- gear and known spells may have changed while their events went unheard
		ns:InvalidateUsableSlots()
		ns.InvalidateSpellRankRows()
		ns:RefreshMacros()
	else
		ns.HideSpellbookWindow()
	end
	if ns.SyncSpellbookHost then
		ns.SyncSpellbookHost()
	end
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

-- Handler names resolve on ns when the event fires, so files loaded after this one supply them.
local EVENT_HANDLERS = {
	ADDON_LOADED = "OnAddonLoaded",
	SPELLS_CHANGED = "OnSpellsChanged",
	SKILL_LINES_CHANGED = "OnSpellbookSkillLinesChanged",
	PLAYER_EQUIPMENT_CHANGED = "OnPlayerEquipmentChanged",
	SPELL_DATA_LOAD_RESULT = "OnSpellDataLoadResult",
	ACTIONBAR_SLOT_CHANGED = "OnActionbarSlotChanged",
	UPDATE_MACROS = "OnUpdateMacros",
	PLAYER_TARGET_CHANGED = "OnPlayerTargetChanged",
	UNIT_TARGET = "OnSpellbookUnitTarget",
	UPDATE_MOUSEOVER_UNIT = "OnUpdateMouseoverUnit",
	PLAYER_REGEN_ENABLED = "OnPlayerRegenEnabled",
	PLAYER_REGEN_DISABLED = "OnPlayerRegenDisabled",
	TRAINER_SHOW = "OnTrainerShow",
	TRAINER_UPDATE = "OnTrainerUpdate",
	TRAINER_CLOSED = "OnTrainerClosed",
	PLAYER_LEVEL_UP = "OnPlayerLevelUp",
	UNIT_PET = "OnSpellbookUnitPet",
	UNIT_LEVEL = "OnSpellbookUnitLevel",
	PET_BAR_UPDATE = "OnSpellbookPetBarUpdate",
	BAG_UPDATE_DELAYED = "OnSpellbookBagUpdateDelayed",
}
-- Only where ns.EVENT_NAMES lists it (Features/Core.lua): Classic Era has no focus.
if ns.FLAVOR ~= "Vanilla" then
	EVENT_HANDLERS.PLAYER_FOCUS_CHANGED = "OnPlayerFocusChanged"
end

-- Trainer-Recording.lua's events subscribe only once login shows its handlers loaded.
local LOGIN_REGISTERED_EVENTS = { TRAINER_SHOW = true, TRAINER_UPDATE = true, TRAINER_CLOSED = true }
-- Spellbook-Host-Modern.lua subscribes ADDON_LOADED itself, only where it loads.
local OWNER_REGISTERED_EVENTS = { ADDON_LOADED = true }

-- Heard with the Spellbook off: the spellbook tab attaches whenever the game's book loads, so switching on later finds it there.
local WHILE_OFF_EVENTS = { ADDON_LOADED = true }

-- UNIT_TARGET on "target" feeds Dynamic Rank's target-of-target.
local EVENT_UNITS = {
	UNIT_PET = { "player" },
	UNIT_LEVEL = { "player", "pet" },
	UNIT_TARGET = { "target" },
}

local MODULE = "Spellbook"

function SubscribeSpellbookEvents(on)
	for event in pairs(EVENT_HANDLERS) do
		local owned = OWNER_REGISTERED_EVENTS[event] or WHILE_OFF_EVENTS[event]
		local ready = not LOGIN_REGISTERED_EVENTS[event] or ns[EVENT_HANDLERS[event]] ~= nil
		if not owned and ready then
			ns.SetModuleEvent(MODULE, event, on, unpack(EVENT_UNITS[event] or {}))
		end
	end
end

local function OnPlayerLogin()
	--[[
		MIGRATION (remove after 2026-12-13): pet abilities a WoW Forever hunter trainer listed, recorded as the
		hunter's own trainer spells before RecordServices (Features/Enhanced-Spellbook/Trainer-Recording.lua) skipped
		them, leave every profile's records.
	]]
	for _, profile in pairs(ns.db.sv.profiles or {}) do
		for _, spells in pairs(type(profile.trainerSpells) == "table" and profile.trainerSpells or {}) do
			if type(spells) == "table" then
				for id in pairs(spells) do
					if ns.IsPetAbilitySpell(id) then
						spells[id] = nil
					end
				end
			end
		end
	end
	SubscribeSpellbookEvents(ns.IsSpellbookEnabled())
end

ns.RegisterEventModule(MODULE, function(event, ...)
	if event == "PLAYER_LOGIN" then
		OnPlayerLogin()
		return
	end
	if not ns.IsSpellbookEnabled() and not WHILE_OFF_EVENTS[event] then
		return
	end
	local handlerName = EVENT_HANDLERS[event]
	local handler = handlerName and ns[handlerName]
	if handler then
		handler(ns, ...)
	end
end)

-- The rest wait for login, when the saved switch is known.
ns.SetModuleEvent(MODULE, "PLAYER_LOGIN", true)
