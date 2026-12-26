local _, ns = ...
local TITLE, BODY = ns.COLORS_RGB.TITLE, ns.COLORS_RGB.BODY
local L = ns.L
local GetColor = ns.GetColor
local HideTooltip = ns.HideTooltip
local PixelInset = ns.PixelInset
local CreateGearButton = ns.CreateSpellbookGearButton
local Layout = ns.LayoutSpellbookPage
local Refresh = ns.RefreshSpellbookPage

-- The window's bands, in UI units from its edges, as Features/Enhanced-Spellbook/Spellbook-Page.lua sets them.
local TITLE_HEIGHT, CONTROLS_HEIGHT = ns.SPELLBOOK_TITLE_HEIGHT, ns.SPELLBOOK_CONTROLS_HEIGHT
local FOOTER_HEIGHT, FRAME_BORDER = ns.SPELLBOOK_FOOTER_HEIGHT, ns.SPELLBOOK_FRAME_BORDER

-- the footer, on the dark frame
local LEGEND_COLOR = ns.HexToColorList("BFBFBF")
local GLOW_SWATCH = ns.HexToColorList("FFE27A")
local GLOW_SWATCH_FILL = ns.HexToColorList("2E2A24")

-- The filter's show-everything choice, named for the current sort.
function ns.SpellbookFilterAllLabel()
	return ns.PageSort() == "category" and L["FILTER_ALL_SCHOOLS"] or L["FILTER_ALL_CATEGORIES"]
end

local function SlotCount(label, used, max)
	local count = used .. "/" .. max
	local color = GetColor(used >= max and "OFF" or "TEXT")
	return GetColor("MUTED") .. label .. "|r " .. color .. count .. "|r"
end

local function UpdateMacroCount(page)
	local numAccount, maxAccount, numCharacter, maxCharacter = ns.MacroCounts()
	page.macroCount:SetText(
		GetColor("TITLE")
			.. L["PAGE_MACRO_SLOTS"]
			.. "|r   "
			.. SlotCount(L["PAGE_MACRO_GENERAL"], numAccount, maxAccount)
			.. "   "
			.. SlotCount(L["PAGE_MACRO_CHARACTER"], numCharacter, maxCharacter)
	)
end

ns.UpdateSpellbookMacroCount = UpdateMacroCount

-- Shared with the What's Next? tab's controls row (Features/Enhanced-Spellbook/Spellbook-Widgets.lua).
local ApplyElvUISkin = ns.ApplySpellbookElvUISkin
local CreateDropdown = ns.CreateSpellbookDropdown
local CreateFilterBox = ns.CreateSpellbookFilterBox

-- The legend: a dark square ringed in the glow's gold, for a spell not on the bars yet.
local function BuildLegend(page)
	local glow = CreateFrame("Frame", nil, page)
	glow:SetSize(16, 16)
	glow:SetPoint("LEFT", page, "BOTTOMLEFT", 16, FRAME_BORDER + FOOTER_HEIGHT / 2)
	local ring = glow:CreateTexture(nil, "BACKGROUND")
	ring:SetAllPoints()
	ring:SetColorTexture(unpack(GLOW_SWATCH))
	local fill = glow:CreateTexture(nil, "BORDER")
	fill:SetColorTexture(unpack(GLOW_SWATCH_FILL))
	PixelInset(fill, glow, 2)
	local label = page:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	label:SetTextColor(unpack(LEGEND_COLOR))
	label:SetPoint("LEFT", glow, "RIGHT", 4, 0)
	label:SetText(L["TOOLTIP_NOT_ON_BARS"])
	page.legendLabel = label
end

