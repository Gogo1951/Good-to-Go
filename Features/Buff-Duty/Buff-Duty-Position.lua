local _, ns = ...

--[[
    Where the Buff Duty window stands: restoring its saved corner onto the anchor
    frame Buff-Duty-Frame.lua creates, and saving it after a drag.
]]

--------------------------------------------------------------------------------
-- Position
--------------------------------------------------------------------------------

local DEFAULT_X, DEFAULT_Y = 192, 160

local TOP_RIGHT = "TOPRIGHT"

local function RestorePosition(anchor)
	local point = ns.db.global.buffWindow.point
	anchor:ClearAllPoints()
	if point then
		anchor:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", point[1], point[2])
	else
		anchor:SetPoint("TOPRIGHT", UIParent, "CENTER", DEFAULT_X, DEFAULT_Y)
	end
end
ns.RestoreBuffDutyPosition = RestorePosition

--[[
    Saved as the top-right corner, so a window that grows or shrinks with the
    list keeps its title bar's close button where the player put it: the
    window grows left and down from it.
]]
function ns.SaveBuffDutyPosition(anchor)
	ns.db.global.buffWindow.point = { anchor:GetRight(), anchor:GetTop(), corner = TOP_RIGHT }
end

function ns.HasSavedBuffDutyPosition()
	return ns.db ~= nil and ns.db.global.buffWindow.point ~= nil
end

--[[
    Reset Position (Options-Buff-Duty.lua): forgets the saved corner and puts the
    window back where it first appears. Out of combat only, since the anchor is
    protected then; the panel grays the button in combat.
]]
function ns.ResetBuffDutyPosition()
	if InCombatLockdown() then
		return
	end
	ns.db.global.buffWindow.point = nil
	ns.ApplyBuffDutySettings()
end
