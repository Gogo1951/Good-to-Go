local _, ns = ...
local Data = ns.Data
local L = ns.L
local Kit = ns.MenuKit
local LSM = LibStub("LibSharedMedia-3.0")

local GetColor = ns.GetColor
local UpdateCooldowns = ns.UpdateBuffDutyCooldowns
local UpdateRange = ns.UpdateBuffDutyRange

local Layout = ns.buffDutyLayout
local Signature = Layout.Signature
local GridSlots = Layout.GridSlots
local PlaceLines = Layout.PlaceLines
local IconsUnder = Layout.IconsUnder

--[[
    The Buff Duty window's frames: draws the sections Features/Buff-Duty/Buff-Duty.lua builds
    as a click-to-cast list. Every list icon is a SecureActionButtonTemplate button,
    because casting a spell from a click is protected -- and that one fact shapes
    this file. A secure button's attributes, position and visibility can only
    change out of combat, so everything that lays the window out refuses to run
    in combat, and the caller redraws once combat ends. Mid-fight only alpha
    (the range fade), which the client allows on a protected frame, and the
    cooldown swipes, plain children of the buttons, still change.

    The Party-Buffs icons and their hover menu are
    Buff-Duty-Party-Buffs.lua; the list icons' pool and scripts are
    Buff-Duty-Icons.lua; the signature, grid and line placing are
    Buff-Duty-Layout.lua; the icons' cooldown swipes and range fade are
    Buff-Duty-Icon-State.lua; the icons' secure attributes are
    Buff-Duty-Button-Attributes.lua; the window's saved position is
    Buff-Duty-Position.lua.

    Two frames stack so combat visibility and our own never fight: the anchor
    belongs to a secure state driver (Hide in Combat), and the content inside it
    is shown and hidden by this file, out of combat only. The content carries a
    title bar whose close button hides Buff Duty until the next login or
    reload, or until you join a group, saving nothing (ns.CloseBuffDuty).
]]

--------------------------------------------------------------------------------
-- Layout
--------------------------------------------------------------------------------

local ICON_SIZE = Data.BUFF_DUTY_ICON_SIZE
local ICON_GAP = Layout.ICON_GAP
local ICON_STEP = ICON_SIZE + ICON_GAP
-- The max keeps a long NPC name or "Pet (Owner)" label from pushing the icons across the screen.
local MAX_NAME_WIDTH = 256
local NAME_GAP = Layout.NAME_GAP
local MAIN_GRID = Layout.MAIN_GRID
local FOLD_SIZE = Layout.FOLD_SIZE
-- Every line under a heading, a member's too; a pet sits 16 in from the heading, 8 past its owner.
local MEMBER_INDENT = Data.BUFF_DUTY_ROW_INDENT
--[[
    The sections before the parties (Self-Buffs, Party-Buffs, Target, Return the Favor) run down the top;
    the parties go under them PARTIES_PER_ROW to a row, so a full raid's
    eight groups stand four rows high instead of running off the screen.
]]
local PARTIES_PER_ROW = 2
local COLUMN_GAP = 16
local PET_INDENT = 16
--[[
    Menu-Kit's numbers (Style Guide → WINDOWS), kept compact (the maintainer's
    pick): the body starts right under the title, groups sit edge to edge, and
    the Options line follows the last row with no spacer or separator.
]]
local EDGE = Kit.WINDOW_EDGE
-- The title's line spaced as a row is: a row holds 8 above its text, and the title's text sits EDGE down.
local BODY_TOP = EDGE - 8 + Kit.ROW_HEIGHT
local CLOSE_SIZE = Kit.WINDOW_HEADER_HEIGHT
local TITLE_CLOSE_GAP = 8

--------------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------------

local anchor, content, title, keyRow, footer

-- The window's font as SetFont takes it, or nil for the game's own (GameFontHighlight).
local windowFont

-- Set when a drag is let go in combat, so ns.ApplyBuffDutySettings stops and saves it once combat ends.
local stopPending = false
local labels, usedLabels = {}, 0
local pool = ns.buffDutyIconPool
local icons = pool.buttons
local lastSignature
local held = Layout.held

