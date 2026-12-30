local _, ns = ...
local L = ns.L

--[[
	Records the spells class trainers offer, per character, so the page can list unlearned spells that the
	bundled data (Data/) misses. Trainer lists live on the server, so a trainer window is the only place the
	game shows them.
]]

local NO_SPELLS = {}

local petAbilityIds

--[[
	Whether a spell is one of the pet's or a demon's abilities in this client's data (ns.PET_ABILITIES,
	ns.DEMON_ABILITIES), never a class spell of the player's. WoW Forever's demon trainer teaches the demon's
	ranks with no grimoire between, so a trainer window can list them.
]]
function ns.IsPetAbilitySpell(id)
	if not petAbilityIds then
		petAbilityIds = {}
		for _, list in ipairs({ ns.PET_ABILITIES or NO_SPELLS, ns.DEMON_ABILITIES or NO_SPELLS }) do
			for _, row in ipairs(list) do
				petAbilityIds[row.id] = true
			end
		end
	end
	return petAbilityIds[id] == true
end

--[[
	The character profile's trainerSpells for this character's class: spell id -> required level, for each
	spell a trainer offered (every rank: Features/Enhanced-Spellbook/Unlearned-Spells.lua keeps rank 1). Kept by class
	token, so a profile copied from another class's character never lists that class's spells. Don't modify
	it unless create is set, which makes the class's table if there is none. The pet's abilities
	(ns.PET_ABILITIES) never belong in it: RecordServices skips them.
]]
local function Recorded(create)
	local byClass, class = ns.db.profile.trainerSpells, select(2, UnitClass("player"))
	if create and not byClass[class] then
		byClass[class] = {}
	end
	return byClass[class] or NO_SPELLS
end

ns.RecordedTrainerSpellLevels = Recorded

