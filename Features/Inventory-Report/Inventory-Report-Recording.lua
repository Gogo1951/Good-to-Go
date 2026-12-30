local _, ns = ...

--[[
    Inventory Report -- the block item tooltips gain under the game's own lines:
    this character on top, then one line per other character holding some,
    each with its mail, bags and bank in columns, then the total across every
    character on the realm. A blank line sets each part apart.

        Inventory Report                                GtG

          Gogodruid              0 Mail     7 Bag    18 Bank

          Coinpurse              0 Mail     0 Bag    30 Bank
          Thornhoof              5 Mail     7 Bag    20 Bank

          Total                                           87

    A gold title with the short name in gray on its right, then double lines,
    each two spaces in from the header so the rows read as the block's own,
    and every name wears its class color.

    Two halves. The recording half, this file, keeps a snapshot of every character's bags,
    bank and mail on ns.db.global.inventory, so an alt's counts can show while it is
    logged out. All are read while the character is playing -- the bags
    whenever they change, the bank and the mailbox whenever they are open,
    which is the only time an add-on can read them -- and written down at
    logout. Items mailed to an alt go on that alt's mail as they are sent. The
    reporting half adds the lines.

    Snapshots, then, for everything but the current character's bags, which are
    read live: an alt's counts are as of its last logout, and a bank's as of its
    last visit. A bank or mailbox not seen yet, this character's or an alt's,
    shows a gray "?" and adds 0 to the total until it has been opened once. Mail
    is as of the last mailbox visit, plus whatever this account's other
    characters have sent since. Items sent to a mailbox never opened show their
    count, and everything else in it stays "?" (mailSentOnly on its record).

    Only characters on the current realm are listed, and only those holding the
    item. Items cannot be mailed across realms, so a count there answers nothing
    the player can act on from here.

    Switched off from the Inventory Report panel (ns.db.global.inventoryReport):
    most auction add-ons put their own
    counts on the same tooltips, and two sets of numbers under one item is
    noise.
]]

-- The bank's contents can still be arriving when BANKFRAME_OPENED fires; one late look catches them.
local BANK_SETTLE_DELAY = 0.5

-- The most items one mail can carry, sent and received; Blizzard's own numbers for them load with its mail window.
local SEND_ATTACHMENT_SLOTS = 12
local INBOX_ATTACHMENT_SLOTS = 16

--------------------------------------------------------------------------------
-- Saved Format
--------------------------------------------------------------------------------

