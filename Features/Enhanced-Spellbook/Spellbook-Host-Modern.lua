local _, ns = ...

--[[
	Hosts the page on the Retail-engine spellbook (Blizzard_PlayerSpells): the side tab (ns.SyncSpellbookTab,
	Features/Enhanced-Spellbook/Spellbook-Window.lua) hangs off the spells window's right edge while its book
	shows, and toggles the page's window. The book's own events are watched through EventRegistry and
	HookScript, so nothing Blizzard owns is written to.
]]

-- The book once Blizzard_PlayerSpells has loaded; nil before.
local book

-- For Diagnostics: this client's spellbook is the Retail engine's, and the book it watches once attached.
ns.SPELLBOOK_RETAIL_HOST = true
function ns.SpellbookRetailBook()
	return book
end

-- Shown over the book, never the talents alone, the gamepad UI, or with the Spellbook off.
ns.SetSpellbookTabHost(function()
	local gamepad = InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled()
	if book and book:IsVisible() and not gamepad and ns.IsSpellbookEnabled() then
		return PlayerSpellsFrame
	end
	return nil
end)

local function Attach()
	if book then
		return
	end
	book = PlayerSpellsFrame.SpellBookFrame
	for _, event in ipairs({ "SpellBookFrame.Show", "SpellBookFrame.Hide" }) do
		EventRegistry:RegisterCallback("PlayerSpellsFrame." .. event, ns.SyncSpellbookTab, ns)
	end
	book:HookScript("OnShow", ns.SyncSpellbookTab)
	book:HookScript("OnHide", ns.SyncSpellbookTab)
	ns.SyncSpellbookTab()
end

--[[
	The game's book (Blizzard_PlayerSpells) loads on demand, often only when it first opens, so the tab attaches
	when it loads, through the Spellbook's dispatcher (Spellbook-Core.lua), or at once if it already has.
	Attached, nothing else here needs ADDON_LOADED, so it is dropped.
]]
function ns:OnAddonLoaded(addonName)
	if addonName == "Blizzard_PlayerSpells" then
		Attach()
		ns.SetModuleEvent("Spellbook", "ADDON_LOADED", false)
	end
end

if C_AddOns.IsAddOnLoaded("Blizzard_PlayerSpells") then
	Attach()
else
	ns.SetModuleEvent("Spellbook", "ADDON_LOADED", true)
end

--[[
	Closes the game's book when the window opens (Features/Enhanced-Spellbook/Spellbook-Window.lua), the way the game closes one of
	its panels for another. Not in combat, where hiding the protected book is blocked.
]]
function ns.CloseGameSpellbook()
	if PlayerSpellsFrame and PlayerSpellsFrame:IsShown() and not InCombatLockdown() then
		HideUIPanel(PlayerSpellsFrame)
	end
end

ns.SyncSpellbookHost = ns.SyncSpellbookTab -- the master switch shows or hides the tab at once
