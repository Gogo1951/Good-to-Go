local _, ns = ...
local Data = ns.Data
local L = ns.L

local GetColor = ns.GetColor

--[[
    Buff-Duty-Icons -- the Buff Duty window's list icons: the secure
    click-to-cast buttons, made once and kept in the shared pool
    (ns.buffDutyIconPool), and their tooltip and click scripts.
    ns.AcquireBuffDutyIcon hands out the next free button; ns.SetBuffDutyIcon
    points it at a buff. Buff-Duty-Layout.lua places them.
]]

local ICON_SIZE = Data.BUFF_DUTY_ICON_SIZE

local ASK_MARK_TEXTURE = "Interface/GossipFrame/GossipGossipIcon"
local ASK_MARK_SIZE = 8 -- on the Spacing Scale, small enough to leave the icon readable under it

-- The list's icons, shared with the window and the cooldown and range passes (Buff-Duty-Icon-State.lua).
local pool = ns.buffDutyIconPool

-- A click and a key press both skip flagged players; the line prints at most once a minute between them.
local PVP_LINE_COOLDOWN = 60
local pvpLinePrintedAt

function ns.PrintBuffDutyPvPSkipped(name)
	local now = GetTime()
	if pvpLinePrintedAt and now - pvpLinePrintedAt < PVP_LINE_COOLDOWN then
		return
	end
	pvpLinePrintedAt = now
	ns:PrintMessage(L["BUFF_DUTY_PVP_FLAGGED"]:format(name))
end
local icons = pool.buttons

--[[
    A button on the Buff Duty window lights under the cursor only while the
    window is active (Kit.IsWindowActive), as the window's lines do (Style
    Guide → WINDOWS and MENUS → Opening and Closing). One plain frame follows
    the button under the cursor, so the highlight comes on once a rest or a
    click makes the window active, and goes off if it turns inactive. The
    button's own click works either way. A cast icon's tooltip follows the
    same frame: it shows only while the window is active.
]]
local Kit = ns.MenuKit
local hovered = CreateFrame("Frame")
hovered:Hide()

-- For a button with a gated tooltip: shows it as the window turns active, hides it as the window turns inactive.
local function MatchTooltip(button, active)
	if not button.showGatedTooltip or active == (button.tooltipShown == true) then
		return
	end
	button.tooltipShown = active
	if active then
		button.showGatedTooltip(button)
	elseif GameTooltip:IsOwned(button) then
		GameTooltip:Hide()
	end
end

local function MatchHighlight(button)
	local active = Kit.IsWindowActive(button.focusWindow)
	button:GetHighlightTexture():SetAlpha(active and 1 or 0)
	MatchTooltip(button, active)
end

hovered:SetScript("OnUpdate", function(self)
	local button = self.button
	if not (button and button:IsVisible() and button:IsMouseOver()) then
		if button then
			MatchTooltip(button, false)
		end
		self.button = nil
		self:Hide()
		return
	end
	MatchHighlight(button)
end)

local function OnGatedEnter(self)
	MatchHighlight(self)
	hovered.button = self
	hovered:Show()
end

local function OnGatedLeave(self)
	if hovered.button == self then
		hovered.button = nil
		hovered:Hide()
	end
end

-- Call after the button's own OnEnter and OnLeave are set; window is the frame that takes focus.
function ns.GateBuffDutyHighlight(button, window)
	button.focusWindow = window
	button:HookScript("OnEnter", OnGatedEnter)
	button:HookScript("OnLeave", OnGatedLeave)
end

--[[
    Who the tooltip names: a player by first name only, as the rows show them
    (BuffDuty.FirstName). A bag item or a weapon hand names the item or hand,
    and an NPC or a pet in sight keeps its whole name, since only a player's
    name has a last name to drop.
]]
local function TooltipName(spec)
	local name = spec.targetName
	if spec.selfItem or spec.weapon then
		return name
	end
	local unit = spec.unit
	if unit and UnitExists(unit) then
		local isPlayer = UnitIsPlayer(unit)
		if ns.IsPlain(isPlayer) and not isPlayer then
			return name
		end
	end
	return ns.BuffDuty.FirstName(name)
end

