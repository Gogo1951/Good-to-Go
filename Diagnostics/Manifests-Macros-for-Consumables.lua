local _, ns = ...

local GetClientHeader = ns.GetDiagnosticClientHeader
local CountKeys = ns.CountDiagnosticKeys

--------------------------------------------------------------------------------
-- API Endpoints
--------------------------------------------------------------------------------

--[[
    Existence and shape checks only: read-only, no side effects, no protected
    calls. One row per WoW API the add-on depends on, scanned from across
    Features/ and Options/. Every API the code guards for existence (e.g.
    C_Bank.FetchPurchasedBankTabIDs) or reaches through a modern->legacy fallback gets a
    row of its own — modern and legacy listed separately — so the manifest stays
    one-to-one with the code's guards and the report shows exactly what each
    client provides.
]]
ns.AppendDiagnosticRows(ns.DIAGNOSTIC_API_CHECKS, {
	-- { label, testFunction }
	{
		"C_AddOns.GetAddOnMetadata",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnMetadata) == "function"
		end,
	},
	{
		"C_AddOns.GetAddOnInfo",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetAddOnInfo) == "function"
		end,
	},
	{
		"C_AddOns.GetNumAddOns",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.GetNumAddOns) == "function"
		end,
	},
	--[[
	    The replaced add-ons are turned off (Features/Replaced-Addons.lua), and
	    Handover-Kit takes Connoisseur & Restocker over (Features/Core.lua): its disable and its reload popup.
	]]
	{
		"C_AddOns.DisableAddOn",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.DisableAddOn) == "function"
		end,
	},
	{
		"DisableAddOn (legacy)",
		function()
			return type(_G.DisableAddOn) == "function"
		end,
	},
	{
		"C_AddOns.IsAddOnLoaded",
		function()
			return type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
		end,
	},
	{
		"IsAddOnLoaded (legacy)",
		function()
			return type(_G.IsAddOnLoaded) == "function"
		end,
	},
	{
		"StaticPopup_Show",
		function()
			return type(StaticPopup_Show) == "function"
		end,
	},
	{
		"ReloadUI",
		function()
			return type(ReloadUI) == "function"
		end,
	},
	-- The mini-map menu closes once the cursor leaves it, read this way so a controller's virtual cursor counts (Features/Menu-Kit.lua).
	{
		"GetCursorPosition",
		function()
			return type(GetCursorPosition) == "function"
		end,
	},
	-- Options item lists and the Staples window ask this before naming an item (Features/Item-Info.lua).
	{
		"C_Item.IsItemDataCachedByID",
		function()
			return type(C_Item) == "table" and type(C_Item.IsItemDataCachedByID) == "function"
		end,
	},
	-- Decides Season of Discovery's data folder (Data/Flavor.lua), which is only ever asked on Classic Era.
	{
		"C_Seasons.GetActiveSeason (Classic Era only)",
		function()
			return type(C_Seasons) == "table" and type(C_Seasons.GetActiveSeason) == "function"
		end,
	},
	--[[
	    C_Container is the container surface on all three target clients, so both
	    readers are probed there and nowhere else. Neither carries a legacy
	    fallback nor may be given one, so there is no legacy row to pair with
	    either.
	]]
	{
		"C_Container.GetContainerNumSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumSlots) == "function"
		end,
	},
	{
		"C_Container.GetContainerItemInfo",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemInfo) == "function"
		end,
	},
	-- The Fishing Lure macro finds gloves carrying a Fishing enchant by each bag slot's link (Macros/Fishing-Lure.lua).
	{
		"C_Container.GetContainerItemLink",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerItemLink) == "function"
		end,
	},
	--[[
	    Every spell name the macros cast and the panels show, on every client:
	    without it no /cast line can be written.
	]]
	{
		"C_Spell.GetSpellName",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellName) == "function"
		end,
	},
	-- The Forsaken Cannibalize line reads the spell's cooldown (Tools-Forsaken.lua).
	{
		"C_Spell.GetSpellCooldown",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellCooldown) == "function"
		end,
	},
	{
		"C_Map.GetBestMapForUnit",
		function()
			return type(C_Map) == "table" and type(C_Map.GetBestMapForUnit) == "function"
		end,
	},
	--[[
	    The route ns.OpenOptionsPanel docks the panel with
	    (Options/Options-Kit.lua). A client that does not provide it falls through
	    to AceConfigDialog, which opens a standalone floating window instead of
	    docking -- so a report where this row FAILs is the one that explains a
	    panel the player says opened in the wrong place.
	]]
	{
		"Settings.OpenToCategory",
		function()
			return type(Settings) == "table" and type(Settings.OpenToCategory) == "function"
		end,
	},
	{
		"IsInInstance",
		function()
			return type(IsInInstance) == "function"
		end,
	},
	--[[
	    Load-bearing for the Restocker's entering-town reminder:
	    C_Map.GetAreaInfo names the listed cities and towns, the zone texts say
	    where the player stands, IsResting is the fallback where a client has
	    no town list, UnitOnTaxi is what keeps a flight path over a town from
	    counting as arriving in one, and PlaySoundFile plays the optional alert.
	]]
	{
		"C_Map.GetAreaInfo",
		function()
			return type(C_Map) == "table" and type(C_Map.GetAreaInfo) == "function"
		end,
	},
	{
		"GetZoneText",
		function()
			return type(GetZoneText) == "function"
		end,
	},
	{
		"GetSubZoneText",
		function()
			return type(GetSubZoneText) == "function"
		end,
	},
	{
		"GetMinimapZoneText",
		function()
			return type(GetMinimapZoneText) == "function"
		end,
	},
	{
		"IsResting",
		function()
			return type(IsResting) == "function"
		end,
	},
	{
		"UnitOnTaxi",
		function()
			return type(UnitOnTaxi) == "function"
		end,
	},
	{
		"PlaySoundFile",
		function()
			return type(PlaySoundFile) == "function"
		end,
	},
	{
		"C_Item.GetItemCount",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemCount) == "function"
		end,
	},
	{
		"C_Item.GetItemInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemQualityColor",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemQualityColor) == "function"
		end,
	},
	-- Validate Data: item existence, and the instant fields every item row carries.
	{
		"C_Item.DoesItemExistByID",
		function()
			return type(C_Item) == "table" and type(C_Item.DoesItemExistByID) == "function"
		end,
	},
	{
		"C_Item.GetItemInfoInstant",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemInfoInstant) == "function"
		end,
	},
	--[[
	    Called by Kit.WarmItems (Options/Options-Kit.lua) and ns.WarmItemCache
	    (Features/Item-Info.lua): without it an options item list or the
	    Staples window can only show ids the client already cached, so the
	    rows sit on their loading text until something else pulls the data.
	]]
	{
		"C_Item.RequestLoadItemDataByID",
		function()
			return type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function"
		end,
	},
	-- Validate Data's other item columns.
	{
		"C_Item.GetItemSpell",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSpell) == "function"
		end,
	},
	{
		"C_Item.GetDetailedItemLevelInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetDetailedItemLevelInfo) == "function"
		end,
	},
	-- Validate Data's stat read goes through ns.GetItemStats, which takes whichever of the pair this client ships.
	{
		"C_Item.GetItemStats",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemStats) == "function"
		end,
	},
	{
		"GetItemStats (legacy)",
		function()
			return type(GetItemStats) == "function"
		end,
	},
	{
		"C_Item.GetItemClassInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemClassInfo) == "function"
		end,
	},
	{
		"C_Item.GetItemSubClassInfo",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemSubClassInfo) == "function"
		end,
	},
	{
		"GetMacroIndexByName",
		function()
			return type(GetMacroIndexByName) == "function"
		end,
	},
	{
		"CreateMacro",
		function()
			return type(CreateMacro) == "function"
		end,
	},
	{
		"EditMacro",
		function()
			return type(EditMacro) == "function"
		end,
	},
	{
		"DeleteMacro",
		function()
			return type(DeleteMacro) == "function"
		end,
	},
	{
		"GetMacroBody",
		function()
			return type(GetMacroBody) == "function"
		end,
	},
	{
		"GetNumMacros",
		function()
			return type(GetNumMacros) == "function"
		end,
	},
	-- The Macros panel's Open Macros Window button calls it unguarded.
	{
		"MacroFrame_LoadUI",
		function()
			return type(MacroFrame_LoadUI) == "function"
		end,
	},
	--[[
	    The shims in Utilities that Forever needs: each client should PASS
	    exactly one side of every pair -- the namespaced reader on Forever, the
	    legacy global on Era and TBC.
	]]
	{
		"C_PetInfo.GetPetFoodTypes",
		function()
			return type(C_PetInfo) == "table" and type(C_PetInfo.GetPetFoodTypes) == "function"
		end,
	},
	{
		"GetPetFoodTypes (legacy)",
		function()
			return type(GetPetFoodTypes) == "function"
		end,
	},
	{
		"C_SkillInfo.GetNumSkillLines",
		function()
			return type(C_SkillInfo) == "table" and type(C_SkillInfo.GetNumSkillLines) == "function"
		end,
	},
	{
		"C_SkillInfo.GetSkillLineInfo",
		function()
			return type(C_SkillInfo) == "table" and type(C_SkillInfo.GetSkillLineInfo) == "function"
		end,
	},
	-- Forever reads a profession's rank by ID (Scanner-Character.lua); where this FAILs, the skill list is read by name.
	{
		"C_SkillInfo.GetSkillLineInfoByID",
		function()
			return type(C_SkillInfo) == "table" and type(C_SkillInfo.GetSkillLineInfoByID) == "function"
		end,
	},
	{
		"GetNumSkillLines (legacy)",
		function()
			return type(GetNumSkillLines) == "function"
		end,
	},
	{
		"GetSkillLineInfo (legacy)",
		function()
			return type(GetSkillLineInfo) == "function"
		end,
	},
	-- A collapsed profession header is opened to read its rank, then closed again (ns.ExpandSkillHeader); with neither route, a collapsed header's ranks go unread.
	{
		"C_SkillInfo.ExpandSkillHeader and CollapseSkillHeader, or the globals",
		function()
			local modern = type(C_SkillInfo) == "table"
				and type(C_SkillInfo.ExpandSkillHeader) == "function"
				and type(C_SkillInfo.CollapseSkillHeader) == "function"
			return modern or (type(ExpandSkillHeader) == "function" and type(CollapseSkillHeader) == "function")
		end,
	},
	-- The First Aid labels name their skill line through this on every client, and Era and TBC find a rank by it.
	{
		"C_TradeSkillUI.GetTradeSkillDisplayName",
		function()
			return type(C_TradeSkillUI) == "table" and type(C_TradeSkillUI.GetTradeSkillDisplayName) == "function"
		end,
	},
	{
		"C_QuestLog.GetNumQuestLogEntries",
		function()
			return type(C_QuestLog) == "table" and type(C_QuestLog.GetNumQuestLogEntries) == "function"
		end,
	},
	{
		"C_QuestLog.GetInfo",
		function()
			return type(C_QuestLog) == "table" and type(C_QuestLog.GetInfo) == "function"
		end,
	},
	{
		"GetNumQuestLogEntries (legacy)",
		function()
			return type(GetNumQuestLogEntries) == "function"
		end,
	},
	{
		"GetQuestLogTitle (legacy)",
		function()
			return type(GetQuestLogTitle) == "function"
		end,
	},
	{
		"C_MerchantFrame.GetItemInfo",
		function()
			return type(C_MerchantFrame) == "table" and type(C_MerchantFrame.GetItemInfo) == "function"
		end,
	},
	{
		"GetMerchantItemInfo (legacy)",
		function()
			return type(GetMerchantItemInfo) == "function"
		end,
	},
	--[[
	    The level cap behind the Leveling and Max Level modes (ns.GetMaxPlayerLevel
	    in Utilities), the smaller of these two, which all three clients ship.
	    Consumable Macros Context prints what each one answers.
	]]
	{
		"GetMaxPlayerLevel",
		function()
			return type(GetMaxPlayerLevel) == "function"
		end,
	},
	{
		"GetMaxLevelForPlayerExpansion",
		function()
			return type(GetMaxLevelForPlayerExpansion) == "function"
		end,
	},
	-- Forever's bank is its purchased tabs; Era and TBC read BANK_CONTAINER and the bank bags instead.
	{
		"C_Bank.FetchPurchasedBankTabIDs",
		function()
			return type(C_Bank) == "table" and type(C_Bank.FetchPurchasedBankTabIDs) == "function"
		end,
	},
	{
		"BANK_CONTAINER (legacy)",
		function()
			return type(BANK_CONTAINER) == "number"
		end,
	},
	{
		"C_UnitAuras.GetBuffDataByIndex",
		function()
			return type(C_UnitAuras) == "table" and type(C_UnitAuras.GetBuffDataByIndex) == "function"
		end,
	},
	{
		"C_Secrets.ShouldAurasBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldAurasBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.CanCompareUnitTokens",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.CanCompareUnitTokens) == "function"
		end,
	},
	{
		"C_Secrets.ShouldCooldownsBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldCooldownsBeSecret) == "function"
		end,
	},
	-- Behind ns.IsSecretValue, which answers false where it FAILs (Era and TBC).
	{
		"issecretvalue",
		function()
			return type(issecretvalue) == "function"
		end,
	},
	--[[
	    Behind ns.GetPlayerFullName, which a character is saved and shown under.
	    RegionalUniqueNamesEnabled is Forever's alone: where it FAILs (Era and
	    TBC) a character has the one name and UnitNameUnmodified is never asked.
	    A FAIL on Forever means characters are keyed by first name only again.
	]]
	{
		"RegionalUniqueNamesEnabled",
		function()
			return type(RegionalUniqueNamesEnabled) == "function"
		end,
	},
	{
		"UnitNameUnmodified",
		function()
			return type(UnitNameUnmodified) == "function"
		end,
	},
	--[[
	    The Readiness Report's surface. Every one of these is reached only when
	    its own switch is on, and nothing isolates a probe, so a missing one
	    stops the whole report -- and does it silently, since a client with
	    scriptErrors off swallows the error. A FAIL here is the fastest
	    explanation for "I turned that on and the report went quiet". The
	    exceptions are GetNumTalentTabs and UnitCharacterPoints, which the
	    probes reach through ns accessors that answer nil where the client lacks
	    them: they FAIL on Forever as expected, and their lines never show there.
	]]
	{
		"GetWeaponEnchantInfo",
		function()
			return type(GetWeaponEnchantInfo) == "function"
		end,
	},
	{
		"GetInventoryItemDurability",
		function()
			return type(GetInventoryItemDurability) == "function"
		end,
	},
	{
		"GetInventoryItemLink",
		function()
			return type(GetInventoryItemLink) == "function"
		end,
	},
	{
		"GetNumTalentTabs",
		function()
			return type(GetNumTalentTabs) == "function"
		end,
	},
	{
		"C_SpecializationInfo.GetSpecializationInfo",
		function()
			return type(C_SpecializationInfo) == "table"
				and type(C_SpecializationInfo.GetSpecializationInfo) == "function"
		end,
	},
	-- Asked only from Mists on, for the one specialization the Spec line names.
	{
		"C_SpecializationInfo.GetSpecialization",
		function()
			return type(C_SpecializationInfo) == "table" and type(C_SpecializationInfo.GetSpecialization) == "function"
		end,
	},
	{
		"UnitCharacterPoints",
		function()
			return type(UnitCharacterPoints) == "function"
		end,
	},
	{
		"UnitIsPVP",
		function()
			return type(UnitIsPVP) == "function"
		end,
	},
	{
		"C_Container.GetItemCooldown",
		function()
			return type(C_Container) == "table" and type(C_Container.GetItemCooldown) == "function"
		end,
	},
	-- Validate Data reads spells through these.
	{
		"C_Spell.RequestLoadSpellData",
		function()
			return type(C_Spell) == "table" and type(C_Spell.RequestLoadSpellData) == "function"
		end,
	},
	{
		"C_Spell.GetSpellDescription",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellDescription) == "function"
		end,
	},
	{
		"C_Spell.IsSpellDataCached",
		function()
			return type(C_Spell) == "table" and type(C_Spell.IsSpellDataCached) == "function"
		end,
	},
	-- ns.GetTooltipLines: C_TooltipInfo on Forever, a scan tooltip on Era and TBC (probed via GameTooltip; Forever passes both).
	{
		"C_TooltipInfo.GetItemByID",
		function()
			return type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetItemByID) == "function"
		end,
	},
	{
		"C_TooltipInfo.GetSpellByID",
		function()
			return type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetSpellByID) == "function"
		end,
	},
	{
		"Hidden scan tooltip (legacy)",
		function()
			return type(CreateFrame) == "function"
				and type(GameTooltip) == "table"
				and type(GameTooltip.SetHyperlink) == "function"
				and type(GameTooltip.NumLines) == "function"
		end,
	},
	{
		"C_SpellBook.IsSpellInSpellBook",
		function()
			return type(C_SpellBook) == "table" and type(C_SpellBook.IsSpellInSpellBook) == "function"
		end,
	},
	{
		"C_SpellBook.IsSpellKnown",
		function()
			return type(C_SpellBook) == "table" and type(C_SpellBook.IsSpellKnown) == "function"
		end,
	},
	{
		"SecureCmdOptionParse",
		function()
			return type(SecureCmdOptionParse) == "function"
		end,
	},
	{
		"C_Timer.After",
		function()
			return type(C_Timer) == "table" and type(C_Timer.After) == "function"
		end,
	},
	{
		"C_EventUtils.IsEventValid",
		function()
			return type(C_EventUtils) == "table" and type(C_EventUtils.IsEventValid) == "function"
		end,
	},
	-- Restocker's load-bearing surface (merchant buying and bank restocking).
	{
		"GetMerchantNumItems",
		function()
			return type(GetMerchantNumItems) == "function"
		end,
	},
	{
		"GetMerchantItemLink",
		function()
			return type(GetMerchantItemLink) == "function"
		end,
	},
	{
		"GetMerchantItemID",
		function()
			return type(GetMerchantItemID) == "function"
		end,
	},
	{
		"BuyMerchantItem",
		function()
			return type(BuyMerchantItem) == "function"
		end,
	},
	{
		"UnitReaction",
		function()
			return type(UnitReaction) == "function"
		end,
	},
	{
		"GetNetStats",
		function()
			return type(GetNetStats) == "function"
		end,
	},
	{
		"C_Container.GetContainerNumFreeSlots",
		function()
			return type(C_Container) == "table" and type(C_Container.GetContainerNumFreeSlots) == "function"
		end,
	},
	{
		"C_Container.PickupContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.PickupContainerItem) == "function"
		end,
	},
	{
		"C_Container.SplitContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.SplitContainerItem) == "function"
		end,
	},
	{
		"C_Container.UseContainerItem",
		function()
			return type(C_Container) == "table" and type(C_Container.UseContainerItem) == "function"
		end,
	},
	{
		"GetCursorInfo",
		function()
			return type(GetCursorInfo) == "function"
		end,
	},
	{
		"CursorHasItem",
		function()
			return type(CursorHasItem) == "function"
		end,
	},
	{
		"ClearCursor",
		function()
			return type(ClearCursor) == "function"
		end,
	},
	-- The Gold Reserve's floor is checked against this before every merchant purchase.
	{
		"GetMoney",
		function()
			return type(GetMoney) == "function"
		end,
	},
	-- The Restocker sorts bag slots by the family of what each holds (Restocker-Bags.lua).
	{
		"C_Item.GetItemFamily",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemFamily) == "function"
		end,
	},
	-- The mini-map icon, the options item rows and the Restock List's footer draw item icons through this.
	{
		"C_Item.GetItemIconByID",
		function()
			return type(C_Item) == "table" and type(C_Item.GetItemIconByID) == "function"
		end,
	},
	-- The Poisons macro's /run GtGReplace() confirms only the replace-enchant pop-up, found through this (Runtime.lua).
	{
		"StaticPopup_Visible",
		function()
			return type(StaticPopup_Visible) == "function"
		end,
	},
	-- The rank text a Warlock's Healthstone /cast line carries (Smart-Spell.lua).
	{
		"C_Spell.GetSpellSubtext",
		function()
			return type(C_Spell) == "table" and type(C_Spell.GetSpellSubtext) == "function"
		end,
	},
	--[[
	    The Forsaken Cannibalize line (Tools-Forsaken.lua): the target's creature
	    type, and the two C_Secrets questions asked before the type and the
	    cooldown are read. Where these FAIL, the line never shows.
	]]
	{
		"UnitCreatureType",
		function()
			return type(UnitCreatureType) == "function"
		end,
	},
	{
		"C_Secrets.ShouldUnitIdentityBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldUnitIdentityBeSecret) == "function"
		end,
	},
	{
		"C_Secrets.ShouldSpellCooldownBeSecret",
		function()
			return type(C_Secrets) == "table" and type(C_Secrets.ShouldSpellCooldownBeSecret) == "function"
		end,
	},
	-- The Class & Race panel's Night Elf header names the race through this.
	{
		"C_CreatureInfo.GetRaceInfo",
		function()
			return type(C_CreatureInfo) == "table" and type(C_CreatureInfo.GetRaceInfo) == "function"
		end,
	},
	--[[
	    The Inventory Report's way into item tooltips (Inventory-Report-Tooltip.lua):
	    Forever hands every item tooltip to a TooltipDataProcessor post-call,
	    and Era and TBC fire OnTooltipSetItem instead. Each client should PASS
	    one side; where both FAIL the tooltip block never shows.
	]]
	{
		"TooltipDataProcessor.AddTooltipPostCall",
		function()
			return type(TooltipDataProcessor) == "table" and type(TooltipDataProcessor.AddTooltipPostCall) == "function"
		end,
	},
	{
		"GameTooltip OnTooltipSetItem (legacy)",
		function()
			return type(GameTooltip) == "table"
				and type(GameTooltip.HasScript) == "function"
				and GameTooltip:HasScript("OnTooltipSetItem") == true
		end,
	},
	--[[
	    The same two ways into spell tooltips (ns.AddSpellTooltipPostCall in
	    Features/Utilities.lua): the post-call above where the client has it,
	    else OnTooltipSetSpell. Where both FAIL, no spell tooltip line shows.
	]]
	{
		"GameTooltip OnTooltipSetSpell (legacy)",
		function()
			return type(GameTooltip) == "table"
				and type(GameTooltip.HasScript) == "function"
				and GameTooltip:HasScript("OnTooltipSetSpell") == true
		end,
	},
	-- The standing labels in the Restock List's reputation column (ns.GetStandingLabel).
	{
		"GetText",
		function()
			return type(GetText) == "function"
		end,
	},
	-- The Taint Log box's read and its two buttons.
	{
		"GetCVar",
		function()
			return type(GetCVar) == "function"
		end,
	},
	{
		"SetCVar",
		function()
			return type(SetCVar) == "function"
		end,
	},
})

