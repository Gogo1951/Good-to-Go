local _, ns = ...

--------------------------------------------------------------------------------
-- Diagnostic Tools
--------------------------------------------------------------------------------

--[[
    Environment probing and state capture for bug reports, not unit tests. WoW's
    sandboxed Lua has no assertion runner, so everything here is read-only and
    side-effect free. The one exception is the explicit Taint Log button, which
    sets the taintLog CVar. Reports build only on a button press, never on load
    or panel open.
]]

--------------------------------------------------------------------------------
-- Runtime State
--------------------------------------------------------------------------------

--[[
    Runtime-only state. NOT a SavedVariable. File-scope init is correct here --
    the "initialize on PLAYER_LOGIN" rule applies only to SavedVariables, which
    don't exist until the client loads them. This is a plain namespace table, so
    it starts false at every login and is never persisted.

    outputs holds each report tab's one output box (settings, code, data,
    localization),
    status each report's last run state, and running the tab whose run is in
    flight, or nil.
]]
ns.diagnostics = ns.diagnostics
	or {
		enabled = false,
		logging = false,
		log = nil,
		outputs = {},
		status = {},
		running = nil,
	}

--------------------------------------------------------------------------------
-- Strings
--------------------------------------------------------------------------------

--[[
    Diagnostics strings are intentionally NOT localized. They are
    developer-facing troubleshooting text; translating them is wasted effort for
    zero player value. Every diagnostics string lives here as plain English, in
    the diagnostics files only -- never in Locales/. The one exception is the
    add-on's own display name (ns.ADDON_TITLE), which is the add-on's identity,
    not a diagnostics string.
]]
local TITLE = ns.ADDON_TITLE

