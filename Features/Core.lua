local ADDON_NAME, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Version
--------------------------------------------------------------------------------

local function GetVersion()
	local version = C_AddOns.GetAddOnMetadata(ADDON_NAME, "Version")
	if not version or version:find("@") then
		return "Dev"
	end
	return version
end

ns.Version = GetVersion()

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

--[[
    Every event the add-on uses, in one list. The dispatcher below registers
    from it, and Diagnostics' Event Registration check reads the same list, so
    the two can never drift. Each feature subscribes to the events it handles
    with ns.SetModuleEvent; a name missing here stops the load, and fails
    Tests/Run.lua in CI first.
]]
ns.EVENT_NAMES = {
	"ACTIONBAR_SLOT_CHANGED",
	"ADDON_LOADED",
	"BAG_UPDATE_DELAYED",
	"BANKFRAME_CLOSED",
	"BANKFRAME_OPENED",
	"CHAT_MSG_ADDON",
	"CHAT_MSG_WHISPER",
	"GET_ITEM_INFO_RECEIVED",
	"GROUP_ROSTER_UPDATE",
	"ITEM_PUSH",
	"MAIL_CLOSED",
	"MAIL_FAILED",
	"MAIL_INBOX_UPDATE",
	"MAIL_SHOW",
	"MAIL_SUCCESS",
	"MERCHANT_CLOSED",
	"MERCHANT_SHOW",
	"PET_BAR_UPDATE",
	"PLAYER_ALIVE",
	"PLAYER_CONTROL_GAINED",
	"PLAYER_ENTERING_WORLD",
	"PLAYER_EQUIPMENT_CHANGED",
	"PLAYER_LEVEL_UP",
	"PLAYER_LOGIN",
	"PLAYER_LOGOUT",
	"PLAYER_MONEY",
	"PLAYER_REGEN_DISABLED",
	"PLAYER_REGEN_ENABLED",
	"PLAYER_STARTED_MOVING",
	"PLAYER_STOPPED_MOVING",
	"PLAYER_TARGET_CHANGED",
	"PLAYER_UNGHOST",
	"PLAYER_UPDATE_RESTING",
	"QUEST_LOG_UPDATE",
	"READY_CHECK",
	"REPLACE_ENCHANT",
	"SKILL_LINES_CHANGED",
	"SPELL_DATA_LOAD_RESULT",
	"SPELL_UPDATE_COOLDOWN",
	"SPELLS_CHANGED",
	"TRAINER_CLOSED",
	"TRAINER_SHOW",
	"TRAINER_UPDATE",
	"UI_ERROR_MESSAGE",
	"UNIT_AURA",
	"UNIT_FLAGS",
	"UNIT_INVENTORY_CHANGED",
	"UNIT_LEVEL",
	"UNIT_PET",
	"UNIT_POWER_UPDATE",
	"UNIT_SPELLCAST_SENT",
	"UNIT_SPELLCAST_SUCCEEDED",
	"UNIT_TARGET",
	"UPDATE_BINDINGS",
	"UPDATE_MACROS",
	"UPDATE_MOUSEOVER_UNIT",
	"ZONE_CHANGED_NEW_AREA",
}

-- Forever has a combat log, but registering COMBAT_LOG_EVENT_UNFILTERED there raises ADDON_ACTION_FORBIDDEN.
if ns.FLAVOR ~= "Camelot" then
	table.insert(ns.EVENT_NAMES, "COMBAT_LOG_EVENT_UNFILTERED")
end

-- Classic Era has no focus, and registering an event its client lacks throws.
if ns.FLAVOR ~= "Vanilla" then
	table.insert(ns.EVENT_NAMES, "PLAYER_FOCUS_CHANGED")
end

