local _, ns = ...
local L = ns.L
local Kit = ns.MenuKit

--------------------------------------------------------------------------------
-- Ammo Check
--------------------------------------------------------------------------------

--[[
    Arrows on the Restock List with a gun equipped, or bullets with a bow or
    crossbow: the player is asked whether to switch the list's ammo to the kind
    the weapon fires, so a vendor never fills the bags with thousands of the
    wrong one.

    It asks the moment a new ranged weapon goes on (after combat, when it goes on
    in a fight), and again at every merchant that sells ammo and every bank
    visit until the list matches. Until it does, the wrong ammo is held back:
    the merchant run doesn't buy it and the bank run doesn't take it out.
    Keep buys or takes it out anyway, and holds for that weapon: nothing asks
    again until another ranged weapon goes on. Walking away without an answer
    buys none, and the next visit asks again.

    Switch gives the new ammo the old ammo's amount and keeps the old ammo on
    the list at 0 with Bank on, as the maintainer asked: nothing more of it is
    bought, and the next bank visit stores every one in the bags. The new row
    takes the old row's toggles; a row of the new kind already on the list at
    0, left by an earlier switch, takes the amount instead, so switching back
    and forth trades the two rows' amounts, unless a level gained since has
    outgrown that row: its next tier is added and takes it. At a merchant Switch buys what the
    new row still needs there; at the bank the new row is the best ammo of
    the new kind the bags and bank already hold (Thorium Shells over Accurate
    Slugs), and the old ammo goes into the bank there and then.

    Only rows set above 0 count: a list asking for both kinds is left alone,
    both bought as before. A thrown weapon, a wand or an empty ranged slot
    fires no ammo, so none is bought or taken out and nothing asks.
]]

local WEAPON_CLASS = 2 -- Enum.ItemClass.Weapon
local PROJECTILE_CLASS = 6 -- Enum.ItemClass.Projectile
local RANGED_SLOT = 18

-- Projectile subclass -> the ladder kind in Data/{Game}/Consumable-Upgrade-Paths-{Game}.lua.
local AMMO_KINDS = { [2] = "arrow", [3] = "bullet" }

-- Weapon subclass -> the ammo it fires: Bows and Crossbows arrows, Guns bullets.
local LAUNCHER_AMMO = { [2] = "arrow", [18] = "arrow", [3] = "bullet" }

-- What an ammo kind is switched from.
local OTHER_KIND = { arrow = "bullet", bullet = "arrow" }

-- Asked once a visit; the merchant or bank closing resets it. Keep's answer is saved per character (KeptForWeapon).
local askedThisVisit = false
-- The ammo this merchant visit held back, bought by Keep or by a weapon swap that makes it right.
local heldAtMerchant = {}
-- A ranged weapon put on in combat: asked once the fight ends.
local askAfterCombat = false

-- The kind of ammo an item is, or nil when it isn't ammo.
local function AmmoKind(itemID)
	local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(itemID)
	if classID == PROJECTILE_CLASS then
		return AMMO_KINDS[subclassID]
	end
	return nil
end

-- The kind of ammo the ranged weapon fires, or nil when it fires none (thrown, wand, nothing worn).
local function EquippedAmmoKind()
	local link = GetInventoryItemLink("player", RANGED_SLOT)
	if not link then
		return nil
	end
	local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(link)
	if classID == WEAPON_CLASS then
		return LAUNCHER_AMMO[subclassID]
	end
	return nil
end

-- Whether Keep was the answer for the ranged weapon worn now (ammoCheckKeptWeapon, its item ID).
local function KeptForWeapon()
	local weaponID = GetInventoryItemID("player", RANGED_SLOT)
	return weaponID ~= nil and weaponID == ns.db.char.ammoCheckKeptWeapon
end

local function CurrentList()
	local settings = ns.restockSettings
	return settings and settings.lists and settings.lists[settings.currentList]
end

