local _, ns = ...
local L = ns.L
local BUTTON_FONT = ns.RESTOCK_BUTTON_FONT

--------------------------------------------------------------------------------
-- Category Pane
--------------------------------------------------------------------------------

--[[
    The list's item types down the left of the window, one per line with a count,
    and "All items" above them. It names every type at once and says how many of
    each there are, which no in-list section band can do: a band costs a row per
    group and only describes the stretch of list on screen.

    Rows are pooled like the item rows, because the set of types is whatever the
    lists currently hold -- adding a bandage can bring a category into being, and
    removing the last one takes it away again.
]]

--------------------------------------------------------------------------------
-- Category Selection
--------------------------------------------------------------------------------

--[[
    Which item type the list is showing, or nil for all of them. View state for one
    sitting, like ns.restockNewItems: never persisted, and reset when the window closes,
    so a session that ended filtered down to Quest items does not open on an
    apparently half-empty list days later.

    Held as the group's key (a classID, or ns.RESTOCK_GROUP_NEW and its Other
    twin) rather than an index, because the list of groups is derived from
    whatever the list happens to contain and changes as items are added and
    removed; the label is looked up only to draw it (ns.GetRestockGroupLabel).
]]
ns.restockSelectedGroup = nil

function ns.SelectRestockGroup(group)
	ns.restockSelectedGroup = group
	ns.UpdateRestockList()
	local scrollFrame = ns.restockWindow and ns.restockWindow.scrollFrame
	if scrollFrame then
		scrollFrame:SetVerticalScroll(0) -- a new selection starts at its top
	end
end

function ns.ClearRestockGroupSelection()
	ns.restockSelectedGroup = nil
end

-- Unselected types read as rows, their counts as meta.
local GOLD = ns.COLORS_RGB.TITLE
local ROW_LABEL = ns.COLORS_RGB.TEXT
local ROW_COUNT = ns.COLORS_RGB.MUTED

local GROUP_ROW_HEIGHT = 28
local GROUP_ROW_INSET = 8
local GROUP_COUNT_WIDTH = 32

--[[
    The pane is one fixed width on the Spacing Scale, whatever the type names. A
    name too long for it (type names come from the client, localized by the
    CLIENT) is cut short by its own font string (GetCategoryRow), so the pane
    never takes width from the table. MIN_WIDTH (Restocker-Window.lua) is built
    on this number.
]]
ns.restockGroupPaneWidth = 144
ns.RESTOCK_GROUP_PANE_GAP = 16 -- pane to table, space rather than a line
ns.RESTOCK_GROUP_ROW_INSET = GROUP_ROW_INSET -- where a type name starts

-- Style Guide → WINDOWS → Tables: every second type striped, the picked one filled and edged in gold.
local STRIPE_ALPHA = 0.045
local SELECTED_ALPHA = 0.18
local SELECTED_EDGE_ALPHA = 0.85
local MIN_STRIPED_ROWS = 3

-- The picked row's gold fill and its 1-point edge, as the textures to show together.
local function CreateSelection(row)
	local fill = row:CreateTexture(nil, "BACKGROUND", nil, 1)
	fill:SetAllPoints(row)
	fill:SetColorTexture(GOLD.r, GOLD.g, GOLD.b, SELECTED_ALPHA)

	local function Edge(from, to, horizontal)
		local edge = row:CreateTexture(nil, "BORDER")
		edge:SetPoint(from)
		edge:SetPoint(to)
		if horizontal then
			edge:SetHeight(1)
		else
			edge:SetWidth(1)
		end
		edge:SetColorTexture(GOLD.r, GOLD.g, GOLD.b, SELECTED_EDGE_ALPHA)
		return edge
	end
	return {
		fill,
		Edge("TOPLEFT", "TOPRIGHT", true),
		Edge("BOTTOMLEFT", "BOTTOMRIGHT", true),
		Edge("TOPLEFT", "BOTTOMLEFT"),
		Edge("TOPRIGHT", "BOTTOMRIGHT"),
	}
end

local function GetCategoryRow()
	for _, row in ipairs(ns.restockCategoryRowPool) do
		if not row.isInUse then
			return row
		end
	end

	local row = CreateFrame("Button", nil, ns.restockHiddenFrame)
	row:SetHeight(GROUP_ROW_HEIGHT)

	row.stripe = row:CreateTexture(nil, "BACKGROUND")
	row.stripe:SetAllPoints(row)
	row.stripe:SetColorTexture(1, 1, 1, STRIPE_ALPHA)
	row.selected = CreateSelection(row)

	-- The strength is in the color: ns.MatchRestockHighlight sets the texture's own alpha to 1 or 0.
	local highlight = row:CreateTexture(nil, "HIGHLIGHT")
	highlight:SetAllPoints(row)
	highlight:SetColorTexture(GOLD.r, GOLD.g, GOLD.b, ns.RESTOCK_ROW_HOVER_ALPHA)
	row:SetHighlightTexture(highlight)

	local count = row:CreateFontString(nil, "OVERLAY")
	count:SetFontObject(BUTTON_FONT)
	count:SetWidth(GROUP_COUNT_WIDTH)
	count:SetJustifyH("RIGHT")
	count:SetPoint("RIGHT", row, "RIGHT", -GROUP_ROW_INSET, 0)
	row.count = count

	--[[
	    Anchored on both sides with no wrap, so a long type name truncates inside
	    the pane instead of running under its own count.
	]]
	local name = row:CreateFontString(nil, "OVERLAY")
	name:SetFontObject(BUTTON_FONT)
	name:SetJustifyH("LEFT")
	name:SetWordWrap(false)
	name:SetPoint("LEFT", row, "LEFT", GROUP_ROW_INSET, 0)
	name:SetPoint("RIGHT", count, "LEFT", -4, 0)
	row.name = name

	ns.SetRestockControlClick(row, function(self)
		ns.SelectRestockGroup(self.group)
	end)
	-- Lights under the cursor only while the window is active (Restocker-Window-Frame.lua).
	ns.GateRestockHighlight(row)

	table.insert(ns.restockCategoryRowPool, row)
	return row
