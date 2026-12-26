local _, ns = ...
local L = ns.L

local Kit = ns.MenuKit
local CR = ns.CurrencyReplenish

--[[
        Currency Replenish // GtG                       [x]
        Bank                                    Goldhoard >
        Character      Current Amount      Target Amount
        Goldhoard      4,210g 55s 00c      1,000g >
        Selwyn         20g                 100g >
        Pennyroot      3g                  Off >
          Everyone is full.                     [ Replenish ]
        Options                                           >
]]

local EDGE = Kit.WINDOW_EDGE
local ROW_HEIGHT = Kit.ROW_HEIGHT
local TEXT_INSET = Kit.WINDOW_TEXT_INSET -- From a row's edge to its text
local COLUMN_GAP = 32 -- between the columns, so one amount doesn't run into the next
local MIN_BUTTON_WIDTH = 160
local BUTTON_ROW_HEIGHT = Kit.WINDOW_BUTTON_HEIGHT + 16 -- 8 above and below the button

-- Room for a Forever name and surname; the check's column comes first on every row, so names line up.
local MIN_NAME_WIDTH = 208
local CHECK_COLUMN = 16
local CHECK_GAP = 4
local NAME_START = CHECK_COLUMN + CHECK_GAP
-- 10,000g 99s 99c: the amount columns hold still so the window doesn't resize as gold changes.
local WIDEST_AMOUNT = (10000 * 100 + 99) * 100 + 99
local KEEPS_ARROW_GAP = 4

local anchor, content
local bankLine, bankValue
local heads = {}
local rows = {}
local sendButton, reasonText
local footer
local bankMenu, keepsMenu

--[[
    The Options line shows only while the window is active, as Buff Duty's
    does; inactive, the window ends at its button line.
]]
local heightWithOptions, heightWithoutOptions

local function ShowOptionsWhenActive()
	if not heightWithOptions then
		return
	end
	local active = Kit.IsWindowActive(content)
	anchor:SetHeight(active and heightWithOptions or heightWithoutOptions)
	footer:SetShown(active)
end

--------------------------------------------------------------------------------
-- Text
--------------------------------------------------------------------------------

local Money = CR.Money
local Gold = CR.Gold

local function Muted(text)
	return Kit.Color("MUTED", text)
end

--------------------------------------------------------------------------------
-- Menus
--------------------------------------------------------------------------------

local function Refresh()
	if anchor and anchor:IsShown() then
		CR.RenderWindow()
	end
end

local measure

local function AfterChange()
	Refresh()
	if ns.RefreshSettings then
		ns.RefreshSettings()
	end
	if footer and footer.menu then
		footer.menu:Refresh()
	end
end

--[[
    The kit opens a line's menu to the left once the line's middle is past the
    middle of the screen. The arrows here are at the right, so a menu with room
    beside the window goes there; one without stays where the kit put it. It
    moves after the kit's own Open, since a menu has its width only once drawn.
]]
local function OpenRightWhenItFits(menu)
	local open = menu.Open
	function menu:Open(line, ...)
		open(self, line, ...)
		local state, frame = self.state, self.frame
		local lineRight = line and line:GetRight()
		if not (lineRight and state.how == "line" and state.openLeft and frame:IsShown()) then
			return
		end
		local offset = Kit.WINDOW_ROW_INSET - Kit.FLYOUT_OVERLAP
		if lineRight + offset + frame:GetWidth() <= UIParent:GetRight() then
			state.openLeft = false
			frame:ClearAllPoints()
			frame:SetPoint("TOPLEFT", line, "TOPRIGHT", offset, Kit.FLYOUT_RISE)
		end
	end
end

--------------------------------------------------------------------------------
-- Building
--------------------------------------------------------------------------------

local function Text(parent, justify)
	local text = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	text:SetJustifyH(justify or "LEFT")
	text:SetWordWrap(false)
	return text
end

