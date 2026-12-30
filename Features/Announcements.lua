local _, ns = ...
local L = ns.L

local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- Print Outs (Player Only)
--------------------------------------------------------------------------------

-- The "GtG // " brand that opens every print: the Short Name.
local function GetPrintPrefix()
	return GetColor("INFO") .. L["ADDON_SHORT_NAME"] .. "|r " .. GetColor("SEPARATOR") .. "//" .. "|r "
end

--[[
    A player-only print as chat will show it, without printing it, so the
    options panels' Example lines draw exactly what chat shows. The body is
    white; colors a message embeds (links, class-colored names) sit inside it.
]]
function ns.BuildPrintLine(text)
	return GetPrintPrefix() .. GetColor("TEXT") .. text .. "|r"
end

function ns:PrintMessage(message)
	print(ns.BuildPrintLine(message))
end

local warned = {}

-- Prints a config problem once per session: once per key, or per message when no key is given.
function ns.WarnOnce(message, key)
	key = key or message
	if warned[key] then
		return
	end
	warned[key] = true
	ns:PrintMessage(message)
end

--------------------------------------------------------------------------------
-- Sent Messages (Other Players)
--------------------------------------------------------------------------------

--[[
    Branded sent messages -- Rank Watch's whispers and Buff Duty's buff asks:
    {rt1} Message // GtG. The editable whispers (Editable Whispers, below) are
    signed off here too, so the marker and the name are never part of the
    player's saved text. The body carries a spell link, and SignOff adds
    the leading raid-target marker; the chat system renders both on send (the
    marker becomes the Star icon), so the pipes and braces pass through unchanged.
    WoW Forever blocks raid-marker tokens only in numbered channels, which the
    add-on never sends to.
]]

--[[
    The sign-off ends the line, so the body drops a closing "!" or "." (an ask
    keeps its "?"). A leading "¡" goes only when a closing "!" did, so
    "¡Hola! ¿Me podrías...?" keeps it. Marks are matched as whole UTF-8
    sequences, never a byte class, so a multi-byte character is never cut in half.
]]
local CLOSING_MARKS = { "!", ".", "\239\188\129", "\227\128\130" } -- ! . and full-width ！ 。
local EXCLAMATION_MARKS = { ["!"] = true, ["\239\188\129"] = true } -- ! and full-width ！
local OPENING_MARKS = { "\194\161" } -- ¡

