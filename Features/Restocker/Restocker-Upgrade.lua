local _, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Consumable Upgrades
--------------------------------------------------------------------------------

--[[
    Keeps staple consumables on the Restock List current with the player's
    level, walking the ladders in Data/{Game}/Consumable-Upgrade-Paths-{Game}.lua.

    Only ever forward. An item ABOVE the player's level is left alone -- someone
    who stocked Morning Glory Dew at 30 meant to, and gets moved on only once
    they outgrow it -- so the rule is "a strictly later tier", never "the tier
    matching my level".
]]

--[[
    A tier's third field is its rank, and the higher rank is the better tier;
    row order carries no meaning. Each chain is sorted by rank once here, so
    every other walker of chain.tiers sees them lowest to highest.
]]
local function ByRank(a, b)
	return a[3] < b[3]
end

-- [itemID] = { chain = <chain>, rank = <the tier's rank> }
local UPGRADE_INDEX = {}
for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
	table.sort(chain.tiers, ByRank)
	for _, tier in ipairs(chain.tiers) do
		UPGRADE_INDEX[tier[2]] = { chain = chain, rank = tier[3] }
	end
end

--[[
    Is this item on a ladder with somewhere to go? Everything else shows a
    disabled Upgrade cell: an item on no ladder, and an item on a ladder of one
    tier (the Hearthstone, Arcane Powder, the mage runes), which the Starter List
    offers but which has no later tier to move to. A live tick there would be a
    switch that can never do anything.
]]
function ns.CanUpgradeRestockItem(itemID)
	local entry = itemID ~= nil and UPGRADE_INDEX[itemID]
	return (entry and #entry.chain.tiers > 1) or false
end

--[[
    The best tier this character can reach right now: the highest-ranked tier at
    or below the level. Rank, not level, settles tiers that share a level (the
    Wrath folder's level-65 food and water), so the Northrend item wins there.
]]
local function BestTier(chain, level)
	local best
	for _, tier in ipairs(chain.tiers) do
		if tier[1] <= level and (best == nil or tier[3] > best[3]) then
			best = tier
		end
	end
	return best
end

--[[
    The item a ladder yields for this character right now: the furthest tier at
    or below the level, on this client. The Starter List popup (Restocker-Starter-List.lua)
    adds through this, so a ticked staple starts on the same tier the upgrader
    would otherwise move it to.
]]
function ns.BestChainItemID(chain, level)
	local tier = BestTier(chain, level)
	return tier and tier[2]
end

--------------------------------------------------------------------------------
-- Any Kind Rows
--------------------------------------------------------------------------------

--[[
    A row with anyKind set is "Food" rather than one item: it keeps its Keep of
    whatever kind of food is best for the level, and buys
    whichever of those the merchant in front of you sells. Vendors carry
    different kinds -- bread at one, cheese or meat at the next -- and the Food
    macro already eats whichever kind is in the bags, so the kind is not the
    player's concern; the tier is.

    The row is still keyed by a real item, the tier its own ladder is on, so
    everything that reads a row by its item ID (the bank, the guild bank, the
    tidy, the filter, the categories) keeps working; Upgrade moves it along its
    ladder as it does any row. Only the count, the merchant's choice of item and
    the row's name read the flag.

    The kinds are the ladders' own: every chain whose kind is "food" counts for
    a Food row. Drink has no such row: every flavor has one water ladder, and
    innkeepers sell all of it, so a plain water row with Upgrade already buys
    at any of them.
]]
local ANY_KINDS = { food = true }

-- The ladder kind ("food") an item can stand for, or nil when it can't stand for a kind.
function ns.RestockAnyKindOf(itemID)
	local entry = itemID ~= nil and UPGRADE_INDEX[itemID]
	local kind = entry and entry.chain.kind
	return ANY_KINDS[kind] and kind or nil
end

--[[
    A hunter's Food row feeds the pet as well: Feed Pet feeds whatever the pet's
    diet allows from the same bags, which is why Staples ticks Meat for hunters.
    So for a hunter with a pet, a Food row stands only for the kinds the pet
    eats, counted and bought alike; otherwise it could fill up on bread a cat
    won't touch, and count that bread toward its Keep.

    The diet comes from the stable's current-pet slot, which answers while the
    pet is dismissed. On WoW Forever that is slot 1 (Blizzard_StableUI/Camelot,
    CURRENT_PET_SLOT; stabled pets are 2 on), checked in game with the pet out,
    dismissed, and after taming a second pet. Elsewhere, or when the stable
    says nothing, the summoned pet's own diet; with neither, no filter.
    Nothing is remembered, so a pet swapped at the stable master is followed
    at once.
]]
local STABLE_CURRENT_PET_SLOT = (ns.FLAVOR == "Camelot") and 1 or nil

-- Diet IDs as ns.PET_DIET_MAP numbers them, in the order a diet is named, and their names.
local DIET_ORDER = { 1, 2, 3, 4, 5, 6 }
local DIET_LABELS = { "DIET_MEAT", "DIET_FISH", "DIET_BREAD", "DIET_CHEESE", "DIET_FRUIT", "DIET_FUNGUS" }

local function PetDietNames()
	if STABLE_CURRENT_PET_SLOT and C_StableInfo and C_StableInfo.GetStablePetFoodTypes then
		local ok, names = pcall(C_StableInfo.GetStablePetFoodTypes, STABLE_CURRENT_PET_SLOT)
		if ok and type(names) == "table" and #names > 0 then
			return names
		end
	end
	if ns.GetPetFoodTypes and UnitExists("pet") then
		local ok, names = pcall(ns.GetPetFoodTypes)
		if ok and type(names) == "table" then
			return names
		end
	end
	return nil
end

-- The diets a hunter's pet eats, [dietID] = true, or nil for any other class or a hunter with no pet.
function ns.RestockPetDiets()
	local _, classToken = UnitClass("player")
	if classToken ~= "HUNTER" or not ns.PET_DIET_MAP then
		return nil
	end
	local diets
	for _, name in ipairs(PetDietNames() or {}) do
		local dietID = type(name) == "string" and not (issecretvalue and issecretvalue(name)) and ns.PET_DIET_MAP[name]
		if dietID then
			diets = diets or {}
			diets[dietID] = true
		end
	end
	return diets
end

-- The pet's diet as the add-on names it ("Meat, Fish"), or nil when there is no filter.
function ns.RestockPetDietText()
	local diets = ns.RestockPetDiets()
	if not diets then
		return nil
	end
	local names = {}
	for index, dietID in ipairs(DIET_ORDER) do
		if diets[dietID] then
			names[#names + 1] = L[DIET_LABELS[index]]
		end
	end
	return table.concat(names, ", ")
end

-- Every ladder of a kind, in data order.
local function KindChains(kind)
	local chains = {}
	for _, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS) do
		if chain.kind == kind then
			chains[#chains + 1] = chain
		end
	end
	return chains
end

--[[
    The ladders an anyKind row may use, and whether a pet's diet narrowed them:
    every ladder of the kind, or for a hunter's pet the ones it eats. A diet
    that matches no ladder (it never should) narrows nothing rather than leave
    the row with no food at all.
]]
local function AnyKindChains(kind)
	local all = KindChains(kind)
	local diets = kind == "food" and ns.RestockPetDiets()
	if not diets then
		return all, false
	end
	local eaten = {}
	for _, chain in ipairs(all) do
		if diets[chain.diet] then
			eaten[#eaten + 1] = chain
		end
	end
	if #eaten == 0 then
		return all, false
	end
	return eaten, true
end

--[[
    The items an anyKind row counts and may buy, as a set: the best tier for the
    level of every ladder it may use (above), plus the row's own item, which can
    sit a tier behind until the upgrade catch-up reaches it, or ahead when the
    player stocked above their level on purpose -- unless a pet's diet leaves
    the own item's ladder out. Lower tiers left over from earlier levels don't
    count: "food of my level" is the point of the row, and the Upgrade column
    already treats a tier behind as one to move on from.
]]
function ns.RestockAnyKindItemIDs(item, level)
	local ids = {}
	local kind = ns.RestockAnyKindOf(item.itemID)
	if not kind then
		return ids
	end
	level = level or UnitLevel("player") or 1
	local chains, narrowed = AnyKindChains(kind)
	local ownChain = UPGRADE_INDEX[item.itemID].chain
	if not narrowed then
		ids[item.itemID] = true
	end
	for _, chain in ipairs(chains) do
		local itemID = ns.BestChainItemID(chain, level)
		if itemID then
			ids[itemID] = true
		end
		if chain == ownChain then
			ids[item.itemID] = true
		end
	end
	return ids
end

--[[
    The item a new anyKind row is keyed by: the best tier for the level of the
    first ladder it may use -- a hunter's pet's diet first, then any -- whose
    item isn't a row already, so a plain row of the same item keeps its own
    place. Nil when every ladder's item is a row already.
]]
function ns.RestockAnyKindKeyItemID(list, kind, level)
	level = level or UnitLevel("player") or 1
	for _, chains in ipairs({ (AnyKindChains(kind)), KindChains(kind) }) do
		for _, chain in ipairs(chains) do
			local itemID = ns.BestChainItemID(chain, level)
			if itemID and list[itemID] == nil then
				return itemID
			end
		end
	end
	return nil
end

local ANY_KIND_LABEL = { food = "RESTOCKER_ANY_FOOD" }
local ANY_KIND_TOOLTIP = { food = "RESTOCKER_ANY_FOOD_TOOLTIP" }

-- The name an anyKind row goes by in the window, the filter and the reminders, or nil for any other row.
function ns.RestockAnyKindLabel(item)
	local kind = item.anyKind and ns.RestockAnyKindOf(item.itemID)
	return kind and L[ANY_KIND_LABEL[kind]] or nil
end

--[[
    The row's hover text, in place of its item's tooltip: the item is only where
    the row starts. A hunter's Food row adds, as a second line, the kinds its
    pet holds it to.
]]
function ns.RestockAnyKindTooltip(item)
	local kind = item.anyKind and ns.RestockAnyKindOf(item.itemID)
	if not kind then
		return nil
	end
	local dietText = kind == "food" and ns.RestockPetDietText()
	local petLine = dietText and string.format(L["RESTOCKER_ANY_FOOD_PET_NOTE"], UnitClass("player"), dietText)
	return L[ANY_KIND_TOOLTIP[kind]], petLine or nil
end

--[[
    How many of a row the bags hold: its item alone, or for an anyKind row every
    item it stands for. Bags only (C_Item.GetItemCount(id, false, false)), as every
    Restocker count is, so the merchant, the shortfall and the Keep mark agree.

    An anyKind row counts what is left of each item after another row of that
    item has its Keep: with "Soft Banana Bread x20" and "Food x40" on the list,
    30 bread is 20 for the bread row and 10 toward Food, so the list asks for 60
    in all. The same rule the reagent order uses for a reagent the list also
    keeps (Keep plus crafts, Restocker-Crafting-Reagents.lua).

    list is the Restock List the row is on, the current one when nil.
]]
function ns.CountRestockRowInBags(item, level, list)
	if not (item.anyKind and ns.RestockAnyKindOf(item.itemID)) then
		return C_Item.GetItemCount(item.itemID, false, false) or 0
	end
	if not list then
		local settings = ns.restockSettings
		list = settings and settings.lists and settings.lists[settings.currentList]
	end
	local count = 0
	for itemID in pairs(ns.RestockAnyKindItemIDs(item, level)) do
		local have = C_Item.GetItemCount(itemID, false, false) or 0
		local other = list and list[itemID]
		if type(other) == "table" and other ~= item and not other.anyKind then
			have = math.max(0, have - (other.amount or 0))
		end
		count = count + have
	end
	return count
end

--[[
    Move one list entry onto a later tier, keeping everything the player set on
    it -- amount, the three toggles, required reputation, and the Upgrade flag
    itself. Lists are keyed by itemID, so this is a delete plus an insert.

    When the target tier is ALREADY on the list the two entries merge: the
    amounts add up and the old row goes. Anything else would either drop what
    the player asked for or leave two rows for the same shopping trip.
]]
local function MoveToTier(list, fromID, toID)
	local item = list[fromID]
	local existing = list[toID]

	if existing then
		existing.amount = (existing.amount or 0) + (item.amount or 0)
	else
		local info = ns.GetItemData(toID)
		item.itemID = toID
		item.itemName = info and info.itemName or ""
		list[toID] = item
	end

	list[fromID] = nil
end

--[[
    True when an upgrade was deferred because the client had not resolved the
    target item yet. C_Item.GetItemInfo asks the server on a miss, so the retry rides
    on GET_ITEM_INFO_RECEIVED (Restocker-List.lua) rather than a timer.
]]
local pendingUpgrade = false

-- Upgrade targets the server said it has no item for; never waited on again this session.
local failedTargets = {}

function ns.DropFailedUpgradeTarget(itemID)
	failedTargets[itemID] = true
end

--[[
    An upgrade's prints: the headline, then a line per swap, each
    { fromLink, fromAmount, toLink, toAmount }.
]]
local function BuildRestockUpgradeLines(swaps)
	local lines = { L["RESTOCKER_UPGRADED"] }
	for _, swap in ipairs(swaps) do
		lines[#lines + 1] =
			string.format(L["RESTOCKER_UPGRADED_ITEM"], swap.fromLink, swap.fromAmount, swap.toLink, swap.toAmount)
	end
	return lines
end

--[[
    Bring every eligible entry on the current Restock List up to date.
    Safe to call repeatedly: it is a no-op once nothing is behind.

    PLAYER_LEVEL_UP passes its new level straight through, because
    UnitLevel("player") still reads the OLD level while that event is being
    handled -- the unit field updates a moment later -- and planning against
    it would miss any tier that opens at the new level. Callers that run clear
    of the ding -- the deferred retry, the login catch-up -- pass nothing and
    read the level themselves.
]]
function ns.UpgradeRestockList(newLevel)
	local settings = ns.restockSettings
	local list = settings and settings.lists and settings.lists[settings.currentList]
	if not list then
		return
	end

	local level = newLevel or UnitLevel("player") or 1
	pendingUpgrade = false

	--[[
	    Collected before anything moves: MoveToTier both inserts and deletes
	    keys, and mutating a table while pairs() walks it is undefined.
	]]
	local planned = {}
	for itemID, item in pairs(list) do
		-- nil means on, matching how buyFromMerchant reads its default; an anyKind row always follows the level
		if item.upgrade ~= false or item.anyKind then
			local entry = UPGRADE_INDEX[itemID]
			if entry then
				local best = BestTier(entry.chain, level)
				if best and best[3] > entry.rank then
					local targetID = best[2]
					--[[
					    A Food row and a plain row of the same item stay two rows: the
					    merge in MoveToTier keeps the target's flags, so it would turn
					    one into the other. The row waits a tier behind instead, which
					    an anyKind row's count already covers.
					]]
					local target = list[targetID]
					if target and (target.anyKind == true) ~= (item.anyKind == true) then
						targetID = nil
					end
					if targetID and ns.GetItemData(targetID) then
						planned[#planned + 1] = { from = itemID, to = targetID }
					elseif targetID and not failedTargets[targetID] and C_Item.DoesItemExistByID(targetID) then
						--[[
						    Target not cached. Skipping now and retrying on
						    GET_ITEM_INFO_RECEIVED keeps a half-named row out of
						    the list entirely -- the alternative is writing the
						    old item's name against the new item's ID. A target
						    this client has no item for is never waited on.
						]]
						pendingUpgrade = true
						ns.SyncRestockItemInfoSubscription()
					end
				end
			end
		end
	end

	if #planned == 0 then
		return
	end

	--[[
	    Headline first, then one line per swap naming both tiers and their
	    amounts. Naming what changed beats counting it: the add-on just rewrote
	    a shopping list, and "2 items upgraded" does not say which two. The
	    headline makes the Restock List the subject, so there is no item plural
	    to agree with and one string covers any number of swaps.

	    The outgoing amount is read BEFORE MoveToTier and the incoming one
	    after, because the two differ whenever the target tier was already on
	    the list: that path merges the rows and sums the amounts rather than
	    carrying the old one across.
	]]
	local swaps = {}
	for _, move in ipairs(planned) do
		local from = list[move.from]
		local fromAmount = (from and from.amount) or 0
		--[[
		    A "Food" row moves without a line: it already counts and
		    buys the level's tier, so to the player nothing changed, and a line
		    naming the item it is keyed by would read as a row they never made.
		]]
		local silent = from and from.anyKind
		local swap = { fromLink = ns.GetItemHyperlink(move.from), fromAmount = fromAmount }
		MoveToTier(list, move.from, move.to)
		local moved = list[move.to]
		swap.toLink = ns.GetItemHyperlink(move.to)
		swap.toAmount = (moved and moved.amount) or fromAmount
		if not silent then
			swaps[#swaps + 1] = swap
		end
	end
	if #swaps > 0 then
		for _, line in ipairs(BuildRestockUpgradeLines(swaps)) do
			ns:PrintMessage(line)
		end
	end

	ns.UpdateRestockList()
end

function ns.HasPendingUpgrade()
	return pendingUpgrade
end
