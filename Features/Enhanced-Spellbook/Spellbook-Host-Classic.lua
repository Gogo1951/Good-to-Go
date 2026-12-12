local _, ns = ...

--[[
	Hosts the page on the Classic engine (Classic Era, TBC, MoP Classic): the side tab (ns.SyncSpellbookTab,
	Features/Enhanced-Spellbook/Spellbook-Window.lua) hangs off the book's right edge while it shows the spell
	pages, and toggles the page's window. The book's own events are watched with HookScript and
	hooksecurefunc, so nothing Blizzard owns is written to.
]]

local book = SpellBookFrame

-- The tab shows only over the book's own spell pages, never the pet book or another tab of it.
ns.SetSpellbookTabHost(function()
	if ns.IsSpellbookEnabled() and book:IsShown() and (book.bookType == nil or book.bookType == BOOKTYPE_SPELL) then
		return book
	end
	return nil
end)

--[[
	Closes the game's book when the window opens (Features/Enhanced-Spellbook/Spellbook-Window.lua), the way the game closes one of
	its panels for another. Not in combat, where the book's spell buttons are protected and hiding it is blocked;
	there the book just stays open behind the window.
]]
function ns.CloseGameSpellbook()
	if book:IsShown() and not InCombatLockdown() then
		HideUIPanel(book)
	end
end

ns.SyncSpellbookHost = ns.SyncSpellbookTab -- the master switch shows or hides the tab at once
book:HookScript("OnShow", ns.SyncSpellbookTab)
book:HookScript("OnHide", ns.SyncSpellbookTab)
-- The book's own update runs on every page or book-type change.
if book.Update then
	hooksecurefunc(book, "Update", ns.SyncSpellbookTab)
end
