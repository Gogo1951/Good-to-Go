local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor
local TOOLTIP_BODY = ns.COLORS_RGB.TEXT
local TOOLTIP_TITLE = ns.COLORS_RGB.TITLE
local TOOLTIP_MUTED = ns.COLORS_RGB.MUTED
local StackChoices = ns.StarterStackChoices
local StackLabel = ns.StarterStackLabel
local OfferedSections = ns.StarterOfferedSections

--------------------------------------------------------------------------------
-- Staples Window
--------------------------------------------------------------------------------

--[[
    The window that opens after login when a level-6+ character has nothing on
    their Restock List, and from the Restock List's Pick Staples button,
    offering the staples -- foods, water, class reagents, ammo -- as one-tick
    suggestions, a few of them pre-ticked for the class. The categories are
    rows in Restocker-Starter-Categories.lua (ns.STARTER_LIST_CATEGORIES); the trigger, the
    defaults and what every tick does live in Restocker-Starter-List.lua. This
    file draws them, and clears the Restock List's New flags when it closes.
    Which sections and stack counts it offers is Restocker-Starter-Sections.lua.

    It wears the Restock List's frame (Restocker-Window-Frame.lua), on the
    menu plate: the title with its close button, then the intro in a band of
    its own where the Restock List's controls row sits, so it never scrolls
    and the scroll bar starts under it, clear of the close button as the
    Restock List's does; the staples scroll under that, and in the footer a Done
    button and, on the login route, the way back to the list. There is no don't-show-again: the window only adds what is
    ticked, and a player who wants none of it turns the Restocker off.
    Nothing here is protected.
]]

local BANDS = ns.RESTOCK_WINDOW_BANDS
local CONTROL = ns.RESTOCK_CONTROL

--[[
    The width holds two staples side by side with the scroll bar showing, each
    with room for its name between its icon and its count. The
    height is drawn in to what this character is offered, up to the cap: the
    sections are decided by class and level the moment the window opens, and
    how tall the intro comes out depends on the locale's wording. Only a build
    taller than the cap keeps it and scrolls -- a level-60 rogue's, with
    poisons, ammo and reagents under the food.
]]
local WINDOW_WIDTH = 800
local WINDOW_MAX_HEIGHT = 640

local CONTENT_PADDING = 8 -- inside the body, around everything it holds: with the body's own 8, the plate's 16
local SCROLL_BAR_SPACE = 32
-- The intro's band: NEAR above and below its text, as a controls band holds its controls.
local INTRO_GAP = CONTROL.NEAR
local INTRO_WIDTH = WINDOW_WIDTH - 2 * BANDS.CONTROLS_LEFT
local PARAGRAPH_GAP = 8
local SECTION_GAP = 16
-- A section's name on a row of its own, as tall as every other line; its first row's own NEAR sets it off.
local HEADER_HEIGHT = 28
-- A row of controls: the dropdown, the tallest, with NEAR above and below, as the options panel spaces its own.
local ROW_HEIGHT = CONTROL.BAND_HEIGHT
local COLUMN_GAP = 32

local CHECKBOX_SIZE = CONTROL.CHECK_SIZE -- the options panel's checkbox
local ICON_SIZE = 20
local ICON_GAP = CONTROL.NEAR
local NAME_GAP = CONTROL.NEAR
local DROPDOWN_WIDTH = 144
local DROPDOWN_GAP = CONTROL.APART -- the name's end to the count

-- The key the window's cold items wait under (ns.WarmItemCache).
local WARM_KEY = "StaplesWindow"

local window
local openedFromLogin = false

-- Stands in for text built from an item the client has not resolved yet, until the window repaints.
local function LoadingText(itemID)
	return GetColor("MUTED") .. string.format(L["LOADING_ITEM"], itemID) .. "|r"
end

--[[
    Every item an offered staple needs that the client has not resolved yet --
    the one a tick adds, for its stack size, and the one the row is named for
    -- handed to ns.WarmItemCache once as the window opens. It repaints as the
    answers land, once a frame however many land in it, rather than once per item.
]]
local layoutPending = false