--[[
    One saved line per character per place: "itemID:count" pairs, space
    separated and in itemID order. WoW's serializer spreads a table over a line
    per key, and a character's bank can hold a few hundred different items, so
    this keeps the file to one short line each -- the same habit the Restock
    List keeps for its rows (Restocker-Saved-Format.lua).
]]
local function Pack(counts)
	local itemIDs = {}
	for itemID in pairs(counts) do
		itemIDs[#itemIDs + 1] = itemID
	end
	table.sort(itemIDs)

	local parts = {}
	for index, itemID in ipairs(itemIDs) do
		parts[index] = itemID .. ":" .. counts[itemID]
	end
	return table.concat(parts, " ")
end

local function Unpack(text)
	local counts = {}
	for itemID, count in string.gmatch(text or "", "(%d+):(%d+)") do
		counts[tonumber(itemID)] = tonumber(count)
	end
	return counts
end

--------------------------------------------------------------------------------
-- Containers
--------------------------------------------------------------------------------

-- The bags the player carries, Forever's reagent bag included (ns.CARRIED_BAG_IDS in Utilities).
local function PlayerBagIDs()
	return ns.CARRIED_BAG_IDS
end

-- The bank's containers, the same list the Restocker reads (ns.BankBagIDs in Features/Utilities.lua).
local BankBagIDs = ns.BankBagIDs

local function CountItems(bagIDs)
	local counts = {}
	for _, bagID in ipairs(bagIDs) do
		for slot = 1, C_Container.GetContainerNumSlots(bagID) or 0 do
			local info = C_Container.GetContainerItemInfo(bagID, slot)
			if info and info.itemID then
				counts[info.itemID] = (counts[info.itemID] or 0) + (info.stackCount or 1)
			end
		end
	end
	return counts
end

--------------------------------------------------------------------------------
-- Recording
--------------------------------------------------------------------------------

local record

--[[
    This character's bags as last read, which is what a logout saves. They are
    read while the character is playing -- on arriving in the world, and at
    every change after that -- and never at the logout itself: on Forever a
    read made at PLAYER_LOGOUT can find nothing, which would save every
    character's bags as empty. nil until a read has been made, so a session that never
    saw its bags leaves the file's last snapshot alone.
]]
local bagCounts

-- A bag change arrived mid-fight; the read it asked for is owed when the fight ends.
local bagsChangedInCombat = false

--[[
    This character's bank: the last visit's snapshot at login, then each scan
    while the window is open. nil until the bank has been seen at all: the
    report shows that as "?", and a logout writes no bank line over it.
]]
local bankCounts

local bankIsOpen = false

--[[
    This character's mail: the saved line at login, then each scan while the
    mailbox is open. nil until there is either, as with the bank: the report
    shows that as "?". A saved line can hold only what this account's other
    characters sent (record.mailSentOnly), until the first scan.
]]
local mailCounts

-- The inbox is read only between these two: away from a mailbox the client can answer that it is empty.
local mailIsOpen = false

--[[
    The backpack has slots whenever the bags can be read at all, so a backpack
    with none is the client not answering, and the last read stands. Bags that
    are empty still have their slots, and are recorded as empty.
]]
local function ScanBags()
	if (C_Container.GetContainerNumSlots(BACKPACK_CONTAINER) or 0) > 0 then
		bagCounts = CountItems(PlayerBagIDs())
	end
end

local function ScanBank()
	bankCounts = CountItems(BankBagIDs())
end

--[[
    Every item waiting in the mailbox. C.O.D. mail is left out: it isn't this
    character's until it is paid for. The client loads 50 mails at a time, so
    a fuller mailbox counts what it shows and catches up as mail is taken.
]]
local function ScanMail()
	local counts = {}
	for index = 1, GetInboxNumItems() or 0 do
		local _, _, _, _, _, codAmount, _, itemCount = GetInboxHeaderInfo(index)
		if itemCount and (codAmount or 0) == 0 then
			for slot = 1, INBOX_ATTACHMENT_SLOTS do
				local _, itemID, _, count, _, _, isCurrency = GetInboxItem(index, slot)
				if itemID and not isCurrency then
					counts[itemID] = (counts[itemID] or 0) + (count or 1)
				end
			end
		end
	end
	mailCounts = counts
	record.mailSentOnly = nil
end

--[[
    Writes down what was last read: nothing is asked of the client here (see
    bagCounts). Run from AceDB's OnDatabaseShutdown rather than PLAYER_LOGOUT:
    AceDB's own logout handler runs first (its frame is older than Core's) and
    strips every value equal to its default, inventoryReport = true among them,
    so a PLAYER_LOGOUT handler reads the switch as off and saves nothing. This
    callback fires inside that handler, before the strip.
]]
local function SaveSnapshot()
	if not (record and ns.db.global.inventoryReport) then
		return
	end
	if bagCounts then
		record.bags = Pack(bagCounts)
	end
	if bankCounts then
		record.bank = Pack(bankCounts)
	end
	if mailCounts then
		record.mail = Pack(mailCounts)
	end
end

--------------------------------------------------------------------------------
-- Mail to Alts
--------------------------------------------------------------------------------

local function SameName(left, right)
	if strcmputf8i then
		return strcmputf8i(left, right) == 0
	end
	return ns.LowerLatin(left) == ns.LowerLatin(right)
end

-- The recorded character on this realm a mail is addressed to, by its name or "Name-Realm", in any case.
local function AltRecord(recipient)
	local name = strtrim(recipient or "")
	local realm = GetRealmName()
	for key, entry in pairs(ns.db.global.inventory) do
		if entry ~= record and entry.realm == realm and entry.name then
			if SameName(name, entry.name) or SameName(name, key) then
				return entry
			end
		end
	end
