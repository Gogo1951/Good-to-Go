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
-- Text
--------------------------------------------------------------------------------

--[[
    Features/Utilities.lua's trim and lower-casing, lifted out by their source
    text. "à" (195 160) and "Р" (208 160) end in a byte some computers take
    for a space.
]]
do
	local source = ReadFile("Features/Utilities.lua")
	local first = source:find("function ns.TrimText", 1, true)
	local header = source:find("function ns.LowerLatin", 1, true)
	local last = header and source:find("\nend\n", header, true)
	Check("the text helpers read from Features/Utilities.lua", first ~= nil and last ~= nil)
	if first and last then
		local text = {}
		local chunk = assert(loadstring(source:sub(first, last + 4), "Text helpers"))
		setfenv(chunk, { ns = text, string = string })
		chunk()
		local grave, cyrillic = "Voil\195\160", "\208\160"
		Check("trim drops the spaces around text", text.TrimText(" \t two words \r\n") == "two words")
		Check("trim leaves only spaces empty", text.TrimText("   ") == "")
		Check(
			"trim keeps a letter whose last byte can read as a space",
			text.TrimText(" " .. grave .. " ") == grave and text.TrimText(cyrillic .. " ") == cyrillic
		)
		Check("lower-casing folds A to Z", text.LowerLatin("Opt OUT") == "opt out")
		Check(
			"lower-casing leaves other letters whole",
			text.LowerLatin(grave) == "voil\195\160" and text.LowerLatin(cyrillic) == cyrillic
		)
	end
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
-- Buff Asks
--------------------------------------------------------------------------------