--[[
    A character's row: a window row (Kit.AddWindowRow) sharing the Keeps menu,
    so it lights across the window and opens that menu only while the window
    is active. Its columns sit on it as text, so hovering anywhere on it opens
    the menu; the kit's arrow ends the Keeps column.
]]
local function Row(index)
	if rows[index] then
		return rows[index]
	end
	local row = Kit.AddWindowRow(content, keepsMenu)
	row.left:Hide()
	row.right:Hide()

	row.check = Text(row)
	row.check:SetPoint("LEFT", TEXT_INSET, 0)
	row.check:SetWidth(CHECK_COLUMN)
	row.check:SetText(Kit.CHECK_MARK)
	row.name = Text(row)
	row.name:SetPoint("LEFT", TEXT_INSET + NAME_START, 0)
	row.gold = Text(row, "RIGHT")
	row.keeps = Text(row, "RIGHT")
	row.keeps:SetPoint("RIGHT", row.arrow, "LEFT", -KEEPS_ARROW_GAP, 0)

	rows[index] = row
	return row
end

local function NameText(item)
	return ns.ClassColoredName(item.record.name or "?", item.record.class)
end

-- Class color; the value color for a class the table does not hold.
local function BankText(bank)
	local color = ns.GetClassColor(bank.class)
	return color and (color .. bank.name .. "|r") or Kit.Color("VALUE", bank.name)
end

local function Widest(texts, least)
	local widest = least
	for _, text in ipairs(texts) do
		measure:SetText(text)
		widest = math.max(widest, math.ceil(measure:GetStringWidth()))
	end
	return widest
end

local function Build()
	anchor = CreateFrame("Frame", "GoodToGoCurrencyReplenishWindow", UIParent)
	anchor:SetFrameStrata("HIGH")
	anchor:SetToplevel(true)
	anchor:SetClampedToScreen(true)
	anchor:EnableMouse(true)
	anchor:Hide()
	table.insert(UISpecialFrames, "GoodToGoCurrencyReplenishWindow")
	content = anchor
	measure = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	measure:Hide()
	Kit.AddPlate(content)
	Kit.AddWindowHeader(content, L["CURRENCY_REPLENISH"], CR.CloseWindow)

	bankMenu = Kit.CreateMenu({ publish = false, build = CR.BankEntries, afterChange = AfterChange })
	keepsMenu = Kit.CreateMenu({ publish = false, build = CR.KeepsEntries, afterChange = AfterChange })
	OpenRightWhenItFits(bankMenu)
	OpenRightWhenItFits(keepsMenu)

	bankLine = Kit.AddWindowRow(content, bankMenu)
	bankLine.left:SetText(L["CURRENCY_REPLENISH_BANK"])
	bankValue = bankLine.right
	ns.GoldBorderWhenActive(content)

	for index, key in ipairs({
		"CURRENCY_REPLENISH_CHARACTER",
		"CURRENCY_REPLENISH_GOLD_NOW",
		"CURRENCY_REPLENISH_KEEPS",
	}) do
		heads[index] = Text(content, index == 1 and "LEFT" or "RIGHT")
		heads[index]:SetText(Kit.Color("TITLE", L[key]))
	end

	sendButton = CreateFrame("Button", nil, content, "UIPanelButtonTemplate")
	sendButton:SetHeight(Kit.WINDOW_BUTTON_HEIGHT)
	sendButton:SetScript("OnClick", function()
		if CR.IsBank() then
			CR.Replenish()
		else
			CR.SendExcess()
		end
	end)
	reasonText = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	reasonText:SetJustifyH("LEFT")
	reasonText:SetWordWrap(false)

	footer = Kit.AddOptionsLine(content, L["CURRENCY_REPLENISH_OPTIONS"], CR.OptionsEntries, AfterChange)
	OpenRightWhenItFits(footer.menu)
	-- The kit shows its edge as the window turns active and hides it as it goes inactive.
	local edge = content.menuKitFocus.edge
	edge:HookScript("OnShow", ShowOptionsWhenActive)
	edge:HookScript("OnHide", ShowOptionsWhenActive)
	content:HookScript("OnShow", ShowOptionsWhenActive)

	-- However it closes (X, Escape, leaving the mailbox), its menus go and the tab goes dark.
	anchor:SetScript("OnHide", function()
		bankMenu:Hide()
		keepsMenu:Hide()
		footer.menu:Hide()
		StaticPopup_Hide(CR.KEEPS_POPUP)
		StaticPopup_Hide(CR.REMOVE_POPUP)
		CR.SyncTab()
	end)