end

-- The mail on its way out, { record, counts }, until the server says whether it went; nil with none to an alt.
local outgoing

--[[
    Runs right after every SendMail, whoever called it, while the items are
    still attached. They go on the alt's record only once the mail has gone
    (MAIL_SEND_SUCCESS): a refused one never left.
]]
local function OnSendMail(recipient)
	outgoing = nil
	local alt = ns.db.global.inventoryReport and AltRecord(recipient)
	if not alt then
		return
	end
	local counts = {}
	for slot = 1, SEND_ATTACHMENT_SLOTS do
		local _, itemID, _, count = GetSendMailItem(slot)
		if itemID then
			counts[itemID] = (counts[itemID] or 0) + (count or 1)
		end
	end
	if next(counts) then
		outgoing = { record = alt, counts = counts }
	end
end

local function RecordOutgoing()
	if not outgoing then
		return
	end
	-- A mailbox never opened: the line about to be written holds only what was sent to it.
	if not outgoing.record.mail then
		outgoing.record.mailSentOnly = true
	end
	local mail = Unpack(outgoing.record.mail)
	for itemID, count in pairs(outgoing.counts) do
		mail[itemID] = (mail[itemID] or 0) + count
	end
	outgoing.record.mail = Pack(mail)
	outgoing = nil
	ns.ResetInventoryReportOthers()
end

-- A hook cannot be removed, so it is installed once however often login runs.
local sendMailHooked = false

local function HookSendMail()
	if not sendMailHooked then
		sendMailHooked = true
		hooksecurefunc("SendMail", OnSendMail)
	end
end

--------------------------------------------------------------------------------
-- Lifecycle
--------------------------------------------------------------------------------

-- The callback's owner; RegisterCallback replaces an earlier one under the same owner, so a second login adds none.
local shutdownListener = {}

--[[
    Called by the Restocker's PLAYER_LOGIN branch (Restocker-Events.lua), after
    ns.InitializeRestocker.
    Name, realm and class are refreshed every login. A renamed or transferred
    character gets a new key, so its old record, found by the GUID a rename
    keeps, is dropped here, and its Currency Replenish record, which holds no
    GUID, moves to the new key with it, that feature on or off. A record saved
    before the GUID was stored goes only once its character logs in under the
    old key again. The name is the whole
    one, a Forever character's surname included (ns.GetPlayerFullName in
    Utilities). A record under this key with another GUID belonged to a
    deleted character of the same name, so its bags, bank and mail are dropped,
    and its bank and mail show "?" until this character opens them.

    The class is read by the Restock List as well, which colors the characters
    on a list by it (Features/Restocker/Restocker-Saved-Lists.lua).
]]
function ns.InitializeInventoryReport()
	local inventory = ns.db.global.inventory
	local key = ns.GetCharacterKey()
	record = inventory[key] or {}
	inventory[key] = record

	local _, classToken = UnitClass("player")
	record.name = ns.GetPlayerFullName()
	record.realm = GetRealmName()
	record.class = classToken

	local guid = UnitGUID("player")
	if guid and not ns.IsSecretValue(guid) then
		if record.guid and record.guid ~= guid then
			record.bags = nil
			record.bank = nil
			record.mail = nil
			record.mailSentOnly = nil
		end
		record.guid = guid
		for otherKey, entry in pairs(inventory) do
			if otherKey ~= key and entry.guid == guid then
				ns.CurrencyReplenish.RenameCharacter(otherKey, key)
				inventory[otherKey] = nil
			end
		end
	end

	bagCounts = nil
	bagsChangedInCombat = false
	bankCounts = record.bank and Unpack(record.bank) or nil
	mailCounts = record.mail and Unpack(record.mail) or nil
	outgoing = nil

	ns.db.RegisterCallback(shutdownListener, "OnDatabaseShutdown", SaveSnapshot)
	HookSendMail()
	ns.HookInventoryReportTooltipsLater()
