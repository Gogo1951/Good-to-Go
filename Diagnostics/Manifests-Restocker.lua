local _, ns = ...

local GetClientHeader = ns.GetDiagnosticClientHeader
local CountKeys = ns.CountDiagnosticKeys

local function OnOff(value)
	return value and "on" or "off"
end

local function YesNo(value)
	return value and "yes" or "no"
end

local function ItemText(itemID)
	if not itemID then
		return "(none)"
	end
	local name = C_Item.GetItemInfo(itemID)
	return string.format("%d (%s)", itemID, name or "name not loaded")
end

local function HasTemplate(name)
	return function()
		return type(C_XMLUtil) == "table" and C_XMLUtil.GetTemplateInfo(name) ~= nil
	end
end

local function HasScripts(frameName, ...)
	local scripts = { ... }
	return function()
		local frame = _G[frameName]
		if type(frame) ~= "table" or type(frame.HasScript) ~= "function" then
			return false
		end
		for _, script in ipairs(scripts) do
			if not frame:HasScript(script) then
				return false
			end
		end
		return true
	end
end

--------------------------------------------------------------------------------
-- API Checks
--------------------------------------------------------------------------------

--[[
    The Restocker's and the Inventory Report's own routes; the container,
    merchant, bank and tooltip calls they share with the Consumable Macros sit in
    Manifests-Macros-for-Consumables.lua.
]]
ns.AppendDiagnosticRows(ns.DIAGNOSTIC_API_CHECKS, {
	-- { label, testFunction }
	-- ns.AddItemTooltipPostCall takes the post-call route only with this enum too (Features/Utilities.lua).
	{
		"Enum.TooltipDataType.Item",
		function()
			return type(Enum) == "table" and type(Enum.TooltipDataType) == "table" and Enum.TooltipDataType.Item ~= nil
		end,
	},
	-- The legacy route reads each tooltip's item, and the Inventory Report clears its line on OnTooltipCleared.
	{
		"GameTooltip:GetItem (legacy)",
		function()
			return type(GameTooltip) == "table" and type(GameTooltip.GetItem) == "function"
		end,
	},
	{ "GameTooltip OnTooltipCleared", HasScripts("GameTooltip", "OnTooltipCleared") },
	{ "ItemRefTooltip OnTooltipCleared", HasScripts("ItemRefTooltip", "OnTooltipCleared") },
	{ "ItemRefTooltip OnTooltipSetItem (legacy)", HasScripts("ItemRefTooltip", "OnTooltipSetItem") },
	-- Forever's bank tabs are fetched for the character's bank (ns.FetchPurchasedBankTabIDs).
	{
		"Enum.BankType.Character",
		function()
			return type(Enum) == "table" and type(Enum.BankType) == "table" and Enum.BankType.Character ~= nil
		end,
	},
	--[[
	    Only WoW Forever has a reagent bag; where it does, the Restocker counts
	    and stashes from it and the Inventory Report records it
	    (ns.GetReagentBagID in Features/Utilities.lua).
	]]
	{
		"NUM_REAGENTBAG_SLOTS (WoW Forever)",
		function()
			return type(NUM_REAGENTBAG_SLOTS) == "number" and NUM_REAGENTBAG_SLOTS > 0
		end,
	},
	-- The Inventory Report counts the inbox, and what a mail to an alt carries (Inventory-Report-Recording.lua).
	{
		"GetInboxItem",
		function()
			return type(GetInboxItem) == "function"
		end,
	},
	{
		"GetSendMailItem",
		function()
			return type(GetSendMailItem) == "function"
		end,
	},
	-- A mail's recipient is matched to a recorded character in any case with it, by ns.LowerLatin without (Inventory-Report-Recording.lua).
	{
		"strcmputf8i (guarded)",
		function()
			return type(strcmputf8i) == "function"
		end,
	},
	-- The Inventory Report's Example picks a consumable from the bags (Inventory-Report-Tooltip.lua).
	{
		"C_Container.GetContainerItemID",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemID) == "function"
		end,
	},
	{
		"Enum.ItemClass.Consumable (guarded)",
		function()
			return type(Enum) == "table" and type(Enum.ItemClass) == "table" and Enum.ItemClass.Consumable ~= nil
		end,
	},
	-- The buy loop splits a purchase into stacks the vendor allows (Restocker-Merchant.lua).
	{
		"GetMerchantItemMaxStack",
		function()
			return type(GetMerchantItemMaxStack) == "function"
		end,
	},
	--[[
	    Take at the guild bank (Restocker-Guild-Bank.lua): every one of these
	    must be there, or ns.HAS_GUILD_BANK (Features/Core.lua) leaves the guild
	    bank alone on this client. Classic Era and Season of Discovery have none.
	]]
	{
		"Enum.PlayerInteractionType.GuildBanker (guarded)",
		function()
			return type(Enum) == "table"
				and type(Enum.PlayerInteractionType) == "table"
				and Enum.PlayerInteractionType.GuildBanker ~= nil
		end,
	},
	{
		"AutoStoreGuildBankItem (guarded)",
		function()
			return type(AutoStoreGuildBankItem) == "function"
		end,
	},
	{
		"SplitGuildBankItem (guarded)",
		function()
			return type(SplitGuildBankItem) == "function"
		end,
	},
	{
		"GetGuildBankItemInfo (guarded)",
		function()
			return type(GetGuildBankItemInfo) == "function"
		end,
	},
	{
		"GetGuildBankItemLink (guarded)",
		function()
			return type(GetGuildBankItemLink) == "function"
		end,
	},
	{
		"GetGuildBankTabInfo (guarded)",
		function()
			return type(GetGuildBankTabInfo) == "function"
		end,
	},
	{
		"GetNumGuildBankTabs (guarded)",
		function()
			return type(GetNumGuildBankTabs) == "function"
		end,
	},
	{
		"QueryGuildBankTab (guarded)",
		function()
			return type(QueryGuildBankTab) == "function"
		end,
	},
	-- The Delete List confirm (Restocker-Window-List-Manage.lua).
	{
		"StaticPopup_Show",
		function()
			return type(StaticPopup_Show) == "function"
		end,
	},
	-- The footer sizes its labels by their full text width (Restocker-Window-Footer.lua).
	{
		"FontString:GetUnboundedStringWidth",
		function()
			-- Asked of a font string the game already made, so the check creates nothing.
			local fontString = _G.GameTooltipTextLeft1
			return type(fontString) == "table" and type(fontString.GetUnboundedStringWidth) == "function"
		end,
	},
	--[[
	    The window's templates; a missing unguarded one stops the window from
	    being built. The close button on its plate's title line is the game's
	    (ns.CreateRestockerPlateFrame, through Menu-Kit's Kit.AddWindowHeader).
	]]
	{ "UIPanelCloseButton", HasTemplate("UIPanelCloseButton") },
	{ "UIPanelScrollFrameTemplate", HasTemplate("UIPanelScrollFrameTemplate") },
	{ "InputBoxTemplate", HasTemplate("InputBoxTemplate") },
	{ "UICheckButtonTemplate", HasTemplate("UICheckButtonTemplate") },
	{ "SearchBoxTemplate (guarded)", HasTemplate("SearchBoxTemplate") },
	{ "WowStyle1DropdownTemplate (guarded)", HasTemplate("WowStyle1DropdownTemplate") },
})

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    The Inventory Report panel's Example names its item through ns.GetItemLabel,
    a Hearthstone when the bags hold no consumable. That label always has text,
    so the lookup reads the name it is built from (ns.GetItemData), which is
    nil until the client has the item.
]]
ns.AppendDiagnosticRows(ns.DIAGNOSTIC_NAME_LOOKUPS, {
	{
		constant = "HEARTHSTONE_ITEM_ID",
		kind = "item",
		id = ns.HEARTHSTONE_ITEM_ID,
		lookup = function()
			local info = ns.GetItemData(ns.HEARTHSTONE_ITEM_ID)
			return info and info.itemName
		end,
		request = function()
			C_Item.RequestLoadItemDataByID(ns.HEARTHSTONE_ITEM_ID)
		end,
	},
})

