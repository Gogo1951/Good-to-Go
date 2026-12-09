local _, ns = ...

--[[
	Drawn on Menu-Kit's own menu (Style Guide → MENUS) but described with the game's menu calls (CreateButton,
	CreateCheckbox, ...), so the sections read the same. An action closes the menu unless its callback answers
	MenuResponse.Refresh; a checkbox or radio redraws in place unless it answers MenuResponse.CloseAll.
]]

local L = ns.L
local Kit = ns.MenuKit

--------------------------------------------------------------------------------
-- The Description
--------------------------------------------------------------------------------

local Element = {}
Element.__index = Element

local function NewElement(kind, label)
	return setmetatable({ kind = kind, label = label, children = {} }, Element)
end

function Element:Add(kind, label)
	local element = NewElement(kind, label)
	self.children[#self.children + 1] = element
	return element
end

function Element:CreateButton(label, onClick)
	local element = self:Add("button", label)
	element.onClick = onClick
	return element
end

function Element:CreateCheckbox(label, isOn, onToggle)
	local element = self:Add("checkbox", label)
	element.isOn, element.onClick = isOn, onToggle
	return element
end

function Element:CreateRadio(label, isOn, onPick)
	local element = self:Add("radio", label)
	element.isOn, element.onClick = isOn, onPick
	return element
end

function Element:CreateTitle(label)
	return self:Add("title", label)
end

function Element:CreateDivider()
	return self:Add("divider")
end

function Element:CreateSpacer()
	return self:Add("spacer")
end

-- The header row: left gold, right (the add-on's short name) gray, a spacer under it.
function Element:CreateHeader(left, right)
	local element = self:Add("header", left)
	element.right = right
	self:CreateSpacer()
	return element
end

-- A block of lines, wrapped to the menu, read each time the menu draws.
function Element:CreateText(text)
	local element = self:Add("text")
	element.text = text
	return element
end

-- Help a player needs to use the rows above it, gray and wrapped, read each time the menu draws.
function Element:CreateNote(text)
	local element = self:Add("note")
	element.text = text
	return element
end

function Element:SetEnabled(enabled)
	self.disabled = not enabled
end

function Element:SetValue(value)
	self.value = value
end

function Element:SetNote(note)
	self.note = note
end

-- A choice of a value: drawn on the right, where the row that opened it shows the value.
function Element:SetOnRight()
	self.onRight = true
end

function Element:SetLabel(label)
	self.labelFunction = label
end

-- A row that destroys something (Delete, Reset Macro Options, Reset All): red, among the actions under the line.
function Element:SetDestructive()
	self.isDestructive = true
end

-- A sub-menu that sets something (Rank, When, Macro Storage): its row reads as a setting's, white with its value light yellow.
function Element:SetSetting()
	self.isSetting = true
end

-- A sub-menu that turns something on (Grouped Spells): its row reads as the kit's switch, On or Off, read on each draw.
function Element:SetToggle(isOn)
	self.isToggle = isOn
end

local function Read(value)
	if type(value) == "function" then
		return value()
	end
	return value
end

--------------------------------------------------------------------------------
-- The Menu
--------------------------------------------------------------------------------

local state = { serial = 0 }
local menu

local function Run(element)
	local serial = state.serial
	local response = element.onClick and element.onClick()
	-- An action that opened the menu afresh (another spell's) leaves it open.
	if serial ~= state.serial then
		return
	end
	local isAction = element.kind == "button" and #element.children == 0
	if isAction then
		if response ~= MenuResponse.Refresh then
			menu:Hide()
		end
	elseif response == MenuResponse.CloseAll then
		menu:Hide()
	end
end

local function WithNote(label, note)
	if not note then
		return label
	end
	return label .. "  " .. note
end

-- A note as plain text, its own colors taken off, for the right column's gray.
local function Plain(note)
	return (note:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

local Entries

local function Entry(child)
	local kind, label = child.kind, Read(child.labelFunction) or child.label
	if kind == "header" then
		return { kind = "header", left = label, right = child.right }
	elseif kind == "spacer" then
		return { kind = "spacer" }
	elseif kind == "divider" then
		return { kind = "separator" }
	elseif kind == "title" then
		return Kit.Section(label)
	elseif kind == "text" then
		return { kind = "note", left = Read(child.text), leftColor = "TEXT" }
	elseif kind == "note" then
		local text = Read(child.text)
		return text and { kind = "note", left = text } or nil
	elseif kind == "checkbox" then
		local on = child.isOn() and true or false
		local value = on and child.value and Read(child.value)
		if value then
			--[[
				A switch whose right side says more than On (a use-item's place in the order): the value light
				yellow in On's place, as a setting's value reads.
			]]
			return { kind = "value", left = WithNote(label, Read(child.note)), leftColor = "TEXT", right = value }
		elseif child.value and not on then
			-- The same switch off: its name white and Off gray on the right, as the kit's switch reads
			return {
				kind = "value",
				left = WithNote(label, Read(child.note)),
				leftColor = "TEXT",
				right = L["MENU_OFF"],
			}
		end
		return { kind = "toggle", left = WithNote(label, Read(child.note)), on = on }
	elseif kind == "radio" then
		local note, selected = Read(child.note), child.isOn() and true or false
		if child.onRight then
			return { kind = "choice", right = label, selected = selected }
		elseif note then
			--[[
				A choice with a note (a rank's level, the rank Max Rank casts) is the kit's choice row: the check
				on the left with every row keeping its room, the pick light yellow and the rest white, and the
				note gray in the right column.
			]]
			return { kind = "choice", left = label, right = Plain(note), rightColor = "MUTED", selected = selected }
		end
		return { kind = "choice", left = label, selected = selected }
	elseif #child.children > 0 then
		local entry
		if child.isToggle then
			entry = { kind = "toggle", left = label, on = child.isToggle() and true or false }
		elseif child.isSetting then
			entry = { kind = "value", left = label, right = Read(child.value) }
		else
			entry = { kind = "action", left = label, leftColor = "TITLE", right = Read(child.value) }
		end
		entry.submenu = child.label
		entry.flyout = function()
			return Entries(child)
		end
		return entry
	end
	return {
		kind = "action",
		left = label,
		leftColor = child.isDestructive and "OFF" or nil,
		right = Read(child.value),
	}
end

function Entries(element)
	local entries = {}
	for _, child in ipairs(element.children) do
		local entry = Entry(child)
		if entry then
			if child.disabled then
				-- Gray on both sides, the label's own colors (a rank's) taken off
				entry.disabled = true
				if type(entry.left) == "string" then
					entry.left = Plain(entry.left)
				end
				if type(entry.right) == "string" then
					entry.right = Plain(entry.right)
				end
			elseif
				not entry.submenu and (child.kind == "checkbox" or child.kind == "radio" or child.kind == "button")
			then
				entry.onClick = function()
					Run(child)
				end
			end
			entries[#entries + 1] = entry
		end
	end
	return entries
end

-- Each gear's own generator, by gear, read whenever the menu opens off that gear.
local gears = {}

-- Built afresh on each draw, so every row reads the spell as it stands.
local function Build()
	local owner, generator = state.owner, state.generator
	local anchor = menu.state.anchor
	if gears[anchor] then
		owner, generator = anchor, gears[anchor]
	end
	if not generator then
		return {}
	end
	local root = NewElement("root")
	generator(owner, root)
	return Entries(root)
end

menu = Kit.CreateMenu({ name = "GoodToGoSpellMenu", build = Build, publish = false })

--[[
	A gear's menu on these panels, drawn by generator(gear, root). Returns the kit menu, for the gear's
	menu:Show(gear, "hover") and menu:HandleClick(gear, button), as every Gogo button opens.
]]
function ns.MacroMenuGear(gear, generator)
	gears[gear] = generator
	return menu
end

--[[
	The owner keeps the menu open while the cursor is on it. A right-click menu opens at the cursor, as the game
	opens its own; with beside, it opens off owner's corner, as the kit's own menus open off a button.
]]
function ns.OpenMacroMenuPanels(owner, generator, beside)
	menu:Hide()
	state.serial = state.serial + 1
	state.owner, state.generator = owner, generator
	menu:Show(owner, beside and "click" or "cursor")
	PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)
end

function ns.CloseMacroMenuPanels()
	menu:Hide()
end

function ns.IsMacroMenuPanelsShown()
	return menu:IsShown()
end
