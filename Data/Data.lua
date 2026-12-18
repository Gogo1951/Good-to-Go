local ADDON_NAME, ns = ...

ns.L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)
ns.Data = {}

local L = ns.L
local Data = ns.Data

--------------------------------------------------------------------------------
-- Identity
--------------------------------------------------------------------------------

ns.ADDON_TITLE = L["ADDON_TITLE"]

-- Must match every TOC's ## SavedVariables line.
ns.SAVED_VARIABLES_NAME = "GoodToGoDB"

--[[
    The add-ons Good to Go replaces that report every low rank twice if both
    run, by installed folder (Rank Sentinel under either folder name it has
    shipped with, Data.RANK_WATCH.STANDALONE_FOLDERS).
    Features/Replaced-Addons.lua turns any of them that is
    running off at login and offers a reload. This is no migration and has no end date: a
    player can install Good to Go, or turn the old add-on back on, at any
    time. Connoisseur & Restocker is taken over by Handover-Kit instead
    (Features/Core.lua).
]]
ns.REPLACED_ADDONS = { "Rank-Sentinel", "RankSentinel" }

--------------------------------------------------------------------------------
-- Brand Colors
--------------------------------------------------------------------------------

--[[
    Raw hex palette. Features/Utilities.lua derives the |cff-prefixed COLORS
    table and the ns.GetColor accessor from this, keeping Data files logic-free.
]]
ns.PALETTE = {
	TITLE = "FFD100", -- Gold: Titles, Headers, Section Names, Field Titles
	INFO = "00BBFF", -- Blue: Interactions, Toggles, Links, Keybinds, Slash Commands
	BODY = "FFFFFF", -- White: Descriptions, Options Body Text
	HELP = "CCCCCC", -- Silver: Pro Tips, Helper Text
	TEXT = "FFFFFF", -- White: Messages, Values, Spell Names
	ON = "33CC33", -- Green: On
	OFF = "CC3333", -- Red: Off (menus show Off in MUTED, never red)
	SEPARATOR = "AAAAAA", -- Gray: Separators, Dividers
	MUTED = "808080", -- Dark Gray: Meta-data, Version Numbers
	VALUE = "FFFF99", -- Light Yellow: What a Setting Is Set To, in a Menu
}

ns.SPELL_LINK_COLOR = "71D5FF" -- the client's own spell-link blue

--------------------------------------------------------------------------------
-- Class Colors
--------------------------------------------------------------------------------

ns.CLASS_COLORS = {
	DEATHKNIGHT = "C41E3A",
	DRUID = "FF7C0A",
	HUNTER = "AAD372",
	MAGE = "3FC7EB",
	MONK = "00FF96",
	PALADIN = "F48CBA",
	PRIEST = "FFFFFF",
	ROGUE = "FFF468",
	SHAMAN = "0070DD",
	WARLOCK = "8788EE",
	WARRIOR = "C69B6D",
}

--------------------------------------------------------------------------------
-- Sample Names
--------------------------------------------------------------------------------

-- The house roster the Example lines name, by class; proper names, the same in every locale.
ns.SAMPLE_NAMES = {
	DRUID = "Aero",
	HUNTER = "Spek",
	MAGE = "Portalrico",
	PALADIN = "Aiek",
	PRIEST = "Katz",
	ROGUE = "Fathom",
	SHAMAN = "Xoya",
	WARLOCK = "Rodlock",
	WARRIOR = "Prima",
}

--[[
    The pets the Example lines name: a hunter's pet by its own name, a proper
    name the same in every locale, and a warlock's demon by its kind, the
    client's name for its creature family (ns.IMP_CREATURE_FAMILY_ID).
]]
ns.SAMPLE_PET_NAME = "Fluffy"

--------------------------------------------------------------------------------
-- URLs
--------------------------------------------------------------------------------

ns.LINKS = {
	CURSEFORGE = "https://www.curseforge.com/wow/addons/good-to-go",
	GITHUB = "https://github.com/Gogo1951/Good-to-Go",
	DISCORD = "https://discord.gg/eh8hKq992Q",
	WAGO = "https://addons.wago.io/addons/good-to-go",
}

--------------------------------------------------------------------------------
-- Messages
--------------------------------------------------------------------------------

--[[
    SendChatMessage rejects a longer body outright, and the ceiling is bytes: a
    non-Latin locale spends 2-3 of them per character.
]]
ns.CHAT_MESSAGE_MAX_LENGTH = 255

