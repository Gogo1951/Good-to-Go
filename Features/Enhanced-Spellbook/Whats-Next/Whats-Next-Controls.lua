local _, ns = ...
local L = ns.L

local TITLE_HEIGHT, CONTROLS_HEIGHT = ns.SPELLBOOK_TITLE_HEIGHT, ns.SPELLBOOK_CONTROLS_HEIGHT
local FOOTER_HEIGHT, FRAME_BORDER = ns.SPELLBOOK_FOOTER_HEIGHT, ns.SPELLBOOK_FRAME_BORDER
local COLUMN_TOP, COLUMN_SIDE = ns.SPELLBOOK_COLUMN_TOP, ns.SPELLBOOK_COLUMN_SIDE
local INK = ns.INK_COLOR

local BUTTON_HEIGHT, LINE_GAP = 24, 8
local TRAIN_ALL_HEIGHT, TRAIN_ALL_GAP = 48, 16 -- the band, its button and the total under it, and the space between it and the columns

local function nop() end

--------------------------------------------------------------------------------
-- Train All
--------------------------------------------------------------------------------

local function CreateInkLine(parent)
	local line = parent:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	line:SetShadowOffset(0, 0)
	line:SetTextColor(unpack(INK))
	return line
end

--[[
	Across both columns' width at the top of the paper, shown only while a class trainer's window offers something
	(ns.TrainAllSummary): the count with Train All at its right, the summed cost under it.
]]
local function BuildTrainAll(page)
	local paper = page.parchment.paper
	local inset = COLUMN_SIDE + page.parchment.spineShift
	local band = CreateFrame("Frame", nil, paper)
	band:SetPoint("TOPLEFT", paper, "TOPLEFT", inset, -COLUMN_TOP)
	band:SetPoint("TOPRIGHT", paper, "TOPRIGHT", -inset, -COLUMN_TOP)
	band:SetHeight(TRAIN_ALL_HEIGHT)
	band:Hide()

	local button = CreateFrame("Button", nil, band, "UIPanelButtonTemplate")
	page.trainAll = button
	button:SetText(L["WHATS_NEXT_TRAIN_ALL"])
	button:SetSize(button:GetFontString():GetStringWidth() + 32, BUTTON_HEIGHT)
	button:SetPoint("TOPRIGHT")
	button:SetScript("OnClick", function()
		ns.ConfirmTrainAll()
	end)

	local available = CreateInkLine(band)
	available:SetPoint("LEFT", band, "TOPLEFT", 0, -BUTTON_HEIGHT / 2)
	local total = CreateInkLine(band)
	total:SetPoint("TOPLEFT", band, "TOPLEFT", 0, -(BUTTON_HEIGHT + LINE_GAP))
	total:SetPoint("RIGHT", band, "RIGHT")
	total:SetJustifyH("LEFT")
	total:SetWordWrap(false)

	-- True when the band was shown or hidden, so the columns move.
	function page.UpdateTrainAll()
		local count, cost = ns.TrainAllSummary()
		if count then
			available:SetText(ns.GetColor("ON") .. L["WHATS_NEXT_TRAIN_AVAILABLE"] .. "|r " .. count)
			-- Once Train All stops for gold, the strip says so in place of the total.
			total:SetText(
				ns.TrainAllShortStatus() or (L["WHATS_NEXT_TRAIN_TOTAL"] .. " " .. ns.CurrencyReplenish.Money(cost))
			)
		end
		band:SetShown(count ~= nil)
		local topInset = count and TRAIN_ALL_HEIGHT + TRAIN_ALL_GAP or 0
		local moved = topInset ~= page.topInset
		page.topInset = topInset
		return moved
	end
end

