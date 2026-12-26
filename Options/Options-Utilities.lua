local _, ns = ...
local L = ns.L
local Kit = ns.OptionsKit

--------------------------------------------------------------------------------
-- Options Layout Grid
--------------------------------------------------------------------------------

--[[
    The grid itself (ns.OPTIONS_ROW_WIDTH, ns.OPTIONS_LABEL_WIDTH,
    ns.OPTIONS_CONTROL_WIDTH and the rest) is the Options-Kit's
    (Options/Options-Kit.lua), which loads first in the Options group. These
    widths are Good to Go's own, built on it, and only its options panels read
    them.
]]

-- The item lists' promote column, sized to hold its button caption.
ns.OPTIONS_PROMOTE_WIDTH = 0.9

ns.OPTIONS_LINK_WIDTH = ns.OPTIONS_ROW_WIDTH / 3

--------------------------------------------------------------------------------
-- Shared Options Helpers
--------------------------------------------------------------------------------

--[[
    The standard pieces every panel is built from (headers, rows, switches,
    Example lines, item lists, registration) are the Options-Kit's
    (Options/Options-Kit.lua). This file hands the kit its strings and holds
    the helpers only Good to Go's panels share. The feature switches, the
    widget types and the whisper composer have files of their own beside this
    one: Options-Feature-Switches.lua, Options-Widgets.lua and
    Options-Message-Composer.lua. A feature's own helpers live beside its
    panels, in Options/<Feature>/Options-<Feature>-Utilities.lua.
]]
Kit.SetText({
	example = L["SAMPLE_EXAMPLE"],
	loading = L["LOADING_ITEM"],
	soundPreview = L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"],
	inCombat = L["CHAT_OPTIONS_IN_COMBAT"],
	reset = L["OPTIONS_RESET"],
})

-- The character's AceDB profile, the Consumable Macros panels' settings table, or nil before the database is open.
function ns.OptionsProfileSettings()
	return ns.db and ns.db.profile
end

--[[
    A label or hover text that names a spell, formatKey's %s, read from the
    client when it shows. AceConfigDialog reads a hidden option's name too, so a
    spell this client's data folder doesn't carry arrives here as nil, and
    C_Spell.GetSpellName errors on nil.
]]
function ns.OptionsSpellDescription(formatKey, spellID)
	return function()
		return string.format(L[formatKey], spellID and C_Spell.GetSpellName(spellID) or "")
	end
end

-- bodies is one body, a list of them (an Example showing several lines), or nil for none.
function ns.PrintedExampleLines(bodies)
	local lines = {}
	for index, body in ipairs(type(bodies) == "table" and bodies or { bodies }) do
		lines[index] = Kit.PrintedLine(ns.BuildPrintLine(body))
	end
	return lines
end

--------------------------------------------------------------------------------
-- Group Context Checkboxes
--------------------------------------------------------------------------------

--[[
    The one control for when a feature acts by group, same labels on every
    panel. A feature that tunes a context further (Buff Duty's Anywhere or In
    Instance) lays out its own row around this; the rest use
    ns.OptionsGroupContextRow.
]]
function ns.OptionsGroupContextToggle(context, order, width, getTable, onChange, hidden)
	local key = context:upper()
	return {
		type = "toggle",
		name = L["GROUP_CONTEXT_" .. key],
		desc = L["GROUP_CONTEXT_" .. key .. "_DESCRIPTION"],
		width = width,
		order = order,
		hidden = hidden,
		get = function()
			return ns.IsGroupContextOn(getTable(), context)
		end,
		set = function(_, value)
			getTable()[context] = value
			onChange()
		end,
	}
end

-- Wide enough for the longest label (Battleground) in every locale, with slack under the row.
local GROUP_CONTEXT_TOGGLE_WIDTH = 0.75

-- name and page arrive localized.
function ns.OptionsSwitchOffStatus(name, page)
	local title = Kit.Color("TITLE", name) .. ns.GetColor("HELP")
	return L["OPTIONS_FEATURE_OFF_STATUS"]:format(title, page)
end

-- The settings under the line stay editable while the feature is off, so they can be set up first.
function ns.AddFeatureOffLine(args, setting)
	local feature = ns.FindFeature(setting)
	local isOn = Kit.Get(feature.store, feature.setting)
	local function FeatureOn()
		return isOn() and true or false
	end
	args.featureOff = Kit.StatusLine(function()
		if not FeatureOn() then
			local name = L[feature.name]
			return ns.OptionsSwitchOffStatus(name, name)
		end
		return nil
	end, 0.1)
	args.featureOffSpace = Kit.Spacer(0.2, FeatureOn)
end

function ns.OptionsGroupContextRow(order, hidden, getTable, onChange)
	local toggles = {}
	for index, context in ipairs(ns.GROUP_CONTEXTS) do
		toggles[index] = ns.OptionsGroupContextToggle(context, index, GROUP_CONTEXT_TOGGLE_WIDTH, getTable, onChange)
	end
	return Kit.SubRow(order, hidden, toggles)
end

function ns.NoGroupContextTicked(showIn)
	for _, context in ipairs(ns.GROUP_CONTEXTS) do
		if ns.IsGroupContextOn(showIn, context) then
			return false
		end
	end
	return true
end

-- With no box ticked the gated feature never acts, so a red line says so.
function ns.OptionsGroupContextNone(text, order, getTable, hidden)
	return Kit.WarningLine(text, function()
		if hidden and hidden() then
			return false
		end
		return ns.NoGroupContextTicked(getTable())
	end, order)
end