--[[
    The kind the weapon needs and the list's rows of the other kind, when the
    list asks for ammo only of the wrong kind; nil otherwise. A row at 0 asks
    for none: it's the ammo an earlier switch set aside.
]]
local function Mismatch(list)
	local need = EquippedAmmoKind()
	if not (need and list) then
		return nil
	end
	local wrong, hasRight = {}, false
	for itemID, row in pairs(list) do
		local kind = (row.amount or 0) > 0 and AmmoKind(itemID)
		if kind == need then
			hasRight = true
		elseif kind then
			wrong[#wrong + 1] = itemID
		end
	end
	if hasRight or #wrong == 0 then
		return nil
	end
	table.sort(wrong)
	return need, wrong
end

-- The list's ammo rows that mustn't be bought or taken out right now: [itemID] = true.
local function HeldAmmo(list)
	local held = {}
	if not list then
		return held
	end
	if EquippedAmmoKind() == nil then
		for itemID in pairs(list) do
			if AmmoKind(itemID) then
				held[itemID] = true
			end
		end
		return held
	end
	if KeptForWeapon() then
		return held
	end
	local _, wrong = Mismatch(list)
	for _, itemID in ipairs(wrong or {}) do
		held[itemID] = true
	end
	return held
end

--[[
    Read by the merchant run (Restocker-Merchant.lua), which buys none of
    these. The set is kept for the visit, so Keep and a weapon swap know what
    the run passed over.
]]
function ns.HeldAmmoForMerchant(list)
	heldAtMerchant = HeldAmmo(list)
	return heldAtMerchant
end

--------------------------------------------------------------------------------
-- The Bank Run's List
--------------------------------------------------------------------------------

--[[
    The list a bank run works to (Restocker-Bank-State.lua): the Restock List,
    with held ammo kept in the bank. The list itself when nothing is held.
    Switched-off ammo needs nothing here: its row is at 0 with Bank on.
]]
function ns.RestockBankWorkList(list)
	if not list then
		return list
	end
	local held = HeldAmmo(list)
	if next(held) == nil then
		return list
	end

	local work = {}
	for itemID, row in pairs(list) do
		if held[itemID] then
			local copy = {}
			for key, value in pairs(row) do
				copy[key] = value
			end
			copy.restockFromBank = false
			work[itemID] = copy
		else
			work[itemID] = row
		end
	end
	return work
end

--------------------------------------------------------------------------------
-- The Switch
--------------------------------------------------------------------------------

--[[
    The other ladder's tier at the same rank as the wrong ammo: Jagged Arrow
    becomes Accurate Slugs. Ammo on no ladder (reputation, crafted) becomes the
    best of the other ladder for this character's level.
]]
local function LadderTarget(wrong, need)
	local fromRank
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
		if chain.kind == OTHER_KIND[need] then
			for _, tier in ipairs(chain.tiers) do
				for _, itemID in ipairs(wrong) do
					if tier[2] == itemID and (fromRank == nil or tier[3] > fromRank) then
						fromRank = tier[3]
					end
				end
			end
		end
	end
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
		if chain.kind == need then
			if fromRank then
				for _, tier in ipairs(chain.tiers) do
					if tier[3] == fromRank then
						return tier[2]
					end
				end
			end
			return ns.BestChainItemID(chain, UnitLevel("player") or 1)
		end
	end
	return nil
end

local function ItemLevel(itemID)
	local _, _, _, itemLevel = C_Item.GetItemInfo(itemID)
	return itemLevel or 0
end

--[[
    At the bank: the best ammo of the new kind the bags and bank already hold,
    by item level, the one held most of winning a tie; nil when they hold none.
]]
local function HeldTarget(need)
	local function IsNeeded(itemID)
		return AmmoKind(itemID) == need
	end
	local counts = {}
	for itemID, count in pairs(ns.GetRestockItemsInBags(IsNeeded).summary) do
		counts[itemID] = (counts[itemID] or 0) + count
	end
	for itemID, count in pairs(ns.GetRestockItemsInBank(IsNeeded).summary) do
		counts[itemID] = (counts[itemID] or 0) + count
	end
	local bestID, bestLevel, bestCount
	for itemID, count in pairs(counts) do
		local level = ItemLevel(itemID)
		if bestID == nil or level > bestLevel or (level == bestLevel and count > bestCount) then
			bestID, bestLevel, bestCount = itemID, level, count
		end
	end
	return bestID
end

-- The items this merchant sells right now for gold alone: [itemID] = true.
local function MerchantGoldStock()
	local stock = {}
	for i = 1, GetMerchantNumItems() do
		local _, _, _, _, numAvailable, isPurchasable, _, hasExtendedCost = ns.GetMerchantItemInfo(i)
		local itemID = ns.MerchantSlotItemID(i)
		if itemID and isPurchasable and not hasExtendedCost and numAvailable ~= 0 then
			stock[itemID] = true
		end
	end
	return stock
end

-- What a row still needs in the bags, when its Buy is on; 0 otherwise.
local function StillToBuy(row, itemID)
	if not row or row.buyFromMerchant == false then
		return 0
	end
	return math.max(0, (row.amount or 0) - (C_Item.GetItemCount(itemID, false, false) or 0))
end

-- Buys what each of these list rows still needs, where this merchant sells it.
local function BuyRows(itemIDs)
	local list = CurrentList()
	if not (ns.merchantIsOpen and list) then
		return
	end
	local stock = MerchantGoldStock()
	local amounts = {}
	for _, itemID in ipairs(itemIDs) do
		if stock[itemID] then
			amounts[itemID] = StillToBuy(list[itemID], itemID)
		end
	end
	ns.BuyItemsFromMerchant(amounts)
end

local function SortedKeys(set)
	local keys = {}
	for itemID in pairs(set) do
		keys[#keys + 1] = itemID
	end
	table.sort(keys)
	return keys
end

--[[
    The highest-ranked row of this kind already on the list, at 0 from an
    earlier switch; nil when there's none. Ammo on no ladder counts below
    every tier.
]]
local function SetAsideRow(list, need)
	local ranks = {}
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
		if chain.kind == need then
			for _, tier in ipairs(chain.tiers) do
				ranks[tier[2]] = tier[3]
			end
		end
	end
	local bestID, bestRank
	for itemID in pairs(list) do
		if AmmoKind(itemID) == need then
			local rank = ranks[itemID] or 0
			if bestID == nil or rank > bestRank or (rank == bestRank and itemID > bestID) then
				bestID, bestRank = itemID, rank
			end
		end
	end
	return bestID
end

-- The set-aside row's ammo, moved on to this character's tier when its Upgrade is on: a row at 0 doesn't upgrade.
local function SetAsideTarget(list, need)
	local itemID = SetAsideRow(list, need)
	if itemID and list[itemID].upgrade ~= false then
		return ns.CurrentTierItemID(itemID, UnitLevel("player") or 1)
	end
	return itemID
end

--[[
    The target takes the wrong rows' amounts, and each wrong row stays on the
    list at 0 with Bank on, so the next bank visit stores it. A target not yet
    on the list is added with the first wrong row's toggles.
]]
local function SwitchRows(wrong, target)
	local list = CurrentList()
	if not list then
		return
	end
	local into = list[target]
	if not into then
		into = {}
		for key, value in pairs(list[wrong[1]] or {}) do
			into[key] = value
		end
		local info = ns.GetItemData(target)
		into.itemID = target
		into.itemName = info and info.itemName or ""
		into.amount = 0
		list[target] = into
	end
	for _, itemID in ipairs(wrong) do
		local row = list[itemID]
		if row and itemID ~= target then
			into.amount = (into.amount or 0) + (row.amount or 0)
			row.amount = 0
			row.stashToBank = true
		end
	end
	ns.UpdateRestockList()
end

--------------------------------------------------------------------------------
-- The Popup
--------------------------------------------------------------------------------

--[[
    On the menu plate, spaced as Buff Duty is (Style Guide → WINDOWS), top to
    bottom:

      Ammo Check // GtG                          [x]   the window's header (Kit.AddWindowHeader)
      You have [Gun] equipped.                         a row each, as the locale sets the
      Would you like to ...?                           sentences apart with a blank line
      Jagged Arrow x2000 > Accurate Slugs x2000        what the list row becomes, the menu's arrow between
      a separator                                      the menu's own line
      Switching buys Accurate Slugs x2000 here.        gray: what Switch does here, a row per sentence
      [ Switch ]  [ Keep Arrows ]

    Every line is a Kit.ROW_HEIGHT row, its text ROW_PAD under the row's top
    and over its bottom; a sentence that wraps grows its row by its extra
    lines. The separator is the menu's (SEPARATOR_HEIGHT, its line centered),
    the buttons sit a group's gap under the last text, and the plate ends
    Kit.WINDOW_EDGE under them.

    The X and Escape close it with no answer, which buys or takes out none of
    the held ammo and remembers nothing.
]]
local POPUP_NAME = "GoodToGoAmmoCheckPopup"
local POPUP_WIDTH = 352 -- A multiple of 16 (Kit.WindowWidth), so the text wraps at 320
local LINE_HEIGHT = 12 -- The kit's line, under the title
local ROW_PAD = (Kit.ROW_HEIGHT - LINE_HEIGHT) / 2 -- Above and below a row's text
local SEPARATOR_HEIGHT = 8 -- The menu's separator (Style Guide → MENUS → The Look)
local SEPARATOR_ALPHA = 0.35 -- The menu's separators
-- How a locale sets its sentences apart: each becomes a row of its own.
local PARAGRAPH_BREAK = "\n\n"
-- Repaints the popup as the names of items the game hadn't loaded arrive (ns.WarmItemCache).
local CACHE_KEY = "ammoCheck"
local SCREEN_TOP = 135 -- Where the game's own first popup sits under the screen's top
local SUBSTITUTE_POPUP = "GoodToGoSubstituteFoodPopup" -- Stacked under it when both are up

local popup

local function CreateButton(parent, onClick)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetHeight(Kit.WINDOW_BUTTON_HEIGHT)
	button:SetScript("OnClick", onClick)
	return button
end

local OnSwitch, OnKeep

local function BuildPopup()
	local edge = Kit.WINDOW_EDGE
	local inner = POPUP_WIDTH - 2 * edge

	local frame = CreateFrame("Frame", POPUP_NAME, UIParent)
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:EnableMouse(true)
	frame:SetWidth(POPUP_WIDTH)
	frame:Hide()
	Kit.AddPlate(frame)
	table.insert(UISpecialFrames, POPUP_NAME)

	Kit.AddWindowHeader(frame, L["RESTOCKER_AMMO_CHECK_HEADER"], function()
		frame:Hide()
	end)

	frame.rows = {}

	local line = frame:CreateTexture(nil, "ARTWORK")
	line:SetHeight(1)
	line:SetWidth(inner)
	frame.line = line
	local hex = ns.PALETTE.SEPARATOR
	line:SetColorTexture(
		tonumber(hex:sub(1, 2), 16) / 255,
		tonumber(hex:sub(3, 4), 16) / 255,
		tonumber(hex:sub(5, 6), 16) / 255,
		SEPARATOR_ALPHA
	)

	local buttonWidth = (inner - Kit.WINDOW_BUTTON_GAP) / 2
	frame.switch = CreateButton(frame, function()
		local pending = frame.pending
		frame:Hide()
		if pending then
			OnSwitch(pending)
		end
	end)
	frame.switch:SetText(L["RESTOCKER_AMMO_CHECK_SWITCH"])
	frame.switch:SetWidth(buttonWidth)
	frame.keep = CreateButton(frame, function()
		local pending = frame.pending
		frame:Hide()
		if pending then
			OnKeep(pending)
		end
	end)
	frame.keep:SetWidth(buttonWidth)
	frame.keep:SetPoint("LEFT", frame.switch, "RIGHT", Kit.WINDOW_BUTTON_GAP, 0)

	if ns.ApplyRestockerElvUISkin then
		ns.ApplyRestockerElvUISkin(nil, { frame.switch, frame.keep })
	end
	return frame
end

-- The sentences a locale sets apart with a blank line, added to out.
local function Paragraphs(text, out)
	local start = 1
	while true do
		local from, to = text:find(PARAGRAPH_BREAK, start, true)
		if not from then
			out[#out + 1] = text:sub(start)
			return out
		end
		out[#out + 1] = text:sub(start, from - 1)
		start = to + 1
	end
end

-- The popup's index-th line of text, made the first time it's needed.
local function RowText(index)
	local text = popup.rows[index]
	if not text then
		text = popup:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		text:SetWidth(POPUP_WIDTH - 2 * Kit.WINDOW_EDGE)
		text:SetJustifyH("LEFT")
		text:SetWordWrap(true)
		popup.rows[index] = text
	end
	return text
end

-- Lays texts out as rows from y down, starting at the popup's index-th line. Returns the y under them.
local function PlaceRows(texts, index, y)
	for offset, value in ipairs(texts) do
		local text = RowText(index + offset - 1)
		text:SetText(value)
		text:ClearAllPoints()
		text:SetPoint("TOPLEFT", popup, "TOPLEFT", Kit.WINDOW_EDGE, y - ROW_PAD)
		text:Show()
		y = y - ROW_PAD - math.max(LINE_HEIGHT, text:GetStringHeight()) - ROW_PAD
	end
	return y
end

--[[
    The rows, the separator and the buttons, top to bottom; the plate's height
    is what they add up to, never rounded (Kit.WindowHeight).
]]
local function LayOut(lines, hints)
	local y = PlaceRows(lines, 1, -Kit.WINDOW_BODY_TOP)

	popup.line:ClearAllPoints()
	popup.line:SetPoint("TOPLEFT", popup, "TOPLEFT", Kit.WINDOW_EDGE, y - SEPARATOR_HEIGHT / 2)
	y = y - SEPARATOR_HEIGHT

	y = PlaceRows(hints, #lines + 1, y)
	for index = #lines + #hints + 1, #popup.rows do
		popup.rows[index]:Hide()
	end

	-- A button holds no space above its text as a row does: the row's own ROW_PAD and one more make a group's gap.
	y = y - ROW_PAD
	popup.switch:ClearAllPoints()
	popup.switch:SetPoint("TOPLEFT", popup, "TOPLEFT", Kit.WINDOW_EDGE, y)
	y = y - Kit.WINDOW_BUTTON_HEIGHT
	popup:SetHeight(Kit.WindowHeight(y, true))
end

-- Under the Substitute Food popup when it's up, so neither hides the other.
local function PlacePopup()
	popup:ClearAllPoints()
	local substitute = _G[SUBSTITUTE_POPUP]
	if substitute and substitute:IsShown() then
		popup:SetPoint("TOP", substitute, "BOTTOM", 0, -Kit.WINDOW_SPACER)
	else
		popup:SetPoint("TOP", UIParent, "TOP", 0, -SCREEN_TOP)
	end
end

-- An item's link with its icon in front, at the line's height.
local function IconLink(itemID)
	local icon = C_Item.GetItemIconByID(itemID) or ns.QUESTION_MARK_ICON
	return "|T" .. icon .. ":0|t " .. ns.GetItemHyperlink(itemID)
end

local function ItemWithCount(itemID, count)
	return string.format(L["RESTOCKER_PURCHASED_ITEM"], IconLink(itemID), count)
end

-- "Jagged Arrow x2000 -> Accurate Slugs x2000": the wrong rows, then the row they become.
local function SwapLine(list, wrong, target)
	local from, total = {}, 0
	for _, itemID in ipairs(wrong) do
		local amount = list[itemID] and list[itemID].amount or 0
		from[#from + 1] = ItemWithCount(itemID, amount)
		total = total + amount
	end
	local into = list[target] and list[target].amount or 0
	-- The menu's own arrow: the game's font has no arrow character.
	return ns.JoinNames(from) .. " " .. Kit.SUBMENU_ARROW .. " " .. ItemWithCount(target, total + into)
end

local function OldAmmoNames(wrong)
	local names = {}
	for _, itemID in ipairs(wrong) do
		names[#names + 1] = IconLink(itemID)
	end
	return ns.JoinNames(names)
end

-- The gray lines: what Switch does where the player stands. ShowPopup grays each sentence.
local function HintText(pending, total)
	if pending.context == "merchant" then
		if MerchantGoldStock()[pending.target] then
			local toBuy = math.max(0, total - (C_Item.GetItemCount(pending.target, false, false) or 0))
			if toBuy > 0 then
				return string.format(L["RESTOCKER_AMMO_CHECK_BUYS_HERE"], ItemWithCount(pending.target, toBuy))
			end
		else
			return L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"]
		end
	elseif pending.context == "bank" then
		return string.format(L["RESTOCKER_AMMO_CHECK_BANK"], OldAmmoNames(pending.wrong), IconLink(pending.target))
	end
	return string.format(L["RESTOCKER_AMMO_CHECK_LATER"], OldAmmoNames(pending.wrong))
end

local function ShowPopup(pending)
	local list = CurrentList()
	if not list then
		return
	end
	popup = popup or BuildPopup()

	local total = 0
	for _, itemID in ipairs(pending.wrong) do
		total = total + (list[itemID] and list[itemID].amount or 0)
	end
	total = total + (list[pending.target] and list[pending.target].amount or 0)

	local weapon = GetInventoryItemLink("player", RANGED_SLOT) or ""
	local questionKey = pending.need == "bullet" and "RESTOCKER_AMMO_CHECK_TO_BULLETS"
		or "RESTOCKER_AMMO_CHECK_TO_ARROWS"
	local lines = Paragraphs(string.format(L[questionKey], weapon), {})
	lines[#lines + 1] = SwapLine(list, pending.wrong, pending.target)
	local hints = Paragraphs(HintText(pending, total), {})
	local muted = ns.GetColor("MUTED")
	for index, hint in ipairs(hints) do
		hints[index] = muted .. hint .. "|r"
	end
	popup.keep:SetText(
		pending.need == "bullet" and L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] or L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"]
	)
	popup.pending = pending
	LayOut(lines, hints)
	PlacePopup()
	popup:Show()

	--[[
	    The first time a session meets an item, the game hasn't loaded its name
	    and the link reads "Loading ID: 3030". The names are asked for here, and
	    the popup redraws as each arrives.
	]]
	local itemIDs = { pending.target }
	for _, itemID in ipairs(pending.wrong) do
		itemIDs[#itemIDs + 1] = itemID
	end
	ns.WarmItemCache(itemIDs, CACHE_KEY, function()
		if popup:IsShown() and popup.pending then
			ShowPopup(popup.pending)
		end
	end)
end

local function HidePopup()
	if popup then
		popup.pending = nil
		popup:Hide()
	end
end

--------------------------------------------------------------------------------
-- Answers
--------------------------------------------------------------------------------

-- Whether the list still asks for any of the old ammo, which can change while the popup is up.
local function StillAsksFor(wrong)
	local list = CurrentList()
	for _, itemID in ipairs(wrong) do
		local row = list and list[itemID]
		if row and (row.amount or 0) > 0 then
			return true
		end
	end
	return false
end

function OnSwitch(pending)
	if not StillAsksFor(pending.wrong) then
		return
	end
	SwitchRows(pending.wrong, pending.target)
	if pending.context == "merchant" then
		BuyRows({ pending.target })
	elseif pending.context == "bank" and ns.bankIsOpen then
		ns.StartRestockBankRun()
	end
end

-- Holds for the weapon worn now, wherever it was answered, until a different one goes on.
function OnKeep(pending)
	ns.db.char.ammoCheckKeptWeapon = GetInventoryItemID("player", RANGED_SLOT) or 0
	if pending.context == "merchant" then
		BuyRows(SortedKeys(heldAtMerchant))
		heldAtMerchant = {}
	elseif pending.context == "bank" and ns.bankIsOpen then
		ns.StartRestockBankRun()
	end
end

--------------------------------------------------------------------------------
-- When It Asks
--------------------------------------------------------------------------------

-- Whether this merchant sells ammo of either kind: only an ammo merchant asks.
local function MerchantSellsAmmo()
	for itemID in pairs(MerchantGoldStock()) do
		if AmmoKind(itemID) then
			return true
		end
	end
	return false
end

--[[
    Asks, when the list's ammo is the wrong kind for the weapon and Keep wasn't
    already the answer for it. context is "merchant", "bank" or "field"
    (anywhere else), and says what Switch does.
]]
local function Offer(context)
	local list = CurrentList()
	local need, wrong = Mismatch(list)
	if not need or KeptForWeapon() then
		return
	end
	if context ~= "field" and askedThisVisit then
		return
	end
	if context == "field" and InCombatLockdown() then
		askAfterCombat = true
		return
	end
	if context == "merchant" and not MerchantSellsAmmo() then
		return
	end
	if context ~= "field" then
		askedThisVisit = true
	end

	local target = (context == "bank" and HeldTarget(need)) or SetAsideTarget(list, need) or LadderTarget(wrong, need)
	if not target then
		return
	end
	-- Asked of the server now, so the names are there by the time the popup draws.
	ns.GetItemData(target)
	ShowPopup({ context = context, need = need, wrong = wrong, target = target })
end

-- Called by ns.RestockFromMerchant once its run is sent; the popup waits for the run's own summary.
function ns.OfferAmmoSwitchAtMerchant()
	ns.AfterMerchantBuysLand(function()
		if ns.merchantIsOpen then
			Offer("merchant")
		end
	end)
end

--[[
    Called as the bank opens. Its contents can still be arriving then, and the
    switch target is read from them, so it waits as the bank run's first scan does.
]]
local BANK_SETTLE_DELAY = 0.5

function ns.OfferAmmoSwitchAtBank()
	C_Timer.After(BANK_SETTLE_DELAY, function()
		if ns.bankIsOpen then
			Offer("bank")
		end
	end)
end

--[[
    A new ranged weapon starts the question over, here or at an open merchant or
    bank: Keep was the answer for the weapon before, so it's forgotten. Taking
    the weapon off forgets nothing, so putting it back doesn't ask again.
]]
function ns.OnRestockerEquipmentChanged(slot)
	if slot ~= RANGED_SLOT then
		return
	end
	if GetInventoryItemID("player", RANGED_SLOT) and not KeptForWeapon() then
		ns.db.char.ammoCheckKeptWeapon = 0
	end
	askedThisVisit = false
	HidePopup()

	if ns.merchantIsOpen then
		-- Ammo the run held back that the new weapon fires is bought now.
		local list = CurrentList()
		local held = HeldAmmo(list)
		local nowRight = {}
		for itemID in pairs(heldAtMerchant) do
			if not held[itemID] then
				nowRight[#nowRight + 1] = itemID
			end
		end
		heldAtMerchant = held
		table.sort(nowRight)
		BuyRows(nowRight)
		Offer("merchant")
	elseif ns.bankIsOpen then
		ns.StartRestockBankRun()
		Offer("bank")
	else
		Offer("field")
	end
end

function ns.OnRestockerRegenEnabled()
	if askAfterCombat then
		askAfterCombat = false
		Offer("field")
	end
end

-- The merchant or bank closed: its question goes with it, and the next visit asks again unless Keep was the answer.
function ns.EndAmmoCheckVisit()
	askedThisVisit = false
	heldAtMerchant = {}
	if popup and popup.pending and popup.pending.context ~= "field" then
		HidePopup()
	end
end

-- The Restocker was turned off (ns.SetRestockerEnabled): the question goes wherever it was asked, and none waits on combat.
function ns.StopAmmoCheck()
	askAfterCombat = false
	HidePopup()
end

-- The kind of ammo the ranged weapon fires, the rows of list held back now, and the two asking flags. Diagnostics reads it.
function ns.AmmoCheckState(list)
	return EquippedAmmoKind(), HeldAmmo(list), askedThisVisit, askAfterCombat
end
