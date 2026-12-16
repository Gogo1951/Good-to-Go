--[[
    Offline tests. Dev-only: never listed in a TOC, and kept out of the release
    by .pkgmeta. Run from the add-on root with Lua 5.1, the version WoW embeds:
    lua5.1 Tests/Run.lua

    Event subscriptions: ns.SetModuleEvent asserts on any event missing from
    ns.EVENT_NAMES in Features/Core.lua, and that assert stops the feature's
    load at a player's login. This reads every Lua file the TOCs load and fails
    on any event a feature subscribes to, handles or lists that ns.EVENT_NAMES
    doesn't name, so the gap shows here instead.
]]

local failures = 0

local function Check(name, passed, detail)
	print((passed and "PASS " or "FAIL ") .. name)
	if not passed then
		failures = failures + 1
		if detail then
			print(detail)
		end
	end
end

local function ReadFile(path)
	local file = assert(io.open(path, "rb"))
	local text = file:read("*a")
	file:close()
	return (text:gsub("\r\n", "\n"))
end

--------------------------------------------------------------------------------
-- Tokenizer
--------------------------------------------------------------------------------

--[[
    Just enough of Lua 5.1's lexer to read names, strings and punctuation with
    their line numbers. Comments are dropped, and escapes are left as written,
    since an event name never holds one.
]]

local function CountNewlines(source, first, last)
	local _, count = source:sub(first, last):gsub("\n", "")
	return count
end

