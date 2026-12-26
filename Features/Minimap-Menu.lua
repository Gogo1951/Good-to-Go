local ADDON_NAME, ns = ...
local L = ns.L
local Kit = ns.MenuKit

local format = string.format

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    Every row is a plain click, so a controller's cursor reaches all of it.
    Only what this character can use shows (Style Guide → MINIMAP MENU); the
    options panel still lists everything.
]]

local SPELLBOOK_SETTING = "spellbookEnabled" -- A block of its own here, so it's left out of More Features
local LIST_MAX = 8
local LOADING_RETRY = 0.5 -- Seconds before redrawing rows whose items weren't cached yet

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	moreFeatures = L["MENU_MORE_FEATURES"],
	featuresOn = L["MENU_FEATURE_COUNT_ON"],
	featuresOff = L["MENU_FEATURE_COUNT_OFF"],
	count = L["ITEM_QUANTITY"],
	loading = L["LOADING_ITEM"],
	shortName = L["ADDON_SHORT_NAME"],
	clicks = { RightButton = L["MENU_CLICK_RIGHT"] },
})

--------------------------------------------------------------------------------
-- Helpers
--------------------------------------------------------------------------------

local function ItemRow(itemID, right, count, rightColor)
	return { kind = "item", itemID = itemID, count = count, right = right, rightColor = rightColor }
end

local function OnOff(enabled)
	if enabled then
		return L["MENU_ON"], "ON"
	end
	return L["MENU_OFF"], "MUTED"
end

local function AfterChange()
	ns.RefreshSettings()
end

local function SetFeature(feature, value)
	if not feature.apply then
		ns.OptionsKit.Set(feature.store, feature.setting)(nil, value) -- Writes it, then refreshes
		return
	end
	feature.apply(value)
	AfterChange()
end

