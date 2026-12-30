local _, ns = ...

--------------------------------------------------------------------------------
-- Food Macro
--------------------------------------------------------------------------------

--[[
    Pet buff override flag — set by modifyItem, read by appendBlock and
    buildUseLine later in the same update iteration (the engine always calls
    modifyItem first). The override replaces the Food slot item with pet food.
]]
local petBuffOverride = false

--[[
    Stealth Eating's spell and state flag, or nil while the character's option
    is off: Stealth for Rogues (enableRogueStealthEating), Shadowmeld for Night
    Elves (enableShadowmeldEating). A Night Elf Rogue with both on uses Stealth.
]]
local function StealthEatingSpell()
	local settings = ns.db and ns.db.profile
	if not settings then
		return nil
	end
	if settings.enableRogueStealthEating and ns.isRogue and ns.stealthSpellName then
		return ns.stealthSpellName, "SE"
	end
	if settings.enableShadowmeldEating and ns.isNightElf and ns.shadowmeldSpellName then
		return ns.shadowmeldSpellName, "SE"
	end
	return nil
end

-- Food eaten on the move is spent for nothing. The pet-buff override feeds the pet, so it stays.
local function EatingOnTheMove()
	return ns.isPlayerMoving and not petBuffOverride
end

ns.RegisterMacroType({
	typeName = "Food",

	--[[
	    Selection: any food competes, including the food half of a foodwater
	    hybrid (which also feeds Water), by raw food value. Buff food always
	    competes (except while targeting yourself, ns.excludeBuffFood). While
	    you're missing Well Fed it comes first (buffFoodFirstWhenUnfed,
	    ns.buffFoodFirst), or last with Eat Buff Food When Missing Well Fed
	    off; once you have it, it ranks by ns.buffFoodRank: with
	    the rest while Eat Buff Food When Already Well Fed is on, last
	    otherwise, so a bag of only buff food still feeds you. While Use
	    Conjured Food & Water First holds (ns.allowConjuredFirst), conjured
	    food comes next, ahead of anything that restores more. While Use Restock List Food & Water Last holds
	    (ns.allowRestockLast), food off the Restock List beats an equal one
	    on it. Hybrids beat dedicated food on ties — one bag
	    slot covering both needs. The winner record carries the item link,
	    which the scanner publishes as ns.bestFoodLink for the mini-map
	    menu.
	]]
	itemTypes = { food = true, foodwater = true },
	accepts = function(data)
		return not (data.isBuffFood and ns.excludeBuffFood)
	end,
	score = function(data)
		return data.healthValue
	end,
	allowBuffFood = true,
	buffFoodFirstWhenUnfed = true,
	allowConjuredFirst = true,
	allowRestockLast = true,
	preferHybrid = true,
	stillOnly = true,
	--[[
	    Only the link: every field the ladder compares is filled by the
	    scanner's FillRecord, for this category and all the others.
	]]
	winnerExtras = function(winner, _, hyperlink)
		winner.link = hyperlink
	end,

	--[[
	    Mage conjure: shared Water/Food resolution (Refreshment Table on
	    middle-click) lives in Tools-Mages.lua; called at update time.
	]]
	conjure = function()
		return ns.ResolveMageWaterOrFoodConjure(ns.CONJURE_SPELLS.MageCreateFood, "noConjureFood")
	end,

	modifyItem = function(itemID)
		petBuffOverride = false
		if ns.petBuffOverrideID then
			petBuffOverride = true
			return ns.petBuffOverrideID
		end
		return itemID
	end,

	buildUseLine = function(itemID)
		if petBuffOverride then
			return "/use [@pet] item:" .. itemID
		end
		if EatingOnTheMove() then
			return "/run GtGMoving()"
		end
		return nil
	end,

	stateExtras = function(stateParts, itemID)
		if itemID and EatingOnTheMove() then
			stateParts[#stateParts + 1] = "MV"
		end
	end,

	--[[
	    Stealth Eating: appends a stealth cast below the food line -- Stealth
	    for Rogues, Shadowmeld for Night Elves -- so the player stealths
	    while eating. The "SE" flag keeps the append in the state key so
	    toggling the option rewrites the macro. Only a body the player eats
	    from carries it: with no food, or on the move, the press would stealth
	    for nothing, and the pet-buff override feeds the pet rather than the player.
	]]
	appendBlock = function(itemID)
		if not itemID or petBuffOverride or ns.isPlayerMoving then
			return nil
		end
		local spellName, flag = StealthEatingSpell()
		if spellName then
			return "\n/cast [nostealth] " .. spellName, flag
		end
		return nil
	end,

	--[[
	    The Health Potion macro eats this macro's pick out of combat
	    (outOfCombatTypeName), and stealths the same way while it does.
	]]
	stealthSpell = StealthEatingSpell,

	--[[
	    Forsaken Cannibalize Eating: tries Cannibalize first on a dead Humanoid
	    or Undead target, and eats when it cannot cast (Tools-Forsaken.lua). The engine asks
	    only for a body that eats the scanned pick, so the pet-buff override
	    never carries it; the Health Potion macro asks for its out-of-combat
	    food too.
	]]
	corpseSpell = function(entry)
		return ns.CannibalizeCast("enableCannibalizeEating", entry)
	end,

	--[[
	    Troll Rapid Regeneration: a press in combat, where nobody eats, casts
	    it instead (Tools-Troll.lua). Asked under the same rule as corpseSpell,
	    so the pet-buff override never carries it.
	]]
	combatSpell = function()
		return ns.RapidRegenerationCombatCast()
	end,
})
