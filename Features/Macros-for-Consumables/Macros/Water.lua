local _, ns = ...

--------------------------------------------------------------------------------
-- Water Macro
--------------------------------------------------------------------------------

--[[
    Stealth Drinking's spell and state flag, or nil while the option is off.
    Night Elves only, Rogues included: every character sees the toggle.
]]
local function ShadowmeldDrinkingSpell()
	if not ns.isNightElf then
		return nil
	end
	local settings = ns.db and ns.db.profile
	if not settings or not settings.enableShadowmeldDrinking then
		return nil
	end
	if not ns.shadowmeldSpellName then
		return nil
	end
	return ns.shadowmeldSpellName, "SM"
end

ns.RegisterMacroType({
	typeName = "Water",

	--[[
	    Selection: any drink competes, including the water half of a
	    foodwater hybrid (which also feeds Food), by raw mana value. The
	    buff-food rank matches Food's — a buff drink competes on
	    what it restores while ns.buffFoodRank is false and comes last otherwise — and so does conjured-first: while
	    ns.allowConjuredFirst holds, a conjured drink beats any other drink,
	    a buff drink included. Restock-last matches too: a drink off the Restock List
	    beats an equal one on it. Unlike Food, ties prefer the DEDICATED
	    drink (preferHybrid = false): the hybrid is better saved for the
	    Food slot, and Water never stores a link (nothing reads one).
	]]
	itemTypes = { water = true, foodwater = true },
	accepts = function(data)
		return not (data.isBuffFood and ns.excludeBuffFood)
	end,
	score = function(data)
		return data.manaValue
	end,
	allowBuffFood = true,
	allowConjuredFirst = true,
	allowRestockLast = true,
	-- A hybrid is better saved for the Food macro.
	preferHybrid = false,
	stillOnly = true,
	--[[
	    Mage conjure: shared Water/Food resolution (Refreshment Table on
	    middle-click) lives in Tools-Mages.lua; called at update time.
	]]
	conjure = function()
		return ns.ResolveMageWaterOrFoodConjure(ns.CONJURE_SPELLS.MageCreateWater, "noConjureWater")
	end,

	-- Drunk on the move, the water is spent for nothing.
	buildUseLine = function()
		if ns.isPlayerMoving then
			return "/run GtGMoving()"
		end
		return nil
	end,

	stateExtras = function(stateParts, itemID)
		if itemID and ns.isPlayerMoving then
			stateParts[#stateParts + 1] = "MV"
		end
	end,

	--[[
	    Night Elf Shadowmeld drinking: appends a stealth cast below the drink
	    line so the player melds while drinking. The "SM" flag keeps the
	    append in the state key so toggling the option rewrites the macro.
	    Only a body with a drink carries it: with nothing to drink the press
	    would meld for nothing. Moving, nothing is drunk, so Shadowmeld would
	    only hide the player.
	]]
	appendBlock = function(itemID)
		if not itemID or ns.isPlayerMoving then
			return nil
		end
		local spellName, flag = ShadowmeldDrinkingSpell()
		if spellName then
			return "\n/cast [nostealth] " .. spellName, flag
		end
		return nil
	end,

	--[[
	    The Mana Potion macro drinks this macro's pick out of combat
	    (outOfCombatTypeName), and melds the same way while it does.
	]]
	stealthSpell = ShadowmeldDrinkingSpell,

	--[[
	    Forsaken Cannibalize Drinking, as Food's Cannibalize Eating, and only
	    where Cannibalize restores mana: elsewhere its options toggle is
	    hidden, so a stale saved value must never fire.
	]]
	corpseSpell = function(entry)
		if not ns.CANNIBALIZE_RESTORES_MANA then
			return nil
		end
		return ns.CannibalizeCast("enableCannibalizeDrinking", entry)
	end,
})
