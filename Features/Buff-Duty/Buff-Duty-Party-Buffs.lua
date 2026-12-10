local _, ns = ...
local Data = ns.Data
local L = ns.L

local Kit = ns.MenuKit

--[[
    Buff-Duty-Party-Buffs -- the Buff Duty window's Party-Buffs icons: a raid
    buff, any class's, numbered with how many in your group need it
    (Buff-Duty-Other-Classes.lua counts). Buff-Duty-Layout.lua places the icons on
    the Party-Buffs header.
]]

local ICON_SIZE = Data.BUFF_DUTY_ICON_SIZE

--[[
    How often an open menu redraws, so the minutes count down, a buff that runs
    out turns to Missing, an ask greyed by its cooldown comes back, and a redraw
    of the window (new count, icon gone) shows up while it's open.
]]
local REFRESH_INTERVAL = 0.5

local menu
local sinceRefresh = 0
-- Plain buttons, since a chat line isn't protected.
local otherIcons, usedOtherIcons = {}, 0

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

local function GroupChatName()
	local channel = ns:GetGroupChatChannel()
	if channel == "RAID" then
		return RAID
	elseif channel == "INSTANCE_CHAT" then
		return ns.IsInPvPInstance() and BATTLEGROUND or INSTANCE or GROUP
	end
	return PARTY
end

-- More players than this are counted instead of named on the whisper row.
local WHISPER_MAX_NAMES = 2