local function LayoutNextFrame()
	if layoutPending then
		return
	end
	layoutPending = true
	C_Timer.After(0, function()
		layoutPending = false
		if window and window:IsShown() then
			window:Layout()
		end
	end)
end

local function WarmOfferedItems()
	local coldItemIDs, seen = {}, {}
	local function Cold(itemID)
		if itemID and not seen[itemID] then
			seen[itemID] = true
			coldItemIDs[#coldItemIDs + 1] = itemID
		end
	end
	for _, category in ipairs(ns.GetStarterCategories()) do
		if ns.IsStarterCategoryForClass(category) and ns.IsStarterCategoryAvailable(category) then
			if not ns.GetStarterCategoryStackSize(category) then
				Cold(ns.GetStarterCategoryItemID(category))
			end
			if not ns.GetStarterCategoryName(category) then
				Cold(ns.GetStarterCategoryNameItemID(category))
			end
		end
	end
	ns.WarmItemCache(coldItemIDs, WARM_KEY, LayoutNextFrame)
end

--------------------------------------------------------------------------------
-- Pools
--------------------------------------------------------------------------------

-- Acquire hands out pooled frames in order; Release hides the ones the last layout used.
local function Pool(create)
	local pool = { used = 0 }
	function pool.Acquire()
		pool.used = pool.used + 1
		local item = pool[pool.used]
		if not item then
			item = create()
			pool[pool.used] = item
		end
		item:Show()
		return item
	end
	function pool.Release()
		for index = 1, #pool do
			pool[index]:Hide()
		end
		pool.used = 0
	end
	return pool
end

--------------------------------------------------------------------------------
-- Stacks Dropdown
--------------------------------------------------------------------------------

--[[
    On the kit's menu, never WowStyle1DropdownTemplate or the game's context
    menu: the maintainer's choice for every menu the add-on opens. Each count
    is a value on the right, most first.
]]
local function StacksEntries(category)
	local entries = {}
	local choices = StackChoices(category)
	for index = #choices, 1, -1 do
		local stacks = choices[index]
		local selected = ns.GetStarterCategoryStacks(category) == stacks
		entries[#entries + 1] = ns.RestockChoiceRow(nil, StackLabel(category, stacks), selected, function()
			ns.SetStarterCategoryStacks(category, stacks)
			-- picking a count can tick the box opposite (see ns.SetStarterCategoryStacks)
			if window and window:IsShown() then
				window:Layout()
			end
		end)
	end
	return entries
end

-- The staple's name titles the tooltip; the sentence says what the count means.
local function ShowStacksTooltip(owner, category)
	if not category then
		return
	end
	local text
	if category.countsItems then
		text = L["STARTER_POPUP_COUNT_DESCRIPTION"]
	else
		local stackSize = ns.GetStarterCategoryStackSize(category)
		text = stackSize and string.format(L["STARTER_POPUP_STACKS_DESCRIPTION"], stackSize)
			or LoadingText(ns.GetStarterCategoryItemID(category))
	end
	local title = ns.GetStarterCategoryName(category) or LoadingText(ns.GetStarterCategoryItemID(category))
	ns.ShowRestockerTooltip(owner, title, text)
end

-- The window's dropdown (ns.CreateRestockDropdown), the options panel's own, so it reads as a picker.
local function CreateStacksDropdown(parent)
	local dropdown
	dropdown = ns.CreateRestockDropdown(parent, DROPDOWN_WIDTH, function()
		if not dropdown.category then
			return
		end
		if ns.RestockMenu:IsOpenFor(dropdown) then
			ns.RestockMenu:Close()
			return
		end
		-- The control's own tooltip would sit over the menu it opened.
		GameTooltip:Hide()
		ns.RestockMenu:Open(dropdown, StacksEntries(dropdown.category))
	end, true)
	dropdown:SetTooltip(function(owner)
		ShowStacksTooltip(owner, dropdown.category)
	end)
	return dropdown
end

local function RefreshStacksDropdown(dropdown, category)
	dropdown.category = category
	dropdown:SetText(StackLabel(category, ns.GetStarterCategoryStacks(category)))
end

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

--[[
    One staple: the checkbox, the item's icon, its name, and the stacks
    dropdown at the cell's right end. Ticking adds the item --
    Restocker-Starter-List.lua picks the tier for the character's level -- and
    unticking removes it, whichever tier the list is holding by then. The icon
    shows which item a food row, named for its kind, is today; it comes off the
    client's own item table, so it never waits on the server as a name can.
    A fixed-amount staple (a totem) has no dropdown.
]]
local function CreateStapleCell(content)
	local cell = CreateFrame("Frame", nil, content)
	cell:SetHeight(ROW_HEIGHT)

	local checkbox = CreateFrame("CheckButton", nil, cell, "UICheckButtonTemplate")
	checkbox:SetSize(CHECKBOX_SIZE, CHECKBOX_SIZE)
	checkbox:SetPoint("LEFT", cell, "LEFT", 0, 0)
	checkbox:SetScript("OnClick", function(self)
		local checked = self:GetChecked() and true or false
		PlaySound(checked and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF)
		ns.SetStarterCategory(cell.category, checked)
		window:Layout()
	end)
	cell.checkbox = checkbox

	local icon = cell:CreateTexture(nil, "ARTWORK")
	icon:SetSize(ICON_SIZE, ICON_SIZE)
	icon:SetPoint("LEFT", checkbox, "RIGHT", ICON_GAP, 0)
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	cell.icon = icon

	local dropdown = CreateStacksDropdown(cell)
	dropdown:SetPoint("RIGHT", cell, "RIGHT", 0, 0)
	cell.dropdown = dropdown

	--[[
	    The name takes the room between the icon and the dropdown, truncating
	    rather than running under it. A button only so it can be hovered and
	    clicked: a click on the name ticks the box, as a checkbox label does.
	]]
	local label = CreateFrame("Button", nil, cell)
	label:SetPoint("LEFT", icon, "LEFT", 0, 0)
	label:SetHeight(ROW_HEIGHT)
	local name = label:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	name:SetPoint("LEFT", icon, "RIGHT", NAME_GAP, 0)
	name:SetJustifyH("LEFT")
	name:SetWordWrap(false)
	cell.name = name
	cell.label = label
	label:SetScript("OnClick", function()
		checkbox:Click()
	end)
	-- The game's own item tooltip, then after one blank line a section line ("Staples" ... "GtG") over the add-on's line.
	label:SetScript("OnEnter", function(self)
		local category = cell.category
		local body, itemID = ns.DescribeStarterCategory(category)
		if not body then
			ns.ShowRestockerTooltip(self, LoadingText(ns.GetStarterCategoryItemID(category)))
			return
		end
		ns.SetTooltipOwner(self)
		GameTooltip:SetItemByID(itemID)
		GameTooltip:AddLine(" ")
		GameTooltip:AddDoubleLine(
			L["STARTER_POPUP_TITLE"],
			L["ADDON_SHORT_NAME"],
			TOOLTIP_TITLE.r,
			TOOLTIP_TITLE.g,
			TOOLTIP_TITLE.b,
			TOOLTIP_MUTED.r,
			TOOLTIP_MUTED.g,
			TOOLTIP_MUTED.b
		)
		GameTooltip:AddLine(body, TOOLTIP_BODY.r, TOOLTIP_BODY.g, TOOLTIP_BODY.b, true)
		GameTooltip:Show()
	end)
	label:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)

	-- The dropdown is AceGUI's, which a skin dresses as it dresses the options panel's.
	ns.ApplyRestockerElvUISkin(nil, nil, { checkbox })
	-- After the skin, so a skin that resizes the box can't shrink it.
	checkbox:SetSize(CHECKBOX_SIZE, CHECKBOX_SIZE)
	return cell
