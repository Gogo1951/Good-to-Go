local ADDON_NAME, ns = ...
local Data = ns.Data
local L = ns.L

--[[
    Buff-Duty-Options-Menu -- the menus the Buff Duty window's lines open
    (Buff-Duty-Frame.lua and Buff-Duty-Layout.lua draw the lines): one Menu
    Kit menu, so each opens on hover beside its line, overlapping the
    window's edge, and closes a moment after the cursor leaves.

    A row here is the same setting as on the settings pages, so each side
    shows what the other set. Every change ends in ns.RefreshBuffDuty, as a
    page's does, and redraws the menu.
]]

local Kit = ns.MenuKit
local LSM = LibStub("LibSharedMedia-3.0")
local BuffDuty = ns.BuffDuty
local GetItemCount = C_Item.GetItemCount

-- A see-through icon 16 points wide before a sub-option's name: the kit indents every option row alike.
local SUB_OPTION_PAD = "|TInterface\\Common\\spacer:1:16|t"

local menu

local function Settings()
	return ns.db.global.buffWindow
end

-- No row has a tooltip: a tooltip beside a menu covers it (Style Guide → MENUS → Rows).
local function Toggle(label, on, set, submenu)
	return {
		kind = "toggle",
		left = label,
		on = on and true or false,
		submenu = submenu,
		onClick = function()
			set(not on)
		end,
	}
end

local function IconToggle(icon, name, on, set)
	return Toggle((" |T%s:0|t %s"):format(icon or ns.QUESTION_MARK_ICON, name), on, set)
end

local function ItemIcon(itemId)
	return itemId and C_Item.GetItemIconByID(itemId) or nil
end

local function ItemName(itemId)
	return C_Item.GetItemNameByID(itemId) or L["LOADING_ITEM"]:format(itemId)
end

-- An item's name keeps the game's color for its quality, on its row as in its tooltip.
local function QualityName(itemId, name)
	local quality = C_Item.GetItemQualityByID(itemId)
	local color = quality and ITEM_QUALITY_COLORS[quality]
	return color and color.hex .. name .. "|r" or name
end

-- `rescan` asks the macros for a bag scan, which redraws the window too.
local function ItemToggle(itemId, name, off, rescan)
	return IconToggle(ItemIcon(itemId), QualityName(itemId, name), not off[itemId], function(value)
		off[itemId] = not value or nil
		if rescan then
			ns.RequestUpdate()
		end
	end)
end

local function ByName(a, b)
	if a.name ~= b.name then
		return a.name < b.name
	end
	return a.id < b.id
end

--------------------------------------------------------------------------------
-- Categories
--------------------------------------------------------------------------------

local function CategoryName(row)
	if row == "self" then
		return L["BUFF_DUTY_SELF_HEADER"]
	elseif row == "food" then
		return BuffDuty.WellFedLabel()
	elseif row == "weapons" then
		return L["BUFF_DUTY_WEAPON_PANEL_HEADER"]
	elseif row == "scrolls" then
		return L["BUFF_DUTY_SCROLLS"]
	elseif row == "mageScrolls" then
		return L["BUFF_DUTY_ROW_MAGE_SCROLLS"]
	elseif row == "elixirs" then
		return L["BUFF_DUTY_ROW_ELIXIRS"]
	end
	return L["BUFF_DUTY_ROW_OTHER"]
end

local function ShowText(minutes)
	if minutes == 0 then
		return L["BUFF_DUTY_SELF_REFRESH_MISSING"]
	end
	return D_MINUTES:format(minutes)
end

