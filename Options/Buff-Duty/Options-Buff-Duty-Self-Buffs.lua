local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

local Data = ns.Data
local GetSpellTexture = C_Spell.GetSpellTexture

--[[
    "Self-Buffs" panel, under Buff Duty: every buff you can put on yourself,
    each On or Off. That's the self-only buffs (armors, auras,
    aspects, Inner Fire) and the class's group buffs (Fortitude, Mark of the
    Wild, the blessings), which the window offers you under Self Buffs and
    leaves off your party row; Group Buffs says who ELSE gets those.

    Laid out as a tree: the classes down the left, opened on your own (the
    settings are account-wide, so every class is listed), and the chosen
    class's buffs on the right. The
    consumables any class can use have pages of their own, one per window
    row (Options-Buff-Duty-Consumables.lua).

    Its Show in Buff Duty switch is twinned on the Buff Duty panel with the
    window's other rows. While it's off, the class tree under it hides.
    Weapons have a panel of their own (Options-Buff-Duty-Weapon-Buffs.lua).
]]

--[[
    "Any one aspect counts.", the line under a class's header: a class with
    two or more buffs from one exclusive family says so, since any one of them
    up is enough. A family of one (Lightning Shield alone) needs no note.
    Nil when the class has none.
]]
local function CategoryNotes(category)
	local counts, families = {}, {}
	for _, entry in ipairs(category.entries) do
		local family = entry.exclusive
		if family then
			counts[family] = (counts[family] or 0) + 1
			if counts[family] == 2 then
				families[#families + 1] = family
			end
		end
	end
	table.sort(families)

	local notes = {}
	for _, family in ipairs(families) do
		local note = L["BUFF_DUTY_SELF_NOTE_" .. family]
		if note then
			notes[#notes + 1] = note
		end
	end
	return notes[1] and table.concat(notes, " ") or nil
end

local function Settings()
	return ns.db.global.buffWindow
end

-- A caption beside its dropdown. The tree's pane is narrower than the panel: its own caption and control widths.
local function TreeRow(order, hidden, caption, control)
	control.name = ""
	control.width = Kit.TREE_CONTROL_WIDTH
	return Kit.Row(order, hidden, { Kit.Label(caption, nil, Kit.TREE_LABEL_WIDTH, control.desc), control })
end

--[[
    A type's own Show in Buff Duty, When to Offer, Show and Use with Cast Next
    Buff, as its menu in the window has them, keyed by `prefix`, a spacer
    between each as a category's page has them (ns.AddBuffDutyRowControls).
    `hidden` is true while the type's Show in Buff Duty is off: everything under
    that switch hides, here and in the type's spells, so the page shows only
    what does something. Takes the orders `order` to `order` + 0.4.
]]
local function AddTypeControls(args, prefix, row, order, hidden)
	local BuffDuty = ns.BuffDuty
	args[prefix .. "rowOn"] = {
		type = "toggle",
		name = L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"],
		desc = L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"],
		width = "full",
		order = order,
		get = function()
			return BuffDuty.RowOn(row)
		end,
		set = function(_, value)
			BuffDuty.SetRowOn(row, value)
			ns.RefreshBuffDuty()
		end,
	}
	args[prefix .. "spaceRowOn"] = Kit.Spacer(order + 0.05, hidden)
	local values = {}
	for _, value in ipairs(Data.BUFF_DUTY_ROW_WHEN_ORDER) do
		values[value] = L["BUFF_DUTY_ROW_WHEN_" .. value]
	end
	args[prefix .. "rowWhen"] = TreeRow(order + 0.1, hidden, L["BUFF_DUTY_ROW_WHEN"], {
		type = "select",
		desc = L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"],
		values = values,
		sorting = Data.BUFF_DUTY_ROW_WHEN_ORDER,
		get = function()
			return Settings().rowWhen[row] or Data.BUFF_DUTY_ROW_WHEN.ALWAYS
		end,
		set = function(_, value)
			Settings().rowWhen[row] = value
			ns.RefreshBuffDuty()
		end,
	})
	args[prefix .. "spaceRowWhen"] = Kit.Spacer(order + 0.12, hidden)
	args[prefix .. "rowShow"] = TreeRow(order + 0.2, hidden, L["BUFF_DUTY_REFRESH"], {
		type = "select",
		desc = L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"],
		values = ns.BuffDutyRefreshValues(Data.BUFF_DUTY_ROW_SHOW_CHOICES),
		sorting = Data.BUFF_DUTY_ROW_SHOW_CHOICES,
		get = function()
			return Settings().rowShow[row] or Data.BUFF_DUTY_ROW_SHOW_DEFAULT
		end,
		set = function(_, value)
			Settings().rowShow[row] = value
			ns.RefreshBuffDuty()
		end,
	})
	args[prefix .. "spaceRowShow"] = Kit.Spacer(order + 0.25, hidden)
	args[prefix .. "rowKey"] = {
		type = "toggle",
		name = L["BUFF_DUTY_ROW_KEY"]:format(L["BUFF_KEY"]),
		desc = L["BUFF_DUTY_ROW_KEY_DESCRIPTION"]:format(L["BUFF_KEY"]),
		width = "full",
		order = order + 0.3,
		hidden = hidden,
		get = function()
			return Settings().rowKey[row] ~= false
		end,
		set = function(_, value)
			Settings().rowKey[row] = value
			ns.RefreshBuffDuty()
		end,
	}
end

local PICK_NONE = "NONE"

-- A pick-one family (the druid forms) as one dropdown: None, then each of them.
local function AddPickRow(args, prefix, picks, order, hidden)
	local family = picks[1].pickOne
	local values, sorting = { [PICK_NONE] = L["BUFF_DUTY_MENU_PICK_NONE"] }, { PICK_NONE }
	local byValue = {}
	for _, entry in ipairs(picks) do
		local value = tostring(entry.key)
		local texture = GetSpellTexture(entry.ids[1])
		values[value] = texture and ("|T" .. texture .. ":16|t " .. entry.spellName) or entry.spellName
		sorting[#sorting + 1] = value
		byValue[value] = entry.key
	end
	args[prefix .. "pick"] = TreeRow(order, hidden, L["BUFF_DUTY_SELF_FORM_PICK"], {
		type = "select",
		desc = L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"],
		values = values,
		sorting = sorting,
		get = function()
			for _, entry in ipairs(picks) do
				if ns.BuffDuty.SelfItemOn(entry.key) then
					return tostring(entry.key)
				end
			end
			return PICK_NONE
		end,
		set = function(_, value)
			ns.BuffDuty.PickSelfItem(picks, family, byValue[value])
			ns.RefreshBuffDuty()
		end,
	})
end

function ns.BuildBuffDutySelfBuffsOptions()
	local options = {
		name = Kit.SubPanelTitle(L["TAB_BUFF_DUTY"], L["BUFF_DUTY_SELF_HEADER"]),
		type = "group",
		childGroups = "tree",
		args = {
			descIntro = Kit.Desc(L["BUFF_DUTY_SELF_DESCRIPTION"], 1),
			spaceIntro = Kit.Spacer(1.5),
		},
	}
	-- Each type's own settings are on its class's page, beside its spells.
	options.args.rowOn = {
		type = "toggle",
		name = L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"],
		desc = L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"],
		width = "full",
		order = 2,
		get = function()
			return ns.BuffDuty.RowOn("self")
		end,
		set = function(_, value)
			ns.BuffDuty.SetRowOn("self", value)
			ns.RefreshBuffDuty()
		end,
	}
	options.args.spaceRowOn = Kit.Spacer(2.05)
	ns.AddFeatureOffLine(options.args, "buffWindow.enabled")

	local selfOrder = 10
	for _, category in ipairs(ns.buffDutySelfCategories or {}) do
		-- Keyed by the class token, so the tree can open on yours (Options/Options.lua).
		local page = {
			type = "group",
			name = category.name,
			order = selfOrder,
			args = {
				-- the class's plain name, gold like every header; its notes, if any, on a line under it
				header = Kit.Header(LOCALIZED_CLASS_NAMES_MALE[category.id] or category.name, 1),
				spaceHeader = Kit.Spacer(2),
			},
		}
		local notes = CategoryNotes(category)
		if notes then
			page.args.notes = Kit.Desc(notes, 1.5)
		end
		options.args[category.id] = page

		-- Each type A to Z: its name, its settings, then its spells.
		local entryOrder = 10
		for typeIndex, selfType in ipairs(ns.BuffDuty.SelfTypes(category)) do
			local prefix = selfType.id .. "_"
			if typeIndex > 1 then
				page.args[prefix .. "spaceType"] = Kit.Spacer(entryOrder - 0.5)
			end
			page.args[prefix .. "header"] = Kit.Header(selfType.name, entryOrder - 0.45)
			page.args[prefix .. "spaceHeader"] = Kit.Spacer(entryOrder - 0.42)
			local row = ns.BuffDuty.SelfTypeRow(selfType.id, category.id)
			local function Hidden()
				return not ns.BuffDuty.RowOn(row)
			end
			AddTypeControls(page.args, prefix, row, entryOrder - 0.4, Hidden)
			page.args[prefix .. "spaceControls"] = Kit.Spacer(entryOrder - 0.05, Hidden)
			local picks, toggles = {}, {}
			for _, entry in ipairs(ns.SortedEntries(selfType.entries)) do
				table.insert(entry.pickOne and picks or toggles, entry)
			end
			if picks[1] then
				AddPickRow(page.args, prefix, picks, entryOrder, Hidden)
				entryOrder = entryOrder + 1
			end
			for index, entry in ipairs(toggles) do
				-- A blank line between rows, so each checkbox has room around it.
				if index > 1 or picks[1] then
					page.args["space" .. entry.key] = Kit.Spacer(entryOrder - 0.25, Hidden)
				end
				ns.DefineSpellToggleRow(
					page.args,
					entry,
					entryOrder,
					entry.desc or L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"]:format(entry.spellName),
					{
						get = function()
							return ns.BuffDuty.SelfItemOn(entry.key)
						end,
						set = function(_, value)
							ns.BuffDuty.SetSelfItemOn(entry.key, value)
							ns.RefreshBuffDuty()
						end,
						hidden = Hidden,
					}
				)
				entryOrder = entryOrder + 1
			end
			entryOrder = entryOrder + 1
		end

		selfOrder = selfOrder + 1
	end

	-- With this page's Show in Buff Duty off, only the intro, the Buff Duty off line and the switch show.
	Kit.HideAllExcept(options.args, function()
		return not Settings().selfEnabled
	end, { "descIntro", "spaceIntro", "featureOff", "featureOffSpace", "rowOn" })
	return options
end