end

local function FillStapleCell(cell, category, width)
	cell.category = category
	cell:SetWidth(width)
	cell.checkbox:SetChecked(ns.IsStarterCategoryChecked(category))

	local itemID = ns.GetStarterCategoryItemID(category)
	cell.icon:SetTexture(itemID and C_Item.GetItemIconByID(itemID) or ns.QUESTION_MARK_ICON)
	cell.name:SetText(ns.GetStarterCategoryName(category) or LoadingText(ns.GetStarterCategoryNameItemID(category)))

	local hasDropdown = not category.fixedAmount
	cell.dropdown:SetShown(hasDropdown)
	if hasDropdown then
		RefreshStacksDropdown(cell.dropdown, category)
		cell.name:SetPoint("RIGHT", cell.dropdown, "LEFT", -DROPDOWN_GAP, 0)
		cell.label:SetPoint("RIGHT", cell.dropdown, "LEFT", -DROPDOWN_GAP, 0)
	else
		cell.name:SetPoint("RIGHT", cell, "RIGHT", 0, 0)
		cell.label:SetPoint("RIGHT", cell, "RIGHT", 0, 0)
	end
end

-- A section's name in gold, set off by space rather than a line.
local function CreateSectionHeader(content)
	local header = CreateFrame("Frame", nil, content)
	header:SetHeight(HEADER_HEIGHT)
	local text = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	text:SetPoint("LEFT", header, "LEFT", 0, 0)
	header.text = text
	return header
