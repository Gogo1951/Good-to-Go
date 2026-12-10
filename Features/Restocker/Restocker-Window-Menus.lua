local _, ns = ...
local L = ns.L

-- Kit menus serve every Restock List menu: their own frames, never the game's shared dropdowns, which taint.

--[[
    ns.RestockMenu:Open(anchor, entries, onClose, offButton, upward): a field's
    list hangs straight under it, as Menu-Kit places a dropdown, or sits over
    it when upward (a field on the window's footer); with offButton, a
    button's menu opens off its corner, as Menu-Kit places a button menu. A
    click on the open anchor closes it, and a row's click closes the menu unless
    the entry sets keepOpen.
]]
local function CreateButtonMenu(name)
	local shown = { entries = nil, onClose = nil }
	local kitMenu = ns.MenuKit.CreateMenu({
		name = name,
		publish = false,
		build = function()
			return shown.entries or {}
		end,
	})
	local frame = kitMenu.frame
	frame:SetFrameStrata("FULLSCREEN_DIALOG") -- In front of the window it drops from
	frame:HookScript("OnHide", function()
		local onClose = shown.onClose
		shown.entries, shown.onClose = nil, nil
		if onClose then
			onClose()
		end
	end)

	local menu = {}

	function menu:Close()
		kitMenu:Hide()
	end

	function menu:IsOpenFor(anchor)
		return kitMenu:IsShown() and kitMenu.state.anchor == anchor
	end

	function menu:Open(anchor, entries, onClose)
		if menu:IsOpenFor(anchor) then
			kitMenu:Hide()
			return
		end
		kitMenu:Hide()
		local list = {}
		for index, entry in ipairs(entries) do
			if entry.onClick and not entry.keepOpen and not entry.closes then
				local copy = {}
				for key, value in pairs(entry) do
					copy[key] = value
				end
				copy.closes = true
				entry = copy
			end
			list[index] = entry
		end
		shown.entries, shown.onClose = list, onClose
		kitMenu:Show(anchor, "click")
	end

	return menu
end

local fieldMenu = ns.MenuKit.CreateDropdownMenu("GoodToGoRestockMenu")
local buttonMenu = CreateButtonMenu("GoodToGoRestockButtonMenu")

ns.RestockMenu = {}

function ns.RestockMenu:IsOpenFor(anchor)
	return fieldMenu:IsOpenFor(anchor) or buttonMenu:IsOpenFor(anchor)
end

function ns.RestockMenu:Close()
	fieldMenu:Close()
	buttonMenu:Close()
end

function ns.RestockMenu:Open(anchor, entries, onClose, offButton, upward)
	if self:IsOpenFor(anchor) then
		self:Close()
		return
	end
	self:Close()
	if offButton then
		buttonMenu:Open(anchor, entries, onClose)
	else
		fieldMenu:Open(anchor, entries, onClose, upward)
	end
end

function ns.RestockChoiceRow(left, right, selected, onClick)
	return { kind = "choice", left = left, right = right, selected = selected, onClick = onClick }
end
local RestockMenu = ns.RestockMenu
local REPUTATION_STANDINGS = ns.REPUTATION_STANDINGS
local ReputationMenuText = ns.RestockReputationMenuText
local COLUMN_STATE = ns.RESTOCK_COLUMN_STATE
local CELL_NOT_APPLICABLE = ns.RESTOCK_CELL_NOT_APPLICABLE

--------------------------------------------------------------------------------
-- Reputation Menu
--------------------------------------------------------------------------------

--[[
    Update closing it is the load-bearing close. Rows come from a pool, so any
    redraw can put a different item under an open menu -- and the menu has to
    be gone before that row is rebound, or a pick lands on an item the player
    never opened. The pick is pinned to the item the menu was opened for as a
    second guard, so a close that is ever missed writes nothing rather than
    writing to whatever row drifted underneath.
]]
local function CloseReputationMenu()
	RestockMenu:Close()
end

ns.CloseReputationMenu = CloseReputationMenu

local function OpenReputationMenu(cell, row)
	-- A click on the open menu's own cell closes it rather than reopening it.
	if RestockMenu:IsOpenFor(cell) then
		RestockMenu:Close()
		return
	end
	-- One menu at a time.
	ns.CloseRestockMenus()

	local openedForItem = cell.item
	if not openedForItem then
		return
	end

	local function StandingRow(standing)
		local label, discount = ReputationMenuText(standing)
		return ns.RestockChoiceRow(label, discount, (openedForItem.reaction or 0) == standing.value, function()
			if cell.item == openedForItem then
				-- Store nil for "Any" so nothing is persisted; otherwise the standing code.
				openedForItem.reaction = (standing.value > 0) and standing.value or nil
				ns.UpdateRestockListRow(row, openedForItem)
			end
		end)
	end

	-- No header: the Rep field names the list (Style Guide → MENUS). Most off first, then Any, gray, last.
	local entries = {}
	local anyRow
	for index = #REPUTATION_STANDINGS, 1, -1 do
		local standing = REPUTATION_STANDINGS[index]
		if standing.value > 0 then
			entries[#entries + 1] = StandingRow(standing)
		else
			anyRow = StandingRow(standing)
			anyRow.leftColor = "MUTED"
		end
	end
	if anyRow then
		entries[#entries + 1] = { kind = "spacer" }
		entries[#entries + 1] = anyRow
	end
	-- The control's own tooltip would sit over the menu it opened.
	GameTooltip:Hide()
	RestockMenu:Open(cell, entries)
end

ns.OpenRestockReputationMenu = OpenReputationMenu

--------------------------------------------------------------------------------
-- Column Menus
--------------------------------------------------------------------------------

--[[
    Writing one flag outright, for the column menus, which set a whole column
    rather than flipping each row. Always an explicit boolean: the nil defaults
    COLUMN_STATE reads (Restocker-Window-Cells.lua) mean "unset", and a column
    the player just set is not unset.
]]
local COLUMN_SET = {
	withdraw = function(item, isOn)
		item.restockFromBank = isOn
	end,
	deposit = function(item, isOn)
		item.stashToBank = isOn
	end,
	buy = function(item, isOn)
		item.buyFromMerchant = isOn
	end,
	extra = function(item, isOn)
		item.buyExtra = isOn
	end,
	upgrade = function(item, isOn)
		item.upgrade = isOn
	end,
}

local function CloseColumnMenu()
	RestockMenu:Close()
end

ns.CloseRestockColumnMenu = CloseColumnMenu

-- Rows where the column can't apply are left out, so the count is the rows it will set.
local function CountSettableRows(key)
	local count = 0
	for _, item in ipairs(ns.GetRestockShownItems()) do
		if COLUMN_STATE[key](item) ~= CELL_NOT_APPLICABLE then
			count = count + 1
		end
	end
	return count
end

--[[
    Set one column on every row shown. Each column writes only its own flag, and
    whether it applies is read from the row as it stands before the write: Extra
    applies only where Buy is already on.
]]
local function SetColumnOnShownRows(key, isOn)
	for _, item in ipairs(ns.GetRestockShownItems()) do
		if COLUMN_STATE[key](item) ~= CELL_NOT_APPLICABLE then
			COLUMN_SET[key](item, isOn)
		end
	end
	ns.UpdateRestockList()
end

--[[
    A toggle column's heading opens this: switch the column on, or off, for every
    row shown. With a category picked or the filter typed in, that is "stop
    buying every quest item" in two clicks rather than one per row.

    Rows where the column cannot apply are left alone and left out of the count,
    so the number on the menu is the number of rows it will change the state of
    or confirm: an item with no upgrade ladder has nothing to switch, and Extra
    rides on Buy.
]]
function ns.OpenRestockColumnMenu(column, anchor)
	-- A click on the open menu's own heading closes it rather than reopening it.
	if RestockMenu:IsOpenFor(anchor) then
		RestockMenu:Close()
		return
	end
	ns.CloseRestockMenus()

	local count = CountSettableRows(column.key)
	-- No header: the column's heading names the list (Style Guide → MENUS).
	local entries = {}
	for _, choice in ipairs({
		{ label = "RESTOCKER_BULK_ON", isOn = true },
		{ label = "RESTOCKER_BULK_OFF", isOn = false },
	}) do
		entries[#entries + 1] = {
			kind = "action",
			left = L[choice.label],
			right = L["RESTOCKER_BULK_SHOWN"]:format(count),
			disabled = count == 0,
			onClick = count > 0 and function()
				SetColumnOnShownRows(column.key, choice.isOn)
			end or nil,
		}
	end
	-- The control's own tooltip would sit over the menu it opened.
	GameTooltip:Hide()
	RestockMenu:Open(anchor, entries)
end
