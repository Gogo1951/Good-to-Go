local _, ns = ...
local Refresh = ns.RefreshSpellbookPage
local UpdateMacroCount = ns.UpdateSpellbookMacroCount
local pages = ns.spellbookPages

--[[
	Redraws the Spell Book page, and rewrites its macros, as the game changes around it: spells learned, gear
	worn, spell data arriving, actions placed and macros made. Features/Enhanced-Spellbook/Spellbook-Page.lua builds the
	page, and lists every page built in ns.spellbookPages.
]]

--------------------------------------------------------------------------------
-- Refresh
--------------------------------------------------------------------------------

--[[
	Redraws whichever page is open, after a change made outside it (the options panel, a profile change).
	Returns whether a page was open.
]]
function ns:RefreshOpenPages()
	local refreshed = false
	for _, page in ipairs(pages) do
		if page:IsVisible() then
			Refresh(page)
			refreshed = true
		end
	end
	return refreshed
end

--[[
	Brings the macros the add-on made in step with a change made outside the page, whether or not a page is
	open. In combat the rewrite waits for combat to end (ns.SyncAllMacros). With the Spellbook off it does
	nothing, whoever asks (the Macro UI's OnHide hook included), so the macros stay as they last were.
]]
function ns:RefreshMacros()
	if not ns.IsSpellbookEnabled() then
		return
	end
	if ns:RefreshOpenPages() then
		return
	end
	ns.CollectMacros()
	ns.SyncAllMacros()
end

--------------------------------------------------------------------------------
-- Events
--------------------------------------------------------------------------------

--[[
	A learned spell changes the page's list; redraw the open page, once per burst, since SPELLS_CHANGED fires
	several times in a row. With no page open, the list is dropped, so the targetRank macros rebuild it, new
	ranks and all, before their next rewrite; but a spell learned that takes over a replaced spell's macro
	(ns.HandOverDue) or that a grouped macro moves up to (ns.GroupSpellLearned) rebuilds and rewrites now, so
	that macro works straight away. What's Next redraws last: it maps each spell to its page from the new list.
]]
local spellsPending = false
-- the learned professions the last refresh read (OnSpellbookSkillLinesChanged, below)
local lastProfessionsKey
local CurrentProfessionsKey

local function RefreshForSpells()
	spellsPending = false
	lastProfessionsKey = CurrentProfessionsKey()
	ns.InvalidateSpellRankRows()
	local groupChanged = ns.GroupSpellLearned()
	if not ns:RefreshOpenPages() then
		wipe(ns.macros)
		if ns.db and (groupChanged or ns.HandOverDue()) then
			ns:RefreshMacros()
		end
	end
	if ns.RefreshWhatsNext then
		ns.RefreshWhatsNext()
	end
end

function ns:OnSpellsChanged()
	if not spellsPending then
		spellsPending = true
		C_Timer.After(0, RefreshForSpells)
	end
end

--[[
	The Retail engine's book reads professions through GetProfessions (Class-Spells.lua), and a profession
	learned or dropped reaches that list only by SKILL_LINES_CHANGED, after SPELLS_CHANGED has already redrawn
	the page without it. That event also fires on every weapon skill-up, so the page redraws only when the
	learned professions, or the spells each holds, differ from the last read. The Classic engine keeps
	professions in its spell tabs, which SPELLS_CHANGED covers.
]]
local function ProfessionsKey(...)
	local key = ""
	for i = 1, select("#", ...) do
		local index = select(i, ...)
		if index then
			local _, _, _, _, numAbilities, spellOffset, skillLine = GetProfessionInfo(index)
			key = key .. (skillLine or 0) .. ":" .. (numAbilities or 0) .. ":" .. (spellOffset or 0) .. ";"
		else
			key = key .. "-;"
		end
	end
	return key
end

local READS_PROFESSIONS = ns.READS_PROFESSIONS

function CurrentProfessionsKey()
	return READS_PROFESSIONS and ProfessionsKey(GetProfessions()) or nil
end

function ns:OnSpellbookSkillLinesChanged()
	if not READS_PROFESSIONS then
		return
	end
	local key = CurrentProfessionsKey()
	if lastProfessionsKey == nil then
		lastProfessionsKey = key
	elseif key ~= lastProfessionsKey then
		ns:OnSpellsChanged()
	end
end

--[[
	The gear worn changes the Use Items choices, and which ranged attack the Shoot macro casts, so rebuild and
	rewrite the macros, page open or not, once per burst: a gear set swap fires once per slot.
]]
local gearPending = false

function ns:OnPlayerEquipmentChanged()
	ns:InvalidateUsableSlots()
	if gearPending then
		return
	end
	gearPending = true
	C_Timer.After(0, function()
		gearPending = false
		-- In combat nothing can be written, so only an open page redraws; the rest waits for combat to end.
		if InCombatLockdown() then
			if not ns:RefreshOpenPages() then
				ns.QueueMacroSync()
			end
			return
		end
		ns:RefreshMacros()
	end)
end

--[[
	Unlearned spells and unlearned ranks whose names weren't loaded were skipped; redraw once a burst of them
	arrives. Only the spells this add-on asked for count, not every load another add-on or a tooltip causes.
]]
local refreshPending = false

function ns:OnSpellDataLoadResult(spellID)
	local pendingRank = ns.TakePendingRank(spellID)
	local wasRequested = ns.TakeRequestedSpell(spellID)
	-- a name that just loaded can complete a row the tooltip's ranks left out
	if wasRequested then
		ns.InvalidateSpellRankRows()
	end
	if refreshPending then
		return
	end
	-- the What's Next? tab lists unlearned spells whatever Show Unlearned Spells says
	local listsUnlearned = ns.ShowsUnlearned() or (ns.IsWhatsNextShown and ns.IsWhatsNextShown())
	if not (pendingRank or (wasRequested and listsUnlearned)) then
		return
	end
	refreshPending = true
	C_Timer.After(0, function()
		refreshPending = false
		ns:RefreshOpenPages()
		if ns.RefreshWhatsNext then
			ns.RefreshWhatsNext()
		end
	end)
end

--[[
	A level gained moves spells from Coming Soon to Available Now on the What's Next? tab. UnitLevel still
	reports the old level while the event fires, so the tab reads its statuses against the event's.
]]
function ns:OnPlayerLevelUp(level)
	if ns.RefreshWhatsNext then
		ns.RefreshWhatsNext(level)
	end
end

--[[
	The pet called, dismissed or swapped (UNIT_PET), its level (UNIT_LEVEL), the abilities it knows
	(PET_BAR_UPDATE) or a grimoire bought or used (BAG_UPDATE_DELAYED) change the pet tabs; redraw the open tab
	once per burst, since PET_BAR_UPDATE fires several times in a row. Only the player's and the pet's own
	events count. One handler per event, each named for the Spellbook (ns.OnUnitPet is the Feed Pet macro's).
	A new pet or pet level, and only those, also rewrites the Dynamic Rank macros that try the pet.
]]
local petPending = false

local function PetChanged()
	ns.InvalidateSpellRankRows(true)
	if petPending then
		return
	end
	if not (ns.IsWhatsNextPetShown and ns.IsWhatsNextPetShown()) then
		return
	end
	petPending = true
	C_Timer.After(0, function()
		petPending = false
		ns.RefreshWhatsNextPet()
	end)
end

local function IsPlayerOrPet(unit)
	return unit == "player" or unit == "pet"
end

function ns:OnSpellbookUnitPet(unit)
	if IsPlayerOrPet(unit) then
		ns.QueueRankRewriteFor("pet")
		PetChanged()
	end
end

function ns:OnSpellbookUnitLevel(unit)
	if IsPlayerOrPet(unit) then
		ns.QueueRankRewriteFor("pet")
		PetChanged()
	end
end

function ns:OnSpellbookPetBarUpdate()
	PetChanged()
end

function ns:OnSpellbookBagUpdateDelayed()
	PetChanged()
end

--[[
	Placing or removing an action only changes the glows; redraw them once per burst. Under Not on Your Bars it
	changes which macros the page lists too, so the page is laid out again.
]]
local glowsPending = false

local function RedrawGlows()
	glowsPending = false
	local bars
	for _, page in ipairs(pages) do
		if page:IsVisible() and page.groupFilter == ns.SPELLBOOK_FILTER_NOT_ON_BARS then
			ns.LayoutSpellbookPage(page)
		elseif page:IsVisible() then
			bars = bars or ns.ScanActionBars()
			for i = 1, page.buttons.used do
				ns.UpdateMacroGlow(page.buttons[i], bars)
			end
			ns.UpdateMarkPlacedButton(page, bars)
		end
	end
end

function ns:OnActionbarSlotChanged(slot)
	if slot then
		ns.OnRankBarSlotChanged(slot)
	end
	if not glowsPending then
		glowsPending = true
		C_Timer.After(0, RedrawGlows)
	end
end

--[[
	Just before combat locks the macros: the Dynamic Rank macros are written for the units there now, a pick
	in progress ends, since its slot can't be filled until combat is over, and the window closes, since its
	tiles make and edit macros (asked for in combat, it opens once combat ends, ns.OpenSpellbookAfterCombat).
]]
function ns:OnPlayerRegenDisabled()
	ns.RewriteRanksBeforeCombat()
	ns.CancelSpellPick()
	ns.HideSpellbookWindow()
end

--[[
	A macro made, renamed or deleted, here or in the macro window, changes the slot counts and the glows;
	redraw the open page's tiles once per burst, since syncing fires one per macro.
]]
local macrosPending = false

local function RedrawButtons()
	macrosPending = false
	for _, page in ipairs(pages) do
		if page:IsVisible() then
			local bars = ns.ScanActionBars()
			for i = 1, page.buttons.used do
				ns.SetMacroButton(page.buttons[i], page.buttons[i].macro, bars)
			end
			UpdateMacroCount(page)
			ns.UpdateMarkPlacedButton(page, bars)
		end
	end
end

function ns:OnUpdateMacros()
	if not macrosPending then
		macrosPending = true
		C_Timer.After(0, RedrawButtons)
	end
end