--[[
    {rt1} Star, {rt2} Circle, {rt3} Diamond, {rt4} Triangle,
    {rt5} Moon, {rt6} Square, {rt7} Cross, {rt8} Skull
]]
ns.TARGET_MARKER = "{rt1}" -- Star

--[[
    The ceiling every macro body is trimmed against. The unit is unconfirmed:
    Blizzard's macro edit box caps with letters="255" while the chat box uses
    SetMaxBytes, so the two may not agree. Every guard therefore measures #body
    in BYTES, which is never smaller than a character count and so holds under
    either reading -- never convert one to a character count. ruRU is the
    overflow canary.
]]
ns.MACRO_BODY_MAX_LENGTH = 255

--------------------------------------------------------------------------------
-- AceConfig Registry Names
--------------------------------------------------------------------------------

--[[
    Stable AceConfig appName per options panel, derived from ADDON_NAME. Read by
    Options/*.lua for RegisterOptionsTable / AddToBlizOptions. Never localized,
    never built inline. Listed in the order the panels appear in Blizzard's
    tree (see ns.RegisterOptionsPanels).
]]
ns.OPTIONS_REGISTRY = {
	General = ADDON_NAME .. "_General",

	-- Each feature's panel, then its sub-panels, in the root panel's Features order
	BuffDuty = ADDON_NAME .. "_BuffDuty",
	BuffDutyBuffs = ADDON_NAME .. "_BuffDutyBuffs",
	BuffDutySelfBuffs = ADDON_NAME .. "_BuffDutySelfBuffs",
	BuffDutyFood = ADDON_NAME .. "_BuffDutyFood",
	BuffDutyWeaponBuffs = ADDON_NAME .. "_BuffDutyWeaponBuffs",
	BuffDutyScrolls = ADDON_NAME .. "_BuffDutyScrolls",
	BuffDutyMageScrolls = ADDON_NAME .. "_BuffDutyMageScrolls",
	BuffDutyElixirs = ADDON_NAME .. "_BuffDutyElixirs",
	BuffDutyOther = ADDON_NAME .. "_BuffDutyOther",
	Restocker = ADDON_NAME .. "_Restocker",
	Spellbook = ADDON_NAME .. "_Spellbook",
	AbilityAlerts = ADDON_NAME .. "_AbilityAlerts",
	Macros = ADDON_NAME .. "_Macros",
	FoodDrinks = ADDON_NAME .. "_FoodDrinks",
	PotionsManaGems = ADDON_NAME .. "_PotionsManaGems",
	Bandages = ADDON_NAME .. "_Bandages",
	Healthstone = ADDON_NAME .. "_Healthstone",
	Explosives = ADDON_NAME .. "_Explosives",
	FishingLure = ADDON_NAME .. "_FishingLure",
	ClassMacros = ADDON_NAME .. "_ClassMacros",
	IgnoreList = ADDON_NAME .. "_IgnoreList",
	RankWatch = ADDON_NAME .. "_RankWatch",
	RankWatchTracked = ADDON_NAME .. "_RankWatchTracked",
	RankWatchIgnored = ADDON_NAME .. "_RankWatchIgnored",
	InventoryReport = ADDON_NAME .. "_InventoryReport",
	ReadinessReport = ADDON_NAME .. "_ReadinessReport",
	CurrencyReplenish = ADDON_NAME .. "_CurrencyReplenish",

	Profiles = ADDON_NAME .. "_Profiles",
	FeedbackSupport = ADDON_NAME .. "_FeedbackSupport",
	Diagnostics = ADDON_NAME .. "_Diagnostics",
}

--------------------------------------------------------------------------------
-- Options Widgets
--------------------------------------------------------------------------------

--[[
    dialogControl names for the add-on's own AceGUI widgets, each registered in
    Options/Options-Widgets.lua, which builds them. Derived from ADDON_NAME so none
    can collide with another add-on's widget of the same shape.

      ICON_CHECKBOX_WIDGET_TYPE  The stock checkbox with a gap between its icon
                                 and its label, cleared again where there is no
                                 stock checkbox to build on.
]]
ns.ICON_CHECKBOX_WIDGET_TYPE = ADDON_NAME .. "_IconCheckBox"

--------------------------------------------------------------------------------
-- Icons
--------------------------------------------------------------------------------

-- Interface\Icons\INV_Misc_QuestionMark
ns.QUESTION_MARK_ICON = 134400

-- The glyphs are white, tinted where they're used.
ns.ICON_ADDON = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Spellbook"
ns.TEXTURE_GEAR = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Gear"

-- White, tinted where it's used.
ns.TEXTURE_RANK_ARROW = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Rank-Arrow"

ns.ICON_RESTOCKER = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Restocker"

--------------------------------------------------------------------------------
-- Consumable Macros & Restocker
--------------------------------------------------------------------------------

-- The sections from here to Spellbook are Consumable Macros & Restocker's.

--------------------------------------------------------------------------------
-- Restock Window Colors
--------------------------------------------------------------------------------

--[[
    The Restock window's own UI states, which no brand color names. Raw hex like
    ns.PALETTE; the window's files convert them with ns.HexToRGB.

    Red is kept for errors. A Keep amount the bags are short of is not one,
    so it is yellow: the brand gold's hex, held as a role of its own so the
    mark can change without the headings following it.

    Bank and Merchant each tint their band: a bright label over soft captions,
    so the columns read as two groups at a glance. Neither is INFO's blue or
    ON's green, which mean interactive and on.
]]
ns.RESTOCKER_WINDOW_COLORS = {
	KEEP_SHORT = "FFD100", -- Yellow: A Keep Amount the Bags Are Short Of
	BANK_LABEL = "39D5FF", -- Sky Blue: The Bank Band's Name
	BANK_CAPTION = "8BC7D8", -- Soft Blue: Column Headings Under Bank
	MERCHANT_LABEL = "7EE06A", -- Spring Green: The Merchant Band's Name
	MERCHANT_CAPTION = "A9D39E", -- Soft Green: Column Headings Under Merchant
}

--------------------------------------------------------------------------------
-- Ignore List Scopes
--------------------------------------------------------------------------------

--[[
    The Ignore List panel names one scope per list on the account. Every scope
    but one is an AceDB profile name (a character's, or one the player typed),
    so the Global list needs a key that no profile can collide with -- hence
    the asterisks, which no character's name can hold and nobody types as a
    profile name. Read by ns.GetIgnoreListForScope in Features/Macros-for-Consumables/Ignore-List.lua.
]]
ns.IGNORE_SCOPE_GLOBAL = "**global**"

--------------------------------------------------------------------------------
-- Macro Configuration
--------------------------------------------------------------------------------

-- label: localized display name plugged into MESSAGE_NO_ITEM by GtGNoItem.
ns.MACRO_CONFIG = {
	["Bandage"] = { macro = ns.L["MACRO_BANDAGE"], label = ns.L["LABEL_BANDAGE"] },
	["Explosive"] = { macro = ns.L["MACRO_EXPLOSIVES"], label = ns.L["LABEL_EXPLOSIVE"] },
	["Food"] = { macro = ns.L["MACRO_FOOD"], label = ns.L["LABEL_FOOD"] },
	["Health Potion"] = { macro = ns.L["MACRO_HEALTH_POTION"], label = ns.L["LABEL_HEALTH_POTION"] },
	["Healthstone"] = { macro = ns.L["MACRO_HEALTHSTONE"], label = ns.L["LABEL_HEALTHSTONE"] },
	["Mana Gem"] = { macro = ns.L["MACRO_MANA_GEM"], label = ns.L["LABEL_MANA_GEM"] },
	["Mana Potion"] = { macro = ns.L["MACRO_MANA_POTION"], label = ns.L["LABEL_MANA_POTION"] },
	["Soulstone"] = { macro = ns.L["MACRO_SOULSTONE"], label = ns.L["LABEL_SOULSTONE"] },
	["Water"] = { macro = ns.L["MACRO_WATER"], label = ns.L["LABEL_WATER"] },
	["Feed Pet"] = { macro = ns.L["MACRO_FEED_PET"], label = ns.L["LABEL_PET_FOOD"] },
	["Poisons"] = { macro = ns.L["MACRO_POISONS"], label = ns.L["LABEL_POISON"] },
	-- No label: it skips a step it has nothing for, so it never prints MESSAGE_NO_ITEM.
	["Fishing Lure"] = { macro = ns.L["MACRO_FISHING_LURE"] },
}

--[[
    Ranked /use lines, so a press falls through to the next-best item once
    the best runs out mid-combat, where macros can't be rewritten. Only safe
    for categories whose items share one cooldown, so a press uses one item.
]]
ns.MULTI_USE_MAX_ITEMS = 3

ns.MULTI_USE_MACRO_TYPES = {
	["Health Potion"] = true,
	["Healthstone"] = true,
	["Mana Gem"] = true,
	["Mana Potion"] = true,
}

--[[
    Number of free General macro slots Consumable Macros leaves untouched for the
    player. At 0 nothing is reserved, so macro creation pauses only when the
    General macro book is completely full. When it pauses, a once-per-session
    chat message fires and creation resumes automatically once a slot frees
    up. See ns.TryCreateMacro in Macros/Writer.lua.
]]
ns.MACRO_SLOT_CUSHION = 0

--------------------------------------------------------------------------------
-- DruidMacroHelper Integration
--------------------------------------------------------------------------------

ns.DRUID_MACRO_HELPER_TYPES = {
	["Health Potion"] = true,
	["Mana Potion"] = true,
	["Healthstone"] = true,
}

--[[
    From DruidMacroHelper's own example macros. MP skips the mana check: the
    whole point of a mana pot is that the druid is OOM.
]]
ns.DRUID_MACRO_HELPER_GUARDS = {
	["Health Potion"] = { "/dmh start", "/dmh cd pot" },
	["Healthstone"] = { "/dmh start", "/dmh cd hs" },
	["Mana Potion"] = { "/dmh stun gcd cd pot" },
}

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

--[[
    Canned chat messages the macro bodies can fire via `/run GtGTip("key")`.
    GtGTip (in Features/Macros-for-Consumables/Macros/Runtime.lua) consults two tables:
      ns.TIP_MESSAGES        → static message text
      ns.MISSING_SPELL_MESSAGE_IDS → spell IDs (the flavor folder's Conjure-Spells file) that
                                   GtGTip resolves at print time
                                   via C_Spell.GetSpellName, producing "You don't
                                   currently know <Localized Spell Name>."
    A key the flavor folder leaves out, or a spell ID the current client
    doesn't know, resolves to nil, so GtGTip silently skips the print
    rather than naming a spell the player will never see. The noPetSkills tip
    names four pet spells, so Runtime.lua builds it at print time too.
]]
ns.TIP_MESSAGES = {
	noPetFood = ns.L["TIP_PET_NO_FOOD"],
	noHandPoison = ns.L["TIP_NO_HAND_POISON"],
	fishingAllSet = ns.L["FISHING_ALL_SET"],
}

--------------------------------------------------------------------------------
-- Group Contexts and Level Filters
--------------------------------------------------------------------------------

--[[
    The four places a group setting can tick, in the order every panel draws
    them: Solo, Party, Raid, Battleground (ns.GetGroupContext says which one
    the player is in). A setting saves one boolean per context under these
    keys, and its labels are GROUP_CONTEXT_<KEY> in the locale.
]]
ns.GROUP_CONTEXTS = { "solo", "party", "raid", "battleground" }

--[[
    The level filter a consumable's When to Use adds beneath its checkboxes:
    any level, below the client's max level, or at it. It can only switch off
    a context the checkboxes leave on (ns.IsUseWhenActive).
]]
ns.LEVEL_FILTER_ORDER = { "any", "leveling", "maxlevel" }

--------------------------------------------------------------------------------
-- Restock Reminders
--------------------------------------------------------------------------------

--[[
    A mode rather than a boolean, so the option reads as a choice and a third
    level could be added without another setting.
]]
ns.REMINDER_SIMPLE = "simple"
ns.REMINDER_VERBOSE = "verbose"

--[[
    What "low" means to the reminders, as a percentage of a row's Keep amount:
    an item counts as low while the bags hold less than this share of it, and
    as out at none. Anything at or above the line is left out of the reminders
    entirely, so a list that is merely topped-off-short stays quiet. 100 counts
    any shortfall at all. The merchant restock ignores it and still buys every
    row up to its full amount. Ships at 80 (Data/Default-Settings.lua).
]]
ns.RESTOCK_LOW_THRESHOLDS = { 50, 60, 70, 80, 90, 100 }

-- Built from ADDON_NAME so renaming the add-on folder cannot break the path.
ns.RESTOCK_ALERT_SOUND = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Sounds\\Low-Battery.ogg"

--------------------------------------------------------------------------------
-- Gold Reserve
--------------------------------------------------------------------------------

--[[
    The amounts, in whole gold, the Restocker panel's Gold Reserve dropdown
    offers: the Fibonacci run, so the steps widen as a purse does, from the
    1 gold the setting ships on to 55. The merchant restock never spends below
    the one chosen (Features/Restocker/Restocker-Merchant.lua).
]]
ns.GOLD_RESERVE_AMOUNTS = { 1, 2, 3, 5, 8, 13, 21, 34, 55 }

--[[
    The counts the Restocker panel's Offer a Substitute dropdown offers:
    a food missing from a vendor is substituted only while the bags hold fewer
    than the one chosen (Features/Restocker/Restocker-Substitute-Food.lua).
]]
ns.SUBSTITUTE_FOOD_THRESHOLDS = { 1, 5, 10, 20 }

--[[
    The gold coin, written after an amount the way the game writes money, so
    the reserve reads the same in the dropdown and in chat, in every locale.
]]
ns.GOLD_ICON = "|TInterface\\MoneyFrame\\UI-GoldIcon:0:0:2:0|t"

--------------------------------------------------------------------------------
-- Reputation Standings
--------------------------------------------------------------------------------

--[[
    `value` is the item.reaction
    code the merchant logic compares against UnitReaction(vendor) -- 0 means "no
    requirement". `discount` is the standard Classic faction-vendor price saving for
    that standing, shown for reference (it is informational, not enforced here).
    "Neutral" is omitted: requiring Neutral is the same as no requirement ("Any"), since
    you can already buy from any vendor you're at least Neutral with. Labels come from
    ns.GetStandingLabel, which reads the client's own standing names.
]]
ns.REPUTATION_STANDINGS = {
	{ value = 0, discount = 0 },
	{ value = 5, discount = 5 },
	{ value = 6, discount = 10 },
	{ value = 7, discount = 15 },
	{ value = 8, discount = 20 },
}

--------------------------------------------------------------------------------
-- Pet Diets
--------------------------------------------------------------------------------

--[[
    Maps diet names from GetPetFoodTypes() to internal diet IDs. The API
    returns LOCALIZED names ("Fleisch" on deDE), so the localized names from
    the L["DIET_*"] locale keys are layered on top of the English baseline.
    The English rows add no match of their own, since an untranslated DIET_*
    key already falls back to English; they stay because the Starter List
    categories look diet IDs up by English name.
]]
ns.PET_DIET_MAP = {
	["Meat"] = 1,
	["Fish"] = 2,
	["Bread"] = 3,
	["Cheese"] = 4,
	["Fruit"] = 5,
	["Fungus"] = 6,
}

ns.PET_DIET_MAP[ns.L["DIET_MEAT"]] = 1
ns.PET_DIET_MAP[ns.L["DIET_FISH"]] = 2
ns.PET_DIET_MAP[ns.L["DIET_BREAD"]] = 3
ns.PET_DIET_MAP[ns.L["DIET_CHEESE"]] = 4
ns.PET_DIET_MAP[ns.L["DIET_FRUIT"]] = 5
ns.PET_DIET_MAP[ns.L["DIET_FUNGUS"]] = 6

--------------------------------------------------------------------------------
-- Rogue Poison Groups
--------------------------------------------------------------------------------

--[[
    The canonical group numbering, keyed off by the poison tables and by the
    Starter List. A group's name is the client's own name for its first item
    (ns.GetPoisonGroupName), so no string here names one.
]]
ns.POISON_GROUPS = {
	ANESTHETIC = 1,
	CRIPPLING = 2,
	DEADLY = 3,
	INSTANT = 4,
	MIND_NUMBING = 5,
	WOUND = 6,
	SEBACIOUS = 7,
	NUMBING = 8,
	ATROPHIC = 9,
	OCCULT = 10,
}

--------------------------------------------------------------------------------
-- Scroll Scan Priority
--------------------------------------------------------------------------------

ns.SCROLL_CHECK_ORDER = {
	"Agility",
	"Strength",
	"Protection",
	"Intellect",
	"Spirit",
	"Stamina",
}

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The sections from here to Buff Duty are the Spellbook's.

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

ns.MACRO_NAME_PREFIX = "-" -- so the add-on's macros sort together in /macro
-- With the prefix it fills WoW's 16 bytes, past which CreateMacro truncates and a lookup by name would miss it.
ns.MACRO_NAME_MAX_LENGTH = 16 - #ns.MACRO_NAME_PREFIX

--------------------------------------------------------------------------------
-- Parchment Colors
--------------------------------------------------------------------------------

-- Near black, so it reads on the light parchment.
ns.INK_COLOR = { 0.169, 0.106, 0.043 }
-- Secondary text: about 5:1 on the parchment, lighter than the main ink; opaque so it also works as a |c code.
ns.FADED_INK_COLOR = { 0.34, 0.27, 0.18 }
--[[
    Forever's page art darkens to orange-brown along the top and outer edges,
    where each page's first header sits, and swallows any mid-tone ink (a
    darkened gold read 1.05:1). A deep oxblood stays nearly as dark as the
    spell ink and sets headers apart by hue.
]]
ns.HEADER_INK_COLOR = { 0.30, 0.06, 0.03 }
ns.LABEL_INK_COLOR = ns.HEADER_INK_COLOR

--[[
    The What's Next? tabs' status inks, by status (ns.WHATS_NEXT_STATUSES and
    ns.WHATS_NEXT_PET_STATUSES): the game's green, blue, red and orange
    darkened until they read on the parchment, a muted purple for talents not
    taken, teal for a pet ability ready to teach, and Known and another pet
    family's abilities in faded ink. The Pet Spell Book's abilities are in
    plain ink and its passives faded (ns.PET_SPELLBOOK_STATUSES).
]]
ns.WHATS_NEXT_INKS = {
	AVAILABLE = { 0.05, 0.42, 0.05 },
	SOON = { 0.08, 0.28, 0.6 },
	LATER = { 0.62, 0.09, 0.05 },
	MISSING = { 0.62, 0.33, 0 },
	TALENT = { 0.4, 0.2, 0.55 },
	TEACH = { 0, 0.4, 0.42 },
	OTHER = ns.FADED_INK_COLOR,
	ABILITY = ns.INK_COLOR,
	PASSIVE = ns.FADED_INK_COLOR,
	KNOWN = ns.FADED_INK_COLOR,
}

-- Full brightness, for the dark frame.
ns.WHATS_NEXT_BRIGHT = {
	AVAILABLE = "1EFF00",
	SOON = "71C4FF",
	LATER = "FF3B30",
	MISSING = "FF9A1F",
	TALENT = "C59BFF",
	TEACH = "33E6D9",
	OTHER = "9D9D9D",
	ABILITY = "FFFFFF",
	PASSIVE = "9D9D9D",
	KNOWN = "9D9D9D",
}

--[[
    The macro menu's rank rows and the macro button's Learn Rank note: green
    for a rank the character could have now and doesn't, the one thing to go
    and fix; gray for one not yet learnable, since a level still to come isn't
    an error. Keys are ns.RankState's; a known rank shows no note there.
]]
ns.SPELL_RANK_COLORS = { KNOWN = "TEXT", LEARNABLE = "ON", NOT_YET = "MUTED" }
ns.SPELL_RANK_NOTE_COLORS = { LEARNABLE = "ON", NOT_YET = "MUTED" }
-- A spell's Ranks tooltip: one color for every rank, so its state reads by its words ("Known", "Level 38").
ns.SPELL_RANK_LINE_LABEL_COLOR = "BODY"
ns.SPELL_RANK_LINE_VALUE_COLOR = "TEXT"
-- The arrow beside the rank the tooltip is about.
ns.SPELL_RANK_SELECTED_COLOR = "INFO"

--[[
    Dark leather beside the parchment, so the docked panels read as part of the window.
    Raw hex like ns.PALETTE, converted with ns.HexToColorList for both docked panels
    in Features/Enhanced-Spellbook/Macro-Builder/Panel-Widgets.lua.
]]
ns.CONDITIONALS_COLORS = {
	PANEL_FILL = "2A241C",
	PANEL_EDGE = "4D4232",
	ROW_FILL = "1F1B15",
	ROW_EDGE = "3D3428",
	FIELD_FILL = "0C0C0E",
	FIELD_EDGE = "5A4D38",
	FOOTER_EDGE = "4A4A4F",
	MUTED_INK = "B8AB8E",
	ARROW_INK = "8A7D64",
	METER_TRACK = "2A2A2E",
}

--------------------------------------------------------------------------------
-- Buff Duty
--------------------------------------------------------------------------------

-- The sections from here to the end are Buff Duty's and Rank Watch's.

--------------------------------------------------------------------------------
-- Buff Duty Audiences
--------------------------------------------------------------------------------

-- Labels are BUFF_DUTY_AUDIENCE_*.
Data.BUFF_AUDIENCE = {
	OFF = "OFF",
	TANK = "TANK",
	HEALER = "HEALER",
	ALL = "ALL",
}
-- Off comes last, as in every list of choices (Style Guide → MENUS → Rows).
Data.BUFF_AUDIENCE_ORDER = { "TANK", "HEALER", "ALL", "OFF" }

-- Nothing to gain from melee attack power (rows marked noCasters, like Blessing of Might).
Data.CASTER_CLASSES = {
	MAGE = true,
	PRIEST = true,
	WARLOCK = true,
}

-- Classes with no mana, so a Buff Duty window row marked manaOnly skips them.
Data.NO_MANA_CLASSES = {
	DEATHKNIGHT = true,
	ROGUE = true,
	WARRIOR = true,
}

--------------------------------------------------------------------------------
-- Constants
--------------------------------------------------------------------------------

-- Seconds Buff Duty ignores the combat log after login and every loading screen.
Data.SAFETY_PAUSE = 3

--[[
    Rank Watch (Features/Rank-Watch/), the standalone Rank Sentinel add-on brought home.

    COMM_PREFIX stays the standalone Rank Sentinel add-on's own prefix, string.upper of its name, so Good to Go
    and anyone still running Rank Sentinel elect one whisperer between them and never both whisper.
    COMM_RELEASE is the version number sent with LEAD and JOIN: Rank Sentinel reads 999 as a development build
    equal to its own, so it never tells its players to update.

    TARGET_LEVEL_RANGE is the game's own rule for a buff cast on someone else: a rank lands only on a target no
    more than 10 levels below the rank's learn level, and the game picks the highest rank that fits by itself.
    A low rank on a low-level player is the game's choice, not the caster's, so it is never reported.
]]
Data.RANK_WATCH = {
	COMM_PREFIX = "RANKSENTINEL",
	COMM_RELEASE = 999,
	TARGET_LEVEL_RANGE = 10,
	METER_POLL = 15, -- seconds between damage meter reads on WoW Forever
	AFTER_COMBAT = 5, -- seconds after combat (or a release) before held whispers go out
	TARGET_BUSY_RETRY = 10, -- seconds before a whisper held for a target in combat is tried again
	PENDING_TTL = 15, -- seconds a cast of yours waits for its success
	JOIN_DELAY = 2, -- seconds after joining a group before asking who whispers
	STANDALONE_FOLDERS = { "Rank-Sentinel", "RankSentinel" },
}

--[[
    When a class, or pets, count as tanks on the Buff Duty window ("Count as
    Tanks"): NEVER, SOLO while you're not in a party or raid, or ALWAYS. Only
    for a player with no role of their own. TANK_WHEN_ORDER is the dropdown's
    order; the labels come from the locale (BUFF_DUTY_TANKS_*). Pets are
    stored under TANK_WHEN_PET beside the class tokens.
]]
Data.TANK_WHEN = {
	NEVER = "NEVER",
	SOLO = "SOLO",
	ALWAYS = "ALWAYS",
}
Data.TANK_WHEN_ORDER = { "NEVER", "SOLO", "ALWAYS" }
Data.TANK_WHEN_PET = "PET"

-- INSTANCE covers a dungeon, raid, battleground or arena.
Data.BUFF_DUTY_WHERE = {
	ALWAYS = "ALWAYS",
	INSTANCE = "INSTANCE",
}
Data.BUFF_DUTY_WHERE_ORDER = { "ALWAYS", "INSTANCE" }

-- Any saved value but OFF reads as on; the category's Show timing decides when it shows.
Data.SELF_REFRESH_OFF = "OFF"
Data.SELF_REFRESH_MISSING = 0
Data.SELF_REFRESH_CHOICES = { "OFF", 0, 10, 5, 3 }

-- In the order the window draws them.
Data.BUFF_DUTY_ROWS = { "self", "food", "weapons", "scrolls", "mageScrolls", "elixirs", "other" }
Data.BUFF_DUTY_ROW_WHEN = {
	ALWAYS = "ALWAYS",
	GROUP = "GROUP",
	RAID = "RAID",
}
Data.BUFF_DUTY_ROW_WHEN_ORDER = { "ALWAYS", "GROUP", "RAID" }

--[[
    The Self-Buffs types, each by its name's locale key: the Enhanced
    Spellbook's headings, Poisons, which it has none for, and Self Only, the
    plain self-buffs, so they aren't a second "Self-Buffs" under that heading.
    The window and the menus list them by name, A to Z.
]]
Data.BUFF_DUTY_SELF_TYPE_LABELS = {
	aspects = "CATEGORY_ASPECTS",
	auras = "CATEGORY_AURAS",
	blessings = "CATEGORY_BLESSINGS",
	buffs = "CATEGORY_BUFFS",
	forms = "CATEGORY_FORMS",
	pets = "CATEGORY_PETS",
	poisons = "STARTER_POPUP_POISONS_HEADER",
	seals = "CATEGORY_SEALS",
	self = "BUFF_DUTY_SELF_ONLY",
	threat = "CATEGORY_THREAT",
	utility = "CATEGORY_UTILITY",
}
-- A buff whose data names no selfType goes by its exclusive family, when the family is one of these.
Data.BUFF_DUTY_EXCLUSIVE_SELF_TYPES = { BLESSING = "blessings", PALADIN_AURA = "auras", ASPECT = "aspects" }

-- Which hands a class is offered is the data folder's call: a Classic Era shaman can't dual wield.
Data.WEAPON_HAND_SLOTS = { MAIN = 16, OFF = 17 }
Data.WEAPON_HAND_ORDER = { "MAIN", "OFF" }

--[[
    When Missing (0), or minutes left. No Off: the category has its own
    switch. 3 minutes is about the length of a boss fight.
]]
Data.BUFF_DUTY_ROW_SHOW_CHOICES = { 10, 5, 3, 1, 0 }
Data.BUFF_DUTY_ROW_SHOW_DEFAULT = 3

-- The Weapon Buffs panel's boxes for the items any class can use, in order (BUFF_DUTY_WEAPON_ITEMS' kind).
Data.WEAPON_ITEM_KINDS = { "OIL", "STONE", "LURE" }
-- A kind that only one hand can carry: a fishing pole is always two-handed, so a lure is main hand only.
Data.WEAPON_ITEM_KIND_HANDS = { LURE = { "MAIN" } }

--[[
    The temporary enchants a weapon holds side by side, each asked about on
    its own. On WoW Forever (ns.WEAPON_ENCHANTS_STACK) an IMBUE (a poison, a
    shaman imbue, a Firestone) sits beside a TEMPORARY oil or stone. Every other client has the one slot, and
    everything goes in TEMPORARY.
]]
Data.WEAPON_LAYERS = { IMBUE = "IMBUE", TEMPORARY = "TEMPORARY" }

-- Minutes.
Data.BUFF_DUTY_REFRESH_CHOICES = { 3, 5, 10 }

-- Percent of a solid background.
Data.BUFF_DUTY_OPACITY_CHOICES = { 0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100 }

-- Points. Rows stay Kit.ROW_HEIGHT and icons 20, so 16 is the largest that still fits a row.
Data.BUFF_DUTY_FONT_SIZE_CHOICES = { 10, 11, 12, 13, 14, 16 }
Data.BUFF_DUTY_FONT_SIZE_DEFAULT = 12
-- The saved font name that means the game's own font, as the window had before a font was picked.
Data.BUFF_DUTY_FONT_DEFAULT = ""

-- Seconds. Short on purpose: past a few seconds a stranger who buffed you has usually walked on.
Data.BUFF_DUTY_FAVOR_CHOICES = { 20, 40, 60 }
Data.BUFF_DUTY_FAVOR_MAX = 5

Data.BUFF_DUTY_ICON_SIZE = 20
-- Sized to the text rather than the buttons.
Data.BUFF_DUTY_LABEL_ICON_SIZE = 16
-- Every line under a heading sits this far in, so the list reads as a list. The maintainer's number.
Data.BUFF_DUTY_ROW_INDENT = 8
-- Refresh Under 50%: your target's buff is offered again at half its time. The maintainer's number.
Data.BUFF_DUTY_TARGET_REFRESH_FRACTION = 0.5
