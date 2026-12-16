local _, ns = ...
local L = ns.L

--[[
    Items added during this viewing of the window, keyed by itemID.

    A long Restock List buries a just-added item in whatever type group it
    belongs to, so newly added items are pulled into a "New" group at the top
    where their Withdraw/Deposit/Buy/reputation controls can be set straight
    away.

    "New" is a note about THIS list, THIS sitting -- so it clears the moment
    either becomes untrue: when the Restocker window closes (Restocker-Window.lua's
    OnHide), when the Starter List popup closes (its host's OnHide in
    Restocker-Starter-Window.lua), and on every list event -- create,
    switch, clone, copy, delete -- via ns.UseRestockList plus the two direct sites
    in ns.DeleteRestockList and ns.CopyIntoCurrentRestockList that never pass through it.

    Deliberately a plain field on ns rather than anything under settings: this is
    view state for one sitting and must never reach SavedVariables. A selected
    New category goes with the items, or the window would show an empty list.

    The last removal, kept in its row for an Undo (ns.restockLastRemoved,
    below), is the same kind of note and ends at the same moments, so it is
    dropped here with the flags.
]]
ns.restockNewItems = {}

function ns.ClearRestockNewItems()
	wipe(ns.restockNewItems)
	ns.restockLastRemoved = nil
	if ns.restockSelectedGroup == ns.RESTOCK_GROUP_NEW then
		ns.ClearRestockGroupSelection()
	end
end

--------------------------------------------------------------------------------
-- Item Lookups
--------------------------------------------------------------------------------

--[[
    Adds parked on a cold item cache, keyed by itemID. Drained by
    ns.OnRestockerItemInfoReceived below when the client answers.
]]
ns.restockItemWait = {}

--[[
    Rows the open Restock List window drew before the client had their item,
    keyed by itemID. Filled by ns.UpdateRestockList, each repainted as its answer
    arrives, and emptied when the window hides.
]]
ns.restockColdRows = {}

--[[
    Four things here can be waiting on the client to resolve an item: a pending
    add, a deferred upgrade, a deferred Starter List tick and a row the open
    window drew without its item.
    The client answers GET_ITEM_INFO_RECEIVED once per item it resolves, which
    during a login is a flood, so Core is asked to listen only while at least one
    of the four is outstanding, and released the moment they all drain.

    Called after anything that adds to those queues, and at the end of the handler
    that drains them.
]]
function ns.SyncRestockItemInfoSubscription()
	local waiting = next(ns.restockItemWait) ~= nil
		or ns.HasPendingUpgrade()
		or ns.HasPendingStarterAdds()
		or next(ns.restockColdRows) ~= nil

	if waiting then
		ns.RequestItemInfoEvents("restocker")
	else
		ns.ReleaseItemInfoEvents("restocker")
	end
end

function ns.OnRestockerItemInfoReceived(itemID, success)
	if success == nil then
		return
	end

	--[[
	    This event IS the answer, so the remembered miss has to go first: every
	    retry below asks ns.GetItemData again and would otherwise still be told
	    the item is missing.
	]]
	ns.ForgetItemDataMiss(itemID)

	--[[
	    An item the server has none of: the deferred upgrade and Staples tick
	    waiting on it stop waiting, and a parked add is told so rather than
	    retried, since a retry would only park it again.
	]]
	if success == false then
		ns.DropFailedUpgradeTarget(itemID)
		ns.DropPendingStarterAdd(itemID)
		if ns.restockItemWait[itemID] then
			ns.restockItemWait[itemID] = nil
			ns.ShowRestockAddNotice(string.format(L["RESTOCKER_UNKNOWN_ITEM"], itemID))
		end
	end

	if ns.restockColdRows[itemID] then
		ns.restockColdRows[itemID] = nil
		ns.RepaintRestockRows(itemID)
	end

	if ns.restockItemWait[itemID] then
		ns.restockItemWait[itemID] = nil
		ns.AddRestockItem(itemID)
	end

	--[[
	    An upgrade deferred because its target had not resolved yet. C_Item.GetItemInfo
	    asked the server on that miss, so this event is the answer arriving; the
	    retry is free once nothing is pending.
	]]
	if ns.HasPendingUpgrade() then
		ns.UpgradeRestockList()
	end

	--[[
	    A Starter List tick deferred the same way (Restocker-Starter-List.lua): its item had
	    not resolved when the box was ticked, and this event is the answer arriving.
	]]
	if ns.HasPendingStarterAdds() then
		ns.RetryPendingStarterAdds()
	end

	ns.SyncRestockItemInfoSubscription()
end

--------------------------------------------------------------------------------
-- Adding An Item
--------------------------------------------------------------------------------

