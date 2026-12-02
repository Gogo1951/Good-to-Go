local ADDON_NAME, ns = ...
local Data = ns.Data
local L = ns.L

-- Each row is the same setting as on the settings pages, and every change ends in ns.RefreshBuffDuty as a page's does.

local Kit = ns.MenuKit
local LSM = LibStub("LibSharedMedia-3.0")
local BuffDuty = ns.BuffDuty
local GetItemCount = C_Item.GetItemCount

local menu

local function Settings()
	return ns.db.global.buffWindow
end

local function Tooltip(title, body)
	return function(tooltip)
		tooltip:SetText(title, ns.COLORS_RGB.TITLE.r, ns.COLORS_RGB.TITLE.g, ns.COLORS_RGB.TITLE.b, 1, true)
		tooltip:AddLine(body, ns.COLORS_RGB.BODY.r, ns.COLORS_RGB.BODY.g, ns.COLORS_RGB.BODY.b, true)
	end
end

local function Toggle(label, desc, on, set, submenu)
	return {
		kind = "toggle",
		left = label,
		on = on and true or false,
		submenu = submenu,
		tooltip = desc and Tooltip(label, desc) or nil,
		onClick = function()
			set(not on)
		end,
	}
end

local function IconToggle(icon, name, desc, on, set)
	local entry = Toggle((" |T%s:0|t %s"):format(icon or ns.QUESTION_MARK_ICON, name), desc, on, set)
	entry.tooltip = desc and Tooltip(name, desc) or nil
	return entry
end

local function ItemIcon(itemId)
	return itemId and C_Item.GetItemIconByID(itemId) or nil
end

local function ItemName(itemId)
	return C_Item.GetItemNameByID(itemId) or L["LOADING_ITEM"]:format(itemId)
end

