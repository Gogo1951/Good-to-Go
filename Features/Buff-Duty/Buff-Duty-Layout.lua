local _, ns = ...
local Data = ns.Data

local AcquireIcon = ns.AcquireBuffDutyIcon
local SetIcon = ns.SetBuffDutyIcon
local AcquireOtherIcon = ns.AcquireBuffDutyOtherIcon
local SetOtherIcon = ns.SetBuffDutyOtherIcon

local Kit = ns.MenuKit

--[[
    Buff-Duty-Layout -- the Buff Duty window's layout math, shared on
    ns.buffDutyLayout: the redraw signature, the icon grid's columns, and
    placing a run of lines with their icons. Buff-Duty-Frame.lua measures the
    names, sizes the window and calls these, out of combat only.
]]

local Layout = {}
ns.buffDutyLayout = Layout

local ICON_SIZE = Data.BUFF_DUTY_ICON_SIZE
local LABEL_ICON_SIZE = Data.BUFF_DUTY_LABEL_ICON_SIZE
local ICON_GAP = 4
local NAME_GAP = 8
-- Fold buttons, like the icons, sit over the window's rows (Kit.AddWindowRow), which sit one above the window.
local ABOVE_ROWS = 2

--[[
    Held while the cursor is over the window, so it keeps its width as buffs
    are cast: a buffed column stays empty rather than pulling the icons left
    under the cursor. Away from the cursor the window fits what it shows.
]]
local held = { columns = {}, width = 0, partyWidth = 0, partyBuffs = 0 }

local pool = ns.buffDutyIconPool