-- Announcements.lua's buff asks in Russian, whose letters take two bytes each, against the chat ceiling.
do
	local ns = {
		L = { ADDON_SHORT_NAME = "GtG" },
		Data = {},
		TARGET_MARKER = "{rt1}",
		CHAT_MESSAGE_MAX_LENGTH = 255,
		db = { global = { messageLanguage = "ruRU" } },
	}
	for _, path in ipairs({ "Data/Message-Languages.lua", "Features/Announcements.lua" }) do
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, { ipairs = ipairs, pairs = pairs, table = table, string = string, tostring = tostring })
		chunk("Good-to-Go", ns)
	end

	local LINK = "|cff71d5ff|Hspell:10938:0|h[Слово силы: Стойкость]|h|r"
	local LONG_NAME = "Александрина"
	local LONG = { LONG_NAME, LONG_NAME, LONG_NAME, LONG_NAME, LONG_NAME }
	local template = ns.GetMessageText("buffAsk")

	local said = ns:BuildBuffRequestMessage(LONG, #LONG, LINK)
	Check(
		"a group ask whose names don't fit counts its players",
		#said <= 255 and said:find("5 чел.", 1, true) ~= nil and not said:find(LONG_NAME, 1, true),
		said
	)
	local whispered = ns:BuildBuffAskWhisper(template, LONG, #LONG, LINK)
	Check(
		"a whispered ask whose names don't fit counts its players",
		whispered ~= nil and #whispered <= 255 and whispered:find("5 чел.", 1, true) ~= nil,
		whispered
	)
	Check(
		"an ask whose names fit names them",
		ns:BuildBuffRequestMessage({ "Анна", "Олег" }, 2, LINK):find("Анна", 1, true) ~= nil
	)
	Check("an emptied whisper sends nothing", ns:BuildBuffAskWhisper("", LONG, #LONG, LINK) == nil)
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
-- Ammo Check
--------------------------------------------------------------------------------

--[[
    Restocker-Ammo-Check.lua's held ammo (ns.HeldAmmoForMerchant) with Keep's
    saved answer, for a gun worn with arrows on the Restock List. Nothing here
    opens the popup: the list goes missing for the weapon changes, so no
    question is asked.
]]
do
	local GUN, OTHER_GUN, ARROW = 101, 102, 201
	local RANGED_SLOT = 18
	local worn = GUN
	local ns = {
		L = {},
		MenuKit = { ROW_HEIGHT = 20 },
		db = { char = { ammoCheckKeptWeapon = 0 } },
	}
	local chunk = assert(loadstring(ReadFile("Features/Restocker/Restocker-Ammo-Check.lua"), "Ammo Check"))
	setfenv(chunk, {
		pairs = pairs,
		ipairs = ipairs,
		table = table,
		C_Item = {
			GetItemInfoInstant = function(item)
				if item == ARROW then
					return item, nil, nil, nil, nil, 6, 2
				end
				return item, nil, nil, nil, nil, 2, 3
			end,
		},
		GetInventoryItemLink = function()
			return worn
		end,
		GetInventoryItemID = function()
			return worn
		end,
		InCombatLockdown = function()
			return false
		end,
	})
	chunk("Good-to-Go", ns)

	local list = { [ARROW] = { amount = 200 } }
	local function Held()
		return ns.HeldAmmoForMerchant(list)[ARROW] == true
	end
	local function Wear(weapon)
		worn = weapon
		ns.OnRestockerEquipmentChanged(RANGED_SLOT)
	end

	Check("ammo check holds back arrows with a gun on", Held())
	ns.db.char.ammoCheckKeptWeapon = GUN
	Check("ammo check buys them once Keep was the answer for that gun", not Held())
	ns.EndAmmoCheckVisit()
	Check("ammo check still keeps them on the next visit", not Held())
	Wear(nil)
	Check("ammo check holds all ammo with no ranged weapon on", Held())
	Wear(GUN)
	Check("ammo check remembers Keep when the same gun goes back on", not Held())
	Wear(OTHER_GUN)
	Check("ammo check forgets Keep when another gun goes on", Held() and ns.db.char.ammoCheckKeptWeapon == 0)
end

--------------------------------------------------------------------------------
-- Restocker Upgrades
--------------------------------------------------------------------------------

--[[
    Restocker-Upgrade.lua over each flavor's own food and ladders: an upgrade
    never touches buff food, and never lands on food or water that restores
    less than what it replaces.
]]
local function LoadUpgrades(flavor)
	-- Season of Discovery's data loads only while its season is on.
	local ns = { L = {}, IS_DISCOVERY = flavor == "Discovery", SCROLL_CHECK_ORDER = {}, SCROLL_DATA = {} }
	for _, name in ipairs({ "Food-and-Water", "Consumable-Upgrade-Paths" }) do
		local path = string.format("Data/%s/%s-%s.lua", flavor, name, flavor)
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, {})
		chunk("Good-to-Go", ns)
	end
	local chunk = assert(loadstring(ReadFile("Features/Restocker/Restocker-Upgrade.lua"), "Upgrades"))
	setfenv(chunk, { ipairs = ipairs, pairs = pairs, table = table, string = string })
	chunk("Good-to-Go", ns)
	return ns
end

for _, flavor in ipairs({ "Camelot", "Discovery", "Mainline", "Mists", "TBC", "Vanilla", "Wrath" }) do
	local ns = LoadUpgrades(flavor)
	local problems = {}
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
		local previous
		for _, tier in ipairs(chain.tiers) do
			local food = ns.FOOD_AND_WATER[tier[2]]
			if food and ns.CanUpgradeRestockItem(tier[2]) then
				if food[1] == 1 then
					problems[#problems + 1] = string.format("  %d is buff food", tier[2])
				end
				if previous and (food[3] < previous[3] or food[5] < previous[5]) then
					problems[#problems + 1] = string.format("  %d restores less than the tier before it", tier[2])
				end
				previous = food
			end
		end
	end
	Check(
		"upgrades on " .. flavor .. " never touch buff food or restore less",
		#problems == 0,
		table.concat(problems, "\n")
	)
end

do
	local ns = LoadUpgrades("Camelot")
	local ROCKSCALE_COD, STRIPED_YELLOWTAIL, MULGORE_SPICE_BREAD = 4594, 21552, 4544
	Check(
		"WoW Forever's fish never upgrade, bread still does",
		not ns.CanUpgradeRestockItem(ROCKSCALE_COD)
			and not ns.CanUpgradeRestockItem(STRIPED_YELLOWTAIL)
			and ns.CanUpgradeRestockItem(MULGORE_SPICE_BREAD)
	)
end

do
	local ns = LoadUpgrades("Vanilla")
	local FRESHLY_BAKED_BREAD, LEVEL = 4541, 60
	ns.L.RESTOCKER_UPGRADED_ITEM = "%s x%d to %s x%d"
	ns.GetItemData = function(itemID)
		return { itemName = tostring(itemID) }
	end
	ns.GetItemHyperlink = tostring
	ns.PrintMessage = function() end
	ns.UpdateRestockList = function() end

	local function Upgraded(row)
		local list = { [FRESHLY_BAKED_BREAD] = row }
		ns.restockSettings = { currentList = "list", lists = { list = list } }
		ns.UpgradeRestockList(LEVEL)
		return list[FRESHLY_BAKED_BREAD] == nil and list[ns.CurrentTierItemID(FRESHLY_BAKED_BREAD, LEVEL)] == row
	end
	Check("a row with an amount upgrades", Upgraded({ amount = 20 }))
	Check("a row at 0 waits to be stored, never upgraded", not Upgraded({ amount = 0, stashToBank = true }))
	Check("a row at 0 with Extra on upgrades", Upgraded({ amount = 0, buyExtra = true }))
end

--------------------------------------------------------------------------------
-- Substitute Food
--------------------------------------------------------------------------------

--[[
    Restocker-Substitute-Food.lua over each flavor's own food and ladders, with
    a stand-in vendor and bags and Always Buy Substitutes on, so whatever it
    would offer lands in the bags.
]]
local function LoadSubstitutes(flavor, list, level)
	local world = { bags = {}, sells = {} }
	local ns = {
		L = setmetatable({}, {
			__index = function(_, key)
				return key
			end,
		}),
		IS_DISCOVERY = flavor == "Discovery",
		MenuKit = { ROW_HEIGHT = 20 },
		merchantIsOpen = true,
		restockSettings = {
			offerSubstituteFood = true,
			autoBuySubstituteFood = true,
			substituteFoodThreshold = 10,
			currentList = "list",
			lists = { list = list },
		},
	}
	for _, name in ipairs({ "Food-and-Water", "Consumable-Upgrade-Paths" }) do
		local path = string.format("Data/%s/%s-%s.lua", flavor, name, flavor)
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, {})
		chunk("Good-to-Go", ns)
	end
	ns.GetMerchantItemInfo = function()
		return "Food", 0, 1, 1, -1, true, true, false
	end
	ns.MerchantSlotItemID = function(index)
		return world.sells[index]
	end
	ns.AfterMerchantBuysLand = function(callback)
		callback()
	end
	ns.BuyFromMerchant = function(itemID, amount)
		world.bags[itemID] = (world.bags[itemID] or 0) + amount
	end
	local chunk = assert(loadstring(ReadFile("Features/Restocker/Restocker-Substitute-Food.lua"), "Substitutes"))
	setfenv(chunk, {
		ipairs = ipairs,
		pairs = pairs,
		table = table,
		string = string,
		math = math,
		type = type,
		C_Item = {
			GetItemCount = function(itemID)
				return world.bags[itemID] or 0
			end,
		},
		GetMerchantNumItems = function()
			return #world.sells
		end,
		UnitLevel = function()
			return level
		end,
	})
	chunk("Good-to-Go", ns)

	-- One vendor selling these foods, none of them on the list.
	function world.Visit(...)
		world.sells = { ... }
		local orders = {}
		for itemID, row in pairs(list) do
			local have = world.bags[itemID] or 0
			if have < row.amount then
				orders[itemID] = { remaining = row.amount - have, bought = 0, startCount = have }
			end
		end
		ns.OfferSubstituteFood(orders)
		ns.EndSubstituteFoodVisit()
	end
	world.ns = ns
	return world
end

for _, flavor in ipairs({ "Camelot", "Discovery", "Mainline", "Mists", "TBC", "Vanilla", "Wrath" }) do
	local foods = {}
	local data = LoadSubstitutes(flavor, {}, 1).ns
	for _, chain in ipairs(data.CONSUMABLE_UPGRADE_CHAINS) do
		if chain.kind == "food" then
			for _, tier in ipairs(chain.tiers) do
				foods[#foods + 1] = tier[2]
			end
		end
	end
	local problems = {}
	for _, wanted in ipairs(foods) do
		local world = LoadSubstitutes(flavor, { [wanted] = { amount = 20 } }, 100)
		for _, sold in ipairs(foods) do
			if sold ~= wanted then
				world.bags = {}
				world.Visit(sold)
				local want, got = data.FOOD_AND_WATER[wanted], data.FOOD_AND_WATER[sold]
				if world.bags[sold] and (got[2] ~= want[2] or got[3] ~= want[3]) then
					problems[#problems + 1] = string.format("  %d bought in place of %d", sold, wanted)
				end
			end
		end
	end
	Check(
		"a substitute on " .. flavor .. " always heals as much as the list's food",
		#problems == 0,
		table.concat(problems, "\n")
	)
end

do
	local BREAD, MEAT, CHEESE, WEAK_MEAT = 8950, 8952, 8932, 2287
	local world = LoadSubstitutes("Vanilla", { [BREAD] = { amount = 20 } }, 60)
	world.bags[BREAD] = 7
	world.Visit(WEAK_MEAT)
	Check("7 of 20 bread held, a vendor with weaker meat sells nothing", world.bags[WEAK_MEAT] == nil)
	world.Visit(WEAK_MEAT, MEAT)
	Check("the same-level meat fills the 13 still short", world.bags[MEAT] == 13 and world.bags[WEAK_MEAT] == nil)
	world.Visit(CHEESE)
	Check("the next vendor's cheese isn't bought on top", world.bags[CHEESE] == nil)
	world.bags[BREAD] = 2
	world.Visit(CHEESE)
	Check("5 bread eaten, the next vendor's cheese fills those 5", world.bags[CHEESE] == 5)
end

do
	local BREAD, MID_BREAD, CHEESE, MID_CHEESE = 8950, 4601, 8932, 3927
	local list = { [BREAD] = { amount = 20 }, [MID_BREAD] = { amount = 10 } }
	local world = LoadSubstitutes("Vanilla", list, 60)
	world.Visit(MID_CHEESE)
	Check("two levels short, a vendor fills only the one it matches", world.bags[MID_CHEESE] == 10)
	world.bags = {}
	world.Visit(MID_CHEESE, CHEESE)
	Check(
		"two levels short, the better food comes first and the levels never add up",
		world.bags[CHEESE] == 20 and world.bags[MID_CHEESE] == nil
	)
end

--------------------------------------------------------------------------------
-- Buff Food in the Food Macro
--------------------------------------------------------------------------------

--[[
    Scanner-Ranking.lua choosing between a strong plain bread and a weak buff
    food for the Food macro, under each pair of the two buff food settings.
]]
do
	local ns = { MULTI_USE_MAX_ITEMS = 1 }
	local chunk = assert(loadstring(ReadFile("Features/Macros-for-Consumables/Scanner/Scanner-Ranking.lua"), "Ranking"))
	setfenv(chunk, { ipairs = ipairs, pairs = pairs, table = table, math = math })
	chunk("Good-to-Go", ns)
	local Ranking = ns.ScanRanking
	local FOOD = { allowBuffFood = true, buffFoodFirstWhenUnfed = true }

	local function Item(id, health, isBuffFood)
		return {
			itemID = id,
			healthValue = health,
			manaValue = 0,
			isBuffFood = isBuffFood,
			isPercent = false,
			isConjured = false,
			isSoulbound = false,
			price = 1,
		}
	end
	local BREAD, WEAK_BUFF, STRONG_BUFF = Item(1, 1054, false), Item(2, 294, true), Item(3, 2000, true)

	local function Eats(whenMissing, whenFed, missingWellFed, bags)
		local settings = { useBuffFoodWhenMissing = whenMissing, useBuffFoodWhenFed = whenFed }
		ns.buffFoodFirst, ns.buffFoodRank = Ranking.BuffFoodPreference(settings, missingWellFed)
		local winner = {}
		for _, item in ipairs(bags) do
			if
				Ranking.IsBetter(item, 1, 1, winner, item.healthValue, Ranking.BuffFoodRank(FOOD), true, false, false)
			then
				Ranking.FillRecord(winner, item, 1, 1, item.healthValue)
			end
		end
		return winner.id
	end

	local weak, strong = { WEAK_BUFF, BREAD }, { STRONG_BUFF, BREAD }
	Check(
		"missing Well Fed, buff food comes first while its box is checked",
		Eats(true, true, true, weak) == 2 and Eats(true, false, true, weak) == 2
	)
	Check(
		"missing Well Fed, buff food comes last while its box is unchecked",
		Eats(false, true, true, weak) == 1
			and Eats(false, true, true, strong) == 1
			and Eats(false, false, true, strong) == 1
	)
	Check(
		"both boxes unchecked still eat buff food when it's all there is",
		Eats(false, false, true, { WEAK_BUFF }) == 2
	)
	Check(
		"already Well Fed, the sub-option decides while the first box is checked",
		Eats(true, true, false, strong) == 3
			and Eats(true, true, false, weak) == 1
			and Eats(true, false, false, strong) == 1
	)
	Check(
		"already Well Fed, the hidden sub-option counts for nothing while the first box is unchecked",
		Eats(false, true, false, strong) == 1 and Eats(false, true, false, { WEAK_BUFF }) == 2
	)
end

--------------------------------------------------------------------------------
-- Fewest Charges
--------------------------------------------------------------------------------

--[[
    Buff-Duty-Button-Attributes.lua aiming a weapon oil's button at the copy
    with the fewest charges, over stand-in bags: each slot holds an item and
    its tooltip's charges line.
]]
do
	local OIL, OTHER = 20748, 20749
	local function Aim(bags, options)
		options = options or {}
		local written
		local ns = {
			CARRIED_BAG_IDS = { 0, 1 },
			merchantIsOpen = options.merchant,
			ReadTooltipLines = function(_, _, bag, slot)
				return { "Brilliant Mana Oil", bags[bag][slot].line }
			end,
		}
		local path = "Features/Buff-Duty/Buff-Duty-Button-Attributes.lua"
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, {
			ipairs = ipairs,
			pairs = pairs,
			pcall = pcall,
			tonumber = tonumber,
			math = math,
			ITEM_SPELL_CHARGES = options.format or "%d |4Charge:Charges;",
			Enum = { PlayerInteractionType = { None = 0, Merchant = 5, MailInfo = 17 } },
			C_PlayerInteractionManager = {
				IsInteractingWithNpcOfType = function(kind)
					return kind == 0 or kind == options.interacting
				end,
			},
			InCombatLockdown = function()
				return options.combat or false
			end,
			C_Item = {
				GetItemCount = function(itemID)
					local count = 0
					for _, slots in pairs(bags) do
						for _, item in ipairs(slots) do
							count = count + (item.id == itemID and 1 or 0)
						end
					end
					return count
				end,
			},
			C_Container = {
				GetContainerNumSlots = function(bag)
					return #bags[bag]
				end,
				GetContainerItemInfo = function(bag, slot)
					local item = bags[bag][slot]
					return { itemID = item.id, isLocked = item.locked }
				end,
			},
		})
		chunk("Good-to-Go", ns)
		local button = {
			SetAttribute = function(_, key, value)
				written = key .. "=" .. value
			end,
		}
		local spec = { item = "item:" .. OIL, itemId = OIL, targetSlot = not options.noHand and 16 or nil }
		local aimed = ns.AimAtFewestCharges(button, spec)
		return aimed and written or (written == nil and "game" or "wrote without saying so")
	end
	local function Item(line, id, locked)
		return { id = id or OIL, line = line, locked = locked }
	end

	local lastIsLowest = { [0] = { Item("5 Charges"), Item("1 Charge", OTHER) }, [1] = { Item("2 Charges") } }
	Check("the oil with the fewest charges is used from a later bag", Aim(lastIsLowest) == "item=1 1")
	Check(
		"the oil with the fewest charges is used from the first slot",
		Aim({ [0] = { Item("1 Charge"), Item("5 Charges") }, [1] = {} }) == "item=0 1"
	)
	Check(
		"a charges line with its plural unresolved is read",
		Aim({ [0] = { Item("5 |4Charge:Charges;"), Item("2 |4Charge:Charges;") }, [1] = {} }) == "item=0 2"
	)
	Check(
		"a charges line with three plural forms is read",
		Aim(
			{ [0] = { Item("5 зарядов"), Item("2 заряда"), Item("1 заряд") }, [1] = {} },
			{ format = "%d |4заряд:заряда:зарядов;" }
		) == "item=0 3"
	)
	Check(
		"one oil, equal oils, a locked slot or an unreadable one leave the pick to the game",
		Aim({ [0] = { Item("2 Charges") }, [1] = {} }) == "game"
			and Aim({ [0] = { Item("5 Charges"), Item("5 Charges") }, [1] = {} }) == "game"
			and Aim({ [0] = { Item("5 Charges"), Item("2 Charges", OIL, true) }, [1] = {} }) == "game"
			and Aim({ [0] = { Item("5 Charges"), Item("Requires Level 45") }, [1] = {} }) == "game"
	)
	Check(
		"no bag slot is named in combat, at a vendor or a mailbox, or for an item with no weapon to go on",
		Aim(lastIsLowest, { combat = true }) == "game"
			and Aim(lastIsLowest, { merchant = true }) == "game"
			and Aim(lastIsLowest, { interacting = 5 }) == "game"
			and Aim(lastIsLowest, { interacting = 17 }) == "game"
			and Aim(lastIsLowest, { noHand = true }) == "game"
	)
end

--------------------------------------------------------------------------------
-- Scrolls of Imbue
--------------------------------------------------------------------------------

--[[
    Buff-Duty-Weapons.lua and Buff-Duty-Scrolls.lua over a dagger and one
    Scroll of Imbue Chillknife, which WoW Forever's data lists both as a
    weapon item and as a Mage scroll. Offered answers how many icons each
    row shows, as "weapon icons/Mage Scrolls icons".
]]
do
	local SCROLL, ENCHANT, DAGGER, DAGGER_ITEM = 275067, 8698, 15, 1
	local function Offered(options)
		local class, level, comprehension = options.class or "MAGE", options.level or 60, options.comprehension or 1
		local entry = {
			key = SCROLL,
			row = {},
			items = { { id = SCROLL, level = 5, itemLevel = 15 } },
			enchants = { [ENCHANT] = true },
			types = 2 ^ DAGGER,
			kind = "OIL",
			layer = "IMBUE",
		}
		local BuffDuty = {
			weaponBuffs = {},
			weaponByEnchant = { [ENCHANT] = entry },
			weaponEntries = {},
			weaponItemEntries = { entry },
			RowOn = function(row)
				return row ~= "mageScrolls" or not options.rowOff
			end,
			RowOut = function()
				return false
			end,
			RowShowSeconds = function()
				return 0
			end,
			WeaponChoiceOn = function()
				return true
			end,
		}
		local ns = {
			BuffDuty = BuffDuty,
			L = setmetatable({}, {
				__index = function()
					return "%s"
				end,
			}),
			Data = {
				WEAPON_LAYERS = { IMBUE = "IMBUE", TEMPORARY = "TEMPORARY" },
				WEAPON_HAND_SLOTS = { MAIN = 16, OFF = 17 },
				WEAPON_HAND_ORDER = { "MAIN", "OFF" },
				WEAPON_ITEM_KIND_HANDS = {},
			},
			db = { global = { buffWindow = { weaponEnabled = true, scrollOff = {} } } },
			WEAPON_ENCHANTS_STACK = true,
			BUFF_DUTY_WEAPON_HANDS = {},
			MAGE_SCROLL_DATA = { { SCROLL, 5, 1, "imbue", ENCHANT, 2 ^ DAGGER } },
			COMPREHENSION_SKILL_LINE_ID = 3012,
			IsPlain = function()
				return true
			end,
			IsIgnored = function()
				return false
			end,
			AreAurasSecret = function()
				return false
			end,
			GetWeaponEnchants = function()
				return { main = {}, off = {} }
			end,
			SetBuffDutyEventHandler = function() end,
		}
		local environment = {
			ipairs = ipairs,
			pairs = pairs,
			next = next,
			select = select,
			setmetatable = setmetatable,
			table = table,
			type = type,
			wipe = function(list)
				for key in pairs(list) do
					list[key] = nil
				end
			end,
			-- single-bit masks only, all this data holds
			bit = {
				lshift = function(value, count)
					return value * 2 ^ count
				end,
				band = function(mask, single)
					return math.floor(mask / single) % 2 == 1 and single or 0
				end,
			},
			Enum = {},
			INVTYPE_WEAPONMAINHAND = "Main Hand",
			INVTYPE_WEAPONOFFHAND = "Off Hand",
			UnitClass = function()
				return class, class
			end,
			UnitLevel = function()
				return level
			end,
			GetUnitName = function()
				return "Player"
			end,
			GetTime = function()
				return 0
			end,
			GetInventoryItemID = function(_, slot)
				return slot == 16 and DAGGER_ITEM or nil
			end,
			GetInventoryItemTexture = function() end,
			C_Item = {
				GetItemCount = function()
					return 1
				end,
				GetItemInfoInstant = function()
					return nil, nil, nil, nil, nil, 2, DAGGER
				end,
			},
			C_SkillInfo = {
				GetSkillLineInfoByID = function()
					return { rank = comprehension }
				end,
			},
			C_UnitAuras = { GetBuffDataByIndex = function() end },
		}
		for _, name in ipairs({ "Weapons", "Scrolls" }) do
			local path = "Features/Buff-Duty/Buff-Duty-" .. name .. ".lua"
			local chunk = assert(loadstring(ReadFile(path), path))
			setfenv(chunk, environment)
			chunk("Good-to-Go", ns)
		end
		local rows, mageIcons = {}, {}
		BuffDuty.BuildWeaponBuffs(class)
		BuffDuty.AddWeaponRows(rows)
		-- Buff-Duty-Self.lua asks for this row only for a Mage with it on.
		if class == "MAGE" and not options.rowOff then
			BuffDuty.AddMageScrollIcons({ column = 1, refreshSeconds = 0 }, mageIcons)
		end
		return (rows[1] and #rows[1].icons or 0) .. "/" .. #mageIcons
	end

	Check("a Mage is offered a Scroll of Imbue once, under Mage Scrolls", Offered({}) == "0/1")
	Check("a Mage with Mage Scrolls off is offered it under Weapon Buffs", Offered({ rowOff = true }) == "1/0")
	Check(
		"a Mage who can't read it as a Mage scroll is offered it under Weapon Buffs",
		Offered({ comprehension = 0 }) == "1/0"
	)
	Check("another class is offered it under Weapon Buffs", Offered({ class = "WARLOCK" }) == "1/0")
end

--------------------------------------------------------------------------------
-- Ranks Still Loading
--------------------------------------------------------------------------------

--[[
    Spell-Ranks.lua over a spell known at Rank 1 whose Rank 2 is at the
    trainer, with Rank 2's text not loaded on the first read.
]]
do
	local KNOWN, UNKNOWN = 1, 2
	local loaded, requests = { [KNOWN] = true }, 0
	local ns = {
		HexToRGB = function()
			return { r = 1, g = 1, b = 1 }
		end,
		TRAINER_SPELLS = { MAGE = { { id = KNOWN, level = 1 }, { id = UNKNOWN, level = 6 } } },
		RecordedTrainerSpellLevels = function()
			return {}
		end,
		IsPlayerSpell = function(id)
			return id == KNOWN
		end,
		ForEachClassSpell = function(read)
			read("Fireball", nil, KNOWN, nil, nil, "Rank 1")
		end,
	}
	local environment = {
		ipairs = ipairs,
		pairs = pairs,
		select = select,
		table = table,
		tonumber = tonumber,
		string = string,
		wipe = function(list)
			for key in pairs(list) do
				list[key] = nil
			end
		end,
		UnitFactionGroup = function()
			return "Horde"
		end,
		UnitRace = function()
			return "Troll", "Troll", 8
		end,
		UnitClass = function()
			return "Mage", "MAGE"
		end,
		C_Spell = {
			GetSpellName = function()
				return "Fireball"
			end,
			GetSpellSubtext = function(id)
				return loaded[id] and "Rank " .. id or ""
			end,
			IsSpellDataCached = function(id)
				return loaded[id] == true
			end,
			RequestLoadSpellData = function()
				requests = requests + 1
			end,
		},
	}
	for _, name in ipairs({ "Spellbook-Utilities", "Spell-Ranks" }) do
		local path = "Features/Enhanced-Spellbook/" .. name .. ".lua"
		local chunk = assert(loadstring(ReadFile(path), path))
		setfenv(chunk, environment)
		chunk("Good-to-Go", ns)
	end
	local first = ns.ReadSpellbook()
	Check(
		"a rank whose text isn't loaded is asked for and waited on",
		first.Fireball == nil and requests == 1 and ns.TakePendingRank(UNKNOWN)
	)
	loaded[UNKNOWN] = true
	local second = ns.ReadSpellbook()
	Check(
		"once its text loads, the rank shows as one to learn and nothing is waited on",
		second.Fireball and second.Fireball.unknown[1].text == "Rank 2" and not ns.TakePendingRank(UNKNOWN)
	)
end

--------------------------------------------------------------------------------

print(failures == 0 and "All tests passed." or string.format("%d test(s) failed.", failures))
if failures > 0 then
	os.exit(1)
end
