local _, ns = ...
local L = ns.L

local BuffDuty = ns.BuffDuty

local GetItemCount = C_Item.GetItemCount

--[[
    Bag counts read live, in the shape ns.FindBestScroll takes, so a scroll
    just looted or read counts on the next redraw (BAG_UPDATE_DELAYED asks
    for one) without waiting on the macros' bag scan.
]]
local liveItemCounts = setmetatable({}, {
	__index = function(_, itemId)
		if ns.db.global.buffWindow.scrollOff[itemId] then
			return 0
		end
		return GetItemCount(itemId)
	end,
})

--------------------------------------------------------------------------------
-- Mage Scrolls
--------------------------------------------------------------------------------

local MAGE_SCROLLS = ns.MAGE_SCROLL_DATA
local GetSkillLineInfoByID = C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID

-- The weapon enchants and buffs that mark each kind of Mage scroll as up.
local mageImbueEnchants, mageAuraKind = {}, {}
for _, entry in ipairs(MAGE_SCROLLS or {}) do
	if entry[4] == "imbue" then
		mageImbueEnchants[entry[5]] = true
	else
		mageAuraKind[entry[5]] = entry[4] == "familiar" and "familiar" or entry[5]
	end
end

--[[
    The Comprehension rank, with any bonus the client adds to it (Scroll of
    Comprehension's); 0 unlearned. nil where the client can't read a skill
    by ID, which leaves the tier unchecked.
]]
local function ComprehensionRank()
	if not (GetSkillLineInfoByID and ns.COMPREHENSION_SKILL_LINE_ID) then
		return nil
	end
	local info = GetSkillLineInfoByID(ns.COMPREHENSION_SKILL_LINE_ID)
	if not (ns.IsPlain(info) and type(info) == "table") then
		return 0
	end
	local rank = ns.IsPlain(info.rank) and info.rank or 0
	if ns.IsPlain(info.skillModifier) and type(info.skillModifier) == "number" then
		rank = rank + info.skillModifier
	end
	return rank
end

--[[
    Seconds left on each kind that's up: "imbue" for a Mage imbue on either
    hand, "familiar" for any familiar's buff, and a buff's own spell ID for
    the rest. 0 for one with no duration.
]]
local function MageScrollsUp(now)
	local up = {}
	local function Keep(kind, seconds)
		if up[kind] == nil or seconds == 0 or (up[kind] ~= 0 and seconds > up[kind]) then
			up[kind] = seconds
		end
	end
	for _, hand in pairs(BuffDuty.ReadWeaponEnchants()) do
		for _, worn in ipairs(hand) do
			if worn.enchant and mageImbueEnchants[worn.enchant] then
				Keep("imbue", worn.seconds)
			end
		end
	end
	for i = 1, 40 do
		local aura = C_UnitAuras.GetBuffDataByIndex("player", i, "HELPFUL")
		if not aura then
			break
		end
		local kind = mageAuraKind[aura.spellId]
		if kind then
			local expires = aura.expirationTime or 0
			Keep(kind, expires == 0 and 0 or expires - now)
		end
	end
	return up
end

-- Read-only, for Diagnostics: the Comprehension rank and the Mage scroll kinds up, as the window reads them.
function BuffDuty.MageScrollState()
	return ComprehensionRank(), MageScrollsUp(GetTime())
end

--[[
    Whether an item is the Mage Scrolls row's to offer: a Mage with the row
    on, whose level and Comprehension reach the scroll's tier. Weapon Buffs
    leaves such a scroll out, since WoW Forever's data lists four Scrolls of
    Imbue as weapon items too, for the other classes.
]]
function BuffDuty.IsMageScrollRowItem(itemId)
	if select(2, UnitClass("player")) ~= "MAGE" or not BuffDuty.RowOn("mageScrolls") then
		return false
	end
	for _, entry in ipairs(MAGE_SCROLLS or {}) do
		if entry[1] == itemId then
			local skill = ComprehensionRank()
			return (UnitLevel("player") or 1) >= entry[2] and (skill == nil or (skill > 0 and skill >= entry[3]))
		end
	end
	return false
end

-- Whether an imbue scroll takes the main-hand weapon: any weapon when its row names no weapon type.
local function ImbueFits(weaponMask, weaponSubclass)
	if not weaponSubclass then
		return false
	end
	return not weaponMask or bit.band(weaponMask, bit.lshift(1, weaponSubclass)) ~= 0
end

--[[
    Mage Scrolls, a category of its own: an icon for each Mage scroll you
    carry, can read (your level and Comprehension reach its tier), and
    whose kind isn't up or has under the category's Show time left. An
    imbue scroll asks for the weapon type its row names in your main hand
    (any weapon when it names none). The Mage Scrolls
    menu's In Your Bags list and the Ignore List turn one off. Nothing
    while auras can't be read, as with Scrolls. In the data's order.
]]
function BuffDuty.AddMageScrollIcons(buff, icons)
	if not next(MAGE_SCROLLS or {}) or ns.AreAurasSecret() then
		return
	end
	local name = GetUnitName("player", false) or ""
	local level = UnitLevel("player") or 1
	local skill = ComprehensionRank()
	if skill == 0 then
		return
	end
	local now = GetTime()
	local up = MageScrollsUp(now)
	local mainHand = GetInventoryItemID("player", ns.Data.WEAPON_HAND_SLOTS.MAIN)
	local weaponSubclass
	if ns.IsPlain(mainHand) and mainHand then
		local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(mainHand)
		if classID == (Enum.ItemClass and Enum.ItemClass.Weapon or 2) then
			weaponSubclass = subclassID
		end
	end
	for index, entry in ipairs(MAGE_SCROLLS) do
		local itemId, kind, weaponMask = entry[1], entry[4], entry[6]
		local key = (kind == "imbue" or kind == "familiar") and kind or entry[5]
		local left = up[key]
		if
			level >= entry[2]
			and (skill == nil or skill >= entry[3])
			and (kind ~= "imbue" or ImbueFits(weaponMask, weaponSubclass))
			and (left == nil or (left ~= 0 and left < buff.refreshSeconds))
			and not ns.IsIgnored(itemId)
			and liveItemCounts[itemId] > 0
		then
			icons[#icons + 1] = {
				itemId = itemId,
				item = "item:" .. itemId,
				selfItem = true,
				column = buff.column + index / 1000,
				unit = "player",
				targetName = name,
				scroll = true,
				hint = L["BUFF_DUTY_TOOLTIP_READ"],
			}
		end
	end
end

--[[
    Mage Scrolls: no kind up, and no Mage scroll you can read left on in your
    bags. Says no while auras can't be read, as with Scrolls, and without
    Comprehension.
]]
function BuffDuty.MageScrollsMissing()
	if not next(MAGE_SCROLLS or {}) or ns.AreAurasSecret() then
		return false
	end
	local skill = ComprehensionRank()
	if skill == 0 or next(MageScrollsUp(GetTime())) then
		return false
	end
	local level = UnitLevel("player") or 1
	for _, entry in ipairs(MAGE_SCROLLS) do
		local itemId = entry[1]
		if
			level >= entry[2]
			and (skill == nil or skill >= entry[3])
			and not ns.IsIgnored(itemId)
			and liveItemCounts[itemId] > 0
		then
			return false
		end
	end
	return true
end

--[[
    Scrolls: an icon per scroll type you carry and lack the buff of, or have
    it running low by your own time for Scrolls, in the Food macro's order
    (ns.SCROLL_CHECK_ORDER). Only the ticked types (scrollTypes) count. Each
    reads the strongest scroll of its type in your bags that your level can
    read and the Scrolls menu leaves on (scrollOff; ns.FindBestScroll keeps
    to your level and the Ignore List), and a
    stronger elixir or class buff already on you covers its type, as it does
    for the macro. Nothing while auras can't be read (WoW Forever), as with
    Well Fed. The icons share Scrolls' column, a tenth apart, so the grid
    keeps them together and in order.
]]
function BuffDuty.AddScrollIcons(buff, icons)
	local types = ns.db.profile.scrollTypes
	if not types or ns.AreAurasSecret() then
		return
	end
	local snapshot = ns.GetPlayerBuffSnapshot()
	local now = GetTime()
	local name = GetUnitName("player", false) or ""
	for index, scrollType in ipairs(ns.SCROLL_CHECK_ORDER) do
		local itemId, amount
		if types[scrollType] then
			itemId, amount = ns.FindBestScroll(scrollType, liveItemCounts, snapshot)
		end
		local aura = itemId and snapshot.scrolls[scrollType]
		local conflictAmount = aura and ns.ScrollConflictAmount(scrollType, itemId, aura)
		local covered = conflictAmount and conflictAmount >= (amount or 0)
		local expires = aura and aura.expiration
		if aura and not covered and (expires == nil or (expires ~= 0 and expires - now < buff.refreshSeconds)) then
			icons[#icons + 1] = {
				itemId = itemId,
				item = "item:" .. itemId,
				selfItem = true,
				column = buff.column + index / 10,
				unit = "player",
				targetName = name,
				scroll = true,
				hint = L["BUFF_DUTY_TOOLTIP_READ"],
			}
		end
	end
end

--[[
    Scrolls: a ticked kind whose buff is gone, with nothing stronger
    covering it, and no scroll of that kind left on in your bags. Says no
    while auras can't be read (secret on WoW Forever, in combat).
]]
function BuffDuty.ScrollsMissing()
	local types = ns.db.profile.scrollTypes
	if not types or ns.AreAurasSecret() then
		return false
	end
	local snapshot = ns.GetPlayerBuffSnapshot()
	for _, scrollType in ipairs(ns.SCROLL_CHECK_ORDER) do
		local aura = types[scrollType] and snapshot.scrolls[scrollType]
		if
			aura
			and aura.expiration == nil
			and not aura.conflictAmount
			and not ns.FindBestScroll(scrollType, liveItemCounts)
		then
			return true
		end
	end
	return false
end