end

local function CreateParagraph(content)
	local text = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	text:SetJustifyH("LEFT")
	text:SetWordWrap(true)
	return text
end

--------------------------------------------------------------------------------
-- Layout
--------------------------------------------------------------------------------

--[[
    The intro: a paragraph saying why the window opened and what a check does.
    The opening sentence answers to how the window was reached, because both
    routes are real: the login trigger only fires over an empty list, and
    writes the class's pre-ticked staples onto it just before the window
    opens, while Pick Staples opens it over whatever the player already has.
]]
local function IntroText()
	local introKey = "STARTER_POPUP_INTRO_STOCKED"
	if openedFromLogin then
		introKey = "STARTER_POPUP_INTRO_LOGIN"
	elseif ns.IsRestockListEmpty() then
		introKey = "STARTER_POPUP_INTRO_EMPTY"
	end
	return GetColor("BODY") .. L[introKey] .. " " .. L["STARTER_POPUP_INTRO_HOW"] .. "|r"
end

--[[
    Lays the whole body out from the top, then draws the window in to it, up to
    the cap. Run on every open, on every tick (a tick can change which item a
    row names), and as item names arrive.
]]
local function Layout(frame)
	local content = frame.content
	frame.headers.Release()
	frame.cells.Release()
	frame.paragraphs.Release()

	-- The intro's band, then the scrolling body under it: its height follows the wording, so the body moves with it.
	frame.intro:SetText(IntroText())
	local introBand = INTRO_GAP + math.ceil(frame.intro:GetStringHeight()) + INTRO_GAP
	frame.scrollFrame:ClearAllPoints()
	frame.scrollFrame:SetPoint("TOPLEFT", frame.inset, "TOPLEFT", 0, -introBand)
	frame.scrollFrame:SetPoint("BOTTOMRIGHT", frame.inset, "BOTTOMRIGHT", -SCROLL_BAR_SPACE, 0)

	local width = frame.scrollFrame:GetWidth()
	content:SetWidth(width)
	local inner = width - 2 * CONTENT_PADDING
	local columnWidth = (inner - COLUMN_GAP) / 2
	local y = CONTENT_PADDING

	local function Paragraph(text)
		local paragraph = frame.paragraphs.Acquire()
		paragraph:ClearAllPoints()
		paragraph:SetPoint("TOPLEFT", content, "TOPLEFT", CONTENT_PADDING, -y)
		paragraph:SetWidth(inner)
		paragraph:SetText(text)
		y = y + math.ceil(paragraph:GetStringHeight()) + PARAGRAPH_GAP
	end

	-- A section exists only with staples in it, so none means nothing to offer yet: say so, rather than an empty box.
	local sections = OfferedSections()
	if #sections == 0 then
		Paragraph(GetColor("MUTED") .. L["STARTER_NOTHING_TO_OFFER"] .. "|r")
	end

	-- The first section opens the body; the rest sit SECTION_GAP under the one before.
	for sectionIndex, section in ipairs(sections) do
		if sectionIndex > 1 then
			y = y + SECTION_GAP - PARAGRAPH_GAP
		end
		local header = frame.headers.Acquire()
		header:ClearAllPoints()
		header:SetPoint("TOPLEFT", content, "TOPLEFT", CONTENT_PADDING, -y)
		header:SetWidth(inner)
		header.text:SetText(section.title)
		y = y + HEADER_HEIGHT

		if section.note then
			Paragraph(GetColor("BODY") .. section.note .. "|r")
		end

		for index, category in ipairs(section.categories) do
			local column = (index - 1) % 2
			local cell = frame.cells.Acquire()
			cell:ClearAllPoints()
			cell:SetPoint("TOPLEFT", content, "TOPLEFT", CONTENT_PADDING + column * (columnWidth + COLUMN_GAP), -y)
			FillStapleCell(cell, category, columnWidth)
			if column == 1 or index == #section.categories then
				y = y + ROW_HEIGHT
			end
		end
	end

	y = y + CONTENT_PADDING
	content:SetHeight(y)

	-- Fitted to its rows, with no filler and no floor: as tall as what it holds, up to the cap.
	local chrome = BANDS.TITLE_HEIGHT + introBand + BANDS.FOOTER_HEIGHT + BANDS.FRAME_BORDER
	local height = y + chrome
	frame:SetHeight(math.min(WINDOW_MAX_HEIGHT, height))