local function ShowIconTooltip(self)
	local spec = self.spec
	if not spec then
		return
	end
	local who = TooltipName(spec)
	ns.SetTooltipOwner(self)
	if spec.itemId then
		GameTooltip:SetItemByID(spec.itemId)
	else
		GameTooltip:SetSpellByID(spec.spellId)
	end
	GameTooltip:AddLine(" ")
	-- The section the icon is in, as the window heads it (Buff-Duty-Frame.lua); a party member's icons go by their name.
	GameTooltip:AddLine(GetColor("TITLE") .. (spec.sectionTitle or who or "") .. "|r")
	-- A raid group icon names who needs it (Buff-Duty-Groups.lua's spec.needs), since its rows may be folded away or covered by it.
	if spec.count and spec.needs then
		local needs = {}
		for index, name in ipairs(spec.needs) do
			needs[index] = ns.BuffDuty.FirstName(name)
		end
		GameTooltip:AddLine(L["BUFF_DUTY_TOOLTIP_NEEDS"]:format(ns.JoinNames(needs)), 1, 1, 1, true)
	end
	-- The helper line or the click hints start a new section, so one blank line sits above them.
	GameTooltip:AddLine(" ")
	--[[
	    An ask icon whispers rather than casting, and a Weapon Buffs, Soulstone
	    or bag item icon brings its own line, already worded. Every other icon
	    gets a line per click, the job on the left and the click on the right:
	    a click casts, and a Return the Favor icon's right-click takes them off
	    the list.
	]]
	if spec.ask then
		-- An ask: who the whisper goes to, or how long until they can be asked again.
		local hint
		local at = ns.BuffDuty.AskedAt(spec.ask.guid, spec.askKey)
		if at then
			local minutes = math.ceil((at + ns.BuffDuty.ASK_TARGET_COOLDOWN - GetTime()) / 60)
			hint = L["BUFF_DUTY_TOOLTIP_ASKED"]:format(who, minutes)
		else
			hint = L["BUFF_DUTY_TOOLTIP_ASK_TARGET"]:format(who)
		end
		GameTooltip:AddLine(GetColor("HELP") .. hint .. "|r", 1, 1, 1, true)
	elseif spec.hint then
		GameTooltip:AddLine(GetColor("HELP") .. spec.hint .. "|r", 1, 1, 1, true)
	else
		local job = spec.isGroup and L["BUFF_DUTY_TOOLTIP_GROUP"] or L["BUFF_DUTY_TOOLTIP_CAST"]
		GameTooltip:AddDoubleLine(
			GetColor("INFO") .. job:format(who) .. "|r",
			GetColor("MUTED") .. L["TOOLTIP_KEY_CLICK"] .. "|r"
		)
		if spec.favorGUID then
			GameTooltip:AddDoubleLine(
				GetColor("INFO") .. L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] .. "|r",
				GetColor("MUTED") .. L["TOOLTIP_KEY_RIGHT_CLICK"] .. "|r"
			)
		end
	end
	GameTooltip:Show()
end

-- Never on an inactive window; the gate's frame shows it once the window turns active under the cursor.
local function OnIconEnter(self)
	self.tooltipShown = nil
	MatchTooltip(self, Kit.IsWindowActive(self.focusWindow))
end

local function OnIconLeave(self)
	MatchTooltip(self, false)
end

--[[
    PreClick, because the secure click fires the game's "replace your
    enchant?" question before PostClick runs (Buff-Duty-Weapons.lua answers it).
    Every cast is noted too, so a "more powerful spell" refusal can be pinned
    on who it was aimed at (ns.NoteBuffCastAttempt).
]]
local function OnIconPreClick(self, button, down)
	if button ~= "LeftButton" or not self.spec then
		return
	end
	--[[
	    An ask casts nothing (its attributes are cleared): the whisper goes
	    out here, on the up half only, since the button hears both.
	]]
	if self.spec.ask then
		if not down then
			ns.AskTargetForBuffs(self.spec)
		end
		return
	end
	-- Held back from a PvP-flagged player (ns.SetBuffDutyIcon): nothing casts, and the up half says why.
	if self.spec.pvpFlagged then
		if not down then
			ns.PrintBuffDutyPvPSkipped(self.spec.pvpFlagged)
		end
		return
	end
	-- Eaten on the move, the food is spent for nothing. Food is never eaten in combat, where attributes lock.
	if self.spec.wellFed and ns.isPlayerMoving and not InCombatLockdown() then
		ns.SetBuffButtonAttributes(self, nil)
		self.heldForMoving = true
		if not down then
			ns.ShowUIError(SPELL_FAILED_MOVING)
		end
		return
	end
	if self.spec.confirmReplace then
		ns.ExpectReplaceEnchant()
	end
	self.aimedAtCharges = ns.AimAtFewestCharges(self, self.spec)
	ns.NoteBuffCastAttempt(self.spec)