local function ForgetHeldLayout()
	held.columns, held.width, held.partyWidth, held.partyBuffs = {}, 0, 0, 0
end

--[[
    The Options line shows only while the window is active (the maintainer's
    pick); inactive, the window ends at the line above it. The anchor holds the
    secure icons, so its height changes only out of combat: mid-fight the line
    shows only if the window is already tall enough for it, and the redraw at
    combat's end sets the height.
]]
local heightWithOptions, heightWithoutOptions

local function ShowOptionsWhenActive()
	if not content or not heightWithOptions then
		return
	end
	local active = Kit.IsWindowActive(content)
	local show = active
	if InCombatLockdown() then
		show = active and anchor:GetHeight() >= heightWithOptions - 0.5
	else
		anchor:SetHeight(active and heightWithOptions or heightWithoutOptions)
	end
	footer:SetShown(show)
end

-- The macro row has no flyout, so it stays out of the kit's focus rows, whose menus the kit opens on hover.
local function LightMacroRowWhenActive()
	keyRow.highlight:SetAlpha(Kit.IsWindowActive(content) and 1 or 0)
end

--[[
    The held layout only matters under the cursor, so a click's icons don't
    slide away. Once the mouse leaves, the window redraws to fit what it
    shows now; in combat it waits, since the icons are secure.
]]
local LEAVE_CHECK_INTERVAL = 0.5
local leaveTicker

local function StopLeaveWatch()
	if leaveTicker then
		leaveTicker:Cancel()
		leaveTicker = nil
	end
end

local function CheckLeave()
	if not content:IsShown() then
		StopLeaveWatch()
		return
	end
	if InCombatLockdown() or content:IsMouseOver() then
		return
	end
	StopLeaveWatch()
	lastSignature = nil
	ns.RequestBuffDutyRefresh()
end

local function WatchForLeave()
	if not leaveTicker then
		leaveTicker = C_Timer.NewTicker(LEAVE_CHECK_INTERVAL, CheckLeave)
	end
end

local function RosterKey()
	return (IsInRaid() and "raid" or "party") .. GetNumGroupMembers()
end

--------------------------------------------------------------------------------
-- Font
--------------------------------------------------------------------------------

local function SetWindowFont(fontString)
	if windowFont then
		fontString:SetFont(windowFont.path, windowFont.size, windowFont.flags)
	else
		fontString:SetFontObject("GameFontHighlight")
	end
end

--------------------------------------------------------------------------------
-- Labels
--------------------------------------------------------------------------------

local function AcquireLabel()
	usedLabels = usedLabels + 1
	local label = labels[usedLabels]
	if not label then
		label = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		SetWindowFont(label)
		label:SetJustifyH("LEFT")
		label:SetWordWrap(false)
		labels[usedLabels] = label
	end
	return label
end

--------------------------------------------------------------------------------
-- Render
--------------------------------------------------------------------------------

--[[
    A width of 0 lets the text run unconstrained, so the measure is the whole
    name rather than whatever fit the last layout's column.
]]
local function MeasureLabel(text, indent)
	local label = AcquireLabel()
	label:SetWidth(0)
	label:SetText(text)
	return label, indent + label:GetStringWidth()
end

-- A line's name with its indent, whole points, so the label set to it never cuts the last letter.
local function NameWidth(width)
	return math.min(math.ceil(width), MAX_NAME_WIDTH)
end

local function ReleaseAll()
	for i = 1, usedLabels do
		labels[i]:Hide()
	end
	for i = 1, pool.used do
		icons[i]:Hide()
		icons[i].spec = nil
	end
	usedLabels, pool.used = 0, 0
	ns.ReleaseBuffDutyOtherIcons()
	Layout.ReleaseFoldButtons()
	Layout.ReleaseMenuButtons()
end

--[[
    `otherBuffs` is the Party-Buffs section's icons: the raid buffs your group
    is missing (Buff-Duty-Other-Classes.lua). Not a section of its own in
    `sections`, since the Buff Key never casts them and their icons aren't
    secure buttons, but drawn like one, under Self-Buffs.
]]
local PARTY_BUFFS_GRID = "partyBuffs"