local function TrimSentBody(body)
	local droppedExclamation = false
	local trimmed = true
	while trimmed do
		trimmed = false
		body = body:gsub("[ \t\r\n]+$", "")
		for _, mark in ipairs(CLOSING_MARKS) do
			if body:sub(-#mark) == mark then
				body = body:sub(1, -#mark - 1)
				trimmed = true
				if EXCLAMATION_MARKS[mark] then
					droppedExclamation = true
				end
			end
		end
	end
	if droppedExclamation then
		for _, mark in ipairs(OPENING_MARKS) do
			if body:sub(1, #mark) == mark then
				body = body:sub(#mark + 1)
			end
		end
	end
	return body
end

local function SignOff(body)
	return ns.TARGET_MARKER .. " " .. TrimSentBody(body) .. " // " .. L["ADDON_SHORT_NAME"]
end

--[[
    {word} tokens swap through gsub with a function, never format codes, so a
    stray % can't break the send. A token the message doesn't list stays as
    typed.
]]
local function FillTokens(template, values)
	return (
		template:gsub("{(%a+)}", function(token)
			local value = values[token]
			if value ~= nil then
				return tostring(value)
			end
		end)
	)
end

-- L[formatKey] formatted and signed off, or nil for a key with no text. Bodies carry links, so pipes stay.
local function BuildSent(formatKey, ...)
	local template = L[formatKey]
	if not template or template == "" then
		return nil
	end
	return SignOff(string.format(template, ...))
end

--[[
    A sent line for group chat, built without sending so a caller can measure
    it first.
]]
function ns:BuildAnnounceMessage(formatKey, ...)
	return BuildSent(formatKey, ...)
end

-- Every chat line the add-on sends goes through here, which sends nothing without a channel and a message.
local function Send(message, channel, target)
	if not channel or not message or message == "" then
		return
	end
	C_ChatInfo.SendChatMessage(message, channel, nil, target)
end

--------------------------------------------------------------------------------
-- Whisper Queue
--------------------------------------------------------------------------------

--[[
    Whispers sent in a burst are queued with a small gap instead of sent
    inline: a burst of same-frame whispers risks the server-side chat squelch.
    An empty queue still sends immediately, so the common one-recipient case
    feels instant.
]]
local WHISPER_GAP = 0.35
local nextWhisperAt = 0
local function QueueWhisper(target, message)
	local now = GetTime()
	local delay = nextWhisperAt - now
	if delay < 0 then
		delay = 0
	end
	nextWhisperAt = now + delay + WHISPER_GAP
	if delay == 0 then
		Send(message, "WHISPER", target)
	else
		C_Timer.After(delay, function()
			Send(message, "WHISPER", target)
		end)
	end
end

-- A finished line to its channel: a whisper through the queue, anything else at once.
local function Deliver(channel, target, message)
	if not channel or not message then
		return
	end
	if channel == "WHISPER" then
		QueueWhisper(target, message)
	else
		Send(message, channel, target)
	end
end

--[[
    Every message to other players built from a fixed L key goes through here:
    L[formatKey] formatted, signed off for its channel and delivered. Sends
    nothing without a channel, or for a key with no text. Editable whispers
    keep their own build functions and go through ns:QueueAutomatedWhisper.
]]
function ns:Announce(channel, target, formatKey, ...)
	if not channel then
		return
	end
	Deliver(channel, target, BuildSent(formatKey, ...))
end

--------------------------------------------------------------------------------
-- Buff Requests
--------------------------------------------------------------------------------

-- Up to this many players are named in a buff ask; more are counted instead.
local ASK_MAX_NAMES = 5

--[[
    Names joined the way a sentence lists them: "Katz", "Katz and Aero",
    "Katz, Aero, and Spek". Exposed for the Party Buffs menu's whisper row.
]]
local function JoinNames(names, pairFormat, lastFormat)
	if #names == 1 then
		return names[1]
	elseif #names == 2 then
		return L[pairFormat or "LIST_PAIR_FORMAT"]:format(names[1], names[2])
	end
	local head = table.concat(names, L["LIST_SEPARATOR"], 1, #names - 1)
	return L[lastFormat or "LIST_LAST_FORMAT"]:format(head, names[#names])
end
ns.JoinNames = JoinNames

--[[
    The same joins for what goes out to other players, in the Send Messages In
    language's own words (Data.MESSAGE_LANGUAGES) rather than the client's.
]]
local function JoinSent(names, pairField, lastField)
	if #names == 1 then
		return names[1]
	elseif #names == 2 then
		return ns.GetDefaultMessage(pairField or "listPair"):format(names[1], names[2])
	end
	local head = table.concat(names, ns.GetDefaultMessage("listSeparator"), 1, #names - 1)
	return ns.GetDefaultMessage(lastField or "listLast"):format(head, names[#names])
end

local function JoinSentChoices(names)
	return JoinSent(names, "listOrPair", "listOrLast")
end

-- Whether an ask counts its players rather than naming them: past ASK_MAX_NAMES, or without a name for each.
local function AsksByCount(names, count)
	return count > ASK_MAX_NAMES or #names ~= count or count == 0
end

local function FillBuffRequest(names, count, link)
	local field, values = "partyAskNames", { spell = link or "" }
	if AsksByCount(names, count) then
		field, values.count = "partyAskCount", count
	elseif count == 1 then
		field, values.names = "partyAskOne", names[1]
	else
		values.names = JoinSent(names)
	end
	return SignOff(FillTokens(ns.GetDefaultMessage(field), values))
end

--[[
    The ask said to the group, in the Send Messages In language like the
    whispers. names are without realms. "Could someone give 7 people
    [Arcane Intellect], please?" past ASK_MAX_NAMES, and when the names run
    the line past the chat ceiling (Cyrillic takes two bytes a letter), since
    the game rejects it. Built without sending, for the panel's Example and
    the diagnostics to measure.
]]
function ns:BuildBuffRequestMessage(names, count, link)
	names = names or {}
	local message = FillBuffRequest(names, count, link)
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH and names[1] then
		return FillBuffRequest({}, count, link)
	end
	return message
end

-- A Party-Buffs icon's click: the ask said to the whole group.
function ns:SayBuffRequest(names, count, link)
	Deliver(ns:GetGroupChatChannel(), nil, ns:BuildBuffRequestMessage(names, count, link))
end

ns.BUFF_ASK_MAX_NAMES = ASK_MAX_NAMES

--------------------------------------------------------------------------------
-- Editable Whispers
--------------------------------------------------------------------------------

--[[
    The whispers a player words themselves on the options panels: Buff Duty's
    whispered ask, and Rank Watch's tip, opt-out offer and opt-out reply.

    Each whisper has two builders. Its fill function builds the message as
    typed, however long, so the panel can tell when it runs past the chat
    ceiling. Its build function is what sends: nil for empty text, which sends
    no whisper, and the default text of the language whispers go out in
    (ns.GetDefaultMessage) when the player's own runs past the ceiling, or nil
    again when even the default does, since the game rejects the line. The
    Example lines, the Too Long lines, Send Test to Me and the real sends all
    go through them.
]]

-- The default text when `template` is too long to send, else nil for empty text, else the message as filled; nil when even the default is too long.
local function BuildEditable(template, fill, field)
	if not template or template == "" then
		return nil
	end
	local message = fill(template)
	if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
		message = fill(ns.GetDefaultMessage(field))
		if #message > ns.CHAT_MESSAGE_MAX_LENGTH then
			return nil
		end
	end
	return message
end

--[[
    While the text is still the default, one player and a count take their own
    default forms (buffAskOne, buffAskCount), so the grammar fits the count.
]]
function ns.FillBuffAskWhisper(template, names, count, link)
	names = names or {}
	local values = { spell = link or "" }
	if template == ns.GetDefaultMessage("buffAsk") and (count == 1 or AsksByCount(names, count)) then
		template = ns.GetDefaultMessage(count == 1 and #names == 1 and "buffAskOne" or "buffAskCount")
		values.count = count
	end
	if AsksByCount(names, count) then
		values.names = ns.GetDefaultMessage("askPeople"):format(count)
	else
		values.names = JoinSent(names)
	end
	return SignOff(FillTokens(template, values))
end

-- Counts its players instead when even the default text can't hold their names. Emptied text still sends nothing.
function ns:BuildBuffAskWhisper(template, names, count, link)
	local function Build(named)
		return BuildEditable(template, function(text)
			return ns.FillBuffAskWhisper(text, named, count, link)
		end, "buffAsk")
	end
	return Build(names) or (names and names[1] and Build({})) or nil
end

function ns.FillBuffAskTargetWhisper(template, name, spells)
	local joined = spells and spells[1] and JoinSentChoices(spells) or ""
	return SignOff(FillTokens(template, { name = name or "", spells = joined }))
end

function ns:BuildBuffAskTargetWhisper(template, name, spells)
	return BuildEditable(template, function(text)
		return ns.FillBuffAskTargetWhisper(text, name, spells)
	end, "buffAskTarget")
end

local TIP_FIELDS = { pet = "rankWatchTipPet", demon = "rankWatchTipDemon" }

function ns.RankWatchTipField(form)
	return TIP_FIELDS[form] or "rankWatchTip"
end

-- Tries the linked spell, then the bare name when the link won't fit; never cuts, since a cut could break a link.
function ns.FillRankWatchTipWhisper(template, linkedSpell, namedSpell, level, petName)
	local message
	for _, spell in ipairs({ linkedSpell or "", namedSpell or "" }) do
		message = SignOff(FillTokens(template, { spell = spell, level = level, pet = petName }))
		if #message <= ns.CHAT_MESSAGE_MAX_LENGTH then
			return message
		end
	end
	return message
end

function ns:BuildRankWatchTipWhisper(form, template, linkedSpell, namedSpell, level, petName)
	return BuildEditable(template, function(text)
		return ns.FillRankWatchTipWhisper(text, linkedSpell, namedSpell, level, petName)
	end, ns.RankWatchTipField(form))
end

-- Rank Watch's opt-out offer, with a player's second tip in a session. It has no tokens.
function ns.FillOptOutOfferWhisper(template)
	return SignOff(template)
end

function ns:BuildOptOutOfferWhisper(template)
	return BuildEditable(template, ns.FillOptOutOfferWhisper, "rankWatchOptOut")
end

-- Rank Watch's reply to a group member who whispered "Opt Out". It has no tokens.
function ns.FillOptOutDoneWhisper(template)
	return SignOff(template)
end

function ns:BuildOptOutDoneWhisper(template)
	return BuildEditable(template, ns.FillOptOutDoneWhisper, "rankWatchOptOutDone")
end

--[[
    The chat the whole group reads: an instance group's own (a battleground's,
    say) first, since raid and party chat do not reach it, then raid, then
    party. Nil when the player is in no group.
]]
function ns:GetGroupChatChannel()
	if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
		return "INSTANCE_CHAT"
	elseif IsInRaid() then
		return "RAID"
	elseif IsInGroup() then
		return "PARTY"
	end
	return nil
end

--[[
    An automated whisper already built (a buff ask from a Party-Buffs icon's
    right-click, a Rank Watch report), queued so a burst of them is spaced out.
]]
function ns:QueueAutomatedWhisper(target, message)
	Deliver("WHISPER", target, message)
end

--[[
    The options panels' Send Test to Me: an editable whisper exactly as another
    player gets it, sent to the player's own character, so they see the marker
    and the links drawn by real chat rather than by the panel.
]]
function ns:WhisperTestToSelf(message)
	local me = GetUnitName("player", true)
	if message and me then
		Send(message, "WHISPER", me)
	end
end