--------------------------------------------------------------------------------
-- Consumable Macros Context
--------------------------------------------------------------------------------

--[[
    The spells the add-on gates on, for Consumable Macros Context's spell knowledge
    lines. A spell this client's data folder doesn't carry has a nil id and
    gets no line.
]]
ns.AppendDiagnosticRows(ns.DIAGNOSTIC_SPELLS, {
	-- { spellID, label }
	{ ns.MISSING_SPELL_MESSAGE_IDS.noConjureFood, "Conjure Food (Rank 1)" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noConjureWater, "Conjure Water (Rank 1)" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noConjureManaGem, "Conjure Mana Agate" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noRitualOfRefreshment, "Ritual of Refreshment" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noCreateHealthstone, "Create Healthstone (Minor)" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noCreateSoulstone, "Create Soulstone (Minor)" },
	{ ns.MISSING_SPELL_MESSAGE_IDS.noRitualOfSouls, "Ritual of Souls" },
	{ ns.CALL_PET_SPELL_ID, "Call Pet" },
	{ ns.FEED_PET_SPELL_ID, "Feed Pet" },
	{ ns.MEND_PET_SPELL_ID, "Mend Pet" },
	{ ns.REVIVE_PET_SPELL_ID, "Revive Pet" },
	{ ns.DISMISS_PET_SPELL_ID, "Dismiss Pet" },
	{ ns.SHADOWMELD_SPELL_ID, "Shadowmeld" },
	{ ns.CANNIBALIZE_SPELL_ID, "Cannibalize" },
	{ ns.RAPID_REGENERATION_SPELL_ID, "Rapid Regeneration" },
	{ ns.POISONS_SPELL_ID, "Poisons" },
	{ ns.STEALTH_SPELL_ID, "Stealth" },
	{ ns.DRUID_BEAR_FORM_SPELL_ID, "Bear Form" },
	{ ns.DRUID_DIRE_BEAR_FORM_SPELL_ID, "Dire Bear Form" },
	{ ns.DRUID_CAT_FORM_SPELL_ID, "Cat Form" },
	{ ns.GOBLIN_ENGINEER_SPELL_ID, "Goblin Engineer" },
})

-- Read-only, like the API checks: every reason a macro can sit still, with its current value.

local function OnOff(value)
	return value and "on" or "off"
end

local function YesNo(value)
	return value and "yes" or "no"
end

