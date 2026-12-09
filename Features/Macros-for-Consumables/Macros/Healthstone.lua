local _, ns = ...

--------------------------------------------------------------------------------
-- Healthstone Macro
--------------------------------------------------------------------------------

ns.RegisterMacroType({
	typeName = "Healthstone",

	-- topIDs also feed Health Potion's healthstone stacking.
	itemTypes = { healthstone = true },
	score = function(data)
		return data.healthValue
	end,
	ranked = true,

	--[[
	    Warlock conjure resolution (Create Healthstone right-click with
	    checkUnique tier-skip, Soulwell middle-click) lives in
	    Tools-Warlocks.lua; called at update time.
	]]
	conjure = function()
		return ns.ResolveWarlockHealthstoneConjure()
	end,
})
