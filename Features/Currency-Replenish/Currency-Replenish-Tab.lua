local ADDON_NAME, ns = ...
local L = ns.L

local Kit = ns.MenuKit
local CR = ns.CurrencyReplenish

--[[
    The mail window's side tab, Menu-Kit's (Style Guide → WINDOWS → Side
    Tabs): the kit builds, places, stacks and lights it, and hangs it off
    TSM's mail window when that's up (Kit.MailboxHost).
]]

-- The window opens beside the tab, so it reads the kit's tab size and drop.
CR.TAB_SIZE = Kit.SIDE_TAB_SIZE
CR.TAB_TOP = Kit.SIDE_TAB_TOP

local COINS_TEXTURE = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Includes\\Images\\Currency-Replenish"

local tab

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

-- Built on every open, so the row says Close while the window is already open and Open otherwise.
local function MenuEntries()
	local shown = CR.WindowShown()
	local entries = {
		{ kind = "header", left = L["CURRENCY_REPLENISH"], right = L["ADDON_SHORT_NAME"] },
		Kit.Spacer(),
		{
			kind = "action",
			left = shown and L["CURRENCY_REPLENISH_CLOSE"] or L["CURRENCY_REPLENISH_OPEN"],
			closes = true,
			onClick = function()
				if shown then
					CR.CloseWindow()
				else
					CR.OpenWindow()
				end
			end,
		},
		-- GtG Options opens Currency Replenish's own page, as the spellbook tab's opens its own.
		{ kind = "spacer" },
		{ kind = "separator" },
		{
			kind = "action",
			left = L["MENU_OPTIONS"],
			closes = true,
			onClick = function()
				ns:OpenOptionsPanel("CurrencyReplenish")
			end,
		},
	}
	return entries
end

--------------------------------------------------------------------------------
-- Tab
--------------------------------------------------------------------------------

-- The mail window the tab hangs off while Currency Replenish is on at a mailbox, else nil.
function CR.TabHost()
	if not (CR.IsEnabled() and CR.AtMailbox()) then
		return nil
	end
	return Kit.MailboxHost(CR.SyncTab)
end

-- Built the first time there's a mail window to hang it off.
function CR.SyncTab()
	if not tab then
		if not CR.TabHost() then
			return
		end
		tab = Kit.CreateSideTab({
			name = "GoodToGoCurrencyReplenishTab",
			icon = COINS_TEXTURE,
			host = CR.TabHost,
			onClick = function()
				CR.ToggleWindow()
				tab:SetLit(CR.WindowShown())
			end,
			menu = MenuEntries,
		})
	end
	tab:SetLit(CR.WindowShown())
	tab:Sync()
end

CR.On("MAIL_SHOW", CR.SyncTab)

-- Next frame, so the mailbox has finished closing when it's asked.
CR.On("MAIL_CLOSED", function()
	C_Timer.After(0, function()
		if not CR.AtMailbox() then
			CR.CloseWindow()
		end
		CR.SyncTab()
	end)
end)

CR.On("PLAYER_LOGIN", function()
	-- MAIL_CLOSED doesn't fire on every way out of the mailbox; the mail window hiding is the other.
	if MailFrame then
		MailFrame:HookScript("OnShow", CR.SyncTab)
		MailFrame:HookScript("OnHide", function()
			C_Timer.After(0, function()
				if not CR.AtMailbox() then
					CR.CloseWindow()
				end
				CR.SyncTab()
			end)
		end)
	end
end)