--[[
    A client with a guild bank: the Restocker's Take reaches it
    (Features/Restocker/Restocker-Guild-Bank.lua). Classic Era and Season of
    Discovery have none, so the Vanilla TOC leaves that file out and the flavor
    rules them out here; every other client is read off the API. Its open and
    close are heard through the interaction manager.
]]
ns.HAS_GUILD_BANK = ns.FLAVOR ~= "Vanilla"
	and type(AutoStoreGuildBankItem) == "function"
	and type(SplitGuildBankItem) == "function"
	and type(GetGuildBankItemInfo) == "function"
	and type(GetGuildBankItemLink) == "function"
	and type(GetGuildBankTabInfo) == "function"
	and type(GetNumGuildBankTabs) == "function"
	and type(QueryGuildBankTab) == "function"
	and type(Enum) == "table"
	and type(Enum.PlayerInteractionType) == "table"
	and Enum.PlayerInteractionType.GuildBanker ~= nil
if ns.HAS_GUILD_BANK then
	table.insert(ns.EVENT_NAMES, "PLAYER_INTERACTION_MANAGER_FRAME_HIDE")
	table.insert(ns.EVENT_NAMES, "PLAYER_INTERACTION_MANAGER_FRAME_SHOW")
end

local KNOWN_EVENTS = {}
for _, event in ipairs(ns.EVENT_NAMES) do
	KNOWN_EVENTS[event] = true
end

--------------------------------------------------------------------------------
-- Event Dispatch
--------------------------------------------------------------------------------

--[[
    One frame for the whole add-on, so the diagnostics event log captures
    everything from a single tap. Each feature is a module with its own
    dispatcher, handed only the events it subscribed to, in the order the
    modules loaded. A module subscribed with units hears only those units' firings;
    the frame itself registers each event once, unit-filtered only while every
    subscriber filters to the same two units or fewer.
]]
local eventFrame = CreateFrame("Frame")
local modules = {}
local modulesByName = {}

-- The lifecycle events Core handles itself, before any module, so they stay registered whoever subscribes.
local CORE_EVENTS = { PLAYER_LOGIN = true, PLAYER_ENTERING_WORLD = true, PLAYER_LOGOUT = true }

