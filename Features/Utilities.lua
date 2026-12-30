local _, ns = ...

--[[
    Utilities -- stateless, cross-cutting helpers used by multiple files: the
    text trim and lower-casing, the color accessor, cross-client API shims,
    the secret-value checks, and the spell link, GUID, unit and buff-duration helpers several features share,
    the duration wording, and the side a tooltip opens on. No
    module state beyond the hidden tooltip Era and TBC read tooltip text
    through; the one saved-data read is ns.GetClassesByProfileName's, of
    ns.db.global.inventory. A feature's own helpers live in its folder, in
    a <Feature>-Utilities.lua where it has one.
]]

--------------------------------------------------------------------------------
-- Text
--------------------------------------------------------------------------------

--[[
    Names and typed text are UTF-8, and Lua works on bytes: on some computers
    %s and string.lower take one byte of an accented, Cyrillic, Korean or
    Chinese letter for a space or a letter of its own, which breaks the letter.
    So these name the bytes they touch.
]]
function ns.TrimText(text)
	return text:match("^[ \t\r\n]*(.-)[ \t\r\n]*$")
end

-- A to Z to lower case; every other letter comes through as it is.
function ns.LowerLatin(text)
	return (text:gsub("[A-Z]", string.lower))
end

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

--[[
    Derived color table and accessor. The raw hex palette lives in
    Data/Data.lua (ns.PALETTE); this file prefixes each entry with the
    |cff escape and exposes ns.GetColor. Append |r at the point of use.
]]
local COLOR_PREFIX = "|cff"

local COLORS = {}
for key, hex in pairs(ns.PALETTE) do
	COLORS[key] = COLOR_PREFIX .. hex
end

ns.COLORS = COLORS

function ns.GetColor(key)
	return COLORS[key] or COLORS.TEXT
end

--[[
    "RRGGBB" to the {r, g, b} 0-1 triple the frame APIs take. Exposed rather than
    kept private to the palette loop below because the Restock window converts
    its own colors (ns.RESTOCKER_WINDOW_COLORS in Data/Data.lua) with it too, so
    every color is kept as the hex it was chosen as, never as hand-divided decimals.
]]
function ns.HexToRGB(hex)
	return {
		r = tonumber(hex:sub(1, 2), 16) / 255,
		g = tonumber(hex:sub(3, 4), 16) / 255,
		b = tonumber(hex:sub(5, 6), 16) / 255,
	}
end

--[[
    The same palette as numbers, for the APIs that take components rather than
    an escape string -- SetTextColor, SetColorTexture, SetVertexColor. Derived
    from ns.PALETTE at load rather than written out again, so a palette edit
    reaches the drawn frames and the colored text together instead of moving
    one and leaving the other behind.
]]
ns.COLORS_RGB = {}
for key, hex in pairs(ns.PALETTE) do
	ns.COLORS_RGB[key] = ns.HexToRGB(hex)
end

--[[
    A line in the middle of the screen, where the game puts its own "can't do
    that" messages: ns.ShowUIError in OFF red for something refused, and
    ns.ShowUINotice in TITLE gold for a plain status. Each opens with
    "GtG // ", added here, so callers pass the message alone.
]]
local function ShowUIMessage(text, key)
	local color = ns.COLORS_RGB[key]
	UIErrorsFrame:AddMessage(ns.L["ADDON_SHORT_NAME"] .. " // " .. text, color.r, color.g, color.b)
end

function ns.ShowUIError(text)
	ShowUIMessage(text, "OFF")
end

function ns.ShowUINotice(text)
	ShowUIMessage(text, "TITLE")
end

--[[
    GameTooltip owned by owner, opened away from the screen's edges by the halves Menu-Kit opens its menus by:
    left of owner when its center is on the right half of the screen, below it when on the top half.
]]
local TOOLTIP_ANCHORS = {
	up = { left = "ANCHOR_LEFT", right = "ANCHOR_RIGHT" },
	down = { left = "ANCHOR_BOTTOMLEFT", right = "ANCHOR_BOTTOMRIGHT" },
}

function ns.SetTooltipOwner(owner)
	local x, y = owner:GetCenter()
	local scale = owner:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local openLeft = (x or 0) * scale > UIParent:GetWidth() / 2
	local openDown = (y or 0) * scale > UIParent:GetHeight() / 2
	GameTooltip:SetOwner(owner, TOOLTIP_ANCHORS[openDown and "down" or "up"][openLeft and "left" or "right"])
end

--[[
    A class's color as an escape, for a character's name: the hex from
    ns.CLASS_COLORS (Data/Data.lua) behind the same prefix. nil for no class
    and for one the table does not hold, so each caller says what a name of
    unknown class falls back to. Append |r at the point of use.
]]
function ns.GetClassColor(classToken)
	local hex = classToken and ns.CLASS_COLORS[classToken]
	return hex and (COLOR_PREFIX .. hex) or nil
end

--[[
	A player's name in their class color, for a chat line drawn in the TEXT color (ns.BuildPrintLine): the line's
	color picks up again after it. Plain where the class is unknown.
]]
function ns.ClassColoredName(name, classToken)
	local color = ns.GetClassColor(classToken)
	return color and (color .. name .. "|r" .. ns.GetColor("TEXT")) or name
end

-- A class's name in the client's language, in its class color, white for a class the table does not hold.
function ns.ClassName(classToken)
	return (ns.GetClassColor(classToken) or ns.GetColor("TEXT"))
		.. (LOCALIZED_CLASS_NAMES_MALE[classToken] or classToken)
		.. "|r"