local function Tokenize(source)
	local tokens = {}
	local position, line, length = 1, 1, #source
	local function Push(kind, value)
		tokens[#tokens + 1] = { kind = kind, value = value, line = line }
	end
	while position <= length do
		local char = source:sub(position, position)
		if char == "\n" then
			line = line + 1
			position = position + 1
		elseif char:find("%s") then
			position = position + 1
		elseif source:find("^%-%-", position) then
			local level = source:match("^%-%-%[(=*)%[", position)
			local stop
			if level then
				local _, close = source:find("]" .. level .. "]", position + #level + 4, true)
				stop = close or length
			else
				stop = (source:find("\n", position, true) or length + 1) - 1
			end
			line = line + CountNewlines(source, position, stop)
			position = stop + 1
		elseif source:find("^%[=*%[", position) then
			local level = source:match("^%[(=*)%[", position)
			local open = #level + 2
			local _, close = source:find("]" .. level .. "]", position + open, true)
			close = close or length
			Push("string", source:sub(position + open, close - open))
			line = line + CountNewlines(source, position, close)
			position = close + 1
		elseif char == '"' or char == "'" then
			local index = position + 1
			while index <= length do
				local current = source:sub(index, index)
				if current == "\\" then
					index = index + 2
				elseif current == char or current == "\n" then
					break
				else
					index = index + 1
				end
			end
			Push("string", source:sub(position + 1, index - 1))
			line = line + CountNewlines(source, position, index)
			position = index + 1
		elseif char:find("[%a_]") then
			local name = source:match("^[%w_]+", position)
			Push("name", name)
			position = position + #name
		elseif char:find("%d") then
			position = position + #source:match("^%d[%w%.]*", position)
		else
			local op = source:match("^%.%.%.", position)
				or source:match("^[=~<>]=", position)
				or source:match("^%.%.", position)
				or char
			Push("op", op)
			position = position + #op
		end
	end
	return tokens
end

--------------------------------------------------------------------------------
-- Event Scanner
--------------------------------------------------------------------------------

local function IsEventShaped(text)
	return text:find("^[A-Z][A-Z0-9_]*_[A-Z0-9_]+$") ~= nil
end

-- A table or loop variable whose name says it holds events: EVENTS, EVENT_HANDLERS, eventHandlers, event.
local function NamesEvents(name)
	return name:lower():find("event", 1, true) ~= nil
end

--[[
    A call that subscribes to an event or attaches its handler: ns.SetModuleEvent and the features' wrappers,
    ns.SetEventRegistered, ns.SetRankWatchEvent, ns.SetBuffDutyEventHandler, ns.SetRankWatchHandler. The
    Diagnostics log's own entries (ns:LogEventNow("RESTOCKER_TRACE", ...)) are not events and don't match.
]]
local function SubscribesEvents(name)
	return name:find("^Set%w*Event") ~= nil or name:find("^Set%w*Handler$") ~= nil
end

local function Is(token, kind, value)
	return token ~= nil and token.kind == kind and (value == nil or token.value == value)
end

local function IsSeparator(token)
	return Is(token, "op", "{") or Is(token, "op", ",") or Is(token, "op", ";")
end

local BLOCK_OPENERS = { ["function"] = true, ["if"] = true, ["do"] = true, ["repeat"] = true }
local BLOCK_CLOSERS = { ["end"] = true, ["until"] = true }

--[[
    Reads the top level of the table constructor whose "{" is tokens[open]:
    each key (KEY = or ["KEY"] =) and each bare string item. Values below the
    top level -- nested tables, function bodies -- are skipped. Returns the
    index of the closing "}".
]]
local function ReadConstructor(tokens, open, owner, Found)
	local depth, blocks = 0, 0
	local index = open
	while tokens[index] do
		local token = tokens[index]
		if token.kind == "op" and (token.value == "{" or token.value == "(" or token.value == "[") then
			if depth == 1 and blocks == 0 and token.value == "[" and IsSeparator(tokens[index - 1]) then
				if Is(tokens[index + 1], "string") and Is(tokens[index + 2], "op", "]") then
					Found(tokens[index + 1], owner)
				end
			end
			depth = depth + 1
		elseif token.kind == "op" and (token.value == "}" or token.value == ")" or token.value == "]") then
			depth = depth - 1
			if depth == 0 then
				return index
			end
		elseif token.kind == "name" and BLOCK_OPENERS[token.value] then
			blocks = blocks + 1
		elseif token.kind == "name" and BLOCK_CLOSERS[token.value] then
			blocks = blocks - 1
		elseif depth == 1 and blocks == 0 and IsSeparator(tokens[index - 1]) then
			local nextToken = tokens[index + 1]
			if token.kind == "name" and Is(nextToken, "op", "=") then
				Found(token, owner)
			elseif
				token.kind == "string"
				and (Is(nextToken, "op", ",") or Is(nextToken, "op", ";") or Is(nextToken, "op", "}"))
			then
				Found(token, owner)
			end
		end
		index = index + 1
	end
	return index
end

--[[
    Every event name a file subscribes to, handles or lists, as
    { event, line, owner }. owner is the table a constructor or table.insert
    fills, so the caller can tell ns.EVENT_NAMES' own entries apart. It reads:
      - a table constructor assigned to a name that says events (EVENTS = { ... }, EVENT_HANDLERS = { KEY = ... })
      - an inline list a for loop over events walks (for _, event in ipairs({ ... }))
      - table.insert into such a table
      - a comparison against the dispatcher's event (event == "KEY")
      - a string argument to a call that subscribes or attaches a handler (ns.SetModuleEvent(MODULE, "KEY", ...))
]]
local function ScanEvents(source)
	local tokens = Tokenize(source)
	local found = {}
	local function Found(token, owner)
		if IsEventShaped(token.value) then
			found[#found + 1] = { event = token.value, line = token.line, owner = owner }
		end
	end

	for index, token in ipairs(tokens) do
		local nextToken = tokens[index + 1]
		if token.kind == "name" then
			if NamesEvents(token.value) and Is(nextToken, "op", "=") and Is(tokens[index + 2], "op", "{") then
				ReadConstructor(tokens, index + 2, token.value, Found)
			elseif token.value == "for" then
				local cursor, loopsEvents = index + 1, false
				while Is(tokens[cursor], "name") or Is(tokens[cursor], "op", ",") do
					if Is(tokens[cursor], "name", "in") then
						break
					end
					if tokens[cursor].kind == "name" and NamesEvents(tokens[cursor].value) then
						loopsEvents = true
					end
					cursor = cursor + 1
				end
				local iterator = tokens[cursor + 1]
				if
					loopsEvents
					and Is(tokens[cursor], "name", "in")
					and (Is(iterator, "name", "ipairs") or Is(iterator, "name", "pairs"))
					and Is(tokens[cursor + 2], "op", "(")
					and Is(tokens[cursor + 3], "op", "{")
				then
					ReadConstructor(tokens, cursor + 3, nil, Found)
				end
			elseif
				token.value == "table"
				and Is(nextToken, "op", ".")
				and Is(tokens[index + 2], "name", "insert")
				and Is(tokens[index + 3], "op", "(")
			then
				local cursor = index + 4
				while tokens[cursor] and not Is(tokens[cursor], "op", ",") and not Is(tokens[cursor], "op", ")") do
					cursor = cursor + 1
				end
				local target = tokens[cursor - 1]
				if
					Is(tokens[cursor], "op", ",")
					and Is(target, "name")
					and NamesEvents(target.value)
					and Is(tokens[cursor + 1], "string")
				then
					Found(tokens[cursor + 1], target.value)
				end
			elseif token.value:lower() == "event" and (Is(nextToken, "op", "==") or Is(nextToken, "op", "~=")) then
				if Is(tokens[index + 2], "string") then
					Found(tokens[index + 2])
				end
			elseif SubscribesEvents(token.value) and Is(nextToken, "op", "(") then
				-- The call's own arguments only: an inline handler's body compares combat-log subevents, not events.
				local depth, blocks, cursor = 0, 0, index + 1
				while tokens[cursor] do
					local current = tokens[cursor]
					if current.kind == "name" and BLOCK_OPENERS[current.value] then
						blocks = blocks + 1
					elseif current.kind == "name" and BLOCK_CLOSERS[current.value] then
						blocks = blocks - 1
					elseif
						current.kind == "op" and (current.value == "(" or current.value == "{" or current.value == "[")
					then
						depth = depth + 1
					elseif
						current.kind == "op" and (current.value == ")" or current.value == "}" or current.value == "]")
					then
						depth = depth - 1
						if depth == 0 then
							break
						end
					elseif depth == 1 and blocks == 0 and current.kind == "string" then
						Found(current)
					end
					cursor = cursor + 1
				end
			end
		elseif token.kind == "string" and (Is(nextToken, "op", "==") or Is(nextToken, "op", "~=")) then
			local other = tokens[index + 2]
			if Is(other, "name") and other.value:lower() == "event" then
				Found(token)
			end
		end
	end
	return found
end

local function MissingEvents(found, known, listName)
	local missing = {}
	for _, entry in ipairs(found) do
		if (listName == nil or entry.owner ~= listName) and not known[entry.event] then
			missing[#missing + 1] = entry
		end
	end
	return missing
end

local function EventSet(found, listName)
	local set, count = {}, 0
	for _, entry in ipairs(found) do
		if entry.owner == listName and not set[entry.event] then
			set[entry.event] = true
			count = count + 1
		end
	end
	return set, count
end

--------------------------------------------------------------------------------
-- The Scanner Itself
--------------------------------------------------------------------------------

do
	local KNOWN = { PLAYER_LOGIN = true, SPELLS_CHANGED = true, UNIT_PET = true }
	local cases = {
		{
			"an event map's key (the PET_BAR_UPDATE gap)",
			'local EVENT_HANDLERS = {\n\tSPELLS_CHANGED = "OnSpellsChanged",\n\tPET_BAR_UPDATE = "OnPetBarUpdate",\n}',
			"PET_BAR_UPDATE",
		},
		{ "an event list's item", 'local EVENTS = { "SPELLS_CHANGED", "BAG_UPDATE_DELAYED" }', "BAG_UPDATE_DELAYED" },
		{ "a bracketed key", 'local ALWAYS_EVENTS = { ["MERCHANT_SHOW"] = true }', "MERCHANT_SHOW" },
		{
			"a handler map's key, ns field",
			"ns.restockerEventHandlers = {\n\tBANKFRAME_OPENED = function() end,\n}",
			"BANKFRAME_OPENED",
		},
		{
			"an inline loop list",
			'for _, event in ipairs({ "PLAYER_LOGIN", "READY_CHECK" }) do\n\tns.SetModuleEvent(MODULE, event, true)\nend',
			"READY_CHECK",
		},
		{ "table.insert into an event list", 'table.insert(WINDOW_EVENTS, "UNIT_AURA")', "UNIT_AURA" },
		{ "a direct subscription", 'ns.SetModuleEvent(MODULE, "TRAINER_SHOW", true)', "TRAINER_SHOW" },
		{ "a wrapper's subscription", 'ns.SetEventRegistered("UNIT_AURA", true, "player")', "UNIT_AURA" },
		{ "a handler attached by name", 'ns.SetBuffDutyEventHandler("REPLACE_ENCHANT", OnReplace)', "REPLACE_ENCHANT" },
		{
			"a handler attached without Event in the name",
			'ns.SetRankWatchHandler("PLAYER_ALIVE", On)',
			"PLAYER_ALIVE",
		},
		{ "a dispatcher comparison", 'if event == "UPDATE_BINDINGS" then end', "UPDATE_BINDINGS" },
	}
	for _, case in ipairs(cases) do
		local missing = MissingEvents(ScanEvents(case[2]), KNOWN)
		Check("scanner reads " .. case[1], #missing == 1 and missing[1].event == case[3])
	end

	local quiet = table.concat({
		'local EVENT_UNITS = { UNIT_PET = { "player" } }',
		"ns.restockerEventHandlers = {",
		"\tSPELLS_CHANGED = function()",
		'\t\tlocal NOT_EVENT, OTHER = Read("ADDON_TITLE", "BUTTON_LABEL")',
		'\t\treturn L["SOME_KEY"]',
		"\tend,",
		"}",
		'-- EVENTS = { "IN_A_COMMENT" }',
		'local text = L["EVENT_LOG_TITLE"]',
		'print("NOT_AN_EVENT")',
		'ns:LogEventNow("RESTOCKER_TRACE", message)',
		'ns.SetRankWatchHandler("UNIT_PET", function()',
		'\tif subevent ~= "SPELL_CAST_SUCCESS" then return end',
		"end)",
	}, "\n")
	local missing = MissingEvents(ScanEvents(quiet), KNOWN)
	local names = {}
	for _, entry in ipairs(missing) do
		names[#names + 1] = entry.event
	end
	Check(
		"scanner skips function bodies, comments, log entries and other strings",
		#missing == 0,
		table.concat(names, ", ")
	)
end

--------------------------------------------------------------------------------
-- Every Subscription Is in ns.EVENT_NAMES
--------------------------------------------------------------------------------

local TOCS = {
	"Good-to-Go_Vanilla.toc",
	"Good-to-Go_TBC.toc",
	"Good-to-Go_Mists.toc",
	"Good-to-Go_Camelot.toc",
}

-- The add-on's own Lua files, every flavor's, in first-listed order. Libraries and locales subscribe to nothing.
local function LoadedFiles()
	local files, seen = {}, {}
	for _, toc in ipairs(TOCS) do
		for line in ReadFile(toc):gmatch("[^\n]+") do
			local path = line:gsub("\\", "/"):match("^%s*(.-)%s*$")
			local skipped = path:find("^#") or path:find("^Includes/") or path:find("^Locales/")
			if not skipped and path:find("%.lua$") and not seen[path] then
				seen[path] = true
				files[#files + 1] = path
			end
		end
	end
	return files
end

do
	local CORE = "Features/Core.lua"
	local LIST = "EVENT_NAMES"

	-- Every flavor's entries: Core adds the combat log outside Forever, as the feature that subscribes to it does.
	local known, count = EventSet(ScanEvents(ReadFile(CORE)), LIST)
	Check("ns.EVENT_NAMES reads from " .. CORE, count > 0 and known.PLAYER_LOGIN == true)

	local files = LoadedFiles()
	Check("the TOCs list the add-on's files", #files > 0)

	local gaps, readsPetBar = {}, false
	for _, path in ipairs(files) do
		local found = ScanEvents(ReadFile(path))
		for _, entry in ipairs(found) do
			if path == "Features/Enhanced-Spellbook/Spellbook-Core.lua" and entry.event == "PET_BAR_UPDATE" then
				readsPetBar = true
			end
		end
		for _, entry in ipairs(MissingEvents(found, known, LIST)) do
			gaps[#gaps + 1] =
				string.format("    %s:%d: %s is missing from ns.EVENT_NAMES in %s", path, entry.line, entry.event, CORE)
		end
	end
	Check("the scan reaches Enhanced Spellbook's event map", readsPetBar)
	Check("every event a feature subscribes to is in ns.EVENT_NAMES", #gaps == 0, table.concat(gaps, "\n"))
end

--------------------------------------------------------------------------------
-- Forever Never Registers the Combat Log
--------------------------------------------------------------------------------

--[[
    Registering COMBAT_LOG_EVENT_UNFILTERED on WoW Forever raises
    ADDON_ACTION_FORBIDDEN, so Rank Watch's combat-log detection must stay out
    of Good-to-Go_Camelot.toc. A shared file may still name the event, but only
    behind a flavor check against "Camelot" (as Features/Core.lua and
    Buff-Duty-Events.lua do), so a Camelot-listed file that names it without
    one fails here.
]]
do
	local TOC = "Good-to-Go_Camelot.toc"
	local trapped = {}
	for line in ReadFile(TOC):gmatch("[^\n]+") do
		local path = line:gsub("\\", "/"):match("^%s*(.-)%s*$")
		local skipped = path:find("^#") or path:find("^Includes/") or path:find("^Locales/")
		if not skipped and path:find("%.lua$") then
			local source = ReadFile(path)
			local guarded = source:find('ns%.FLAVOR%s*~=%s*"Camelot"') ~= nil
			for _, entry in ipairs(ScanEvents(source)) do
				if entry.event == "COMBAT_LOG_EVENT_UNFILTERED" and not guarded then
					trapped[#trapped + 1] = string.format("    %s:%d names it with no Camelot check", path, entry.line)
				end
			end
		end
	end
	Check(TOC .. " lists no file that registers the combat log", #trapped == 0, table.concat(trapped, "\n"))
end

--------------------------------------------------------------------------------
-- Other-Client Characters
--------------------------------------------------------------------------------

--[[
    Features/Core.lua's prune of characters copied in from another game
    version (Style Guide: SAVED VARIABLES, Other-Client Characters), run in
    both directions against AceDB-shaped tables. Its functions are lifted out
    of Core by their source text and run in a sandbox, so nothing else in the
    file loads.
]]
local function LoadPrune()
	local source = ReadFile("Features/Core.lua")
	local first = source:find("local REALM_KEY_SEPARATOR", 1, true)
	local header = source:find("local function PruneOtherClientCharacters", 1, true)
	local last = header and source:find("\nend\n", header, true)
	if not (first and last) then
		return nil
	end
	local chunk = assert(loadstring(source:sub(first, last + 4) .. "return PruneOtherClientCharacters", "Core prune"))
	return function(db)
		setfenv(chunk, {
			ns = { db = db },
			type = type,
			pairs = pairs,
			ipairs = ipairs,
			GetRealmName = function()
				return "Realm"
			end,
		})
		chunk()()
	end
end

-- An AceDB-shaped saved table holding each character key, each on a profile of its own name.
local function SeededDB(currentKey, characterKeys)
	local sv = { char = {}, profileKeys = {}, profiles = { Default = { kept = true } } }
	for _, key in ipairs(characterKeys) do
		sv.char[key] = { seen = true }
		sv.profileKeys[key] = key
		sv.profiles[key] = { mine = true }
	end
	return { keys = { char = currentKey, profile = currentKey }, sv = sv, global = {} }
end

local function Kept(db, key)
	return db.sv.char[key] ~= nil and db.sv.profileKeys[key] ~= nil and db.sv.profiles[key] ~= nil
end

local function Gone(db, key)
	return db.sv.char[key] == nil and db.sv.profileKeys[key] == nil and db.sv.profiles[key] == nil
end

do
	local Prune = LoadPrune()
	Check("the other-client prune reads from Features/Core.lua", Prune ~= nil)
	if Prune then
		-- Forever: a realm client's character goes, Default stays.
		local forever = SeededDB("First Last", { "First Last", "Name - Realm" })
		Prune(forever)
		Check("Forever drops a copied realm character", Gone(forever, "Name - Realm"))
		Check("Forever keeps its own character", Kept(forever, "First Last"))
		Check("Forever leaves the Default profile", forever.sv.profiles.Default ~= nil)

		-- A realm client: a Forever character goes, another realm's character stays.
		local realm = SeededDB("Me - Realm", { "Me - Realm", "First Last", "Other - OtherRealm" })
		Prune(realm)
		Check("a realm client drops a copied Forever character", Gone(realm, "First Last"))
		Check("a realm client keeps another realm's character", Kept(realm, "Other - OtherRealm"))
		Check("a realm client keeps its own character", Kept(realm, "Me - Realm"))
	end
end

--------------------------------------------------------------------------------
-- Event Log Noise
--------------------------------------------------------------------------------

--[[
    Diagnostics-Kit's capture filter (Build Reference: Event Log Noise), fed
    by Diagnostics/Manifests.lua's event filters, run in a sandbox against
    UI_ERROR_MESSAGE, which carries its message id first. Both files load in
    TOC order. ns.IsCorrelatedMessage stands in for Buff Duty's allowlist,
    correlating only CORRELATED_ID.
]]
local CORRELATED_ID = 300
local NOISE_ID = 51

-- globals stands in for the client's own (_G), for the checks that read its strings.
local function LoadEventLog(globals)
	local ns = {
		L = { ADDON_TITLE = "Good to Go" },
		IsCorrelatedMessage = function(event, id)
			return event == "UI_ERROR_MESSAGE" and id == CORRELATED_ID
		end,
	}
	local env = {
		bit = { band = function() end },
		C_Item = {},
		C_Spell = {},
		C_QuestLog = {},
		C_Map = {},
		GetBuildInfo = function()
			return "1.15.8", "65000", "Jan 1 2026", 11508
		end,
		GetLocale = function()
			return "enUS"
		end,
		GetTime = function()
			return 0
		end,
		LibStub = function()
			return {}
		end,
		rawget = rawget,
		select = select,
		type = type,
		pairs = pairs,
		ipairs = ipairs,
		pcall = pcall,
		error = error,
		tostring = tostring,
		unpack = unpack,
		string = string,
		table = table,
		_G = globals or {},
	}
	for _, path in ipairs({ "Diagnostics/Diagnostics-Kit.lua", "Diagnostics/Manifests.lua" }) do
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, env)
		chunk("Good-to-Go", ns)
	end
	return ns
end

do
	local ns = LoadEventLog()
	ns:StartEventLog()
	for _ = 1, 100 do
		ns:LogEvent("UI_ERROR_MESSAGE", NOISE_ID, "Ability is not ready yet.")
	end
	local counters = ns.diagnostics.suppressed.UI_ERROR_MESSAGE
	local report = ns:BuildEventLogReport()
	Check(
		"event log folds uncorrelated spam into one counted row",
		#ns.diagnostics.log == 0
			and counters ~= nil
			and counters[NOISE_ID] ~= nil
			and counters[NOISE_ID].count == 100
			and report:find("UI_ERROR_MESSAGE(51, Ability is not ready yet.) x100", 1, true) ~= nil,
		report
	)

	ns:LogEvent("UI_ERROR_MESSAGE", CORRELATED_ID, "A more powerful spell is already active.")
	Check(
		"event log keeps a correlated id as a full line",
		#ns.diagnostics.log == 1
			and ns.diagnostics.log[1]:find("UI_ERROR_MESSAGE(300, A more powerful spell", 1, true) ~= nil,
		ns.diagnostics.log[1]
	)

	ns:LogEvent("UI_ERROR_MESSAGE", "no id")
	Check(
		"event log keeps a firing with no id verbatim",
		#ns.diagnostics.log == 2 and ns.diagnostics.log[2]:find("UI_ERROR_MESSAGE(no id)", 1, true) ~= nil,
		ns.diagnostics.log[2]
	)
end

-- Currency Replenish reads a mail refusal by its text while a send runs; outside a send it is noise.
do
	local MAIL_ERROR_ID = 640
	local mailError = "Internal mail database error."
	local ns = LoadEventLog({ ERR_MAIL_DATABASE_ERROR = mailError })
	ns.CurrencyReplenish = { Mailer = { busy = false } }
	ns:StartEventLog()
	ns:LogEvent("UI_ERROR_MESSAGE", MAIL_ERROR_ID, mailError)
	local countedIdle = #ns.diagnostics.log == 0 and ns.diagnostics.suppressed.UI_ERROR_MESSAGE[MAIL_ERROR_ID] ~= nil
	ns.CurrencyReplenish.Mailer.busy = true
	ns:LogEvent("UI_ERROR_MESSAGE", MAIL_ERROR_ID, mailError)
	Check(
		"event log keeps a mail refusal during a Currency Replenish send as a full line",
		countedIdle
			and #ns.diagnostics.log == 1
			and ns.diagnostics.log[1]:find("UI_ERROR_MESSAGE(640, Internal mail database error.)", 1, true) ~= nil,
		ns.diagnostics.log[1]
	)
end

--------------------------------------------------------------------------------
-- Currency Replenish Sums
--------------------------------------------------------------------------------

local function LoadGoldMath()
	local chunk = assert(loadstring(ReadFile("Features/Currency-Replenish/Currency-Replenish-Math.lua"), "Gold Math"))
	local ns = {}
	setfenv(chunk, { ipairs = ipairs })
	chunk("Good-to-Go", ns)
	return ns.GoldMath
end

do
	local GoldMath = LoadGoldMath()
	local G, POSTAGE = 10000, 30

	Check(
		"excess sends what's over keeps, less postage",
		GoldMath.Excess(534 * G + 1240, 100, POSTAGE) == 434 * G + 1210
	)
	Check("excess is nothing at or under keeps", GoldMath.Excess(100 * G + 10, 100, POSTAGE) == 0)
	Check("excess is nothing with no keeps set", GoldMath.Excess(500 * G, nil, POSTAGE) == 0)

	Check("short counts gold on its way", GoldMath.Short({ keeps = 100, money = 20 * G, transit = 30 * G }) == 50 * G)
	Check("short is nothing for a character left out", GoldMath.Short({ money = 0 }) == 0)

	local selwyn = { keeps = 100, money = 20 * G }
	local tamsin = { keeps = 100, money = 15 * G + 4000 }
	local vexmore = { keeps = 50, money = 49 * G + 1000 }
	local full = { keeps = 100, money = 534 * G }
	local list = { selwyn, tamsin, vexmore, full }

	local sends, total, short = GoldMath.Plan(list, 4210 * G, 1000, POSTAGE, true)
	Check(
		"replenish tops up the short ones and skips under 1g",
		#sends == 2
			and sends[1].record == selwyn
			and sends[2].record == tamsin
			and total == 164 * G + 6000
			and #short == 0
	)
	sends = GoldMath.Plan(list, 4210 * G, 1000, POSTAGE, false)
	Check("with the switch off, under 1g is sent too", #sends == 3 and sends[3].amount == 9000)

	-- The bank keeps 1,000g and has 1,100g: Selwyn's 80g fits, Tamsin's 84g 60s doesn't, and the run stops there.
	sends, total, short = GoldMath.Plan(list, 1100 * G, 1000, POSTAGE, false)
	Check(
		"a bank that runs out fills in order, then names who was short",
		#sends == 1 and total == 80 * G and #short == 2 and short[1].record == tamsin and short[2].record == vexmore
	)

	local alt = { keeps = 100, money = 20 * G }
	GoldMath.AddTransit(alt, 80 * G)
	sends = GoldMath.Plan({ alt }, 4210 * G, nil, POSTAGE, true)
	Check("a second replenish sends nothing more to a topped-up alt", #sends == 0)
	Check("gold on its way stays until it arrives", not GoldMath.SettleTransit(alt, 50 * G) and alt.transit == 80 * G)
	Check("gold on its way clears once the money arrives", GoldMath.SettleTransit(alt, 100 * G) and alt.transit == nil)

	GoldMath.SetWaiting(alt, 30 * G, 70 * G)
	Check("the inbox's waiting gold becomes the gold on its way", alt.transit == 30 * G and alt.transitBase == 70 * G)
	GoldMath.SetWaiting(alt, 0, 100 * G)
	Check("an inbox with none waiting clears it", alt.transit == nil)
end

--------------------------------------------------------------------------------
-- Restocker Any Kind Rows
--------------------------------------------------------------------------------

--[[
    A "Food" row (Restocker-Upgrade.lua, Any Kind Rows): its saved
    field, its count across a kind, and what a merchant run buys for it. Each
    file loads into a sandbox of its own, with the client calls it makes
    stubbed and the Forever ladders as the data.
]]
local function Sandbox(fields)
	local env = {
		pairs = pairs,
		ipairs = ipairs,
		type = type,
		tonumber = tonumber,
		tostring = tostring,
		next = next,
		math = math,
		string = string,
		table = table,
		select = select,
		unpack = unpack,
	}
	for key, value in pairs(fields or {}) do
		env[key] = value
	end
	return env
end

local function LoadInto(path, ns, env)
	local chunk = assert(loadstring(ReadFile(path), path))
	setfenv(chunk, env)
	chunk("Good-to-Go", ns)
end

local function Strsplit(separator, text)
	local parts = {}
	for part in (text .. separator):gmatch("(.-)" .. separator) do
		parts[#parts + 1] = part
	end
	return unpack(parts)
end

local function Strtrim(text)
	return (text:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- The bags, by item ID, for C_Item.GetItemCount.
local bags = {}
local playerLevel = 36
local AnyKindLocale = setmetatable({}, {
	__index = function(_, key)
		return key
	end,
})

--[[
    The player's class and pet, for a hunter's Food row: the stable's
    current-pet slot and the summoned pet's own diet, as diet names.
]]
local playerClass = "PALADIN"
local stableDiet, summonedDiet = {}, nil
local DIET_MAP = { Meat = 1, Fish = 2, Bread = 3, Cheese = 4, Fruit = 5, Fungus = 6 }

local function LoadAnyKind()
	local ns = { L = AnyKindLocale, FLAVOR = "Camelot", PET_DIET_MAP = DIET_MAP }
	ns.GetPetFoodTypes = function()
		return summonedDiet or {}
	end
	local env = Sandbox({
		pcall = pcall,
		C_Item = {
			GetItemCount = function(itemID)
				return bags[itemID] or 0
			end,
		},
		C_StableInfo = {
			GetStablePetFoodTypes = function(slot)
				return slot == 1 and stableDiet or {}
			end,
		},
		UnitLevel = function()
			return playerLevel
		end,
		UnitClass = function()
			return playerClass == "HUNTER" and "Hunter" or "Paladin", playerClass
		end,
		UnitExists = function()
			return summonedDiet ~= nil
		end,
	})
	LoadInto("Data/Camelot/Consumable-Upgrade-Paths-Camelot.lua", ns, env)
	LoadInto("Data/Camelot/Food-and-Water-Camelot.lua", ns, env)
	LoadInto("Features/Restocker/Restocker-Upgrade.lua", ns, env)
	return ns, env
end

do
	local ns = {}
	LoadInto("Features/Restocker/Restocker-Saved-Format.lua", ns, Sandbox({ strsplit = Strsplit, strtrim = Strtrim }))
	local settings = {
		lists = {
			Paladin = {
				[4601] = "Soft Banana Bread, 20, 1, 1, 1, 0, 1, 0",
				[4599] = { itemID = 4599, amount = 40, buyFromMerchant = true, anyKind = true },
			},
		},
	}
	ns.restockSettings = settings
	ns.InflateSavedRestockItems(settings)
	Check("a row saved before Any Kind reads as a plain row", settings.lists.Paladin[4601].anyKind == nil)
	ns.DeflateRestockItemsForSave()
	Check(
		"an Any Kind row saves its flag as the trailing field",
		settings.lists.Paladin[4599]:match(", 1$") ~= nil and settings.lists.Paladin[4601]:match(", 0, 0$") ~= nil
	)
	ns.InflateSavedRestockItems(settings)
	Check("an Any Kind row reads back as one", settings.lists.Paladin[4599].anyKind == true)
end

do
	local ns = LoadAnyKind()
	local food = { itemID = 4601, amount = 40, anyKind = true } -- Soft Banana Bread, the level 35 bread
	local standsFor = ns.RestockAnyKindItemIDs(food, 36)
	-- The level 35 tier of each of the six food ladders.
	local tier35 = { 4599, 21552, 4601, 3927, 4602, 4608 }
	local all = true
	for _, itemID in ipairs(tier35) do
		all = all and standsFor[itemID] == true
	end
	Check("a Food row stands for every kind's best food for the level", all)
	Check("a Food row leaves out a tier the level has outgrown", standsFor[4544] == nil)
	Check("a Food row leaves out water", standsFor[1645] == nil)
	Check("arrows can't stand for a kind", ns.RestockAnyKindOf(2512) == nil)

	bags = { [4599] = 10, [4601] = 5, [4544] = 30 } -- ham and bread of the level, and older bread
	Check("a Food row counts every kind of the level", ns.CountRestockRowInBags(food, 36) == 15)
	Check("a plain row counts its own item alone", ns.CountRestockRowInBags({ itemID = 4601, amount = 40 }, 36) == 5)
	Check("water has no Any Kind row", ns.RestockAnyKindOf(1645) == nil)
	Check("a Food row is named by its kind", ns.RestockAnyKindLabel(food) == "RESTOCKER_ANY_FOOD")
	Check("a plain row has no kind name", ns.RestockAnyKindLabel({ itemID = 4601 }) == nil)
end

--[[
    A merchant run against a stubbed vendor: what BuyMerchantItem is asked for.
    Every slot sells for gold, unlimited, in stacks of 20.
]]
local function RunMerchant(list, vendorItemIDs, limitedSlots)
	local ns, env = LoadAnyKind()
	local bought = {}
	ns.restockSettings = { currentList = "Paladin", lists = { Paladin = list } }
	ns.GetMerchantItemInfo = function(index)
		local available = (limitedSlots and limitedSlots[index]) or -1
		return nil, nil, 100, 1, available, true, nil, false
	end
	ns.GetMerchantItemID = function(index)
		return vendorItemIDs[index]
	end
	ns.GetItemData = function(itemID)
		return { itemID = itemID, itemStackCount = 20 }
	end
	ns.BuildCraftingPurchaseOrder = function()
		return {}
	end
	ns.ReportPendingMerchantRun = function() end
	ns.AwaitMerchantRun = function() end
	ns.NewBagSpace = function()
		return {}
	end
	ns.ClaimBagSpace = function()
		return true
	end
	ns.PrintMessage = function() end
	env.GetMerchantNumItems = function()
		return #vendorItemIDs
	end
	env.GetMerchantItemLink = function()
		return nil
	end
	env.GetMerchantItemMaxStack = function()
		return 20
	end
	env.GetTime = function()
		return 100
	end
	env.GetMoney = function()
		return 1000000
	end
	env.UnitReaction = function()
		return 4
	end
	env.BuyMerchantItem = function(index, quantity)
		local itemID = vendorItemIDs[index]
		bought[itemID] = (bought[itemID] or 0) + quantity
	end
	LoadInto("Features/Restocker/Restocker-Merchant.lua", ns, env)
	ns.RestockFromMerchant()
	return bought
end

do
	-- A vendor with no bread: a Food row buys the cheese of the level.
	bags = { [4599] = 10 }
	local bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40, anyKind = true } }, { 1645, 3927, 422 })
	Check("a Food row buys another kind of the level when there's no bread", bought[3927] == 30 and bought[422] == nil)
	Check("a Food row leaves the water alone", bought[1645] == nil)

	-- A vendor with the row's own bread: that comes first.
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40, anyKind = true } }, { 3927, 4601 })
	Check("a Food row buys its own item where the vendor has it", bought[4601] == 30 and bought[3927] == nil)

	-- A plain bread row at the same cheese vendor buys nothing, as before.
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40 } }, { 3927 })
	Check("a plain row still buys only its own item", next(bought) == nil)

	-- Enough of the level's food in any mix: nothing to buy.
	bags = { [4599] = 25, [4602] = 15 }
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40, anyKind = true } }, { 4601, 3927 })
	Check("a Food row with its Keep met across kinds buys nothing", next(bought) == nil)

	-- A bread row beside a Food row: the bread row's Keep comes off the bread a Food row counts.
	local function BreadAndFood()
		return {
			[4599] = { itemID = 4599, amount = 40, anyKind = true }, -- Food, keyed by Cured Ham Steak
			[4601] = { itemID = 4601, amount = 20 }, -- Soft Banana Bread
		}
	end
	bags = { [4601] = 30 }
	local ns = LoadAnyKind()
	local list = BreadAndFood()
	Check(
		"a Food row counts what's left after a bread row's Keep",
		ns.CountRestockRowInBags(list[4599], 36, list) == 10
	)
	bags = {}
	bought = RunMerchant(BreadAndFood(), { 4601 })
	Check("a bread row and a Food row at a bread vendor buy both Keeps", bought[4601] == 60)

	-- Fewest slots: a kind already carried, a part stack first, before the row's own item.
	bags = { [3927] = 12 } -- a part stack of cheese
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40, anyKind = true } }, { 4601, 3927 })
	Check("a Food row tops up a kind already carried", bought[3927] == 28 and bought[4601] == nil)
	bags = { [4602] = 20, [3927] = 5 } -- a full stack of pumpkins and a part stack of cheese
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 60, anyKind = true } }, { 4602, 3927 })
	Check("a Food row tops up a part stack before a full one", bought[3927] == 35 and bought[4602] == nil)

	-- Its own bread sits in a slot of 5 at a time; the unlimited cheese fills the row instead.
	bags = {}
	bought = RunMerchant({ [4601] = { itemID = 4601, amount = 40, anyKind = true } }, { 4601, 3927 }, { 5 })
	Check("a Food row passes over a limited slot for an unlimited one", bought[3927] == 40 and bought[4601] == nil)

	-- Most health first: Forever's fish are Well Fed food that restore less from level 15.
	local level = playerLevel
	playerLevel = 45
	bags = { [8957] = 5 } -- a part stack of Spinefin Halibut (1338) beside Homemade Cherry Pie (2584)
	bought = RunMerchant({ [8950] = { itemID = 8950, amount = 40, anyKind = true } }, { 8957, 8950 })
	Check(
		"a Food row buys the food that restores most over a carried weaker one",
		bought[8950] == 35 and bought[8957] == nil
	)
	playerLevel = 5
	bags = {} -- Longjaw Mud Snapper (530) beats Freshly Baked Bread (294) at level 5
	bought = RunMerchant({ [4541] = { itemID = 4541, amount = 20, anyKind = true } }, { 4541, 4592 })
	Check("a Food row buys fish where fish restores most", bought[4592] == 20 and bought[4541] == nil)
	playerLevel = level