--[[
	Builds page's controls for model. Layout redraws the page's rows, and SourceLabel names a source, both the
	page's own.
]]
function ns.BuildWhatsNextControls(page, model, Layout, SourceLabel)
	local CreateDropdown = ns.CreateSpellbookDropdown
	local rowY = -(TITLE_HEIGHT + CONTROLS_HEIGHT / 2)
	local function startOver()
		page.pagingControls:SetCurrentPage(1)
		Layout()
	end

	local options
	if model.toggles then
		options = ns.CreateSpellbookGearButton(page, 16)
		page.options = options
		options:SetPoint("RIGHT", page, "TOPRIGHT", -ns.MenuKit.WINDOW_EDGE, rowY)
		local menu = ns.MacroMenuGear(options, function(_, rootDescription)
			rootDescription:CreateHeader(SETTINGS, L["ADDON_SHORT_NAME"])
			local toggles = type(model.toggles) == "function" and model.toggles() or model.toggles
			for _, toggle in ipairs(toggles) do
				local labelKey, getter, setter = unpack(toggle)
				rootDescription:CreateCheckbox(L[labelKey], getter, function()
					setter(not getter())
					startOver()
				end)
			end
		end)
		options:SetScript("OnEnter", function(self)
			menu:Show(self, "hover")
		end)
		options:SetScript("OnClick", function(self, button)
			menu:HandleClick(self, button)
		end)
	end

	page.filterBox = ns.CreateSpellbookFilterBox(page, L["PAGE_FILTER"], function(text)
		if text ~= (page.filterText or "") then
			page.filterText = text
			startOver()
		end
	end)

	if model.sources then
		-- Offers only the sources the rows have, and forgets a pick no row has any more.
		local function SourceChoices()
			local present = {}
			for _, row in ipairs(page.rows or {}) do
				if row.source then
					present[row.source] = true
				end
			end
			local choices = {}
			for _, source in ipairs(model.sources) do
				if present[source] then
					choices[#choices + 1] = source
				end
			end
			return choices
		end
		local function SourceLabelOrAll()
			return page.sourceFilter and SourceLabel(page.sourceFilter) or L["WHATS_NEXT_ALL_SOURCES"]
		end
		local sourceButton
		local function pickSource(source)
			page.sourceFilter = source
			sourceButton:SetText(SourceLabelOrAll())
			startOver()
		end
		sourceButton = CreateDropdown(page, 160, function(_, rootDescription)
			rootDescription:CreateRadio(L["WHATS_NEXT_ALL_SOURCES"], function()
				return page.sourceFilter == nil
			end, function()
				pickSource(nil)
			end)
			for _, source in ipairs(SourceChoices()) do
				rootDescription:CreateRadio(SourceLabel(source), function()
					return page.sourceFilter == source
				end, function()
					pickSource(source)
				end)
			end
		end)
		sourceButton:SetPoint("LEFT", page.filterBox, "RIGHT", 8, 0)
		page.filterButton = sourceButton
		function page.UpdateSourceFilter()
			local offered = false
			for _, source in ipairs(SourceChoices()) do
				offered = offered or source == page.sourceFilter
			end
			if not offered then
				page.sourceFilter = nil
			end
			sourceButton:SetText(SourceLabelOrAll())
		end
	else
		page.UpdateSourceFilter = nop
	end

	if model.sorted then
		-- shared by the What's Next? tabs
		local SORTS = { { "availability", "WHATS_NEXT_SORT_AVAILABILITY" }, { "level", "WHATS_NEXT_SORT_LEVEL" } }
		local function SortLabel()
			for _, sort in ipairs(SORTS) do
				if sort[1] == ns.WhatsNextSort() then
					return L[sort[2]]
				end
			end
			return L[SORTS[1][2]]
		end
		local sortButton
		sortButton = CreateDropdown(page, 160, function(_, rootDescription)
			for _, sort in ipairs(SORTS) do
				rootDescription:CreateRadio(L[sort[2]], function()
					return ns.WhatsNextSort() == sort[1]
				end, function()
					ns.SetWhatsNextSort(sort[1])
					sortButton:SetText(SortLabel())
					startOver()
				end)
			end
		end)
		-- the other tab may have changed the shared sort while this one was hidden
		function page.UpdateSortLabel()
			sortButton:SetText(SortLabel())
		end
		page.UpdateSortLabel()
		if options then
			sortButton:SetPoint("RIGHT", options, "LEFT", -16, 0)
		else
			sortButton:SetPoint("RIGHT", page, "TOPRIGHT", -ns.MenuKit.WINDOW_EDGE, rowY)
		end
		page.sortButton = sortButton
	else
		page.UpdateSortLabel = nop
	end

	-- What's Next? only: the pet tabs list no class trainer's spells
	page.topInset = 0
	if model == ns.WHATS_NEXT_MODELS.CLASS then
		BuildTrainAll(page)
	else
		page.UpdateTrainAll = nop
	end

	ns.ApplySpellbookElvUISkin(page)

	page.counts = page:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	page.counts:SetPoint("LEFT", page, "BOTTOMLEFT", 16, FRAME_BORDER + FOOTER_HEIGHT / 2)
	page.footerText = page:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	page.footerText:SetPoint("RIGHT", page, "BOTTOMRIGHT", -16, FRAME_BORDER + FOOTER_HEIGHT / 2)
end