end

-- `group` is nil for the "All items" entry.
local function SetCategoryRow(row, label, count, group, isSelected)
	row.group = group
	row.name:SetText(label)
	row.count:SetText(tostring(count))
	for _, texture in ipairs(row.selected) do
		texture:SetShown(isSelected)
	end
	-- A zero-count category draws only while selected, so it needs no third state.
	if isSelected then
		row.name:SetTextColor(GOLD.r, GOLD.g, GOLD.b)
		row.count:SetTextColor(GOLD.r, GOLD.g, GOLD.b)
	else
		row.name:SetTextColor(ROW_LABEL.r, ROW_LABEL.g, ROW_LABEL.b)
		row.count:SetTextColor(ROW_COUNT.r, ROW_COUNT.g, ROW_COUNT.b)
	end
end

function ns.CreateRestockGroupPane(parent, listInset, topInset)
	local pane = CreateFrame("Frame", nil, parent)
	-- The same top and bottom insets the table uses, so the two line up row for row.
	pane:SetPoint("TOPLEFT", listInset, "TOPLEFT", 8, -topInset)
	pane:SetPoint("BOTTOMLEFT", listInset, "BOTTOMLEFT", 8, ns.RESTOCK_LIST_BOTTOM_INSET)
	pane:SetWidth(ns.restockGroupPaneWidth)

	--[[
	    Its own scroll frame, but a bare one driven by the wheel rather than
	    UIPanelScrollFrameTemplate. That template's bar would take its width off
	    the narrow pane permanently, while the type list only overflows at the
	    smallest window heights, so the bar would sit invisible almost all of the
	    time.
	]]
	local scroll = CreateFrame("ScrollFrame", nil, pane)
	scroll:SetAllPoints(pane)

	local child = CreateFrame("Frame", nil, scroll)
	child:SetSize(scroll:GetWidth(), 1)
	scroll:SetScrollChild(child)

	scroll:EnableMouseWheel(true)
	scroll:SetScript("OnMouseWheel", function(self, delta)
		--[[
		    Clamped both ends: an unclamped SetVerticalScroll happily scrolls a short
		    list off the top and leaves the pane looking empty.
		]]
		local maxScroll = math.max(0, self:GetScrollChild():GetHeight() - self:GetHeight())
		local target = self:GetVerticalScroll() - (delta * GROUP_ROW_HEIGHT * 2)
		self:SetVerticalScroll(math.max(0, math.min(maxScroll, target)))
	end)
	pane.scrollFrame = scroll
	pane.scrollChild = child

	ns.restockGroupPane = pane
	return pane
end

--[[
    Refill the pane from the current list. Called by ns.UpdateRestockList, so the counts
    and the set of categories track every add, remove and keystroke in the filter
    box without anything else having to remember to ask.
]]
function ns.UpdateRestockGroupPane(items, view)
	local pane = ns.restockGroupPane
	if not pane then
		return
	end

	for _, row in ipairs(ns.restockCategoryRowPool) do
		row.isInUse = false
		row:SetParent(ns.restockHiddenFrame)
		row:Hide()
	end

	local groups, total = ns.BuildRestockGroupList(items, view)
	local child = pane.scrollChild
	--[[
	    GetWidth reads 0 until the frame has been laid out, which the very first
	    Update can beat. Falling back to the pane's own fixed width keeps that first
	    pass from building a column of zero-width rows that never get re-measured,
	    since a row is only resized when the pane is refilled.
	]]
	local width = pane.scrollFrame:GetWidth()
	if not width or width <= 0 then
		width = ns.restockGroupPaneWidth
	end
	local offset = 0
	local typeRows = {} -- the rows under All, striped once they're all placed

	local function Place(label, count, group)
		local row = GetCategoryRow()
		row.isInUse = true
		row:SetParent(child)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -offset)
		row:SetWidth(width)
		SetCategoryRow(row, label, count, group, ns.restockSelectedGroup == group)
		row.stripe:Hide()
		row:Show()
		offset = offset + GROUP_ROW_HEIGHT
		if group ~= nil then
			typeRows[#typeRows + 1] = row
		end
	end

	Place(L["RESTOCKER_GROUP_ALL"], total, nil)
	offset = offset + 8 -- a break under All, which is not one of the types

	local selectedShown = (ns.restockSelectedGroup == nil)
	for _, group in ipairs(groups) do
		Place(group.label, group.count, group.group)
		if group.group == ns.restockSelectedGroup then
			selectedShown = true
		end
	end

	--[[
	    A category only appears while it holds something, so filtering everything out
	    of the SELECTED one would take its row away with it -- leaving an empty list,
	    no visible selection, and nothing on screen explaining either. Keep it,
	    showing the zero: the list is empty because this category is selected and the
	    filter matches none of it, and the row is still there to click away from.
	]]
	if not selectedShown then
		Place(ns.GetRestockGroupLabel(ns.restockSelectedGroup), 0, ns.restockSelectedGroup)
	end

	if #typeRows >= MIN_STRIPED_ROWS then
		for index, row in ipairs(typeRows) do
			row.stripe:SetShown(index % 2 == 0)
		end
	end

	child:SetWidth(width)
	child:SetHeight(math.max(1, offset))
end
