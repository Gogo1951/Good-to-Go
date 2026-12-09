local _, ns = ...
local L = ns.L

local BuffDuty = ns.BuffDuty

local GetItemCount = C_Item.GetItemCount

--------------------------------------------------------------------------------
-- Eating
--------------------------------------------------------------------------------

--[[
    Eating or drinking: the aura a meal or a drink puts on you while you sit.
    Matched by name, since every food and drink has an aura id of its own:
    the generic Food and Drink nearly all of them show, and the buff food's
    own spell (by id and name) for one whose aura is named for itself.
]]
local function EatingMatcher()
	local names = {}
	for _, id in ipairs({ ns.FOOD_SPELL_ID, ns.DRINK_SPELL_ID }) do
		local name = C_Spell.GetSpellName(id)
		if ns.IsPlain(name) and name then
			names[name] = true
		end
	end
	local foodSpellId
	local itemId = ns.bestBuffFoodID
	if itemId then
		local name, id = C_Item.GetItemSpell(itemId)
		if ns.IsPlain(name) and name then
			names[name] = true
		end
		foodSpellId = ns.IsPlain(id) and id or nil
	end
	return function(aura)
		local spellId, name = aura.spellId, aura.name
		return (foodSpellId and spellId == foodSpellId) or (ns.IsPlain(name) and name and names[name]) or false
	end
end

--[[
    Whether you're eating or drinking right now; nil when your auras can't be
    read (secret on WoW Forever, in combat). The Buff Key does nothing while
    you are (Buff-Duty-Keys.lua): another press would start the meal over,
    or stand you up for a cast.
]]
function BuffDuty.IsEating()
	if ns.AreAurasSecret() then
		return nil
	end
	local IsEatingAura = EatingMatcher()
	for i = 1, 40 do
		local aura = C_UnitAuras.GetBuffDataByIndex("player", i, "HELPFUL")
		if not aura then
			return false
		end
		if not ns.IsPlain(aura.spellId) then
			return nil
		end
		if IsEatingAura(aura) then
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------
-- Well Fed
--------------------------------------------------------------------------------

--[[
    Well Fed's time left on you: the longest Well Fed aura, matched by spell
    id or, for a food the tables don't list, by its icon, as the Food macro
    matches it (Scanner-Auras.lua). Returns had, expires, duration, eating;
    had is nil when an aura can't be read (secret on WoW Forever), so the
    window doesn't nag about a buff that may be there. eating is true while
    you're eating or drinking (EatingMatcher), before Well Fed lands.
]]
local function WellFedAura()
	local had, expires, duration, eating = false, nil, nil, false
	local IsEatingAura = EatingMatcher()
	for i = 1, 40 do
		local aura = C_UnitAuras.GetBuffDataByIndex("player", i, "HELPFUL")
		if not aura then
			break
		end
		local spellId, icon = aura.spellId, aura.icon
		if not (ns.IsPlain(spellId) and ns.IsPlain(icon)) then
			return nil
		end
		if IsEatingAura(aura) then
			eating = true
		end
		if ns.WELL_FED_BUFF_IDS[spellId] or ns.WELL_FED_ICON_IDS[icon] then
			local auraExpires = ns.IsPlain(aura.expirationTime) and aura.expirationTime or 0
			if not had or auraExpires == 0 or (expires ~= 0 and auraExpires > expires) then
				expires = auraExpires
				duration = ns.IsPlain(aura.duration) and aura.duration or 0
			end
			had = true
		end
	end
	return had, expires, duration, eating
end

--[[
    Well Fed: offered while it's missing or running low, by your own time for
    it, with the buff food the Food macro would eat. It uses that item, so
    the Ignore List and the arena already keep it out (ns.bestBuffFoodID).
    Nothing while you're eating it: Well Fed lands when the meal ends, and
    another bite would only spend a second one. The Buff Key eats it too,
    last of all (wellFed, Buff-Duty-Key-Picker.lua).
]]
function BuffDuty.WellFedIcon(buff)
	local itemId = ns.bestBuffFoodID
	if not itemId or GetItemCount(itemId) == 0 then
		return nil
	end
	local had, expires, duration, eating = WellFedAura()
	if had == nil or eating then
		return nil
	end
	if had then
		local threshold = buff.refreshSeconds
		if expires == 0 or duration <= threshold or expires - GetTime() >= threshold then
			return nil
		end
	else
		expires, duration = nil, nil
	end
	return BuffDuty.WithTimeLeft({
		itemId = itemId,
		item = "item:" .. itemId,
		selfItem = true,
		column = buff.column,
		unit = "player",
		targetName = GetUnitName("player", false) or "",
		wellFed = true,
		hint = L["BUFF_DUTY_TOOLTIP_EAT"],
	}, expires, duration)
end

function BuffDuty.FoodMissing()
	local itemId = ns.bestBuffFoodID
	if itemId and GetItemCount(itemId) > 0 then
		return false
	end
	local had, _, _, eating = WellFedAura()
	return had == false and not eating
end

function BuffDuty.WellFedLabel()
	local wellFed = ns.GetWellFedName()
	return wellFed ~= "" and wellFed or L["BUFF_DUTY_MENU_BUFF_FOOD"]
end
