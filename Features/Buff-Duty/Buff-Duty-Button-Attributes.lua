local _, ns = ...

--------------------------------------------------------------------------------
-- Attributes
--------------------------------------------------------------------------------

--[[
    What a Self Buffs item is used by: its name, which uses it at "player"
    where "item:<id>" didn't on WoW Forever. The item is in your bags, so its
    name is known; "item:<id>" if it somehow isn't.
]]
local function ItemUseName(spec)
	local name = spec.itemId and C_Item.GetItemNameByID(spec.itemId)
	if ns.IsPlain(name) and name and name ~= "" then
		return name
	end
	return spec.item
end

--[[
    Left button only ("type1"): a right-click finds no "type2" and no bare
    "type" to fall back on, so it casts nothing and is free for dismissing a
    favor. Every attribute is written on every use, nil included, because a
    pooled button still carries whatever its last spec set; a nil spec clears
    them all, and so does an ask (Buff-Duty-Asks.lua), whose click whispers
    from PreClick and casts nothing, and so does a cast held back from a
    PvP-flagged player (spec.pvpFlagged), whose click says so instead.
    Shared with the Buff Key, which writes the same attributes.
]]
function ns.SetBuffButtonAttributes(button, spec)
	if not spec or spec.ask or spec.pvpFlagged then
		for _, key in ipairs({ "type1", "spell", "item", "unit", "macrotext", "target-slot" }) do
			button:SetAttribute(key, nil)
		end
		return
	end
	--[[
	    The weapon a poison, oil, stone or lure goes on: the template uses this
	    slot once the item leaves the cursor waiting on one.
	]]
	button:SetAttribute("target-slot", spec.targetSlot)
	--[[
	    A Self Buffs item (buff food, a scroll, an elixir, Winterfall Firewater)
	    uses the template's item action aimed at "player", naming the item by
	    its name: aimed at "player" by "item:<id>" it used nothing on WoW
	    Forever. Not a /use line: on the Buff Key, a macro line never went off
	    in game (a /use from a macro's /click GtGBuffKey, and a "/target" +
	    "/cast" line from the key itself). Why isn't known. By name, food and
	    scrolls were used from a /click.
	    A weapon item keeps "item:<id>" and target-slot, which already applied
	    from a click, the key and a macro's /click alike.
	]]
	local macrotext = spec.macrotext
	if macrotext then
		button:SetAttribute("type1", "macro")
		button:SetAttribute("spell", nil)
		button:SetAttribute("item", nil)
		button:SetAttribute("unit", nil)
		button:SetAttribute("macrotext", macrotext)
	elseif spec.item then
		button:SetAttribute("type1", "item")
		button:SetAttribute("spell", nil)
		-- "item:12345", or a Self Buffs item's name, resolved by the template the way /use resolves it.
		button:SetAttribute("item", spec.selfItem and ItemUseName(spec) or spec.item)
		button:SetAttribute("unit", spec.unit)
		button:SetAttribute("macrotext", nil)
	else
		button:SetAttribute("type1", "spell")
		--[[
		    Rank text ("Name(Rank 2)") casts that exact rank through the secure
		    template's CastSpellByName; a bare name casts your highest. Not a spell
		    ID: the template hands a number to CastSpellByID, and on Classic Era a
		    lower rank's ID cast nothing. Group buffs pass their highest rank's
		    text too: Prayer of Fortitude's bare name cast Rank 1.
		]]
		button:SetAttribute("spell", spec.castSpell or spec.spellName)
		button:SetAttribute("item", nil)
		button:SetAttribute("unit", spec.unit)
		button:SetAttribute("macrotext", nil)
	end
end

--------------------------------------------------------------------------------
-- Fewest Charges
--------------------------------------------------------------------------------

--[[
    The client's charges line ("%d |4Charge:Charges;") as patterns: one per
    plural form, and one for the line as written, since a hidden tooltip may
    hand it back with the plural unresolved.
]]
local function ChargePatterns(line)
	local texts = { line }
	local before, forms, after = line:match("^(.-)|4(.-);(.*)$")
	for form in (forms or ""):gmatch("[^:]+") do
		texts[#texts + 1] = before .. form .. after
	end
	local patterns = {}
	for index, text in ipairs(texts) do
		local escaped = text:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
		patterns[index] = "^" .. escaped:gsub("%%%%d", "(%%d+)") .. "$"
	end
	return patterns
end

local chargePatterns = ChargePatterns(ITEM_SPELL_CHARGES or "")

-- The charges left on the item in a bag slot, by its tooltip: no bag call gives them. Nil when it shows none.
local function ReadCharges(bag, slot)
	local ok, lines = pcall(ns.ReadTooltipLines, "GetBagItem", "SetBagItem", bag, slot)
	for _, text in ipairs(ok and lines or {}) do
		for _, pattern in ipairs(chargePatterns) do
			local charges = tonumber(text:match(pattern))
			if charges then
				return charges
			end
		end
	end
	return nil
end

--[[
    The bag and slot of the copy with the fewest charges left. Nil when there
    is nothing to choose: one copy, all of them equal, or any whose charges
    can't be read.
]]
local function FewestChargesSlot(itemId)
	if C_Item.GetItemCount(itemId) < 2 then
		return nil
	end
	local fewest, most, fewestBag, fewestSlot
	for _, bag in ipairs(ns.CARRIED_BAG_IDS) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID == itemId and not info.isLocked then
				local charges = ReadCharges(bag, slot)
				if not charges then
					return nil
				end
				if not fewest or charges < fewest then
					fewest, fewestBag, fewestSlot = charges, bag, slot
				end
				most = math.max(most or charges, charges)
			end
		end
	end
	if fewest == most then
		return nil
	end
	return fewestBag, fewestSlot
end

--[[
    Whether using a bag slot might move the item instead of using it: at a
    vendor it sells, at a bank it deposits, and mail and trades take it too.
    True as well where the client can't say.
]]
local function BagUseMovesItems()
	if ns.merchantIsOpen or ns.bankIsOpen or ns.guildBankIsOpen then
		return true
	end
	local manager = C_PlayerInteractionManager
	local kinds = Enum and Enum.PlayerInteractionType
	if not (manager and manager.IsInteractingWithNpcOfType and kinds) then
		return true
	end
	for _, kind in pairs(kinds) do
		if kind ~= kinds.None then
			local ok, interacting = pcall(manager.IsInteractingWithNpcOfType, kind)
			if not ok or interacting then
				return true
			end
		end
	end
	return false
end

--[[
    Points a weapon item's button at the copy with the fewest charges, so a
    part-used Mana Oil is finished before a full one is opened. "item:<id>"
    leaves the copy to the game. Called from PreClick and undone after the
    click, never left on a button: bags can change while combat locks it, and
    the slot could then hold something else. Returns true when it wrote one.
]]
function ns.AimAtFewestCharges(button, spec)
	if not spec or not spec.item or not spec.targetSlot or InCombatLockdown() or BagUseMovesItems() then
		return false
	end
	local bag, slot = FewestChargesSlot(spec.itemId)
	if not bag then
		return false
	end
	button:SetAttribute("item", bag .. " " .. slot)
	return true
end

-- Whether an open window holds the aim off (BagUseMovesItems), then FewestChargesSlot's answer. Diagnostics reads it.
function ns.FewestChargesAim(itemId)
	return BagUseMovesItems(), FewestChargesSlot(itemId)
end