ns.DiagnosticsStrings = {
	TAB = "Diagnostic Tools",
	WARNING = "These tools help diagnose problems and are meant for developers. They won't change how the add-on works, but their output includes technical details about your client and installed add-ons. Leave this off unless you're troubleshooting with someone.",
	ENABLE = "Enable Diagnostic Tools",
	ENABLE_DESCRIPTION = "Shows the tools below for this session only. Turning it off stops the event log and clears every report.",

	TAB_RUN_TESTS = "Run Tests",
	TAB_SETTINGS = "Settings",
	TAB_CODE = "Code",
	TAB_DATA = "Data",
	TAB_LOCALIZATION = "Localization",
	SECTION_SETTINGS = "Settings & Configuration",
	SECTION_CODE = "Code",
	SECTION_DATA = "Data",
	SECTION_LOCALIZATION = "Localization",

	RUN_TESTS_INTRO = "Live tools for catching a problem as it happens. Turn on what you need, reproduce the problem, then copy what they caught.",
	EVENT_LOG_TITLE = "Event Log",
	EVENT_LOG_INTRO = "Records the events "
		.. TITLE
		.. " listens to, in the order they fired, showing whether an event never fired, or fired and nothing happened.",
	EVENT_LOG_IDLE = "Not capturing.",
	EVENT_LOG_CAPTURING = "Capturing. Reproduce the problem, then press Stop.",
	EVENT_LOG_STOPPED = "Stopped: %s events captured.",
	EVENT_LOG_START = "Start",
	EVENT_LOG_START_DESCRIPTION = "Starts capturing " .. TITLE .. "'s events, replacing anything captured before.",
	EVENT_LOG_STOP = "Stop",
	EVENT_LOG_STOP_DESCRIPTION = "Stops capturing and keeps what was captured, ready to show.",
	EVENT_LOG_SHOW = "Show",
	EVENT_LOG_SHOW_DESCRIPTION = "Prints the captured events in the box below, ready to copy.",
	EVENT_LOG_PRIVACY = "The log includes the text of chat messages it catches, whispers too. Read it through before you paste it anywhere.",
	TAINT_TITLE = "Taint Log",
	TAINT_INTRO = 'Seeing "action blocked" or "interface action failed" errors? Turn this on and the game records the cause to a file. Send the file along with your bug report.',
	TAINT_STATE = "Taint logging is currently set to level %d (0 = off, 2 = verbose).",
	TAINT_ON = "Turn On",
	TAINT_ON_DESCRIPTION = "Sets taint logging to verbose, so the game writes taint to Logs\\taint.log. It stays on until you turn it off; reload your UI to capture taint from login onward.",
	TAINT_OFF = "Turn Off",
	TAINT_OFF_DESCRIPTION = "Turns taint logging off.",
	TAINT_HINT = "Find the file in your World of Warcraft folder under Logs\\taint.log.",
	GAME_TOOLS_TITLE = "In-Game Tools",
	GAME_TOOLS_INTRO = "WoW has some powerful tools built in! Type these into chat.",
	ETRACE_NAME = "Event Trace",
	ETRACE_DESCRIPTION = "Opens a live window listing every event the game fires, as it fires.",
	ETRACE_COMMAND = "/etrace",
	SCRIPT_ERRORS_NAME = "Console Errors",
	SCRIPT_ERRORS_DESCRIPTION = "Has the game pop up Lua errors as they happen. Type it again with 0 to turn it off.",
	SCRIPT_ERRORS_COMMAND = "/console scriptErrors 1",
	TOOLS_TITLE = "External Tools",
	TOOLS_INTRO = "Funkeh made a pair of add-ons that add-on developers rely on. Bug Grabber catches every Lua error with its full stack, and Bug Sack lets you read them and copy them into a bug report. Install both.",
	BUG_GRABBER_NAME = "Bug Grabber",
	BUG_GRABBER_DESCRIPTION = "Catches every Lua error the game throws.",
	BUG_GRABBER_URL = "https://www.curseforge.com/wow/addons/bug-grabber",
	BUG_SACK_NAME = "Bug Sack",
	BUG_SACK_DESCRIPTION = "Lets you browse caught errors and copy them out.",
	BUG_SACK_URL = "https://www.curseforge.com/wow/addons/bugsack",
	LINK_HINT = "Click in a box, press Ctrl+A, then Ctrl+C to copy it.",

	STOP = "Stop",
	STOP_DESCRIPTION = "Stops the run. Reports that finished stay in the box.",
	COPY_HINT = "Click in the box, press Ctrl+A to select it all, then Ctrl+C to copy.",
	OUTPUT_TITLE = "Output",

	SETTINGS_INTRO = "How " .. TITLE .. " is set up on this character, and what else is installed around it.",
	SETTINGS_RUN_ALL = "Run All Settings Reports",
	CODE_INTRO = "Whether every game event, game function and library "
		.. TITLE
		.. " relies on is present on this client.",
	CODE_RUN_ALL = "Run All Code Reports",
	DATA_INTRO = "Checks every spell, item and quest the add-on ships against this client. Paste a result into a spreadsheet and sort by STATUS to find what needs pruning.",
	DATA_RUN_ALL = "Validate All Data Files",
	LOCALIZATION_INTRO = "Playing in a language other than English and a name or prompt reads wrong? These show what your client calls everything "
		.. TITLE
		.. " names.",
	LOCALIZATION_RUN_ALL = "Run All Localization Reports",
	RUN_ALL_DESCRIPTION = "Runs %s, one after another.",

	EVENTS_TITLE = "Event Registration",
	EVENTS_DESCRIPTION = "Checks that every event " .. TITLE .. " listens to exists on this client.",
	EVENTS_ALL_PASS = "all register",
	EVENTS_SOME_FAIL = "%d failed to register",
	API_TITLE = "API Endpoints",
	API_DESCRIPTION = "Checks that every game function " .. TITLE .. " calls exists on this client.",
	OPTIONS_TABLES_TITLE = "Options Tables",
	OPTIONS_TABLES_DESCRIPTION = "Builds every "
		.. TITLE
		.. " options panel and checks it with AceConfig's validator, so a dropdown with no choices or another bad setting shows here instead of stopping the panel from opening.",
	OPTIONS_TABLES_ALL_PASS = "all validate",
	OPTIONS_TABLES_SOME_FAIL = "%d failed to validate",
	CONTEXT_TITLE = "Consumable Macros Context",
	CONTEXT_DESCRIPTION = "Shows every reason a macro can sit still: its switches, combat, the macro book, each macro's tab and body length, your group, level and skills, scroll buffs already on you, class and race extras, the Fishing Lure macro's gear, food and lure steps and whether it says you're all set, a replaced add-on's settings import, what the last scan picked, what the mini-map button's icon, rows and clicks would show and do, and the spells it checks.",
	SELECTION_TITLE = "Item Selection",
	SELECTION_DESCRIPTION = "Shows what each macro picked and which runners-up it beat, naming the ranking step that decided each one, every consumable in your bags with the gate that keeps it out, and any food, drink, potion or bandage in your bags that no macro knows. Runners-up are only kept while these tools are on, so trigger a rescan (loot something, or change zone) after turning them on.",
	RESTOCKER_TITLE = "Restocker Context",
	RESTOCKER_DESCRIPTION = "Shows where the Restocker and the Inventory Report stand: their switches, the list in use and its rows, the rows due an upgrade, what a merchant would buy and an open bank would move, your gold and bag space, open windows, items not yet loaded, the reminders, what one would name now and the sound settings that could silence them, the Staples offer, /restock and which handler runs it, the tooltip hook, the lines it would add and this character's record.",
	CURRENCY_REPLENISH_TITLE = "Currency Replenish Context",
	CURRENCY_REPLENISH_DESCRIPTION = "Shows where Currency Replenish stands: its switches, this character and the bank picked for your realm and faction, whether you're at a mailbox and which mail window the tab sits beside, the tab and the window, the bank's gold waiting in your inbox, the postage, what Send Excess or Replenish would mail now and why the button can't be pressed, and every character it can mail with their gold, what they keep and what's on its way.",
	READINESS_TITLE = "Readiness Report",
	READINESS_DESCRIPTION = "Shows whether the Readiness Report can run on a ready check or when you walk into a dungeon or raid (its switch, your group, restricted aura data, the event on this client, whether this dungeon already had its report and the chat frame it prints to), what it would print right now, what each line reads (buffs, weapon enchants, items carried, durability, gear), which of its switches are on, and its durability and expiring thresholds.",
	BUFF_DUTY_TITLE = "Buff Duty Context",
	BUFF_DUTY_DESCRIPTION = "Shows every switch and gate that can keep the Buff Duty window hidden, whether its Options flyout is open, each buff your class can give with who it's offered to, the ranks you know, their mana cost and whether the Buff Key would find it ready, your self buffs and a warrior's Bloodrage, each weapon with what fits it and what your bags hold for it, the Soulstone and who already carries one, your consumables (Well Fed's buff food, each scroll type, a Mage's scrolls with the level and Comprehension each needs, and your flasks or elixirs, what you carry, what you've turned off and why each shows or doesn't), each category's settings, the Buff Key's binding, anything overriding it, what its last press set it to cast, whether a cast, a spell awaiting a target or a meal is holding it back, and who it is passing over for now, the Raid Groups and Skip Offline Players choices, every group member, their pet and your target as the window reads them, who of them and you is PvP-flagged, with which of your buffs each has on or is missing, any campfire perk standing in for one and where the window counts one differently, what a pet or friendly NPC is held off or takes, which of a stranger target's buffs you'd ask them for, what Missing Party Buffs would show, and how many strangers Return the Favor is keeping.",
	PAGE_TITLE = "Page Context",
	PAGE_DESCRIPTION = "Shows your class and flavor, which spellbook the page attaches to, what hides its tab and where it sits, the class lists this client resolved, your spellbook's spells and what the page leaves out, every page setting and filter and the page showing, spells still waiting on data, the What's Next? and pet tabs, the ranks under spell tooltips, the key binding, and what the page lists in each section.",
	MACROS_TITLE = "Macro Context",
	MACROS_DESCRIPTION = "Shows whether the Spellbook is on, your free macro slots and whether a new macro can be made, whether the game's macro window is open, which macros the page made and for which character, any macro holding a page macro's name or tag, Conditionals rows and Cast Sequence steps left out, each Dynamic Rank macro with where it's placed and the units it ranks for, what's on your action bars, what Delete Macros would remove, the equipped items it offers, the Mute Errors sound settings, the trainer spells it recorded, with what an open trainer's window would add, whether Train All would show and what it would cost, and the new ranks waiting to go onto your action bars, and how many bar buttons Update Old Ranks on Your Bars would update.",
	RANK_WATCH_TITLE = "Rank Watch Context",
	RANK_WATCH_DESCRIPTION = "Shows every switch and gate that keeps Rank Watch quiet, who whispers for your group, how this client sees casts, what it watches and the casts already reported, who /gtg ignore would add, each group member's level and anything that would drop their casts, the rank your level allows for each of your abilities, and what Ability Alerts While Leveling would name at your next level.",
	VALIDATE_TITLE = "Validate Data: %s",
	VALIDATE_DESCRIPTION = "Checks every id in this data file against this client and exports the results as tab-separated text.",
	VALIDATE_PROGRESS = "%s / %s IDs",
	DISPLAY_TITLE = "Display Context",
	DISPLAY_DESCRIPTION = "Shows your screen size, UI scale, the mini-map button's saved position and whether its menu can open, the Buff Duty window's saved position, whether it is on screen and how solid its background is, where the Restock List and Staples windows sit, where the Currency Replenish tab and window sit beside the mail window, and where the spellbook, the page's tab, the page itself and its docked panels sit.",
	ADDONS_TITLE = "Other Add-ons",
	ADDONS_DESCRIPTION = "Lists every installed add-on with its version, and whether it is loadable or disabled.",
	SAVED_TITLE = "Saved Variables",
	SAVED_DESCRIPTION = "Prints " .. TITLE .. "'s saved settings and lists as readable text.",
	LIBS_TITLE = "Library Versions",
	LIBS_DESCRIPTION = "Lists the version of every library " .. TITLE .. " loaded.",
	LOCALE_TITLE = "Locale Context",
	LOCALE_DESCRIPTION = "Shows your client's language, its text and audio language settings, and how many of "
		.. TITLE
		.. "'s own strings loaded.",
	NAMES_TITLE = "Game Names",
	NAMES_DESCRIPTION = "Shows the name your client gives every game string " .. TITLE .. " shows or matches.",
	NAMES_ALL_FOUND = "all found",
	NAMES_SOME_NIL = "%d NIL",
	MESSAGES_TITLE = "Message Length: Consumable Macros",
	MESSAGES_DESCRIPTION = "Builds every consumable macro "
		.. TITLE
		.. " writes at its longest, with your client's spell names, and checks each against the 255-byte limit. Nothing is written.",
	MESSAGES_BUFF_DUTY_TITLE = "Message Length: Buff Duty",
	MESSAGES_BUFF_DUTY_DESCRIPTION = "Builds every buff ask and Return the Favor macro Buff Duty sends or writes, with the longest names in your language, and checks each one fits. Nothing is sent.",
	MESSAGES_SPELLBOOK_TITLE = "Message Length: Spellbook Macros",
	MESSAGES_SPELLBOOK_DESCRIPTION = "Builds every macro the Spellbook page lists for your class, with every option it offers turned on, and shows each one's length against the macro limit. Nothing is written.",
	MESSAGES_RANK_WATCH_TITLE = "Message Length: Rank Watch",
	MESSAGES_RANK_WATCH_DESCRIPTION = "Builds every whisper Rank Watch sends, with the longest spell names in your language, and checks each one fits. Nothing is sent.",
	MESSAGES_ALL_FIT = "all fit",
	MESSAGES_SOME_OVER = "%d over",

	STATUS_WAITING = "Waiting",
	STATUS_RUNNING = "Running",
	STATUS_DONE = "Done",
	STATUS_STOPPED = "Stopped",
	PROGRESS_RUNNING = "Running %d of %d: %s",
	PROGRESS_DONE = "Finished %d reports.",
	PROGRESS_DONE_ONE = "Finished 1 report.",
	PROGRESS_STOPPED = "Stopped.",
	REPORT_RUN = "Run",
	REPORT_VALIDATE = "Validate",
	REPORT_ERROR = "ERROR: %s",
	REPORT_ERROR_NOTE = "threw an error, see below",
	REPORT_STOPPED = "(stopped before finishing)",

	-- The Restock List's bank trace (ns.RestockerDebug), written into the event log while it runs.
	TRACE_PUT_CURSOR_ITEM = "PutCursorItem(%s) bag=%s slot=%s",
	TRACE_PUT_CURSOR_NO_SLOT = "PutCursorItem(%s) bag=%s -- no empty slot",
	TRACE_BANK_NO_ROOM = "PutItemInBank: no room to drop, clearing cursor",
	TRACE_BAG_NO_ROOM = "PutItemInPlayerBag: no room to drop, clearing cursor",
	TRACE_USE_FROM_BANK = "Use %s from bank, bag=%s, slot=%s",
	TRACE_OVERSHOOT_FROM_BANK = "Overshoot %s from bank (split not landing), bag=%s, slot=%s",
	TRACE_SPLIT_FROM_BANK = "Split %s from bank, bag=%s, slot=%s",
	TRACE_BEST_FIT_NO_STACKS = "BestFit: no existing stacks for merging %s x%s",
	TRACE_BEST_FIT_NO_CANDIDATES = "BestFit: found stacks but no candidates for merging %s x%s",
	TRACE_BEST_FIT_CANDIDATE = "BestFit: candidate for merging %s x%s is %s:%s",
	TRACE_CURSOR_FOREIGN_ITEM = "Cursor holds an item we do not maintain, waiting (%d/%d)",
	TRACE_TOO_MANY = "Too many %s in bag (%d need %d)",
	TRACE_TOO_FEW = "Too few %s in bag (%d need %d)",
	TRACE_CONSOLIDATE = "Consolidate %s: %d from %s:%s -> %s:%s",
	TRACE_TOP_OFF = "Top off %s: %d from %s:%s -> %s:%s",
	TRACE_MERCHANT_OPEN = "Merchant open -- aborting bank restock so UseContainerItem can never sell",
	TRACE_IN_TRANSIT = "%s in transit (bag+bank %d, was %d), waiting",
	TRACE_CREATE_COROUTINE = "Maintain: create coro",
}