--[[
    Show a row just added: flag it for the "New" group and jump the list back to
    the top, so the row you just created is on screen rather than filed away in
    its type group somewhere down a long list. Its toggles are already visible
    on the row, so there is nothing left to open.
]]
local function ShowAddedRow(itemID)
	ns.restockNewItems[itemID] = true
	--[[
	    Select New, which the row above just joined. Whatever category the pane
	    was showing, the item is not in it -- and a row that vanishes the moment
	    it is added is the one way this pane can lie about what is on the list.
	    Selecting the group the item IS in beats falling back to All: it puts the
	    new row on screen alone rather than somewhere in a list of thirty-seven.
	]]
	ns.restockSelectedGroup = ns.RESTOCK_GROUP_NEW

	ns.UpdateRestockList()

	local scrollFrame = ns.restockWindow and ns.restockWindow.scrollFrame
	if scrollFrame then
		scrollFrame:SetVerticalScroll(0)
	end
end

--[[
    The word that adds a "Food" row (Restocker-Upgrade.lua, Any Kind Rows) in
    place of an item, typed into the add box in any case.
]]
local function AnyKindTyped(text)
	if type(text) ~= "string" then
		return nil
	end
	-- Exact first: string.lower only folds ASCII, so a Cyrillic or Hangul word matches as written.
	local typed = strtrim(text)
	local keyword = L["RESTOCKER_ANY_FOOD_KEYWORD"]
	if typed == keyword or typed:lower() == keyword:lower() then
		return "food"
	end
	return nil
end

-- The list's anyKind row of this kind, or nil: a list holds at most one per kind.
function ns.FindRestockAnyKindRow(list, kind)
	for itemID, item in pairs(list) do
		if type(item) == "table" and item.anyKind and ns.RestockAnyKindOf(item.itemID) == kind then
			return itemID, item
		end
	end
	return nil
end

--[[
    Put a "Food" row on a list, keeping amount, and answer its item ID, or nil
    and why not: "listed" when the list has one, "taken" when every ladder's
    item for the level is a row of its own already. It is keyed by a real item,
    as every row is (ns.RestockAnyKindKeyItemID), and buys from merchants only:
    Take and Store move one exact item, so both start off and stay off
    (Restocker-Window-Cells.lua). The add box and the Staples window both add
    through here.
]]
function ns.InsertRestockAnyKindRow(list, kind, amount)
	if ns.FindRestockAnyKindRow(list, kind) then
		return nil, "listed"
	end
	local itemID = ns.RestockAnyKindKeyItemID(list, kind, UnitLevel("player") or 1)
	if not itemID then
		return nil, "taken"
	end
	local row = {
		itemID = itemID,
		amount = amount,
		buyFromMerchant = true,
		anyKind = true,
	}
	row.itemName = ns.RestockAnyKindLabel(row)
	list[itemID] = row
	return itemID
end

--[[
    Move a "Food" row keyed by itemID onto another of its kind's items, freeing
    itemID for a plain row of its own. True when it moved; false when it isn't
    a Food row, or every other ladder's item is a row already. Nothing else
    changes: the row's count and buys never depended on its key.
]]
function ns.RekeyRestockAnyKindRow(list, itemID)
	local row = list[itemID]
	local kind = type(row) == "table" and row.anyKind and ns.RestockAnyKindOf(itemID)
	if not kind then
		return false
	end
	local newID = ns.RestockAnyKindKeyItemID(list, kind, UnitLevel("player") or 1)
	if not newID then
		return false
	end
	list[itemID] = nil
	row.itemID = newID
	list[newID] = row
	if ns.restockNewItems[itemID] then
		ns.restockNewItems[itemID] = nil
		ns.restockNewItems[newID] = true
	end
	return true
end

-- The add box's Food row: one stack, as any new row; vendor food stacks to 20 while the item is still loading.
local function AddAnyKindRow(currentList, kind)
	local keyID = ns.RestockAnyKindKeyItemID(currentList, kind, UnitLevel("player") or 1)
	local info = keyID and ns.GetItemData(keyID)
	local itemID, why = ns.InsertRestockAnyKindRow(currentList, kind, math.max(1, info and info.itemStackCount or 20))
	if why == "listed" then
		ns.ShowRestockAddNotice(L["RESTOCKER_ADD_DUPLICATE"])
	elseif why == "taken" then
		-- Every kind's food for the level is a row of its own already.
		ns.ShowRestockAddNotice(L["RESTOCKER_ANY_KIND_ALL_LISTED"])
	else
		ShowAddedRow(itemID)
	end
end

