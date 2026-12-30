local _, ns = ...
local L = ns.L
local Kit = ns.MenuKit

--------------------------------------------------------------------------------
-- Substitute Food
--------------------------------------------------------------------------------

--[[
    A food on the Restock List that this vendor doesn't sell, at a vendor that
    sells another that heals as much: the player is asked once whether to buy
    that one instead. A vendor with only weaker or stronger food offers
    nothing. "Food" means an item on one of the food ladders in
    Data/{Game}/Consumable-Upgrade-Paths-{Game}.lua, so water, buff food and
    anything else hand-added are never part of it.

    Food that heals as much (any ladder's food at the same rank) already in the
    bags counts toward the list food, so only what's still short is bought.
    Only a food the bags hold fewer of than the Offer a Substitute
    dropdown's count is substituted, so a player still carrying plenty isn't
    asked.

    The buy is one-off. The list keeps the food it holds, so the next vendor
    that sells it goes back to the normal restock. Offer a Substitute,
    on the Restocker's options page, turns the whole thing off; Always Buy
    Substitutes, under it, buys without asking. The popup carries both
    switches, so either can be set from it.
]]

-- WoW Forever's fish ladder holds buff food, which no plain food stands in for.
local function IsBuffFood(itemID)
	local food = ns.FOOD_AND_WATER[itemID]
	return food ~= nil and food[1] == 1
end
-- The Restock List's Upgrade cell gives buff food a reason of its own (Restocker-Window-Cells.lua).
ns.IsBuffFood = IsBuffFood

-- [itemID] = { minLevel = <level it opens at>, rank = <its tier's rank> }, for every plain food on a food ladder.
local FOOD_TIERS = {}
-- [rank] = { itemID, ... }: every ladder's plain food at that rank, which heals as much as the others there.
local FOODS_BY_RANK = {}
for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
	if chain.kind == "food" then
		for _, tier in ipairs(chain.tiers) do
			if not IsBuffFood(tier[2]) then
				FOOD_TIERS[tier[2]] = { minLevel = tier[1], rank = tier[3] }
				FOODS_BY_RANK[tier[3]] = FOODS_BY_RANK[tier[3]] or {}
				table.insert(FOODS_BY_RANK[tier[3]], tier[2])
			end
		end
	end
end

-- Asked once a visit, whatever the answer: closing the vendor resets it (ns.EndSubstituteFoodVisit).
local askedThisVisit = false

--------------------------------------------------------------------------------
-- The Popup
--------------------------------------------------------------------------------

--[[
    The question on the menu plate, spaced as Buff Duty is (Style Guide →
    WINDOWS), top to bottom:

      Substitute Food // GtG         [x]   the window's header (Kit.AddWindowHeader)
      This merchant doesn't sell ...       a row each, as the locale sets the
      Buy ... instead?                     sentences apart with a blank line
      a separator                          the menu's own line
      [x] Offer a Substitute               the options page's switches, the
          [ ] Always Buy Substitutes       child under its parent's label
          Also under Options > AddOns ...  gray, where the same switches live
      [ Buy ]  [ Not Now ]

    Every line of text is a Kit.ROW_HEIGHT row, its text ROW_PAD under the
    row's top and over its bottom; a sentence that wraps grows its row by its
    extra lines. A checkbox's row is the box plus ROW_PAD above and below
    (Style Guide → WINDOWS → Controls). The separator is the menu's
    (SEPARATOR_HEIGHT, its line centered), the buttons sit a group's gap
    under the last text, and the plate ends Kit.WINDOW_EDGE under them. The
    Ammo Check popup (Restocker-Ammo-Check.lua) spaces the same way.

    Each box writes its setting the moment it's clicked and repaints the
    options page (ns.RefreshSettings). Unticking Offer a Substitute
    stops the next vendor asking; this one's question stays up to answer.
    The X and Escape close it as Not Now does. Built on the first offer.
]]
local POPUP_NAME = "GoodToGoSubstituteFoodPopup"
local POPUP_WIDTH = 352 -- A multiple of 16 (Kit.WindowWidth), so the question wraps at 320
local LINE_HEIGHT = 12 -- The kit's line, under the title
local ROW_PAD = (Kit.ROW_HEIGHT - LINE_HEIGHT) / 2 -- Above and below a row's text, or a checkbox
local SEPARATOR_HEIGHT = 8 -- The menu's separator (Style Guide → MENUS → The Look)
local SEPARATOR_ALPHA = 0.35 -- The menu's separators
-- How a locale sets its sentences apart: each becomes a row of its own.
local PARAGRAPH_BREAK = "\n\n"
local LABEL_GAP = 4 -- From a checkbox's art to its label
local DISABLED_ALPHA = 0.5 -- Always Buy Substitutes while its parent is off
local SCREEN_TOP = 135 -- Where the game's own first popup sits under the screen's top

local popup

local function RefreshChecks()
	local settings = ns.restockSettings or {}
	local offering = settings.offerSubstituteFood and true or false
	popup.offer:SetChecked(offering)
	popup.autoBuy:SetChecked(settings.autoBuySubstituteFood and true or false)
	popup.autoBuy:SetEnabled(offering)
	popup.autoBuy.label:SetAlpha(offering and 1 or DISABLED_ALPHA)
end

-- A box bound to a restocker setting, its label blue and clickable as the box is.
local function CreateCheck(parent, label, field)
	local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
	check:SetSize(ns.RESTOCK_CONTROL.CHECK_SIZE, ns.RESTOCK_CONTROL.CHECK_SIZE)
	check.label = check:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	check.label:SetPoint("LEFT", check, "RIGHT", LABEL_GAP, 0)
	check.label:SetText(ns.GetColor("INFO") .. label .. "|r")
	check:SetScript("OnShow", function(self)
		self:SetHitRectInsets(0, -(LABEL_GAP + self.label:GetStringWidth()), 0, 0)
	end)
	check:SetScript("OnClick", function(self)
		local checked = self:GetChecked() and true or false
		PlaySound(checked and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF)
		if ns.restockSettings then
			ns.restockSettings[field] = checked
		end
		RefreshChecks()
		ns.RefreshSettings()
	end)
	return check
end

local function CreateButton(parent, text, onClick)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetText(text)
	button:SetHeight(Kit.WINDOW_BUTTON_HEIGHT)
	button:SetScript("OnClick", onClick)
	return button
end

local function BuildPopup()
	local edge = Kit.WINDOW_EDGE
	local inner = POPUP_WIDTH - 2 * edge
	local checkSize = ns.RESTOCK_CONTROL.CHECK_SIZE

	local frame = CreateFrame("Frame", POPUP_NAME, UIParent)
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:EnableMouse(true)
	frame:SetWidth(POPUP_WIDTH)
	frame:SetPoint("TOP", UIParent, "TOP", 0, -SCREEN_TOP)
	frame:Hide()
	Kit.AddPlate(frame)
	table.insert(UISpecialFrames, POPUP_NAME)

	Kit.AddWindowHeader(frame, L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"], function()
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

	frame.offer = CreateCheck(frame, L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"], "offerSubstituteFood")
	frame.autoBuy = CreateCheck(frame, L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"], "autoBuySubstituteFood")

	local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	hint:SetWidth(inner - checkSize)
	hint:SetJustifyH("LEFT")
	hint:SetWordWrap(true)
	hint:SetText(ns.GetColor("MUTED") .. L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] .. "|r")
	frame.hint = hint

	local buttonWidth = (inner - Kit.WINDOW_BUTTON_GAP) / 2
	frame.buy = CreateButton(frame, L["RESTOCKER_SUBSTITUTE_FOOD_BUY"], function()
		local pending = frame.pending
		frame:Hide()
		if pending then
			ns.BuyFromMerchant(pending.itemID, pending.amount)
		end
	end)
	frame.buy:SetWidth(buttonWidth)
	frame.notNow = CreateButton(frame, L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"], function()
		frame:Hide()
	end)
	frame.notNow:SetWidth(buttonWidth)
	frame.notNow:SetPoint("LEFT", frame.buy, "RIGHT", Kit.WINDOW_BUTTON_GAP, 0)

	if ns.ApplyRestockerElvUISkin then
		ns.ApplyRestockerElvUISkin(nil, { frame.buy, frame.notNow }, { frame.offer, frame.autoBuy })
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

-- A line of text as a row from y down, x in from the plate's edge. Returns the y under it.
local function PlaceText(text, x, y)
	text:ClearAllPoints()
	text:SetPoint("TOPLEFT", popup, "TOPLEFT", x, y - ROW_PAD)
	text:Show()
	return y - ROW_PAD - math.max(LINE_HEIGHT, text:GetStringHeight()) - ROW_PAD
end

-- A checkbox as a row from y down, x in from the plate's edge. Returns the y under it.
local function PlaceCheck(check, x, y)
	check:ClearAllPoints()
	check:SetPoint("TOPLEFT", popup, "TOPLEFT", x, y - ROW_PAD)
	return y - ROW_PAD - check:GetHeight() - ROW_PAD
end

-- The popup's index-th line of the question, made the first time it's needed.
local function QuestionText(index)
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

--[[
    The question's rows, the separator, the switches, the gray line and the
    buttons, top to bottom; the plate's height is what they add up to, never
    rounded (Kit.WindowHeight).
]]
local function LayOut(lines)
	local edge = Kit.WINDOW_EDGE
	local indent = edge + ns.RESTOCK_CONTROL.CHECK_SIZE
	local y = -Kit.WINDOW_BODY_TOP
	for index, value in ipairs(lines) do
		local text = QuestionText(index)
		text:SetText(value)
		y = PlaceText(text, edge, y)
	end
	for index = #lines + 1, #popup.rows do
		popup.rows[index]:Hide()
	end

	popup.line:ClearAllPoints()
	popup.line:SetPoint("TOPLEFT", popup, "TOPLEFT", edge, y - SEPARATOR_HEIGHT / 2)
	y = y - SEPARATOR_HEIGHT

	y = PlaceCheck(popup.offer, edge, y)
	y = PlaceCheck(popup.autoBuy, indent, y)
	y = PlaceText(popup.hint, indent, y)

	-- A button holds no space above its text as a row does: the row's own ROW_PAD and one more make a group's gap.
	y = y - ROW_PAD
	popup.buy:ClearAllPoints()
	popup.buy:SetPoint("TOPLEFT", popup, "TOPLEFT", edge, y)
	y = y - Kit.WINDOW_BUTTON_HEIGHT
	popup:SetHeight(Kit.WindowHeight(y, true))
end

local function ShowPopup(text, itemID, amount)
	popup = popup or BuildPopup()
	popup.pending = { itemID = itemID, amount = amount }
	RefreshChecks()
	LayOut(Paragraphs(text, {}))
	popup:Show()
end

--[[
    The items this vendor sells right now for gold alone, the way the buy loop
    would take them: purchasable, no extended cost, not sold out.
]]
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

--[[
    The food this vendor sells that stands in for a list food of this rank: one
    of the same rank, so it heals as much, that the character can eat. Never a
    weaker or a stronger one. A food already on the list comes first. Nil when
    the vendor sells none.
]]
local function SubstituteAtRank(rank, stock, list, level)
	local substituteID
	for _, itemID in ipairs(FOODS_BY_RANK[rank]) do
		if stock[itemID] and FOOD_TIERS[itemID].minLevel <= level then
			if list[itemID] ~= nil then
				return itemID
			end
			substituteID = substituteID or itemID
		end
	end
	return substituteID
end

local function CurrentList()
	local settings = ns.restockSettings
	return settings and settings.lists and settings.lists[settings.currentList]
end

-- An item's link with its icon in front, at the line's height.
local function IconLink(itemID)
	local icon = C_Item.GetItemIconByID(itemID) or ns.QUESTION_MARK_ICON
	return "|T" .. icon .. ":0|t " .. ns.GetItemHyperlink(itemID)
end

local function ShowOffer(missing, substituteID, amount)
	if not ns.merchantIsOpen or askedThisVisit then
		return
	end
	askedThisVisit = true

	if ns.restockSettings.autoBuySubstituteFood then
		ns.BuyFromMerchant(substituteID, amount)
		return
	end

	local names = {}
	for _, itemID in ipairs(missing) do
		names[#names + 1] = IconLink(itemID)
	end
	local text = string.format(
		L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"],
		ns.JoinNames(names, "LIST_OR_PAIR_FORMAT", "LIST_OR_LAST_FORMAT"),
		string.format(L["RESTOCKER_PURCHASED_ITEM"], IconLink(substituteID), amount)
	)
	ShowPopup(text, substituteID, amount)
end

--[[
    The food in the bags that stands in for a list food: every ladder's food at
    the same rank, so it heals as much. A food with its own row on the list
    counts only past that row's amount, since the row claims the rest; a short
    list food so counts none of its own, which its order's startCount holds.
]]
local function StandInsInBags(rank, list)
	local count = 0
	for _, itemID in ipairs(FOODS_BY_RANK[rank] or {}) do
		local have = C_Item.GetItemCount(itemID, false, false) or 0
		local row = list[itemID]
		local claimed = type(row) == "table" and row.amount or 0
		count = count + math.max(0, have - claimed)
	end
	return count
end

--[[
    Called by ns.RestockFromMerchant once its run is sent, with that run's
    orders. A food order still owing everything, for a food this vendor has no
    slot for, is what gets substituted, and only by a food of the same rank
    (SubstituteAtRank). Stand-ins already in the bags (StandInsInBags) count
    toward it, so a substitute bought on an earlier visit isn't bought again:
    20 meat wanted, 7 meat and 2 cheese held, offers 11. Each rank's stand-ins
    are counted once, however many of its foods are short; what's left of a
    rank's short foods adds up into one offer. With foods of several ranks
    short, the highest rank this vendor can match is the one offered. The popup
    waits for the run's own summary.
]]
function ns.OfferSubstituteFood(purchaseOrders)
	local settings = ns.restockSettings
	if not (settings and settings.offerSubstituteFood) or askedThisVisit then
		return
	end

	local stock = MerchantGoldStock()
	local list = CurrentList() or {}
	local threshold = settings.substituteFoodThreshold or 0
	local standIns = {} -- [rank] = stand-ins in the bags not yet set against a short food
	local short = {} -- [rank] = { missing = { itemID, ... }, amount = <what they still owe> }
	for itemID, order in pairs(purchaseOrders) do
		local tier = FOOD_TIERS[itemID]
		if tier and order.bought == 0 and order.remaining > 0 and not stock[itemID] then
			local rank = tier.rank
			standIns[rank] = standIns[rank] or StandInsInBags(rank, list)
			local held = standIns[rank]
			local owed = math.max(0, order.remaining - held)
			if owed > 0 and order.startCount < threshold then
				short[rank] = short[rank] or { missing = {}, amount = 0 }
				table.insert(short[rank].missing, itemID)
				short[rank].amount = short[rank].amount + owed
			end
			standIns[rank] = math.max(0, held - order.remaining)
		end
	end

	local level = UnitLevel("player") or 1
	local bestRank, substituteID
	for rank in pairs(short) do
		if bestRank == nil or rank > bestRank then
			local itemID = SubstituteAtRank(rank, stock, list, level)
			if itemID then
				bestRank, substituteID = rank, itemID
			end
		end
	end
	if not substituteID then
		return
	end

	local missing, amount = short[bestRank].missing, short[bestRank].amount
	table.sort(missing)
	ns.AfterMerchantBuysLand(function()
		ShowOffer(missing, substituteID, amount)
	end)
end

-- The vendor closed: the offer goes with it, and the next visit may ask again.
function ns.EndSubstituteFoodVisit()
	askedThisVisit = false
	if popup then
		popup:Hide()
	end
end

-- Whether this visit already asked or bought. Diagnostics reads it.
function ns.SubstituteFoodAskedThisVisit()
	return askedThisVisit
end

-- The food in the bags standing in for a list food (StandInsInBags), nil for one on no ladder. Diagnostics reads it.
function ns.SubstituteFoodStandIns(itemID, list)
	local tier = FOOD_TIERS[itemID]
	return tier and StandInsInBags(tier.rank, list)
end