-- The recorded trainer spells as Data/ style entries ({level, id}), lowest level first.
function ns.RecordedTrainerSpells()
	local spells = {}
	for id, level in pairs(Recorded()) do
		spells[#spells + 1] = { level = level, id = id }
	end
	table.sort(spells, function(a, b)
		if a.level ~= b.level then
			return a.level < b.level
		end
		return a.id < b.id
	end)
	return spells
end

local function IsClassTrainer()
	if IsTradeskillTrainer and IsTradeskillTrainer() then
		return false
	end
	if C_Trainer and C_Trainer.GetTrainerType and Enum.TrainerType then
		local trainerType = C_Trainer.GetTrainerType()
		if Enum.TrainerType.Class then
			return trainerType == Enum.TrainerType.Class
		end
		return trainerType ~= Enum.TrainerType.Pet
	end
	return true
end

--[[
	A Hunter trainer also lists the pet abilities it teaches (Growl and the like), which belong to the pet, so
	those are skipped: by the client's flag where it gives one, and by the pet data (ns.IsPetAbilitySpell)
	where it doesn't (WoW Forever).
]]
local function IsPetService(index)
	if not IsTrainerServiceLearnSpell then
		return false
	end
	local _, isPetLearnSpell = IsTrainerServiceLearnSpell(index)
	return isPetLearnSpell and true or false
end

--[[
	This visit's spells, by ID: offered ones the window listed as "available", learned ones offered and known
	since. Handed to Action-Bars.lua's rank swap when the window closes.
]]
local offered, learned = {}, {}

local function NoteLearned()
	for id in pairs(offered) do
		if ns.IsPlayerSpell(id) then
			offered[id], learned[id] = nil, true
		end
	end
end

--[[
	Records the services the trainer window lists (with its current filters: by default the available and
	unavailable ones, which are the unlearned spells).
]]
local function RecordServices()
	if not ns.db or not IsClassTrainer() then
		return
	end
	local spells = Recorded(true)
	for index = 1, GetNumTrainerServices() or 0 do
		local id = not IsPetService(index) and ns.GetTrainerServiceSpellId(index)
		if id and not ns.IsPetAbilitySpell(id) then
			spells[id] = GetTrainerServiceLevelReq(index) or spells[id] or 0
			if select(3, GetTrainerServiceInfo(index)) == "available" then
				offered[id] = true
			end
		end
	end
	NoteLearned()
	ns.InvalidateSpellRankRows()
end

--------------------------------------------------------------------------------
-- Train All
--------------------------------------------------------------------------------

local trainerOpen = false
local training = false -- Train All was confirmed and buys on at each TRAINER_UPDATE
local pendingKey -- the service just bought, until the list stops offering it
local run -- this Train All's count when confirmed, and what it has bought so far
local shortStatus -- the out-of-gold line, shown on What's Next?'s Train All strip until the trainer closes
local RefreshTrainAll -- below, once the trainer window's button is built

-- Read-only, for Diagnostics' Macro Context.
function ns.TrainerVisitState()
	return trainerOpen, training, offered, learned
end

local function ServiceKey(index)
	local name, subText = GetTrainerServiceInfo(index)
	return (name or "") .. "|" .. (subText or "")
end

-- The indexes the window lists as "available", in its order; its filters and collapsed headers hide the rest.
local function AvailableServices()
	local indexes = {}
	if not trainerOpen or not IsClassTrainer() then
		return indexes
	end
	for index = 1, GetNumTrainerServices() or 0 do
		local _, _, serviceType = GetTrainerServiceInfo(index)
		if serviceType == "available" then
			indexes[#indexes + 1] = index
		end
	end
	return indexes
end

--[[
	nil unless a class trainer's window is open with something to learn; else the count and their summed cost in
	copper. GetTrainerServiceCost already takes off any reputation discount.
]]
function ns.TrainAllSummary()
	local indexes = AvailableServices()
	if #indexes == 0 then
		return nil
	end
	local cost = 0
	for _, index in ipairs(indexes) do
		cost = cost + (GetTrainerServiceCost(index) or 0)
	end
	return #indexes, cost
end

--[[
	One a TRAINER_UPDATE, so the list's indexes are the server's again before the next buy. That event also fires
	on a filter change, so a service still listed after its buy is waited out rather than bought twice.
]]
local function BuyNext()
	local index = AvailableServices()[1]
	if not index then
		training = false
		return
	end
	local key = ServiceKey(index)
	if key == pendingKey then
		return
	end
	local cost = GetTrainerServiceCost(index) or 0
	if cost > GetMoney() then
		training = false
		ns.NoteTrainAllOutOfGold(index)
		return
	end
	pendingKey = key
	if run then
		run.bought, run.spent = run.bought + 1, run.spent + cost
	end
	BuyTrainerService(index)
end

--[[
	Says in chat, and on the strip, that Train All stopped for gold: how many of the confirmed spells it bought and
	for what, then the spell it couldn't afford, with its rank.
]]
function ns.NoteTrainAllOutOfGold(index)
	local name, subText = GetTrainerServiceInfo(index)
	local id = ns.GetTrainerServiceSpellId(index)
	local spell = id and ns.GetSpellLink(id) or name or ""
	if subText and subText ~= "" then
		spell = spell .. " " .. L["WHATS_NEXT_SUBTEXT"]:format(subText)
	end
	-- The window's status line takes coin icons, the print colored coin letters.
	local printed
	if run and run.bought > 0 then
		shortStatus =
			L["TRAIN_ALL_OUT_OF_GOLD"]:format(run.bought, run.total, ns.CurrencyReplenish.Money(run.spent), spell)
		printed = L["TRAIN_ALL_OUT_OF_GOLD"]:format(run.bought, run.total, ns.ChatMoney(run.spent), spell)
	else
		shortStatus = L["TRAIN_ALL_NO_GOLD"]:format(spell)
		printed = shortStatus
	end
	ns:PrintMessage(printed)
	RefreshTrainAll()
end

function ns.TrainAllShortStatus()
	return shortStatus
end

function ns.StartTrainAll()
	training, pendingKey, shortStatus = true, nil, nil
	run = { total = ns.TrainAllSummary() or 0, bought = 0, spent = 0 }
	BuyNext()
	RefreshTrainAll()
end

-- The question Train All asks, read at the click so it names what the trainer offers now; shared by both buttons.
function ns.ConfirmTrainAll()
	local count, cost = ns.TrainAllSummary()
	if count then
		local money = ns.CurrencyReplenish.Money(cost)
		local text = count == 1 and L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"]:format(money)
			or L["WHATS_NEXT_TRAIN_ALL_CONFIRM"]:format(count, money)
		ns.MenuKit.Confirm(text, ns.StartTrainAll)
	end
end

--[[
	A Train All button on the class trainer's own window, left of its Train button, so it's there without the
	spellbook open. Its tooltip carries what What's Next?'s strip does: the count, then the total, or the
	out-of-gold line once Train All stopped for gold. Built on the first class trainer visit, since the trainer
	window loads only when one opens; hidden with nothing left to learn, and gray while Train All is buying.
]]
local trainerButton

-- Read-only, for Diagnostics: the trainer window's Train All button, nil until a class trainer has opened.
function ns.TrainAllTrainerButton()
	return trainerButton
end

local function ShowTrainerButtonTooltip(self)
	local count, cost = ns.TrainAllSummary()
	if not count then
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	local title, muted = ns.COLORS_RGB.TITLE, ns.COLORS_RGB.MUTED
	GameTooltip:AddDoubleLine(
		L["WHATS_NEXT_TRAIN_ALL"],
		L["ADDON_SHORT_NAME"],
		title.r,
		title.g,
		title.b,
		muted.r,
		muted.g,
		muted.b
	)
	GameTooltip:AddDoubleLine(L["WHATS_NEXT_TRAIN_AVAILABLE"], count, 1, 1, 1, 1, 1, 1)
	local status = ns.TrainAllShortStatus()
	if status then
		GameTooltip:AddLine(status, 1, 1, 1, true)
	else
		GameTooltip:AddDoubleLine(L["WHATS_NEXT_TRAIN_TOTAL"], ns.CurrencyReplenish.Money(cost), 1, 1, 1, 1, 1, 1)
	end
	GameTooltip:Show()
end

--[[
    The button hangs off UIParent, never the trainer window (COMPATIBILITY: a frame parented to a Blizzard panel
    stays protected), so it takes the window's scale and sits in its strata, just above it.
]]
local function MatchTrainerFrame()
	local trainer = _G.ClassTrainerFrame
	trainerButton:SetScale(trainer:GetEffectiveScale() / UIParent:GetEffectiveScale())
	trainerButton:SetFrameStrata(trainer:GetFrameStrata())
	trainerButton:SetFrameLevel(trainer:GetFrameLevel() + 8)
end

local function BuildTrainerButton()
	local trainButton = _G.ClassTrainerTrainButton
	if trainerButton or not (_G.ClassTrainerFrame and trainButton) then
		return
	end
	trainerButton = CreateFrame("Button", nil, UIParent, "UIPanelButtonTemplate")
	trainerButton:SetText(L["WHATS_NEXT_TRAIN_ALL"])
	trainerButton:SetSize(trainerButton:GetFontString():GetStringWidth() + 32, trainButton:GetHeight())
	trainerButton:SetPoint("RIGHT", trainButton, "LEFT", -4, 0)
	trainerButton:SetScript("OnClick", ns.ConfirmTrainAll)
	trainerButton:SetScript("OnEnter", ShowTrainerButtonTooltip)
	trainerButton:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	ns.ApplyRestockerElvUISkin(nil, { trainerButton })
	trainerButton:Hide()
	-- The window can show after TRAINER_SHOW is handled, so it asks again once it is up.
	_G.ClassTrainerFrame:HookScript("OnShow", function()
		RefreshTrainAll()
	end)
	_G.ClassTrainerFrame:HookScript("OnHide", function()
		trainerButton:Hide()
	end)
end

function RefreshTrainAll()
	if ns.RefreshWhatsNextTrainAll then
		ns.RefreshWhatsNextTrainAll()
	end
	if trainerOpen and IsClassTrainer() then
		BuildTrainerButton()
	end
	if trainerButton then
		local count = ns.TrainAllSummary()
		MatchTrainerFrame()
		-- Off the trainer window, so it shows only while that window does.
		trainerButton:SetShown(count ~= nil and _G.ClassTrainerFrame:IsShown())
		trainerButton:SetEnabled(not training)
		if trainerButton:IsMouseOver() and GameTooltip:IsOwned(trainerButton) then
			ShowTrainerButtonTooltip(trainerButton)
		end
	end
end

--[[
	Called as the Enhanced Spellbook is turned off, since TRAINER_CLOSED then goes unheard: the button goes, and
	no Train All is left to buy on at a later trainer. This visit's new ranks aren't swapped onto the bars.
]]
function ns.ForgetTrainerVisit()
	trainerOpen, training, pendingKey, run, shortStatus = false, false, nil, nil, nil
	offered, learned = {}, {}
	RefreshTrainAll()
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

-- TRAINER_UPDATE also fires when the window's filters change.
function ns:OnTrainerShow()
	trainerOpen = true
	RecordServices()
	RefreshTrainAll()
end

function ns:OnTrainerUpdate()
	RecordServices()
	if training then
		BuyNext()
	end
	RefreshTrainAll()
end

function ns:OnTrainerClosed()
	trainerOpen, training, pendingKey, run, shortStatus = false, false, nil, nil, nil
	RefreshTrainAll()
	NoteLearned()
	if next(learned) then
		ns.SwapNewRanksOnBars(learned)
	end
	offered, learned = {}, {}
end