end

--------------------------------------------------------------------------------
-- Spell Knowledge
--------------------------------------------------------------------------------

--[[
    On Forever the IsSpellKnown and IsPlayerSpell globals exist only in
    Blizzard's deprecation layer, which the loadDeprecationFallbacks CVar
    switches off. C_SpellBook ships on all three clients, so these read it
    directly: ns.IsSpellKnown is exactly the deprecated IsSpellKnown (in the
    spellbook, overrides excluded) and ns.IsPlayerSpell is IsPlayerSpell.
    Callers wanting "does the player know it" test both.
]]
function ns.IsSpellKnown(spellID)
	return C_SpellBook.IsSpellInSpellBook(spellID, Enum.SpellBookSpellBank.Player, false)
end

function ns.IsPlayerSpell(spellID)
	return C_SpellBook.IsSpellKnown(spellID)
end

--------------------------------------------------------------------------------
-- Client Differences
--------------------------------------------------------------------------------

--[[
    One accessor per API the engines differ on, resolved once here so every
    caller agrees and Diagnostics' API Endpoints show which side a client took.
    Each answers on every client, neutrally where the client lacks the API:

      ns.FetchPurchasedBankTabIDs()  Forever's character bank is the C_Bank
                                     tabs the player bought; nil on Era and
                                     TBC, which have BANK_CONTAINER and bags.
      ns.BankBagIDs()                The character bank's container IDs, the
                                     main bank first: those tabs on Forever,
                                     BANK_CONTAINER and seven bags elsewhere.
      ns.GetReagentBagID()           Forever's equipped reagent bag; nil on
                                     Era, TBC and Mists, which have none.
      ns.GetNumTalentTabs()          The classic talent trees; nil from MoP on,
                                     whose talents are specializations.
      ns.UnitCharacterPoints(unit)   Unspent talent points; nil on Forever.
      ns.IsSecretValue(value)        Forever's secret values; false elsewhere.
      ns.GetPlayerFullName()         This character's name: the first name and
                                     surname on Forever, the one name on Era
                                     and TBC.
      ns.GetNumQuestLogEntries(),    The quest log: a quest ID, nil for a
      ns.GetQuestLogQuestID(index)   header line.
      ns.GetNumSkillLines(),         The skill list, in the legacy return order.
      ns.GetSkillLineInfo(index),
      ns.ExpandSkillHeader(index),   Opening and closing a skill header; nil
      ns.CollapseSkillHeader(index)  where the client has neither call.
      ns.GetPetFoodTypes()           The pet's diets, as a list.
      ns.GetMerchantItemInfo(index)  A merchant slot, in the legacy return
                                     order as far as the eighth value, whether
                                     the slot costs something besides gold.
      ns.GetMerchantItemID(index)    The item a merchant slot sells; nil where
                                     the client has no such reader.
      ns.GetPartyAssignment(...),    The group's Main Tank mark, assigned
      ns.UnitGroupRolesAssigned(u),  role, your own group-finder roles, and a
      ns.GetLFGRoles(),              resurrection on its way to a unit; each
      ns.UnitHasIncomingResurrection nil where the client lacks the call.
      ns.AddItemTooltipPostCall(     Runs a function with each item tooltip of
        tooltips, func)              those given and its item ID: Retail's
                                     TooltipDataProcessor on Forever, the
                                     OnTooltipSetItem script on Era and TBC.
      ns.AddSpellTooltipPostCall(    The same for every spell tooltip, with
        func)                        its spell ID.
      ns.GetPetSpellBookSlot(slot),  The pet's spellbook: a slot's spell, how
      ns.GetNumPetSpells(),          many slots it has, and the pickup that
      ns.PickupPetSpellBookItem(s)   puts a slot's spell on the cursor.
      ns.GetNumSpecGroups(),         Dual spec's talent groups and the active
      ns.GetActiveSpecGroup()        one; nil where the client can't say.

    Forever runs on the Retail client, which has dropped the legacy quest,
    skill, pet and merchant readers for namespaced ones that return a table;
    Era and TBC have only the legacy globals. Spell names need no shim: every
    call site reads C_Spell.GetSpellName, which all three clients ship.
]]
-- Bank bag ids follow the player's own, offset by NUM_BAG_SLOTS: 5..10 on Classic Era (six slots), 5..11 on TBC.
local BANK_BAG_COUNT = 7

--[[
    The character bank's layout is chosen once, by whether the client has bank
    tabs at all, never by what the tab list answers: Forever's is the C_Bank
    tabs the player has bought, which can change at any visit, and none (an
    empty list) while that answer isn't in yet; Era and TBC have BANK_CONTAINER
    and seven bank bag IDs, TBC's count, whose seventh holds no slots on Era and
    so reads as empty.
]]
if C_Bank and C_Bank.FetchPurchasedBankTabIDs then
	function ns.FetchPurchasedBankTabIDs()
		return C_Bank.FetchPurchasedBankTabIDs(Enum.BankType.Character)
	end

	function ns.BankBagIDs()
		return ns.FetchPurchasedBankTabIDs() or {}
	end