--------------------------------------------------------------------------------
-- Data Sources
--------------------------------------------------------------------------------

-- The in-town reminder's cities and towns, keyed by area ID (Restocker-Town-Reminder.lua).
local function KeyIsId(key)
	return key
end

ns.AppendDiagnosticRows(ns.DIAGNOSTIC_DATA_SOURCES, {
	{
		label = "Restock-Towns",
		sources = {
			{ table = "RESTOCK_CITY_AREAS", kind = "area", rowId = KeyIsId },
			{ table = "RESTOCK_TOWN_AREAS", kind = "area", rowId = KeyIsId },
		},
	},
})

--------------------------------------------------------------------------------
-- Restocker Context
--------------------------------------------------------------------------------

-- For "the Restocker did nothing" and "the tooltip shows no counts" reports. Read-only.
local function MoneyText(copper)
	copper = copper or 0
	return string.format("%dg %ds %dc", math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100)
end

-- Free slots in the carried bags that take any item (bag family 0).
local function FreeBagSlots()
	local free = 0
	for bag = BACKPACK_CONTAINER, NUM_BAG_SLOTS do
		local slots, family = C_Container.GetContainerNumFreeSlots(bag)
		if family == 0 then
			free = free + (slots or 0)
		end
	end
	return free
end

--[[
    Slots holding a list item whose link the client has not resolved yet. The
    counts read them by item ID, but the bank run's moves pick their slots
    through ns.GetRestockContainerItemInfo (Restocker-Bags.lua), which skips a
    slot without a link, so the run can't move those stacks yet, and a
    merchant run counts no room in their partial stacks
    (Restocker-Purchase-Space.lua).
]]
local function UnlinkedListSlots(bagIDs, list)
	local count = 0
	for _, bag in ipairs(bagIDs) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID and list[info.itemID] ~= nil and not info.hyperlink then
				count = count + 1
			end
		end
	end
	return count
end

local function FrameShown(name)
	local frame = _G[name]
	return type(frame) == "table" and type(frame.IsShown) == "function" and frame:IsShown() and true or false
end

-- How many of a town list's area IDs this client names, the names the in-town check matches against.
local function NamedAreas(areas)
	local named = 0
	if not (C_Map and C_Map.GetAreaInfo) then
		return named
	end
	for areaID in pairs(areas or {}) do
		local name = C_Map.GetAreaInfo(areaID)
		if name and name ~= "" then
			named = named + 1
		end
	end
	return named
end

--[[
    Every row short of its Keep, by the feature's own test
    (ns.IsRestockItemShort), with what the bags hold. Built here rather than
    through ns.BuildRestockShortfallList, which writes the client's item name
    onto each row as it goes.
]]
local function ShortRows(list)
	local rows = {}
	for _, row in pairs(list or {}) do
		if type(row) == "table" and ns.IsRestockItemShort(row) then
			rows[#rows + 1] = {
				itemID = row.itemID,
				have = C_Item.GetItemCount(row.itemID, false, false) or 0,
				wanted = row.amount,
				buys = row.buyFromMerchant ~= false,
			}
		end
	end
	table.sort(rows, function(a, b)
		return a.itemID < b.itemID
	end)
	return rows
end