end

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------

--[[
    The footer. On every route, a Done button at its right end closes the
    window as its X does, so a player who has picked knows how to finish. On
    the login route only, Done then opens the Restock List, and a hint fills
    the room to its left: the command is how they get the list back once it is
    closed. From the Pick Staples button they already found their own way to it.
]]
local FOOTER_GAP = 16 -- between the hint's end and the Done button

local function CreateFooter(frame)
	local centerY = BANDS.FRAME_BORDER + BANDS.FOOTER_HEIGHT / 2
	local done = ns.CreateRestockerHeaderButton(frame, L["STARTER_POPUP_DONE"])
	done:SetPoint("RIGHT", frame, "BOTTOMRIGHT", -ns.RESTOCK_FOOTER_X, centerY)
	done:SetScript("OnClick", function()
		local fromLogin = openedFromLogin
		frame:Hide()
		if fromLogin then
			ns.ShowRestockWindow()
		end
	end)
	ns.ApplyRestockerElvUISkin(nil, { done })
	frame.doneButton = done

	local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	hint:SetPoint("LEFT", frame, "BOTTOMLEFT", ns.RESTOCK_FOOTER_X, centerY)
	hint:SetPoint("RIGHT", done, "LEFT", -FOOTER_GAP, 0)
	hint:SetJustifyH("LEFT")
	hint:SetWordWrap(false)
	frame.footerHint = hint
end

--[[
    Where the window stands: the spot it was last dragged to, saved account-wide
    as the Restock List's is, or the middle of the screen until then.
]]
local function PlaceWindow(frame)
	local position = ns.restockSettings.staplesPosition
	frame:ClearAllPoints()
	if position and position.point then
		frame:SetPoint(position.point, UIParent, position.relativePoint, position.xOffset, position.yOffset)
	else
		frame:SetPoint("CENTER")
	end
end

-- Written whole: AceDB can clear an empty staplesPosition at logout.
local function SavePosition(frame)
	local point, _, relativePoint, xOffset, yOffset = frame:GetPoint(frame:GetNumPoints())
	ns.restockSettings.staplesPosition =
		{ point = point, relativePoint = relativePoint, xOffset = xOffset, yOffset = yOffset }
end

