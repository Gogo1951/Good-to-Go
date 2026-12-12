local _, ns = ...

--------------------------------------------------------------------------------
-- Mana Potion Macro
--------------------------------------------------------------------------------

-- Multi-use ranked macro (ns.MULTI_USE_MACRO_TYPES).
ns.RegisterMacroType({
	typeName = "Mana Potion",

	--[[
	    Selection: every potion with a mana value competes (a hybrid potion
	    also feeds Health Potion), ranked by raw mana — then by the ladder's
	    burn-first steps — into topIDs for the stacked /use fallback lines.
	    A potion with side effects competes only while the player opts in.
	]]
	itemTypes = { potion = true },
	accepts = function(data)
		if data.manaValue <= 0 then
			return false
		end
		local settings = ns.db and ns.db.profile
		return not data.hasSideEffects or (settings and settings.manaPotionsSideEffects and true or false)
	end,
	score = function(data)
		return data.manaValue
	end,
	ranked = true,

	-- Behind potionsUseWater, the macro drinks the Water macro's pick while out of combat.
	outOfCombatTypeName = "Water",
	outOfCombatSetting = "potionsUseWater",
})