end

--[[
    The Inventory Report panel's switch. Off, the recorders stop hearing the bags
    (ns.SyncRestockerEvents); back on, the bags are read at once rather than at
    their next change. The bank and mailbox closing aren't heard while it is
    off, so both count as closed from the moment it goes off.
]]
function ns.SetInventoryReportEnabled(value)
	ns.db.global.inventoryReport = value
	ns.SyncRestockerEvents()
	if value then
		ScanBags()
	else
		bankIsOpen = false
		mailIsOpen = false
	end
end

--[[
    Remove Character, on the Inventory Report panel and in Currency Replenish's
    menu: clears another character everywhere. Its bags, bank and mail leave every
    tooltip, its gold leaves Currency Replenish (and it stops being a bank), and
    its Restock List choice goes with it, so its name stops reserving list names.
    Works with only one of its two records. Logging in on it records it again.
]]
function ns.RemoveRecordedCharacter(key)
	if key == ns.GetCharacterKey() then
		return
	end
	local inventory = ns.db.global.inventory
	local removed = inventory[key]
	if type(removed) ~= "table" then
		removed = ns.db.global.currencyReplenish.characters[key]
	end
	inventory[key] = nil
	ns.CurrencyReplenish.RemoveCharacter(key)
	if removed and removed.name and removed.realm then
		ns.db.global.restocker.listChoices[ns.ProfileNameForCharacter(removed.name, removed.realm)] = nil
	end
	ns.ResetInventoryReportOthers()
end

--[[
    Handlers keyed by event name, read by the Restocker's dispatcher (Features/Restocker/Restocker-Events.lua),
    which has no combat guard: every one only reads containers and mail or writes
    saved variables. The logout save is SaveSnapshot, on AceDB's shutdown callback.
]]
ns.inventoryEventHandlers = {
	-- Login and every loading screen after it: the first read, for a session in which the bags never change.
	PLAYER_ENTERING_WORLD = function()
		ScanBags()
	end,
	BANKFRAME_OPENED = function()
		bankIsOpen = true
		ScanBank()
		C_Timer.After(BANK_SETTLE_DELAY, function()
			if bankIsOpen then
				ScanBank()
			end
		end)
	end,
	--[[
	    The client also fires this on loading screens with no bank open, which
	    is harmless here: the last scan simply stands.
	]]
	BANKFRAME_CLOSED = function()
		bankIsOpen = false
	end,
	--[[
	    Every change to the bags is read as it lands, so the snapshot is current
	    whenever the session ends. Not mid-fight: a hunter's every shot changes
	    the bags, so a fight's changes are read once, when it is over. A logout
	    taken mid-fight saves the bags as they were when it began.

	    While the bank is open, every move in or out of it -- the Restocker's own
	    or the player's -- lands here too, so the bank's snapshot ends the visit
	    current.
	]]
	BAG_UPDATE_DELAYED = function()
		if InCombatLockdown() then
			bagsChangedInCombat = true
		else
			ScanBags()
		end
		if bankIsOpen then
			ScanBank()
		end
	end,
	PLAYER_REGEN_ENABLED = function()
		if bagsChangedInCombat then
			bagsChangedInCombat = false
			ScanBags()
		end
	end,
	MAIL_SHOW = function()
		mailIsOpen = true
	end,
	MAIL_CLOSED = function()
		mailIsOpen = false
	end,
	-- The inbox arriving, and every mail opened, emptied or deleted after that.
	MAIL_INBOX_UPDATE = function()
		if mailIsOpen then
			ScanMail()
		end
	end,
	MAIL_SEND_SUCCESS = RecordOutgoing,
	MAIL_FAILED = function()
		outgoing = nil
	end,
}

-- This character's saved entry, its bank and mail as last read, and the saved counts' format, for the tooltip half.
function ns.GetInventoryRecord()
	return record
end

function ns.GetInventoryBankCounts()
	return bankCounts
end

function ns.GetInventoryMailCounts()
	return mailCounts
end

ns.UnpackInventoryCounts = Unpack