local function SectionHeader(entries, text)
	entries[#entries + 1] = { kind = "section", left = text }
end

local function NoneInBags(entries)
	entries[#entries + 1] = { kind = "note", left = L["BUFF_DUTY_MENU_NONE_IN_BAGS"] }
end

-- A pick-one family (the druid forms): each of them, then None, last and gray as an Off-like choice; one picked at a time.
local function AddPickRows(entries, picks)
	local family = picks[1].pickOne
	local any = false
	for _, entry in ipairs(picks) do
		any = any or BuffDuty.SelfItemOn(entry.key)
	end
	for _, entry in ipairs(picks) do
		local key = entry.key
		entries[#entries + 1] = {
			kind = "choice",
			left = (" |T%s:0|t %s"):format(
				C_Spell.GetSpellTexture(entry.ids[1]) or ns.QUESTION_MARK_ICON,
				entry.spellName
			),
			selected = BuffDuty.SelfItemOn(key),
			onClick = function()
				BuffDuty.PickSelfItem(picks, family, key)
			end,
		}
	end
	entries[#entries + 1] = {
		kind = "choice",
		left = L["BUFF_DUTY_MENU_PICK_NONE"],
		leftColor = "MUTED",
		selected = not any,
		onClick = function()
			BuffDuty.PickSelfItem(picks, family, nil)
		end,
	}
end

-- Your class's spells of one Self-Buffs type, under the type's name.
local function AddSpellRows(entries, selfType)
	SectionHeader(entries, BuffDuty.SelfTypeName(selfType))
	local category = BuffDuty.PlayerSelfCategory()
	local any = false
	local picks = {}
	for _, entry in ipairs(category and ns.SortedEntries(category.entries) or {}) do
		if entry.selfType == selfType and entry.pickOne then
			picks[#picks + 1] = entry
		elseif entry.selfType == selfType then
			local key = entry.key
			entries[#entries + 1] = IconToggle(
				C_Spell.GetSpellTexture(entry.ids[1]),
				entry.spellName,
				BuffDuty.SelfItemOn(key),
				function(value)
					BuffDuty.SetSelfItemOn(key, value)
				end
			)
			any = true
		end
	end
	if picks[1] then
		AddPickRows(entries, picks)
		any = true
	end
	if not any then
		entries[#entries + 1] = { kind = "note", left = L["BUFF_DUTY_MENU_NO_SPELLS"] }
	end
end

-- Off Options' Self-Buffs line: each of your class's types, A to Z, opening its own menu.
local function SelfTypeEntries()
	local entries = {}
	local category = BuffDuty.PlayerSelfCategory()
	for _, selfType in ipairs(category and BuffDuty.SelfTypes(category) or {}) do
		local row = BuffDuty.SelfTypeRow(selfType.id)
		entries[#entries + 1] = Toggle(selfType.name, BuffDuty.RowOn(row), function(value)
			BuffDuty.SetRowOn(row, value)
		end, "cat:self:" .. selfType.id)
	end
	if not entries[1] then
		entries[1] = { kind = "note", left = L["BUFF_DUTY_MENU_NO_SPELLS"] }
	end
	return entries
end

--------------------------------------------------------------------------------
-- A Heading's Menu
--------------------------------------------------------------------------------

-- A line naming a category opens a group of rows, so it's a heading: gold, then the arrow (Style Guide → MENUS → Rows).
local function CategoryLine(label, submenu)
	return { kind = "value", left = label, leftColor = "TITLE", submenu = submenu }
end

-- Off the window's Self-Buffs heading: each of your class's types, A to Z, opening its own menu.
local function SelfHeadingEntries()
	local entries = {}
	local category = BuffDuty.PlayerSelfCategory()
	for _, selfType in ipairs(category and BuffDuty.SelfTypes(category) or {}) do
		entries[#entries + 1] = CategoryLine(selfType.name, "cat:self:" .. selfType.id)
	end
	if not entries[1] then
		entries[1] = { kind = "note", left = L["BUFF_DUTY_MENU_NO_SPELLS"] }
	end
	return entries
end

local function Carried(entry)
	for _, item in ipairs(entry.items or {}) do
		if GetItemCount(item.id) > 0 then
			return true
		end
	end
	return false
end

-- Off the Weapon Buffs heading: each hand your class is offered, and each hand the window shows for an item you carry.
local function WeaponHeadingEntries()
	local entries = {}
	local _, playerClass = UnitClass("player")
	local listed = {}
	for _, hand in ipairs(ns.BUFF_DUTY_WEAPON_HANDS and ns.BUFF_DUTY_WEAPON_HANDS[playerClass] or {}) do
		listed[hand] = true
	end
	for _, weaponHand in ipairs(BuffDuty.weaponBuffs or {}) do
		for _, pick in ipairs(weaponHand.picks or {}) do
			if (pick.ranks and pick.ranks[1]) or Carried(pick) then
				listed[weaponHand.hand] = true
				break
			end
		end
	end
	for _, hand in ipairs(Data.WEAPON_HAND_ORDER) do
		if listed[hand] then
			entries[#entries + 1] = CategoryLine(ns.WEAPON_HAND_LABELS[hand], "cat:weapons:" .. hand)
		end
	end
	return entries
end

local CONSUMABLE_ROWS = { "food", "scrolls", "mageScrolls", "elixirs", "other" }

-- Off the Consumables heading: Well Fed, Scrolls, Mage Scrolls, Flasks & Elixirs and Other Buffs.
local function ConsumableHeadingEntries()
	local entries = {}
	for _, row in ipairs(CONSUMABLE_ROWS) do
		if BuffDuty.RowExists(row) then
			entries[#entries + 1] = CategoryLine(CategoryName(row), "cat:" .. row)
		end
	end
	return entries
end

local HEADING_ENTRIES = {
	self = SelfHeadingEntries,
	weapons = WeaponHeadingEntries,
	consumables = ConsumableHeadingEntries,
}

--[[
    Well Fed: every buff food in your bags the Food macro could eat
    (ns.carriedBuffFoods), each on unless turned off (buffFoodOff). The
    window offers the best one left on, so turning one off hands its place
    to the next; a change asks the macros for a bag scan, which picks the
    food again and redraws the window. Then, under Food Macro, the Food &
    Drinks page's Eat Buff Food When Missing Well Fed and, under it and only
    while it's on, Eat Buff Food When Already Well Fed, which change only what
    the macros eat, never what the window offers.
]]
local function AddFoodRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local foods = {}
	for itemId in pairs(ns.carriedBuffFoods or {}) do
		foods[#foods + 1] = { id = itemId, name = ItemName(itemId) }
	end
	table.sort(foods, ByName)
	local off = Settings().buffFoodOff
	for _, food in ipairs(foods) do
		entries[#entries + 1] = ItemToggle(food.id, food.name, off, true)
	end
	if not foods[1] then
		NoneInBags(entries)
	end
	SectionHeader(entries, L["NOTE_MACRO_FOOD"])
	entries[#entries + 1] = Toggle(
		L["OPTIONS_BUFF_FOOD_WHEN_MISSING"],
		ns.db.profile.useBuffFoodWhenMissing,
		function(value)
			ns.ToggleMacroSetting("useBuffFoodWhenMissing", value)
		end
	)
	if ns.db.profile.useBuffFoodWhenMissing then
		entries[#entries + 1] = Toggle(
			SUB_OPTION_PAD .. L["OPTIONS_BUFF_FOOD_WHEN_FED"],
			ns.db.profile.useBuffFoodWhenFed,
			function(value)
				ns.ToggleMacroSetting("useBuffFoodWhenFed", value)
			end
		)
	end
end

--[[
    The kinds of scroll, named as the Scrolls page names them. scrollTypes
    is on the AceDB profile: which scrolls are worth reading differs from
    character to character (a README-Notes exception). The window and the
    Readiness Report both keep to them.
]]
local SCROLL_TYPES = {
	{ "Agility", SPELL_STAT2_NAME },
	{ "Intellect", SPELL_STAT4_NAME },
	{ "Protection", L["OPTIONS_SCROLL_PROTECTION"] },
	{ "Spirit", SPELL_STAT5_NAME },
	{ "Stamina", SPELL_STAT3_NAME },
	{ "Strength", SPELL_STAT1_NAME },
}
ns.SCROLL_TYPE_LABELS = SCROLL_TYPES

--[[
    Scrolls: every kind, carried or not, each On or Off, since the window
    reads the best scroll of each kind left on in your bags; then the scrolls
    in your bags, each on unless turned off here (scrollOff), whatever the
    Ignore List says.
]]
local function AddScrollRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_SCROLL_TYPES"])
	local types = ns.db.profile.scrollTypes
	local iconFor = {}
	for itemId, scrollType in pairs(ns.SCROLL_ITEM_LOOKUP or {}) do
		iconFor[scrollType] = iconFor[scrollType] or ItemIcon(itemId)
	end
	for _, scroll in ipairs(SCROLL_TYPES) do
		local key, label = scroll[1], scroll[2] or scroll[1]
		entries[#entries + 1] = IconToggle(iconFor[key], label, types and types[key], function(value)
			types[key] = value
			ns.RequestUpdate()
		end)
	end

	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local scrolls = {}
	for itemId, scrollType in pairs(ns.SCROLL_ITEM_LOOKUP or {}) do
		if scrollType ~= "Mage" and GetItemCount(itemId) > 0 then
			scrolls[#scrolls + 1] = { id = itemId, name = ItemName(itemId) }
		end
	end
	table.sort(scrolls, ByName)
	local off = Settings().scrollOff
	for _, scroll in ipairs(scrolls) do
		entries[#entries + 1] = ItemToggle(scroll.id, scroll.name, off)
	end
	if not scrolls[1] then
		NoneInBags(entries)
	end
end

--[[
    Mage Scrolls: the Mage scrolls in your bags, each on unless turned off
    here (scrollOff, shared with Scrolls), whatever the Ignore List says.
]]
local function AddMageScrollRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local scrolls = {}
	for _, entry in ipairs(ns.MAGE_SCROLL_DATA or {}) do
		if GetItemCount(entry[1]) > 0 then
			scrolls[#scrolls + 1] = { id = entry[1], name = ItemName(entry[1]) }
		end
	end
	table.sort(scrolls, ByName)
	local off = Settings().scrollOff
	for _, scroll in ipairs(scrolls) do
		entries[#entries + 1] = ItemToggle(scroll.id, scroll.name, off)
	end
	if not scrolls[1] then
		NoneInBags(entries)
	end
end

-- Flasks & Elixirs: every elixir in your bags, whatever the Ignore List says, each on unless turned off here (elixirOff).
local function AddElixirRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local off = Settings().elixirOff
	local elixirs = BuffDuty.CarriedElixirs()
	for _, elixir in ipairs(elixirs) do
		entries[#entries + 1] = ItemToggle(elixir.itemId, ItemName(elixir.itemId), off)
	end
	if not elixirs[1] then
		NoneInBags(entries)
	end
end

local function AddOtherRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local any = false
	for _, entry in ipairs(BuffDuty.selfItemEntries) do
		if entry.itemId and GetItemCount(entry.itemId) > 0 then
			local key, name = entry.key, ItemName(entry.itemId)
			entries[#entries + 1] = IconToggle(
				ItemIcon(entry.itemId),
				QualityName(entry.itemId, name),
				BuffDuty.SelfItemOn(key),
				function(value)
					BuffDuty.SetSelfItemOn(key, value)
				end
			)
			any = true
		end
	end
	if not any then
		NoneInBags(entries)
	end
end

--------------------------------------------------------------------------------
-- Weapon Buffs
--------------------------------------------------------------------------------

local function WeaponName(entry)
	local id = entry.ids[1]
	if entry.items then
		return C_Item.GetItemInfo(id) or L["LOADING_ITEM"]:format(id)
	end
	return C_Spell.GetSpellName(id) or L["TRACKED_SPELL_PENDING"]:format(id)
end

local function WeaponIcon(entry)
	if entry.items then
		return ItemIcon(entry.ids[1])
	end
	return C_Spell.GetSpellTexture(entry.ids[1])
end

--[[
    A choice is ticked per hand on the page. From a hand's line it's that
    hand's tick; from Options, one switch for every hand it can go on: on
    while any hand has it, and a flip sets them all.
]]
local function WeaponRow(entry, list, hands, handKey)
	local name = WeaponName(entry)
	local on = false
	for _, hand in ipairs(hands) do
		if BuffDuty.WeaponChoiceOn(list, handKey(hand), entry.key) then
			on = true
		end
	end
	if entry.items then
		name = QualityName(entry.ids[1], name)
	end
	return IconToggle(WeaponIcon(entry), name, on, function(value)
		for _, hand in ipairs(hands) do
			local key = handKey(hand)
			list[key] = list[key] or {}
			list[key][entry.key] = value
		end
	end)
end

local function HandsFor(hands, hand)
	if not hand then
		return hands
	end
	return tContains(hands, hand) and { hand } or {}
end

--[[
    Your class's choices (a rogue's poisons, a shaman's imbues, a warlock's
    stones on WoW Forever), every one whatever you carry, under the class's
    name: the window uses the best rank of each in your bags. Then the oils,
    stones and lures in your bags.
]]
local function AddWeaponRows(entries, hand)
	local _, playerClass = UnitClass("player")
	local classHands = HandsFor(ns.BUFF_DUTY_WEAPON_HANDS and ns.BUFF_DUTY_WEAPON_HANDS[playerClass] or {}, hand)
	local spells, items = {}, {}
	local coldIds = {}
	if classHands[1] then
		for _, entry in ipairs(BuffDuty.weaponEntries or {}) do
			if entry.row.class == playerClass then
				spells[#spells + 1] = { entry = entry, name = WeaponName(entry), id = entry.ids[1] }
				if entry.items and not C_Item.GetItemInfo(entry.ids[1]) then
					coldIds[#coldIds + 1] = entry.ids[1]
				end
			end
		end
	end
	if coldIds[1] then
		ns.WarmItemCache(coldIds, "BuffDutyWeaponMenu", function()
			if menu then
				menu:Refresh()
			end
		end)
	end
	for _, entry in ipairs(BuffDuty.weaponItemEntries or {}) do
		local hands = HandsFor(Data.WEAPON_ITEM_KIND_HANDS[entry.kind] or Data.WEAPON_HAND_ORDER, hand)
		if hands[1] and Carried(entry) then
			items[#items + 1] = { entry = entry, name = WeaponName(entry), id = entry.ids[1], hands = hands }
		end
	end
	table.sort(spells, ByName)
	table.sort(items, ByName)

	if spells[1] then
		SectionHeader(entries, LOCALIZED_CLASS_NAMES_MALE[playerClass] or playerClass)
		for _, spell in ipairs(spells) do
			entries[#entries + 1] = WeaponRow(spell.entry, Settings().weaponPicks, classHands, function(each)
				return playerClass .. "_" .. each
			end)
		end
	end
	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	for _, item in ipairs(items) do
		entries[#entries + 1] = WeaponRow(item.entry, Settings().weaponItems, item.hands, function(each)
			return each
		end)
	end
	if not items[1] then
		NoneInBags(entries)
	end
end

--------------------------------------------------------------------------------
-- A Category's Menu
--------------------------------------------------------------------------------

local ITEM_ROWS = {
	food = AddFoodRows,
	scrolls = AddScrollRows,
	mageScrolls = AddMageScrollRows,
	elixirs = AddElixirRows,
	other = AddOtherRows,
}

-- `sub` is a hand for Weapon Buffs, a type for Self-Buffs; a type keeps its own settings, under its own key.
local function CategoryEntries(row, sub)
	local hand = row == "weapons" and sub or nil
	local selfType = row == "self" and sub or nil
	local items = row
	if selfType then
		row = BuffDuty.SelfTypeRow(selfType)
	end
	local settings = Settings()
	local entries = {}
	SectionHeader(entries, L["BUFF_DUTY_MENU_TIMING"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_ROW_WHEN"],
		right = L["BUFF_DUTY_ROW_WHEN_" .. (settings.rowWhen[row] or "ALWAYS")],
		submenu = "when:" .. row,
	}
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_REFRESH"],
		right = ShowText(settings.rowShow[row] or Data.BUFF_DUTY_ROW_SHOW_DEFAULT),
		submenu = "show:" .. row,
	}
	SectionHeader(entries, L["BUFF_DUTY_MENU_EXTRAS"])
	entries[#entries + 1] = Toggle(L["BUFF_DUTY_ROW_KEY"]:format(L["BUFF_KEY"]), BuffDuty.RowOnKey(row), function(value)
		settings.rowKey[row] = value
	end)
	-- Self-Buffs are spells: nothing to run out of.
	if items ~= "self" then
		entries[#entries + 1] = Toggle(L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"], BuffDuty.RowOut(row), function(value)
			settings.rowOut[row] = value
		end)
	end
	entries[#entries + 1] = { kind = "spacer" }
	if items == "weapons" then
		AddWeaponRows(entries, hand)
	elseif items == "self" then
		AddSpellRows(entries, selfType)
	else
		ITEM_ROWS[items](entries)
	end
	return entries
end

local function WhenEntries(row)
	local entries = {}
	local current = Settings().rowWhen[row]
	for _, value in ipairs(Data.BUFF_DUTY_ROW_WHEN_ORDER) do
		entries[#entries + 1] = {
			kind = "choice",
			left = L["BUFF_DUTY_ROW_WHEN_" .. value],
			selected = value == current,
			onClick = function()
				Settings().rowWhen[row] = value
			end,
		}
	end
	return entries
end

-- A list of values: the minutes on the right, most to least, then a spacer, then When Missing (0) last (Style Guide → MENUS → Rows).
local function ShowEntries(row)
	local entries = {}
	local current = Settings().rowShow[row]
	local function Add(minutes)
		entries[#entries + 1] = {
			kind = "choice",
			right = ShowText(minutes),
			selected = minutes == current,
			onClick = function()
				Settings().rowShow[row] = minutes
			end,
		}
	end
	-- The data lists them most to least already.
	for _, minutes in ipairs(Data.BUFF_DUTY_ROW_SHOW_CHOICES) do
		if minutes > 0 then
			Add(minutes)
		end
	end
	entries[#entries + 1] = { kind = "spacer" }
	Add(0)
	return entries
end

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

local function SettingToggle(key, label, submenu)
	return Toggle(label, Settings()[key], function(value)
		Settings()[key] = value
	end, submenu)
end

local function TargetEntries()
	return {
		SettingToggle("targetNPCs", L["BUFF_DUTY_TARGET_NPCS"]),
		SettingToggle("askTarget", L["BUFF_DUTY_ASK_TARGET"]),
		SettingToggle("targetRefreshHalf", L["BUFF_DUTY_TARGET_REFRESH_HALF"]),
	}
end

local function FontText(name)
	if not name or name == Data.BUFF_DUTY_FONT_DEFAULT or not LSM:IsValid("font", name) then
		return L["BUFF_DUTY_MENU_FONT_DEFAULT"]
	end
	return name
end

-- The client's own duration string, so "3 Minutes" reads right in every locale.
local function RefreshText(minutes)
	return D_MINUTES:format(minutes)
end

-- A list of values: each on the right, most to least (Style Guide → MENUS → Rows), as are Opacity's and Font Size's.
local function RefreshEntries()
	local entries = {}
	local current = Settings().refreshMinutes
	local choices = Data.BUFF_DUTY_REFRESH_CHOICES
	for index = #choices, 1, -1 do
		local minutes = choices[index]
		entries[#entries + 1] = {
			kind = "choice",
			right = RefreshText(minutes),
			selected = minutes == current,
			onClick = function()
				Settings().refreshMinutes = minutes
			end,
		}
	end
	return entries
end

local function AudienceText(value)
	return L["BUFF_DUTY_AUDIENCE_" .. value]
end

-- Your class's group buffs, as the Group Buffs page lists them, each with who it's offered to.
local function PlayerGroupBuffs()
	local _, playerClass = UnitClass("player")
	for _, category in ipairs(ns.buffDutyCategories or {}) do
		if category.id == playerClass then
			return ns.SortedEntries(category.entries)
		end
	end
	return {}
end

local function GroupBuffEntries()
	local entries = {}
	local audience = Settings().audience
	for _, entry in ipairs(PlayerGroupBuffs()) do
		local value = audience[entry.key] or "OFF"
		entries[#entries + 1] = {
			kind = "value",
			left = (" |T%s:0|t %s"):format(
				C_Spell.GetSpellTexture(entry.ids[1]) or ns.QUESTION_MARK_ICON,
				entry.spellName
			),
			right = AudienceText(value),
			rightColor = value == "OFF" and "MUTED" or nil,
			submenu = "audience:" .. entry.key,
		}
	end
	return entries
end

local function AudienceEntries(key)
	local entries = {}
	local current = Settings().audience[key] or "OFF"
	for _, value in ipairs(Data.BUFF_AUDIENCE_ORDER) do
		entries[#entries + 1] = {
			kind = "choice",
			left = AudienceText(value),
			selected = value == current,
			onClick = function()
				Settings().audience[key] = value
			end,
		}
	end
	return entries
end

local function OpacityText(percent)
	return L["BUFF_DUTY_MENU_OPACITY_PERCENT"]:format(percent)
end

--[[
    Window Opacity's flyout: 0% to 100%, the one picked checked. Only the
    window's background changes. Hovering a choice shows it on the window
    (preview) until the cursor leaves the flyout, which puts the saved one
    back; a click keeps it.
]]
local function OpacityEntries()
	local entries = {}
	local current = Settings().windowOpacity
	local choices = Data.BUFF_DUTY_OPACITY_CHOICES
	for index = #choices, 1, -1 do
		local percent = choices[index]
		entries[#entries + 1] = {
			kind = "choice",
			right = OpacityText(percent),
			selected = percent == current,
			preview = percent,
			onClick = function()
				Settings().windowOpacity = percent
			end,
		}
	end
	return entries
end

-- The game's own font first, then every font registered through SharedMedia, by name; a hovered one previews as Opacity's does.
local function FontEntries()
	local entries = {}
	local current = Settings().font or Data.BUFF_DUTY_FONT_DEFAULT
	local function Add(name, label)
		entries[#entries + 1] = {
			kind = "choice",
			left = label,
			selected = name == current,
			previewFont = name,
			onClick = function()
				Settings().font = name
				ns.ApplyBuffDutyFont()
			end,
		}
	end
	Add(Data.BUFF_DUTY_FONT_DEFAULT, L["BUFF_DUTY_MENU_FONT_DEFAULT"])
	for _, name in ipairs(LSM:List("font")) do
		Add(name, name)
	end
	return entries
end

local function FontSizeEntries()
	local entries = {}
	local current = Settings().fontSize
	local choices = Data.BUFF_DUTY_FONT_SIZE_CHOICES
	for index = #choices, 1, -1 do
		local size = choices[index]
		entries[#entries + 1] = {
			kind = "choice",
			right = tostring(size),
			selected = size == current,
			previewSize = size,
			onClick = function()
				Settings().fontSize = size
				ns.ApplyBuffDutyFont()
			end,
		}
	end
	return entries
end

-- { setting, label, submenu }, in the Buff Duty page's order.
local OTHER_PLAYERS = {
	{ "askOtherClasses", "BUFF_DUTY_ASK_OTHERS" },
	{ "targetEnabled", "BUFF_DUTY_TARGET_ENABLE", "target" },
	{ "favorEnabled", "BUFF_DUTY_FAVOR_ENABLE" },
	{ "buffPvPFlagged", "BUFF_DUTY_BUFF_PVP_FLAGGED" },
}

local function OptionsEntries()
	local entries = {}
	SectionHeader(entries, L["BUFF_DUTY_SHOW_HEADER"])
	for _, row in ipairs(Data.BUFF_DUTY_ROWS) do
		if BuffDuty.RowExists(row) then
			entries[#entries + 1] = Toggle(CategoryName(row), BuffDuty.RowOn(row), function(value)
				BuffDuty.SetRowOn(row, value)
			end, row == "self" and "selftypes" or "cat:" .. row)
		end
	end
	SectionHeader(entries, L["BUFF_DUTY_MENU_OTHER_PLAYERS"])
	for _, row in ipairs(OTHER_PLAYERS) do
		entries[#entries + 1] = SettingToggle(row[1], L[row[2]], row[3])
	end
	-- Refresh Under and who gets each group buff; Count as Tanks stays on the Group Buffs page, a row per class.
	SectionHeader(entries, L["BUFF_DUTY_MENU_PARTY_OR_RAID"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_REFRESH_GROUP"],
		right = RefreshText(Settings().refreshMinutes),
		submenu = "refresh",
	}
	if PlayerGroupBuffs()[1] then
		entries[#entries + 1] = {
			kind = "value",
			left = L["BUFF_DUTY_TRACKED_HEADER"],
			leftColor = "TITLE",
			submenu = "groupbuffs",
		}
	end
	-- Which raid groups the window watches (you are always kept), then, under Raid Players, whether it skips players who aren't connected.
	SectionHeader(entries, L["BUFF_DUTY_MENU_RAID_GROUPS"])
	local raidGroups = Settings().raidGroups
	for subgroup = 1, 8 do
		entries[#entries + 1] = Toggle(
			L["BUFF_DUTY_MENU_GROUP_NUMBER"]:format(subgroup),
			raidGroups[subgroup] ~= false,
			function(value)
				raidGroups[subgroup] = value
			end
		)
	end
	SectionHeader(entries, L["BUFF_DUTY_MENU_RAID_PLAYERS"])
	entries[#entries + 1] = SettingToggle("skipOffline", L["BUFF_DUTY_MENU_SKIP_OFFLINE"])
	SectionHeader(entries, L["BUFF_DUTY_HEADER"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_OPACITY"],
		right = OpacityText(Settings().windowOpacity),
		submenu = "opacity",
	}
	-- The chosen font's name, or Game Default when it's the game's own or no longer installed.
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_FONT"],
		right = FontText(Settings().font),
		submenu = "font",
	}
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_FONT_SIZE"],
		right = tostring(Settings().fontSize),
		submenu = "fontsize",
	}
	entries[#entries + 1] = SettingToggle("macroReminder", L["BUFF_DUTY_MENU_MACRO_REMINDER"])
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	entries[#entries + 1] = {
		kind = "action",
		left = L["BUFF_DUTY_MENU_ALL_SETTINGS"],
		leftColor = "INFO",
		closes = true,
		onClick = function()
			ns.HideMenu() -- The mini-map menu, when it opened from there
			ns:OpenOptionsPanel("BuffDuty")
		end,
	}
	return entries
end

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

--[[
    Keys: "options", "selftypes", "heading:<self|weapons|consumables>",
    "cat:<row>", "cat:weapons:<hand>", "cat:self:<type>", "when:<row>",
    "show:<row>", "target", "opacity", "font", "fontsize", "refresh", "groupbuffs",
    "audience:<buff key>".
]]
local function EntriesFor(key)
	if key == "options" then
		return OptionsEntries()
	elseif key == "selftypes" then
		return SelfTypeEntries()
	elseif key == "target" then
		return TargetEntries()
	elseif key == "opacity" then
		return OpacityEntries()
	elseif key == "font" then
		return FontEntries()
	elseif key == "fontsize" then
		return FontSizeEntries()
	elseif key == "refresh" then
		return RefreshEntries()
	elseif key == "groupbuffs" then
		return GroupBuffEntries()
	end
	local kind, row, hand = strsplit(":", key)
	if kind == "heading" then
		return HEADING_ENTRIES[row] and HEADING_ENTRIES[row]() or {}
	elseif kind == "audience" then
		return AudienceEntries(key:sub(#"audience:" + 1))
	elseif kind == "cat" then
		return CategoryEntries(row, hand)
	elseif kind == "when" then
		return WhenEntries(row)
	elseif kind == "show" then
		return ShowEntries(row)
	end
	return {}
end

local flyouts = setmetatable({}, {
	__index = function(_, key)
		return function()
			return EntriesFor(key)
		end
	end,
})

local previewPanel, fontPreviewed

-- A font change measures the window again, so the font goes back only where one was previewed.
local function EndPreview()
	if previewPanel then
		previewPanel = nil
		ns.ApplyBuffDutyOpacity()
		if fontPreviewed then
			fontPreviewed = false
			ns.ApplyBuffDutyFont()
		end
	end
end

local function OnEnterRow(row, entry)
	if entry and entry.preview then
		previewPanel = row:GetParent()
		ns.ApplyBuffDutyOpacity(entry.preview)
	elseif entry and (entry.previewFont or entry.previewSize) then
		previewPanel = row:GetParent()
		fontPreviewed = true
		ns.ApplyBuffDutyFont(entry.previewFont, entry.previewSize)
	else
		EndPreview()
	end
end

-- After a change: the window takes the saved look again, and redraws from the settings.
local function Settle()
	previewPanel = nil
	ns.ApplyBuffDutyOpacity()
	if fontPreviewed then
		fontPreviewed = false
		ns.ApplyBuffDutyFont()
	end
	ns.RefreshBuffDuty()
end

menu = Kit.CreateMenu({
	-- Named so Escape closes it.
	name = ADDON_NAME .. "BuffDutyOptions",
	publish = false,
	-- Each line names the rows it opens (its menuKey), so a redraw shows the open line's rows.
	build = function()
		local anchor = menu.state.anchor
		return EntriesFor(anchor and anchor.menuKey or "options")
	end,
	flyouts = flyouts,
	afterChange = function()
		Settle()
		menu:Refresh()
	end,
})

-- Sub-menus included, so each panel takes the opacity and font previews as the kit makes it.
local function AddPreviews(kitMenu)
	local KitRender = kitMenu.Render
	function kitMenu:Render()
		KitRender(self)
		for _, panel in ipairs(self.panels) do
			panel.onEnterRow = OnEnterRow
		end
	end
	kitMenu.frame:HookScript("OnUpdate", function()
		if previewPanel and not (previewPanel:IsShown() and Kit.IsCursorOver(previewPanel)) then
			EndPreview()
		end
	end)
	kitMenu.frame:HookScript("OnHide", EndPreview)
end

AddPreviews(menu)

--[[
    The mini-map menu's Buff Duty flyout shows these same rows (its flyouts
    fall through to this): each click settles the window as this menu's own
    afterChange does, and the previews come too.
]]
function ns.BuffDutyOptionsEntries(key)
	local entries = EntriesFor(key)
	for index, entry in ipairs(entries) do
		local onClick = entry.onClick
		if onClick then
			local copy = {}
			for field, value in pairs(entry) do
				copy[field] = value
			end
			copy.onClick = function()
				onClick()
				Settle()
			end
			entries[index] = copy
		end
	end
	return entries
end

if ns.minimapMenu then
	AddPreviews(ns.minimapMenu)
end

-- Shared by the window's lines, its Options line and the mini-map menu; it keeps the line it opened from lit.
ns.buffDutyOptionsMenu = menu

--[[
    A window line's menuKey picks its rows: "options" for the Options line, or
    "heading:self", "heading:weapons" or "heading:consumables" for a heading's
    lines. Hover waits the kit's short rest; a click makes the window active
    and opens at once, so a click on an inactive window never takes two.
]]
function ns.HoverBuffDutyLine(row)
	if ns.db and row then
		Kit.HoverRowMenu(row, menu)
	end
end

function ns.ClickBuffDutyLine(row)
	if not (ns.db and row) then
		return
	end
	if row.window then
		Kit.FocusWindow(row.window)
	end
	Kit.OpenRowMenu(row, menu)
end