end

do
	-- A level-up moves a Food row along its ladder without a chat line; a plain row still gets one.
	local ns, env = LoadAnyKind()
	local printed = {}
	env.C_Item.DoesItemExistByID = function()
		return true
	end
	ns.GetItemData = function(itemID)
		return { itemID = itemID, itemName = "Item " .. itemID, itemStackCount = 20 }
	end
	ns.GetItemHyperlink = function(itemID)
		return "[" .. itemID .. "]"
	end
	ns.PrintMessage = function(_, line)
		printed[#printed + 1] = line
	end
	ns.UpdateRestockList = function() end
	ns.SyncRestockItemInfoSubscription = function() end
	local list = { [4599] = { itemID = 4599, amount = 40, anyKind = true } } -- Food, at Cured Ham Steak
	ns.restockSettings = { currentList = "Paladin", lists = { Paladin = list } }
	ns.UpgradeRestockList(45)
	Check(
		"a Food row moves to the level's tier without a line",
		list[8952] ~= nil and list[8952].anyKind == true and list[4599] == nil and #printed == 0
	)
	list[4601] = { itemID = 4601, amount = 20 } -- Soft Banana Bread, plain
	ns.UpgradeRestockList(45)
	Check("a plain row's upgrade still says so", list[8950] ~= nil and #printed > 0)
end

do
	--[[
	    A hunter's Food row keeps only food the pet eats: counted, bought and
	    keyed. The pet eats meat and fish, and is dismissed: the stable's slot 1
	    still answers.
	]]
	playerClass, stableDiet, summonedDiet = "HUNTER", { "Meat", "Fish" }, nil
	local ns = LoadAnyKind()
	local food = { itemID = 4601, amount = 40, anyKind = true } -- keyed by Soft Banana Bread
	local standsFor = ns.RestockAnyKindItemIDs(food, 36)
	Check(
		"a hunter's Food row stands for the pet's kinds only",
		standsFor[4599] and standsFor[21552] and not standsFor[3927] and not standsFor[4602]
	)
	Check("a hunter's Food row leaves out its own item when the pet won't eat it", standsFor[4601] == nil)
	bags = { [4601] = 20, [4599] = 10 }
	Check("a hunter's Food row counts only food the pet eats", ns.CountRestockRowInBags(food, 36) == 10)
	Check("the pet's diet is named in order", ns.RestockPetDietText() == "DIET_MEAT, DIET_FISH")
	local _, petLine = ns.RestockAnyKindTooltip(food)
	Check("a hunter's Food row says which kinds in its tooltip", petLine == "RESTOCKER_ANY_FOOD_PET_NOTE")
	Check("a hunter's new Food row is keyed by the pet's food", ns.RestockAnyKindKeyItemID({}, "food", 36) == 4599)
	Check(
		"with the pet's ladders taken, a new Food row takes another kind",
		ns.RestockAnyKindKeyItemID({ [4599] = {}, [21552] = {} }, "food", 36) == 4601
	)

	-- A bread and cheese vendor sells a meat-and-fish pet nothing; a meat vendor does.
	bags = {}
	local bought = RunMerchant({ [4599] = { itemID = 4599, amount = 40, anyKind = true } }, { 4601, 3927 })
	Check("a hunter's Food row buys nothing its pet won't eat", next(bought) == nil)
	bought = RunMerchant({ [4599] = { itemID = 4599, amount = 40, anyKind = true } }, { 4601, 4599 })
	Check("a hunter's Food row buys the pet's food where it's sold", bought[4599] == 40 and bought[4601] == nil)

	-- No stable answer: the summoned pet's diet. No pet at all: every kind.
	stableDiet, summonedDiet = {}, { "Bread" }
	ns = LoadAnyKind()
	standsFor = ns.RestockAnyKindItemIDs(food, 36)
	Check("without a stable answer, the summoned pet's diet holds", standsFor[4601] and not standsFor[4599])
	stableDiet, summonedDiet = {}, nil
	ns = LoadAnyKind()
	standsFor = ns.RestockAnyKindItemIDs(food, 36)
	Check("a hunter with no pet keeps every kind", standsFor[4599] and standsFor[4601] and standsFor[3927])
	Check("a hunter with no pet has no diet line", select(2, ns.RestockAnyKindTooltip(food)) == nil)

	-- Another class ignores any pet data.
	playerClass, stableDiet = "PALADIN", { "Meat" }
	ns = LoadAnyKind()
	standsFor = ns.RestockAnyKindItemIDs(food, 36)
	Check("only a hunter's Food row follows a pet", standsFor[4601] and standsFor[3927])
	stableDiet = {}
end

do
	-- A staple of the item a Food row is keyed by moves the Food row to another of its foods.
	local ns, env = LoadAnyKind()
	env.wipe = function(t)
		for k in pairs(t) do
			t[k] = nil
		end
	end
	LoadInto("Features/Restocker/Restocker-List.lua", ns, env)
	local list = {}
	local itemID = ns.InsertRestockAnyKindRow(list, "food", 40)
	Check("a Food row goes on the list keyed by the first ladder", itemID == 4599 and list[4599].anyKind == true)
	Check("a list holds one Food row", select(2, ns.InsertRestockAnyKindRow(list, "food", 40)) == "listed")
	Check("a Food row moves off an item a staple wants", ns.RekeyRestockAnyKindRow(list, 4599) == true)
	Check("the moved Food row keeps its Keep", list[4599] == nil and list[21552] and list[21552].amount == 40)
	Check("a plain row is never moved", ns.RekeyRestockAnyKindRow({ [4601] = { itemID = 4601 } }, 4601) == false)
end

--------------------------------------------------------------------------------

print(failures == 0 and "All tests passed." or string.format("%d test(s) failed.", failures))
if failures > 0 then
	os.exit(1)
end