--[[
    Everything a redraw would write, as one string, so an unchanged list (the
    usual result of a raid's constant aura traffic) skips the redraw entirely.
    That includes whether an icon is held back for a PvP-flagged target, so a
    flag change alone redraws the icons it touches. A field left out keeps
    stale attributes or names on screen.
]]
local function Signature(sections, otherBuffs)
	local parts = {}
	-- The names too: the menu's list, and a counted icon's tooltip, are read off the spec the last redraw set.
	for _, spec in ipairs(otherBuffs) do
		parts[#parts + 1] = "!" .. spec.key .. ":" .. table.concat(spec.recipients, ",")
		for _, group in ipairs(spec.groups) do
			parts[#parts + 1] = group.label .. ":" .. table.concat(group.names, ",")
		end
	end
	local function AddIcons(list)
		for _, spec in ipairs(list) do
			parts[#parts + 1] = spec.column
				.. ":"
				.. (spec.castSpell or spec.spellName or spec.item or ("item:" .. tostring(spec.itemId)))
				.. "@"
				.. (spec.unit or "")
				.. (spec.targetSlot or "")
				.. (spec.macrotext or "")
				.. "~"
				.. (spec.buffExpires or "")
				.. "x"
				.. (spec.count or "")
				.. (spec.needs and table.concat(spec.needs, ",") or "")
				.. "p"
				.. tostring(ns.BuffDuty.PvPFlaggedTarget(spec) or "")
		end
	end
	for _, section in ipairs(sections) do
		parts[#parts + 1] = "#"
			.. (section.grid or "")
			.. section.label
			.. (section.foldable and (section.folded and "+" or "-") or "")
			.. (section.menu and ("^" .. section.menu) or "")
			.. (section.missing and "!" or "")
		AddIcons(section.icons)
		for _, row in ipairs(section.rows) do
			parts[#parts + 1] = (row.pet and ">>" or ">")
				.. (row.grid or "")
				.. row.label
				.. (row.menu and ("^" .. row.menu) or "")
				.. (row.missing and "!" or "")
			AddIcons(row.icons)
		end
	end
	return table.concat(parts, "|")
end

--[[
    A plus while the group is folded, a minus while it's open, and a click
    toggles it (BuffDuty.ToggleGroupFold). Fold buttons are plain, not
    secure: they only ask for a redraw, and a click in combat is ignored.
    Each sits at its group line's right end, in the column the arrows and the
    close button use. Pooled like the icons, and released with them
    (ReleaseFoldButtons).
]]
local FOLD_TEXTURES = {
	[true] = "Interface/Buttons/UI-PlusButton-Up",
	[false] = "Interface/Buttons/UI-MinusButton-Up",
}
local foldButtons, usedFoldButtons = {}, 0

local function OnFoldClick(self)
	ns.BuffDuty.ToggleGroupFold(self.subgroup)
end

-- A drag that starts on a header still moves the window.
local function OnFoldDragStart()
	local content = pool.content
	content:GetScript("OnDragStart")(content)
end

local function OnFoldDragStop()
	local content = pool.content
	content:GetScript("OnDragStop")(content)
end

local function AcquireFoldButton()
	usedFoldButtons = usedFoldButtons + 1
	local button = foldButtons[usedFoldButtons]
	if not button then
		button = CreateFrame("Button", nil, pool.content)
		button:SetFrameLevel(pool.content:GetFrameLevel() + ABOVE_ROWS)
		button:SetSize(LABEL_ICON_SIZE, LABEL_ICON_SIZE)
		button:RegisterForClicks("LeftButtonUp")
		button:RegisterForDrag("LeftButton")
		button.glyph = button:CreateTexture(nil, "ARTWORK")
		button.glyph:SetAllPoints()
		button:SetHighlightTexture("Interface/Buttons/UI-PlusButton-Hilight", "ADD")
		button:SetScript("OnClick", OnFoldClick)
		button:SetScript("OnDragStart", OnFoldDragStart)
		button:SetScript("OnDragStop", OnFoldDragStop)
		-- Lit under the cursor only while the window is active, as its lines are.
		ns.GateBuffDutyHighlight(button, pool.content)
		foldButtons[usedFoldButtons] = button
	end
	return button
end

local function ReleaseFoldButtons()
	for i = 1, usedFoldButtons do
		foldButtons[i]:Hide()
	end
	usedFoldButtons = 0
end

--[[
    A heading with a menu is one window row across the window (Kit.AddWindowRow),
    opening through ns.HoverBuffDutyLine and ns.ClickBuffDutyLine, since every
    row shares Buff Duty's one menu by key. Plain, so they work in combat; kept by menu key
    rather than pooled by place, so an open menu stays on its line across a
    redraw. A line with a menu and icons puts the icons on a plain row under it,
    so reaching for one never opens the menu (Style Guide → MENUS → Sub-menus).
    The line's name is Buff Duty's own label, so the row's sides stay empty.
]]
local menuRows = {}

local function AcquireMenuRow(key)
	local row = menuRows[key]
	if not row then
		row = Kit.AddWindowRow(pool.content, ns.buffDutyOptionsMenu)
		row:SetScript("OnEnter", function(self)
			ns.HoverBuffDutyLine(self)
		end)
		row:SetScript("OnClick", function(self)
			ns.ClickBuffDutyLine(self)
		end)
		row:RegisterForDrag("LeftButton")
		row:SetScript("OnDragStart", OnFoldDragStart)
		row:SetScript("OnDragStop", OnFoldDragStop)
		row.menuKey = key
		menuRows[key] = row
	end
	return row
end

local function ReleaseMenuButtons()
	for _, row in pairs(menuRows) do
		row:Hide()
	end
end

local function IconsUnder(line)
	return line.menu ~= nil and line.specs[1] ~= nil
end

--[[
    `offsets` maps a buff's column to pixels from the grid's first icon; `x`
    and `right` are the window column's edges, `top` the row's top, `edge`
    is the column's own right end, past the arrow's room, where a fold button
    sits. Every line is a Kit.ROW_HEIGHT row, its name and icons centered on
    it. A packed line skips the columns, its icons side by side against the
    right edge, so a cast leaves no gap. withMenus places a line's menu row
    across the window, and moves its icons to the row under it. Returns the
    rows the line takes.
]]
local function PlaceRow(line, x, right, edge, top, offsets, gridWidth, withMenus)
	local content = pool.content
	local y = top - Kit.ROW_HEIGHT / 2
	local label, indent = line.label, line.indent
	local under = withMenus and IconsUnder(line)
	label:ClearAllPoints()
	label:SetPoint("LEFT", content, "TOPLEFT", x + indent, y)
	label:SetWidth(line.nameWidth - indent)
	label:Show()

	if line.menu and withMenus then
		local row = AcquireMenuRow(line.menu)
		Kit.PlaceWindowRow(row, top)
		row:Show()
	end

	-- Missing Inventory! sits at the line's right end, after any icons, which move left to make room.
	if line.missingLabel then
		local missing = line.missingLabel
		missing:ClearAllPoints()
		missing:SetPoint("RIGHT", content, "TOPLEFT", right, y)
		missing:Show()
		right = right - line.missingWidth - ICON_GAP
	end

	if line.fold then
		local button = AcquireFoldButton()
		button:ClearAllPoints()
		button:SetPoint("RIGHT", content, "TOPLEFT", edge, y)
		button.subgroup = line.fold.subgroup
		button.glyph:SetTexture(FOLD_TEXTURES[line.fold.folded])
		button:Show()
	end

	local specs = line.specs
	local iconY = y
	local left = right - (gridWidth or 0)
	local packedLeft = right - (#specs * (ICON_SIZE + ICON_GAP) - ICON_GAP)
	if under then
		iconY = y - Kit.ROW_HEIGHT
		left = x + indent
		packedLeft = left
	end
	for index, spec in ipairs(specs) do
		local button = AcquireIcon()
		button:ClearAllPoints()
		local iconX = line.packed and packedLeft + (index - 1) * (ICON_SIZE + ICON_GAP) or left + offsets[spec.column]
		button:SetPoint("LEFT", content, "TOPLEFT", iconX, iconY)
		SetIcon(button, spec)
	end
	-- The Ask for Buffs header's icons: plain buttons, side by side, ending at the right edge too.
	local partyBuffs = line.partyBuffs or {}
	left = right - (#partyBuffs * (ICON_SIZE + ICON_GAP) - ICON_GAP)
	for index, spec in ipairs(partyBuffs) do
		local button = AcquireOtherIcon(content)
		button:ClearAllPoints()
		button:SetPoint("LEFT", content, "TOPLEFT", left + (index - 1) * (ICON_SIZE + ICON_GAP), y)
		SetOtherIcon(button, spec)
	end
	return under and 2 or 1
end

--[[
    The icons sit in a grid: one column per buff, so a buff lines up down the
    whole window and a party's group buff sits over the single one it
    replaces. A member who doesn't need a buff leaves its cell empty. Only the
    columns some icon uses are kept, in buff order, so a buff nobody needs
    leaves no gap.

    A section can name its own grid: its columns are other buffs than the
    parties', so lining them up with the parties' would only push them right.
    A row can name one too (each weapon hand does). Returns grid ->
    (column -> pixels from the first icon), and grid -> the icons' whole
    width. The party columns share one grid, so a buff sits at the same place
    in each. The columns the window holds (held.columns) are kept too.
]]
local MAIN_GRID = "main"

local function GridSlots(sections)
	local used = held.columns
	local function Mark(grid, list)
		used[grid] = used[grid] or {}
		for _, spec in ipairs(list) do
			used[grid][spec.column] = true
		end
	end
	for _, section in ipairs(sections) do
		local grid = section.grid or MAIN_GRID
		Mark(grid, section.icons)
		for _, row in ipairs(section.rows) do
			Mark(row.grid or grid, row.icons)
		end
	end

	local offsetsByGrid, widths = {}, {}
	for grid, columnSet in pairs(used) do
		local columns = {}
		for column in pairs(columnSet) do
			columns[#columns + 1] = column
		end
		table.sort(columns)
		local offsets, x = {}, 0
		for slot, column in ipairs(columns) do
			if slot > 1 then
				x = x + ICON_SIZE + ICON_GAP
			end
			offsets[column] = x
		end
		offsetsByGrid[grid] = offsets
		widths[grid] = #columns > 0 and x + ICON_SIZE or 0
	end
	return offsetsByGrid, widths
end

-- Rows stack edge to edge, groups too: their gold headings set them apart. Returns this run's lowest row edge.
local function PlaceLines(lines, x, right, edge, top, offsetsByGrid, widths, withMenus)
	for _, line in ipairs(lines) do
		local rows = PlaceRow(line, x, right, edge, top, offsetsByGrid[line.grid], widths[line.grid], withMenus)
		top = top - rows * Kit.ROW_HEIGHT
	end
	return top
end

Layout.ICON_GAP = ICON_GAP
Layout.FOLD_SIZE = LABEL_ICON_SIZE
Layout.NAME_GAP = NAME_GAP
Layout.MAIN_GRID = MAIN_GRID
Layout.held = held
Layout.Signature = Signature
Layout.IconsUnder = IconsUnder
Layout.GridSlots = GridSlots
Layout.PlaceLines = PlaceLines
Layout.ReleaseFoldButtons = ReleaseFoldButtons
Layout.ReleaseMenuButtons = ReleaseMenuButtons
Layout.ABOVE_ROWS = ABOVE_ROWS