function ns.RegisterEventModule(name, dispatch)
	local module = { name = name, dispatch = dispatch, events = {} }
	modules[#modules + 1] = module
	modulesByName[name] = module
end

local function RefreshRegistration(event)
	local unfiltered, wanted = CORE_EVENTS[event] or false, CORE_EVENTS[event] or false
	local units, seen = {}, {}
	for _, module in ipairs(modules) do
		local subscription = module.events[event]
		if subscription == true then
			wanted, unfiltered = true, true
		elseif subscription then
			wanted = true
			for unit in pairs(subscription) do
				if not seen[unit] then
					seen[unit] = true
					units[#units + 1] = unit
				end
			end
		end
	end
	eventFrame:UnregisterEvent(event)
	if not wanted then
		return
	end
	if unfiltered or #units > 2 then
		eventFrame:RegisterEvent(event)
	else
		eventFrame:RegisterUnitEvent(event, unpack(units))
	end
end

--[[
    Subscribes or releases one module's interest in one event. Unit arguments
    after `enabled` make the subscription unit-filtered.
]]
function ns.SetModuleEvent(name, event, enabled, ...)
	assert(KNOWN_EVENTS[event], "Event missing from ns.EVENT_NAMES: " .. tostring(event))
	local module = assert(modulesByName[name], "Unknown event module: " .. tostring(name))
	if not enabled then
		module.events[event] = nil
	elseif select("#", ...) > 0 then
		local units = {}
		for index = 1, select("#", ...) do
			units[select(index, ...)] = true
		end
		module.events[event] = units
	else
		module.events[event] = true
	end
	RefreshRegistration(event)
end

--------------------------------------------------------------------------------
-- Saved Variables
--------------------------------------------------------------------------------

--[[
    AceDB reads the character's name once, as the library loads, and keeps the
    character's profile choice under it. The newest AceDB among the enabled
    add-ons is the one that loads, and when that happens before the client has
    named the character, the name it read is the client's placeholder. Every
    such login would then share one profile, and with it another character's
    settings and Restock List. By PLAYER_LOGIN the name is known, so the
    character is put on the profile saved under its real name, or on its own.
    The logout half saves the session's choice under the real name and drops
    the placeholder's entry. An AceDB older than the vendored one, which on
    Forever reads a first name and no surname, is caught the same way.
]]
local realProfileKey

local function UseOwnProfileWhenUnnamed()
	local profileKey = ns.db.keys.char
	local ownProfileKey = ns.GetCharacterProfileName()
	if not ownProfileKey or profileKey == ownProfileKey or ns.SplitCharacterProfileName(profileKey) then
		return
	end
	realProfileKey = ownProfileKey
	ns.db:SetProfile(ns.db.sv.profileKeys[ownProfileKey] or ownProfileKey)
end

local function SaveProfileChoiceWhenUnnamed()
	if not realProfileKey then
		return
	end
	local profileKeys = ns.db.sv.profileKeys
	profileKeys[realProfileKey] = ns.db:GetCurrentProfile()
	profileKeys[ns.db.keys.char] = nil
end

--[[
    Characters from another game version, dropped without a word. AceDB keys
    a character "Name - Realm" on realm clients and "First Last" on the
    realm-free ones (WoW Forever), so a saved key shaped the other way from
    the one being played came from a copied WTF folder: its char section,
    its profile choice and, unless someone still uses it, its own profile go.
]]
local REALM_KEY_SEPARATOR = " - "

---@param characterKey any
---@param realmClient boolean
---@return boolean
local function IsOtherClientKey(characterKey, realmClient)
	if type(characterKey) ~= "string" then
		return true
	end
	return (characterKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil) ~= realmClient
end

---@param sv table # the saved table, or one of its namespaces
---@param realmClient boolean
---@param profilesInUse table<string, boolean>
---@return nil
local function PruneSavedTable(sv, realmClient, profilesInUse)
	local pruned = {}
	for _, section in ipairs({ "char", "profileKeys" }) do
		local characters = sv[section]
		if type(characters) == "table" then
			for characterKey in pairs(characters) do
				if IsOtherClientKey(characterKey, realmClient) then
					characters[characterKey] = nil
					pruned[characterKey] = true
				end
			end
		end
	end
	if type(sv.profiles) == "table" then
		for characterKey in pairs(pruned) do
			if not profilesInUse[characterKey] then
				sv.profiles[characterKey] = nil
			end
		end
	end
end

--[[
    The same characters' account-wide leftovers on ns.db.global. A Restock
    List choice is keyed by the AceDB name, so the shape test above settles
    it; its list then has no chooser, and goes at the Restocker's login if it
    is empty (ns.PruneEmptyOrphanRestockLists).

    Inventory Report and Currency Replenish records name the character and its
    realm apart, so the name settles it instead. A realm client's names never
    hold a space, and a Forever one is the first name and surname
    (ns.GetPlayerFullName), so a realm client drops every record whose name
    has one. Forever drops the records with no space only when they are on
    another realm too, so a Forever character with no surname on this realm
    stays.
]]
---@param realmClient boolean
---@return nil
local function PruneOtherClientGlobals(realmClient)
	local global = ns.db.global
	local listChoices = type(global.restocker) == "table" and global.restocker.listChoices
	if type(listChoices) == "table" then
		for characterKey in pairs(listChoices) do
			if IsOtherClientKey(characterKey, realmClient) then
				listChoices[characterKey] = nil
			end
		end
	end

	-- The Inventory Report's records and Currency Replenish's carry the same name and realm, so one test fits both.
	local realm = GetRealmName()
	local replenish = type(global.currencyReplenish) == "table" and global.currencyReplenish.characters
	for _, records in ipairs({ global.inventory, replenish }) do
		if type(records) == "table" then
			for key, record in pairs(records) do
				if type(record) == "table" and type(record.name) == "string" then
					local hasSurname = record.name:find("%s") ~= nil
					if realmClient and hasSurname or not realmClient and not hasSurname and record.realm ~= realm then
						records[key] = nil
					end
				end
			end
		end
	end
end

---@return nil
local function PruneOtherClientCharacters()
	local currentKey = ns.db.keys and ns.db.keys.char
	local sv = ns.db.sv
	if type(currentKey) ~= "string" or type(sv) ~= "table" then
		return
	end
	local realmClient = currentKey:find(REALM_KEY_SEPARATOR, 1, true) ~= nil
	local profilesInUse = { [ns.db.keys.profile or ""] = true }
	for characterKey, profileName in pairs(sv.profileKeys or {}) do
		if not IsOtherClientKey(characterKey, realmClient) then
			profilesInUse[profileName] = true
		end
	end
	PruneSavedTable(sv, realmClient, profilesInUse)
	for _, namespace in pairs(sv.namespaces or {}) do
		if type(namespace) == "table" then
			PruneSavedTable(namespace, realmClient, profilesInUse)
		end
	end
	PruneOtherClientGlobals(realmClient)
end

--[[
    MIGRATION (remove after 2026-12-13)
    Before Send Messages In, Buff Duty's whispered ask and Rank Watch's
    whispers always went out in the client's language. An account that had
    either turned on -- Buff Duty on with Ask for Buffs, or Rank
    Watch on with Whisper Group Members -- keeps whispering in that language:
    it gets the client's locale as its message language, when Good to Go
    lists it. A whisper with no saved text follows that language's default,
    so nothing else moves. Read from the raw saved table before AceDB fills
    in defaults, since a value left at its default is simply absent there.
    Runs once per account, stamped (messageLanguageMigrated, right after
    AceDB opens) so a player who later picks English is never switched back.
]]
local function MigrateMessageLanguage()
	local sv = _G[ns.SAVED_VARIABLES_NAME]
	if type(sv) ~= "table" or next(sv) == nil then
		return
	end
	if sv.global ~= nil and type(sv.global) ~= "table" then
		return
	end
	local global = sv.global or {}
	if global.messageLanguageMigrated or global.messageLanguage ~= nil then
		return
	end
	local locale = GetLocale()
	if locale == ns.Data.DEFAULT_MESSAGE_LANGUAGE or not ns.GetMessageLanguageInfo(locale) then
		return
	end
	local buffWindow = type(global.buffWindow) == "table" and global.buffWindow or {}
	local rankWatch = type(global.rankWatch) == "table" and global.rankWatch or {}
	local asking = buffWindow.enabled ~= false and buffWindow.askOtherClasses ~= false
	local tipping = rankWatch.enabled == true and rankWatch.whisper ~= false
	if asking or tipping then
		global.messageLanguage = locale
		sv.global = global
	end
end

--[[
    MIGRATION (remove after 2026-12-19)
    The Poisons macro became off by default for new players, now that Buff
    Duty offers poisons too. An account that already had Good to Go keeps the
    macro it had: left at the old default (absent from the saved table), it
    gets an explicit true, so the new default doesn't remove a macro sitting
    on someone's bar. An account carried over from Connoisseur keeps its
    macro through the Connoisseur handover itself (TakeOverConnoisseur below),
    whichever login it lands on. Reads the raw saved table before
    AceDB fills in defaults. A table holding only the old import's own
    record (legacyImported) is a fresh install, which gets the new default.
    Runs once per account, stamped (poisonsDefaultMigrated, right after AceDB
    opens), fresh installs included, so a later uncheck stays.
]]
local function HasSavedSettings(sv)
	for key in pairs(sv) do
		if key ~= "global" then
			return true
		end
	end
	for key in pairs(type(sv.global) == "table" and sv.global or {}) do
		if key ~= "legacyImported" then
			return true
		end
	end
	return false
end

local function KeepPoisonsMacro()
	local sv = _G[ns.SAVED_VARIABLES_NAME]
	if type(sv) ~= "table" or not HasSavedSettings(sv) then
		return
	end
	if sv.global ~= nil and type(sv.global) ~= "table" then
		return
	end
	local global = sv.global or {}
	if global.poisonsDefaultMigrated then
		return
	end
	if global.enabledMacros ~= nil and type(global.enabledMacros) ~= "table" then
		return
	end
	local enabled = global.enabledMacros or {}
	if enabled["Poisons"] == nil then
		enabled["Poisons"] = true
		global.enabledMacros = enabled
		sv.global = global
	end
end

--[[
    MIGRATION (remove after 2027-01-11)
    Use Food & Water in Potion Macros Out of Combat became two checkboxes,
    Use Food in the Health Potion macro and Use Water in the Mana Potion
    macro. Every profile that had it on gets both on, and the old key goes.
    Reads the raw saved table before AceDB fills in defaults, so every
    character's profile moves at once. Nothing to stamp: with the old key
    gone, a second run finds nothing.
]]
local function SplitPotionFoodAndWater()
	local sv = _G[ns.SAVED_VARIABLES_NAME]
	if type(sv) ~= "table" or type(sv.profiles) ~= "table" then
		return
	end
	for _, profile in pairs(sv.profiles) do
		if type(profile) == "table" and profile.potionsUseFoodAndWater ~= nil then
			if profile.potionsUseFoodAndWater == true then
				profile.potionsUseFood = true
				profile.potionsUseWater = true
			end
			profile.potionsUseFoodAndWater = nil
		end
	end
end

--------------------------------------------------------------------------------
-- Connoisseur & Restocker Handover
--------------------------------------------------------------------------------

--[[
    Connoisseur & Restocker is now part of Good to Go. Handover-Kit keeps a
    copy of its saved table, fills the account and each profile in from it
    once, and turns it off for every character. An account the old import
    already brought over (legacyImported.ConnoisseurDB at 2, or "declined")
    still gets the copy, the turn-off and the popup, with nothing applied.

    Settings Good to Go has reshaped since land in today's shape, done here
    because the migrations that reshape them expire: the When to Use
    dropdowns onto their checkboxes and level filter,
    the profile's Restock List onto the character's list choice, every restock reminder onto Simple
    (Restock-Reminders-Migration.lua), and Use Food & Water in Potion Macros onto its two checkboxes. Profile keys Good to Go no longer has
    (Prioritize Buff Food, Scroll Buffs and their modes, the item cache) stay
    behind.
]]
local CONNOISSEUR_FOLDER = "Consumable-Connoisseur"

-- Connoisseur & Restocker's own AceDB defaults (its Data/Default-Settings.lua).
local CONNOISSEUR_DEFAULTS = {
	profile = {
		ignoreList = {},
		useConjuredFirst = false,
		conjuredFirstMode = "leveling",
		useRestockLast = false,
		potionsUseFoodAndWater = false,
		combineHealthstones = false,
		includeManaRunes = false,
		earlyReapply = false,
		earlyReapplyThreshold = 120,
		useBuffFood = false,
		buffFoodMode = "always",
		useScrolls = false,
		scrollsMode = "always",
		scrollTypes = {
			Agility = true,
			Intellect = true,
			Protection = true,
			Spirit = true,
			Stamina = true,
			Strength = true,
		},
		usePetBuffFood = false,
		petBuffFoodMode = "always",
		petBuffTypes = {
			KiblersBits = true,
			SporelingSnacks = true,
		},
		explosivesClickMode = "atplayer",
		enableDruidMacroHelper = false,
		druidReturnForm = "bear",
		enableShadowmeldDrinking = false,
		enableStealthEating = false,
		enableCannibalizeEating = false,
		enableCannibalizeDrinking = false,
		mainHandPoisonGroup = 4,
		offHandPoisonGroup = 4,
	},
	global = {
		showWelcome = true,
		macrosEnabled = true,
		restockerEnabled = true,
		restocker = {
			lists = {},
			starterListDismissed = {},
			framePosition = {},
			restockReminderChat = true,
			restockReminderSound = true,
			restockReminderMode = "verbose",
			merchantReminder = true,
			merchantReminderMode = "simple",
			bankReminder = true,
			bankReminderMode = "simple",
			autoOpenAtBank = false,
			autoOpenAtMerchant = false,
			goldReserve = true,
			goldReserveAmount = 1,
		},
		inventoryReport = true,
		inventory = {},
		ignoreList = {},
		showMacroNames = false,
		readinessReportEnabled = false,
		readinessFlask = false,
		readinessWellFed = false,
		readinessPetWellFed = false,
		readinessScrolls = false,
		readinessSoulstone = true,
		readinessMainHandBuff = false,
		readinessOffHandBuff = false,
		readinessExpiring = false,
		readinessExpiringThreshold = 150,
		readinessHealthstone = true,
		readinessManaGem = true,
		readinessHealingPotion = false,
		readinessManaPotion = false,
		readinessBandages = false,
		readinessDurability = false,
		readinessDurabilityThreshold = 20,
		readinessSpec = false,
		readinessPvP = false,
		readinessQuestionableGear = false,
		enabledMacros = {
			["Bandage"] = true,
			["Explosive"] = true,
			["Feed Pet"] = true,
			["Food"] = true,
			["Health Potion"] = true,
			["Healthstone"] = true,
			["Mana Gem"] = true,
			["Mana Potion"] = true,
			["Poisons"] = true,
			["Soulstone"] = true,
			["Water"] = true,
		},
		minimap = {
			hide = false,
		},
	},
}

-- What legacyImported.ConnoisseurDB holds once the old import brought the account over.
local CONNOISSEUR_IMPORTED = { [2] = true, declined = true }

-- The account keys Good to Go keeps its own of; restocker is merged instead.
local CONNOISSEUR_ACCOUNT_SKIPPED = { restocker = true, legacyImported = true, handover = true }

-- Each When to Use dropdown (<prefix>Mode) and the boxes its old mode leaves unticked.
local CONNOISSEUR_USE_WHEN_PREFIXES = { "conjuredFirst", "petBuffFood" }
local CONNOISSEUR_UNTICKED_BY_MODE = {
	solo = { "party", "raid", "battleground" },
	party = { "solo" },
	raid = { "solo", "party" },
}

local CONNOISSEUR_REMINDER_MODE_KEYS = { "restockReminderMode", "merchantReminderMode", "bankReminderMode" }

local function CopyValue(value)
	if type(value) ~= "table" then
		return value
	end
	local copy = {}
	for key, inner in pairs(value) do
		copy[key] = CopyValue(inner)
	end
	return copy
end

---@return boolean
local function WasConnoisseurImported()
	local imported = ns.db.global.legacyImported
	return type(imported) == "table" and CONNOISSEUR_IMPORTED[imported.ConnoisseurDB] == true
end

-- Every account key but the skipped ones, old wins; the Restock Lists merge by name.
---@param data table
---@return nil
local function ApplyConnoisseurAccount(data)
	if WasConnoisseurImported() or type(data.global) ~= "table" then
		return
	end
	local old, global = data.global, ns.db.global
	for key, value in pairs(old) do
		if not CONNOISSEUR_ACCOUNT_SKIPPED[key] then
			global[key] = CopyValue(value)
		end
	end
	if type(old.restocker) == "table" then
		global.restocker = type(global.restocker) == "table" and global.restocker or {}
		local restocker = global.restocker
		for key, value in pairs(old.restocker) do
			if key ~= "lists" then
				restocker[key] = CopyValue(value)
			end
		end
		restocker.lists = type(restocker.lists) == "table" and restocker.lists or {}
		for name, list in pairs(type(old.restocker.lists) == "table" and old.restocker.lists or {}) do
			restocker.lists[name] = CopyValue(list)
		end
		for _, key in ipairs(CONNOISSEUR_REMINDER_MODE_KEYS) do
			restocker[key] = ns.REMINDER_SIMPLE
		end
	end
	-- Connoisseur's Poisons macro was on by default, so an unset entry meant on.
	if type(global.enabledMacros) ~= "table" then
		global.enabledMacros = {}
	end
	if global.enabledMacros["Poisons"] == nil then
		global.enabledMacros["Poisons"] = true
	end
end

--[[
    The profile this character used in Connoisseur, saved under its real name
    as Good to Go saves it, over this profile key by key: old wins, and keys
    only Good to Go has stay.
]]
---@param data table
---@param oldProfileName string
---@return nil
local function ApplyConnoisseurProfile(data, oldProfileName)
	if WasConnoisseurImported() or type(data.profiles) ~= "table" then
		return
	end
	local ownProfileKey = ns.GetCharacterProfileName()
	local old = data.profiles[oldProfileName]
	if type(old) ~= "table" then
		return
	end
	local profile = ns.db.profile
	for key, value in pairs(old) do
		if ns.DATABASE_DEFAULTS.profile[key] ~= nil then
			profile[key] = CopyValue(value)
		end
	end
	for _, prefix in ipairs(CONNOISSEUR_USE_WHEN_PREFIXES) do
		local mode = old[prefix .. "Mode"]
		if mode ~= nil then
			local boxes = {}
			for _, context in ipairs(ns.GROUP_CONTEXTS) do
				boxes[context] = true
			end
			-- An unknown mode reads as always, as the old dropdown read it.
			for _, context in ipairs(CONNOISSEUR_UNTICKED_BY_MODE[mode] or {}) do
				boxes[context] = false
			end
			profile[prefix .. "In"] = boxes
			profile[prefix .. "Level"] = (mode == "leveling" or mode == "maxlevel") and mode or "any"
		end
	end
	-- Use Food & Water in Potion Macros is one checkbox per potion macro now.
	if old.potionsUseFoodAndWater ~= nil then
		profile.potionsUseFood = old.potionsUseFoodAndWater == true
		profile.potionsUseWater = old.potionsUseFoodAndWater == true
	end
	-- The Restock List this profile used becomes this character's choice, once the account step has brought it.
	local restocker = ns.db.global.restocker
	local lists = type(restocker) == "table" and restocker.lists
	if ownProfileKey and type(old.restockList) == "string" and type(lists) == "table" and lists[old.restockList] then
		restocker.listChoices = type(restocker.listChoices) == "table" and restocker.listChoices or {}
		restocker.listChoices[ownProfileKey] = old.restockList
	end
end

---@return nil
local function TakeOverConnoisseur()
	ns.HandoverKit.TakeOver({
		folder = CONNOISSEUR_FOLDER,
		title = "Connoisseur & Restocker",
		savedVariables = "ConnoisseurDB",
		db = ns.db,
		defaults = CONNOISSEUR_DEFAULTS,
		charKey = ns.GetCharacterProfileName(),
		applyAccount = ApplyConnoisseurAccount,
		applyProfile = ApplyConnoisseurProfile,
	})
end

--[[
    One account-wide SavedVariable managed by AceDB-3.0, Per-Character: every
    character lands on a profile of its own, named as AceDB names the
    character (its first name and surname on WoW Forever, "Name - Realm" on
    every other flavor). What differs by character rides the profile; what the whole
    account shares -- the Restock Lists, every character's inventory, which
    macros exist, Buff Duty's settings, presentation -- lives on
    ns.db.global, each with its reason (see Data/Default-Settings.lua).
]]
local function InitializeDatabase()
	--[[
	    MIGRATION (remove after 2026-12-13): Send Messages In keeps a whispering account's client language. Before
	    the Connoisseur handover, so only what Good to Go itself saved counts.
	]]
	MigrateMessageLanguage()

	-- MIGRATION (remove after 2026-12-19): an account that had Good to Go keeps its Poisons macro.
	KeepPoisonsMacro()

	-- MIGRATION (remove after 2027-01-11): Use Food & Water in Potion Macros onto its two checkboxes.
	SplitPotionFoodAndWater()

	ns.db = LibStub("AceDB-3.0"):New(ns.SAVED_VARIABLES_NAME, ns.DATABASE_DEFAULTS)
	PruneOtherClientCharacters()
	UseOwnProfileWhenUnnamed()
	-- After the profile switch above, so the profile step lands on this character's own profile.
	TakeOverConnoisseur()

	-- MIGRATION (remove after 2026-12-13): stamps the account so MigrateMessageLanguage runs once, fresh installs included.
	ns.db.global.messageLanguageMigrated = true
	-- MIGRATION (remove after 2026-12-19): stamps the account so KeepPoisonsMacro runs once, fresh installs included.
	ns.db.global.poisonsDefaultMigrated = true

	--[[
	    MIGRATION (remove after 2026-12-13): every restock reminder back onto Simple, once. Tested for: a /reload
	    doesn't load files added to the TOC since the game started, so after an update with the game running this
	    file's absent until a restart, and the move waits for it.
	]]
	if ns.MoveRestockRemindersOntoSimple then
		ns.MoveRestockRemindersOntoSimple()
	end

	for _, message in ipairs({ "OnProfileChanged", "OnProfileReset", "OnProfileCopied" }) do
		ns.db.RegisterCallback(ns, message, "ApplyProfile")
	end
end

--[[
    A profile switch, copy or reset swaps every per-character setting at once.
    Settings read live from the database update themselves; each feature
    re-applies what it applied imperatively (macro bodies, aura tracking), the
    mini-map button re-reads its saved table, and every open options panel,
    the menu and the button's icon redraw through ns.RefreshSettings. The
    Restock List in use is the character's own choice, not the profile's, so
    a switch leaves it alone.
]]
function ns:ApplyProfile()
	if ns.ApplyConsumableMacrosProfile then
		ns.ApplyConsumableMacrosProfile()
	end
	if ns.ApplyBuffDutyProfile then
		ns.ApplyBuffDutyProfile()
	end
	if ns.ApplySpellbookProfile then
		ns.ApplySpellbookProfile()
	end
	ns:ApplyMinimapButton()
	ns.RefreshSettings()
end

--------------------------------------------------------------------------------
-- Welcome Message
--------------------------------------------------------------------------------

-- Once per session: PLAYER_ENTERING_WORLD refires on every loading screen.
local welcomePrinted = false

function ns:PrintWelcome()
	if welcomePrinted then
		return
	end
	welcomePrinted = true
	if ns.db.global.showWelcome then
		ns:PrintMessage(L["CHAT_LOADED"]:format(ns.Version))
	end
	ns.OfferReplacedReload()
end

--------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------

--[[
    PLAYER_LOGIN is the only place the database initializes: the earliest safe
    point (SavedVariables are loaded) and before the first
    PLAYER_ENTERING_WORLD, which refires on every loading screen. The panels
    register right after, since the Profiles panel binds to ns.db, and only
    then does each module hear PLAYER_LOGIN. None of this touches a protected
    function, so it runs even when the player logs in mid-combat.
]]
eventFrame:SetScript("OnEvent", function(_, event, ...)
	-- Diagnostics event-log tap; the boolean is read first so logging-off is free.
	if ns.diagnostics.logging then
		ns:LogEvent(event, ...)
	end

	if event == "PLAYER_LOGIN" then
		ns.TurnOffReplacedAddons()
		InitializeDatabase()
		ns.RegisterOptionsPanels()
		-- The one mini-map button every feature shares; LibDBIcon reads its saved position from ns.db.
		ns.RegisterMinimapIcon()
	elseif event == "PLAYER_ENTERING_WORLD" then
		ns:PrintWelcome()
	elseif event == "PLAYER_LOGOUT" then
		SaveProfileChoiceWhenUnnamed()
	end

	local unit = ...
	for _, module in ipairs(modules) do
		local subscription = module.events[event]
		if subscription == true or (subscription and subscription[unit]) then
			module.dispatch(event, ...)
		end
	end
end)

for event in pairs(CORE_EVENTS) do
	eventFrame:RegisterEvent(event)
end