function ns.HasSavedStaplesPosition()
	local position = ns.restockSettings and ns.restockSettings.staplesPosition
	return position ~= nil and position.point ~= nil
end

-- Reset Position (Options-Restocker.lua): forgets the spot and moves an open window back to the middle.
function ns.ResetStaplesPosition()
	ns.restockSettings.staplesPosition = {}
	if window then
		PlaceWindow(window)
	end
end

local function CreateWindow()
	local frame = ns.CreateRestockerPlateFrame("GoodToGoStaplesFrame", L["STARTER_POPUP_TITLE"])
	frame:SetSize(WINDOW_WIDTH, WINDOW_MAX_HEIGHT)
	PlaceWindow(frame)
	-- Over the Restock List, when it is open behind it.
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePosition(self)
	end)
	table.insert(UISpecialFrames, frame:GetName())
	frame:Hide()

	-- The intro's text starts where the Restock List's controls do, at the plate's body top.
	local intro = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	intro:SetPoint("TOPLEFT", frame, "TOPLEFT", BANDS.CONTROLS_LEFT, -(BANDS.TITLE_HEIGHT + INTRO_GAP))
	intro:SetWidth(INTRO_WIDTH)
	intro:SetJustifyH("LEFT")
	intro:SetWordWrap(true)
	frame.intro = intro

	-- Anchored by Layout, under the intro's band.
	local inset = ns.CreateRestockerBodyInset(frame, true)
	local scrollFrame = CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate")
	scrollFrame:SetPoint("TOPLEFT", inset, "TOPLEFT", 0, 0)
	scrollFrame:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -SCROLL_BAR_SPACE, 0)
	frame.inset = inset
	local content = CreateFrame("Frame", nil, scrollFrame)
	content:SetSize(1, 1)
	scrollFrame:SetScrollChild(content)
	frame.scrollFrame = scrollFrame
	frame.content = content

	frame.headers = Pool(function()
		return CreateSectionHeader(content)
	end)
	frame.cells = Pool(function()
		return CreateStapleCell(content)
	end)
	frame.paragraphs = Pool(function()
		return CreateParagraph(content)
	end)
	CreateFooter(frame)
	frame.Layout = Layout

	--[[
	    Closing this window retires its "New" flags: the group is a note about
	    items just added here, and once the window is gone the note is stale --
	    the same rule as the Restock List's own OnHide, and as true with that
	    window still open behind this one, where the repaint below files the new
	    rows under their own types. It also hands Escape back to the list, a
	    frame later: Escape hides this window from inside CloseSpecialWindows,
	    which is still walking UISpecialFrames and would close the list too.
	]]
	frame:SetScript("OnHide", function()
		openedFromLogin = false
		C_Timer.After(0, function()
			if not frame:IsShown() then
				ns.SetRestockWindowClosesOnEscape(true)
			end
		end)
		ns.ClearRestockNewItems()
		ns.UpdateRestockList()
	end)

	return frame
end

-- fromLogin: true only from the login trigger.
function ns.ShowStarterListPopup(fromLogin)
	window = window or CreateWindow()
	openedFromLogin = fromLogin == true
	window.footerHint:SetText(
		openedFromLogin
				and string.format(
					L["STARTER_POPUP_COMMAND_HINT"],
					GetColor("INFO") .. L["RESTOCKER_COMMAND"] .. "|r" .. GetColor("BODY")
				)
			or ""
	)
	-- Measured again here: a font not yet loaded when the button was made measures as nothing.
	ns.FitRestockerHeaderButton(window.doneButton)
	-- A removed row's Undo would sit behind this window, so it goes now.
	ns.ForgetRestockRemoval()
	-- So Escape closes this window alone; OnHide hands Escape back to the list.
	ns.SetRestockWindowClosesOnEscape(false)
	window:Show()
	window:Raise()
	WarmOfferedItems()
	window:Layout()
	window.scrollFrame:SetVerticalScroll(0)
end

function ns.CloseStarterListPopup()
	if window and window:IsShown() then
		window:Hide()
	end
end
