local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit
local GetColor = ns.GetColor

local Desc = Kit.Desc
local Spacer = Kit.Spacer

--------------------------------------------------------------------------------
-- Currency Replenish Panel
--------------------------------------------------------------------------------

-- The bank and each character's keeps are set in the mailbox window, not here.

local function FeatureOff()
	return not ns.db.global.currencyReplenish.enabled
end

-- What a top-up of two alts prints: the total first, then a line per character, as the mailer does.
local SAMPLE_SENT = {
	{ class = "MAGE", gold = 100 },
	{ class = "PRIEST", gold = 80 },
}

local function SampleLines()
	local Money = ns.ChatMoney
	local total = 0
	local sent = {}
	for index, job in ipairs(SAMPLE_SENT) do
		local copper = job.gold * 10000
		total = total + copper
		local name = ns.ClassColoredName(ns.SAMPLE_NAMES[job.class], job.class)
		sent[index] = L["CURRENCY_REPLENISH_SENT"]:format(Money(copper), name)
	end
	local bodies = { L["CURRENCY_REPLENISH_REPLENISHED"]:format(#SAMPLE_SENT, Money(total)) }
	for _, line in ipairs(sent) do
		bodies[#bodies + 1] = line
	end
	return ns.PrintedExampleLines(bodies)
end

function ns.BuildCurrencyReplenishOptions()
	return {
		type = "group",
		name = L["TAB_CURRENCY_REPLENISH"],
		args = {
			descReplenish = Desc(GetColor("BODY") .. L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] .. "|r", 1),
			spaceReplenish = Spacer(2),
			toggleReplenish = Kit.FeatureSwitch("currencyReplenish.enabled", 3),
			spaceSkipSmall = Spacer(3.5, FeatureOff),
			toggleSkipSmall = {
				type = "toggle",
				name = L["CURRENCY_REPLENISH_SKIP_SMALL"]:format(ns.CurrencyReplenish.Gold(1)),
				desc = L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"]:format(ns.CurrencyReplenish.Gold(1)),
				order = 4,
				width = "full",
				hidden = FeatureOff,
				get = function()
					return ns.db and ns.db.global.currencyReplenish.skipSmall
				end,
				set = function(_, value)
					ns.db.global.currencyReplenish.skipSmall = value
					ns.CurrencyReplenish.Changed()
					ns.RefreshSettings()
				end,
			},
			exampleReplenish = Kit.Example(5, FeatureOff, SampleLines),
		},
	}
end