end

--------------------------------------------------------------------------------
-- Drawing
--------------------------------------------------------------------------------

-- The rest are gray.
local REASON_COLORS = {
	CURRENCY_REPLENISH_REASON_FULL = "ON",
	CURRENCY_REPLENISH_REASON_NO_GOLD = "OFF",
}

-- Label, then the reason it is disabled (nil when enabled) and that reason's color.
local function SendState()
	if CR.Mailer.busy then
		return CR.IsBank() and L["CURRENCY_REPLENISH_REPLENISH"] or L["CURRENCY_REPLENISH_SEND_EXCESS"],
			L["CURRENCY_REPLENISH_REASON_SENDING"]
	end
	local bank = CR.BankRecord()
	if not bank then
		return L["CURRENCY_REPLENISH_SEND_EXCESS"], L["CURRENCY_REPLENISH_REASON_NO_BANK"]
	end
	if CR.IsBank() then
		local sends, _, short = CR.ReplenishPlan()
		if #sends == 0 then
			local reason = CR.NothingToSendReason(short)
			return L["CURRENCY_REPLENISH_REPLENISH"], L[reason], REASON_COLORS[reason]
		end
		return L["CURRENCY_REPLENISH_REPLENISH"]
	end
	local own = CR.OwnRecord()
	if not (own and own.keeps) then
		return L["CURRENCY_REPLENISH_SEND_EXCESS"], L["CURRENCY_REPLENISH_REASON_NO_KEEPS"]
	end
	local amount = CR.ExcessAmount()
	if amount <= 0 then
		return L["CURRENCY_REPLENISH_SEND_EXCESS"], L["CURRENCY_REPLENISH_REASON_AT_KEEPS"]:format(Gold(own.keeps))
	end
	return L["CURRENCY_REPLENISH_SEND_EXCESS"]
end