function ns.AddRestockItem(text)
	local settings = ns.restockSettings
	local currentList = settings.lists[settings.currentList]

	if type(text) == "string" and text:match("^%s*$") then
		return
	end

	local anyKind = AnyKindTyped(text)
	if anyKind then
		AddAnyKindRow(currentList, anyKind)
		return
	end

	if tonumber(text) then
		text = tonumber(text)
	end

	--[[
	    A typed ID with no item behind it is never answered, so parking it below
	    would hold the event all session. Said in the add box while the window is
	    open, and in chat otherwise (ns.ShowRestockAddNotice).
	]]
	if type(text) == "number" and not C_Item.DoesItemExistByID(text) then
		ns.ShowRestockAddNotice(string.format(L["RESTOCKER_UNKNOWN_ITEM"], text))
		return
	end

	local itemInfo = ns.GetItemData(text)
	if itemInfo == nil then
		--[[
		    Park the pending add under its itemID: the retry in
		    ns.OnRestockerItemInfoReceived looks up by the numeric itemID the event
		    hands it, so an add keyed by a raw item link (what a drag from the bags
		    hands in) would never be found again and the item would silently never
		    arrive. Input carrying no itemID is dropped rather than parked: no answer
		    can ever clear its key, and a parked key would hold GET_ITEM_INFO_RECEIVED
		    registered for the rest of the session. It is answered, though: a typed
		    name the client cannot place gets a notice, or the box would read as
		    broken.
		]]
		local waitKey = text
		if type(text) == "string" then
			waitKey = tonumber(text:match("item:(%d+)"))
		end
		if waitKey == nil then
			ns.ShowRestockAddNotice(L["RESTOCKER_ADD_NOT_FOUND"])
			return
		end
		ns.restockItemWait[waitKey] = true
		ns.SyncRestockItemInfoSubscription()
		return
	end

	local itemID = itemInfo.itemID

	-- Lists are keyed by itemID, so a duplicate is a simple lookup. Said, since the dropped item has already left the cursor.
	--[[
	    A "Food" row keyed by this item moves to another of its foods, as it
	    does for a staple, so the item can be a row of its own.
	]]
	if currentList[itemID] ~= nil then
		ns.RekeyRestockAnyKindRow(currentList, itemID)
	end
	local existing = currentList[itemID]
	if existing ~= nil then
		--[[
		    The item a "Food" row is keyed by, when it had nowhere to move, can't
		    be a row of its own too; the notice names that row, since "already on
		    this list" would send the player looking for a row by the item's name.
		]]
		local anyKindLabel = type(existing) == "table" and ns.RestockAnyKindLabel(existing)
		if anyKindLabel then
			ns.ShowRestockAddNotice(string.format(L["RESTOCKER_ANY_KIND_KEEPS_IT"], anyKindLabel))
		else
			ns.ShowRestockAddNotice(L["RESTOCKER_ADD_DUPLICATE"])
		end
		return
	end

	local buyItem = {}

	buyItem.itemName = itemInfo.itemName
	buyItem.itemID = itemID
	--[[
	    One stack of the item, not one unit: a fresh row asking for a single
	    juice reads as a typo, and a stack is the amount everything actually
	    trades in. Items that do not stack report a max of 1, so gear and tools
	    land at exactly one with no special case.
	]]
	buyItem.amount = math.max(1, itemInfo.itemStackCount or 1)
	buyItem.buyFromMerchant = true
	buyItem.stashToBank = true
	buyItem.restockFromBank = true

	currentList[itemID] = buyItem
	ShowAddedRow(itemID)
end

--------------------------------------------------------------------------------
-- Removing An Item
--------------------------------------------------------------------------------

--[[
    The row a remove click just took off the list, kept in its place on the
    list, grayed, with an Undo button where its remove button was
    (ns.UndoRestockRemove); a row's Keep amount and flags go back with it. One
    step deep -- a second removal replaces it. The render
    (Restocker-Window-Render.lua) drops it on the next change to the list, the
    filter or the category, and it goes with the "New" flags whenever the
    window closes or the list in use changes (ns.ClearRestockNewItems), and
    when Staples opens (ns.ForgetRestockRemoval).
]]
ns.restockLastRemoved = nil

-- Takes a row's item off the list in use, keeping it for the undo; returns whether there was one to take.
function ns.RemoveRestockItem(item)
	if not (item and item.itemID) then
		return false
	end
	local settings = ns.restockSettings
	settings.lists[settings.currentList][item.itemID] = nil
	ns.restockLastRemoved = { item = item, listName = settings.currentList }
	ns.UpdateRestockList()
	return true
end

-- Drops the removed row, if one waits, and redraws so it goes.
function ns.ForgetRestockRemoval()
	if not ns.restockLastRemoved then
		return
	end
	ns.restockLastRemoved = nil
	if ns.restockWindow and ns.restockWindow:IsShown() then
		ns.UpdateRestockList()
	end
end

--[[
    Put the last removed row back exactly as it was. Refused quietly when the
    list it came from is gone or already holds that item again -- added back by
    hand, which is the newer intent -- and either way the offer is spent.
]]
function ns.UndoRestockRemove()
	local removed = ns.restockLastRemoved
	ns.restockLastRemoved = nil
	if not removed then
		return
	end

	local list = ns.restockSettings.lists[removed.listName]
	if list and list[removed.item.itemID] == nil then
		list[removed.item.itemID] = removed.item
	end
	ns.UpdateRestockList()
end
