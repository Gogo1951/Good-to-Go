local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

local Header = Kit.Header
local Desc = Kit.Desc
local Spacer = Kit.Spacer

--------------------------------------------------------------------------------
-- Readiness Report Panel
--------------------------------------------------------------------------------

--[[
    What Good to Go says when a ready check starts. One master switch, then
    three sections matching the three lines the report prints, so the panel and
    the chat output read as the same feature: Missing Buffs, Missing Items,
    Character.

    Every switch here can only ever ADD a line about something that is wrong.
    The report says nothing when a character is ready, and that silence is what
    lets it cover this much without becoming noise -- see
    Features/Readiness-Report/Readiness-Report.lua.

    The report itself is built in Features/Readiness-Report/Readiness-Report.lua; this only owns
    the switches. All of them are account-wide (ns.db.global) -- see
    Data/Default-Settings.lua for why, and for the defaults.

    Rows are built from SECTIONS so every one gets the same parts in the same
    rhythm.
]]

-- Everything below the master toggle hides with it, so the page collapses to one switch when the report is off.

local function ReportsHidden()
	return not (ns.db and ns.db.global.readinessReportEnabled)
end

--[[
    Hidden on Classic Era and Forever on top of the standard gate, matching the
    check itself (the maintainer's choice): Era raids have flasks and elixirs but
    do not run on them, so the switch would only offer a line that is wrong for
    most of the characters it fired at. See ns.HasFlaskOrElixirs' caller in
    Features/Readiness-Report/Readiness-Report.lua.
]]
local function FlaskHidden()
	return ReportsHidden() or ns.EXPANSION < 2
end

-- Hidden where this flavor's folder has no pet buff food, since ns.ShouldTrackPetFood can never pass there.
local function PetWellFedHidden()
	return ReportsHidden() or next(ns.PET_BUFF_FOODS) == nil
end

--[[
    Hidden where ns.GetCurrentSpecializationLabel can never answer (Forever, whose
    talents are Retail's), since the switch would do nothing.
]]
local function SpecHidden()
	return ReportsHidden() or not ns.CanReportSpecialization()
end

--------------------------------------------------------------------------------
-- Reset
--------------------------------------------------------------------------------

--[[
    Every Readiness Report category back to what a fresh install ships with.
    The report's own on/off switch (readinessReportEnabled) is left as it is.

    A Reset row of its own (Kit.ResetRow, which repaints every panel after),
    because these settings are account-wide, and nothing
    else reaches that scope -- ns.db:ResetProfile() clears the active profile
    and the profile alone -- so without this button the page has no path back
    to its defaults at all.

    The keys are derived from ns.DATABASE_DEFAULTS rather than listed again
    here, so the button can never drift from the declared defaults and a
    readiness key added later joins the reset for free. Every one of them is a
    scalar (booleans, plus the two thresholds), which is what makes writing the
    default straight across safe -- a table default would have to be copied, or
    the saved table would end up aliasing the defaults table itself.

    Scoped and well-behaved on every other count: it touches this page's own
    keys and nothing else, no profile among them, and it writes through ns.db
    like every other control here rather than nil-ing the saved variable, so
    AceDB stays the only owner of that table.
]]
local READINESS_KEY_PATTERN = "^readiness"
local MASTER_SWITCH_KEY = "readinessReportEnabled"

-- Whether every category already holds its default, so Reset has nothing to do and grays out.
local function ReadinessAtDefaults()
	local defaults = ns.DATABASE_DEFAULTS and ns.DATABASE_DEFAULTS.global
	if not (ns.db and defaults) then
		return true
	end
	for key, value in pairs(defaults) do
		if key ~= MASTER_SWITCH_KEY and key:find(READINESS_KEY_PATTERN) and ns.db.global[key] ~= value then
			return false
		end
	end
	return true
end

local function ResetReadinessSettings()
	local defaults = ns.DATABASE_DEFAULTS and ns.DATABASE_DEFAULTS.global
	if not (ns.db and defaults) then
		return
	end

	for key, value in pairs(defaults) do
		if key ~= MASTER_SWITCH_KEY and key:find(READINESS_KEY_PATTERN) then
			ns.db.global[key] = value
		end
	end
end

--------------------------------------------------------------------------------
-- Thresholds
--------------------------------------------------------------------------------

--[[
    Expiry choices in seconds, which is what the report compares against. The
    labels are minutes because that is how a player thinks about a pull timer,
    and 2.5 is offered because the useful answer sits between the two round
    numbers either side of it.
]]
local EXPIRING_SECONDS = { 60, 120, 150, 180, 300, 480 }

local function ExpiringValues()
	local values = {}
	for _, seconds in ipairs(EXPIRING_SECONDS) do
		local minutes = seconds / 60
		if minutes == 1 then
			-- Its own key: no plural template renders the one-minute entry grammatically.
			values[seconds] = L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"]
		else
			-- Trim a whole number's ".0" without rounding the half-minute entry away; that entry takes the locale's decimal mark.
			local label = (minutes % 1 == 0) and tostring(math.floor(minutes))
				or (tostring(minutes):gsub("%.", L["DECIMAL_SEPARATOR"]))
			values[seconds] = string.format(L["OPTIONS_READINESS_EXPIRING_MINUTES"], label)
		end
	end
	return values
end

local DURABILITY_PERCENTS = { 10, 20, 30, 40, 50 }

local function DurabilityValues()
	local values = {}
	for _, percent in ipairs(DURABILITY_PERCENTS) do
		values[percent] = string.format(L["OPTIONS_READINESS_DURABILITY_PERCENT"], percent)
	end
	return values
end

--[[
    A row's optional dropdown: which key it writes, its hover text, the choices
    and their order. No caption: the switch's label sits right before it
    ("Damaged Gear 20%"). The key's default comes from Data/Default-Settings.lua.
]]
local EXPIRING_THRESHOLD = {
	key = "readinessExpiringThreshold",
	description = "OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION",
	values = ExpiringValues,
	sorting = EXPIRING_SECONDS,
}

local DURABILITY_THRESHOLD = {
	key = "readinessDurabilityThreshold",
	description = "OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION",
	values = DurabilityValues,
	sorting = DURABILITY_PERCENTS,
}

--------------------------------------------------------------------------------
-- Panel Contents
--------------------------------------------------------------------------------

--[[
    Every section and every switch, in the order the panel draws them and the
    order the report prints them.

    Locale KEYS rather than resolved strings, the same way the Restocker
    window's column table carries its captions: this is a file-scope constant,
    and the panel resolves each key when it builds.

    A row is its account-wide settings key, its label, and the sentence saying
    what it reports. A label or sentence that names a game record carries the
    client's name: `nameArg` and `descriptionArg` fill the key's %s, and a
    function in place of a key is the label itself. `hidden` overrides the
    standard gate; `threshold` adds the dropdown that sets the row's value.
]]
local SECTIONS = {
	{
		key = "Buffs",
		title = "OPTIONS_READINESS_BUFFS_HEADER",
		summary = "OPTIONS_READINESS_BUFFS_SUMMARY",
		rows = {
			{
				key = "readinessFlask",
				name = "READINESS_FLASK",
				description = "OPTIONS_READINESS_FLASK_DESCRIPTION",
				hidden = FlaskHidden,
			},
			{
				key = "readinessWellFed",
				name = ns.GetWellFedName,
				description = "OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT",
				descriptionArg = ns.GetWellFedName,
			},
			{
				key = "readinessPetWellFed",
				name = "READINESS_PET_FORMAT",
				nameArg = ns.GetWellFedName,
				description = "OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT",
				descriptionArg = ns.GetWellFedName,
				hidden = PetWellFedHidden,
			},
			{
				key = "readinessScrolls",
				name = "READINESS_SCROLLS",
				description = "OPTIONS_READINESS_SCROLLS_DESCRIPTION",
			},
			{
				key = "readinessSoulstone",
				name = "READINESS_SOULSTONE",
				description = "OPTIONS_READINESS_SOULSTONE_DESCRIPTION",
			},
			{
				key = "readinessMainHandBuff",
				name = function()
					return MAINHANDSLOT
				end,
				description = ns.WEAPON_ENCHANTS_STACK and "OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"
					or "OPTIONS_READINESS_MAIN_HAND_DESCRIPTION",
			},
			{
				key = "readinessOffHandBuff",
				name = function()
					return SECONDARYHANDSLOT
				end,
				description = ns.WEAPON_ENCHANTS_STACK and "OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"
					or "OPTIONS_READINESS_OFF_HAND_DESCRIPTION",
			},
			{
				key = "readinessExpiring",
				name = "OPTIONS_READINESS_EXPIRING",
				description = "OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION",
				threshold = EXPIRING_THRESHOLD,
			},
		},
	},
	{
		key = "Items",
		title = "OPTIONS_READINESS_ITEMS_HEADER",
		summary = "OPTIONS_READINESS_ITEMS_SUMMARY",
		rows = {
			{
				key = "readinessHealthstone",
				name = "READINESS_HEALTHSTONE",
				description = "OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION",
			},
			{
				key = "readinessManaGem",
				name = "READINESS_MANA_GEM",
				description = "OPTIONS_READINESS_MANA_GEM_DESCRIPTION",
			},
			{
				key = "readinessHealingPotion",
				name = "READINESS_HEALING_POTION",
				description = "OPTIONS_READINESS_HEALING_POTION_DESCRIPTION",
			},
			{
				key = "readinessManaPotion",
				name = "READINESS_MANA_POTION",
				description = "OPTIONS_READINESS_MANA_POTION_DESCRIPTION",
			},
			{
				key = "readinessBandages",
				name = "READINESS_BANDAGES",
				description = "OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION",
				descriptionArg = ns.GetFirstAidName,
			},
			{
				key = "readinessDurability",
				name = "OPTIONS_READINESS_DURABILITY",
				description = "OPTIONS_READINESS_DURABILITY_DESCRIPTION",
				threshold = DURABILITY_THRESHOLD,
			},
		},
	},
	{
		key = "Character",
		title = "OPTIONS_READINESS_CHARACTER_HEADER",
		summary = "OPTIONS_READINESS_CHARACTER_SUMMARY",
		rows = {
			{
				key = "readinessSpec",
				name = "OPTIONS_READINESS_SPECIALIZATION",
				description = "OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION",
				hidden = SpecHidden,
			},
			{
				key = "readinessPvP",
				name = "READINESS_PVP_ON",
				description = "OPTIONS_READINESS_PVP_DESCRIPTION",
			},
			{
				key = "readinessQuestionableGear",
				name = "OPTIONS_READINESS_QUESTIONABLE_GEAR",
				description = "OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION",
			},
		},
	},
}

--------------------------------------------------------------------------------
-- Row Builders
--------------------------------------------------------------------------------

--[[
    Opens a section: a break, its header, a break, its summary line and a
    break under that -- the house rhythm every other panel's sections open with. Every row already ends with
    its own break, so only the first section, which follows the switch, adds
    the break above its header. Returns the next order.
]]
local function AddSection(args, section, order, isFirst)
	if isFirst then
		args["space" .. section.key .. "Top"] = Spacer(order, ReportsHidden)
	end
	args["header" .. section.key] = Header(L[section.title], order + 1, ReportsHidden)
	args["space" .. section.key .. "Under"] = Spacer(order + 2, ReportsHidden)
	args["desc" .. section.key] = Desc(L[section.summary], order + 3, ReportsHidden)
	args["space" .. section.key .. "Summary"] = Spacer(order + 4, ReportsHidden)
	return order + 5
end

-- A row's label or sentence: a function as it stands, or a key, filled with its arg when it has one.
local function RowText(text, arg)
	if type(text) == "function" then
		return text
	end
	if arg then
		return function()
			return string.format(L[text], arg())
		end
	end
	return L[text]
end

--[[
    One category row: the switch, its threshold dropdown on the same line where
    it has one, and the break under it. What the row reports is the switch's
    hover text.

    Every part carries the row's `hidden`, so a row not offered (Flask on Era)
    takes its break with it. The page's last row, never hidden on its own, has
    no break: the Example under it brings its own.
]]
local function AddReportRow(args, row, order, isLast)
	local hidden = row.hidden or ReportsHidden
	local key = row.key
	local description = RowText(row.description, row.descriptionArg)
	local threshold = row.threshold

	local toggle = {
		type = "toggle",
		name = RowText(row.name, row.nameArg),
		desc = description,
		get = function()
			return ns.db and ns.db.global[key]
		end,
		set = function(_, value)
			ns.db.global[key] = value
			ns.RefreshSettings()
		end,
	}

	-- A threshold rides beside its switch and hides with it.
	if threshold then
		args["toggle" .. key] = Kit.ToggleRow(order, toggle, {
			hidden = hidden,
			title = toggle.name,
			control = {
				type = "select",
				desc = L[threshold.description],
				values = threshold.values,
				sorting = threshold.sorting,
				get = function()
					return ns.db.global[threshold.key]
				end,
				set = function(_, value)
					ns.db.global[threshold.key] = value
					ns.RefreshSettings()
				end,
			},
		})
	else
		toggle.order = order
		toggle.width = "full"
		toggle.hidden = hidden
		args["toggle" .. key] = toggle
	end
	order = order + 1

	if not isLast then
		args["space" .. key] = Spacer(order, hidden)
	end
	return order + 1
end

--------------------------------------------------------------------------------
-- Panel
--------------------------------------------------------------------------------

function ns.BuildReadinessReportOptions()
	local args = {}
	local order = 1

	--[[
	    No leading header repeating the panel's own name: AceConfigDialog already
	    draws that at the top, and every sibling panel opens straight into its
	    intro line instead.
	]]
	args.descIntro = Desc(L["OPTIONS_READINESS_DESCRIPTION"], order)
	order = order + 1
	args.spaceIntro = Spacer(order)
	order = order + 1
	args.toggleReadiness = Kit.FeatureSwitch("readinessReportEnabled", order)
	order = order + 1

	for index, section in ipairs(SECTIONS) do
		order = AddSection(args, section, order, index == 1)
		for rowIndex, row in ipairs(section.rows) do
			local isLast = index == #SECTIONS and rowIndex == #section.rows
			order = AddReportRow(args, row, order, isLast)
		end
	end

	-- The report as it prints, under the switches that shape it.
	args.exampleReadiness = Kit.Example(order, ReportsHidden, function()
		return ns.PrintedExampleLines(ns.BuildReadinessSampleLines())
	end)
	order = order + 1

	-- Hidden with the rest while the report is off; the categories keep their values meanwhile.
	args.spaceReset = Spacer(order, ReportsHidden)
	order = order + 1
	args.resetReadiness = Kit.ResetRow(
		order,
		ReportsHidden,
		L["OPTIONS_READINESS_RESET"],
		L["OPTIONS_READINESS_RESET_DESCRIPTION"],
		ReadinessAtDefaults,
		ResetReadinessSettings,
		L["OPTIONS_READINESS_RESET_CONFIRM"]
	)

	return {
		type = "group",
		name = L["TAB_READINESS_REPORT"],
		args = args,
	}
end