local function EnabledKeys(set)
	local keys = {}
	for key, value in pairs(set or {}) do
		if value then
			keys[#keys + 1] = tostring(key)
		end
	end
	table.sort(keys)
	return #keys > 0 and table.concat(keys, ", ") or "(none)"
end

local function ItemText(itemID)
	if not itemID then
		return "(none)"
	end
	local name = C_Item.GetItemInfo(itemID)
	return string.format("%d (%s)", itemID, name or "name not loaded")
end

-- An aura expiration as the buff snapshot keeps it: nil absent, 0 no duration.
local function ExpirationText(expiration)
	if expiration == nil then
		return "off"
	end
	if expiration == 0 then
		return "on, no duration"
	end
	return string.format("on, %.0f s left", expiration - GetTime())
end

-- Forever hides the target's identity mid-fight, and testing it then errors (ns.IsUnitIdentitySecret).
local function FriendlyTargetText()
	if ns.IsUnitIdentitySecret("target") then
		return "restricted right now"
	end
	return YesNo(ns.HasFriendlyPlayerTarget())
end

local function AppendCharacter(lines)
	local _, classToken = UnitClass("player")
	local _, raceToken = UnitRace("player")
	local _, instanceType = IsInInstance()
	lines[#lines + 1] = "-- Character --"
	lines[#lines + 1] = string.format(
		"Saved variables loaded: %s // Profile: %s",
		YesNo(ns.db),
		tostring(ns.db and ns.db:GetCurrentProfile())
	)
	lines[#lines + 1] = string.format(
		"Class: %s // Race: %s // Level: %s // Cached level: %s",
		tostring(classToken),
		tostring(raceToken),
		tostring(UnitLevel("player")),
		tostring(ns.cachedPlayerLevel)
	)

	-- The cap the Leveling and Max Level modes compare against, and what each reader answers.
	lines[#lines + 1] = string.format(
		"Max level: %s // GetMaxPlayerLevel: %s // GetMaxLevelForPlayerExpansion: %s",
		tostring(ns.GetMaxPlayerLevel()),
		tostring(GetMaxPlayerLevel and GetMaxPlayerLevel()),
		tostring(GetMaxLevelForPlayerExpansion and GetMaxLevelForPlayerExpansion())
	)

	-- The flags every class and race gate reads, set once at login (Scanner-Character.lua).
	lines[#lines + 1] = string.format(
		"Read as: Hunter %s, Druid %s, Mage %s, Warlock %s, Rogue %s, Night Elf %s, Forsaken %s, Troll %s",
		YesNo(ns.isHunter),
		YesNo(ns.isDruid),
		YesNo(ns.isMage),
		YesNo(ns.isWarlock),
		YesNo(ns.isRogue),
		YesNo(ns.isNightElf),
		YesNo(ns.isForsaken),
		YesNo(ns.isTroll)
	)
	-- Until the login setup runs, every flag above reads "no" and no macro knows its spells.
	lines[#lines + 1] = string.format("Character setup run: %s", YesNo(ns.spellCache ~= nil))

	-- Every When to Use's checkboxes read the group context (ns.IsUseWhenActive).
	lines[#lines + 1] = string.format(
		"In group: %s // In raid: %s // Group context: %s",
		YesNo(IsInGroup()),
		YesNo(IsInRaid()),
		ns.GetGroupContext()
	)

	-- Zone-locked and arena-only items read the cached map and the instance type.
	lines[#lines + 1] = string.format(
		"Map: %s // Cached map: %s // Instance: %s // Resting: %s",
		tostring(C_Map.GetBestMapForUnit("player")),
		tostring(ns.cachedMapID),
		tostring(instanceType),
		YesNo(IsResting())
	)

	-- A friendly player target drops the scrolls and downranks the conjures to their level.
	lines[#lines + 1] = string.format(
		"Dead: %s // Ghost: %s // Target: %s // Friendly player target: %s",
		YesNo(UnitIsDead("player")),
		YesNo(UnitIsGhost("player")),
		YesNo(UnitExists("target")),
		FriendlyTargetText()
	)

	--[[
	    The profession ranks the scanner's usability gates read (0 = unlearned).
	    Where they are read from the skill list by name, the read opens a
	    collapsed header and closes it again, unless the client can't, and
	    puts that off while the Skills tab is open.
	]]
	local byID = C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID
	local readBy = "by ID"
	if not byID then
		local collapsed = false
		for index = 1, ns.GetNumSkillLines() or 0 do
			local _, isHeader, isExpanded = ns.GetSkillLineInfo(index)
			if isHeader and not isExpanded then
				collapsed = true
				break
			end
		end
		readBy = string.format(
			"from the skill list by name, a header collapsed: %s, headers can open: %s, Skills tab open: %s",
			YesNo(collapsed),
			YesNo(ns.ExpandSkillHeader and ns.CollapseSkillHeader),
			YesNo(_G.SkillFrame and _G.SkillFrame:IsShown())
		)
	end
	lines[#lines + 1] = string.format(
		"Skills: First Aid %s // Alchemy %s // Engineering %s // Fishing %s // read %s",
		tostring(ns.currentFirstAidSkill),
		tostring(ns.currentAlchemySkill),
		tostring(ns.currentEngineeringSkill),
		tostring(ns.currentFishingSkill),
		readBy
	)
end

-- Feed Pet and Poisons build only for their class, so their switch alone never makes them.
local CLASS_ONLY_MACROS = {
	["Feed Pet"] = " (Hunters only)",
	["Poisons"] = " (Rogues only)",
}

local function AppendMacroWriting(lines)
	local global = ns.db and ns.db.global
	lines[#lines + 1] = "-- Macro writing --"
	lines[#lines + 1] = string.format(
		"Macros switch: %s (off leaves every macro as it last was, but one written on the move goes back when you stop)",
		OnOff(global and global.macrosEnabled)
	)
	-- Macros can't test movement, so a start or stop rewrites the bodies that eat or drink (ns.OnPlayerMovingChanged, Engine.lua).
	lines[#lines + 1] = string.format(
		"Moving, as the macros read it: %s (while it's yes, Food, Water and a potion macro's food or water refuse to eat)",
		YesNo(ns.isPlayerMoving)
	)
	lines[#lines + 1] =
		string.format("In combat lockdown: %s (writes wait until combat ends)", YesNo(InCombatLockdown()))
	lines[#lines + 1] =
		string.format("Macro window open: %s (writes wait until it closes)", YesNo(MacroFrame and MacroFrame:IsShown()))
	-- The writes held for the macro window resume when it closes, a hook set once its add-on loads (Engine.lua).
	lines[#lines + 1] =
		string.format("Macro window add-on loaded: %s", YesNo(C_AddOns.IsAddOnLoaded("Blizzard_MacroUI")))
	-- A replaced add-on is turned off at login but keeps rewriting the same macros until a reload.
	local replacedRunning = {}
	for _, folder in ipairs(ns.REPLACED_ADDONS) do
		if C_AddOns.IsAddOnLoaded(folder) then
			replacedRunning[#replacedRunning + 1] = folder
		end
	end
	lines[#lines + 1] = string.format(
		"Replaced add-ons still running: %s",
		#replacedRunning > 0 and table.concat(replacedRunning, ", ") or "(none)"
	)
	--[[
	    The globals a macro's /run lines call when it is pressed (Runtime.lua):
	    one missing, or taken over by another add-on, makes that line error
	    silently while scriptErrors is off.
	]]
	local callbacks = {}
	for _, name in ipairs({ "GtGFire", "GtGTip", "GtGTipIf", "GtGNoItem", "GtGReplace", "GtGMoving" }) do
		callbacks[#callbacks + 1] = string.format("%s %s", name, YesNo(type(_G[name]) == "function"))
	end
	lines[#lines + 1] = "Macro callbacks defined: " .. table.concat(callbacks, ", ")
	-- Handover-Kit's takeover of Connoisseur & Restocker (Features/Core.lua), recorded in global.handover.
	local handover = global and global.handover
	local record = type(handover) == "table" and handover["Consumable-Connoisseur"] or nil
	local imported = global and global.legacyImported
	lines[#lines + 1] = string.format(
		"Connoisseur handover: ConnoisseurDB present %s, settings copied %s, account step ran %s, old import stamp %s",
		YesNo(type(_G.ConnoisseurDB) == "table"),
		YesNo(type(record) == "table" and type(record.copy) == "table"),
		YesNo(type(record) == "table" and record.account == true),
		tostring(type(imported) == "table" and imported.ConnoisseurDB or nil)
	)
	--[[
	    Macro names on action buttons are hidden by fading each button's name
	    text (Action-Button-Text.lua); a bar add-on that removes those texts
	    leaves nothing to fade.
	]]
	local nameTexts = 0
	for _, prefix in ipairs({
		"ActionButton",
		"MultiBarLeftButton",
		"MultiBarRightButton",
		"MultiBarBottomLeftButton",
		"MultiBarBottomRightButton",
		"MultiBar5Button",
		"MultiBar6Button",
		"MultiBar7Button",
	}) do
		for index = 1, 12 do
			if _G[prefix .. index .. "Name"] then
				nameTexts = nameTexts + 1
			end
		end
	end
	local firstName = _G.ActionButton1Name
	lines[#lines + 1] = string.format(
		"Macro names on buttons: %s // name texts found: %d of 96 // first button's text alpha: %s",
		OnOff(global and global.showMacroNames),
		nameTexts,
		tostring(firstName and firstName:GetAlpha())
	)
	-- The same room test ns.TryCreateMacro makes before it creates a macro (Writer.lua).
	local generalUsed = GetNumMacros() or 0
	local generalCap = MAX_ACCOUNT_MACROS or 120
	lines[#lines + 1] = string.format(
		"General macros: %d of %d used, %d kept free // room for a new macro: %s (a full book stops new macros)",
		generalUsed,
		generalCap,
		ns.MACRO_SLOT_CUSHION,
		YesNo((generalCap - generalUsed) > ns.MACRO_SLOT_CUSHION)
	)

	--[[
	    A body at the length cap has shed its optional lines (Body-Builder.lua's
	    trim), and the items a body uses show whether it still matches the
	    last scan's picks below. The writes go to whichever macro of that name
	    is found first, which is in the character tab when its index is past
	    the General cap.
	]]
	local typeNames = {}
	for typeName in pairs(ns.MACRO_CONFIG) do
		typeNames[#typeNames + 1] = typeName
	end
	table.sort(typeNames)
	for _, typeName in ipairs(typeNames) do
		local macroName = ns.MACRO_CONFIG[typeName].macro
		local state = "NOT WRITTEN"
		local index = GetMacroIndexByName(macroName) or 0
		if index > 0 then
			local body = GetMacroBody(macroName) or ""
			local itemIDs, seen = {}, {}
			for itemID in string.gmatch(body, "item:(%d+)") do
				if not seen[itemID] then
					seen[itemID] = true
					itemIDs[#itemIDs + 1] = itemID
				end
			end
			state = string.format(
				"written in %s, %d of %d bytes, items: %s",
				index > generalCap and "the CHARACTER tab" or "General",
				#body,
				ns.MACRO_BODY_MAX_LENGTH,
				#itemIDs > 0 and table.concat(itemIDs, ", ") or "(none)"
			)
		end
		lines[#lines + 1] = string.format(
			"[%s] %s: %s, %s%s",
			ns.IsMacroEnabled(typeName) and "on " or "off",
			typeName,
			macroName,
			state,
			CLASS_ONLY_MACROS[typeName] or ""
		)
	end
end

--[[
    Whether this TOC's scroll file loaded: the scan-order types it has rows for,
    the ones it lacks, and any gap Scanner-Auras.lua filled with an empty list
    at load. Printed whatever the settings, so a flavor shipping no scroll
    data shows it before anyone turns scrolls on.
]]
local function AppendScrollData(lines)
	local loaded, absent = {}, {}
	local scrollData = type(ns.SCROLL_DATA) == "table" and ns.SCROLL_DATA or {}
	for _, scrollType in ipairs(ns.SCROLL_CHECK_ORDER or {}) do
		local data = scrollData[scrollType]
		if data and type(data.items) == "table" and #data.items > 0 then
			loaded[#loaded + 1] = string.format("%s %d", scrollType, #data.items)
		else
			absent[#absent + 1] = scrollType
		end
	end
	local gaps = ns.SCROLL_DATA_GAPS or {}
	lines[#lines + 1] = string.format(
		"Scroll data: %s // no rows: %s // filled in at load: %s",
		#loaded > 0 and table.concat(loaded, ", ") or "(none)",
		#absent > 0 and table.concat(absent, ", ") or "(none)",
		#gaps > 0 and table.concat(gaps, ", ") or "(none)"
	)
end

--[[
    Each ticked scroll type: the best scroll the last scan's bags hold for it,
    by Scanner-Scrolls.lua's rules (level, class, Ignore List), and the
    snapshot readings that say whether its buff is already covered -- the
    scroll's own buff, or a conflicting buff at least as large. While aura
    data is restricted the snapshot holds its last reading.
]]
local function AppendScrollTypes(lines, profile)
	local snapshot = ns.GetPlayerBuffSnapshot()
	lines[#lines + 1] = string.format("Well Fed now: %s", ExpirationText(snapshot.wellFedExpiration))
	AppendScrollData(lines)
	if not profile.scrollTypes then
		return
	end
	local counts = ns.scannedItemCounts or {}
	for _, scrollType in ipairs(ns.SCROLL_CHECK_ORDER) do
		local data = ns.SCROLL_DATA[scrollType]
		if profile.scrollTypes[scrollType] and data then
			local bestID, bestAmount = ns.FindBestScroll(scrollType, counts)
			local aura = snapshot.scrolls[scrollType] or {}
			lines[#lines + 1] = string.format(
				"  %s: best scroll in bags %s, amount %s // its buff %s // largest conflicting buff %s",
				tostring(scrollType),
				ItemText(bestID),
				tostring(bestAmount),
				ExpirationText(aura.expiration),
				tostring(aura.conflictAmount)
			)
		end
	end
end

local function UseWhenText(profile, prefix)
	local ticked = {}
	for _, context in ipairs(ns.GROUP_CONTEXTS) do
		if ns.IsGroupContextOn(profile[prefix .. "In"], context) then
			ticked[#ticked + 1] = context
		end
	end
	return (#ticked > 0 and table.concat(ticked, ",") or "none") .. "; " .. tostring(profile[prefix .. "Level"])
end

local function AppendChoices(lines)
	local profile = ns.db and ns.db.profile
	if not profile then
		return
	end
	local global = ns.db.global
	lines[#lines + 1] = "-- Choices that steer the picks --"
	lines[#lines + 1] = string.format(
		"Eat buff food when missing Well Fed: %s // when already Well Fed: %s // buff food ranks now: %s // first in the Food macro: %s",
		OnOff(profile.useBuffFoodWhenMissing),
		OnOff(profile.useBuffFoodWhenFed),
		ns.buffFoodRank == false and "with other food" or tostring(ns.buffFoodRank),
		YesNo(ns.buffFoodFirst)
	)

	-- What keeps buff food out of the Food macro (Scanner-Inventory.lua), as the last scan read it.
	lines[#lines + 1] = string.format(
		"Buff food kept out by: targeting yourself %s, arena %s // aura data restricted now: %s",
		YesNo(ns.excludeBuffFood),
		YesNo(select(2, IsInInstance()) == "arena"),
		YesNo(ns.AreAurasSecret())
	)
	lines[#lines + 1] = string.format(
		"Conjured first: %s (%s) // in force now: %s",
		OnOff(profile.useConjuredFirst),
		UseWhenText(profile, "conjuredFirst"),
		YesNo(ns.allowConjuredFirst)
	)
	-- Restock List last reads the list the Restocker has loaded, so it does nothing until that list is in.
	lines[#lines + 1] = string.format(
		"Restock List last: %s // in force now: %s // list it reads: %s",
		OnOff(profile.useRestockLast),
		YesNo(ns.allowRestockLast),
		tostring(ns.restockSettings and ns.restockSettings.currentList)
	)
	local missingScrolls = ns.FindMissingScrolls(ns.scannedItemCounts)
	lines[#lines + 1] = string.format(
		"Scroll types (Buff Duty): %s // missing now: %s",
		EnabledKeys(profile.scrollTypes),
		missingScrolls and table.concat(missingScrolls, ", ") or "(none)"
	)
	AppendScrollTypes(lines, profile)
	--[[
	    Tracked means every gate passes: the switch, its mode, the level the
	    food needs (the lowest of this client's pet buff foods, Scanner-Auras.lua),
	    and a live pet of any class. A client with no pet buff foods never tracks.
	]]
	local petBuffFoods, petBuffMinLevel = 0, nil
	for _, row in pairs(ns.PET_BUFF_FOODS or {}) do
		petBuffFoods = petBuffFoods + 1
		petBuffMinLevel = math.min(petBuffMinLevel or row[4], row[4])
	end
	lines[#lines + 1] = string.format(
		"Pet buff food: %s (%s) // types: %s // foods on this client: %d, from level %s // tracked now: %s // picked now: %s",
		OnOff(profile.usePetBuffFood),
		UseWhenText(profile, "petBuffFood"),
		EnabledKeys(profile.petBuffTypes),
		petBuffFoods,
		tostring(petBuffMinLevel),
		YesNo(ns.ShouldTrackPetFood()),
		tostring(ns.petBuffOverrideID)
	)
	local reagentFoods = 0
	for _, row in pairs(ns.PET_FOOD_DATA or {}) do
		if row[5] then
			reagentFoods = reagentFoods + 1
		end
	end
	lines[#lines + 1] = string.format(
		"Feed Pet avoids crafting reagents: %s // reagent foods on this client: %d",
		OnOff(profile.petFoodAvoidReagents),
		reagentFoods
	)
	lines[#lines + 1] = string.format(
		"Early re-application: %s (%s s)",
		OnOff(profile.earlyReapply),
		tostring(profile.earlyReapplyThreshold)
	)
	lines[#lines + 1] = string.format(
		"Healthstones in Health Potion: %s // Mana runes with Mana Gem: %s // Food in Health Potion: %s // Water in Mana Potion: %s",
		OnOff(profile.combineHealthstones),
		OnOff(profile.includeManaRunes),
		OnOff(profile.potionsUseFood),
		OnOff(profile.potionsUseWater)
	)
	lines[#lines + 1] = string.format(
		"Side-effect potions in Health Potion: %s // in Mana Potion: %s",
		OnOff(profile.healthPotionsSideEffects),
		OnOff(profile.manaPotionsSideEffects)
	)
	lines[#lines + 1] = string.format("Explosive clicks: %s", tostring(profile.explosivesClickMode))
	lines[#lines + 1] = string.format(
		"Ignore List: %d on this character, %d on Global // categories with an ignored item in bags: %s",
		CountKeys(profile.ignoreList),
		CountKeys(global.ignoreList),
		EnabledKeys(ns.scannedIgnoredTypes)
	)

	-- The cache lasts the session and is never saved, so it is built from this load's data folder.
	lines[#lines + 1] = string.format(
		"Item cache: %d items this session // data folder %s",
		ns.CountCachedItems(),
		tostring(ns.DATA_FOLDER)
	)

	-- The bags every scan walks (ns.CARRIED_BAG_IDS); a bag reading 0 slots adds nothing to any macro.
	local bags = {}
	for _, bagID in ipairs(ns.CARRIED_BAG_IDS or {}) do
		bags[#bags + 1] = string.format("%d (%d slots)", bagID, C_Container.GetContainerNumSlots(bagID) or 0)
	end
	lines[#lines + 1] = string.format(
		"Bags scanned: %s // distinct items at the last scan: %d",
		#bags > 0 and table.concat(bags, ", ") or "(none)",
		CountKeys(ns.scannedItemCounts)
	)

	--[[
	    A consumable in the last scan's bags with no cached record waits on
	    the server's item info: it competes in no macro until that arrives
	    (Scanner-Inventory.lua, Item-Cache.lua).
	]]
	local waiting = {}
	for itemID in pairs(ns.scannedItemCounts or {}) do
		local isScroll = ns.SCROLL_ITEM_LOOKUP and ns.SCROLL_ITEM_LOOKUP[itemID]
		if not isScroll and ns.HasRawData(itemID) and not ns.GetCachedItemData(itemID) then
			waiting[#waiting + 1] = itemID
		end
	end
	table.sort(waiting)
	lines[#lines + 1] = string.format(
		"Bag consumables waiting on item info: %d%s",
		#waiting,
		#waiting > 0 and (" (" .. table.concat(waiting, ", ") .. ")") or ""
	)
end

--[[
    A racial's cooldown as ns.RacialSpellReady reads it, read directly here,
    since that function also times a rebuild: on cooldown, the macro leaves
    the cast out.
]]
local function RacialCooldownText(spellID)
	if not spellID then
		return "(no spell on this client)"
	end
	if ns.IsSpellCooldownSecret(spellID) then
		return "restricted right now"
	end
	local cooldown = C_Spell.GetSpellCooldown(spellID)
	if not (cooldown and cooldown.duration and cooldown.duration > 0) then
		return "ready"
	end
	return string.format("%.1f s left", cooldown.startTime + cooldown.duration - GetTime())
end

-- Whether any add-on has registered this slash command; the Druid Macro Helper bodies call /dmh.
local function SlashCommandExists(command)
	for key, value in pairs(_G) do
		if type(key) == "string" and string.sub(key, 1, 6) == "SLASH_" and type(value) == "string" then
			if string.lower(value) == command then
				return true
			end
		end
	end
	return false
end

--[[
    Pet diets arrive as names in the client's language, and Feed Pet reads them
    through ns.PET_DIET_MAP, whose non-English rows come from the DIET_* locale
    strings. An UNMAPPED diet is food Feed Pet never offers.
]]
local function PetDietText()
	if not UnitExists("pet") then
		return "(no pet out)"
	end
	local ok, diets = pcall(ns.GetPetFoodTypes)
	if not ok then
		return "ERROR: " .. tostring(diets)
	end
	local parts = {}
	for _, diet in ipairs(diets or {}) do
		parts[#parts + 1] = string.format("%s -> %s", tostring(diet), tostring(ns.PET_DIET_MAP[diet] or "UNMAPPED"))
	end
	return #parts > 0 and table.concat(parts, ", ") or "(none)"
end

-- Mirrors Feed Pet's pick rules (Tools-Hunters-Pet-Food.lua).
local function AppendPetFoods(lines)
	if not (ns.isHunter and UnitExists("pet")) then
		return
	end
	local petLevel = UnitLevel("pet") or 0
	local ok, diets = pcall(ns.GetPetFoodTypes)
	local dietSet = {}
	for _, diet in ipairs(ok and diets or {}) do
		local dietID = ns.PET_DIET_MAP[diet]
		if dietID then
			dietSet[dietID] = true
		end
	end
	local questSet = {}
	for index = 1, ns.GetNumQuestLogEntries() or 0 do
		local questID = ns.GetQuestLogQuestID(index)
		if questID then
			questSet[questID] = true
		end
	end
	local foodIDs = {}
	for itemID in pairs(ns.scannedItemCounts or {}) do
		if ns.PET_FOOD_DATA[itemID] then
			foodIDs[#foodIDs + 1] = itemID
		end
	end
	table.sort(foodIDs)
	if #foodIDs == 0 then
		lines[#lines + 1] = "Pet foods in bags: (none)"
		return
	end
	for _, itemID in ipairs(foodIDs) do
		local foodLevel, foodDiet, _, questIDs, isReagent = unpack(ns.PET_FOOD_DATA[itemID])
		local held = false
		for _, questID in ipairs(questIDs or {}) do
			if questSet[questID] then
				held = true
			end
		end
		local verdict
		if ns.IsIgnored(itemID) then
			verdict = "on the Ignore List"
		elseif isReagent and ns.db.profile.petFoodAvoidReagents then
			verdict = "a crafting reagent (Avoid Crafting Reagents is on)"
		elseif not dietSet[foodDiet] then
			verdict = "not in the pet's diet"
		elseif petLevel - foodLevel > 10 then
			verdict = "more than 10 levels under the pet"
		elseif held then
			verdict = "kept for a quest in the log"
		elseif foodLevel > petLevel then
			verdict = "above the pet's level (used only when nothing fits)"
		else
			verdict = "fits"
		end
		lines[#lines + 1] =
			string.format("Pet food in bags: %s, level %s: %s", ItemText(itemID), tostring(foodLevel), verdict)
	end
end

local function AppendClassAndRace(lines)
	local profile = ns.db and ns.db.profile
	if not profile then
		return
	end
	lines[#lines + 1] = "-- Class and race extras --"
	lines[#lines + 1] = string.format(
		"Stealth Eating: Rogue %s, Night Elf %s // Stealth name: %s // Shadowmeld name: %s",
		OnOff(profile.enableRogueStealthEating),
		OnOff(profile.enableShadowmeldEating),
		tostring(ns.stealthSpellName),
		tostring(ns.shadowmeldSpellName)
	)
	lines[#lines + 1] = string.format("Shadowmeld Drinking: %s", OnOff(profile.enableShadowmeldDrinking))
	lines[#lines + 1] = string.format(
		"Cannibalize: eating %s, drinking %s (restores mana on this client: %s) // name: %s",
		OnOff(profile.enableCannibalizeEating),
		OnOff(profile.enableCannibalizeDrinking),
		YesNo(ns.CANNIBALIZE_RESTORES_MANA),
		tostring(ns.cannibalizeSpellName)
	)
	-- Tools-Forsaken.lua is new in the TOCs, so a client updated while running lacks it until a restart.
	if ns.TargetIsCannibalizable then
		-- nil while the client restricts the target's identity (Forever, mid-fight), which the macro treats as no.
		local cannibalizable = ns.TargetIsCannibalizable()
		lines[#lines + 1] = string.format(
			"Cannibalize now: target Humanoid or Undead %s // cooldown %s",
			cannibalizable == nil and "restricted right now" or YesNo(cannibalizable),
			RacialCooldownText(ns.CANNIBALIZE_SPELL_ID)
		)
	else
		lines[#lines + 1] = "Cannibalize now: Tools-Forsaken.lua not loaded (restart the client)"
	end
	-- Rapid Regeneration exists only on WoW Forever (Tools-Troll.lua).
	if ns.RAPID_REGENERATION_SPELL_ID then
		lines[#lines + 1] = string.format(
			"Rapid Regeneration: eating in combat %s // bandaging out of combat %s // name: %s // cooldown %s",
			OnOff(profile.enableRapidRegenerationEating),
			OnOff(profile.enableRapidRegenerationBandage),
			tostring(ns.rapidRegenerationSpellName),
			RacialCooldownText(ns.RAPID_REGENERATION_SPELL_ID)
		)
	end
	-- A buff-food pick takes Cannibalize's place in the eating macro (Tools-Forsaken.lua).
	local foodPick = ns.bestSelection and ns.bestSelection.Food
	lines[#lines + 1] = string.format("Food pick is buff food: %s", YesNo(foodPick and foodPick.isBuffFood))
	-- The macros write /dmh lines only while DruidMacroHelper is loaded (Integration-Druid-Macro-Helper.lua).
	lines[#lines + 1] = string.format(
		"Druid Macro Helper: %s // return form: %s // DruidMacroHelper loaded: %s // /dmh command present: %s",
		OnOff(profile.enableDruidMacroHelper),
		tostring(profile.druidReturnForm),
		YesNo(C_AddOns.IsAddOnLoaded("DruidMacroHelper")),
		YesNo(SlashCommandExists("/dmh"))
	)
	-- Best form first, as the integration picks it; with none known the standard body is written.
	local formSpellIDs = profile.druidReturnForm == "cat" and { ns.DRUID_CAT_FORM_SPELL_ID }
		or { ns.DRUID_DIRE_BEAR_FORM_SPELL_ID, ns.DRUID_BEAR_FORM_SPELL_ID }
	local returnFormName
	for _, spellID in ipairs(formSpellIDs) do
		if ns.KnowsAny({ { spellID } }) then
			returnFormName = C_Spell.GetSpellName(spellID)
			break
		end
	end
	lines[#lines + 1] = string.format(
		"Druid Macro Helper wraps: %s (Druids only) // return form known: %s",
		EnabledKeys(ns.DRUID_MACRO_HELPER_TYPES),
		tostring(returnFormName)
	)
	lines[#lines + 1] = string.format(
		"Pet: out %s, dead %s // dead-pet flag: %s // spells named: Call %s, Feed %s, Mend %s, Revive %s, Dismiss %s",
		YesNo(UnitExists("pet")),
		YesNo(UnitIsDead("pet")),
		YesNo(ns.petDeadDismissed),
		YesNo(ns.callPetSpellName),
		YesNo(ns.feedPetSpellName),
		YesNo(ns.mendPetSpellName),
		YesNo(ns.revivePetSpellName),
		YesNo(ns.dismissPetSpellName)
	)
	-- Feed Pet offers food by the pet's level, and the pet food buff decides whether buff food is wanted.
	local petBuffExpires = UnitExists("pet") and ns.GetPetFoodBuffExpiration()
	lines[#lines + 1] = string.format(
		"Pet level: %s // pet food buff: %s",
		tostring(UnitExists("pet") and UnitLevel("pet") or nil),
		petBuffExpires and string.format("on, %.0f s left", petBuffExpires - GetTime()) or "off"
	)
	lines[#lines + 1] = "Pet diets: " .. PetDietText()
	-- No pick after a scan that reached the bags means no food fits; without one, no pet, an arena or no scan yet.
	lines[#lines + 1] =
		string.format("Feed Pet pick: %s // bags scanned: %s", ItemText(ns.bestPetFoodID), YesNo(ns.petFoodScanned))
	-- Feed Pet's shape by the pet spells known (Tools-Hunters.lua): A has no food line at all.
	local feedPetTier = "C (every pet spell)"
	if not (ns.feedPetSpellName and ns.revivePetSpellName and ns.callPetSpellName and ns.dismissPetSpellName) then
		feedPetTier = "A (a Feed, Revive, Call or Dismiss Pet not known: tip only, no food)"
	elseif not ns.mendPetSpellName then
		feedPetTier = "B (no Mend Pet)"
	end
	lines[#lines + 1] = string.format("Feed Pet tier: %s (Hunters only)", feedPetTier)
	AppendPetFoods(lines)
	lines[#lines + 1] = string.format(
		"Poisons known: %s // main hand: %s -> %s // off hand: %s -> %s",
		YesNo(ns.POISONS_SPELL_ID and (ns.IsSpellKnown(ns.POISONS_SPELL_ID) or ns.IsPlayerSpell(ns.POISONS_SPELL_ID))),
		tostring(profile.mainHandPoisonGroup),
		ItemText((ns.GetBestPoisonForHand("main"))),
		tostring(profile.offHandPoisonGroup),
		ItemText((ns.GetBestPoisonForHand("off")))
	)
end

-- Re-reads Fishing-Lure.lua's locals: best row is largest bonus, then the higher ID.
local FISHING_MAIN_HAND_SLOT = 16
local FISHING_HANDS_SLOT = 10
local FISHING_GEAR_ROWS = {
	{ setting = "fishingEquipPants", gearKey = "legs", slot = 7 },
	{ setting = "fishingEquipHat", gearKey = "head", slot = 1 },
	{ setting = "fishingEquipBoots", gearKey = "feet", slot = 8 },
}

local function IsFishingPole(itemID)
	if not itemID then
		return false
	end
	local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(itemID)
	return classID == 2 and subclassID == 20
end

-- The best carried row of a fishing table, and every carried row the skill or level keeps out.
local function BestFishingRow(source, skillColumn, levelColumn)
	local skill, level = ns.currentFishingSkill or 0, ns.cachedPlayerLevel or UnitLevel("player")
	local best, bestBonus, blocked = nil, nil, {}
	for itemID, row in pairs(source or {}) do
		if C_Item.GetItemCount(itemID) > 0 and not ns.IsIgnored(itemID) then
			local needSkill = skillColumn and row[skillColumn] or 0
			local needLevel = levelColumn and row[levelColumn] or 0
			if needSkill > skill or needLevel > level then
				blocked[#blocked + 1] = string.format("%d (skill %d, level %d)", itemID, needSkill, needLevel)
			elseif not best or row[1] > bestBonus or (row[1] == bestBonus and itemID > best) then
				best, bestBonus = itemID, row[1]
			end
		end
	end
	table.sort(blocked)
	return best, bestBonus, #blocked > 0 and table.concat(blocked, ", ") or "(none)"
end

local function FishingEnchanted(itemLink)
	local enchantID = tonumber(itemLink and itemLink:match("item:%-?%d+:(%-?%d*)"))
	return enchantID ~= nil and ns.FISHING_GLOVE_ENCHANT_IDS[enchantID] == true
end

-- The bag and slot of gloves in the bags carrying a Fishing enchant, as the macro finds them.
local function FishingGlovesInBags()
	for _, bag in ipairs(ns.CARRIED_BAG_IDS) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) do
			local itemLink = C_Container.GetContainerItemLink(bag, slot)
			if itemLink and FishingEnchanted(itemLink) then
				local _, _, _, equipLoc = C_Item.GetItemInfoInstant(itemLink)
				if equipLoc == "INVTYPE_HAND" then
					return bag, slot
				end
			end
		end
	end
	return nil
end

local function AppendFishingLure(lines)
	local profile = ns.db and ns.db.profile
	if not profile or not ns.FISHING_POLES then
		return
	end
	lines[#lines + 1] = "-- Fishing Lure --"
	lines[#lines + 1] = string.format(
		"Put on: pole %s, waders %s, hat %s, boots %s, gloves %s // eat fishing food %s // apply a lure %s",
		OnOff(profile.fishingEquipPole),
		OnOff(profile.fishingEquipPants),
		OnOff(profile.fishingEquipHat),
		OnOff(profile.fishingEquipBoots),
		OnOff(profile.fishingEquipGloves),
		OnOff(profile.fishingUseFood),
		OnOff(profile.fishingUseLure)
	)
	local gearPieces = 0
	for _, pieces in pairs(ns.FISHING_GEAR) do
		gearPieces = gearPieces + CountKeys(pieces)
	end
	lines[#lines + 1] = string.format(
		"Data rows: %d poles, %d lures, %d gear pieces, %d fishing foods (none outside WoW Forever skips the food step)",
		CountKeys(ns.FISHING_POLES),
		CountKeys(ns.FISHING_LURES),
		gearPieces,
		CountKeys(ns.FISHING_FOODS)
	)

	local wornPole = GetInventoryItemID("player", FISHING_MAIN_HAND_SLOT)
	local isPole = IsFishingPole(wornPole)
	local lure = ns.GetWeaponEnchants().main[1]
	lines[#lines + 1] = string.format(
		"Main hand: %s, a fishing pole %s, its bonus %s // lure on it: %s",
		ItemText(wornPole),
		YesNo(isPole),
		tostring(isPole and ns.FISHING_POLES[wornPole] and ns.FISHING_POLES[wornPole][1] or nil),
		lure and string.format("yes, %.0f s left", (lure.timeLeft or 0) / 1000) or "no"
	)

	local pole, poleBonus, poleBlocked = BestFishingRow(ns.FISHING_POLES, 2, 3)
	lines[#lines + 1] = string.format(
		"Best pole carried: %s, bonus %s // over your skill or level: %s",
		ItemText(pole),
		tostring(poleBonus),
		poleBlocked
	)
	for _, row in ipairs(FISHING_GEAR_ROWS) do
		local pieces = ns.FISHING_GEAR[row.gearKey]
		if pieces then
			local worn = GetInventoryItemID("player", row.slot)
			local wornPiece = worn and pieces[worn]
			local best, bestBonus, blocked = BestFishingRow(pieces, 2, 3)
			lines[#lines + 1] = string.format(
				"  %s: worn %s, its bonus %s // best carried %s, bonus %s // over your skill or level: %s",
				row.gearKey,
				ItemText(worn),
				tostring(wornPiece and wornPiece[1] or nil),
				ItemText(best),
				tostring(bestBonus),
				blocked
			)
		else
			lines[#lines + 1] = string.format("  %s: (no row on this client)", row.gearKey)
		end
	end
	local glovesBag, glovesSlot = FishingGlovesInBags()
	lines[#lines + 1] = string.format(
		"Gloves: worn pair has a Fishing enchant %s // enchanted pair in bags: %s",
		YesNo(FishingEnchanted(GetInventoryItemLink("player", FISHING_HANDS_SLOT))),
		glovesBag and string.format("bag %d slot %d", glovesBag, glovesSlot) or "(none)"
	)

	local food, foodBonus, foodBlocked = BestFishingRow(ns.FISHING_FOODS, nil, 2)
	lines[#lines + 1] = string.format(
		"Best fishing food carried: %s, bonus %s // over your level: %s // fishing Well Fed on: %s // watched: %s",
		ItemText(food),
		tostring(foodBonus),
		foodBlocked,
		YesNo(ns.HasFishingWellFed(ns.GetPlayerBuffSnapshot())),
		YesNo(ns.watchFishingFed)
	)
	local bestLure, lureBonus, lureBlocked = BestFishingRow(ns.FISHING_LURES, 2, nil)
	lines[#lines + 1] = string.format(
		"Best lure carried: %s, bonus %s // over your skill: %s",
		ItemText(bestLure),
		tostring(lureBonus),
		lureBlocked
	)
	-- Read as ReadyToFish reads it: the tip says all set only with a pole worn, fed and lured as the switches ask.
	local foodStep = profile.fishingUseFood and CountKeys(ns.FISHING_FOODS) > 0
	local fed = ns.HasFishingWellFed(ns.GetPlayerBuffSnapshot())
	local allSet = isPole and (not foodStep or fed) and (not profile.fishingUseLure or lure ~= nil)
	lines[#lines + 1] = string.format(
		"All set tip: %s (pole worn %s, food step counts %s, lure step counts %s)",
		YesNo(allSet),
		YesNo(isPole),
		YesNo(foodStep),
		YesNo(profile.fishingUseLure)
	)
	local config = ns.MACRO_CONFIG["Fishing Lure"]
	local body = config and (GetMacroIndexByName(config.macro) or 0) > 0 and GetMacroBody(config.macro)
	lines[#lines + 1] = string.format("Body as written: %s", body and (body:gsub("\n", " \\n ")) or "(not written)")
end

local function AppendSelection(lines)
	lines[#lines + 1] = "-- Best-item selection --"
	lines[#lines + 1] = string.format("bestFoodID: %s", tostring(ns.bestFoodID))
	lines[#lines + 1] = string.format("bestPetFoodID: %s", tostring(ns.bestPetFoodID))

	--[[
	    Per-category winners from the last ScanBags pass (ns.bestSelection is
	    the scanner's live best table). The read-out for "category X didn't
	    update" reports: it shows exactly what the scanner picked plus the
	    tiebreak inputs (value/price/count) the comparison ladder ordered on,
	    and the ranked topIDs for multi-use types, none of which bestFoodID
	    alone can reveal.
	]]
	local selection = ns.bestSelection
	if next(selection or {}) == nil then
		lines[#lines + 1] = "No scan has completed yet."
		return
	end
	local categories = {}
	for typeName in pairs(selection) do
		categories[#categories + 1] = typeName
	end
	table.sort(categories)
	for _, typeName in ipairs(categories) do
		local entry = selection[typeName]
		local detail = string.format(
			"id=%s value=%s price=%s count=%s",
			tostring(entry.id),
			tostring(entry.value),
			tostring(entry.price),
			tostring(entry.count)
		)
		if entry.topIDs and #entry.topIDs > 0 then
			detail = detail .. " topIDs=" .. table.concat(entry.topIDs, ",")
		end
		lines[#lines + 1] = string.format("%s: %s", typeName, detail)
	end
end

--[[
    What the mini-map button shows and its consumable clicks do
    (Minimap-Button.lua, Minimap-Menu.lua, Macro-Notes.lua). Current Food
    needs the pick's link too, and reads as no suitable food without it.
]]
local function AppendMinimap(lines)
	local profile = ns.db and ns.db.profile
	if not profile then
		return
	end
	lines[#lines + 1] = "-- Mini-map button --"
	local broker = ns.dataBrokerObject
	local defaultFood = ns.MACRO_DEFAULT_ITEM_IDS and ns.MACRO_DEFAULT_ITEM_IDS["Food"]
	local pickIcon = (ns.bestFoodID or defaultFood) and C_Item.GetItemIconByID(ns.bestFoodID or defaultFood)
	lines[#lines + 1] = string.format(
		"Icon now: %s // icon the Food pick gives: %s",
		tostring(type(broker) == "table" and broker.icon or nil),
		tostring(pickIcon)
	)
	lines[#lines + 1] = string.format(
		"Current Food row: %s, link loaded %s // Right-Click would ignore it: %s",
		ItemText(ns.bestFoodID),
		YesNo(ns.bestFoodLink),
		YesNo(ns.bestFoodID and not ns.IsIgnored(ns.bestFoodID))
	)
	-- Macro-Notes.lua is new in the TOCs, so a client updated while running lacks it until a restart.
	if not ns.GetClassMacroNotes then
		lines[#lines + 1] = "[Class] Macros row: Macro-Notes.lua not loaded (restart the client)"
		return
	end
	-- An item shows only once its link has loaded.
	local _, _, blocks = ns.GetClassMacroNotes()
	local notes, items = {}, {}
	for _, block in ipairs(blocks or {}) do
		if block.rows then
			notes[#notes + 1] = table.concat(block.types or {}, "/")
		elseif block.itemID or block.slot then
			items[#items + 1] = string.format(
				"%s %s, link loaded %s",
				tostring(block.slot),
				ItemText(block.itemID),
				YesNo(block.itemLink)
			)
		end
	end
	lines[#lines + 1] = string.format(
		"[Class] Macros row: %s // notes for: %s // items: %s",
		blocks and "shown" or "none",
		#notes > 0 and table.concat(notes, ", ") or "(none)",
		#items > 0 and table.concat(items, "; ") or "(none)"
	)
end

--[[
    The ignoreTarget and checkUnique flags each macro's resolver hands
    ns.GetSmartSpell (Tools-Mages.lua, Tools-Warlocks.lua), so the "casts:"
    line names what the macro would cast. A list not named here, like the
    food and water conjures, takes the defaults.
]]
local CONJURE_CAST_FLAGS = {
	MageCreateTable = { true },
	MageCreateManaGem = { true, true },
	WarlockCreateHealthstone = { false, true },
	WarlockCreateSoulwell = { true },
	WarlockCreateSoulstone = { true, false },
}

local function AppendSpells(lines)
	lines[#lines + 1] = "-- Spell knowledge --"
	for _, entry in ipairs(ns.DIAGNOSTIC_SPELLS) do
		local spellID, label = entry[1], entry[2]
		if spellID then
			local known = ns.IsSpellKnown(spellID) or ns.IsPlayerSpell(spellID)
			local name = C_Spell.GetSpellName(spellID)
			lines[#lines + 1] = string.format(
				"[%s] %s (%d)%s",
				known and "KNOWN" or "  -  ",
				label,
				spellID,
				name and (" = " .. name) or " (no name on this client)"
			)
		end
	end

	-- Target reads wait while Forever hides the target's identity.
	local targetHidden = ns.IsUnitIdentitySecret("target")
	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Conjure ranks --"
	local listNames = {}
	for listName in pairs(ns.CONJURE_SPELLS) do
		listNames[#listNames + 1] = listName
	end
	table.sort(listNames)
	for _, listName in ipairs(listNames) do
		local list = ns.CONJURE_SPELLS[listName]
		local known = 0
		for _, row in ipairs(list) do
			if ns.IsSpellKnown(row[1]) or ns.IsPlayerSpell(row[1]) then
				known = known + 1
			end
		end
		local flags = CONJURE_CAST_FLAGS[listName] or {}
		local castName = "(target restricted right now)"
		if not targetHidden or flags[1] then
			castName = tostring(ns.GetSmartSpell(list, flags[1], flags[2]))
		end
		lines[#lines + 1] = string.format("%s: %d of %d ranks known // casts: %s", listName, known, #list, castName)
	end
	-- A friendly player target below your level caps the rank of what you conjure for them (Smart-Spell.lua).
	lines[#lines + 1] = string.format(
		"Friendly player target: %s // target level: %s",
		FriendlyTargetText(),
		targetHidden and "restricted right now" or tostring(UnitLevel("target"))
	)
end

function ns:BuildConnoisseurContextReport()
	local lines = { GetClientHeader(), "" }
	AppendCharacter(lines)
	lines[#lines + 1] = ""
	AppendMacroWriting(lines)
	lines[#lines + 1] = ""
	AppendChoices(lines)
	lines[#lines + 1] = ""
	AppendClassAndRace(lines)
	lines[#lines + 1] = ""
	AppendFishingLure(lines)
	lines[#lines + 1] = ""
	AppendSelection(lines)
	lines[#lines + 1] = ""
	AppendMinimap(lines)
	lines[#lines + 1] = ""
	AppendSpells(lines)
	return (table.concat(lines, "\n"):gsub("|", "||"))
end

--------------------------------------------------------------------------------
-- Item Selection
--------------------------------------------------------------------------------

--[[
    The "why did it pick that?" read-out. For every category that goes through
    the scanner's ranking ladder, prints the winner and the runners-up it beat,
    each tagged with the RANKING_PRIORITY field that decided the pair (see
    Features/Macros-for-Consumables/Scanner/Scanner-Ranking.lua). Reads only what the last scan left behind;
    it never rescans, so the report can never disagree with the macros the
    player is actually looking at. Then every consumable in that scan's bags
    with the usability gate it meets, read from its cached record against the
    level, skills and map the scan reads, and the food, drink, potions and
    bandages there that no macro's data carries.
]]

local function DescribeItem(itemID)
	if not itemID then
		return "(none)"
	end
	local name = C_Item.GetItemInfo(itemID)
	if name then
		return string.format("%d (%s)", itemID, name)
	end
	return string.format("%d (name not cached)", itemID)
end

local function AppendCategoryLines(lines, typeName, entry, candidates)
	lines[#lines + 1] = string.format("%s: %s", typeName, DescribeItem(entry and entry.id))

	if entry and entry.id then
		lines[#lines + 1] = string.format(
			"    won with value=%s price=%s count=%s",
			tostring(entry.value),
			tostring(entry.price),
			tostring(entry.count)
		)
	end

	if entry and entry.topIDs and #entry.topIDs > 0 then
		lines[#lines + 1] = "    stacked /use order: " .. table.concat(entry.topIDs, ", ")
	end

	if not candidates or #candidates < 2 then
		return
	end

	for i = 2, #candidates do
		local candidate = candidates[i]
		lines[#lines + 1] = string.format(
			"    beat %s on %s (value=%s price=%s count=%s)",
			DescribeItem(candidate.id),
			candidate.decidedBy or "nothing (identical record)",
			tostring(candidate.value),
			tostring(candidate.price),
			tostring(candidate.count)
		)
	end
end

-- Mirrors ns.ScanBags' gates in the scan's order (Scanner-Inventory.lua).
local function FailedGate(data, inArena)
	local playerLevel = ns.cachedPlayerLevel or 1
	if data.requiredLevel > playerLevel then
		return string.format("needs level %d (cached level %d)", data.requiredLevel, playerLevel)
	end
	local skills = {
		{ "First Aid", data.requiredFirstAid, ns.currentFirstAidSkill },
		{ "Alchemy", data.requiredAlchemy, ns.currentAlchemySkill },
		{ "Engineering", data.requiredEngineering, ns.currentEngineeringSkill },
	}
	for _, skill in ipairs(skills) do
		local required, current = skill[2] or 0, skill[3] or 0
		if required > 0 and required > current then
			return string.format("needs %s %d (read as %d)", skill[1], required, current)
		end
	end
	local spellID = data.requiredSpellID
	if spellID and not (ns.IsSpellKnown(spellID) or ns.IsPlayerSpell(spellID)) then
		return string.format("needs spell %d, not known", spellID)
	end
	if data.zones and not (ns.cachedMapID ~= nil and data.zones[ns.cachedMapID] == true) then
		return string.format("zone-locked, not usable on cached map %s", tostring(ns.cachedMapID))
	end
	if data.arenaOnly and not inArena then
		return "arena only"
	end
	if inArena then
		local itemType = data.itemType
		local isFoodOrWater = itemType == "food" or itemType == "water" or itemType == "foodwater"
		if itemType == "potion" or (isFoodOrWater and not data.arenaUsable) then
			return "blocked in an arena"
		end
	end
	return nil
end

-- An ignored item competes nowhere and only counts as carried, for the Readiness Report.
local function AppendBagGates(lines)
	local inArena = select(2, IsInInstance()) == "arena"
	local itemIDs = {}
	for itemID in pairs(ns.scannedItemCounts or {}) do
		if not (ns.SCROLL_ITEM_LOOKUP and ns.SCROLL_ITEM_LOOKUP[itemID]) and ns.HasRawData(itemID) then
			itemIDs[#itemIDs + 1] = itemID
		end
	end
	table.sort(itemIDs)
	if #itemIDs == 0 then
		lines[#lines + 1] = "(no consumables in the last scan's bags)"
		return
	end
	for _, itemID in ipairs(itemIDs) do
		local data = ns.GetCachedItemData(itemID)
		local verdict
		if not data then
			verdict = "no current cached record (waits on item info, competes in nothing)"
		else
			local failed = FailedGate(data, inArena)
			local ignored = ns.IsIgnored(itemID)
			if failed then
				verdict = failed .. (ignored and " // on the Ignore List" or "")
			else
				local took, refused = {}, {}
				for _, definition in ipairs(ns.REGISTERED_MACRO_DEFINITIONS or {}) do
					if definition.itemTypes and definition.itemTypes[data.itemType] then
						if not definition.accepts or definition.accepts(data) then
							took[#took + 1] = definition.typeName
						else
							refused[#refused + 1] = definition.typeName
						end
					end
				end
				verdict = string.format(
					"%s %s%s",
					ignored and "usable but on the Ignore List, counts as carried for" or "usable, competes in",
					#took > 0 and table.concat(took, ", ") or "(none)",
					#refused > 0 and (" // turned away by " .. table.concat(refused, ", ")) or ""
				)
				-- A potion with side effects competes only while its macro's Include Potions with Side Effects is on.
				if data.hasSideEffects then
					verdict = verdict .. " // has side effects (POTION_SIDE_EFFECTS)"
				end
			end
		end
		lines[#lines + 1] = string.format(
			"%s x%d [%s]: %s",
			DescribeItem(itemID),
			ns.scannedItemCounts[itemID] or 0,
			type(data) == "table" and tostring(data.itemType) or "?",
			verdict
		)
	end
end

--[[
    Food, drink, potions and bandages in the last scan's bags that no
    consumable table in this data folder carries: the scan passes them over,
    so no macro ever uses one. Told apart by item class (Consumable, with the
    subclasses for those and Classic's plain Consumable), which every client
    answers without a server request.
]]
local MACRO_ITEM_SUBCLASSES = { [0] = true, [1] = true, [5] = true, [7] = true }

local function AppendUnknownConsumables(lines)
	local GetItemInfoInstant = C_Item and C_Item.GetItemInfoInstant
	if not GetItemInfoInstant then
		return
	end
	local otherTables = { ns.SCROLL_ITEM_LOOKUP, ns.PET_FOOD_DATA, ns.PET_BUFF_FOODS, ns.POISON_DATA }
	local unknown = {}
	for itemID in pairs(ns.scannedItemCounts or {}) do
		local carried = ns.HasRawData(itemID)
		for index = 1, 4 do
			local other = otherTables[index]
			carried = carried or (type(other) == "table" and other[itemID] ~= nil)
		end
		if not carried then
			local _, _, _, _, _, classID, subclassID = GetItemInfoInstant(itemID)
			if classID == 0 and MACRO_ITEM_SUBCLASSES[subclassID] then
				unknown[#unknown + 1] = itemID
			end
		end
	end
	table.sort(unknown)
	local named = {}
	for index, itemID in ipairs(unknown) do
		named[index] = DescribeItem(itemID)
	end
	lines[#lines + 1] = string.format(
		"Consumables in bags no macro data carries: %s",
		#named > 0 and table.concat(named, ", ") or "(none)"
	)
end

function ns:BuildSelectionReport()
	local lines = { GetClientHeader(), "" }

	local selection = ns.bestSelection
	local candidates = ns.diagnosticCandidates

	if next(selection or {}) == nil then
		lines[#lines + 1] = "No scan has completed yet. Trigger one by looting an item or changing zone."
		-- What holds every scan back (Engine.lua's ns.UpdateMacros, and the login setup before it).
		lines[#lines + 1] = string.format(
			"In combat lockdown: %s // Macro window open: %s // Character setup run: %s",
			YesNo(InCombatLockdown()),
			YesNo(MacroFrame and MacroFrame:IsShown()),
			YesNo(ns.spellCache ~= nil)
		)
		return table.concat(lines, "\n")
	end

	--[[
	    Candidate retention starts when the tools are enabled, so a report run
	    before the next scan has winners but no runners-up. Say so rather than
	    letting an empty list read as "nothing else was in the running."
	]]
	local retained = false
	for _, list in pairs(candidates) do
		if #list > 0 then
			retained = true
			break
		end
	end

	lines[#lines + 1] = string.format("buffFoodRank (live scan preference): %s", tostring(ns.buffFoodRank))
	lines[#lines + 1] = string.format("allowConjuredFirst (live scan preference): %s", tostring(ns.allowConjuredFirst))
	lines[#lines + 1] = string.format("allowRestockLast (live scan preference): %s", tostring(ns.allowRestockLast))
	lines[#lines + 1] = string.format("Runners-up kept (these tools on): %s", YesNo(ns.diagnostics.enabled))
	if not retained then
		lines[#lines + 1] = ""
		lines[#lines + 1] =
			"No candidates were retained: the last scan ran before these tools were enabled. Trigger a rescan (loot something, or change zone) and run this again to see the runners-up."
	end

	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Ranked by the selection ladder --"

	local typeNames = {}
	for _, definition in ipairs(ns.REGISTERED_MACRO_DEFINITIONS or {}) do
		if definition.itemTypes then
			typeNames[#typeNames + 1] = definition.typeName
		end
	end
	table.sort(typeNames)

	for _, typeName in ipairs(typeNames) do
		AppendCategoryLines(lines, typeName, selection[typeName], candidates[typeName])
	end

	--[[
	    The custom definitions own their whole update and resolve their item
	    outside the ladder (the Hunter pet-food scan, the Rogue poison walk),
	    so they have no candidate list to show. Naming them keeps the report
	    honest about what it does and does not cover.
	]]
	local customNames = {}
	for _, definition in ipairs(ns.REGISTERED_CUSTOM_MACRO_DEFINITIONS or {}) do
		customNames[#customNames + 1] = definition.typeName
	end
	table.sort(customNames)

	if #customNames > 0 then
		lines[#lines + 1] = ""
		lines[#lines + 1] = "-- Resolved outside the ladder (no candidate ranking) --"
		for _, typeName in ipairs(customNames) do
			lines[#lines + 1] = string.format("%s: resolved by its own builder at macro-update time", typeName)
		end
		lines[#lines + 1] = string.format("Feed Pet current pick: %s", DescribeItem(ns.bestPetFoodID))
	end

	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Bag consumables and the gate each one meets --"
	AppendBagGates(lines)
	AppendUnknownConsumables(lines)

	return table.concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Readiness Report
--------------------------------------------------------------------------------

--[[
    The Readiness Report as it would print right now, without waiting for a
    ready check. Read-only: it asks the same probes the report asks and prints
    nothing to chat.

    The report has two silences that look identical from a chat window, "you
    are ready" and "it never ran", and only one of them is a bug. Rendering it
    on demand separates them in one button press, and the switch states below
    say which lines were even eligible to speak.

    Color escapes are stripped: reports are plain text, and a |cff pasted into
    a bug report is noise.
]]
local READINESS_SWITCHES = {
	"readinessFlask",
	"readinessWellFed",
	"readinessPetWellFed",
	"readinessScrolls",
	"readinessSoulstone",
	"readinessMainHandBuff",
	"readinessOffHandBuff",
	"readinessExpiring",
	"readinessHealthstone",
	"readinessManaGem",
	"readinessHealingPotion",
	"readinessManaPotion",
	"readinessBandages",
	"readinessDurability",
	"readinessSpec",
	"readinessPvP",
	"readinessQuestionableGear",
}

function ns:BuildReadinessDiagnosticReport()
	local lines = { GetClientHeader(), "" }

	local reports = ns.db and ns.db.global
	if not reports then
		lines[#lines + 1] = "Saved variables are not loaded yet."
		return table.concat(lines, "\n")
	end

	-- Both tables are needed: with no profile the report has nothing to say (ns.BuildReadinessLines).
	lines[#lines + 1] = string.format(
		"Report enabled: %s // profile loaded: %s",
		tostring(reports.readinessReportEnabled),
		YesNo(ns.db.profile)
	)
	--[[
	    The report hears READY_CHECK and PLAYER_ENTERING_WORLD only while its
	    switch is on (ns.SyncReadinessReportEvents, at login and from the
	    switch). The subscription itself is Core's own state, so this reads the
	    event's standing on this client; the Event Log shows each READY_CHECK
	    that arrives.
	]]
	local isEventValid = C_EventUtils and C_EventUtils.IsEventValid
	local listed = false
	for _, event in ipairs(ns.EVENT_NAMES or {}) do
		if event == "READY_CHECK" then
			listed = true
			break
		end
	end
	lines[#lines + 1] = string.format(
		"READY_CHECK valid on this client: %s // in the add-on's event list: %s // switch hook present: %s",
		isEventValid and YesNo(isEventValid("READY_CHECK")) or "n/a",
		YesNo(listed),
		YesNo(type(ns.SyncReadinessReportEvents) == "function")
	)
	-- Every report line is a print, which lands in the default chat frame whatever tab is showing.
	local chatFrame = _G.DEFAULT_CHAT_FRAME
	lines[#lines + 1] = string.format(
		"Prints to: %s // shown now: %s",
		tostring(chatFrame and chatFrame.GetName and chatFrame:GetName()),
		YesNo(chatFrame and chatFrame.IsVisible and chatFrame:IsVisible())
	)
	-- An arena drops the buff, expiring and missing-item clauses, and an arena or battleground the PvP entry.
	lines[#lines + 1] = string.format("Instance type: %s", tostring(select(2, IsInInstance())))
	--[[
	    Walking into a dungeon or raid prints the report once, a few seconds
	    after the loading screen and never on a reload; it stays quiet while
	    the remembered instance is still the one you're in. Leaving alive
	    forgets it, so a corpse run back in prints nothing.
	]]
	local instanceType = select(2, IsInInstance())
	lines[#lines + 1] = string.format(
		"Dungeon or raid entry: in one now %s (instance ID %s) // already printed for instance %s // dead or a ghost %s",
		YesNo(instanceType == "party" or instanceType == "raid"),
		tostring(select(8, GetInstanceInfo())),
		ns.ReadinessEnteredInstance and tostring(ns.ReadinessEnteredInstance()) or "not loaded",
		YesNo(UnitIsDeadOrGhost("player"))
	)
	-- A ready check can only start in a group; a dungeon or raid entry prints solo too.
	lines[#lines + 1] = string.format(
		"In group: %s // In raid: %s // Members: %d",
		tostring(IsInGroup()),
		tostring(IsInRaid()),
		GetNumGroupMembers() or 0
	)
	-- While aura data is restricted (Forever, mid-fight) a ready check prints nothing at all.
	lines[#lines + 1] = string.format("Aura data restricted now: %s", tostring(ns.AreAurasSecret()))

	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- What it would print now --"

	-- The report walks auras, and on Forever a restricted aura read throws.
	if ns.AreAurasSecret() then
		lines[#lines + 1] = "(aura data is restricted right now -- run this report again out of combat)"
	else
		-- A probe that throws must still leave a report, or this button shows nothing at all.
		local ok, body = pcall(ns.BuildReadinessLines, select(2, IsInInstance()) == "arena")
		if not ok then
			lines[#lines + 1] = "ERROR: " .. tostring(body)
		elseif not body then
			lines[#lines + 1] = "(nothing -- this character has nothing the report would name)"
		else
			lines[#lines + 1] = ns.L["READINESS_TITLE"]
			for _, line in ipairs(body) do
				lines[#lines + 1] = line
			end
		end

		--[[
		    The gates behind each line besides its own switch
		    (Readiness-Report.lua): a line whose gate is closed stays silent
		    even while what it checks is missing. Item lines stay silent before
		    the first bag scan, and count an ignored item as carried.
		]]
		local profile = ns.db.profile
		local okGates, gates = pcall(function()
			local mainHandMissing, offHandMissing = ns.GetMissingWeaponBuffs()
			-- The temporary enchants each hand carries now, as the weapon lines count them.
			local worn = ns.BuffDuty.ReadWeaponEnchants()
			local gemsCarried = 0
			for gemID in pairs(ns.MANA_GEMS) do
				gemsCarried = gemsCarried + (ns.scannedItemCounts[gemID] or 0)
			end
			local snapshot = ns.GetPlayerBuffSnapshot()
			-- A ticked type counts as covered by its own scroll buff or by any conflicting buff.
			local scrollCoverage = {}
			for scrollType, enabled in pairs(profile.scrollTypes or {}) do
				if enabled then
					local entry = snapshot.scrolls[scrollType]
					scrollCoverage[#scrollCoverage + 1] = string.format(
						"%s %s",
						tostring(scrollType),
						YesNo(entry and (entry.expiration or entry.conflictAmount))
					)
				end
			end
			table.sort(scrollCoverage)
			-- What each item line reads from the last scan: an ignored item counts as carried.
			local function Carried(typeName)
				local entry = ns.bestSelection and ns.bestSelection[typeName]
				if not entry then
					return "not scanned"
				end
				if entry.id then
					return tostring(entry.id)
				end
				return ns.scannedIgnoredTypes[typeName] and "only ignored ones" or "none"
			end
			local lowestPercent, lowestSlot
			for slot = 1, 19 do
				local current, maximum = GetInventoryItemDurability(slot)
				if current and maximum and maximum > 0 then
					local percent = current / maximum * 100
					if not lowestPercent or percent < lowestPercent then
						lowestPercent, lowestSlot = percent, slot
					end
				end
			end
			return {
				-- The report's own checks: each switch together with every gate the report puts on it.
				string.format(
					"Asked at all: Well Fed %s, Scrolls %s, Soulstone %s, Mana Gem %s",
					YesNo(ns.ReadinessAsksWellFed(profile, reports)),
					YesNo(ns.ReadinessAsksScrolls(profile, reports)),
					YesNo(ns.ReadinessAsksSoulstone(reports)),
					YesNo(ns.ReadinessAsksManaGem(reports))
				),
				-- Any Well Fed aura or pet food buff counts, however little of it is left.
				string.format(
					"Well Fed now: %s // pet food buff now: %s // scroll types covered: %s // scrolls in bags to use: %s",
					ExpirationText(snapshot.wellFedExpiration),
					ExpirationText(ns.GetPetFoodBuffExpiration()),
					#scrollCoverage > 0 and table.concat(scrollCoverage, ", ") or "(none ticked)",
					table.concat(ns.FindMissingScrolls(ns.scannedItemCounts, snapshot) or { "(none)" }, ", ")
				),
				-- An empty flask or elixir table reads as covered, so the Flask line stays silent.
				string.format(
					"Flask: TBC or later %s, has one %s, flask ids %d, elixir ids %d // Pet Well Fed: tracked %s",
					YesNo(ns.EXPANSION >= 2),
					YesNo(ns.HasFlaskOrElixirs()),
					CountKeys(ns.FLASK_BUFF_IDS),
					CountKeys(ns.ELIXIR_BUFF_IDS),
					YesNo(ns.ShouldTrackPetFood())
				),
				string.format(
					"Soulstone: Warlock %s, knows Create Soulstone %s, one up in the group %s, stones on cooldown %s",
					YesNo(ns.isWarlock),
					YesNo(ns.KnowsAny(ns.CONJURE_SPELLS.WarlockCreateSoulstone)),
					YesNo(ns.GroupHasSoulstone()),
					YesNo(ns.SoulstonesOnCooldown())
				),
				--[[
				    A Shaman in your party covers the main hand, except where weapon
				    enchants stack (Forever), where a hand your class keeps a poison
				    or imbue on wants two.
				]]
				string.format(
					"Weapon buffs missing: main hand %s, off hand %s // enchants on: main hand %d, off hand %d // enchants stack on this client %s // Shaman in party %s, covers the main hand %s",
					YesNo(mainHandMissing),
					YesNo(offHandMissing),
					#(worn[16] or {}),
					#(worn[17] or {}),
					YesNo(ns.WEAPON_ENCHANTS_STACK),
					YesNo(ns.PartyHasClass("SHAMAN")),
					YesNo(not ns.WEAPON_ENCHANTS_STACK and ns.PartyHasClass("SHAMAN"))
				),
				string.format(
					"Warlock in group (Healthstone) %s // knows Conjure Mana Gem %s // uses mana %s // talent tabs %s",
					YesNo(ns.GroupHasClass("WARLOCK")),
					YesNo(ns.KnowsAny(ns.CONJURE_SPELLS.MageCreateManaGem)),
					YesNo(ns.PlayerUsesMana()),
					tostring(ns.GetNumTalentTabs and ns.GetNumTalentTabs())
				),
				string.format(
					"Bags scanned: %s // categories with an ignored item: %s // Mana Gems carried: %d",
					YesNo(next(ns.bestSelection or {}) ~= nil),
					EnabledKeys(ns.scannedIgnoredTypes),
					gemsCarried
				),
				string.format(
					"Carried at the last scan: Healthstone %s, Health Potion %s, Mana Potion %s, Bandage %s",
					Carried("Healthstone"),
					Carried("Health Potion"),
					Carried("Mana Potion"),
					Carried("Bandage")
				),
				-- Expiring skips an aura whose whole duration fits inside the window.
				string.format(
					"Buffs inside the expiring window now: %d // lowest durability now: %s // slots under the threshold: %d",
					#ns.GetExpiringBuffs(reports.readinessExpiringThreshold or 0),
					lowestPercent and string.format("%.0f%% (slot %d)", lowestPercent, lowestSlot)
						or "(nothing damageable)",
					#ns.GetDamagedGear(reports.readinessDurabilityThreshold or 0)
				),
				string.format(
					"Non-combat gear worn now: %d // item ids on the non-combat list: %d",
					#ns.GetQuestionableEquipment(),
					CountKeys(ns.QUESTIONABLE_EQUIPMENT)
				),
				-- The spec reads nil until the talent data loads and the points nil when none are unspent; the line drops a nil.
				string.format(
					"Spec: %s // unspent talent points: %s // PvP flagged: %s",
					tostring(ns.GetCurrentSpecializationLabel()),
					tostring(ns.GetUnspentTalentPoints()),
					YesNo(ns.IsPvPFlagged())
				),
			}
		end)
		lines[#lines + 1] = ""
		lines[#lines + 1] = "-- Each line's other gates --"
		if okGates then
			for _, line in ipairs(gates) do
				lines[#lines + 1] = line
			end
		else
			lines[#lines + 1] = "ERROR: " .. tostring(gates)
		end
	end

	lines[#lines + 1] = ""
	lines[#lines + 1] = "-- Category switches --"
	for _, key in ipairs(READINESS_SWITCHES) do
		lines[#lines + 1] = string.format("[%s] %s", reports[key] and "ON " or "   ", key)
	end
	-- Damaged Gear names a slot only under the durability percent, Expiring a buff only inside the window.
	lines[#lines + 1] = string.format(
		"Thresholds: durability under %s%% // expiring within %s s",
		tostring(reports.readinessDurabilityThreshold),
		tostring(reports.readinessExpiringThreshold)
	)

	local text = table.concat(lines, "\n")
	-- Item links (Damaged / Non-Combat Gear) survive the color strip; escaping them makes the paste plain text.
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|", "||"))
end

--------------------------------------------------------------------------------
-- Name Lookups
--------------------------------------------------------------------------------

--[[
    A conjure row's name as the macros' /cast line writes it (Smart-Spell.lua's
    CastName): a row carrying a rank number adds the client's own rank text, so
    the name is right in every locale.
]]
local function ConjureCastName(row)
	local name = C_Spell.GetSpellName(row[1])
	if not name then
		return nil
	end
	if row[3] then
		local subtext = C_Spell.GetSpellSubtext(row[1])
		if subtext and subtext ~= "" then
			return name .. "(" .. subtext .. ")"
		end
	end
	return name
end

local function SortedKeys(tbl)
	local keys = {}
	for key in pairs(tbl or {}) do
		keys[#keys + 1] = key
	end
	table.sort(keys, function(a, b)
		return tostring(a) < tostring(b)
	end)
	return keys
end

--[[
    Every record Consumable Macros shows or matches by the name this client gives it,
    for the Localization tab's Game Names report, each read through the call
    its feature makes. A record this client's folder doesn't carry has a nil id
    and gets no row. Spells and items load late, so their rows add request,
    which the report calls and polls. The Blizzard UI labels are globals, so
    each one's id is its own name; the reputation standings come in the
    player's gender, as the Restock List's column shows them.
]]
local nameLookups = {}

local function AddLookup(constant, kind, id, lookup, request)
	if id ~= nil then
		nameLookups[#nameLookups + 1] =
			{ constant = constant, kind = kind, id = id, lookup = lookup, request = request }
	end
end

local function AddSpellLookup(constant, spellID, lookup)
	AddLookup(constant, "spell", spellID, lookup or function()
		return C_Spell.GetSpellName(spellID)
	end, function()
		C_Spell.RequestLoadSpellData(spellID)
	end)
end

local function AddItemLookup(constant, itemID, lookup)
	AddLookup(constant, "item", itemID, lookup or function()
		return (C_Item.GetItemInfo(itemID))
	end, function()
		C_Item.RequestLoadItemDataByID(itemID)
	end)
end

local function AddUiLabel(constant, lookup)
	AddLookup(constant, "uiLabel", constant, lookup or function()
		return _G[constant]
	end)
end

-- Spells cast or named by their own constant: the stealths, Cannibalize, the pet and Druid form spells.
for _, constant in ipairs({
	"CALL_PET_SPELL_ID",
	"CANNIBALIZE_SPELL_ID",
	"DISMISS_PET_SPELL_ID",
	"DRUID_BEAR_FORM_SPELL_ID",
	"DRUID_CAT_FORM_SPELL_ID",
	"DRUID_DIRE_BEAR_FORM_SPELL_ID",
	"FEED_PET_SPELL_ID",
	"MEND_PET_SPELL_ID",
	"POISONS_SPELL_ID",
	"RANK_SWAP_SAMPLE_SPELL_ID",
	"RAPID_REGENERATION_SPELL_ID",
	"REVIVE_PET_SPELL_ID",
	"SHADOWMELD_SPELL_ID",
	"STEALTH_SPELL_ID",
}) do
	AddSpellLookup(constant, ns[constant])
end
AddSpellLookup("WELL_FED_SPELL_ID", ns.WELL_FED_SPELL_ID, ns.GetWellFedName)

-- The spells the "you don't know <spell>" tips name (Runtime.lua).
for _, key in ipairs(SortedKeys(ns.MISSING_SPELL_MESSAGE_IDS)) do
	AddSpellLookup("MISSING_SPELL_MESSAGE_IDS." .. key, ns.MISSING_SPELL_MESSAGE_IDS[key])
end

-- Every conjure rank, as the /cast line names it.
for _, listName in ipairs(SortedKeys(ns.CONJURE_SPELLS)) do
	for index, row in ipairs(ns.CONJURE_SPELLS[listName]) do
		AddSpellLookup(string.format("CONJURE_SPELLS.%s[%d]", listName, index), row[1], function()
			return ConjureCastName(row)
		end)
	end
end

--[[
    The skill lines the profession gates find in the skill list on Era and TBC
    (Scanner-Character.lua), First Aid through the accessor the options read.
]]
AddLookup("FIRST_AID_SKILL_LINE_ID", "skillLine", ns.FIRST_AID_SKILL_LINE_ID, ns.GetFirstAidName)
for _, constant in ipairs({ "ALCHEMY_SKILL_LINE_ID", "ENGINEERING_SKILL_LINE_ID", "FISHING_SKILL_LINE_ID" }) do
	local skillLineID = ns[constant]
	AddLookup(constant, "skillLine", skillLineID, function()
		return C_TradeSkillUI.GetTradeSkillDisplayName(skillLineID)
	end)
end

-- The Class & Race panel's headers.
for _, constant in ipairs({ "NIGHT_ELF_RACE_ID", "TROLL_RACE_ID", "UNDEAD_RACE_ID" }) do
	local raceID = ns[constant]
	AddLookup(constant, "race", raceID, function()
		local info = C_CreatureInfo.GetRaceInfo(raceID)
		return info and info.raceName
	end)
end
for _, classToken in ipairs({ "DRUID", "HUNTER", "ROGUE" }) do
	AddLookup("LOCALIZED_CLASS_NAMES_MALE." .. classToken, "class", classToken, function()
		return LOCALIZED_CLASS_NAMES_MALE[classToken]
	end)
end

AddItemLookup("DEMONIC_RUNE_ITEM_ID", ns.DEMONIC_RUNE_ITEM_ID)
AddItemLookup("DARK_RUNE_ITEM_ID", ns.DARK_RUNE_ITEM_ID)
AddItemLookup("BIG_BEAR_MEAT_ITEM_ID", ns.BIG_BEAR_MEAT_ITEM_ID)
AddItemLookup("OILY_BLACKMOUTH_ITEM_ID", ns.OILY_BLACKMOUTH_ITEM_ID)
for _, itemID in ipairs(SortedKeys(ns.PET_BUFF_FOODS)) do
	AddItemLookup(string.format("PET_BUFF_FOODS[%d]", itemID), itemID)
end
for _, groupID in ipairs(SortedKeys(ns.POISON_GROUP_BASE_ITEMS)) do
	AddItemLookup(
		string.format("POISON_GROUP_BASE_ITEMS[%s]", tostring(groupID)),
		ns.POISON_GROUP_BASE_ITEMS[groupID],
		function()
			return ns.GetPoisonGroupName(groupID)
		end
	)
end

--[[
    The staples window's rows named by an item rather than a label. Which tier
    names the row follows the character's level and list, so every tier item of
    the category's ladder gets a row, each once, and the report checks every name
    the window can show for any character. A ladder this client carries no tiers
    for adds nothing. Every other ladder's tiers follow, each item once: the
    staples tooltip, the upgrade chat lines and the Upgrade Example name them.
    So does the reminders' Example, by ns.SAMPLE_RESTOCK_ITEM_ID.
]]
local tierSeen = {}
for _, category in ipairs(ns.GetStarterCategories()) do
	if not category.label then
		for index, tier in ipairs(category.chain.tiers) do
			local itemID = tier[2]
			if not tierSeen[itemID] then
				tierSeen[itemID] = true
				AddItemLookup(string.format("STARTER_LIST_CATEGORIES.%s[%d]", category.key, index), itemID)
			end
		end
	end
end
for chainIndex, chain in ipairs(ns.CONSUMABLE_UPGRADE_CHAINS or {}) do
	for tierIndex, tier in ipairs(chain.tiers) do
		local itemID = tier[2]
		if not tierSeen[itemID] then
			tierSeen[itemID] = true
			AddItemLookup(string.format("CONSUMABLE_UPGRADE_CHAINS[%d].tiers[%d]", chainIndex, tierIndex), itemID)
		end
	end
end
AddItemLookup("SAMPLE_RESTOCK_ITEM_ID", ns.SAMPLE_RESTOCK_ITEM_ID)

-- The Readiness Report Example's non-combat gear: the lowest item id on the list.
local firstQuestionableID
for itemID in pairs(ns.QUESTIONABLE_EQUIPMENT or {}) do
	if not firstQuestionableID or itemID < firstQuestionableID then
		firstQuestionableID = itemID
	end
end
AddItemLookup(string.format("QUESTIONABLE_EQUIPMENT[%s]", tostring(firstQuestionableID)), firstQuestionableID)

--[[
    Blizzard UI labels the add-on shows (the weapon slots, the scroll stats, the
    pop-up buttons, the macro tab the macros-ready message names) and the error
    texts its handlers match a UI_ERROR_MESSAGE against, and UNKNOWNOBJECT,
    which marks a character name not yet known.
]]
for _, constant in ipairs({
	"GENERAL_MACROS",
	"MAINHANDSLOT",
	"SECONDARYHANDSLOT",
	"SPELL_STAT1_NAME",
	"SPELL_STAT2_NAME",
	"SPELL_STAT3_NAME",
	"SPELL_STAT4_NAME",
	"SPELL_STAT5_NAME",
	"YES",
	"NO",
	"CANCEL",
	"ERR_ITEM_WRONG_ZONE",
	"SPELL_FAILED_TARGETS_DEAD",
	"UNKNOWNOBJECT",
}) do
	AddUiLabel(constant)
end
for _, standing in ipairs(ns.REPUTATION_STANDINGS) do
	if standing.value > 0 then
		AddUiLabel("FACTION_STANDING_LABEL" .. standing.value, function()
			return ns.GetStandingLabel(standing.value)
		end)
	end
end

ns.AppendDiagnosticRows(ns.DIAGNOSTIC_NAME_LOOKUPS, nameLookups)

-- Shared with Message Length (Message-Length-Macros-for-Consumables.lua), which writes the same /cast names.
ns.DiagnosticConjureCastName = ConjureCastName
ns.DiagnosticSortedKeys = SortedKeys

--------------------------------------------------------------------------------
-- Validate Data Sources
--------------------------------------------------------------------------------

--[[
    One entry per data file, and one report row per entry on the Data tab
    (Diagnostics/Diagnostics-Kit.lua). Each entry's label is the
    table-name part of its file name, so ns.DataSourceFileName can name the
    file this client's folder built. Each source names the static table on ns
    and its kind: "spell" or "item" for ids the client can look up, "other"
    for ids no client API reads, which report their row count. Ids are reached
    through rowId(key, row) over the table's pairs, or through collect(tbl)
    for a table not keyed by the id it holds, which returns { id, key, row }
    entries, each id once. Adding a data file adds an entry here, and the
    panel and the validator pick it up with no second list.
]]
local function KeyIsId(key)
	return key
end

local function KeyValue(key)
	return key
end

-- walk(tbl, add) calls add(id, key, row) per id found; duplicates are kept once.
local function Collector(walk)
	return function(tbl)
		local entries, seen = {}, {}
		walk(tbl, function(id, key, row)
			if id ~= nil and not seen[id] then
				seen[id] = true
				entries[#entries + 1] = { id = id, key = key, row = row }
			end
		end)
		return entries
	end
end

local CollectValues = Collector(function(tbl, add)
	for key, id in pairs(tbl) do
		add(id, key, id)
	end
end)

-- One field of every row, by index for row arrays and by name for keyed rows.
local function CollectColumn(field)
	return Collector(function(tbl, add)
		for key, row in pairs(tbl) do
			add(row[field], key, row)
		end
	end)
end

-- Every item id in FISHING_GEAR, whose slots (head, feet, legs) each hold rows keyed by item id.
local CollectGearSlotItems = Collector(function(slots, add)
	for _, pieces in pairs(slots) do
		for itemId in pairs(pieces) do
			add(itemId, itemId, pieces)
		end
	end
end)

-- Every id in a table whose values are lists of ids.
local CollectListValues = Collector(function(tbl, add)
	for key, list in pairs(tbl) do
		for _, id in ipairs(list) do
			add(id, key, list)
		end
	end
end)

-- The scroll ladders Restocker-Upgrade.lua adds come from the scroll data, which has a source of its own.
local CollectUpgradeTierItems = Collector(function(chains, add)
	for index, chain in ipairs(chains) do
		if chain.kind ~= "scroll" then
			for _, tier in ipairs(chain.tiers) do
				add(tier[2], index, tier)
			end
		end
	end
end)

local CollectRecipeReagents = Collector(function(recipes, add)
	for index, recipe in ipairs(recipes) do
		for _, reagent in ipairs(recipe[2]) do
			add(reagent[1], index, reagent)
		end
	end
end)

local function CollectScrollColumn(field)
	return Collector(function(scrollData, add)
		for scrollType, data in pairs(scrollData) do
			for _, row in ipairs(data.items) do
				add(row[field], scrollType, row)
			end
		end
	end)
end

local CollectScrollConflictSpells = Collector(function(scrollData, add)
	for scrollType, data in pairs(scrollData) do
		for spellID in pairs(data.conflictSpells) do
			add(spellID, scrollType, data)
		end
	end
end)

local CollectConjureSpells = Collector(function(conjureSpells, add)
	for listName, spellList in pairs(conjureSpells) do
		for _, entry in ipairs(spellList) do
			add(entry[1], listName, entry)
		end
	end
end)

--[[
    Game-IDs-{Game}.lua's single-id constants hold the id itself rather than a
    table, so each kind's constants are validated by name through these lists:
    the collect reads ns[name], and DATA_CONSTANT names the constant on its row.
]]
ns.DIAGNOSTIC_SPELL_ID_CONSTANTS = {
	"BLOODRAGE_SPELL_ID",
	"CALL_PET_SPELL_ID",
	"CANNIBALIZE_SPELL_ID",
	"DISMISS_PET_SPELL_ID",
	"DRINK_SPELL_ID",
	"DRUID_BEAR_FORM_SPELL_ID",
	"DRUID_CAT_FORM_SPELL_ID",
	"DRUID_DIRE_BEAR_FORM_SPELL_ID",
	"FEED_PET_SPELL_ID",
	"FOOD_SPELL_ID",
	"GLOBAL_COOLDOWN_SPELL_ID",
	"GOBLIN_ENGINEER_SPELL_ID",
	"MEND_PET_SPELL_ID",
	"POISONS_SPELL_ID",
	"RANK_SWAP_SAMPLE_SPELL_ID",
	"RAPID_REGENERATION_SPELL_ID",
	"REVIVE_PET_SPELL_ID",
	"SHADOWMELD_SPELL_ID",
	"SHOOT_SPELL_ID",
	"STEALTH_SPELL_ID",
	"WELL_FED_SPELL_ID",
}

ns.DIAGNOSTIC_ITEM_ID_CONSTANTS = {
	"BIG_BEAR_MEAT_ITEM_ID",
	"COMPREHENSION_SCROLL_ITEM_ID",
	"DARK_RUNE_ITEM_ID",
	"DEMONIC_RUNE_ITEM_ID",
	"HEARTHSTONE_ITEM_ID",
	"OILY_BLACKMOUTH_ITEM_ID",
	"SAMPLE_RESTOCK_ITEM_ID",
}

--[[
    The IDs no lookup kind reads: Game Names checks the skill lines' and the
    races' names instead, the Imp's creature family is checked there by
    name too, the Call Pet flyout's is counted only, and
    SOD_FIRST_SPELL_ID is a threshold, the lowest spell ID the season's
    abilities use, not one spell.
]]
ns.DIAGNOSTIC_OTHER_ID_CONSTANTS = {
	"ALCHEMY_SKILL_LINE_ID",
	"CALL_PET_FLYOUT_ID",
	"COMPREHENSION_SKILL_LINE_ID",
	"ENGINEERING_SKILL_LINE_ID",
	"FIRST_AID_SKILL_LINE_ID",
	"FISHING_SKILL_LINE_ID",
	"IMP_CREATURE_FAMILY_ID",
	"NIGHT_ELF_RACE_ID",
	"SOD_FIRST_SPELL_ID",
	"TROLL_RACE_ID",
	"UNDEAD_RACE_ID",
}

local CollectConstants = Collector(function(names, add)
	for _, name in ipairs(names) do
		add(ns[name], name, name)
	end
end)

local CONSTANT_COLUMN = { "DATA_CONSTANT", KeyValue }

ns.AppendDiagnosticRows(ns.DIAGNOSTIC_DATA_SOURCES, {
	-- { label, sources = { { table, kind, rowId or collect, dataColumns } } }
	{
		label = "Bandages",
		sources = { { table = "BANDAGES", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Conjure-Spells",
		sources = {
			{ table = "CONJURE_SPELLS", kind = "spell", collect = CollectConjureSpells },
			{ table = "MISSING_SPELL_MESSAGE_IDS", kind = "spell", collect = CollectValues },
		},
	},
	{
		label = "Conjured-Items",
		sources = {
			{ table = "CONJURED_ITEM_IDS_BY_SPELL", kind = "spell", rowId = KeyIsId },
			{ table = "CONJURED_ITEM_IDS_BY_SPELL", kind = "item", collect = CollectListValues },
		},
	},
	{
		label = "Consumable-Upgrade-Paths",
		sources = { { table = "CONSUMABLE_UPGRADE_CHAINS", kind = "item", collect = CollectUpgradeTierItems } },
	},
	{
		label = "Elixirs",
		sources = {
			{ table = "FLASK_BUFF_IDS", kind = "spell", rowId = KeyIsId },
			{ table = "ELIXIR_BUFF_IDS", kind = "spell", rowId = KeyIsId },
		},
	},
	{
		label = "Explosives",
		sources = {
			{ table = "EXPLOSIVES", kind = "item", rowId = KeyIsId },
			{ table = "EXPLOSIVES", kind = "spell", collect = CollectColumn(4) },
		},
	},
	{
		label = "Fishing",
		sources = {
			{ table = "FISHING_POLES", kind = "item", rowId = KeyIsId },
			{ table = "FISHING_LURES", kind = "item", rowId = KeyIsId },
			{ table = "FISHING_GEAR", kind = "item", collect = CollectGearSlotItems },
			{ table = "FISHING_GLOVE_ENCHANT_IDS", kind = "other" },
			{ table = "FISHING_FOODS", kind = "item", rowId = KeyIsId },
			{ table = "FISHING_WELL_FED_BUFF_IDS", kind = "spell", rowId = KeyIsId },
		},
	},
	{
		label = "Food-and-Water",
		sources = { { table = "FOOD_AND_WATER", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Game-IDs",
		sources = {
			{
				table = "DIAGNOSTIC_SPELL_ID_CONSTANTS",
				kind = "spell",
				collect = CollectConstants,
				dataColumns = { CONSTANT_COLUMN },
			},
			{
				table = "DIAGNOSTIC_ITEM_ID_CONSTANTS",
				kind = "item",
				collect = CollectConstants,
				dataColumns = { CONSTANT_COLUMN },
			},
			{ table = "PET_BUFF_FOODS", kind = "item", rowId = KeyIsId },
			{ table = "PET_BUFF_FOODS", kind = "spell", collect = CollectColumn(1) },
			{ table = "DIAGNOSTIC_OTHER_ID_CONSTANTS", kind = "other" },
			{ table = "CANNIBALIZE_CREATURE_TYPE_IDS", kind = "other" },
		},
	},
	{
		label = "Healthstones",
		sources = { { table = "HEALTHSTONES", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Macro-Default-Items",
		sources = { { table = "MACRO_DEFAULT_ITEM_IDS", kind = "item", collect = CollectValues } },
	},
	{
		label = "Mana-Gems",
		sources = {
			{ table = "MANA_GEMS", kind = "item", rowId = KeyIsId },
			{ table = "MANA_RUNES", kind = "item", rowId = KeyIsId },
		},
	},
	{
		label = "Pet-Foods",
		sources = { { table = "PET_FOOD_DATA", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Poison-Recipes",
		sources = {
			{ table = "POISON_RECIPES", kind = "item", collect = CollectColumn(1) },
			{ table = "POISON_RECIPES", kind = "item", collect = CollectRecipeReagents },
		},
	},
	{
		label = "Poisons",
		sources = {
			{ table = "POISON_DATA", kind = "item", rowId = KeyIsId },
			{ table = "POISON_GROUP_BASE_ITEMS", kind = "item", collect = CollectValues },
		},
	},
	{
		label = "Potions",
		sources = {
			{ table = "POTIONS", kind = "item", rowId = KeyIsId },
			{ table = "POTION_SIDE_EFFECTS", kind = "item", rowId = KeyIsId },
		},
	},
	{
		label = "Questionable-Equipment",
		sources = { { table = "QUESTIONABLE_EQUIPMENT", kind = "item", rowId = KeyIsId } },
	},
	{
		label = "Scrolls",
		sources = {
			{ table = "SCROLL_DATA", kind = "item", collect = CollectScrollColumn(1) },
			{ table = "SCROLL_DATA", kind = "spell", collect = CollectScrollColumn(2) },
			{ table = "SCROLL_DATA", kind = "spell", collect = CollectScrollConflictSpells },
		},
	},
	{
		label = "Soulstones",
		sources = {
			{ table = "SOULSTONES", kind = "item", rowId = KeyIsId },
			{ table = "SOULSTONE_BUFF_SPELL_IDS", kind = "spell", collect = CollectValues },
		},
	},
	{
		label = "Well-Fed-Buffs",
		sources = {
			{ table = "WELL_FED_BUFF_IDS", kind = "spell", rowId = KeyIsId },
			{ table = "WELL_FED_ICON_IDS", kind = "other" },
		},
	},
})