--------------------------------------------------------------------------------
-- Enable Gate
--------------------------------------------------------------------------------

-- Off releases the log, stops any run, and clears every report already shown.
function ns:SetDiagnosticsEnabled(value)
	ns.diagnostics.enabled = value and true or false
	if not ns.diagnostics.enabled then
		ns:StopEventLog()
		ns.diagnostics.log = nil
		ns.diagnostics.suppressed = nil
		ns.diagnostics.eventLogReport = nil
		ns:StopDiagnosticRun()
		ns.diagnostics.outputs = {}
		ns.diagnostics.status = {}
		ns.diagnostics.progress = nil
	end
end

--------------------------------------------------------------------------------
-- Report Header
--------------------------------------------------------------------------------

local function GetClientHeader()
	local version, build, _, tocVersion = GetBuildInfo()
	local flavor = (ns.FLAVOR or "?") .. (ns.IS_DISCOVERY and " (Season of Discovery)" or "")
	return string.format(
		"%s %s // Client %s // Build %s // TOC %s // Locale %s // Flavor %s // Data %s",
		ns.ADDON_TITLE,
		ns.Version,
		version,
		build,
		tocVersion,
		GetLocale(),
		flavor,
		tostring(ns.DATA_FOLDER)
	)
end

local function CountKeys(value)
	local count = 0
	if type(value) == "table" then
		for _ in pairs(value) do
			count = count + 1
		end
	end
	return count
end

local function FormatNumber(number)
	return (tostring(number):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

ns.GetDiagnosticClientHeader = GetClientHeader
ns.CountDiagnosticKeys = CountKeys
ns.FormatDiagnosticNumber = FormatNumber

--------------------------------------------------------------------------------
-- Tooltip Lines
--------------------------------------------------------------------------------

--[[
    An item's or spell's tooltip lines through ns.GetTooltipLines, protected,
    because one id the client chokes on must not end a run of a thousand. A
    throw comes back as its message, so the caller can report it.
]]
local function TooltipLines(kind, id)
	local ok, lines = pcall(ns.GetTooltipLines, kind, id)
	if ok then
		return lines, nil
	end
	return {}, tostring(lines)
end

ns.DiagnosticTooltipLines = TooltipLines