end

--[[
    The held food goes back after each half, and so does an oil aimed at one
    bag slot (ns.AimAtFewestCharges). Right-click on a favor drops that
    stranger from the list. Buttons register both up and down (below), so this
    answers the up half only.
]]
local function OnIconPostClick(self, button, down)
	if (self.heldForMoving or self.aimedAtCharges) and not InCombatLockdown() then
		self.heldForMoving = nil
		self.aimedAtCharges = nil
		ns.SetBuffButtonAttributes(self, self.spec)
	end
	if button == "RightButton" and not down and self.spec and self.spec.favorGUID then
		ns.DismissFavor(self.spec.favorGUID)
	end
end

function ns.AcquireBuffDutyIcon()
	pool.used = pool.used + 1
	local button = icons[pool.used]
	if not button then
		button = CreateFrame("Button", nil, pool.content, "SecureActionButtonTemplate")
		-- Over a line's menu row, so a click on the icon casts; set before its own children are made.
		button:SetFrameLevel(pool.content:GetFrameLevel() + ns.buffDutyLayout.ABOVE_ROWS)
		button:SetSize(ICON_SIZE, ICON_SIZE)
		--[[
		    Both halves: the secure template acts on the one ActionButtonUseKeyDown
		    names and ignores the other, so registering only "AnyUp" leaves the
		    button dead for anyone casting on key down.
		]]
		button:RegisterForClicks("AnyUp", "AnyDown")
		button.icon = button:CreateTexture(nil, "ARTWORK")
		button.icon:SetAllPoints()
		-- Trims the baked-in border every spell icon carries.
		button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		--[[
		    The action bar's own swipe and countdown, so a buff still on cooldown
		    reads exactly as it would on a bar (OmniCC and friends pick it up too).
		    A plain child of the secure button, so it updates freely in combat.
		]]
		button.cooldown = CreateFrame("Cooldown", nil, button, "CooldownFrameTemplate")
		button.cooldown:SetAllPoints()
		button.cooldown:SetHideCountdownNumbers(false)
		-- The template's numbers are sized for a 36-pixel bar button; ours is 20 (Data.BUFF_DUTY_ICON_SIZE).
		if button.cooldown.SetCountdownFont then
			button.cooldown:SetCountdownFont("GameFontHighlightSmallOutline")
		end
		--[[
		    A raid group icon's count of members who need it, in the middle in
		    the palette's red: it's a gap, not a stack.
		    On a frame over the swipe, so a group running low still shows it.
		]]
		local over = CreateFrame("Frame", nil, button)
		over:SetAllPoints()
		over:SetFrameLevel(button.cooldown:GetFrameLevel() + 1)
		button.count = over:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
		button.count:SetPoint("CENTER", button, "CENTER", 0, 0)
		local red = ns.COLORS_RGB.OFF
		button.count:SetTextColor(red.r, red.g, red.b)
		-- An ask icon's speech bubble, in the corner over the swipe, so it never reads as a cast.
		button.askMark = over:CreateTexture(nil, "OVERLAY")
		button.askMark:SetSize(ASK_MARK_SIZE, ASK_MARK_SIZE)
		button.askMark:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 4, -4)
		button.askMark:SetTexture(ASK_MARK_TEXTURE)
		button.askMark:Hide()
		button:SetHighlightTexture("Interface/Buttons/ButtonHilight-Square", "ADD")
		button.showGatedTooltip = ShowIconTooltip
		button:SetScript("OnEnter", OnIconEnter)
		button:SetScript("OnLeave", OnIconLeave)
		button:SetScript("PreClick", OnIconPreClick)
		button:SetScript("PostClick", OnIconPostClick)
		ns.GateBuffDutyHighlight(button, pool.content)
		icons[pool.used] = button
	end
	return button
end

function ns.SetBuffDutyIcon(button, spec)
	button.spec = spec
	if spec.itemId then
		button.icon:SetTexture(C_Item.GetItemIconByID(spec.itemId))
	else
		button.icon:SetTexture(C_Spell.GetSpellTexture(spec.spellId))
	end
	button.count:SetText(spec.count or "")
	button.askMark:SetShown(spec.ask ~= nil)
	-- Read at each draw, out of combat, where the attributes can still change.
	spec.pvpFlagged = ns.BuffDuty.PvPFlaggedTarget(spec)
	ns.SetBuffButtonAttributes(button, spec)
	button:Show()
end