-- Asks before turning off wherever the options switch does, in the same words.
StaticPopupDialogs.GOODTOGO_MENU_FEATURE_OFF = {
	text = "%s",
	button1 = YES,
	button2 = NO,
	OnAccept = function(_self, feature)
		SetFeature(feature, false)
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

local function FlipFeature(feature, on)
	if on and feature.confirm then
		StaticPopup_Show("GOODTOGO_MENU_FEATURE_OFF", L[feature.confirm], nil, feature)
		return
	end
	SetFeature(feature, not on)
end

--------------------------------------------------------------------------------
-- Actions
--------------------------------------------------------------------------------

-- Each Ignore List edit changes what the macros use, so it says so in chat; none asks first.
local function IgnoreCurrentFood()
	local foodID = ns.bestFoodID
	if foodID and ns.IgnoreItem(foodID) then
		ns:PrintMessage(format(L["MESSAGE_IGNORE_ADDED"], ns.GetItemHyperlink(foodID)))
	end
end

local function UnignoreItem(itemID)
	if ns.UnignoreItem(itemID) then
		ns:PrintMessage(format(L["MESSAGE_IGNORE_REMOVED"], ns.GetItemHyperlink(itemID)))
	end
end

local function WipeIgnoreList()
	local cleared = ns.ClearIgnoreList()
	if cleared == 1 then
		ns:PrintMessage(L["MESSAGE_IGNORE_CLEARED_ONE"])
	elseif cleared > 1 then
		ns:PrintMessage(format(L["MESSAGE_IGNORE_CLEARED_MANY"], cleared))
	end
end

-- Asks first, in the options page's Clear List words; an empty list has nothing to ask about.
local function ClearIgnoreList()
	local ignoreList = ns.GetIgnoreList()
	if not ignoreList or next(ignoreList) == nil then
		return
	end
	Kit.Confirm(L["OPTIONS_IGNORE_CLEAR_CONFIRM"], function()
		WipeIgnoreList()
		Kit.AfterConfirm()
	end)
end

-- What the Enhanced Spellbook's key binding does; opening a window closes the menu.
local function OpenSpellbook()
	ns.HideMenu()
	GoodToGo_ToggleSpellbook()
end

local function OpenOptions()
	ns.HideMenu()
	ns:OpenOptionsPanel()
end

-- The same as a bare /restock: while the Restocker is off it only says so in chat.
local function OpenRestockList()
	ns.ToggleRestockWindow()
end

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

--[[
    An action row: blue. click is the button's kept click that does the same
    job ("RightButton"): the kit names it in gray on the row's right side, and
    the kit's HandleClick runs it. Without one, its right side is empty.
]]
local function ActionRow(label, run, click)
	return {
		kind = "action",
		left = label,
		leftColor = "INFO",
		click = click,
		onClick = run,
	}
end

local function ToggleRow(flip)
	return {
		kind = "action",
		left = L["MENU_TOGGLE"],
		leftColor = "INFO",
		onClick = flip,
	}
end

local function AddList(entries, rows)
	for index = 1, math.min(#rows, LIST_MAX) do
		entries[#entries + 1] = rows[index]
	end
	if #rows > LIST_MAX then
		entries[#entries + 1] = { kind = "note", left = format(L["MENU_MORE"], #rows - LIST_MAX) }
	end
end

--------------------------------------------------------------------------------
-- Flyouts
--------------------------------------------------------------------------------

local FLYOUTS = {}

--[[
    Buff Duty's title opens the window's own Options rows (Buff-Duty-Options-Menu.lua),
    so its sub-menus come with them: any key not built here is one of Buff Duty's.
]]
local BUFF_DUTY_OPTIONS = "options"
setmetatable(FLYOUTS, {
	__index = function(_, key)
		return function()
			return ns.BuffDutyOptionsEntries and ns.BuffDutyOptionsEntries(key) or {}
		end
	end,
})

--[[
    Self-Buffs sits a level deeper here than in the window, so a type's own menu
    would hold arrows past the kit's last level. Each type is a plain toggle
    instead, with a note pointing to the window's Self-Buffs heading.
]]
function FLYOUTS.selftypes()
	local entries = ns.BuffDutyOptionsEntries and ns.BuffDutyOptionsEntries("selftypes") or {}
	local toggles = false
	for _, entry in ipairs(entries) do
		if entry.kind == "toggle" then
			entry.submenu = nil
			toggles = true
		end
	end
	if toggles then
		entries[#entries + 1] = { kind = "note", left = L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] }
	end
	return entries
end

--[[
    The class's macro notes, one section per macro. These are clicks on the
    macro, not on this menu, so they sit here rather than in the main menu, as
    value rows with nothing to click. A block's how-to note stays off the menu
    (MINIMAP MENU: no how-to notes); the macro's Spellbook tooltip says it.
]]
function FLYOUTS.macros()
	local entries = {}
	local _, _, blocks = ns.GetClassMacroNotes()
	for _, block in ipairs(blocks or {}) do
		if block.rows then
			entries[#entries + 1] = { kind = "section", left = block.title }
			for _, row in ipairs(block.rows) do
				entries[#entries + 1] = { kind = "value", left = row[2], right = row[1], rightColor = "MUTED" }
			end
		end
	end
	return entries
end

--------------------------------------------------------------------------------
-- Main Menu
--------------------------------------------------------------------------------

--[[
    Current Food leads, since the button's icon shows it: the food the Food
    macro eats, or the "no food" line while nothing resolves (or the
    item cache is still cold), and Ignore while there is a food to ignore.
]]
local function AddCurrentFood(entries)
	entries[#entries + 1] = { kind = "status", left = L["MINIMAP_BEST_FOOD"] }
	local foodID, foodLink = ns.bestFoodID, ns.bestFoodLink
	if not (foodID and foodLink) then
		entries[#entries + 1] = { kind = "note", left = L["MINIMAP_NO_FOOD"] }
		return
	end
	entries[#entries + 1] = ItemRow(foodID, nil, C_Item.GetItemCount(foodID))
	entries[#entries + 1] = ActionRow(L["MENU_IGNORE"], IgnoreCurrentFood, "RightButton")
end

-- Why When to Show hides the window here (BuffDuty.HiddenReason), by group context where it's kept to instances.
local HIDDEN_IN_INSTANCES = {
	solo = "MENU_BUFF_DUTY_HIDDEN_SOLO",
	party = "MENU_BUFF_DUTY_HIDDEN_PARTY",
	raid = "MENU_BUFF_DUTY_HIDDEN_RAID",
}
local CONTEXT_LABELS = {
	solo = "GROUP_CONTEXT_SOLO",
	party = "GROUP_CONTEXT_PARTY",
	raid = "GROUP_CONTEXT_RAID",
	battleground = "GROUP_CONTEXT_BATTLEGROUND",
}

local function HiddenNote(reason, context)
	if reason == "class" then
		return L["MENU_BUFF_DUTY_HIDDEN_CLASS"]
	elseif reason == "context" then
		return format(L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"], L[CONTEXT_LABELS[context]])
	end
	return L[HIDDEN_IN_INSTANCES[context]]
end

--[[
    While on, its title opens the window's own Options flyout, so the window's
    switches are reachable even while it has hidden itself with nothing to show
    or its When to Show settings hide it here.
]]
local function AddBuffDuty(entries)
	-- The feature switch Enable Buff Duty flips, so the menu and Options always read alike.
	local feature = ns.FindFeature("buffWindow.enabled")
	local enabled = ns.IsBuffDutyOn()
	local paused = ns.IsBuffDutyHiddenThisSession()
	local opens = enabled and not paused
	local right, rightColor = OnOff(enabled)
	local hiddenReason, context
	if opens then
		hiddenReason, context = ns.BuffDuty.HiddenReason()
	end
	-- Paused and Hidden are words for not acting, so they sit back in gray (MINIMAP MENU → Layout).
	if paused then
		right, rightColor = L["MENU_BUFF_DUTY_PAUSED"], "MUTED"
	elseif hiddenReason then
		right, rightColor = L["MENU_BUFF_DUTY_HIDDEN"], "MUTED"
	end
	entries[#entries + 1] = {
		kind = opens and "submenu" or "status",
		left = L["TAB_BUFF_DUTY"],
		right = right,
		rightColor = rightColor,
		submenu = opens and BUFF_DUTY_OPTIONS or nil,
		onClick = opens and function()
			ns.OpenFlyout(BUFF_DUTY_OPTIONS)
		end or nil,
	}
	entries[#entries + 1] = { kind = "description", left = L["BUFF_DUTY_DESCRIPTION"] }
	if paused then
		entries[#entries + 1] = { kind = "note", left = L["MENU_BUFF_DUTY_PAUSED_NOTE"] }
	elseif hiddenReason then
		entries[#entries + 1] = { kind = "note", left = HiddenNote(hiddenReason, context) }
	end
	-- While Paused, Toggle brings the window back and leaves the switch on; otherwise it flips the switch.
	entries[#entries + 1] = ToggleRow(function()
		if paused then
			ns.SetBuffDutyOn(true)
		else
			feature.apply(not enabled)
		end
	end)
end

--[[
    The same lists as the reminders, so the menu and the entering-town
    reminder can never disagree. Returns whether any item was still loading.
]]
local function AddRestockOrders(entries)
	if ns.IsRestockListEmpty() then
		entries[#entries + 1] = { kind = "note", left = L["MINIMAP_RESTOCKER_EMPTY"] }
		return false
	end

	local out, low = ns.BuildRestockReminderLists()
	local rows, isLoading = {}, false
	for _, list in ipairs({ out, low }) do
		for _, entry in ipairs(list) do
			isLoading = isLoading or not C_Item.GetItemInfo(entry.itemID)
			rows[#rows + 1] = ItemRow(entry.itemID, format(L["MINIMAP_RESTOCKER_ITEM_COUNT"], entry.have, entry.wanted))
		end
	end

	if #rows > 0 then
		AddList(entries, rows)
	elseif #ns.BuildRestockShortfallList() == 0 then
		entries[#entries + 1] = { kind = "description", left = L["MINIMAP_RESTOCKER_STOCKED"], leftColor = "ON" }
	else
		entries[#entries + 1] = { kind = "note", left = L["MINIMAP_RESTOCKER_NOTHING_LOW"] }
	end
	return isLoading
end

local function AddRestocker(entries)
	local feature = ns.FindFeature("restockerEnabled")
	local enabled = ns.IsRestockerEnabled() and true or false
	local right, rightColor = OnOff(enabled)
	entries[#entries + 1] = { kind = "status", left = L[feature.name], right = right, rightColor = rightColor }
	entries[#entries + 1] = { kind = "description", left = L["MENU_RESTOCKER_DESCRIPTION"] }
	local isLoading = enabled and AddRestockOrders(entries)
	entries[#entries + 1] = ToggleRow(function()
		feature.apply(not enabled)
	end)
	if enabled then
		entries[#entries + 1] = ActionRow(L["MENU_OPEN"], OpenRestockList)
	end
	return isLoading
end

-- Its Toggle row, the feature switch, asks before turning off as More Features' rows and its options switch do.
local function AddSpellbook(entries)
	local feature = ns.FindFeature(SPELLBOOK_SETTING)
	local enabled = ns.IsSpellbookEnabled() and true or false
	local right, rightColor = OnOff(enabled)
	entries[#entries + 1] =
		{ kind = "status", left = L["TAB_ENHANCED_SPELLBOOK"], right = right, rightColor = rightColor }
	entries[#entries + 1] = { kind = "description", left = L["MENU_SPELLBOOK_DESCRIPTION"] }
	entries[#entries + 1] = ToggleRow(function()
		FlipFeature(feature, enabled)
	end)
	if enabled then
		entries[#entries + 1] = ActionRow(L["MENU_OPEN"], OpenSpellbook)
	end
end

-- A class with no notes, or a character who knows none of their spells yet, gets neither.
local function AddClassMacros(entries)
	local className, classToken, blocks = ns.GetClassMacroNotes()
	if not blocks then
		return
	end
	local hasNotes = false
	for _, block in ipairs(blocks) do
		hasNotes = hasNotes or block.rows ~= nil
	end
	local color = ns.GetClassColor(classToken) or ns.GetColor("TITLE")
	entries[#entries + 1] = {
		kind = hasNotes and "submenu" or "status",
		submenu = hasNotes and "macros" or nil,
		left = color .. format(L["MENU_CLASS_MACROS"], className) .. "|r",
		onClick = hasNotes and function()
			ns.OpenFlyout("macros")
		end or nil,
	}
	for _, block in ipairs(blocks) do
		if not block.rows and block.itemID and block.itemLink then
			entries[#entries + 1] = ItemRow(block.itemID, block.slot)
		elseif not block.rows and block.noFood then
			entries[#entries + 1] = { kind = "note", left = L["MENU_NO_PET_FOOD"] }
		end
	end
end

--[[
    This character's own Ignore List, the one Right-Click adds to and Clear
    Ignore List empties; the Global list lives in the Ignore List panel. A
    click on an item takes it off the list (MINIMAP MENU → Editable list).
    Returns whether any item was still loading.
]]
local function AddIgnoreList(entries)
	local ignoreList = ns.GetIgnoreList()
	if not ignoreList or next(ignoreList) == nil then
		return false
	end

	local items, isLoading = {}, false
	for itemID in pairs(ignoreList) do
		local name = C_Item.GetItemInfo(itemID)
		items[#items + 1] = { id = itemID, name = name }
		isLoading = isLoading or not name
	end
	-- Loading items sort last, by ID, so the cached ones keep their places as the rest arrive.
	table.sort(items, function(a, b)
		if (a.name ~= nil) ~= (b.name ~= nil) then
			return a.name ~= nil
		end
		if a.name and a.name ~= b.name then
			return a.name < b.name
		end
		return a.id < b.id
	end)

	local rows = {}
	for _, item in ipairs(items) do
		local row = ItemRow(item.id, Kit.REMOVE_ICON, nil, "MUTED")
		local itemID = item.id
		row.rightOnHover = true
		row.onClick = function()
			UnignoreItem(itemID)
		end
		rows[#rows + 1] = row
	end

	entries[#entries + 1] = { kind = "status", left = L["MINIMAP_IGNORE_LIST"] }
	entries[#entries + 1] = { kind = "note", left = L["MINIMAP_IGNORE_LIST_NOTE"] }
	AddList(entries, rows)
	entries[#entries + 1] = ActionRow(L["MENU_CLEAR_IGNORE"], ClearIgnoreList)
	return isLoading
end

--[[
    More Features: ns.FEATURES less its blocks and what this character can't use,
    then Print Readiness Report while that report is on. The kit takes no rows
    but its switches, so the action is added to the flyout it hands back.
]]
local function AddMoreFeatures(entries)
	local before = #entries
	Kit.MoreFeatures(entries)
	local row = entries[before + 1]
	local switches = row and row.flyout
	if not switches then
		return
	end
	row.flyout = function(...)
		local rows = switches(...)
		if ns.db.global.readinessReportEnabled then
			rows[#rows + 1] = { kind = "spacer" }
			rows[#rows + 1] = { kind = "separator" }
			local action = ActionRow(L["MENU_PRINT_READINESS"], ns.PrintReadinessReport)
			action.closes = true
			rows[#rows + 1] = action
		end
		return rows
	end
end

local function BuildMainEntries()
	local entries = {
		{ kind = "header", left = L["ADDON_TITLE"], right = ns.Version or "" },
		{ kind = "spacer" },
	}

	AddCurrentFood(entries)
	AddBuffDuty(entries)
	local restockLoading = AddRestocker(entries)
	AddSpellbook(entries)
	AddClassMacros(entries)
	local ignoreLoading = AddIgnoreList(entries)
	AddMoreFeatures(entries)

	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	entries[#entries + 1] = ActionRow(L["MENU_OPTIONS"], OpenOptions)
	return entries, restockLoading or ignoreLoading
end

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

local menu
local retryPending = false

-- Cold items draw as placeholders; one redraw once they have had a moment to arrive.
local function RetryLoading()
	retryPending = false
	menu:Refresh()
end

local function Build()
	if not ns.db then
		return {}
	end
	local entries, isLoading = BuildMainEntries()
	if isLoading and not retryPending then
		retryPending = true
		C_Timer.After(LOADING_RETRY, RetryLoading)
	end
	return entries
end

--[[
    The kit opens, places and closes it (Style Guide → MENUS → Opening and
    Closing), runs the button's clicks (MINIMAP MENU → Button Clicks), and sets
    ns.ShowMenu, ns.HideMenu, ns.RefreshMenu, ns.IsMenuShown, ns.IsMenuFrame and
    ns.OpenFlyout.
]]
menu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = Build,
	flyouts = FLYOUTS,
	afterChange = function()
		ns.RefreshSettings()
	end,
})

ns.minimapMenu = menu
