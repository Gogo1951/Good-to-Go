local _, ns = ...

--[[
    Scanner-Scrolls -- picks the best scroll in the bags for each enabled
    scroll type and lists the scrolls whose buff the player still lacks. Whether a scroll buff is already covered is
    ns.HasScrollBuff in Scanner-Auras.lua.
]]

--------------------------------------------------------------------------------
-- Scroll Selection
--------------------------------------------------------------------------------

--[[
    Finds the best scroll for a type in the bags: the strongest one carried
    that the player's level can read. Scroll entries: {[1] itemID,
    [2] buffID, [3] requiredLevel, [4] amount, [5] class token or nil}.
    Scanner-Auras.lua sorts them by required level, highest first. A scroll
    above the player's level is skipped, so a lower one in the bags is
    offered instead. A scroll with a class token is skipped for every other
    class, since anyone can carry one but only that class can read it.
    Returns itemID, amount (or nil, nil if nothing usable is found).
    Diagnostics reads the same pick.

    currentSnapshot, when given, skips past a scroll a conflicting buff
    already covers to the strongest one it doesn't (a scroll in its type's
    stacksWith.items); when every one is covered it returns the strongest,
    and the caller's own coverage check hides it as before.
]]
function ns.FindBestScroll(scrollType, bagItemCounts, currentSnapshot)
	local data = ns.SCROLL_DATA and ns.SCROLL_DATA[scrollType]
	if not data or not bagItemCounts then
		return nil, nil
	end

	local entrySnapshot = currentSnapshot and currentSnapshot.scrolls[scrollType]
	local _, playerClass = UnitClass("player")
	local level = UnitLevel("player")
	local levelKnown = ns.IsPlain(level) and level ~= nil
	local firstID, firstAmount
	for _, entry in ipairs(data.items or {}) do
		--[[
		    Scrolls never pass the scanner's ignore filter (callers hand raw
		    bag counts), so this honors the Ignore List itself.
		]]
		if
			(not levelKnown or level >= entry[3])
			and (entry[5] == nil or entry[5] == playerClass)
			and not ns.IsIgnored(entry[1])
		then
			if bagItemCounts[entry[1]] and bagItemCounts[entry[1]] > 0 then
				if not entrySnapshot then
					return entry[1], entry[4]
				end
				local conflictAmount = ns.ScrollConflictAmount(scrollType, entry[1], entrySnapshot)
				if not conflictAmount or conflictAmount < entry[4] then
					return entry[1], entry[4]
				end
				if not firstID then
					firstID, firstAmount = entry[1], entry[4]
				end
			end
		end
	end

	return firstID, firstAmount
end

--[[
    The scrolls you could read now: for each type Buff Duty's Scrolls page
    ticks (scrollTypes), the best one in the bags whose buff you still lack, in
    ns.SCROLL_CHECK_ORDER. nil when there are none. currentSnapshot is a
    player snapshot the caller already took, when it has one. The Readiness
    Report and Diagnostics ask; Buff Duty's window reads the same pieces per
    type (Buff-Duty-Scrolls.lua).
]]
function ns.FindMissingScrolls(bagItemCounts, currentSnapshot)
	local settings = ns.db and ns.db.profile
	local scrollTypes = settings and settings.scrollTypes
	if not scrollTypes or not bagItemCounts then
		return nil
	end

	local results
	-- One aura walk for the whole set, rather than one per scroll type.
	currentSnapshot = currentSnapshot or ns.GetPlayerBuffSnapshot()

	for _, scrollType in ipairs(ns.SCROLL_CHECK_ORDER or {}) do
		if scrollTypes[scrollType] then
			local scrollItemID, scrollAmount = ns.FindBestScroll(scrollType, bagItemCounts, currentSnapshot)
			if scrollItemID and not ns.HasScrollBuff(scrollType, scrollItemID, scrollAmount, currentSnapshot) then
				results = results or {}
				results[#results + 1] = scrollItemID
			end
		end
	end

	return results
end