--[[
    The rows a catch-up would move now (ns.UpgradeRestockList): Upgrade on,
    wanted at all (a Keep above 0, or Extra), and with a later tier at or below
    the level (ns.CurrentTierItemID, which returns the item itself when none is).
]]
local function RowsDueUpgrade(list, level)
	local due = {}
	for itemID, row in pairs(list or {}) do
		if type(row) == "table" and row.upgrade ~= false and ((row.amount or 0) > 0 or row.buyExtra) then
			local tierID = ns.CurrentTierItemID and ns.CurrentTierItemID(itemID, level) or itemID
			if tierID ~= itemID then
				due[#due + 1] = string.format("%s to %s", ItemText(itemID), ItemText(tierID))
			end
		end
	end
	table.sort(due)
	return due
end

--[[
    The Ammo Check (Restocker-Ammo-Check.lua): the ranged weapon worn and what
    it fires, the list's ammo a merchant, bank or guild bank run passes over
    because of it, and why nothing asks. Keep's answer is saved for the weapon
    it was given for. held is nil until login binds the feature's settings.
]]
local PROJECTILE_CLASS = 6 -- Enum.ItemClass.Projectile
local AMMO_SUBCLASSES = { [2] = true, [3] = true } -- Arrows and bullets

local function AmmoCheckLines(lines, list)
	if not (ns.AmmoCheckState and list) then
		lines[#lines + 1] = "Ammo Check: " .. (list and "not loaded" or "(no list)")
		return {}
	end
	local fires, held, asked, askAfterCombat = ns.AmmoCheckState(list)
	local weaponID = GetInventoryItemID("player", 18)
	local keptID = ns.db.char.ammoCheckKeptWeapon or 0
	local kept = weaponID ~= nil and weaponID == keptID
	local heldNames, waiting = {}, 0
	for itemID in pairs(held) do
		heldNames[#heldNames + 1] = ItemText(itemID)
		waiting = waiting + ((list[itemID].amount or 0) > 0 and 1 or 0)
	end
	table.sort(heldNames)
	local why = "list and weapon agree, or the list keeps no ammo"
	if not fires then
		why = "this weapon fires no ammo, so none is bought or taken out and nothing asks"
	elseif kept then
		why = "Keep was the answer for this weapon, so nothing is held or asked"
	elseif waiting > 0 then
		why = "wrong kind for the weapon, held until Switch or Keep"
	end
	lines[#lines + 1] = string.format(
		"Ammo Check: ranged weapon %s fires %s // Keep saved for %s // held back: %s (%s)",
		ItemText(weaponID),
		tostring(fires or "nothing"),
		keptID ~= 0 and ItemText(keptID) or "(no weapon)",
		#heldNames > 0 and table.concat(heldNames, ", ") or "(none)",
		why
	)
	lines[#lines + 1] = string.format(
		"Ammo Check asking: asked this visit %s // waiting for combat to end %s // popup open %s",
		YesNo(asked),
		YesNo(askAfterCombat),
		YesNo(FrameShown("GoodToGoAmmoCheckPopup"))
	)
	return held
end

-- Whether the open vendor sells arrows or bullets for gold: the Ammo Check asks at no other.
local function SellsAmmo(goldStock)
	for itemID in pairs(goldStock) do
		local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(itemID)
		if classID == PROJECTILE_CLASS and AMMO_SUBCLASSES[subclassID] then
			return true
		end
	end
	return false
end

--[[
    [itemID] = { level, itemID, rank } for the plain food on the food ladders,
    the only food a substitution reads. Buff food is left out, as the feature
    leaves it out (ns.IsBuffFood in Restocker-Substitute-Food.lua).
]]
local function PlainLadderFoods()
	local foods = {}
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS or {}) do
		if chain.kind == "food" then
			for _, tier in ipairs(chain.tiers) do
				if not (ns.IsBuffFood and ns.IsBuffFood(tier[2])) then
					foods[tier[2]] = tier
				end
			end
		end
	end
	return foods
end

--[[
    Each list food short of its Keep, with its rank and the food in the bags
    standing in for it: enough of those, or as many of the food itself as the
    Offer a Substitute count, and no substitute is offered.
]]
local function FoodStandIns(shortRows, list)
	local foods, parts = PlainLadderFoods(), {}
	for _, row in ipairs(shortRows) do
		local standIns = ns.SubstituteFoodStandIns and ns.SubstituteFoodStandIns(row.itemID, list)
		if standIns then
			parts[#parts + 1] = string.format(
				"%s (rank %s) %d/%d, stand-ins %d",
				ItemText(row.itemID),
				tostring(foods[row.itemID] and foods[row.itemID][3]),
				row.have,
				row.wanted,
				standIns
			)
		end
	end
	return #parts > 0 and table.concat(parts, "; ") or "(none)"
end

-- A saved "itemID:count" line as how much it holds; one never recorded shows as "?" on tooltips.
local function RecordedText(text)
	if type(text) ~= "string" then
		return "never seen"
	end
	return CountKeys(ns.UnpackInventoryCounts(text)) .. " kinds"
end

-- A record's mail. Until its mailbox is first opened it holds only what your other characters sent, and the rest shows "?".
local function RecordedMailText(record)
	return RecordedText(record.mail)
		.. (record.mail and record.mailSentOnly and " (sent by your characters only)" or "")
end

function ns:BuildRestockerContextReport()
	local lines = { GetClientHeader(), "" }
	local global = ns.db and ns.db.global
	if not global then
		lines[#lines + 1] = "Saved variables are not loaded yet."
		return table.concat(lines, "\n")
	end
	local settings = global.restocker or {}
	local lists = settings.lists or {}
	local list = settings.currentList and lists[settings.currentList]
	local characterKey = ns.GetCharacterKey()

	lines[#lines + 1] = "-- Restocker --"
	lines[#lines + 1] = string.format(
		"Restocker switch: %s (off stops the window, /restock, the reminders and every purchase) // started: %s",
		OnOff(global.restockerEnabled),
		YesNo(ns.restockerLoaded)
	)
	-- The feature reads its settings through ns.restockSettings, an empty table until login binds it (Restocker-Core.lua).
	lines[#lines + 1] = string.format(
		"Settings bound to the saved table: %s // window built: %s",
		YesNo(ns.restockSettings == settings),
		YesNo(ns.restockWindow)
	)
	lines[#lines + 1] = string.format(
		"List in use: %s // this character picks: %s // exists: %s // rows: %d // lists saved: %d",
		tostring(settings.currentList),
		tostring(ns.GetChosenRestockList()),
		YesNo(list),
		CountKeys(list),
		CountKeys(lists)
	)
	local reserve = settings.goldReserve and (settings.goldReserveAmount or 0) * 10000 or 0
	lines[#lines + 1] = string.format(
		"Gold Reserve: %s, %s gold // money now: %s // spendable above the reserve: %s",
		OnOff(settings.goldReserve),
		tostring(settings.goldReserveAmount),
		MoneyText(GetMoney()),
		MoneyText(math.max(0, GetMoney() - reserve))
	)

	--[[
	    The row switches each step skips on (Restocker-Merchant.lua,
	    Restocker-Bank-Visit.lua, Restocker-Upgrade.lua): Buy and Upgrade
	    default on when unset. A row without an item ID never matches a vendor
	    slot; one needing a standing waits for a vendor who grants it.
	]]
	local buyOff, noID, takeOn, storeOn, upgradeOff, onLadder, unnamed, keepNone = 0, 0, 0, 0, 0, 0, 0, 0
	local extraOn, notCached = 0, 0
	-- A row whose item is not cached has no stack size or bag family to go on (Restocker-Merchant.lua, Restocker-Bags.lua).
	local IsCached = type(C_Item.IsItemDataCachedByID) == "function" and C_Item.IsItemDataCachedByID
	local needsStanding = {}
	for id, row in pairs(list or {}) do
		if type(row) == "table" then
			if row.buyFromMerchant == false then
				buyOff = buyOff + 1
			end
			-- A Keep of 0 orders nothing unless Extra is on (Restocker-Merchant.lua).
			if (row.amount or 0) <= 0 then
				keepNone = keepNone + 1
			end
			if row.buyExtra == true then
				extraOn = extraOn + 1
			end
			if IsCached and row.itemID and not IsCached(row.itemID) then
				notCached = notCached + 1
			end
			if not row.itemID then
				noID = noID + 1
			end
			if row.restockFromBank then
				takeOn = takeOn + 1
			end
			if row.stashToBank then
				storeOn = storeOn + 1
			end
			if row.upgrade == false then
				upgradeOff = upgradeOff + 1
			end
			if ns.CanUpgradeRestockItem and ns.CanUpgradeRestockItem(row.itemID or id) then
				onLadder = onLadder + 1
			end
			if not row.itemName or row.itemName == "" then
				unnamed = unnamed + 1
			end
			if (row.reaction or 0) > 0 then
				needsStanding[#needsStanding + 1] =
					string.format("%s needs %s", ItemText(row.itemID), tostring(ns.GetStandingLabel(row.reaction)))
			end
		end
	end
	table.sort(needsStanding)
	lines[#lines + 1] = string.format(
		"Rows with Buy off: %d // Keep 0: %d // Extra on: %d // without an item ID: %d // without a name yet: %d // Take from bank on: %d // Store in bank on: %d",
		buyOff,
		keepNone,
		extraOn,
		noID,
		unnamed,
		takeOn,
		storeOn
	)
	lines[#lines + 1] = string.format(
		"Rows on an upgrade ladder: %d // with Upgrade off: %d // needing a standing: %s",
		onLadder,
		upgradeOff,
		#needsStanding > 0 and table.concat(needsStanding, ", ") or "(none)"
	)
	-- A row still listed here after a level-up, a login or the switch going on is waiting on its target's item data.
	local due = RowsDueUpgrade(list, UnitLevel("player") or 1)
	lines[#lines + 1] = string.format(
		"Rows due an upgrade at level %d: %s",
		UnitLevel("player") or 0,
		#due > 0 and table.concat(due, ", ") or "(none)"
	)
	lines[#lines + 1] = string.format(
		"Waiting on item data: adds %d, rows %d, an upgrade %s, staples %s // rows not in the item cache: %s",
		CountKeys(ns.restockItemWait),
		CountKeys(ns.restockColdRows),
		YesNo(ns.HasPendingUpgrade and ns.HasPendingUpgrade()),
		YesNo(ns.HasPendingStarterAdds and ns.HasPendingStarterAdds()),
		IsCached and tostring(notCached) or "(no API)"
	)
	local heldAmmo = AmmoCheckLines(lines, list)

	--[[
	    Plain bags take anything; a specialty bag takes only its own kind
	    (Restocker-Purchase-Space.lua). The reagent bag is counted but never
	    bought into (Restocker-Bags.lua).
	]]
	lines[#lines + 1] = string.format(
		"Free bag slots: %d // bags the buy loop reads: %d // bags counted: %d // reagent bag: %s // list items in the bags without a link yet: %d",
		FreeBagSlots(),
		#(ns.restockPlayerBags or {}),
		#(ns.restockCountedBags or {}),
		tostring(ns.GetReagentBagID() or "(none)"),
		list and UnlinkedListSlots(ns.CARRIED_BAG_IDS, list) or 0
	)
	local bagLines = {}
	for bag = BACKPACK_CONTAINER, NUM_BAG_SLOTS do
		local slots, family = C_Container.GetContainerNumFreeSlots(bag)
		if C_Container.GetContainerNumSlots(bag) > 0 then
			bagLines[#bagLines + 1] = string.format("%d: %d free, type %s", bag, slots or 0, tostring(family))
		end
	end
	lines[#lines + 1] = "Bags: " .. table.concat(bagLines, " // ")
	--[[
	    A flag that disagrees with the game's window: a stale merchant flag
	    stops the bank run (Restocker-Bank-Visit.lua), and a flag never set
	    skips the closing reminder.
	]]
	lines[#lines + 1] = string.format(
		"Merchant open: %s (game's window shown: %s) // buying skipped (Shift held): %s // Bank open: %s (game's window shown: %s)",
		YesNo(ns.merchantIsOpen),
		YesNo(FrameShown("MerchantFrame")),
		YesNo(ns.merchantBuyingSkipped),
		YesNo(ns.bankIsOpen),
		YesNo(FrameShown("BankFrame"))
	)

	--[[
	    What the vendor itself decides (Restocker-Merchant.lua): a row needing a
	    better standing than this vendor's is skipped in silence, and a vendor
	    missing any reagent a craft needs sells none of them.
	]]
	if ns.merchantIsOpen then
		local reaction = UnitReaction("npc", "player") or UnitReaction("target", "player") or 0
		local plainReaction = ns.IsPlain(reaction)
		lines[#lines + 1] = string.format(
			"Vendor standing: %s (%s) // items it lists: %d",
			plainReaction and tostring(reaction) or "(secret)",
			plainReaction and tostring(ns.GetStandingLabel(reaction)) or "(secret)",
			GetMerchantNumItems() or 0
		)
	end
	local reagents, reagentOrder = {}, {}
	if ns.restockerLoaded and list then
		reagentOrder = ns.BuildCraftingPurchaseOrder()
		for reagentID, count in pairs(reagentOrder) do
			if count > 0 then
				reagents[#reagents + 1] = string.format("%s x%d", ItemText(reagentID), count)
			end
		end
		table.sort(reagents)
	end
	lines[#lines + 1] = string.format(
		"Reagents the list's crafts need now: %s",
		#reagents > 0 and table.concat(reagents, ", ") or "(none)"
	)

	--[[
	    Each slot of the open vendor that holds a list item or a needed
	    reagent, as the buy loop reads it: a slot sold out, not purchasable, or
	    costing more than gold is passed over, and the reagents sell all or
	    none.
	]]
	if ns.merchantIsOpen then
		local sold, stocked = {}, {}
		for index = 1, GetMerchantNumItems() or 0 do
			local itemID = ns.GetMerchantItemID(index)
				or tonumber((GetMerchantItemLink(index) or ""):match("item:(%d+)"))
			if itemID and ((list and list[itemID]) or (reagentOrder[itemID] or 0) > 0) then
				local _, _, _, _, available, purchasable, _, extendedCost = ns.GetMerchantItemInfo(index)
				sold[#sold + 1] = string.format(
					"%s (stock %s, purchasable %s, extra cost %s)",
					ItemText(itemID),
					tostring(available),
					YesNo(purchasable),
					YesNo(extendedCost)
				)
				if purchasable and not extendedCost and available ~= 0 then
					stocked[itemID] = true
				end
			end
		end
		table.sort(sold)
		lines[#lines + 1] = string.format(
			"List items and reagents this vendor sells: %s",
			#sold > 0 and table.concat(sold, ", ") or "(none)"
		)
		local missingReagents = 0
		for reagentID, count in pairs(reagentOrder) do
			if count > 0 and not stocked[reagentID] then
				missingReagents = missingReagents + 1
			end
		end
		lines[#lines + 1] = string.format(
			"Vendor stocks every needed reagent: %s",
			#reagents == 0 and "(none needed)" or YesNo(missingReagents == 0)
		)
		--[[
		    A substitution offers only a food on a food ladder that this vendor
		    sells for gold and you can eat at your level, and only for a list food
		    of the same rank that it doesn't sell (Restocker-Substitute-Food.lua).
		    A rank here that no short food has is weaker or stronger food, never
		    offered.
		]]
		local level = UnitLevel("player") or 1
		local goldStock = {}
		for index = 1, GetMerchantNumItems() or 0 do
			local _, _, _, _, available, purchasable, _, extendedCost = ns.GetMerchantItemInfo(index)
			local itemID = ns.MerchantSlotItemID(index)
			if itemID and purchasable and not extendedCost and available ~= 0 then
				goldStock[itemID] = true
			end
		end
		local ladderFoods = {}
		for itemID, tier in pairs(PlainLadderFoods()) do
			if goldStock[itemID] then
				ladderFoods[#ladderFoods + 1] = string.format(
					"%s rank %s from level %d%s",
					ItemText(itemID),
					tostring(tier[3]),
					tier[1],
					tier[1] > level and " (too high)" or ""
				)
			end
		end
		table.sort(ladderFoods)
		lines[#lines + 1] = string.format(
			"Ladder foods this vendor sells for gold: %s // sells ammo for gold (the Ammo Check asks only then): %s",
			#ladderFoods > 0 and table.concat(ladderFoods, ", ") or "(none)",
			YesNo(SellsAmmo(goldStock))
		)
	end

	--[[
	    What the bank visit reads, while the bank is open (Restocker-Bags.lua):
	    the containers this client names now, and how many the run loaded for
	    itself. Forever's tab list can still be empty when the bank opens, so
	    a run holding none asks for them again at every step.
	]]
	if ns.bankIsOpen and list then
		local bankBags = ns.BankBagIDs()
		lines[#lines + 1] = string.format(
			"Bank containers: %s via %s // loaded for the run: %d // bank has a free plain slot: %s // a list item is locked: %s",
			table.concat(bankBags, ","),
			ns.FetchPurchasedBankTabIDs() and "C_Bank tabs" or "BANK_CONTAINER and bank bags",
			#ns.GetRestockBankBags(),
			YesNo(ns.BankHasRestockSpace()),
			YesNo(ns.IsRestockItemLocked(list))
		)
		lines[#lines + 1] =
			string.format("List items in the bank without a link yet: %d", UnlinkedListSlots(bankBags, list))
		--[[
		    The work a run finds, read with its own container scans
		    (RestockState:RemainingWork in Restocker-Bank-State.lua): a Take row
		    pulls only while the bags hold less than Keep and the bank holds
		    some, and a Store row stores only above Keep. Ammo the Ammo Check
		    holds back is never taken.
		]]
		local function OnList(itemID)
			return list[itemID] ~= nil
		end
		local inBags = ns.GetRestockItemsInBags(OnList).summary
		local inBank = ns.GetRestockItemsInBank(OnList).summary
		local canTake, canStore = 0, 0
		for itemID, row in pairs(list) do
			if type(row) == "table" then
				local wanted, bagCount = row.amount or 0, inBags[itemID] or 0
				if row.restockFromBank and not heldAmmo[itemID] and wanted > bagCount and (inBank[itemID] or 0) > 0 then
					canTake = canTake + 1
				end
				if row.stashToBank and bagCount > wanted then
					canStore = canStore + 1
				end
			end
		end
		-- A run waits out an item on the cursor that is not on the list (RestockState:ClearCursorForScan).
		local cursorType, cursorID = GetCursorInfo()
		lines[#lines + 1] = string.format(
			"Take rows the bank can fill now: %d // Store rows above Keep now: %d // on the cursor: %s",
			canTake,
			canStore,
			CursorHasItem() and string.format("%s %s", tostring(cursorType), tostring(cursorID)) or "(nothing)"
		)
	end
	--[[
	    Take at the guild bank (Restocker-Guild-Bank.lua), on a client that has
	    one: Shift held as it opens skips the visit, a run stops once
	    RESTOCK_MAX_STUCK_STEPS steps pass with the shortfall unchanged, and
	    only a tab this character can see and still withdraw from today is read.
	]]
	local guildRun = ns.RestockGuildBankRun and ns.RestockGuildBankRun()
	lines[#lines + 1] = string.format(
		"Guild bank on this client: %s // open: %s (game's window shown: %s) // run going: %s",
		YesNo(ns.HAS_GUILD_BANK),
		YesNo(ns.guildBankIsOpen),
		YesNo(FrameShown("GuildBankFrame")),
		guildRun
				and string.format(
					"yes, %.1fs, stuck steps %d of %s, shortfall %s",
					GetTime() - guildRun.startedAt,
					guildRun.stuckSteps,
					tostring(ns.RESTOCK_MAX_STUCK_STEPS),
					tostring(guildRun.lastShortfall)
				)
			or "no"
	)
	if ns.HAS_GUILD_BANK and ns.guildBankIsOpen then
		local tabs, withdrawable = {}, {}
		for tab = 1, GetNumGuildBankTabs() do
			local _, _, isViewable, _, numWithdrawals, remainingWithdrawals = GetGuildBankTabInfo(tab)
			tabs[#tabs + 1] = string.format(
				"%d: viewable %s, withdrawals %s, left %s",
				tab,
				YesNo(isViewable),
				tostring(numWithdrawals),
				tostring(remainingWithdrawals)
			)
			if isViewable and numWithdrawals ~= 0 and (remainingWithdrawals == nil or remainingWithdrawals ~= 0) then
				withdrawable[#withdrawable + 1] = tab
			end
		end
		lines[#lines + 1] = "Guild bank tabs: " .. (#tabs > 0 and table.concat(tabs, " // ") or "(none)")
		local inGuildBank = {}
		for _, tab in ipairs(withdrawable) do
			for slot = 1, MAX_GUILDBANK_SLOTS_PER_TAB or 98 do
				local link = GetGuildBankItemLink(tab, slot)
				local itemID = link and C_Item.GetItemInfoInstant(link)
				if itemID then
					local _, count = GetGuildBankItemInfo(tab, slot)
					inGuildBank[itemID] = (inGuildBank[itemID] or 0) + (count or 0)
				end
			end
		end
		local canTake = {}
		for itemID, row in pairs(list or {}) do
			if type(row) == "table" and row.restockFromBank and not heldAmmo[itemID] then
				local short = (row.amount or 0) - (C_Item.GetItemCount(itemID, false, false) or 0)
				if short > 0 and (inGuildBank[itemID] or 0) > 0 then
					canTake[#canTake + 1] =
						string.format("%s short %d, guild bank %d", ItemText(itemID), short, inGuildBank[itemID])
				end
			end
		end
		table.sort(canTake)
		lines[#lines + 1] = string.format(
			"Take rows the guild bank can fill now: %s",
			#canTake > 0 and table.concat(canTake, ", ") or "(none)"
		)
	end
	-- A bank run makes one move per step, every three round trips of the slower connection and never under 0.14s (Restocker-Bank-Visit.lua).
	local _, _, latencyHome, latencyWorld = GetNetStats()
	lines[#lines + 1] = string.format(
		"Bank trace in the Event Log: %s // latency home %s ms, world %s ms // a bank step every %.2fs",
		OnOff(ns.diagnostics and ns.diagnostics.logging),
		tostring(latencyHome),
		tostring(latencyWorld),
		math.max(0.140, math.max(latencyHome or 0, latencyWorld or 0) * 3 / 1000)
	)

	lines[#lines + 1] = string.format(
		"Town reminder: chat %s, sound %s, %s // in town: %s, resting: %s, on a flight: %s",
		OnOff(settings.restockReminderChat),
		OnOff(settings.restockReminderSound),
		tostring(settings.restockReminderMode),
		ns.IsRestockerInTown and YesNo(ns.IsRestockerInTown()) or "?",
		YesNo(IsResting()),
		YesNo(UnitOnTaxi("player"))
	)
	-- What the town check matches against (Restocker-Town-Reminder.lua): a city by the zone, a town by the subzone or the minimap's area.
	lines[#lines + 1] = string.format(
		"Town check: zone %q, subzone %q, minimap area %q // listed areas: %d cities, %d in towns",
		tostring(GetZoneText()),
		tostring(GetSubZoneText()),
		tostring(GetMinimapZoneText()),
		CountKeys(ns.RESTOCK_CITY_AREAS),
		CountKeys(ns.RESTOCK_TOWN_AREAS)
	)
	-- With no listed area named on this client, the check falls back to resting (Restocker-Town-Reminder.lua).
	lines[#lines + 1] = string.format(
		"Listed areas this client names: %d of %d cities, %d of %d in towns // falls back to resting: %s",
		NamedAreas(ns.RESTOCK_CITY_AREAS),
		CountKeys(ns.RESTOCK_CITY_AREAS),
		NamedAreas(ns.RESTOCK_TOWN_AREAS),
		CountKeys(ns.RESTOCK_TOWN_AREAS),
		YesNo(NamedAreas(ns.RESTOCK_CITY_AREAS) + NamedAreas(ns.RESTOCK_TOWN_AREAS) == 0)
	)
	-- A file added to the TOC loads only after a restart, not a /reload.
	local handlers = ns.restockerEventHandlers or {}
	lines[#lines + 1] = string.format(
		"Town reminder file loaded: %s, town list loaded: %s // handlers for walking in: %s, landing: %s, loading screens: %s",
		YesNo(ns.OnRestockerArrival),
		YesNo(ns.RESTOCK_TOWN_AREAS),
		YesNo(handlers.ZONE_CHANGED),
		YesNo(handlers.PLAYER_CONTROL_GAINED),
		YesNo(handlers.PLAYER_ENTERING_WORLD)
	)
	-- The reminder sound plays on the Master channel (Restocker-Town-Reminder.lua).
	lines[#lines + 1] = string.format(
		"Sound CVars: Sound_EnableAllSound %s, Sound_MasterVolume %s, Sound_EnableSoundWhenGameIsInBG %s // alert sound file set: %s",
		tostring(GetCVar("Sound_EnableAllSound")),
		tostring(GetCVar("Sound_MasterVolume")),
		tostring(GetCVar("Sound_EnableSoundWhenGameIsInBG")),
		YesNo(ns.RESTOCK_ALERT_SOUND)
	)
	lines[#lines + 1] = string.format(
		"Merchant reminder: %s, %s // auto-open at merchant: %s // substitution prompt: %s, under %s // auto-buy substitutions: %s // asked this visit: %s",
		OnOff(settings.merchantReminder),
		tostring(settings.merchantReminderMode),
		OnOff(settings.autoOpenAtMerchant),
		OnOff(settings.offerSubstituteFood),
		tostring(settings.substituteFoodThreshold),
		OnOff(settings.autoBuySubstituteFood),
		ns.SubstituteFoodAskedThisVisit and YesNo(ns.SubstituteFoodAskedThisVisit()) or "?"
	)
	lines[#lines + 1] = string.format(
		"Bank reminder: %s, %s // auto-open at bank: %s",
		OnOff(settings.bankReminder),
		tostring(settings.bankReminderMode),
		OnOff(settings.autoOpenAtBank)
	)
	lines[#lines + 1] = string.format("Reminders call a row low under: %s%%", tostring(settings.restockLowThreshold))
	-- With both counts 0 no reminder prints.
	local shortRows = ShortRows(list)
	lines[#lines + 1] = "Short foods a substitute could cover: " .. FoodStandIns(shortRows, list)
	local out, low = ns.SplitRestockShortfall(shortRows, settings.restockLowThreshold)
	lines[#lines + 1] = string.format(
		"A reminder now would name: %d out, %d low // short but at or above the low line, never named: %d",
		#out,
		#low,
		#shortRows - #out - #low
	)
	lines[#lines + 1] = string.format(
		"Window open: %s // opened by a visit: %s // level: %d",
		YesNo(ns.restockWindow and ns.restockWindow:IsShown()),
		YesNo(ns.restockWindowOpenedByVisit),
		UnitLevel("player") or 0
	)
	-- A filter or a picked group can hide every row (Restocker-Window-Filter.lua, Restocker-Window-Categories.lua).
	lines[#lines + 1] = string.format(
		"Filter: %q // group: %s // rows shown: %d",
		tostring(ns.restockListFilter or ""),
		tostring(ns.restockSelectedGroup),
		ns.GetRestockShownItems and #ns.GetRestockShownItems() or 0
	)
	local position = settings.framePosition
	if type(position) == "table" then
		lines[#lines + 1] = string.format(
			"Window saved at: %s %s %s,%s size %sx%s",
			tostring(position.point),
			tostring(position.relativePoint),
			tostring(position.xOffset),
			tostring(position.yOffset),
			tostring(position.width),
			tostring(position.height)
		)
	end
	if ns.restockerLoaded and settings.currentList then
		local users = ns.GetRestockListUsers(settings.currentList)
		local names = {}
		for _, user in ipairs(users or {}) do
			names[#names + 1] = type(user) == "table" and tostring(user.name or user.key) or tostring(user)
		end
		lines[#lines + 1] = "Characters on this list: " .. (#names > 0 and table.concat(names, ", ") or "(none)")
	end

	--[[
	    The staples offer opens once, on a fresh login (never a /reload), only
	    when every gate below passes (Restocker-Starter-List.lua): the
	    Restocker on and started, level 6 or above, a
	    list that exists and is empty, a staple offered for the class, and out
	    of combat.
	]]
	local classToken = select(2, UnitClass("player"))
	local offered, preTicked = 0, 0
	if ns.restockerLoaded then
		for _, category in ipairs(ns.GetStarterCategories()) do
			if ns.IsStarterCategoryForClass(category) and ns.IsStarterCategoryAvailable(category) then
				offered = offered + 1
				local defaultFor = category.defaultFor
				if defaultFor == "all" or (type(defaultFor) == "table" and defaultFor[classToken]) then
					preTicked = preTicked + 1
				end
			end
		end
	end
	lines[#lines + 1] = string.format(
		"Staples offer: level %d (needs 6) // list exists %s, empty %s // class %s, staples offered %d // in combat %s",
		UnitLevel("player") or 0,
		YesNo(list),
		YesNo(ns.restockerLoaded and ns.IsRestockListEmpty()),
		tostring(classToken),
		offered,
		YesNo(InCombatLockdown())
	)
	-- A staple whose ladder this client's folder lacks is dropped at load (Restocker-Starter-List.lua).
	lines[#lines + 1] = string.format(
		"Staples on this client: %d of %d // pre-ticked for this class: %d",
		#ns.GetStarterCategories(),
		#(ns.STARTER_LIST_CATEGORIES or {}),
		preTicked
	)
	lines[#lines + 1] = string.format(
		"Staples window: built this session %s // open now %s",
		YesNo(_G.GoodToGoStaplesFrame),
		YesNo(FrameShown("GoodToGoStaplesFrame"))
	)

	-- /restock profile use, delete and copy do nothing for a name not saved here.
	local listNames = {}
	for name in pairs(lists) do
		listNames[#listNames + 1] = tostring(name)
	end
	table.sort(listNames)
	lines[#lines + 1] = "List names: " .. (#listNames > 0 and table.concat(listNames, ", ") or "(none)")
	-- Another add-on registering /restock can take the command over (Options/Options.lua).
	local claimants = {}
	for key, value in pairs(_G) do
		if
			type(key) == "string"
			and string.sub(key, 1, 6) == "SLASH_"
			and key ~= "SLASH_GOODTOGORESTOCK1"
			and type(value) == "string"
			and string.lower(value) == "/restock"
		then
			claimants[#claimants + 1] = key
		end
	end
	table.sort(claimants)
	--[[
	    The chat box runs whichever handler its command cache holds for
	    /RESTOCK, filled the first time a slash command is typed.
	]]
	local slashCache = _G.hash_SlashCmdList
	local cached = type(slashCache) == "table" and slashCache["/RESTOCK"] or nil
	lines[#lines + 1] = string.format(
		"/restock registered: %s // other add-ons claiming /restock: %s // the chat box runs ours: %s",
		YesNo(_G.SLASH_GOODTOGORESTOCK1 == "/restock" and type(SlashCmdList.GOODTOGORESTOCK) == "function"),
		#claimants > 0 and table.concat(claimants, ", ") or "(none)",
		cached == nil and "(not cached yet)" or YesNo(cached == SlashCmdList.GOODTOGORESTOCK)
	)

	local short = {}
	for _, entry in ipairs(shortRows) do
		if entry.buys then
			short[#short + 1] = string.format(
				"%s %d/%d%s",
				ItemText(entry.itemID),
				entry.have,
				entry.wanted,
				heldAmmo[entry.itemID] and " HELD by the Ammo Check" or ""
			)
		end
	end
	lines[#lines + 1] =
		string.format("Short now (a merchant would buy): %s", #short > 0 and table.concat(short, ", ") or "(nothing)")

	local inventory = global.inventory or {}
	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Inventory Report --"
	lines[#lines + 1] = string.format(
		"Inventory Report switch: %s // feature loaded: %s",
		OnOff(global.inventoryReport),
		YesNo(ns.InitializeInventoryReport)
	)
	--[[
	    The route ns.AddItemTooltipPostCall picks (Features/Utilities.lua), the
	    same test it makes. The hooks go on a few seconds after login, and only
	    the game's own tooltip and the chat-link tooltip get the counts.
	]]
	lines[#lines + 1] = string.format(
		"Tooltip route: %s (GameTooltip and ItemRefTooltip only) // GameTooltip forbidden now: %s",
		(TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType)
				and "TooltipDataProcessor post-call"
			or "OnTooltipSetItem",
		YesNo(type(GameTooltip.IsForbidden) == "function" and GameTooltip:IsForbidden())
	)
	lines[#lines + 1] = string.format(
		"Record bound this session: %s // bank items held this session: %d // mail items held this session: %d",
		YesNo(ns.GetInventoryRecord and ns.GetInventoryRecord()),
		CountKeys(ns.GetInventoryBankCounts and ns.GetInventoryBankCounts() or nil),
		CountKeys(ns.GetInventoryMailCounts and ns.GetInventoryMailCounts() or nil)
	)
	-- The block the hook would add for the first item in the bags, through its own builder: nil adds nothing.
	local sampleID
	for bag = BACKPACK_CONTAINER, NUM_BAG_SLOTS do
		for slot = 1, C_Container.GetContainerNumSlots(bag) do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID then
				sampleID = info.itemID
				break
			end
		end
		if sampleID then
			break
		end
	end
	local sampleLines = sampleID and ns.GetInventoryReportLines and ns.GetInventoryReportLines(sampleID)
	lines[#lines + 1] = string.format(
		"Tooltip block for %s: %s",
		ItemText(sampleID),
		sampleLines and string.format("%d lines", #sampleLines) or "none"
	)
	--[[
	    Only characters on this realm are listed, and a bank never opened yet
	    shows "?" and adds 0 (Inventory-Report-Recording.lua).
	]]
	local realm = GetRealmName()
	local onRealm = 0
	for _, entry in pairs(inventory) do
		if entry.realm == realm and entry.name then
			onRealm = onRealm + 1
		end
	end
	local own = inventory[characterKey]
	lines[#lines + 1] = string.format(
		"This character recorded: %s (%s) // bags saved: %s // bank saved by an earlier session: %s // mail saved: %s",
		YesNo(own),
		characterKey,
		YesNo(own and own.bags),
		YesNo(own and own.bank),
		own and ns.UnpackInventoryCounts and RecordedMailText(own) or "no"
	)
	lines[#lines + 1] = string.format("Characters recorded: %d // on this realm: %d", CountKeys(inventory), onRealm)
	-- What each of the others on this realm can add to a tooltip, as saved: a bank or mailbox never seen has nothing to add.
	if ns.UnpackInventoryCounts then
		local others = {}
		for key, entry in pairs(inventory) do
			if key ~= characterKey and entry.realm == realm and entry.name then
				others[#others + 1] = string.format(
					"  %s: bags %s, bank %s, mail %s",
					tostring(key),
					RecordedText(entry.bags),
					RecordedText(entry.bank),
					RecordedMailText(entry)
				)
			end
		end
		table.sort(others)
		for _, line in ipairs(others) do
			lines[#lines + 1] = line
		end
	end
	--[[
	    Login drops another record holding this GUID (a rename) and clears this
	    record's bags and bank when it held another GUID (a deleted namesake);
	    a secret GUID skips both (Inventory-Report-Recording.lua).
	]]
	local guid = UnitGUID("player")
	local guidReadable = guid ~= nil and ns.IsPlain(guid)
	local sharing = 0
	if guidReadable then
		for key, entry in pairs(inventory) do
			if key ~= characterKey and type(entry) == "table" and entry.guid == guid then
				sharing = sharing + 1
			end
		end
	end
	lines[#lines + 1] = string.format(
		"GUID readable: %s // this record's GUID matches: %s // other records with this GUID: %d",
		YesNo(guidReadable),
		(not guidReadable or not (own and own.guid)) and "(not compared)" or YesNo(own.guid == guid),
		sharing
	)

	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Account --"
	lines[#lines + 1] = string.format(
		"Welcome message: %s // Macro names on buttons: %s // Readiness Report: %s",
		OnOff(global.showWelcome),
		OnOff(global.showMacroNames),
		OnOff(global.readinessReportEnabled)
	)
	return (table.concat(lines, "\n"):gsub("|", "||"))
end