-- `rescan` asks the macros for a bag scan, which redraws the window too.
local function ItemToggle(itemId, name, off, rescan)
	local desc = L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"]:format(name)
	return IconToggle(ItemIcon(itemId), name, desc, not off[itemId], function(value)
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

-- A pick-one family (the druid forms): None, then each of them, one picked at a time.
local function AddPickRows(entries, picks)
	local family = picks[1].pickOne
	local any = false
	for _, entry in ipairs(picks) do
		any = any or BuffDuty.SelfItemOn(entry.key)
	end
	entries[#entries + 1] = {
		kind = "choice",
		left = L["BUFF_DUTY_MENU_PICK_NONE"],
		selected = not any,
		onClick = function()
			BuffDuty.PickSelfItem(picks, family, nil)
		end,
	}
	for _, entry in ipairs(picks) do
		local key = entry.key
		entries[#entries + 1] = {
			kind = "choice",
			left = (" |T%s:0|t %s"):format(
				C_Spell.GetSpellTexture(entry.ids[1]) or ns.QUESTION_MARK_ICON,
				entry.spellName
			),
			selected = BuffDuty.SelfItemOn(key),
			tooltip = Tooltip(entry.spellName, L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"]:format(entry.spellName)),
			onClick = function()
				BuffDuty.PickSelfItem(picks, family, key)
			end,
		}
	end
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
			local desc = entry.desc or L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"]:format(entry.spellName)
			entries[#entries + 1] = IconToggle(
				C_Spell.GetSpellTexture(entry.ids[1]),
				entry.spellName,
				desc,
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
		entries[#entries + 1] = Toggle(
			selfType.name,
			L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"],
			BuffDuty.RowOn(row),
			function(value)
				BuffDuty.SetRowOn(row, value)
			end,
			"cat:self:" .. selfType.id
		)
	end
	if not entries[1] then
		entries[1] = { kind = "note", left = L["BUFF_DUTY_MENU_NO_SPELLS"] }
	end
	return entries
end

--------------------------------------------------------------------------------
-- A Heading's Menu
--------------------------------------------------------------------------------

-- A line naming a category, opening its menu: white, then the arrow (Style Guide → MENUS → Rows).
local function CategoryLine(label, submenu)
	return { kind = "value", left = label, leftColor = "TEXT", submenu = submenu }
end

-- Off the window's Self-Buffs heading: each of your class's types, A to Z, on or off.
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

local CONSUMABLE_ROWS = { "food", "scrolls", "elixirs", "other" }

-- Off the Consumables heading: Well Fed, Scrolls, Flasks & Elixirs and Other Buffs.
local function ConsumableHeadingEntries()
	local entries = {}
	for _, row in ipairs(CONSUMABLE_ROWS) do
		if BuffDuty.RowExists(row) then
			-- Each opens a group of rows, so gold like Group Buffs (Style Guide → MENUS → Rows).
			local line = CategoryLine(CategoryName(row), "cat:" .. row)
			line.leftColor = "TITLE"
			entries[#entries + 1] = line
		end
	end
	return entries
end

local HEADING_ENTRIES = {
	self = SelfHeadingEntries,
	weapons = WeaponHeadingEntries,
	consumables = ConsumableHeadingEntries,
}

-- The window offers the best food left on, so turning one off hands its place to the next.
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
	local wellFed = ns.GetWellFedName()
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = Toggle(
		L["OPTIONS_BUFF_FOOD_WHEN_FED"],
		L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"]:format(wellFed),
		ns.db.profile.useBuffFoodWhenFed,
		function(value)
			ns.ToggleMacroSetting("useBuffFoodWhenFed", value)
		end
	)
end

--[[
    scrollTypes is on the profile: which scrolls are worth reading differs
    from character to character (a README-Notes exception).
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

-- Every kind, carried or not: the window reads the best of each kind in your bags. Then the carried scrolls, whatever the Ignore List says.
local function AddScrollRows(entries)
	SectionHeader(entries, L["BUFF_DUTY_SCROLL_TYPES"])
	local types = ns.db.profile.scrollTypes
	local iconFor = {}
	for itemId, scrollType in pairs(ns.SCROLL_ITEM_LOOKUP or {}) do
		iconFor[scrollType] = iconFor[scrollType] or ItemIcon(itemId)
	end
	for _, scroll in ipairs(SCROLL_TYPES) do
		local key, label = scroll[1], scroll[2] or scroll[1]
		entries[#entries + 1] = IconToggle(
			iconFor[key],
			label,
			L["OPTIONS_BUFF_TYPE_DESCRIPTION"]:format(label),
			types and types[key],
			function(value)
				types[key] = value
				ns.RequestUpdate()
			end
		)
	end

	SectionHeader(entries, L["BUFF_DUTY_MENU_IN_YOUR_BAGS"])
	local scrolls = {}
	for itemId in pairs(ns.SCROLL_ITEM_LOOKUP or {}) do
		if GetItemCount(itemId) > 0 then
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

-- Whatever the Ignore List says.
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
			local desc = L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"]:format(name)
			entries[#entries + 1] = IconToggle(
				ItemIcon(entry.itemId),
				name,
				desc,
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

-- From Options, one switch for every hand: on while any hand has it, and a flip sets them all.
local function WeaponRow(entry, list, hands, handKey)
	local name = WeaponName(entry)
	local on = false
	for _, hand in ipairs(hands) do
		if BuffDuty.WeaponChoiceOn(list, handKey(hand), entry.key) then
			on = true
		end
	end
	local desc = L["BUFF_DUTY_MENU_WEAPON_DESCRIPTION_FORMAT"]:format(name)
	return IconToggle(WeaponIcon(entry), name, desc, on, function(value)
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

-- Your class's choices whatever you carry: the window uses the best rank of each in your bags.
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
	entries[#entries + 1] = Toggle(
		L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"],
		L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"],
		BuffDuty.RowOn(row),
		function(value)
			BuffDuty.SetRowOn(row, value)
		end
	)
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_ROW_WHEN"],
		leftColor = "TEXT",
		right = L["BUFF_DUTY_ROW_WHEN_" .. (settings.rowWhen[row] or "ALWAYS")],
		submenu = "when:" .. row,
		tooltip = Tooltip(L["BUFF_DUTY_ROW_WHEN"], L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"]),
	}
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_REFRESH"],
		leftColor = "TEXT",
		right = ShowText(settings.rowShow[row] or Data.BUFF_DUTY_ROW_SHOW_DEFAULT),
		submenu = "show:" .. row,
		tooltip = Tooltip(L["BUFF_DUTY_REFRESH"], L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"]),
	}
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = Toggle(
		L["BUFF_DUTY_ROW_KEY"]:format(L["BUFF_KEY"]),
		L["BUFF_DUTY_ROW_KEY_DESCRIPTION"]:format(L["BUFF_KEY"]),
		BuffDuty.RowOnKey(row),
		function(value)
			settings.rowKey[row] = value
		end
	)
	-- Self-Buffs are spells: nothing to run out of.
	if items ~= "self" then
		entries[#entries + 1] = Toggle(
			L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"],
			L["BUFF_DUTY_ROW_OUT_DESCRIPTION"],
			BuffDuty.RowOut(row),
			function(value)
				settings.rowOut[row] = value
			end
		)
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

local function ShowEntries(row)
	local entries = {}
	local current = Settings().rowShow[row]
	for _, minutes in ipairs(Data.BUFF_DUTY_ROW_SHOW_CHOICES) do
		entries[#entries + 1] = {
			kind = "choice",
			left = ShowText(minutes),
			selected = minutes == current,
			onClick = function()
				Settings().rowShow[row] = minutes
			end,
		}
	end
	return entries
end

--------------------------------------------------------------------------------
-- Options
--------------------------------------------------------------------------------

local function SettingToggle(key, label, desc, submenu)
	return Toggle(label, desc, Settings()[key], function(value)
		Settings()[key] = value
	end, submenu)
end

local function TargetEntries()
	return {
		SettingToggle("targetNPCs", L["BUFF_DUTY_TARGET_NPCS"], L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"]),
		SettingToggle("askTarget", L["BUFF_DUTY_ASK_TARGET"], L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"]),
		SettingToggle(
			"targetRefreshHalf",
			L["BUFF_DUTY_TARGET_REFRESH_HALF"],
			L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"]
		),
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

local function RefreshEntries()
	local entries = {}
	local current = Settings().refreshMinutes
	for _, minutes in ipairs(Data.BUFF_DUTY_REFRESH_CHOICES) do
		entries[#entries + 1] = {
			kind = "choice",
			left = RefreshText(minutes),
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
			tooltip = Tooltip(entry.spellName, L["BUFF_DUTY_AUDIENCE_DESCRIPTION"]:format(entry.spellName)),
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

-- A hovered choice previews on the window until the cursor leaves the flyout; a click keeps it.
local function OpacityEntries()
	local entries = {}
	local current = Settings().windowOpacity
	for _, percent in ipairs(Data.BUFF_DUTY_OPACITY_CHOICES) do
		entries[#entries + 1] = {
			kind = "choice",
			left = OpacityText(percent),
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
	for _, size in ipairs(Data.BUFF_DUTY_FONT_SIZE_CHOICES) do
		entries[#entries + 1] = {
			kind = "choice",
			left = tostring(size),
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

-- { setting, label, description, submenu }, in the Buff Duty page's order.
local OTHER_PLAYERS = {
	{ "askOtherClasses", "BUFF_DUTY_ASK_OTHERS", "BUFF_DUTY_ASK_OTHERS_DESCRIPTION" },
	{ "targetEnabled", "BUFF_DUTY_TARGET_ENABLE", "BUFF_DUTY_TARGET_ENABLE_DESCRIPTION", "target" },
	{ "favorEnabled", "BUFF_DUTY_FAVOR_ENABLE", "BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION" },
	{ "buffPvPFlagged", "BUFF_DUTY_BUFF_PVP_FLAGGED", "BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION" },
}

local function OptionsEntries()
	local entries = {}
	SectionHeader(entries, L["BUFF_DUTY_SHOW_HEADER"])
	for _, row in ipairs(Data.BUFF_DUTY_ROWS) do
		if BuffDuty.RowExists(row) then
			entries[#entries + 1] = Toggle(
				CategoryName(row),
				L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"],
				BuffDuty.RowOn(row),
				function(value)
					BuffDuty.SetRowOn(row, value)
				end,
				row == "self" and "selftypes" or "cat:" .. row
			)
		end
	end
	SectionHeader(entries, L["BUFF_DUTY_MENU_OTHER_PLAYERS"])
	for _, row in ipairs(OTHER_PLAYERS) do
		entries[#entries + 1] = SettingToggle(row[1], L[row[2]], L[row[3]], row[4])
	end
	-- Refresh Under and who gets each group buff; Count as Tanks stays on the Group Buffs page, a row per class.
	SectionHeader(entries, L["BUFF_DUTY_MENU_PARTY_OR_RAID"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_REFRESH"],
		leftColor = "TEXT",
		right = RefreshText(Settings().refreshMinutes),
		submenu = "refresh",
		tooltip = Tooltip(L["BUFF_DUTY_REFRESH"], L["BUFF_DUTY_REFRESH_DESCRIPTION"]),
	}
	if PlayerGroupBuffs()[1] then
		entries[#entries + 1] = {
			kind = "value",
			left = L["BUFF_DUTY_TRACKED_HEADER"],
			leftColor = "TITLE",
			submenu = "groupbuffs",
		}
	end
	SectionHeader(entries, L["BUFF_DUTY_HEADER"])
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_OPACITY"],
		right = OpacityText(Settings().windowOpacity),
		submenu = "opacity",
		tooltip = Tooltip(L["BUFF_DUTY_MENU_OPACITY"], L["BUFF_DUTY_MENU_OPACITY_DESCRIPTION"]),
	}
	-- The chosen font's name, or Game Default when it's the game's own or no longer installed.
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_FONT"],
		right = FontText(Settings().font),
		submenu = "font",
		tooltip = Tooltip(L["BUFF_DUTY_MENU_FONT"], L["BUFF_DUTY_MENU_FONT_DESCRIPTION"]),
	}
	entries[#entries + 1] = {
		kind = "value",
		left = L["BUFF_DUTY_MENU_FONT_SIZE"],
		right = tostring(Settings().fontSize),
		submenu = "fontsize",
		tooltip = Tooltip(L["BUFF_DUTY_MENU_FONT_SIZE"], L["BUFF_DUTY_MENU_FONT_SIZE_DESCRIPTION"]),
	}
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	entries[#entries + 1] = {
		kind = "action",
		left = L["BUFF_DUTY_MENU_ALL_SETTINGS"],
		leftColor = "INFO",
		closes = true,
		tooltip = Tooltip(L["BUFF_DUTY_MENU_ALL_SETTINGS"], L["BUFF_DUTY_MENU_ALL_SETTINGS_DESCRIPTION"]),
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

local rootKey = "options"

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

menu = Kit.CreateMenu({
	-- Named so Escape closes it.
	name = ADDON_NAME .. "BuffDutyOptions",
	publish = false,
	build = function()
		return EntriesFor(rootKey)
	end,
	flyouts = flyouts,
	afterChange = function()
		previewPanel = nil
		ns.ApplyBuffDutyOpacity()
		if fontPreviewed then
			fontPreviewed = false
			ns.ApplyBuffDutyFont()
		end
		ns.RefreshBuffDuty()
		menu:Refresh()
	end,
})

-- Sub-menus included, so each panel takes the opacity and font previews as the kit makes it.
local KitRender = menu.Render
function menu:Render()
	KitRender(self)
	for _, panel in ipairs(self.panels) do
		panel.onEnterRow = OnEnterRow
	end
end

menu.frame:HookScript("OnUpdate", function()
	if previewPanel and not (previewPanel:IsShown() and Kit.IsCursorOver(previewPanel)) then
		EndPreview()
	end
end)

menu.frame:HookScript("OnHide", EndPreview)

-- Shared by the window's lines, its Options line and the mini-map menu; it keeps the line it opened from lit.
ns.buffDutyOptionsMenu = menu

local function Open(owner, key)
	if not ns.db or not owner then
		return
	end
	rootKey = key
	Kit.OpenRowMenu(owner, menu)
end

-- key is "heading:self", "heading:weapons" or "heading:consumables": the menu of a window heading's lines.
function ns.ShowBuffDutyHeadingMenu(owner, key)
	Open(owner, key)
end

function ns.ShowBuffDutyOptions(owner)
	Open(owner, "options")
end

-- within nil closes it from any line.
function ns.HideBuffDutyOptions(within)
	local owner = menu.state.anchor
	if menu:IsShown() and (not within or (owner and Kit.IsInside(owner, within))) then
		menu:Hide()
	end
end

-- So a menu it opened from stays open while it's used.
function ns.IsCursorOverBuffDutyOptions()
	return menu:IsShown() and menu:IsCursorOver()
end