-- Named by first name, as the window names them; the whisper itself still goes to each full name.
local function WhisperTargets(recipients)
	if #recipients <= WHISPER_MAX_NAMES then
		local shown = {}
		for index, name in ipairs(recipients) do
			shown[index] = ns.BuffDuty.FirstName(name)
		end
		return ns.JoinNames(shown)
	end
	return L["BUFF_DUTY_OTHERS_ASK_PEOPLE"]:format(#recipients)
end

local function TimeLeft(expires)
	local now = GetTime()
	if expires and expires > now then
		-- The client's own "12 Minutes", as Buff Duty's other menus write a time.
		return D_MINUTES:format(math.ceil((expires - now) / 60)), "VALUE"
	end
	return L["BUFF_DUTY_OTHERS_MISSING"], "MUTED"
end

-- click names the icon's own click that does the same job, drawn gray on the row's right ("Right-Click").
local function AskRow(entries, text, click, ready, run)
	entries[#entries + 1] = {
		kind = "action",
		left = text,
		click = click,
		disabled = not ready,
		closes = true,
		onClick = run,
	}
end

local function BuildEntries(spec)
	local texture = C_Spell.GetSpellTexture(spec.spellId)
	local entries = {
		{
			kind = "header",
			left = (texture and "|T" .. texture .. ":0|t " or "") .. spec.spellName,
			right = L["ADDON_SHORT_NAME"],
		},
	}
	for _, group in ipairs(spec.groups) do
		entries[#entries + 1] = { kind = "section", left = group.label }
		for row, name in ipairs(group.names) do
			local color = ns.GetClassColor(group.classes[row]) or ns.GetColor("TEXT")
			local right, rightColor = TimeLeft(group.expires[row])
			entries[#entries + 1] = {
				kind = "value",
				left = color .. ns.BuffDuty.FirstName(name) .. "|r",
				right = right,
				rightColor = rightColor,
			}
		end
	end

	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	-- A Left-Click opens this menu, so asking the group is this row's job alone.
	AskRow(
		entries,
		L["BUFF_DUTY_OTHERS_HINT_ASK"]:format(GroupChatName()),
		nil,
		ns.CanAskForBuff("group", spec.key),
		function()
			ns.AskGroupForBuff(spec)
		end
	)
	-- Your own class's buff, with nobody else of it in the group, has no one to whisper, so that row is left out.
	if spec.recipients[1] then
		AskRow(
			entries,
			L["BUFF_DUTY_OTHERS_HINT_WHISPER"]:format(WhisperTargets(spec.recipients)),
			"RightButton",
			ns.CanAskForBuff("whisper", spec.key),
			function()
				ns.WhisperOtherClassBuff(spec)
			end
		)
	end
	return entries
end

function ns.HideBuffDutyRoster()
	if menu then
		menu:Hide()
	end
end

-- The kit opens, places and closes it, as every Gogo menu (Style Guide → MENUS → Opening and Closing).
local function CreateMenu()
	menu = Kit.CreateMenu({
		name = "GoodToGoPartyBuffsMenu",
		publish = false,
		build = function()
			local owner = menu.state.anchor
			if not (owner and owner.spec) then
				return {}
			end
			sinceRefresh = 0
			return BuildEntries(owner.spec)
		end,
	})
	menu.frame:HookScript("OnUpdate", function(self, elapsed)
		local owner = menu.state.anchor
		if not (owner and owner.spec) then
			self:Hide()
			return
		end
		sinceRefresh = sinceRefresh + elapsed
		if sinceRefresh >= REFRESH_INTERVAL then
			menu:Refresh()
		end
	end)
end

--------------------------------------------------------------------------------
-- Icons
--------------------------------------------------------------------------------

--[[
    Hovering opens nothing. A Left-Click makes the window active and opens the
    menu as a window line's flyout (Kit.OpenRowMenu): beside the window, and
    held while the cursor heads into another line's open flyout. A Right-Click
    whispers, as the menu's Whisper row does.
]]
local function OnOtherIconClick(self, mouseButton)
	local spec = self.spec
	if not spec then
		return
	end
	if mouseButton == "RightButton" then
		ns.WhisperOtherClassBuff(spec)
		if menu and menu.state.anchor == self then
			menu:Refresh()
		end
		return
	end
	if not menu then
		CreateMenu()
	end
	Kit.FocusWindow(self.window)
	Kit.OpenRowMenu(self, menu)
end

function ns.AcquireBuffDutyOtherIcon(parent)
	usedOtherIcons = usedOtherIcons + 1
	local button = otherIcons[usedOtherIcons]
	if not button then
		button = CreateFrame("Button", nil, parent)
		-- Over a line's menu row, as the cast icons are.
		button:SetFrameLevel(parent:GetFrameLevel() + ns.buffDutyLayout.ABOVE_ROWS)
		button:SetSize(ICON_SIZE, ICON_SIZE)
		button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		button.icon = button:CreateTexture(nil, "ARTWORK")
		button.icon:SetAllPoints()
		button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		-- Red and centered: the count is a gap, not a stack.
		button.count = button:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		button.count:SetPoint("CENTER", button, "CENTER", 0, 0)
		local red = ns.COLORS_RGB.OFF
		button.count:SetTextColor(red.r, red.g, red.b)
		button:SetHighlightTexture("Interface/Buttons/ButtonHilight-Square", "ADD")
		--[[
		    The kit's line driver sets a pending line's row.highlight alpha (Kit.OpenRowMenu
		    while the cursor heads into another line's flyout), so it's the texture the gate
		    below lights, set to the same 1 or 0. The icon stays out of the window's focus
		    rows (Kit.AddWindowRow), which the kit lights and darkens all at once.
		]]
		button.highlight = button:GetHighlightTexture()
		button.window = parent -- the Buff Duty window, whose focus gates the menu
		button:SetScript("OnClick", OnOtherIconClick)
		-- Lit under the cursor only while the window is active, as its lines are.
		ns.GateBuffDutyHighlight(button, parent)
		otherIcons[usedOtherIcons] = button
	end
	return button
end

function ns.SetBuffDutyOtherIcon(button, spec)
	button.spec = spec
	button.icon:SetTexture(C_Spell.GetSpellTexture(spec.spellId))
	button.count:SetText(spec.count)
	button:Show()
end

function ns.ReleaseBuffDutyOtherIcons()
	for i = 1, usedOtherIcons do
		otherIcons[i]:Hide()
		otherIcons[i].spec = nil
	end
	usedOtherIcons = 0
end