function CR.RenderWindow()
	local bank = CR.BankRecord()
	local ownKey = CR.OwnKey()

	local roster = CR.Roster()
	local cells = { names = {}, gold = {}, keeps = {} }
	for index, item in ipairs(roster) do
		local record = item.record
		cells.names[index] = NameText(item)
		cells.gold[index] = Money(item.key == ownKey and GetMoney() or record.money or 0)
		-- A setting's value, light yellow as in its picker; Off gray.
		cells.keeps[index] = record.keeps and Kit.Color("VALUE", Gold(record.keeps)) or Muted(L["MENU_OFF"])
	end
	local nameWidth = NAME_START + Widest(cells.names, MIN_NAME_WIDTH - NAME_START)
	local fixedAmount = Widest({ Money(WIDEST_AMOUNT) }, 0)
	local goldWidth = Widest({ heads[2]:GetText() }, fixedAmount)
	local amountWidth = Widest({ heads[3]:GetText() }, fixedAmount)
	local arrowWidth = Widest({ Kit.SUBMENU_ARROW }, 0)
	local keepsWidth = amountWidth + KEEPS_ARROW_GAP + arrowWidth
	local columns = nameWidth + COLUMN_GAP + goldWidth + COLUMN_GAP + keepsWidth
	local label, reason, reasonColor = SendState()
	sendButton:SetText(label)
	-- In steps of 16, so a longer language's label still lands on the spacing scale.
	local buttonWidth = math.max(sendButton:GetFontString():GetStringWidth() + 2 * EDGE, MIN_BUTTON_WIDTH)
	buttonWidth = math.ceil(buttonWidth / 16) * 16
	local width = Kit.WindowWidth(math.max(columns, buttonWidth))
	local goldRight = TEXT_INSET + nameWidth + COLUMN_GAP + goldWidth -- From a row's left edge
	local keepsRight = EDGE + arrowWidth + KEEPS_ARROW_GAP -- From the window's right edge

	-- Groups sit edge to edge from the body's top (Style Guide → WINDOWS).
	local y = -Kit.WINDOW_BODY_TOP

	bankValue:SetText(bank and BankText(bank) or Muted(L["CURRENCY_REPLENISH_NO_BANK"]))
	y = Kit.PlaceWindowRow(bankLine, y)

	-- The column heads are a row of their own, each over its column: Character past the check, Keeps over the amounts, not the arrows.
	local headY = y - (ROW_HEIGHT - 12) / 2
	heads[1]:ClearAllPoints()
	heads[1]:SetPoint("TOPLEFT", content, "TOPLEFT", EDGE + NAME_START, headY)
	heads[1]:SetWidth(nameWidth - NAME_START)
	heads[2]:ClearAllPoints()
	heads[2]:SetPoint("TOPRIGHT", content, "TOPLEFT", Kit.WINDOW_ROW_INSET + goldRight, headY)
	heads[2]:SetWidth(goldWidth)
	heads[3]:ClearAllPoints()
	heads[3]:SetPoint("TOPRIGHT", content, "TOPLEFT", width - keepsRight, headY)
	heads[3]:SetWidth(amountWidth)
	y = y - ROW_HEIGHT

	for index, item in ipairs(roster) do
		local row = Row(index)
		local record = item.record
		local isSelf = item.key == ownKey
		y = Kit.PlaceWindowRow(row, y)
		row.check:SetShown(isSelf)
		row.name:SetWidth(nameWidth - NAME_START)
		row.name:SetText(cells.names[index])
		row.gold:ClearAllPoints()
		row.gold:SetPoint("RIGHT", row, "LEFT", goldRight, 0)
		row.gold:SetWidth(goldWidth)
		row.gold:SetText(cells.gold[index])
		row.key, row.record, row.isSelf = item.key, record, isSelf
		row.keeps:SetWidth(amountWidth)
		row.keeps:SetText(cells.keeps[index])
		row:Show()
	end
	for index = #roster + 1, #rows do
		rows[index]:Hide()
	end

	-- The button line, taller than a row: the button at its right, any status centered on it at the left, where the names start.
	local middle = y - BUTTON_ROW_HEIGHT / 2
	sendButton:ClearAllPoints()
	sendButton:SetPoint("RIGHT", content, "TOPRIGHT", -EDGE, middle)
	sendButton:SetWidth(buttonWidth)
	sendButton:SetEnabled(reason == nil)
	if reason then
		reasonText:ClearAllPoints()
		reasonText:SetPoint("LEFT", content, "TOPLEFT", EDGE + NAME_START, middle)
		reasonText:SetPoint("RIGHT", sendButton, "LEFT", -COLUMN_GAP, 0)
		reasonText:SetText(Kit.Color(reasonColor or "MUTED", reason))
		reasonText:Show()
	else
		reasonText:Hide()
	end
	y = y - BUTTON_ROW_HEIGHT

	heightWithoutOptions = Kit.WindowHeight(y)
	y = Kit.PlaceOptionsLine(footer, y)
	heightWithOptions = Kit.WindowHeight(y)

	anchor:SetWidth(width)
	ShowOptionsWhenActive()
end

--------------------------------------------------------------------------------
-- Opening and Closing
--------------------------------------------------------------------------------

function CR.WindowShown()
	return anchor ~= nil and anchor:IsShown() == true
end

function CR.OpenWindow()
	local host = CR.TabHost()
	if not host then
		return
	end
	if not anchor then
		Build()
	end
	CR.Record()
	anchor:ClearAllPoints()
	anchor:SetPoint("TOPLEFT", host, "TOPRIGHT", CR.TAB_SIZE, -CR.TAB_TOP) -- off the mailbox by the tab's width
	anchor:Show()
	CR.RenderWindow()
	CR.SyncTab()
end

function CR.CloseWindow()
	if anchor then
		anchor:Hide()
	end
end

function CR.ToggleWindow()
	if CR.WindowShown() then
		CR.CloseWindow()
	else
		CR.OpenWindow()
	end
end

CR.onChange = Refresh
