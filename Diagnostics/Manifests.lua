local _, ns = ...

--------------------------------------------------------------------------------
-- Manifests
--------------------------------------------------------------------------------

--[[
    The manifest tables the framework reads. Each feature's
    Diagnostics/Manifests-<Feature>.lua appends its own rows, so every report
    covers the whole add-on and a feature's rows sit beside the probes that
    describe it:

      ns.DIAGNOSTIC_API_CHECKS     { label, check } per API the add-on calls or guards
      ns.DIAGNOSTIC_SPELLS         the spells the context probes report on
      ns.DIAGNOSTIC_NAME_LOOKUPS   every game record a player sees named by ID
      ns.DIAGNOSTIC_DATA_SOURCES   one Validate Data report per data file

    Two features shipping tables in one data file (Game-IDs) each name it with
    the same label, and their rows become one report: the later row's sources
    join the earlier one's.
]]
ns.DIAGNOSTIC_API_CHECKS = {}
ns.DIAGNOSTIC_SPELLS = {}
ns.DIAGNOSTIC_NAME_LOOKUPS = {}
ns.DIAGNOSTIC_DATA_SOURCES = {}

-- An API check already added under the same label is skipped, so a function two features call prints once.
local function IsRepeatedApiCheck(target, row)
	if type(row) ~= "table" or type(row[1]) ~= "string" or type(row[2]) ~= "function" then
		return false
	end
	for _, existing in ipairs(target) do
		if type(existing) == "table" and existing[1] == row[1] and type(existing[2]) == "function" then
			return true
		end
	end
	return false
end

function ns.AppendDiagnosticRows(target, rows)
	for _, row in ipairs(rows) do
		local merged = IsRepeatedApiCheck(target, row)
		if not merged and type(row) == "table" and row.label and row.sources then
			for _, existing in ipairs(target) do
				if existing.label == row.label and existing.sources then
					for _, source in ipairs(row.sources) do
						existing.sources[#existing.sources + 1] = source
					end
					merged = true
					break
				end
			end
		end
		if not merged then
			target[#target + 1] = row
		end
	end
end

--------------------------------------------------------------------------------
-- Options Tables
--------------------------------------------------------------------------------

local AceConfigRegistry = LibStub("AceConfigRegistry-3.0")
local GetClientHeader = ns.GetDiagnosticClientHeader

-- The uiName AceConfig wants when asked for a table: any "Name-1.0" shape.
local VALIDATION_UI_NAME = "GoodToGoDiagnostics-1.0"

--[[
    Builds every options panel in ns.OPTIONS_REGISTRY as the Settings window
    would and runs AceConfigRegistry:ValidateOptionsTable over it, so a select
    with no values, or any other bad member, shows here instead of stopping
    the panel from opening. Validation runs directly, not through the getter's
    once-per-session cache, so a rerun checks the table as it is now. A panel
    this flavor never registers (Rank Watch on MoP Classic) is skipped.
]]
function ns:RunOptionsValidation()
	local lines = { GetClientHeader(), "" }
	local appNames = {}
	for _, appName in pairs(ns.OPTIONS_REGISTRY) do
		appNames[#appNames + 1] = appName
	end
	table.sort(appNames)

	local failures = 0
	for _, appName in ipairs(appNames) do
		local getter = AceConfigRegistry:GetOptionsTable(appName)
		if not getter then
			lines[#lines + 1] = string.format("[SKIP] %s (not registered on this client)", appName)
		else
			local ok, problem = pcall(function()
				local options = getter("dialog", VALIDATION_UI_NAME)
				AceConfigRegistry:ValidateOptionsTable(options, appName)
			end)
			if ok then
				lines[#lines + 1] = "[PASS] " .. appName
			else
				failures = failures + 1
				problem = string.gsub(tostring(problem), "^.-ValidateOptionsTable%(%): ", "")
				lines[#lines + 1] = string.format("[FAIL] %s: %s", appName, problem)
			end
		end
	end

	lines[#lines + 1] = ""
	if failures == 0 then
		lines[#lines + 1] = "Every registered options panel validates on this client."
	else
		lines[#lines + 1] = string.format("%d options panel(s) failed to validate.", failures)
	end
	return table.concat(lines, "\n")
end