--[[
	Builds the page's controls row and footer, after its parchment and before its page strip; the page's
	Layout and Refresh redraw what they show.
]]
function ns.BuildSpellbookControls(page)
	local function SetupSettingsMenu(_, rootDescription)
		rootDescription:CreateHeader(SETTINGS, L["ADDON_SHORT_NAME"])
		-- the page's list toggles, each changing which macros it lists, so it starts again from its first page
		local function listToggle(labelKey, getter, setter)
			rootDescription:CreateCheckbox(L[labelKey], getter, function()
				setter(not getter())
				page.pagingControls:SetCurrentPage(1)
				Refresh(page)
			end)
		end
		if ns.HAS_SPELL_RANKS then
			listToggle("SETTINGS_SHOW_ALL_RANKS", ns.ShowsAllRanks, ns.SetShowAllRanks)
		end
		listToggle("SETTINGS_SHOW_GROUPED_SPELLS", ns.ShowsGroupedSpells, ns.SetShowGroupedSpells)
		if ns.ForEachUnlearnedSpell then
			listToggle("SETTINGS_SHOW_UNLEARNED", ns.ShowsUnlearned, ns.SetShowUnlearned)
		end
		-- The actions sit together under one line, drawn before whichever comes first; none when neither shows.
		local hasPlacedMarks = ns.HasPlacedMarks()
		if hasPlacedMarks or ns.HAS_SPELL_RANKS then
			rootDescription:CreateSpacer()
			rootDescription:CreateDivider()
		end
		--[[
			Highlight Unplaced Spells Again: undoes Mark All Spells as Placed, so every spell not on the bars
			glows again. Listed only while something is marked, since there's nothing to undo otherwise.
		]]
		if hasPlacedMarks then
			rootDescription:CreateButton(L["SETTINGS_HIGHLIGHT_AGAIN"], function()
				ns.ClearPlacedMarks()
				ns:OnActionbarSlotChanged() -- redraws the glows, and brings Mark All Spells as Placed back
			end)
		end
		--[[
			Update Old Ranks on Your Bars: every spell button (not a macro) holding a lower rank than known, swapped
			to the highest; with how many on the right, and gray with nothing to update.
		]]
		if ns.HAS_SPELL_RANKS then
			local count = ns.OldRankButtonCount()
			local update = rootDescription:CreateButton(L["SPELLBOOK_UPDATE_OLD_RANKS"], ns.UpdateOldRanksOnBars)
			update:SetValue(
				count == 1 and L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"]
					or L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"]:format(count)
			)
			update:SetEnabled(count > 0)
		end
	end

	-- the controls row: the plate's toolbar line under the title, from its text edge on the left to the right
	local rowY = -(TITLE_HEIGHT + CONTROLS_HEIGHT / 2)

	-- the page-wide settings menu, from the gear at the row's right end
	local options = CreateGearButton(page, 16)
	page.options = options
	options:SetPoint("RIGHT", page, "TOPRIGHT", -ns.MenuKit.WINDOW_EDGE, rowY)
	local menu = ns.MacroMenuGear(options, SetupSettingsMenu)
	options:SetScript("OnEnter", function(self)
		menu:Show(self, "hover")
	end)
	options:SetScript("OnClick", function(self, button)
		menu:HandleClick(self, button)
	end)

	local filterBox = CreateFilterBox(page, L["PAGE_FILTER"], function(text)
		if text ~= (page.filterText or "") then
			page.filterText = text
			page.pagingControls:SetCurrentPage(1)
			Layout(page)
		end
	end)
	page.filterBox = filterBox

	--[[
		The filter dropdown: all of them (page.groupFilter nil), the macros not on the bars (NOT_ON_BARS, in either
		sort), or, under Sort By Category, one school (spellbook tab), and under Sort By School one category. It
		offers only the schools or categories the page's macros fill, in page order, and forgets one of those when
		the sort changes.
	]]
	local NOT_ON_BARS = ns.SPELLBOOK_FILTER_NOT_ON_BARS
	local function FilterChoices()
		local choices, seen = {}, {}
		if ns.PageSort() == "category" then
			for _, macro in ipairs(ns.macros) do
				if not macro.unlearned and not seen[macro.category] then
					seen[macro.category] = true
					choices[#choices + 1] = { macro.category, macro.category }
				end
			end
			return choices
		end
		for _, macro in ipairs(ns.macros) do
			local key = not macro.unlearned and not macro.hidden and ns.PageCategory(macro)
			if key then
				seen[key] = true
			end
		end
		for _, row in ipairs(ns.PAGE_CATEGORIES) do
			if seen[row.key] then
				choices[#choices + 1] = { row.key, L[row.labelKey] }
			end
		end
		return choices
	end
	local AllLabel = ns.SpellbookFilterAllLabel
	local function FilterLabel()
		if page.groupFilter == NOT_ON_BARS then
			return L["FILTER_NOT_ON_BARS"]
		end
		for _, choice in ipairs(FilterChoices()) do
			if choice[1] == page.groupFilter then
				return choice[2]
			end
		end
		return AllLabel()
	end
	local filterButton
	local function pickFilter(value)
		page.groupFilter = value
		filterButton:SetText(FilterLabel())
		page.pagingControls:SetCurrentPage(1)
		Layout(page)
	end
	filterButton = CreateDropdown(page, 160, function(_, rootDescription)
		rootDescription:CreateRadio(AllLabel(), function()
			return page.groupFilter == nil
		end, function()
			pickFilter(nil)
		end)
		rootDescription:CreateRadio(L["FILTER_NOT_ON_BARS"], function()
			return page.groupFilter == NOT_ON_BARS
		end, function()
			pickFilter(NOT_ON_BARS)
		end)
		local choices = FilterChoices()
		if #choices > 0 then
			rootDescription:CreateSpacer()
		end
		for _, choice in ipairs(choices) do
			rootDescription:CreateRadio(choice[2], function()
				return page.groupFilter == choice[1]
			end, function()
				pickFilter(choice[1])
			end)
		end
	end)
	filterButton:SetPoint("LEFT", filterBox, "RIGHT", 8, 0)
	page.filterButton = filterButton
	-- redraws the dropdown's choices and label, dropping a pick the page no longer offers
	function page.UpdateFilterButton()
		if FilterLabel() == AllLabel() then
			page.groupFilter = nil
		end
		filterButton:SetText(FilterLabel())
	end
	page.UpdateFilterButton()

	local SORTS = { { "category", "SORT_BY_CATEGORY" }, { "school", "SORT_BY_SCHOOL" } }
	local function SortLabel()
		for _, sort in ipairs(SORTS) do
			if sort[1] == ns.PageSort() then
				return L[sort[2]]
			end
		end
		return L[SORTS[1][2]]
	end
	local sortButton
	sortButton = CreateDropdown(page, 160, function(_, rootDescription)
		for _, sort in ipairs(SORTS) do
			rootDescription:CreateRadio(L[sort[2]], function()
				return ns.PageSort() == sort[1]
			end, function()
				ns.SetPageSort(sort[1])
				sortButton:SetText(SortLabel())
				-- the filter dropdown offers the other grouping now, so a school or category picked no longer applies
				if page.groupFilter ~= NOT_ON_BARS then
					page.groupFilter = nil
				end
				page.UpdateFilterButton()
				page.pagingControls:SetCurrentPage(1)
				Layout(page)
			end)
		end
	end)
	sortButton:SetText(SortLabel())
	-- at the row's right, beside the settings gear: how the page is ordered, apart from what it shows
	sortButton:SetPoint("RIGHT", page.options, "LEFT", -16, 0)
	page.sortButton = sortButton
	sortButton.SortLabel = SortLabel

	-- the footer: the legend at its left, the macro slot counts at its right
	BuildLegend(page)

	--[[
		Stops every macro glowing, whether or not it's on the bars, at once and without asking: the settings
		menu undoes it. A spell learned later still glows until it is placed. It sits in the footer beside the
		legend for the glow it clears, shown only while some macro glows (ns.UpdateMarkPlacedButton).
	]]
	local markPlaced = CreateFrame("Button", nil, page, "UIPanelButtonTemplate")
	page.markPlaced = markPlaced
	markPlaced:SetText(L["SETTINGS_MARK_ALL_PLACED"])
	markPlaced:SetSize(markPlaced:GetFontString():GetStringWidth() + 32, 24)
	markPlaced:SetPoint("LEFT", page.legendLabel, "RIGHT", 16, 0)
	markPlaced:SetScript("OnClick", function()
		ns.MarkAllPlaced()
		markPlaced:Hide() -- nothing glows now
		ns:OnActionbarSlotChanged() -- redraws the glows
	end)
	markPlaced:SetScript("OnEnter", function(self)
		ns.SetTooltipOwner(self)
		GameTooltip:SetText(L["SETTINGS_MARK_ALL_PLACED"], TITLE.r, TITLE.g, TITLE.b, 1, true)
		GameTooltip:AddLine(L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"], BODY.r, BODY.g, BODY.b, true)
		GameTooltip:Show()
	end)
	markPlaced:SetScript("OnLeave", HideTooltip)
	ApplyElvUISkin(page)

	page.macroCount = page:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	page.macroCount:SetPoint("RIGHT", page, "BOTTOMRIGHT", -16, FRAME_BORDER + FOOTER_HEIGHT / 2)
	-- a font string takes no hover, so a frame over the counts carries its tooltip
	local slotsHover = CreateFrame("Frame", nil, page)
	slotsHover:SetAllPoints(page.macroCount)
	slotsHover:EnableMouse(true)
	slotsHover:SetScript("OnEnter", function(self)
		ns.SetTooltipOwner(self)
		GameTooltip:SetText(L["PAGE_MACRO_SLOTS"], TITLE.r, TITLE.g, TITLE.b, 1, true)
		GameTooltip:AddLine(L["TOOLTIP_MACRO_SLOTS"], BODY.r, BODY.g, BODY.b, true)
		GameTooltip:Show()
	end)
	slotsHover:SetScript("OnLeave", HideTooltip)
	slotsHover:SetScript("OnHide", HideTooltip)
end

--[[
	Shows Mark All Spells as Placed only while some macro glows; bars is ns.ScanActionBars's result when the
	caller has it. Run on every layout and every glow redraw.
]]
function ns.UpdateMarkPlacedButton(page, bars)
	page.markPlaced:SetShown(ns.AnyMacroGlows(bars or ns.ScanActionBars()))
end