--[[
    The sections whose rows line up in cast order instead of by column: the
    next cast leftmost, the rest closing up behind it as each one goes out,
    the row against the right edge (Buff-Duty-Layout.lua's packed lines).
]]
local CAST_ORDER_KINDS = { self = true, target = true, favor = true }

--[[
    Each of those sections' icons' place in the Buff Key's order
    (BuffDuty.CastOrder). An icon the key never casts (Winterfall Firewater)
    goes after the rest, in the row's own order.
]]
local function CastRanks(sections)
	local ordered = {}
	for _, section in ipairs(sections) do
		if CAST_ORDER_KINDS[section.kind] then
			ordered[#ordered + 1] = section
		end
	end
	local ranks = {}
	for index, spec in ipairs(ns.BuffDuty.CastOrder(ordered)) do
		ranks[spec] = index
	end
	return ranks
end

local function InCastOrder(specs, ranks)
	local sorted, place = {}, {}
	for index, spec in ipairs(specs) do
		sorted[index] = spec
		place[spec] = index
	end
	table.sort(sorted, function(a, b)
		local rankA, rankB = ranks[a] or math.huge, ranks[b] or math.huge
		if rankA ~= rankB then
			return rankA < rankB
		end
		return place[a] < place[b]
	end)
	return sorted
end

function ns.RenderBuffDuty(sections, otherBuffs)
	if InCombatLockdown() or not content then
		return
	end
	otherBuffs = otherBuffs or {}

	local roster = RosterKey()
	if roster ~= held.roster then
		ForgetHeldLayout()
		held.roster = roster
		lastSignature = nil
	end

	local showKeyRow = ns.ShowsBuffDutyMacroRow()
	local signature = Signature(sections, otherBuffs) .. (showKeyRow and "|?keyRow" or "")
	if signature ~= lastSignature then
		lastSignature = signature
		ReleaseAll()
		if content:IsMouseOver() then
			WatchForLeave()
		else
			ForgetHeldLayout()
		end

		--[[
		    Two passes: every label is measured before any is placed, because
		    the window is as wide as its widest line, name and icons together.
		]]
		local top, partyRows = {}, {}
		local parties = 0
		-- Once any line has a menu or a fold button, every line's icons end before the arrow's column.
		local anyMenu, anyFold = false, false
		local partyBuffsPlaced = #otherBuffs == 0
		local castRanks
		local function AddPartyBuffs()
			partyBuffsPlaced = true
			local label, labelWidth = MeasureLabel(GetColor("TITLE") .. L["BUFF_DUTY_ASK_OTHERS"] .. "|r", 0)
			top[#top + 1] = {
				label = label,
				indent = 0,
				nameWidth = NameWidth(labelWidth),
				specs = {},
				partyBuffs = otherBuffs,
				grid = PARTY_BUFFS_GRID,
				header = true,
			}
		end
		for _, section in ipairs(sections) do
			if not partyBuffsPlaced and section.kind ~= "self" then
				AddPartyBuffs()
			end
			local lines = top
			if section.party then
				parties = parties + 1
				local index = math.ceil(parties / PARTIES_PER_ROW)
				partyRows[index] = partyRows[index] or {}
				lines = {}
				table.insert(partyRows[index], lines)
			end
			local grid = section.grid or MAIN_GRID
			local packed = CAST_ORDER_KINDS[section.kind] or false
			local function Measure(text, indent, specs, lineGrid, header, from)
				local label, width = MeasureLabel(text, indent)
				if packed then
					castRanks = castRanks or CastRanks(sections)
					specs = InCastOrder(specs, castRanks)
				end
				local line = {
					label = label,
					indent = indent,
					nameWidth = NameWidth(width),
					specs = specs,
					grid = lineGrid,
					header = header,
					packed = packed,
					menu = from.menu,
				}
				if from.menu then
					anyMenu = true
				end
				if from.missing then
					line.missingLabel, line.missingWidth =
						MeasureLabel(GetColor("OFF") .. L["BUFF_DUTY_MISSING_INVENTORY"] .. "|r", 0)
				end
				lines[#lines + 1] = line
				return line
			end
			-- Each icon's tooltip is headed by its section; a party member's go by their own name (Buff-Duty-Icons.lua).
			local function TagSection(specs, sectionTitle)
				for _, spec in ipairs(specs) do
					spec.sectionTitle = sectionTitle
				end
			end
			TagSection(section.icons, section.label)
			for _, row in ipairs(section.rows) do
				TagSection(row.icons, not section.party and section.label or nil)
			end
			local head = Measure(GetColor("TITLE") .. section.label .. "|r", 0, section.icons, grid, true, section)
			if section.foldable then
				head.fold = { subgroup = section.subgroup, folded = section.folded or false }
				anyFold = true
			end
			for _, row in ipairs(section.rows) do
				Measure(
					row.label,
					row.indent or (row.pet and PET_INDENT or MEMBER_INDENT),
					row.icons,
					row.grid or grid,
					nil,
					row
				)
			end
		end
		if not partyBuffsPlaced then
			AddPartyBuffs()
		end
		local offsetsByGrid, iconWidths = GridSlots(sections)
		held.partyBuffs = math.max(held.partyBuffs, #otherBuffs)
		iconWidths[PARTY_BUFFS_GRID] = held.partyBuffs * ICON_STEP - ICON_GAP

		-- How far a line's icons reach in from its right end: a packed line's are its own, a grid line's start at its first column.
		local function IconSpan(line)
			if line.partyBuffs then
				return iconWidths[PARTY_BUFFS_GRID]
			end
			local specs = line.specs
			if #specs == 0 then
				return 0
			end
			if line.packed then
				return #specs * ICON_STEP - ICON_GAP
			end
			local offsets, first = offsetsByGrid[line.grid], math.huge
			for _, spec in ipairs(specs) do
				first = math.min(first, offsets[spec.column])
			end
			return iconWidths[line.grid] - first
		end
		-- How far icons on the row under a line reach from its indent.
		local function UnderSpan(line)
			if line.packed then
				return #line.specs * ICON_STEP - ICON_GAP
			end
			local offsets, last = offsetsByGrid[line.grid], 0
			for _, spec in ipairs(line.specs) do
				last = math.max(last, offsets[spec.column])
			end
			return last + ICON_SIZE
		end
		--[[
		    A line needs its own name and its own icons, never the longest name
		    plus the widest icons. Missing Inventory! sits after its icons and
		    widens the line. A line whose icons sit on the row under it needs
		    its name or its icons, whichever is wider.
		]]
		local function LineWidth(line, withMenus)
			local missing = line.missingWidth or 0
			if withMenus and IconsUnder(line) then
				return math.max(
					line.nameWidth + (missing > 0 and NAME_GAP + missing or 0),
					line.indent + UnderSpan(line)
				)
			end
			local span = IconSpan(line)
			if missing > 0 then
				span = span + (span > 0 and ICON_GAP or 0) + missing
			end
			return line.nameWidth + (span > 0 and NAME_GAP + span or 0)
		end
		--[[
		    The right end of every column is the arrow's room, which a group's
		    fold button shares: an arrow's width, or the button's when wider.
		    Each party column keeps its own, so a raid group's button ends its
		    column as the arrows end the window.
		]]
		local arrowWidth = anyMenu and math.ceil(footer.arrow:GetStringWidth()) or 0
		local rightColumn = (anyMenu or anyFold) and math.max(arrowWidth, anyFold and FOLD_SIZE or 0) + ICON_GAP or 0

		--[[
		    Never narrower than the title plus the close button, or than the
		    key row while it shows, which never wraps. While the cursor is over
		    the window its width and each party's are held, so a cast never
		    slides the icons out from under it.
		]]
		local width = math.max(math.ceil(title:GetStringWidth()) + TITLE_CLOSE_GAP + CLOSE_SIZE, held.width)
		if showKeyRow then
			width = math.max(width, math.ceil(keyRow.left:GetStringWidth()))
		end
		for _, line in ipairs(top) do
			width = math.max(width, LineWidth(line, anyMenu) + rightColumn)
		end
		local partyWidth = held.partyWidth
		for _, partyRow in ipairs(partyRows) do
			for _, lines in ipairs(partyRow) do
				for _, line in ipairs(lines) do
					partyWidth = math.max(partyWidth, LineWidth(line) + rightColumn)
				end
			end
		end
		local partyColumns = math.min(parties, PARTIES_PER_ROW)
		if partyColumns > 0 then
			width = math.max(width, partyColumns * (partyWidth + COLUMN_GAP) - COLUMN_GAP)
		end
		held.width, held.partyWidth = width, partyWidth

		-- Every line's icons end before the arrow column, so they line up and each arrow ends where Options' does.
		local windowWidth = Kit.WindowWidth(width)
		local inner = windowWidth - EDGE * 2
		local edge = windowWidth - EDGE
		local y = PlaceLines(top, EDGE, edge - rightColumn, edge, -BODY_TOP, offsetsByGrid, iconWidths, anyMenu)
		--[[
		    One party takes the window's width, so its icons end with the lines
		    above. Side by side, parties stay COLUMN_GAP apart and share the
		    extra width, so the last party ends at the right edge too.
		]]
		if partyColumns == 1 then
			partyWidth = inner
		elseif partyColumns > 1 then
			partyWidth = (inner - (partyColumns - 1) * COLUMN_GAP) / partyColumns
		end
		local stride = partyWidth + COLUMN_GAP
		for _, partyRow in ipairs(partyRows) do
			local nextY = y
			for index, lines in ipairs(partyRow) do
				local x = EDGE + (index - 1) * stride
				local columnEdge = x + partyWidth
				local partyY = PlaceLines(lines, x, columnEdge - rightColumn, columnEdge, y, offsetsByGrid, iconWidths)
				nextY = math.min(nextY, partyY)
			end
			y = nextY
		end

		if showKeyRow then
			y = Kit.PlaceWindowRow(keyRow, y)
			keyRow:Show()
		else
			keyRow:Hide()
		end
		heightWithoutOptions = Kit.WindowHeight(y)
		y = Kit.PlaceWindowRow(footer, y)
		-- 16 under the Options line's text, never rounded.
		heightWithOptions = Kit.WindowHeight(y)

		anchor:SetWidth(windowWidth)
	end
	ShowOptionsWhenActive()

	content:Show()
	pool.rosterStale = false
	UpdateCooldowns()
	UpdateRange()
	ns.StartBuffDutyRangeTicker()
end

--[[
    Your target changed: every icon that casts at "target" or "targetpet" now
    aims at someone the window never looked at, so each is stripped and hidden
    before the redraw. If the redraw then fails, no button is left behind to
    cast an NPC's buff on the player you targeted next.
]]
function ns.DropBuffDutyTargetIcons()
	if InCombatLockdown() or not content then
		return
	end
	for i = 1, pool.used do
		local button = icons[i]
		local unit = button.spec and button.spec.unit
		if unit == "target" or unit == "targetpet" then
			ns.SetBuffButtonAttributes(button, nil)
			button.spec = nil
			button:Hide()
		end
	end
	lastSignature = nil
end

function ns.HideBuffDuty()
	if InCombatLockdown() or not content then
		return
	end
	content:Hide()
	ForgetHeldLayout()
	StopLeaveWatch()
	lastSignature = nil
	pool.rosterStale = false
	ns.HideBuffDutyRoster()
	ns.StopBuffDutyRangeTicker()
end

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

--[[
    Applies Hide in Combat and the saved position. Returns false when combat
    blocks it -- the state driver and the anchor are both protected then -- so
    the caller can apply it again once combat ends.
]]
function ns.ApplyBuffDutySettings()
	if InCombatLockdown() or not anchor then
		return false
	end
	-- A drag let go in combat (OnDragStop below) ends here, where the anchor may move again.
	if stopPending then
		stopPending = false
		anchor:StopMovingOrSizing()
		ns.SaveBuffDutyPosition(anchor)
	end
	if ns.db.global.buffWindow.hideInCombat then
		RegisterStateDriver(anchor, "visibility", "[combat] hide; show")
	else
		UnregisterStateDriver(anchor, "visibility")
		anchor:Show()
	end
	ns.RestoreBuffDutyPosition(anchor)
	-- A settings change can change how the list is drawn without changing its rows.
	lastSignature = nil
	ForgetHeldLayout()
	return true
end

--[[
    The background alone takes Window Opacity: the plate fades, the text and
    icons on it don't. The plate is no secure frame, so this works in combat.
    preview, a percent, shows that one without saving it (a hovered choice);
    without it, the saved one.
]]
function ns.ApplyBuffDutyOpacity(preview)
	local plate = content and content.menuKitPlate
	if plate then
		local percent = preview or ns.db.global.buffWindow.windowOpacity or 40
		plate:SetAlpha(math.max(0, math.min(100, percent)) / 100)
	end
end

--[[
    The title, every name and heading, the Options line and the key hint take
    the window's font; the icons' counts and cooldowns keep the game's. Both
    settings at their defaults put back GameFontHighlight itself. previewFont
    and previewSize show a choice unsaved. A new font measures every name
    again at the next redraw, which waits for the end of combat.
]]
function ns.ApplyBuffDutyFont(previewFont, previewSize)
	if not content then
		return
	end
	local settings = ns.db.global.buffWindow
	local name = previewFont or settings.font or Data.BUFF_DUTY_FONT_DEFAULT
	local size = previewSize or settings.fontSize or Data.BUFF_DUTY_FONT_SIZE_DEFAULT
	local path, defaultSize, flags = GameFontHighlight:GetFont()
	if name == Data.BUFF_DUTY_FONT_DEFAULT and size == Data.BUFF_DUTY_FONT_SIZE_DEFAULT then
		windowFont = nil
	else
		if name ~= Data.BUFF_DUTY_FONT_DEFAULT then
			path = LSM:Fetch("font", name) or path
		end
		windowFont = { path = path, size = size or defaultSize, flags = flags }
	end
	SetWindowFont(title)
	SetWindowFont(keyRow.left)
	SetWindowFont(footer.left)
	for _, label in ipairs(labels) do
		SetWindowFont(label)
	end
	lastSignature = nil
	ForgetHeldLayout()
	if content:IsShown() then
		ns.RequestBuffDutyRefresh()
	end
end

-- A saved font from another add-on may register after this one loads; it shows once it does.
LSM.RegisterCallback(ns, "LibSharedMedia_Registered", function(_, mediaType, key)
	if mediaType == "font" and ns.db and key == ns.db.global.buffWindow.font then
		ns.ApplyBuffDutyFont()
	end
end)

--------------------------------------------------------------------------------
-- Setup
--------------------------------------------------------------------------------

function ns.CreateBuffDutyFrame()
	anchor = CreateFrame("Frame", nil, UIParent)
	anchor:SetSize(1, 1)
	anchor:SetMovable(true)
	anchor:SetClampedToScreen(true)
	anchor:SetFrameStrata("MEDIUM")

	content = CreateFrame("Frame", nil, anchor)
	pool.content = content
	content:SetAllPoints(anchor)
	-- The menus' dark plate with angled corners, so the window reads as one of them.
	Kit.AddPlate(content)
	ns.ApplyBuffDutyOpacity()
	content:EnableMouse(true)
	-- Set only while a drag really moves the window, so a drag of a locked one saves no position.
	local moving = false
	local function StartDrag()
		if not ns.db.global.buffWindow.locked and not InCombatLockdown() then
			moving = true
			anchor:StartMoving()
		end
	end
	--[[
	    StopMovingOrSizing re-anchors to the nearest screen point (often
	    CENTER), so a resize would grow from the middle; re-applying the saved
	    top-right keeps the close button fixed. The anchor holds the secure
	    icons, so a drag let go once combat has begun stops, saves and
	    re-anchors once it ends (ns.ApplyBuffDutySettings).
	]]
	local function StopDrag()
		if not moving then
			return
		end
		moving = false
		if InCombatLockdown() then
			stopPending = true
			ns.QueueBuffDutySettings()
			return
		end
		anchor:StopMovingOrSizing()
		ns.SaveBuffDutyPosition(anchor)
		ns.RestoreBuffDutyPosition(anchor)
	end
	-- The background, and the two rows that cover it (keyRow and footer below), which still take their clicks.
	local function MakeDraggable(frame)
		frame:RegisterForDrag("LeftButton")
		frame:SetScript("OnDragStart", StartDrag)
		frame:SetScript("OnDragStop", StopDrag)
	end
	MakeDraggable(content)

	--[[
	    Titled like the other windows, the add-on's name last: "Buff Duty //
	    GtG" (Kit.WindowTitle), with the close button on the right. Closing
	    hides the window for the session (ns.CloseBuffDuty) through the
	    redraw's own gate, so the next roster or aura change can't reopen it.
	    The template's own click hides its parent, which is protected (it holds
	    the secure icons), so the kit replaces the script outright.
	]]
	local close
	title, close = Kit.AddWindowHeader(content, L["TAB_BUFF_DUTY"], ns.CloseBuffDuty)
	-- Centered on the close button's line, as the kit sets it, with no fixed height to clip a larger font.
	local _, _, _, _, closeY = close:GetPoint(1)
	title:ClearAllPoints()
	title:SetPoint("LEFT", content, "TOPLEFT", Kit.WINDOW_EDGE, closeY)
	title:SetHeight(0)

	--[[
	    Put Buff Duty on Your Bars: a row above Options, flush with it. A click
	    puts the Buff Duty macro on the cursor for a bar (ns.PickUpBuffDutyMacro).
	    It shows until Cast Next Buff has a key or the macro is on a bar, while
	    Show Macro Reminder is on (ns.ShowsBuffDutyMacroRow); UPDATE_BINDINGS
	    asks for a redraw (Features/Key-Bindings.lua), as a bar change does.
	    Like the window's other lines it lights only while the window is
	    active (LightMacroRowWhenActive), and a click makes the window active
	    as it hands over the macro.
	]]
	keyRow = Kit.AddWindowRow(content)
	keyRow.left:SetText(GetColor("INFO") .. L["BUFF_DUTY_KEY_ROW"] .. "|r")
	keyRow.highlight:Show()
	keyRow:EnableMouse(true)
	keyRow:RegisterForClicks("LeftButtonUp")
	keyRow:SetScript("OnClick", function()
		Kit.FocusWindow(content)
		ns.PickUpBuffDutyMacro()
	end)
	MakeDraggable(keyRow)
	keyRow:Hide()

	--[[
	    The Options line (Kit.AddOptionsLine), placed by RenderBuffDuty:
	    hovering it opens the window's switches beside it
	    (Buff-Duty-Options-Menu.lua); a click does too.
	    The line opens Buff Duty's own options menu in place of the kit's,
	    which is left unused: the mini-map menu's Buff Duty flyout shows the same rows.
	    A plain button, not a secure one, so it works in combat too, where a
	    change waits for the redraw combat holds back.
	]]
	footer = Kit.AddOptionsLine(content, L["BUFF_DUTY_MENU_OPTIONS"], function()
		return {}
	end)
	footer.menuKey = "options"
	footer:SetScript("OnEnter", function(self)
		ns.HoverBuffDutyLine(self)
	end)
	footer:SetScript("OnClick", function(self)
		ns.ClickBuffDutyLine(self)
	end)
	MakeDraggable(footer)
	ns.GoldBorderWhenActive(content)
	LightMacroRowWhenActive()
	-- The kit shows its edge as the window turns active and hides it as it goes inactive.
	local edge = content.menuKitFocus.edge
	for _, frame in ipairs({ edge, content }) do
		frame:HookScript("OnShow", ShowOptionsWhenActive)
		frame:HookScript("OnShow", LightMacroRowWhenActive)
	end
	edge:HookScript("OnHide", ShowOptionsWhenActive)
	edge:HookScript("OnHide", LightMacroRowWhenActive)
	ns.ApplyBuffDutyFont()

	content:Hide()
end