else
	function ns.FetchPurchasedBankTabIDs()
		return nil
	end

	function ns.BankBagIDs()
		local bagIDs = { BANK_CONTAINER }
		for index = 1, BANK_BAG_COUNT do
			bagIDs[#bagIDs + 1] = NUM_BAG_SLOTS + index
		end
		return bagIDs
	end
end

--[[
    The equipped reagent bag's container ID, or nil on a client without the slot.
    Only Forever defines NUM_REAGENTBAG_SLOTS; on Era, TBC and Mists the container
    after the player's bags is a bank bag, so it must never be read as one of
    theirs.
]]
if (NUM_REAGENTBAG_SLOTS or 0) > 0 then
	local reagentBagID = Enum.BagIndex and Enum.BagIndex.ReagentBag or (NUM_BAG_SLOTS + 1)
	function ns.GetReagentBagID()
		return reagentBagID
	end
else
	function ns.GetReagentBagID()
		return nil
	end
end

-- The bags the player carries, backpack first, then Forever's reagent bag where there is one.
ns.CARRIED_BAG_IDS = {}
for bagID = 0, NUM_BAG_SLOTS do
	ns.CARRIED_BAG_IDS[#ns.CARRIED_BAG_IDS + 1] = bagID
end
if ns.GetReagentBagID() then
	ns.CARRIED_BAG_IDS[#ns.CARRIED_BAG_IDS + 1] = ns.GetReagentBagID()
end

--[[
    From MoP on there are no talent trees, only specializations. MoP Classic
    still has the GetNumTalentTabs global, but calling it raises "API
    unsupported in this version", so the classic trees count as missing there.
]]
if GetNumTalentTabs and ns.EXPANSION < 5 then
	ns.GetNumTalentTabs = GetNumTalentTabs
else
	function ns.GetNumTalentTabs()
		return nil
	end
end

if UnitCharacterPoints then
	ns.UnitCharacterPoints = UnitCharacterPoints
else
	function ns.UnitCharacterPoints()
		return nil
	end
end

if issecretvalue then
	ns.IsSecretValue = issecretvalue
else
	function ns.IsSecretValue()
		return false
	end
end

--[[
    A Forever character has a first name and a surname, unique together across
    the region, and the client hands them back as two values. Only a client
    with that system has RegionalUniqueNamesEnabled, and what it writes between
    the two is a constant of its own. On Era and TBC a name's second value is a
    realm, which for the player is nil.

    UnitNameUnmodified rather than UnitName, as AceDB keys its own records:
    this is the name a character is saved under, so it must not follow
    anything that restyles names for display.

    The surname is added only to a first value that does not already end with
    it. An earlier beta build's UnitName gave the whole name first, and saved
    files from it hold keys in that shape.

    Wherever the add-on saves or names a character -- a Restock List's
    characters, the Inventory Report, the character's own profile -- a Forever
    character is this whole name, never its first name alone.
]]
if RegionalUniqueNamesEnabled then
	local separatorConstants = Constants.CharacterNameSeparatorConsts
	local SURNAME_SEPARATOR = separatorConstants and separatorConstants.CHARACTERNAME_SURNAME_SEPARATOR or " "

	function ns.GetPlayerFullName()
		local name, surname = UnitNameUnmodified("player")
		if name and surname and surname ~= "" and RegionalUniqueNamesEnabled() then
			local ending = SURNAME_SEPARATOR .. surname
			if name:sub(-#ending) ~= ending then
				name = name .. ending
			end
		end
		return name
	end
else
	function ns.GetPlayerFullName()
		return (UnitName("player"))
	end
end

-- Whether this client ships a frame template, asked before CreateFrame names one it may lack.
function ns.HasTemplate(template)
	return C_XMLUtil.GetTemplateInfo(template) ~= nil
end

if C_QuestLog and C_QuestLog.GetInfo then
	ns.GetNumQuestLogEntries = C_QuestLog.GetNumQuestLogEntries

	function ns.GetQuestLogQuestID(questIndex)
		local info = C_QuestLog.GetInfo(questIndex)
		if info and not info.isHeader then
			return info.questID
		end
	end
else
	ns.GetNumQuestLogEntries = GetNumQuestLogEntries

	function ns.GetQuestLogQuestID(questIndex)
		local _, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(questIndex)
		if not isHeader then
			return questID
		end
	end
end

if C_SkillInfo and C_SkillInfo.GetSkillLineInfo then
	ns.GetNumSkillLines = C_SkillInfo.GetNumSkillLines

	function ns.GetSkillLineInfo(skillIndex)
		local info = C_SkillInfo.GetSkillLineInfo(skillIndex)
		if info then
			return info.name, info.isHeader, not info.isCollapsed, info.rank
		end
	end
else
	ns.GetNumSkillLines = GetNumSkillLines
	ns.GetSkillLineInfo = GetSkillLineInfo
end

--[[
    Each hand's temporary and imbue enchants, as { main = list, off = list },
    each entry { timeLeft (milliseconds), enchantID (nil where the client
    names none), enchantType (nil on the older call) }. WoW Forever's
    C_Item.GetWeaponEnchantInfo(weaponSlot) lists every enchant per hand,
    permanent ones included, so only temporary and imbue ones are kept. The
    older GetWeaponEnchantInfo holds one per hand and has returned three
    values per hand on some clients and four (with the enchant id) on others,
    so the off hand is found by counting. A secret field skips its entry, as
    if bare.
]]
if C_Item.GetWeaponEnchantInfo and Enum.ItemEnchantType and Enum.WeaponSlot then
	function ns.GetWeaponEnchants()
		local types, slots = Enum.ItemEnchantType, Enum.WeaponSlot
		local worn = { main = {}, off = {} }
		for hand, weaponSlot in pairs({ main = slots.MainHand, off = slots.OffHand }) do
			local list = C_Item.GetWeaponEnchantInfo(weaponSlot)
			if ns.IsPlain(list) and type(list) == "table" then
				for _, info in ipairs(list) do
					local has = ns.IsPlain(info) and info.hasEnchant
					local kind, left, enchant = has and info.enchantType, has and info.timeLeft, has and info.enchantID
					if
						ns.IsPlain(has)
						and has
						and ns.IsPlain(kind)
						and (kind == types.Temporary or kind == types.Imbue)
						and ns.IsPlain(left)
						and left
					then
						local entries = worn[hand]
						entries[#entries + 1] =
							{ timeLeft = left, enchantID = ns.IsPlain(enchant) and enchant or nil, enchantType = kind }
					end
				end
			end
		end
		return worn
	end
else
	function ns.GetWeaponEnchants()
		local worn = { main = {}, off = {} }
		local count = select("#", GetWeaponEnchantInfo())
		local stride = count >= 8 and 4 or 3
		local values = { GetWeaponEnchantInfo() }
		for index, hand in ipairs({ "main", "off" }) do
			local base = (index - 1) * stride
			local has, expiration = values[base + 1], values[base + 2]
			if ns.IsPlain(has) and has and ns.IsPlain(expiration) and expiration then
				local enchant = stride == 4 and values[base + 4]
				worn[hand][1] = { timeLeft = expiration, enchantID = ns.IsPlain(enchant) and enchant or nil }
			end
		end
		return worn
	end
end

-- Opening and closing a skill list header by its index; nil where the client has neither call.
ns.ExpandSkillHeader = (C_SkillInfo and C_SkillInfo.ExpandSkillHeader) or ExpandSkillHeader
ns.CollapseSkillHeader = (C_SkillInfo and C_SkillInfo.CollapseSkillHeader) or CollapseSkillHeader

-- Whether the client keeps professions apart from the spell tabs, readable through GetProfessions.
ns.READS_PROFESSIONS = (GetProfessions and GetProfessionInfo and C_SpellBook.GetNumSpellBookSkillLines) and true
	or false

if C_PetInfo and C_PetInfo.GetPetFoodTypes then
	ns.GetPetFoodTypes = C_PetInfo.GetPetFoodTypes
else
	function ns.GetPetFoodTypes()
		return { GetPetFoodTypes() }
	end
end

if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
	function ns.GetMerchantItemInfo(index)
		local info = C_MerchantFrame.GetItemInfo(index)
		if info then
			return info.name,
				info.texture,
				info.price,
				info.stackCount,
				info.numAvailable,
				info.isPurchasable,
				info.isUsable,
				info.hasExtendedCost
		end
	end
else
	ns.GetMerchantItemInfo = GetMerchantItemInfo
end

local function Missing()
	return nil
end

ns.GetMerchantItemID = GetMerchantItemID or Missing
ns.GetPartyAssignment = GetPartyAssignment or Missing
ns.UnitGroupRolesAssigned = UnitGroupRolesAssigned or Missing
ns.GetLFGRoles = GetLFGRoles or Missing
ns.UnitHasIncomingResurrection = UnitHasIncomingResurrection or Missing

local MASK_SPELL_ID = 0xFFFFFF -- the old API packs a pet spellbook entry's flags above its spell ID

--[[
    A pet spellbook slot as { id, name, subtext, icon, passive, autocastAllowed,
    autocastOn }, or nil for a command or an empty slot: through C_SpellBook
    where the client has its item calls, else the old globals. With how many
    slots the pet has, and the pickup that puts a slot's spell on the cursor.
]]
if C_SpellBook.GetSpellBookItemInfo then
	function ns.GetPetSpellBookSlot(slot)
		local bank = Enum.SpellBookSpellBank.Pet
		local item = C_SpellBook.GetSpellBookItemInfo(slot, bank)
		if not item or not item.spellID or item.itemType == Enum.SpellBookItemType.None then
			return nil
		end
		local allowed, on = false, false
		if C_SpellBook.GetSpellBookItemAutoCast then
			allowed, on = C_SpellBook.GetSpellBookItemAutoCast(slot, bank)
		end
		return {
			id = item.spellID,
			name = item.name,
			subtext = item.subName,
			icon = item.iconID,
			passive = item.isPassive,
			autocastAllowed = allowed,
			autocastOn = on,
		}
	end
else
	function ns.GetPetSpellBookSlot(slot)
		local book = BOOKTYPE_PET or "pet"
		local _, id = GetSpellBookItemInfo(slot, book)
		local name, subtext = GetSpellBookItemName(slot, book)
		id = id and bit.band(id, MASK_SPELL_ID)
		-- a command's ID isn't a spell's, so its name doesn't match the one the client gives that ID
		if not id or not name or C_Spell.GetSpellName(id) ~= name then
			return nil
		end
		local allowed, on = GetSpellAutocast(slot, book)
		return {
			id = id,
			name = name,
			subtext = subtext,
			icon = GetSpellBookItemTexture(slot, book),
			passive = IsPassiveSpell(slot, book),
			autocastAllowed = allowed,
			autocastOn = on,
		}
	end
end

ns.GetNumPetSpells = C_SpellBook.HasPetSpells or HasPetSpells

if C_SpellBook.PickupSpellBookItem then
	function ns.PickupPetSpellBookItem(slot)
		C_SpellBook.PickupSpellBookItem(slot, Enum.SpellBookSpellBank.Pet)
	end
else
	function ns.PickupPetSpellBookItem(slot)
		PickupSpellBookItem(slot, BOOKTYPE_PET or "pet")
	end
end

--[[
    Dual spec: how many talent groups the character has and which is active,
    nil where the client can't say. GetNumSpecGroups comes before
    GetNumTalentGroups because MoP Classic still defines the old name but
    throws "API unsupported" when it's called.
]]
ns.GetNumSpecGroups = C_SpecializationInfo and C_SpecializationInfo.GetNumSpecGroups
	or GetNumSpecGroups
	or GetNumTalentGroups
	or Missing
ns.GetActiveSpecGroup = C_SpecializationInfo and C_SpecializationInfo.GetActiveSpecGroup
	or GetActiveTalentGroup
	or Missing

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType then
	function ns.AddItemTooltipPostCall(tooltips, func)
		local wanted = {}
		for _, tooltip in ipairs(tooltips) do
			wanted[tooltip] = true
		end
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
			if wanted[tooltip] then
				func(tooltip, data and data.id)
			end
		end)
	end
else
	function ns.AddItemTooltipPostCall(tooltips, func)
		local function OnTooltipSetItem(tooltip)
			local _, link = tooltip:GetItem()
			func(tooltip, link and tonumber(link:match("item:(%d+)")))
		end
		for _, tooltip in ipairs(tooltips) do
			tooltip:HookScript("OnTooltipSetItem", OnTooltipSetItem)
		end
	end
end

--[[
    The same for spell tooltips: func(tooltip, spellID) after the game fills
    any tooltip with a spell. A client with neither route hooks nothing.
    On the Retail client an action bar slot holding a macro (every Spell Book
    macro) fills a Macro tooltip, not a Spell one; the spell the macro shows
    is its first line's tooltipID, so those count too. A macro showing an
    item, or none, is skipped.
]]
if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType then
	function ns.AddSpellTooltipPostCall(func)
		local SPELL = Enum.TooltipDataType.Spell
		TooltipDataProcessor.AddTooltipPostCall(SPELL, function(tooltip, data)
			func(tooltip, data and data.id)
		end)
		local MACRO = Enum.TooltipDataType.Macro
		if MACRO then
			TooltipDataProcessor.AddTooltipPostCall(MACRO, function(tooltip, data)
				local line = data and ns.IsPlain(data.lines) and data.lines and data.lines[1]
				if not line then
					return
				end
				local lineType, spellID = line.tooltipType, line.tooltipID
				if not (ns.IsPlain(lineType) and ns.IsPlain(spellID)) or not spellID then
					return
				end
				if lineType == nil or lineType == SPELL then
					func(tooltip, spellID)
				end
			end)
		end
	end
elseif GameTooltip:HasScript("OnTooltipSetSpell") then
	function ns.AddSpellTooltipPostCall(func)
		GameTooltip:HookScript("OnTooltipSetSpell", function(tooltip)
			func(tooltip, select(2, tooltip:GetSpell()))
		end)
	end
else
	function ns.AddSpellTooltipPostCall() end
end

--------------------------------------------------------------------------------
-- Secret Values
--------------------------------------------------------------------------------

-- True when a value is safe to compare, concatenate, or send; secret values error on all three.
function ns.IsPlain(value)
	return not (issecretvalue and issecretvalue(value))
end

--[[
    True only for a readable true. WoW Forever answers some unit questions about
    other players (charmed, enemy, attackable) with a secret boolean, which
    errors when tested; a secret answer counts as false, as RankSentinel reads it.
]]
function ns.IsPlainTrue(value)
	return ns.IsPlain(value) and value == true
end

-- True for any readable truthy answer, for the unit questions that answer with a number (UnitInRaid's raid index).
function ns.IsPlainYes(value)
	return ns.IsPlain(value) and value and true or false
end

--[[
    On WoW Forever, unit identity, aura data and cooldowns go secret in
    combat. Ask these before reading any of them; each is always false on the
    other flavors.
]]
function ns.IsUnitIdentitySecret(unit)
	return ns.FLAVOR == "Camelot" and C_Secrets.ShouldUnitIdentityBeSecret(unit)
end

function ns.AreAurasSecret()
	return ns.FLAVOR == "Camelot" and C_Secrets.ShouldAurasBeSecret()
end

function ns.AreCooldownsSecret()
	return ns.FLAVOR == "Camelot" and C_Secrets.ShouldCooldownsBeSecret()
end

function ns.IsSpellCooldownSecret(spellID)
	return ns.FLAVOR == "Camelot" and C_Secrets.ShouldSpellCooldownBeSecret(spellID)
end

-- Whether two unit tokens can be compared (UnitIsUnit) without a secret answer; always on the other flavors.
function ns.CanCompareUnitTokens(unit, otherUnit)
	return ns.FLAVOR ~= "Camelot" or C_Secrets.CanCompareUnitTokens(unit, otherUnit)
end

--------------------------------------------------------------------------------
-- Item Stats
--------------------------------------------------------------------------------

--[[
    An item's stat table from its link. WoW Forever ships C_Item.GetItemStats;
    Classic Era and TBC Anniversary have only the legacy global GetItemStats,
    which returns the same table. Resolved once at load, modern first; both are
    rows in the Diagnostic Tools API report.
]]
ns.GetItemStats = C_Item.GetItemStats or GetItemStats

--------------------------------------------------------------------------------
-- Tooltip Text
--------------------------------------------------------------------------------

--[[
    An item's or spell's tooltip as plain lines, a right-hand column kept after
    " >> ". kind is "item" or "spell". C_TooltipInfo hands the lines over as
    data where the client ships its GetItemByID and GetSpellByID getters (WoW
    Forever); elsewhere they are read off a hidden tooltip that is never shown
    (Classic Era and TBC Anniversary). Color escapes are stripped so each line
    reads as its words. Resolved once at load. A read can throw on an odd id, so
    callers protect it.
]]
local SCAN_TOOLTIP_NAME = "GoodToGoScanTooltip"
local TOOLTIP_DATA_GETTERS = C_TooltipInfo
	and C_TooltipInfo.GetItemByID
	and C_TooltipInfo.GetSpellByID
	and { item = C_TooltipInfo.GetItemByID, spell = C_TooltipInfo.GetSpellByID }
local scanTooltip

local function PlainText(text)
	if type(text) ~= "string" then
		return nil
	end
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""))
end

local function JoinTooltipLine(left, right)
	left = PlainText(left) or ""
	right = PlainText(right)
	if right and right ~= "" then
		return left .. " >> " .. right
	end
	return left
end

local function ReadTooltipData(kind, id)
	local lines = {}
	local data = TOOLTIP_DATA_GETTERS[kind](id)
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

--[[
    The add-on's one hidden tooltip, made on first use, and its global name, which its line font strings are
    named from. Every read through it is synchronous, so readers share it.
]]
function ns.GetScanTooltip()
	if not scanTooltip then
		scanTooltip = CreateFrame("GameTooltip", SCAN_TOOLTIP_NAME, nil, "GameTooltipTemplate")
	end
	return scanTooltip, SCAN_TOOLTIP_NAME
end

-- The hidden tooltip's lines once setter (a GameTooltip method) has filled it with the rest.
local function ReadScanTooltipWith(setter, ...)
	ns.GetScanTooltip()
	scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
	scanTooltip:ClearLines()
	scanTooltip[setter](scanTooltip, ...)
	local lines = {}
	for index = 1, scanTooltip:NumLines() do
		local left = _G[SCAN_TOOLTIP_NAME .. "TextLeft" .. index]
		local right = _G[SCAN_TOOLTIP_NAME .. "TextRight" .. index]
		lines[#lines + 1] = JoinTooltipLine(left and left:GetText(), right and right:IsShown() and right:GetText())
	end
	scanTooltip:Hide()
	return lines
end

local function ReadScanTooltip(kind, id)
	return ReadScanTooltipWith("SetHyperlink", kind .. ":" .. id)
end

ns.GetTooltipLines = TOOLTIP_DATA_GETTERS and ReadTooltipData or ReadScanTooltip

--[[
	The same lines for any tooltip: getter is the C_TooltipInfo function and setter the GameTooltip method that
	fill it (e.g. "GetInventoryItem" and "SetInventoryItem"), both called with the rest. The getter is used
	where the client ships it, the hidden tooltip elsewhere.
]]
function ns.ReadTooltipLines(getter, setter, ...)
	if not (C_TooltipInfo and C_TooltipInfo[getter]) then
		return ReadScanTooltipWith(setter, ...)
	end
	local lines = {}
	local data = C_TooltipInfo[getter](...)
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

--[[
	The spell ID of a trainer window's service. Forever and Retail hand it over through
	C_TooltipInfo.GetTrainerService; the Classic engine shows the service on the hidden tooltip and reads
	the spell back with GetSpell.
]]
if C_TooltipInfo and C_TooltipInfo.GetTrainerService then
	function ns.GetTrainerServiceSpellId(index)
		local data = C_TooltipInfo.GetTrainerService(index)
		return data and data.id
	end
else
	function ns.GetTrainerServiceSpellId(index)
		ns.GetScanTooltip()
		scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
		scanTooltip:SetTrainerService(index)
		local _, spellId = scanTooltip:GetSpell()
		scanTooltip:Hide()
		return spellId
	end
end

--------------------------------------------------------------------------------
-- Character Profile Names
--------------------------------------------------------------------------------

--[[
    AceDB keeps each character's profile choice in the saved file's
    profileKeys, under a name it builds for the character, and a new character
    gets a profile of that same name. On Era and TBC it is "Name - Realm". On
    WoW Forever, where a whole name is unique across the region, it is the
    first name and surname with a space between and no realm (AceDB-3.0 from
    minor 39, which is the copy in Includes/Libraries). These three are the
    only places that spell the format out:

      ns.GetCharacterProfileName()
          This character's. nil while the client has not named the character,
          when it answers with its "Unknown" placeholder.
      ns.ProfileNameForCharacter(name, realm)
          Any character's, from its whole name and its realm as the client
          writes them.
      ns.SplitCharacterProfileName(profileKey)
          The name and realm back out of one; no realm on Forever. nil for a
          key that names no character: one written while the client had not
          named the character, or on Forever the first name and rule set an
          AceDB older than minor 39 wrote ("Name - PvE").

    This is not the add-on's own character key (ns.GetCharacterKey,
    "Name-Realm" with the realm's spaces closed up), which everything the
    add-on saves by character is keyed by.
]]
local function HasRegionalNames()
	return RegionalUniqueNamesEnabled ~= nil and RegionalUniqueNamesEnabled()
end

--[[
    A player's whole name as the game matches it, from a name and the second
    value the client returns with it: the surname on WoW Forever, "First Last",
    and another realm's name everywhere else, "Name-Realm".
]]
function ns.JoinPlayerName(name, second)
	if not second or second == "" then
		return name
	end
	if HasRegionalNames() then
		return name .. " " .. second
	end
	return name .. "-" .. (second:gsub(" ", ""))
end

function ns.ProfileNameForCharacter(name, realm)
	if HasRegionalNames() then
		return name
	end
	return name .. " - " .. realm
end

--[[
    Every recorded character's class token, by the name AceDB keys the
    character under (ns.ProfileNameForCharacter). Read off the records the
    Inventory Report keeps (ns.db.global.inventory, refreshed at every login
    by Features/Inventory-Report/Inventory-Report-Recording.lua), so a character's class is known from its
    first login on a build that keeps that record. The Restock List and the
    Ignore List color their character names by it.
]]
function ns.GetClassesByProfileName()
	local classes = {}
	for _, record in pairs(ns.db.global.inventory) do
		if type(record) == "table" and record.name and record.realm then
			classes[ns.ProfileNameForCharacter(record.name, record.realm)] = record.class
		end
	end
	return classes
end

function ns.GetCharacterProfileName()
	local name, surname = (UnitNameUnmodified or UnitName)("player")
	if not name or name == UNKNOWNOBJECT then
		return nil
	end
	if HasRegionalNames() then
		return surname and (name .. " " .. surname) or name
	end
	return name .. " - " .. GetRealmName()
end

function ns.SplitCharacterProfileName(profileKey)
	local name, realm
	if not HasRegionalNames() then
		name, realm = profileKey:match("^(.-) %- (.+)$")
	elseif not profileKey:find(" - ", 1, true) then
		name = profileKey
	end
	if not name or name == UNKNOWNOBJECT then
		return nil
	end
	return name, realm
end

--------------------------------------------------------------------------------
-- Character Keys
--------------------------------------------------------------------------------

--[[
    "-Realm" as it ends a character's key, the realm's spaces closed up; empty
    where the client names no realm. %s stays: saved bags and gold are stored
    under this key, so a changed result would leave them behind.
]]
local function RealmSuffix()
	local realm = ((GetRealmName() or ""):gsub("%s+", ""))
	if realm == "" then
		return ""
	end
	return "-" .. realm
end

--[[
    Stable per-character identity, which the Inventory Report's records and the
    two Consumable Macros key migrations key on. The character's whole name,
    which on Forever is its first name and surname (ns.GetPlayerFullName
    above), then its realm.
]]
function ns.GetCharacterKey()
	return (ns.GetPlayerFullName() or "Unknown") .. RealmSuffix()
end

--------------------------------------------------------------------------------
-- Spell Links
--------------------------------------------------------------------------------

--[[
    Chat-safe spell link, built by hand the way Control Freak does. We deliberately
    do NOT prefer the native GetSpellLink: on Classic it returns a link WITHOUT the
    trailing ":0" glyph field, which renders fine in a local tooltip or print, but
    SendChatMessage's hyperlink validator strips a link without it and leaves only
    the bare spell name. Building "Hspell:<id>:0"
    ourselves passes that validator and works in both chat and local prints.

    Native is only a last resort, for the rare spell whose name won't resolve (so we
    can't build the link text ourselves) -- at least it gives something on screen.

    The link's color is ns.SPELL_LINK_COLOR (Data/Data.lua), lowercased as the
    client writes it, since this string is handed to SendChatMessage's
    hyperlink validator.
]]
local C_SPELL_LINK = ns.SPELL_LINK_COLOR:lower()

function ns.GetSpellLink(spellId)
	local name = C_Spell.GetSpellName(spellId)
	if name then
		return ("|cff" .. C_SPELL_LINK .. "|Hspell:%d:0|h[%s]|h|r"):format(spellId, name)
	end
	local link = C_Spell.GetSpellLink(spellId)
	if link and link ~= "" then
		return link
	end
	return nil
end

--------------------------------------------------------------------------------
-- GUID Helpers
--------------------------------------------------------------------------------

--[[
    Is this GUID a player character? The client stamps every GUID with its own
    type -- "Player-<realm>-<hex>" for characters, "Pet-...", "Creature-...",
    "Vehicle-..." for everything else -- which makes this the authoritative test,
    independent of the combat log's TYPE_PLAYER flag. It guards the whisper
    paths: a whisper addressed to a pet bounces back as "No player named 'X' is
    currently playing", so a pet name must never reach SendChatMessage.
]]
function ns.IsPlayerGUID(guid)
	return type(guid) == "string" and guid:sub(1, 7) == "Player-"
end

--------------------------------------------------------------------------------
-- Instance Type
--------------------------------------------------------------------------------

-- Whether the player is in a battleground or an arena.
function ns.IsInPvPInstance()
	local _, instanceType = IsInInstance()
	return instanceType == "pvp" or instanceType == "arena"
end

--------------------------------------------------------------------------------
-- Group Context
--------------------------------------------------------------------------------

--[[
    Where the player is, for every setting that turns on or off by group: the
    first of these that holds, as one of ns.GROUP_CONTEXTS.
      battleground  inside a battleground or an arena, whatever the group
      raid          in a raid group, home or instance (LFR included)
      party         in any other group (group finder dungeons included)
      solo          in no group
    A feature asks ns.IsGroupContextOn, never IsInGroup or IsInRaid, to decide when it acts, or a battleground's
    raid would read as a raid; picking a chat channel or unit prefix still reads them.
]]
function ns.GetGroupContext()
	if ns.IsInPvPInstance() then
		return "battleground"
	end
	if IsInRaid() then
		return "raid"
	end
	if IsInGroup() then
		return "party"
	end
	return "solo"
end

--[[
    Whether a setting's { solo, party, raid, battleground } table is ticked for
    `context`, or for where the player is now. A missing table or entry reads
    as ticked, the way every such setting starts.
]]
function ns.IsGroupContextOn(showIn, context)
	if type(showIn) ~= "table" then
		return true
	end
	return showIn[context or ns.GetGroupContext()] ~= false
end

--------------------------------------------------------------------------------
-- Unit Resolution
--------------------------------------------------------------------------------

--[[
    The unit token we hold for a GUID: the player, a group member, or the
    current target / focus / mouseover, or nil when none matches. A
    combat-log name is no substitute -- cross-realm sources arrive as
    "Name-Realm" and never resolve to a unit.

    On Forever a unit's GUID can be secret, and comparing a secret value
    errors, so a unit whose GUID can't be read simply doesn't match.
]]
local POINTED_UNITS = { "target", "focus", "mouseover" }

local function HasGUID(unit, guid)
	local unitGUID = UnitGUID(unit)
	return ns.IsPlain(unitGUID) and unitGUID == guid
end

function ns.GetUnitByGUID(guid)
	if not ns.IsPlain(guid) or not guid then
		return nil
	end
	if HasGUID("player", guid) then
		return "player"
	end
	local prefix, count = "party", 4
	if IsInRaid() then
		prefix, count = "raid", 40
	end
	for i = 1, count do
		local unit = prefix .. i
		if UnitExists(unit) and HasGUID(unit, guid) then
			return unit
		end
	end
	for _, unit in ipairs(POINTED_UNITS) do
		if UnitExists(unit) and HasGUID(unit, guid) then
			return unit
		end
	end
	return nil
end

--------------------------------------------------------------------------------
-- Durations
--------------------------------------------------------------------------------

--[[
    Resolve the client's plural escape to plain text.

    Trap: WoW's own duration strings (D_MINUTES == "%d |4minute:minutes;") carry
    a |4 escape that the UI expands only at render time. It looks right in a
    print, but SendChatMessage rejects any message still holding one -- "Invalid
    escape code in chat message" -- and silently drops the whole line, so
    resolve before anything goes to SendChatMessage. Resolving it here is what
    lets the units come from the client's own localization in
    every language it ships, instead of the add-on carrying its own copies.

    Slavic locales list a third form (one/few/many) and get their rule; two-form
    languages take a simple count check; languages that don't inflect (zhCN,
    koKR) carry no escape at all, so the gsub finds nothing to do.
]]
local function ResolvePlurals(text)
	return (
		text:gsub("(%d+)([ \t\r\n]*)|4([^;]*);", function(count, gap, body)
			local forms = {}
			for form in body:gmatch("[^:]+") do
				forms[#forms + 1] = form
			end
			if #forms == 0 then
				return count .. gap
			end

			local number = tonumber(count) or 0
			local pick
			if #forms >= 3 then
				local mod10, mod100 = number % 10, number % 100
				if mod10 == 1 and mod100 ~= 11 then
					pick = forms[1] -- 1, 21, 31...
				elseif mod10 >= 2 and mod10 <= 4 and (mod100 < 12 or mod100 > 14) then
					pick = forms[2] -- 2-4, 22-24...
				else
					pick = forms[3]
				end
			else
				pick = (number == 1) and forms[1] or (forms[2] or forms[1])
			end
			return count .. gap .. pick
		end)
	)
end

--[[
    Durations run to round numbers, so the largest whole unit states one exactly.
    Return the Favor's 60-second choice reads as a minute. The hour
    rung stays because this formats whatever duration it is handed, and a later
    caller re-deriving the ladder would walk back into the plural-escape trap
    that ResolvePlurals exists to solve.
]]
local function FormatDuration(seconds)
	seconds = math.floor((seconds or 0) + 0.5)
	local template, count
	if seconds >= 3600 then
		template, count = D_HOURS, math.floor(seconds / 3600 + 0.5)
	elseif seconds >= 60 then
		template, count = D_MINUTES, math.floor(seconds / 60 + 0.5)
	else
		template, count = D_SECONDS, seconds
	end
	return ResolvePlurals(template:format(count))
end
ns.FormatDuration = FormatDuration

--------------------------------------------------------------------------------
-- Active Window Border
--------------------------------------------------------------------------------

--[[
    An active window (Menu-Kit's window focus) shows as its own border turned
    gold, slanted corners kept, in place of the kit's square edge. The plate's
    border is its only light part, so a gold copy of the plate added on top
    lights the border and leaves the black fill alone, at any window opacity.
    It hangs off the kit's edge frame, so it shows and hides with the focus.
]]
function ns.GoldBorderWhenActive(window)
	local Kit = ns.MenuKit
	local plate = Kit.AddPlate(window)
	Kit.MakeFocusable(window)
	local edge = window.menuKitFocus.edge
	if edge.goldBorder then
		return
	end
	for _, line in ipairs({ edge:GetRegions() }) do
		line:Hide()
	end
	local border = CreateFrame("Frame", nil, edge)
	border:SetAllPoints(plate)
	local gold = ns.COLORS_RGB.TITLE
	for _, piece in ipairs({ plate:GetRegions() }) do
		if piece:IsObjectType("Texture") then
			local copy = border:CreateTexture(nil, "BORDER")
			copy:SetTexture(piece:GetTexture())
			copy:SetTexCoord(piece:GetTexCoord())
			copy:SetAllPoints(piece)
			copy:SetBlendMode("ADD")
			copy:SetVertexColor(gold.r, gold.g, gold.b)
		end
	end
	edge.goldBorder = border
end
