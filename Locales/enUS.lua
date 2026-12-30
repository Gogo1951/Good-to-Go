local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "enUS", true)
if not L then
	return
end

--------------------------------------------------------------------------------
-- Brand
--------------------------------------------------------------------------------

--[[
    The add-on has two names. ADDON_TITLE, the full name, is for anywhere
    the add-on is talked about; ADDON_SHORT_NAME is for the front of every
    chat print ("GtG // ..."), window titles ("Restock List // GtG"),
    tooltip and menu lines, and the end of every sent message
    ("... // GtG"). Both are proper nouns and stay as written in every
    locale, as does the full name inside any sentence below.
]]
L["ADDON_TITLE"] = "Good to Go"
L["ADDON_SHORT_NAME"] = "GtG"

L["CHAT_LOADED"] =
	"Version %s. Settings (including the option to disable this message) are under Options > AddOns > Good to Go. Enjoying this add-on? Tell a friend, Favorite it on CurseForge, or Star it on GitHub. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Help Good to Go Level Up"
L["OPTIONS_LEVEL_UP_THANKS"] = "Thanks for choosing Good to Go!"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Bandage"
L["MACRO_EXPLOSIVES"] = "- Explosives"
L["MACRO_FEED_PET"] = "- Feed Pet"
L["MACRO_FISHING_LURE"] = "- Fishing Lure"
L["MACRO_FOOD"] = "- Food"
L["MACRO_HEALTH_POTION"] = "- Health Potion"
L["MACRO_HEALTHSTONE"] = "- Healthstone"
L["MACRO_MANA_GEM"] = "- Mana Gem"
L["MACRO_MANA_POTION"] = "- Mana Potion"
L["MACRO_POISONS"] = "- Poisons"
L["MACRO_SOULSTONE"] = "- Soulstone"
L["MACRO_WATER"] = "- Water"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s and %s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s, and %s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s or %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s, or %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "And %d more."
--[[
    A name with a detail after it: a Spellbook note and its settings ("Target (Mouseover, Self)"), a pet and
    its owner, a spell and its rank in Rank Watch ("[Arcane Intellect] (Rank 3)"), a beast and its level or
    level range in Pet What's Next? ("Forest Spider (5-6)"), or the Readiness Report's main talent tree and
    its point spread ("Frost (0/11/40)").
]]
L["NAME_WITH_DETAIL_FORMAT"] = "%s (%s)"
-- The decimal mark in a number the code prints, such as the Readiness Report's 2.5-minute choice.
L["DECIMAL_SEPARATOR"] = "."
-- Removes another character from the add-on, on the Inventory Report page and in Currency Replenish's menu; the confirm's %s is the character's name.
L["REMOVE_CHARACTER"] = "Remove Character"
L["REMOVE_CHARACTER_CONFIRM"] =
	"Remove %s?\n\nTheir items, their gold, and their Restock List choice are cleared everywhere in Good to Go. Logging in on them adds them again."

--------------------------------------------------------------------------------
-- Pet Diets
--------------------------------------------------------------------------------

--[[
    Diet names as returned by the pet diet reader, which is localized. These
    values MUST match the client's strings exactly (verify in-game with a pet
    out: /dump GetPetFoodTypes() on Era and TBC,
    /dump C_PetInfo.GetPetFoodTypes() on Forever). Used to build
    ns.PET_DIET_MAP in Data/Data.lua.

    They are ALSO the food checkbox labels in the staples pop-up, so they
    read as ordinary labels while carrying that hard constraint. Translate them
    as the client's own diet words, never as the nicer label they look like --
    a locale that "improves" one here stops matching that client's strings and
    silently breaks pet-food selection for everyone playing in it.
]]

L["DIET_BREAD"] = "Bread"
L["DIET_CHEESE"] = "Cheese"
L["DIET_FISH"] = "Fish"
L["DIET_FRUIT"] = "Fruit"
L["DIET_FUNGUS"] = "Fungus"
L["DIET_MEAT"] = "Meat"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"Looks like you found a bug! %s (%s) can't be used in %s > %s (%s). Please report this so we can get it fixed. Thanks! %s"
L["MESSAGE_NO_ITEM"] = "No suitable %s found in your bags."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"Some Good to Go macros couldn't be created because your macro slots are full. Free up a slot by deleting macros you no longer use, or turn off any Good to Go macros you don't need under Options > AddOns > Good to Go > Consumable Macros."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"Your macros are ready. Type %s, open the %s tab, and drag - Food, - Water, and the rest onto your action bars."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s is now on this character's Ignore List."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s is no longer on this character's Ignore List."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "Cleared 1 item from this character's Ignore List."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "Cleared %d items from this character's Ignore List."

L["CHAT_OPTIONS_IN_COMBAT"] = "As a safety precaution, the Options Interface cannot be opened during combat."

--------------------------------------------------------------------------------
-- Readiness Report
--------------------------------------------------------------------------------

--[[
    Printed when a ready check starts, as a header plus up to three lines. Each
    line is a set of "Label: a, b, c" clauses joined by ". ", and every part of
    it is dropped when it has nothing to say -- a clean character prints nothing
    at all. READINESS_ALL_CLEAR is only for a report the player asks for.

    The joins are keys of their own so a locale can use its own punctuation:
    READINESS_CLAUSE_FORMAT puts a clause's label before its items, the items
    are joined with LIST_SEPARATOR, and the clauses with
    READINESS_CLAUSE_SEPARATOR.
]]

L["READINESS_TITLE"] = "Readiness Report"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "Nothing to fix. You're ready."
L["READINESS_AURAS_HIDDEN"] = "The game hides buffs from add-ons here, so the report can't check them."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Missing Buffs:"
L["READINESS_EXPIRING"] = "Expiring Soon:"
L["READINESS_MISSING_ITEMS"] = "Missing Items:"
L["READINESS_DAMAGED_GEAR"] = "Damaged Gear:"
L["READINESS_CHARACTER"] = "Character:"
L["READINESS_QUESTIONABLE_GEAR"] = "Non-Combat Gear Equipped:"

--[[
    What the report calls each thing. The Readiness Report panel labels its
    switches with these same keys, so a switch names exactly the line it
    controls; a switch whose line is a client name (Main Hand, Off Hand)
    reads that same client name.
    Well Fed, Main Hand and Off Hand are the client's own names (the buff,
    MAINHANDSLOT and SECONDARYHANDSLOT), so they have no keys here, and
    READINESS_PET_FORMAT puts Well Fed in the pet's line (%s is that name).

    Deliberately its own set rather than the shared LABEL_* keys the macro
    messages use: those name an item you are being offered ("Health Potion"),
    these name a gap in your preparation ("Healing Potion"), and the two want
    to be reworded independently.
]]
L["READINESS_FLASK"] = "Flask or 2x Elixirs"
L["READINESS_PET_FORMAT"] = "%s (Pet)"
L["READINESS_SCROLLS"] = "Scrolls"
L["READINESS_SOULSTONE"] = "Soulstone Inactive"
L["READINESS_HEALTHSTONE"] = "Healthstone"
L["READINESS_MANA_GEM"] = "Mana Gem"
L["READINESS_HEALING_POTION"] = "Healing Potion"
L["READINESS_MANA_POTION"] = "Mana Potion"
L["READINESS_BANDAGES"] = "Bandages"
L["READINESS_PVP_ON"] = "PvP Flagged"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d min"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s under 1 min"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 Unspent Talent Point"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d Unspent Talent Points"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "You don't currently have any food that is useful for your pet."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "You don't currently know %s, %s, %s, or %s."
L["TIP_NO_HAND_POISON"] = "You're out of the selected poison for this weapon."
L["FISHING_ALL_SET"] = "You're all set to fish."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "You don't currently know %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "No %s in your bags. Right-Click %s to conjure more."
L["TIP_EMPTY_CREATE"] = "No %s in your bags. Right-Click %s to create one."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    In every *_FORMAT key below that names the buff, %s is the client's name
    for "Well Fed". Buff Duty's mini-map block takes its title and description
    from TAB_BUFF_DUTY and BUFF_DUTY_DESCRIPTION.
]]

--[[
    The heading over the food the Food macro eats, at the top of the mini-map
    menu, with the item on the row beneath; with nothing to show,
    MINIMAP_NO_FOOD takes the item's row.
]]
L["MINIMAP_BEST_FOOD"] = "Current Food"
L["MINIMAP_NO_FOOD"] = "No food in your bags the Food macro can use."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "Ignore List"
L["MINIMAP_IGNORE_LIST_NOTE"] = "Click an item to take it off the list."
L["MENU_IGNORE"] = "Ignore"
L["MENU_CLEAR_IGNORE"] = "Clear Ignore List"

--[[
    The orders inside the mini-map menu's Restocker block, while it's on: one
    item per row, up to eight, then MENU_MORE. An order is one Restock List row
    with Buy switched on that is still short in your bags.

    ITEM_COUNT is the right-hand value of a listed row: { have, wanted }, the
    ratio RESTOCKER_REMINDER_ITEM prints. Wordless, so there is nothing to
    translate, but a key anyway for the same reason that one is.

    STOCKED takes the place of the rows, in green, when nothing at all is
    short, on a wrapping line of its own, so it can be a full sentence. EMPTY
    is the line when the list holds nothing at all, which is not the same as
    being stocked, and NOTHING_LOW the line when rows are short but none is
    under the Low Means Under threshold.
]]
L["MINIMAP_RESTOCKER_ITEM_COUNT"] = "%d / %d"
L["MINIMAP_RESTOCKER_STOCKED"] = "Congratulations, you're fully stocked up!"
L["MINIMAP_RESTOCKER_EMPTY"] = "Your list is empty. Open it to pick staples or add items."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "Nothing is low or out."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "Buys and banks the items on your list."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "Print Readiness Report"
L["MENU_OPTIONS"] = "GtG Options"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "Paused"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] = "Paused until you join a group, log in again, reload, or click Toggle."
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "Hidden"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] = "Off for this class. Check it under Classes in All Buff Duty Settings."
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] = "Hidden here. %s is unchecked under When to Show in All Buff Duty Settings."
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	"Hidden here. %s is set to In Instance under When to Show in All Buff Duty Settings."

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"Set When to Offer and Refresh Under on the Self-Buffs page in All Buff Duty Settings."

--------------------------------------------------------------------------------
-- Class Notes
--------------------------------------------------------------------------------

--[[
    The mini-map menu's [Class] Macros flyout, and one macro's worth under a
    consumable macro's tooltip on the Spellbook page. MENU_CLASS_MACROS, with
    the UI Labels, titles the flyout with the client's name for the player's
    class. The items the class's own macros will use (a Hunter's pet food, a
    Rogue's two poisons) list under that title in the menu, each beside the
    client's slot name or LABEL_PET_FOOD.
]]

--[[
    A group is the macro's name, then one row per click: in the menu's flyout,
    what it does on the left and the click on the right; under a Spellbook
    tooltip, the other way round. Neither side wraps, so each stays a few
    words. A spell the row casts is named by the client (Mend Pet, Ritual of
    Refreshment, Ritual of Souls) and has no key here, and a plain click
    reuses MENU_CLICK_LEFT, MENU_CLICK_RIGHT or MENU_CLICK_MIDDLE.
]]
L["NOTE_MACRO_FEED_PET"] = "Feed Pet Macro"
L["NOTE_MACRO_FOOD_WATER"] = "Food & Water Macros"
L["NOTE_MACRO_MANA_GEM"] = "Mana Gem Macro"
L["NOTE_MACRO_HEALTHSTONE"] = "Healthstone Macro"
L["NOTE_MACRO_BANDAGE"] = "Bandage Macro"
L["NOTE_MACRO_HEALTH_POTION"] = "Health Potion Macro"
L["NOTE_MACRO_MANA_POTION"] = "Mana Potion Macro"
L["NOTE_MACRO_FOOD"] = "Food Macro"
L["NOTE_MACRO_WATER"] = "Water Macro"
L["NOTE_MACRO_SOULSTONE"] = "Soulstone Macro"
L["NOTE_MACRO_POISONS"] = "Poisons Macro"
L["NOTE_MACRO_EXPLOSIVES"] = "Explosives Macro"
L["NOTE_MACRO_FISHING_LURE"] = "Fishing Lure Macro"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Call, Feed, or Revive"
L["NOTE_PET_MEND_CLICK"] = "Right-Click, or in Combat"
L["NOTE_HOLD_SHIFT"] = "Hold Shift"
L["NOTE_PET_FORCE_REVIVE"] = "Force Revive"
L["NOTE_HOLD_CONTROL"] = "Hold Ctrl"
L["NOTE_PET_DISMISS"] = "Dismiss"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Conjure"
L["NOTE_CREATE"] = "Create"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Right-Click Again"
L["NOTE_CONJURE_LOWER_RANK"] = "Conjure Lower Rank"
L["NOTE_CREATE_LOWER_RANK"] = "Create Lower Rank"
L["NOTE_MAGE_TARGET_LEVEL"] = "Target a lower-level player to conjure for their level."
L["NOTE_WARLOCK_TARGET_LEVEL"] = "Target a lower-level player to create one for their level."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "Apply to Off Hand"
L["NOTE_APPLY_MAIN_HAND"] = "Apply to Main Hand"
L["NOTE_OPEN_POISONS_WINDOW"] = "Open Poisons Window"
L["NOTE_POISONS_REPLACED"] = "Replaces old poisons automatically."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Bandage"
L["LABEL_EXPLOSIVE"] = "Explosive"
L["LABEL_FOOD"] = "Food"
L["LABEL_HEALTH_POTION"] = "Health Potion"
L["LABEL_HEALTHSTONE"] = "Healthstone"
L["LABEL_MANA_GEM"] = "Mana Gem"
L["LABEL_MANA_POTION"] = "Mana Potion"
L["LABEL_PET_FOOD"] = "Pet Food"
L["LABEL_POISON"] = "Poison"
L["LABEL_SOULSTONE"] = "Soulstone"
L["LABEL_WATER"] = "Water"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "Toggle"
L["MENU_OPEN"] = "Open"
L["MENU_CLOSE"] = "Close"
L["MENU_CLICK_LEFT"] = "Left-Click"
L["MENU_CLICK_RIGHT"] = "Right-Click"
L["MENU_CLICK_MIDDLE"] = "Middle-Click"

-- The words on the right of a block's title.
L["MENU_ON"] = "On"
L["MENU_OFF"] = "Off"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "%d more"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "More Features"
L["MENU_FEATURE_COUNT_ON"] = "%d On"
L["MENU_FEATURE_COUNT_OFF"] = "%d Off"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "One-click macros for every spell, kept up to date."
L["MENU_OPEN_SPELLBOOK"] = "Open Enhanced Spellbook"
L["MENU_CLOSE_SPELLBOOK"] = "Close Enhanced Spellbook"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "No pet food in your bags."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "%s Macros"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "Solo"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "While you're not in a party or raid."
L["GROUP_CONTEXT_PARTY"] = "Party"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] = "While you're in a party, including a group finder dungeon."
L["GROUP_CONTEXT_RAID"] = "Raid"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] = "While you're in a raid. A battleground's raid counts as Battleground."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Battleground"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] = "While you're inside a battleground or an arena, whatever your group."

--------------------------------------------------------------------------------
-- When to Use
--------------------------------------------------------------------------------

--[[
    Every consumable's When to Use (Use Pet Food Buffs and Use Conjured Food
    & Water First): the level filter dropdown, then the group context
    checkboxes (GROUP_CONTEXT_*) under it. %s in OPTIONS_MODE_DESCRIPTION is
    the feature's name, OPTIONS_PET_HEADER; the conjured dropdown has hover
    text of its own. Each level value carries its own "when", since most
    dropdowns sit beside their toggle with no caption. Leveling means below
    the client's max level. OPTIONS_GROUPS_NONE shows in red under the
    checkboxes while none is checked.
]]
L["OPTIONS_MODE_DESCRIPTION"] =
	"Chooses the levels at which your Food macro offers %s. Pick any level, only while leveling, or only at max level. The checkboxes below choose which groups."
L["OPTIONS_MODE_CAPTION"] = "When to Use"
L["OPTIONS_GROUPS_NONE"] = "Nothing is checked, so this is never used."
L["LEVEL_FILTER_ANY"] = "At Any Level"
L["LEVEL_FILTER_LEVELING"] = "When Leveling"
L["LEVEL_FILTER_MAX_LEVEL"] = "When at Max Level"

--------------------------------------------------------------------------------
-- Inventory Report
--------------------------------------------------------------------------------

--[[
    The block Features/Inventory-Report/Inventory-Report-Tooltip.lua adds under an item's own tooltip
    lines. Its header is "Inventory Report … GtG": the title in gold, with
    ADDON_SHORT_NAME in gray at its right edge. Under it, one line per
    character, this one first and set apart, then the others holding some: the name on the left (the client's
    own character names, so no keys here), its counts at the right edge. "Total … 37" is the
    last line.

    Keep the counts short: they share a line with a name, and the tooltip is
    as wide as its longest line.
]]
L["INVENTORY_REPORT_TITLE"] = "Inventory Report"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s Mail"
L["INVENTORY_REPORT_BAG"] = "%s Bag"
L["INVENTORY_REPORT_BANK"] = "%s Bank"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Total"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Auto-updating macros for your best food, water, potions, and healthstones, a Restock List that auto-buys and banks reagents and ammo, click-to-cast missing buffs, low spell rank alerts, and mouseover macros for every spell."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "Enhanced Spellbook"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"Mouseover, cursor, and self-cast macros for every class spell, built in one click from a new spellbook tab with no macro syntax. They update as you level, train, and swap specs. Right-Click to add focus, stop casting, auto attack, pet attack, or trinkets."
L["SPELLBOOK_IS_OFF"] =
	"Enhanced Spellbook is off. Turn it on under Options > AddOns > Good to Go > Enhanced Spellbook."
L["SPELLBOOK_IN_COMBAT"] = "The Enhanced Spellbook opens once combat ends."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Enable Welcome Message"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "Prints a welcome message in chat on login."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "Enable Mini-map Button"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Shows the mini-map button."

--------------------------------------------------------------------------------
-- Features
--------------------------------------------------------------------------------

--[[
    The root panel's Features section: every feature's on/off switch, two to a
    line, each the same toggle that heads its feature's own panel. Enable Buff
    Duty and Enable Restocker keep their original keys (BUFF_DUTY_ENABLE,
    OPTIONS_RESTOCKER_ENABLE), with the Buff Duty and Restocker strings.

    The two *_CONFIRM_OFF prompts appear only when the switch is turned off,
    and must say plainly that turning it off does not delete any macro.
]]
L["OPTIONS_FEATURES_HEADER"] = "Features"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"Shows a window of everyone in your group missing a buff you can give. Click an icon to cast it."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"Keeps your bags stocked from your Restock List, buying from merchants and moving items to and from the bank, and reminds you when you run low. Off stops all of it, the Restock List window included. Your lists stay saved."
L["SWITCH_SPELLBOOK"] = "Enable Enhanced Spellbook"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"Adds a tab to your spellbook that builds mouseover, cursor, and self-cast macros for your spells, and keeps them current as you level and train. Off hides the tab and stops the updates. It never deletes a macro; the Delete Macros buttons on the Enhanced Spellbook page do that."
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"Turn off Enhanced Spellbook? Its tab leaves your spellbook, and the macros it made stop updating as you level and train. This doesn't delete them. They stay on your action bars as they are now."
L["SWITCH_MACROS"] = "Enable Consumable Macros"
L["SWITCH_MACROS_DESCRIPTION"] =
	"Keeps your Food, Water, Potion, and other consumable macros pointed at the best item in your bags as your bags change. Off stops the updates and leaves every macro as it last was. It never deletes a macro; unchecking one under Which Macros to Create on the Consumable Macros page does that."
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"Turn off Consumable Macros? Your macros stop updating as your bags change, so a button may keep reaching for an item you've used up. This doesn't delete them. They stay on your action bars as they are now."
L["SWITCH_INVENTORY_REPORT"] = "Enable Inventory Report"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"Adds to an item's tooltip how many you have in your bags, in your bank, in your mail, and on your other characters on this realm. Turn it off if another add-on already shows these counts."
L["SWITCH_READINESS_REPORT"] = "Enable Readiness Report"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"When a ready check starts, and when you enter a dungeon or raid, prints a private list of anything you still need to fix, like a missing buff, potion, or damaged gear. Says nothing when you're ready."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Enable Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Example"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "Reset"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "Reset Position"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "Puts the window back where it first appears."
L["OPTIONS_FEATURE_OFF_STATUS"] = "%s is off, so these settings aren't being used. Its switch is on the %s page."

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "Send Messages In"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Sets the language Good to Go writes in when it whispers other players. Picking another language swaps in its default text, unless you've written your own."
L["WHISPER_TEXT"] = "Whisper Message"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "Reset %s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "Puts this whisper back to the default text in the language you send in."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Added to every whisper Good to Go sends, so other players can tell it came from an add-on."
L["WHISPER_TOO_LONG"] = "Too long, so the default text goes out instead."
L["WHISPER_TEST"] = "Send Test to Me"
L["WHISPER_TEST_DESCRIPTION"] = "Whispers the example to you, so you see it exactly as other players will."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Opens the Options Interface for this add-on."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Opens your Restock List."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"This add-on was built by players who love this game and want to make it as fun as possible for everyone. We'll never ask for donations. The real satisfaction comes from knowing our work makes the game a little better for you. If it does, we'd love to hear about it!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Here are a few ways you can help us reach more players."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Share Feedback: Found a bug or have an idea? Let us know on Discord. Your feedback helps us improve the add-on, and pull requests are always welcome."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Tell a Friend: Know someone who might enjoy this add-on? Tell them about it. Word of mouth helps more players discover great add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite on CurseForge: Open the CurseForge link below, sign in, and click the star beneath the Download button. Favorites help more players discover the add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star on GitHub: Open the GitHub link below, sign in, and click Star in the top right. Stars help the project qualify for more free developer tools."

L["OPTIONS_FEEDBACK"] = "Feedback & Support"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Feedback & Support Links"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "To copy a link, click its box, then press Ctrl+A and Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "Consumable Macros"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go builds one macro per consumable and keeps it current as your bags change, so the button on your bar always reaches for the best item you're carrying. Choose which macros to create below; each one's settings are on its own page under this one."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "Action Bars"
L["OPTIONS_MACRO_NAMES"] = "Enable Macro Names on Buttons"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Shows the macro name text on your action bar buttons, which Good to Go hides by default."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Which Macros to Create"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Choose which macros Good to Go creates and maintains. Turning one off also removes it. They're in the General tab of the Macros window, ready to drag onto your action bars."
L["OPTIONS_MACROS_WINDOW"] = "Macros Window"
L["OPTIONS_OPEN"] = "Open"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"Opens the game's Macros window on its General tab, where these macros live."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "Creates and maintains this macro, and removes it when unchecked."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Food & Drinks"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"Your Food and Water macros eat and drink the best you're carrying. These options change which counts as best, and how you eat and drink. Buff food and scrolls, used for their buffs, have their own pages under Buff Duty. On a Mage, Right-Click conjures more; target a lower-level player to conjure for their level."
L["OPTIONS_FOOD_ORDER_HEADER"] = "Which Food Comes First"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"Between two foods or drinks, your macros use the one that restores the most. These change that order."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "Eat Buff Food When Missing Well Fed"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	"Your Food macro eats buff food before anything else while you're missing \"%s\", so eating to heal also gives you the buff. Off saves it for Buff Duty to offer, unless it's all you carry."
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "Eat Buff Food When Already Well Fed"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	"While you have \"%s\", your Food and Water macros treat buff food like any other food and eat whatever restores the most. Off saves it until you're missing the buff, unless it's all you carry."

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "Protection"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = "Includes %s when checking for missing buffs."

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "Use Conjured Food & Water First"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'Your Food and Water macros use conjured food and water before anything else, even when something in your bags restores more, since it costs nothing and vanishes soon after you log out. While you\'re missing "%s", your Food macro eats buff food first if Eat Buff Food When Missing Well Fed is checked.'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Chooses the levels at which conjured food and water come first. Pick any level, only while leveling, or only at max level. The checkboxes below choose which groups."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "Use Restock List Food & Water Last"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Between two foods or drinks that restore the same amount, your Food and Water macros use the one that isn't on your Restock List, saving what the Restocker buys for later."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "Potions & Mana Gems"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"Your Health Potion, Mana Potion, and Mana Gem macros use the best you're carrying, with two backups for when it runs out. In a long fight the icon may show the wrong item, but a click always uses the best one in your bags."
L["TAB_BANDAGES"] = "Bandages"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"Your Bandage macro uses the bandage that heals the most among those your First Aid skill allows."
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "To keep a bandage out of the macro, add it to the Ignore List."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] = "A Troll's Rapid Regeneration choice is on the Food & Drinks page."
L["TAB_HEALTHSTONE"] = "Healthstone"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"Your Healthstone macro uses your best Healthstone, with backups. On a Warlock, Right-Click creates one and Middle-Click makes a Soulwell, where you know it. Target a lower-level player to create one for their level."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "Health Potions"
L["OPTIONS_POTIONS_USE_FOOD"] = "Use Food in Health Potion Macro Out of Combat"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"Out of combat, your Health Potion macro eats your best food. In combat, it uses your potions as before. Pet food and conjuring stay on the Food macro."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "Include Potions with Side Effects"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Lets your Health Potion macro use potions with a drawback, like healing potions that hurt you again over time. Off, it leaves them out."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "Mana Potions"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "Add Runes & Other Mana Items to Mana Gem Macro"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Ranks your %s, your %s, and any other mana item that shares the Mana Gem cooldown, alongside your Mana Gems, so the Mana Gem macro uses one when it's your best option or when you're out of gems."
L["OPTIONS_POTIONS_USE_WATER"] = "Use Water in Mana Potion Macro Out of Combat"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"Out of combat, your Mana Potion macro drinks your best water. In combat, it uses your potions as before. Conjuring stays on the Water macro."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Lets your Mana Potion macro use potions with a drawback, like ones with random side effects. Off, it leaves them out."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "Combine Healthstones Into Health Potion Macro"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Adds your best Healthstone to the bottom of the Health Potion macro, so one press uses a potion and a Healthstone."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "Refresh Food Buffs Under"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'Treats "%s" and your pet\'s food buff as worn off with less time left than your threshold, so your macros offer a fresh one before the pull.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Sets how close to expiring a buff can get before your macros offer a fresh one."
L["REAPPLY_THRESHOLD_ONE"] = "1 Minute"
L["REAPPLY_THRESHOLD_MANY"] = "%d Minutes"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "Pet Food Buffs"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "Keep your pet Well Fed through your Food macro."
L["OPTIONS_USE_PET_BUFFS"] = "Use Pet Food Buffs"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Adds pet food to your Food macro when your pet is missing "%s", except in arenas.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Include Pet Food Types in Check"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "Choose what Feed Pet gives your pet."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Avoid Crafting Reagents"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] = "Feed Pet skips meat and fish used in cooking or crafting."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"Feed Pet skips meat and fish used in cooking or crafting, like %s and %s."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Explosives"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"One click sets the explosive off right at your feet, best when your target is in melee range. Your other click tosses it as usual."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Click Layout"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Chooses which click tosses the explosive and which sets it off at your feet."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "Left-Click @player"
L["EXPLOSIVES_MODE_TOSS"] = "Left-Click Toss"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "Fishing Lure"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"Each press does the next step you're missing. It puts on your fishing gear, eats fishing food, then applies your best lure."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "Gear"
L["OPTIONS_FISHING_HEADER_FOOD"] = "Food"
L["OPTIONS_FISHING_HEADER_LURES"] = "Lures"
L["OPTIONS_FISHING_EQUIP_POLE"] = "Equip Fishing Pole"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"Puts on the best fishing pole in your bags that your Fishing skill allows, when it beats the one in your hand."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "Equip Pants"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"Puts on the best fishing pants in your bags that you can use, when they beat the pair you have on."
L["OPTIONS_FISHING_EQUIP_HAT"] = "Equip Hat"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"Puts on the best fishing hat in your bags that you can use, when it beats the one you have on."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "Equip Boots"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"Puts on the best fishing boots in your bags that you can use, when they beat the pair you have on."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "Equip Gloves"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] = "Puts on gloves from your bags that carry a Fishing enchant."
L["OPTIONS_FISHING_USE_FOOD"] = "Eat Fishing Food When Its Buff Is Missing"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"Eats the best fishing food in your bags when you don't have its Well Fed Fishing bonus."
L["OPTIONS_FISHING_USE_LURE"] = "Use Best Lure"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"Puts the best lure your Fishing skill allows on your fishing pole when it has none."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "Class Macros"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"Options for macros only some classes use. Turn on Feed Pet, Soulstone, and Poisons under Consumable Macros. Every class's section shows on every character."

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Class Options: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Racial Options: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Needs the DruidMacroHelper add-on. Turned on, your Health Potion, Mana Potion, and Healthstone macros powershift you out of form, use the item, and put you back in Bear or Cat Form, whichever you pick beside the checkbox."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Use DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Your Health Potion, Mana Potion, and Healthstone macros shift you out of form, use the item, and shift you back. Needs DruidMacroHelper."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Chooses the form your powershifting macros return you to after using the item."
L["DRUID_FORM_BEAR"] = "Return to Bear"
L["DRUID_FORM_CAT"] = "Return to Cat"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Keeps the Poisons macro loaded with the best usable rank of each poison type. Left-Click applies to your Off Hand, Right-Click to your Main Hand, and existing poisons are replaced automatically."
L["OPTIONS_POISON_MAIN_HAND"] = "Main Hand Poison Type"
L["OPTIONS_POISON_OFF_HAND"] = "Off Hand Poison Type"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Chooses the poison your Poisons macro applies to your Main Hand on Right-Click."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Chooses the poison your Poisons macro applies to your Off Hand on Left-Click."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] = "Stealth as you sit down to eat, so you rest unseen."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Enable Stealth Eating"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "You cast %s as you sit down to eat."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Enable Stealth Drinking"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "You cast %s as you sit down to drink."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Pick one. You can eat and drink at the same time, but eating or drinking after you stealth will break your stealth."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"Target a Humanoid or Undead you've killed and your macro casts %s while it's off cooldown, saving your food and drink. If it can't (the corpse is out of reach, or the spell is on cooldown), it eats or drinks as usual."
L["OPTIONS_CANNIBALIZE_EATING"] = "Use %s Instead of Eating"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"While your target is a corpse %s works on and the spell is off cooldown, your Food macro casts it instead of eating. Otherwise it eats as usual."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "Use %s Instead of Drinking"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"While your target is a corpse %s works on and the spell is off cooldown, your Water macro casts it instead of drinking. Otherwise it drinks as usual. Buff drinks still come first."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s heals you even in combat, where you can't eat. Your Food macro can cast it in a fight, and your Bandage macro can cast it outside one, saving your bandages."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "Use %s Instead of Eating When in Combat"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"In combat, where you can't eat, your Food macro casts %s instead. Out of combat it eats as usual."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "Use %s Instead of Bandaging When Out of Combat"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"Out of combat, while %s is off cooldown, your Bandage macro casts it instead, saving your bandages. On cooldown, or in combat, it bandages as usual."

--[[
    Ignore List panel (Options-Ignore-List.lua). One tree scope per list: the
    Global list, then the character playing and every other character with
    something ignored, each under its profile's name, which is never
    translated and has no key here. The rows are items, so the copy here is
    the panel description, the scope and promote labels, the add box, Remove,
    the empty-list line, and LOADING_ITEM, the placeholder shown while the
    client is still resolving an item's name (the mini-map menu, the Macros
    panel, the staples pop-up, and Buff Duty's Options menu and Weapon Buffs
    page use it too). The mini-map menu's section
    keeps its own MINIMAP_IGNORE_LIST and MENU_CLEAR_IGNORE keys.
]]
L["TAB_IGNORE_LIST"] = "Ignore List"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Ignored items are never picked by any macro. Food, water, potions, anything. The Global list covers every character; a character's list covers only that one. Right-Click the mini-map button to ignore your current best food."
L["OPTIONS_IGNORE_GLOBAL"] = "Global"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] = "Moves this item to the Global list, so it is ignored on every character."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Add from Bags"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Pick anything you're carrying. The bags close when the Options Interface opens, so this stands in for dragging an item here."
L["OPTIONS_IGNORE_ADD_ID"] = "Add by Item ID"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Type an item ID, or Shift + Left-Click an item link in chat while this box has focus."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] = "Type an item ID, or Shift + Left-Click an item link in chat."
L["OPTIONS_IGNORE_REMOVE"] = "Remove"
L["OPTIONS_IGNORE_EMPTY"] = "This list is empty."
L["OPTIONS_IGNORE_CLEAR"] = "Clear List"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Removes every item from this list. A character whose list is empty drops off the list on the left, unless it's the one you're playing."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "Remove every item from this list? This can't be undone."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Loading ID: %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Keeps your bags stocked from your Restock List, buying from merchants and moving items to and from the bank automatically. Type %s to open the list."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Open at Bank"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "Opens your Restock List when you visit the bank."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Open at Merchant"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "Opens your Restock List when you visit a merchant."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Reminders"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] = "Choose when you're told your Restock List is running short."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "Low Means Under"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"An item counts as low when you have less than this share of what your Restock List asks for, and out when you have none. Items above it aren't mentioned."
L["OPTIONS_RESTOCKER_REMIND"] = "Enable In-Town Restock Reminders"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Prints a chat reminder when you're low on or out of something on your Restock List and you reach a city or a town, or log in already standing in one."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "Enable At-Merchant Restock Reminders"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Reports what you're still low on or out of when you close a merchant window."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Enable At-Bank Restock Reminders"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] = "Reports what you're still low on or out of when you close the bank."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "Gold Reserve"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] = "Set aside gold that buying from merchants never spends."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Enable Gold Reserve"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "Restocking never spends the gold you set aside here."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "Sets how much gold restocking always leaves you."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "Substitute Food"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"When a merchant doesn't sell a food on your Restock List, offer one they do sell that heals just as much."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "Offer a Substitute"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "When Under %d Items Remain"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "When Under %d Item Remains"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"Asks only while you're carrying fewer than this many of the missing food."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "Always Buy Substitutes"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "Buys the substitute food without asking."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"When a merchant doesn't sell a food on your Restock List, asks whether to buy another that heals just as much."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "This merchant doesn't sell %s.\n\nBuy %s instead?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "Buy"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "Not Now"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "Also under Options > AddOns > Good to Go > Restocker."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "Ammo Check"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "You have %s equipped.\n\nWould you like to switch arrows for bullets?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "You have %s equipped.\n\nWould you like to switch bullets for arrows?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "Switch"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "Keep Arrows"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "Keep Bullets"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "Switching buys %s here."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"This merchant doesn't sell them. Switching buys them from the next one that does."
L["RESTOCKER_AMMO_CHECK_BANK"] = "Switching stores your %s in the bank and takes out any %s you have there."
L["RESTOCKER_AMMO_CHECK_LATER"] = "Switching stores your %s at your next bank visit."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Chooses whether the reminder is a single line or adds a line for each item you're low on or out of."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "How Much to Say"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Simple"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Verbose"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Play Sound"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] = "Plays an alert alongside the reminder, for when chat is busy."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Play this sound now, whether or not the sound is turned on."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Restock List Window"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "Choose when your Restock List opens on its own."
L["RESTOCKER_RESET_LIST_POSITION"] = "Restock List Position"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "Staples Position"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Shows how many of an item you own, across your characters on this realm, in its tooltip. Log in on a character to add their bags. Open their bank and mailbox once to add those."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Recorded Characters"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Readiness Report"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"When a ready check starts, and when you enter a dungeon or raid, prints a private list of what still needs fixing, and says nothing at all when you are ready."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "Reset Readiness Report Settings"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] = "Returns every checkbox and both thresholds on this page to their defaults."
L["OPTIONS_READINESS_RESET_CONFIRM"] = "Reset every Readiness Report setting to its default?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Missing Buffs"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Missing Items"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Character"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "Buffs you should have on before the pull."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "Consumables you should be carrying, and gear worth repairing."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "Settings on your character that are easy to forget."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Reports a missing flask. A flask, or one battle elixir and one guardian elixir, counts as covered."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = 'Reports a missing "%s" buff.'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'Reports your pet\'s missing "%s" buff. Needs Use Pet Food Buffs turned on, on the Class Macros page, and a pet out.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"Reports missing scroll buffs, for the scroll types checked on Buff Duty's Scrolls page."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Reports when no one in your group has a Soulstone active; one sitting in a bag doesn't count. Only reported to a Warlock who can create one."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Reports a Main Hand weapon with no temporary enchant. Any enchant counts, and it stays quiet when there is a Shaman in your party."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Reports an Off Hand weapon with no temporary enchant. Any enchant counts. A stone, an oil, a poison, or a Shaman weapon buff all do."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"Reports a Main Hand weapon missing a temporary enchant. Rogues and Shamans are asked for two, a poison or imbue beside an oil or stone; anyone else, for any one."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"Reports an Off Hand weapon missing a temporary enchant. Rogues are asked for two, a poison beside an oil or stone; anyone else, for any one."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "Expiring Soon"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"Names every buff on you that is about to expire, not just the ones Good to Go applies, and is separate from Refresh Food Buffs Under on the Food & Drinks page."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s Minutes"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 Minute"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Sets how close to expiring a buff must be for the report to name it."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Reports when you carry no Healthstone. Only reported when there's a Warlock in your group to ask, or when you're the Warlock."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Reports when you carry no Mana Gem. Only reported to a Mage who can conjure one."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Reports when you carry no healing potion, since nobody can hand you one mid-fight."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Reports when you carry no mana potion. Only reported when you're playing a class that uses mana."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] = "Reports when you carry no bandage your %s skill lets you use."
L["OPTIONS_READINESS_DURABILITY"] = "Damaged Gear"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Links every equipped item under this much durability, measured per item so one broken weapon still shows."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Sets how low an item's durability must fall for the report to link it."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Current Spec"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] = "Prints your talent spread, and any points you have not spent."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "Warns when your PvP flag is up."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Non-Combat Gear Equipped"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Links equipped items that do not belong in a fight, such as riding or fishing gear."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "Rank Watch"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"Watches your group for spells cast at a lower rank than the caster could have, and lets them know a higher rank is waiting at their trainer. A rank the game lowers on its own, like a buff on a low-level player, is never reported."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s does the same job as Rank Watch, so Good to Go turned it off. Reload to switch over; until then, only %s whispers."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "Rank %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	"%s whispered Opt Out, so Rank Watch now ignores them. To undo it, open Options > AddOns > Good to Go > Rank Watch > Ignored Players."
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"You cast %s, and %s is available from level %d. Visit your trainer or update your action bars."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "Your pet %s cast %s, and %s is available from pet level %d."
L["RANK_WATCH_PRINT_SELF_DEMON"] = "Your %s cast %s, and %s is available from level %d."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s cast %s, and %s is available to them from level %d."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] = "%s's pet %s cast %s, and %s is available to it from pet level %d."
L["RANK_WATCH_PRINT_OTHER_DEMON"] = "%s's %s cast %s, and %s is available to it from level %d."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s will whisper them."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "Enable Rank Watch"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"Tells you, and whispers your group members, when someone casts a spell at a lower rank than they could have, so they know to visit their trainer."

L["RANK_WATCH_MESSAGES_HEADER"] = "Notifications"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] = "How Rank Watch lets a player know they cast a low rank."
L["RANK_WATCH_WHISPER"] = "Whisper Group Members"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"Whispers a group member who cast a low rank. When several players in your group run Rank Watch or Rank Sentinel, only one of them whispers."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"Sets what Good to Go whispers a group member who cast a low rank. {spell} becomes the spell and rank they cast, and {level} the level a newer rank comes at. Leave it empty to send no whisper."
L["RANK_WATCH_TIP_TOKENS"] = "Tokens: %s the spell and rank they cast, %s the level of the newer rank"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "Pet Whisper"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"Sets what Good to Go whispers a Hunter whose pet cast a low rank. {pet} becomes the pet's name, {spell} the spell and rank it cast, and {level} the pet level a newer rank comes at. Leave it empty to send no whisper."
L["RANK_WATCH_TIP_PET_TOKENS"] = "Tokens: %s the pet's name, %s the spell and rank, %s the pet level of the newer rank"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "Demon Whisper"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"Sets what Good to Go whispers a Warlock whose demon cast a low rank. {pet} becomes the kind of demon, like Imp, {spell} the spell and rank it cast, and {level} the level a newer rank comes at. Leave it empty to send no whisper."
L["RANK_WATCH_TIP_DEMON_TOKENS"] = "Tokens: %s the kind of demon, %s the spell and rank, %s the level of the newer rank"
L["RANK_WATCH_PRINT"] = "Print Group Members' Low Ranks"
L["RANK_WATCH_PRINT_DESCRIPTION"] = "Prints a group member's low rank in your chat. Your own low ranks always print."
L["RANK_WATCH_GRACE_HEADER"] = "Grace Period"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"A new rank isn't reported until the caster has been past its level for this many levels, so nobody hears about a rank they only just reached and haven't had time to train."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "Grace Period at Max Level"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"For a character at max level, leaves alone any rank learned within this many levels of it. At 0, every rank they could have is reported."
L["RANK_WATCH_GRACE_LEVELING"] = "Grace Period While Leveling"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"For a character still leveling, leaves alone any rank learned within this many levels of their own, giving them time to get to a trainer."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 Level"
L["RANK_WATCH_GRACE_LEVELS"] = "%d Levels"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "Opt-Out Offer"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'Sets what Good to Go whispers right after a player\'s second rank tip in a session. Tell them to reply "Opt Out". Leave it empty to send no offer.'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "Opt-Out Reply"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'Sets what Good to Go whispers back to a group member who whispers "Opt Out". Leave it empty to send no reply.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'The second time Rank Watch whispers someone in a session, it follows up with how to opt out. If they whisper you "Opt Out" while in your group, they go on Ignored Players, you reply to confirm, and they never hear from you about ranks again. To leave someone alone yourself, target them and type %s.'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "Who whispers for your group right now? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "You do."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s does, so you only see the print."
L["RANK_WATCH_WHISPERER_NONE"] = "Nobody. Whisper Group Members is off."

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "Ability Alerts While Leveling"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"When you level, chat lists the new abilities you can learn, from your trainer or a class quest, each as a link you can hover."
L["SWITCH_ABILITY_ALERTS"] = "Enable Ability Alerts While Leveling"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"When you level, lists in chat the new abilities you can learn, from your trainer or a class quest."
L["RANK_WATCH_LEVEL_UP_PAST"] = "Include Abilities You Skipped"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] = "Adds a line for abilities from earlier levels you haven't learned yet."
L["RANK_WATCH_LEVEL_UP_PET"] = "Include Pet Abilities"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"Adds the pet trainer's abilities for Hunters, or the demon trainer's grimoires for Warlocks, that open at your new level."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "Include Pet Abilities You Skipped"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"Adds a line for pet trainer abilities from earlier levels you haven't learned yet. Hunters only. Warlocks don't get this line, because the game doesn't say which grimoires a demon has learned while it's away."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "Ignored Players"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "Rank Watch never reports these players."
L["RANK_WATCH_IGNORED_NONE"] = "Nobody yet."
L["RANK_WATCH_IGNORED_REMOVE"] = "Stop Ignoring"
L["RANK_WATCH_IGNORE_TARGET"] = "Ignore Target"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "Adds the player you have targeted to the list."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "Your Target"
L["RANK_WATCH_IGNORE_ADDED"] = "Rank Watch now ignores %s."
L["RANK_WATCH_IGNORE_REMOVED"] = "Rank Watch reports %s again."
L["RANK_WATCH_IGNORE_NOT_FOUND"] = "Can't find %s. Group with them or target them, then try again."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "Target a player, or type %s."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore Name"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"Rank Watch stops reporting that player. With no name, ignores your target."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"The ranks Rank Watch reports, class by class. Uncheck a rank you lower on purpose and Rank Watch leaves it alone. Every ability is listed. The ones Rank Watch doesn't watch by default, like heals, talents, and Rank 1 Scorch, start unchecked. An ability's highest rank is grayed out, since nothing is above it."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (Level %d)"
L["RANK_WATCH_RANK_DESCRIPTION"] = "Reports this rank when a higher one is available."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "The highest rank. Nothing is above it, so it is never reported."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "%s Pets"
L["RANK_WATCH_TRACK_ALL"] = "Check All"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "Reports every rank below the top on this page."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "Report every rank below the top on the %s page?"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "Stop reporting every rank on the %s page?"
L["RANK_WATCH_TRACK_NONE"] = "Uncheck All"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "Stops reporting every rank on this page."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'A list named "%s" already exists.'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "No item has ID %d."
L["RESTOCKER_DISABLED"] = "The Restocker is off. Turn it on under Options > AddOns > Good to Go > Restocker."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = 'No Restock List named "%s".'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Restocking complete. Hold Shift while opening a merchant or the bank to skip restocking. Type %s to edit your Restock List."
L["RESTOCKER_COMPLETE_SHORT"] = "Restocking complete."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "Restocking stopped. Both your bags and your bank are full."
L["RESTOCKER_STOPPED_BANK_FULL"] = "Restocking stopped. Your bank is full; free a slot and reopen it."
L["RESTOCKER_STOPPED_BAG_FULL"] = "Restocking stopped. Your bags are full; free a slot and reopen the bank."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Restocking stopped. No progress could be made."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "Restocking stopped. Couldn't move %s."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (extra)"
L["RESTOCKER_STOPPED_ERROR"] = "Restocking stopped due to an error. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] = "This merchant doesn't stock every ingredient your poisons need. Skipping them all."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "Remember to restock while you're in town! %s"

--[[
    The Restock window's status line (Restocker-Window-Footer.lua): every row
    still short in your bags, Buy on or off, whatever the reminders' Low Means
    Under threshold, then how many of those a merchant would buy. The window
    is the full picture; the reminders say only what is low or out, in the
    counts sentence below.

    TRANSLATORS: the counts are of Restock List rows ("items"), each short by
    anything from one to a full stack. In SHORT_BUY the first %d is the short
    rows and the second the ones with Buy on. With none to buy, Buy is off
    for them all. SHORT_ITEMS_TITLE titles the line's hover, which lists
    every short item with SHORT_ITEMS_COUNT, { have, keep }, then MENU_MORE
    when the list is longer than it shows.
]]
L["RESTOCKER_SHORT_BUY"] = "Short on %d items, %d to buy."
L["RESTOCKER_SHORT_ONE_BUY"] = "Short on 1 item, 1 to buy."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "Short on %d items. Buy is off for them."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "Short on 1 item. Buy is off for it."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Short Items"
L["RESTOCKER_SHORT_ITEMS_COUNT"] = "%d/%d"

--[[
    The counts sentence every reminder's headline is built on
    (ns.RestockReminderCounts). OUT counts rows the bags hold none of; LOW
    counts rows they hold some of but less than the Low Means Under share of
    (restockLowThreshold). Rows at or above that line are never mentioned.
    Out leads, so an empty slot is the first thing read.

    The plain forms follow RESTOCKER_TOWN_REMINDER on arriving in town; the
    STILL forms stand alone after closing a merchant or the bank, since you
    have just shopped. When both counts are present only the out count takes
    a noun, so OUT_AND_LOW_ONE is "out of 1 item" and the low %d needs none;
    a locale whose grammar wants a noun on both can add one in its own words.
]]
L["RESTOCKER_LOW_ONE"] = "You're low on 1 item."
L["RESTOCKER_LOW_MANY"] = "You're low on %d items."
L["RESTOCKER_OUT_ONE"] = "You're out of 1 item."
L["RESTOCKER_OUT_MANY"] = "You're out of %d items."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "You're out of 1 item, and low on %d."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "You're out of %d items, and low on %d."
L["RESTOCKER_STILL_LOW_ONE"] = "You're still low on 1 item."
L["RESTOCKER_STILL_LOW_MANY"] = "You're still low on %d items."
L["RESTOCKER_STILL_OUT_ONE"] = "You're still out of 1 item."
L["RESTOCKER_STILL_OUT_MANY"] = "You're still out of %d items."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "You're still out of 1 item, and low on %d."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "You're still out of %d items, and low on %d."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Your Restock List has been upgraded."
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d upgrades to %s x%d."

--[[
    Verbose follow-up line, one per item the headline counted, out first and
    then low: { have, wanted, item link }.
    Shared by all three reminders. Wordless on purpose -- the headline above it
    supplies the context, so there is nothing here to translate. It stays a
    locale key anyway so a locale that needs a different order can reorder it
    (same as RESTOCKER_STUCK_ITEM_FORMAT).
]]
L["RESTOCKER_REMINDER_ITEM"] = "%d/%d %s"

--[[
    Printed after buying at a vendor. Counts restocking orders FILLED -- Restock
    List rows and poison ingredients whose whole requested amount was ordered --
    not BuyMerchantItem calls. Forty juice bought in two stacks of twenty is one
    order filled; six of a requested twenty is not one at all, and belongs to
    the partial line below.

    The claim has to be earned: PurchaseMerchantItem returns nothing, and the
    caller decides filled or partly filled once per order, after the last slot,
    from the units that order bought. What the vendor did not stock is
    deliberately not mentioned here: the mini-map menu's Restocker block owns the
    outstanding state, this line owns the event, and neither repeats the other.
]]
L["RESTOCKER_RESTOCKED_ONE"] = "1 restocking order filled."
L["RESTOCKER_RESTOCKED_MANY"] = "%d restocking orders filled."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 restocking order partly filled."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "%d restocking orders partly filled."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "Purchased %s for %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "Your bags filled up before everything was bought."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "Not enough gold to finish restocking."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"You have less than %s, the Gold Reserve you set aside, so nothing was bought. Change it under Options > AddOns > Good to Go > Restocker."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "Restock List Commands"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[name]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Adds a list with that name."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Deletes the list with that name."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = 'Unknown Restocker command "%s". Type %s for the list.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Renames the current list to that name."
L["RESTOCKER_HELP_PROFILE_COPY"] = "Replaces the current list with a copy of that list, after asking."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] = "Replace everything on %s with a copy of %s? This can't be undone."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%s is also used by %s."
L["RESTOCKER_REPLACE"] = "Replace"
L["RESTOCKER_HELP_PROFILE_USE"] = "Switches this character to the list with that name."

--[[
    Starter List pop-up, the staples window: offers staples at login when the
    Restock List is empty, and on demand from the Restock List window's Pick
    Staples button. The staples logic is in
    Features/Restocker/Restocker-Starter-List.lua, the window in
    Features/Restocker/Restocker-Starter-Window.lua. The six
    food staples reuse the DIET_ keys above, so each food row carries the
    client's own pet diet name.

    The title is its own, and the call site puts the add-on's short name
    after it (STARTER_POPUP_TITLE // ADDON_SHORT_NAME): at login this window
    opens with nothing else of the add-on's on screen, so its title bar is
    all that says whose it is.

    The intro is one paragraph: an opening sentence that answers to how the
    window was reached (LOGIN when it opened by itself at login, which checks
    a few staples before it opens; otherwise EMPTY over an empty list and
    STOCKED over one that has items), then HOW, which says what a check
    does. The two are run together with a space at the call site, so each
    has to stand as whole sentences.
    The way back in (COMMAND_HINT) is a second paragraph, shown only when the
    window opened by itself at login; from the Pick Staples button the list it
    names is open right behind it.
]]
L["STARTER_POPUP_TITLE"] = "Staples"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "Done"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "Nothing to add for your class and level yet."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"We've added a few staples for your class to your Restock List. Uncheck any you don't want."
L["STARTER_POPUP_INTRO_EMPTY"] = "Your Restock List is empty, so let's add some items to get you started."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "Pick the staples you want kept stocked."
L["STARTER_POPUP_INTRO_HOW"] =
	"Anything you check is automatically restocked whenever you open a merchant or your bank. Most staples upgrade themselves as you level, so you'll always have the best available."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] = "You can always adjust this list, or add more items later, by typing %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Food & Water"
L["STARTER_POPUP_FOOD_HEADER"] = "Food"
L["STARTER_POPUP_AMMO_HEADER"] = "Ammo"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Bullets"
L["STARTER_POPUP_ARROWS"] = "Arrows"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Reagents & Tools"
L["STARTER_POPUP_POISONS_HEADER"] = "Poisons"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"As a %s, add the finished poison to your list, and Good to Go buys the ingredients automatically at any merchant that stocks them all."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Adds %s to your Restock List, keeping %d in your bags and upgrading them as you level."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "Adds %s to your Restock List, keeping %d in your bags."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 Stack"
L["STARTER_POPUP_STACK_MANY"] = "%d Stacks"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "How many stacks to keep stocked, where one stack is %d."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] = "How many to keep stocked, each in its own bag slot since these do not stack."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Restock List"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Filter items..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Clear"
L["RESTOCKER_ADD_BUTTON"] = "Add"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Pick Staples"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Choose from the staples for your class and level. They include food, water, ammo, poisons, and reagents. Checking one adds it to this list, and unchecking removes it."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Add an Item"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Drop an item from your bags here or anywhere on this window, or type an item ID and press Enter."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Drop item or type item ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Type an item ID instead."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Already on this list."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Add Item from Bags"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] = "Every item in your bags that isn't on this list yet, ready to add."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "Everything in your bags is already on this list."

--[[
    The list bar across the top of the window: the selector, the characters on
    the list, and Manage Lists.

    USED_BY's %s is those characters, the client's own names joined with
    LIST_SEPARATOR, which also joins them in the delete confirmation. Each
    name is colored by its class at the call site. Keep USED_BY short: the
    line shares its row with the selector and the Manage Lists button, and
    truncates when it outgrows the space. MANAGE is that button's caption and
    the title of its tooltip.
]]
L["RESTOCKER_PROFILE_LABEL"] = "List"
L["RESTOCKER_PROFILE_TOOLTIP"] = "Switches this character to another Restock List."
L["RESTOCKER_USED_BY"] = "Used by %s"
L["RESTOCKER_MANAGE"] = "Manage Lists"
L["RESTOCKER_MANAGE_TOOLTIP"] = "Start a new list, or copy, rename, or delete this one."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "New List"
L["RESTOCKER_MANAGE_COPY"] = "Copy This List Into a New One"
L["RESTOCKER_RENAME_PROFILE"] = "Rename This List"
L["RESTOCKER_MANAGE_DELETE"] = "Delete This List"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Used by %d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s Copy"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Rename"
L["RESTOCKER_RENAME_TOOLTIP"] = "Renames this list for every character using it."
--[[
    The delete confirmation, a paragraph per fact, joined with blank lines in
    code: QUESTION, the list's name (colored at the call site), what happens
    next, and FINAL.

    "What happens next" is SHARED followed by SWITCH or LAST, run together as
    one paragraph, so each has to stand as a full sentence. SHARED appears only
    when other characters are on the list; its %s is their names, joined with
    LIST_SEPARATOR, and ONE or MANY follows how many there are.

    SWITCH says where this character lands: %s is the top list in the List
    selector, colored at the call site. LAST stands in for it when the list
    being deleted is the only one, which is the one delete that makes a list.
]]
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Are you sure you want to delete this list?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] = "%s uses it too, and will log in to an empty list with the same name."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] = "%s use it too, and will each log in to an empty list with the same name."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "You'll switch to %s."
L["RESTOCKER_DELETE_LIST_LAST"] = "It's the only list left, so you'll start on a new, empty one."
L["RESTOCKER_DELETE_LIST_FINAL"] = "This can't be undone."
--[[
    The Upgrade toggle. One string serves both the column heading and every
    row's checkbox, so it has to read for a single item and for the whole
    column at once -- which is why it names categories rather than "this item".

    The categories are exactly the ladder kinds in each flavor folder's
    Consumable-Upgrade-Paths-{Game}.lua: food, water, arrow and bullet, poison,
    healing and mana potion, and the class reagents, plus the stat scrolls
    Restocker-Upgrade.lua adds from Scrolls-{Game}.lua. Naming anything else here
    promises an upgrade that never arrives, since the toggle is disabled on any
    item that is not on a ladder -- which on a real list is most of them.
]]
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Upgrade as You Level"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Lets Good to Go upgrade food, water, ammo, poisons, potions, scrolls, and class reagents to better items as you level."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "Upgrade"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Item"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Take"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Store"
L["RESTOCKER_COLUMN_REPUTATION"] = "Rep"
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Keep"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "Set for Every Item Shown"
L["RESTOCKER_BULK_ON"] = "Turn On"
L["RESTOCKER_BULK_OFF"] = "Turn Off"
L["RESTOCKER_BULK_SHOWN"] = "%d Shown"

L["RESTOCKER_GROUP_OTHER"] = "Other"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "New"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "All Items"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "Nothing on This List Yet"
L["RESTOCKER_EMPTY_BODY"] =
	"Pick staples like food, water, or class reagents, or add anything from your bags with the menu above. Items on this list are automatically kept stocked or deposited into your bank, keeping your bags clean."
L["RESTOCKER_EMPTY_DROP_HINT"] = "Dropping an item anywhere on this window adds it too."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "Already have a list on another character? Pick it under List below."
L["RESTOCKER_NO_MATCH_FILTER"] = "Nothing on this list matches your filter."
L["RESTOCKER_NO_MATCH_GROUP"] = "Nothing left in this category."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "Removed %s."
L["RESTOCKER_UNDO"] = "Undo"
L["RESTOCKER_UNDO_TOOLTIP"] = "Put This Item Back on the List"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Remove This Item from the Restock List"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "You can undo this on its row until the list changes."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Keep in Your Bags"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	"How many to keep in your bags. The number turns yellow while your bags hold fewer, and 0 with Store on sends all of it to the bank."
L["RESTOCKER_BUY_LABEL"] = "Buy"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Buy from Merchant"
L["RESTOCKER_BUY_TOOLTIP_BODY"] = "Buys the needed amount from the merchant when the merchant window is open."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Extra"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Buy Extra"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Buys a merchant's whole limited stock of this item, the few-at-a-time goods it slowly restocks, even past your Keep amount."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Store in Bank"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"Stores extra items in the bank when the bank is open, or all of them with 0 in the Keep column."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Take from Bank"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "Takes needed items from the bank when the bank is open."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] = "Takes needed items from your bank or your guild bank when either is open."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "Took %s from the guild bank."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% Off"
L["RESTOCKER_REPUTATION_ANY"] = "Any"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Required Merchant Reputation"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Sets the standing a merchant needs before Good to Go buys from it. Each standing also cuts the price, %s by 5%%, %s by 10%%, %s by 15%%, and %s by 20%%. A dash buys from any merchant."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] = "Buy is off for this item, so there is nothing to buy extra of."
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] = "Buy is off for this item, so no standing applies."
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "This item has no better version to upgrade to."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] = "Buff food never upgrades automatically, so the buff you picked stays the same."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] = "Good to Go turned off %s, which it replaces. Reload now so the old copy stops running?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "Reload Now"
L["POPUP_REPLACED_LATER"] = "Later"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] = "{old} is now a part of {new}. All your settings migrated over, and {old} has been disabled."
L["HANDOVER_DISABLED_AGAIN"] = "{old} is now a part of {new}, so it has been disabled again."
L["HANDOVER_RELOAD"] = "Reload now to finish?"
L["HANDOVER_RELOAD_NOW"] = "Reload Now"
L["HANDOVER_LATER"] = "Later"
L["HANDOVER_INSTALL"] = "{old} is now a part of {new}. Install {new} to keep getting updates."
L["HANDOVER_COPY_HINT"] = "Press {keys} to copy the link."
L["HANDOVER_OKAY"] = "Okay"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "Group Buffs"
L["RANK_WATCH_TRACKED_HEADER"] = "Reported Ranks"
L["TRACKED_SPELL_PENDING"] = "Spell #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "Buff Duty"
L["BUFF_DUTY_DESCRIPTION"] = "Shows who's missing your buffs. Click an icon to cast."
L["BUFF_DUTY_ENABLE"] = "Enable Buff Duty"
L["BUFF_DUTY_NO_BUFFS"] = "Your class has no buffs on this list, so the window never appears on this character."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "When to Show"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "Choose when the window can appear."
L["BUFF_DUTY_WHEN_NONE"] = "Nothing is checked, so the window never appears."
L["BUFF_DUTY_AURAS_HIDDEN"] = "Buff Duty can't see buffs here. The game hides them from add-ons in this area."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"Sets where the window shows. Pick anywhere, or only inside an instance, like a dungeon or raid."
L["BUFF_DUTY_WHERE_ALWAYS"] = "Anywhere"
L["BUFF_DUTY_WHERE_INSTANCE"] = "In Instance"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "Show the window when you're playing these classes."
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "Shows the window while you're playing this class."
L["BUFF_DUTY_HEADER"] = "Window"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "Keep the window where you put it, or out of the way in combat."
L["BUFF_DUTY_LOCK"] = "Lock Window"
L["BUFF_DUTY_LOCK_DESCRIPTION"] = "Stops the window from moving. Unlocked, drag it from anywhere on it."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "Hide in Combat"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"Hides the window during combat. The list can't update in combat, so a window left showing keeps its last state until combat ends."
L["BUFF_DUTY_SHOW_HEADER"] = "Show in Window"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "Add your own buffs to the window."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"Ask your group for buffs, and add your target and the strangers who buffed you to the window."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "Return the Favor"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"Lists the strangers who recently buffed you, with the buffs you can give them back. Right-Click an icon to take someone off the list."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "Buff PvP-Flagged Players"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"Lets Buff Duty buff PvP-flagged players, which flags you too. Off, while you aren't flagged, it skips them and any party buff that would reach them, and lets you know in chat."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] = "Sets how long a stranger stays on the list after their last buff."
L["BUFF_DUTY_TARGET_ENABLE"] = "Your Target"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"Lists your target when they are a player outside your group missing a buff you can give."
L["BUFF_DUTY_TARGET_NPCS"] = "Include NPCs"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"Also lists a friendly NPC you target, like a quest's wounded soldier, with the buffs you can give it."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "Refresh Under 50%"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	"Offers your target a buff again once it's down to half its time. Off, your target's buffs follow Refresh Group Buffs Under."
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "Ask Your Target for Buffs"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"When your target can give a buff you're missing, lists it on an Ask row under them. Click it, or press Cast Next Buff, to whisper them a polite ask. Nobody is asked for the same buff more than once every 5 minutes."
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"Sets what Good to Go whispers your target when you ask them for a buff from the Ask row. {name} becomes their name and {spells} the buffs you're asking for. Leave it empty to send no whisper."
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "Tokens: %s their name, %s the buffs"
L["BUFF_DUTY_ASK_OTHERS"] = "Ask for Buffs"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"Adds an Ask for Buffs row to the window. It shows the raid buffs your group needs and how many players need each. Left-Click one to see who's missing it and ask for it, or Right-Click to whisper the players who can cast it."
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	"Sets what Good to Go whispers the players who can cast a missing buff when you Right-Click it under Ask for Buffs. {names} becomes the players missing it, or how many, and {spell} the buff. Leave it empty to send no whisper."
L["BUFF_DUTY_ASK_TOKENS"] = "Tokens: %s the players missing it, or how many, %s the buff"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "Refresh"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "Offer a buff again before it drops."
L["BUFF_DUTY_REFRESH"] = "Refresh Under"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "Refresh Group Buffs Under"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"Sets how little time a buff can have left before it counts as missing, so you can top it up before it drops. A buff that lasts no longer than this only counts once it's gone."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "Count as Tanks"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"Who gets the buffs you offer to Tanks, like Thorns, when they have no role of their own."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"Sets when players of this class count as tanks. A tank or healer role they have always comes first."
L["BUFF_DUTY_TANKS_PETS"] = "Pets"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] = "Sets when pets count as tanks. Pets also get the buffs you offer to Everyone."
L["BUFF_DUTY_TANKS_NEVER"] = "Never"
L["BUFF_DUTY_TANKS_SOLO"] = "When Solo"
L["BUFF_DUTY_TANKS_ALWAYS"] = "Always"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "Off"
L["BUFF_DUTY_AUDIENCE_TANK"] = "Tanks"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "Healers"
L["BUFF_DUTY_AUDIENCE_ALL"] = "Everyone"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "Sets who %s is offered to."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"Choose who's offered each buff. Tanks and Healers go by group role, but in a raid only players marked %s count as tanks. Anyone without a role counts as Damage, unless Count as Tanks below says otherwise."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "Self-Buffs"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "Self Only"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"Every buff you can put on yourself, pinned to the top of the window. Your group buffs are here too, for when they're on you. Group Buffs picks who else gets them."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "Any one aspect counts."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "Any one of your blessings counts."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "Any one armor counts."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "Any one aura counts."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "Any one shield counts."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "Any one armor counts."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "Either demon buff counts."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "Off"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "When Missing"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "Flasks & Elixirs"
L["BUFF_DUTY_ROW_OTHER"] = "Other Buffs"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "When to Offer"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"Sets when the window shows these buffs. Pick always, in any party or raid, or only in a raid."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "Always"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "In Party or Raid"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "In Raid"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "Use with %s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] = "Your %s key casts these too. Off, they're click-only in the window."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	"Buff food you carry, offered in the window when you're missing its buff. To keep one out, turn it off under %s in the window's Options."
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'Shows while you\'re missing "%s" and carry buff food. Click it in the window to eat your best one.'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "Scrolls"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "Consumables"
L["BUFF_DUTY_SCROLL_TYPES"] = "Scroll Types"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	"Scrolls you carry, offered in the window when you're missing their buff. To keep one out, turn it off under Scrolls in the window's Options."
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"Shows a scroll for each scroll buff you're missing while you carry that scroll. Click one in the window to read it. The scroll types it watches are the ones checked below."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "Mage Scrolls"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"Mage scrolls you carry and can read, offered in the window when their imbue, familiar, or buff is missing. To keep one out, turn it off under Mage Scrolls in the window's Options."
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"Shows each Mage scroll in your bags that you can read while its imbue, familiar, or buff is missing. Click one in the window to read it."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	"Flasks and elixirs you carry, offered in the window when you're missing their buff. To keep one out, turn it off under Flasks & Elixirs in the window's Options."
L["BUFF_DUTY_ELIXIRS"] = "Elixirs"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"Shows each elixir in your bags whose buff you're missing, unless a buff already on you takes its place. Click one in the window to drink it."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"Other consumables you carry, each with its own setting, offered in the window when you're missing their buff."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "Weapon Buffs"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"Check what each weapon should carry. The window offers it when it's missing or running low, if it's in your bags and fits the weapon."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "Oils"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "Stones"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "Lures"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"Offers %s for your %s. While the weapon carries none of your checked choices, each one you have is offered."
L["BUFF_DUTY_SELF_ENABLE"] = "Self-Buffs"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"Shows your own buffs at the top of the window when they're missing or running low. These are the ones only you can put on yourself, like an armor or Inner Fire, and your group buffs, on you. Pick which ones under Self-Buffs."
L["BUFF_DUTY_WEAPON_ENABLE"] = "Weapon Buffs"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"Shows the poisons, imbues, oils, stones, and lures your weapons are missing or running low on, with your self-buffs at the top of the window. Click one to put it on. Pick which ones under Weapon Buffs."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "Cast on %s"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "Remove from List"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "Applies to your %s."
L["BUFF_DUTY_TOOLTIP_USE"] = "No one in your group has a Soulstone yet. Uses one on %s."
L["BUFF_DUTY_TOOLTIP_CREATE"] = "No one in your group has a Soulstone yet. Creates one."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "Your group's Soulstone is about to run out. Uses one on %s."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "Your group's Soulstone is about to run out. Creates one."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "None in your bags. Creates one."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "Uses one from your bags."
L["BUFF_DUTY_TOOLTIP_READ"] = "Reads one from your bags."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "Options"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "All Buff Duty Settings"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "Window Opacity"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "Font"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "Game Default"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "Font Size"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "Show Macro Reminder"
--[[
    The window's category menus, each opened by its category line's arrow:
    When to Offer (BUFF_DUTY_ROW_WHEN), Refresh Under (BUFF_DUTY_REFRESH), Use
    with Cast Next Buff (BUFF_DUTY_ROW_KEY), Show Missing Inventory, then what
    the category uses, each On or Off. Every *_DESCRIPTION here is hover text on
    the category's page in All Buff Duty Settings, which carries the same
    settings, and BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY is that page's own switch.
    Missing Inventory! is the red line in the window. %s in
    BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT is the spell, food, scroll or elixir.
]]
L["BUFF_DUTY_MISSING_INVENTORY"] = "Missing Inventory!"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "Show in Buff Duty"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "Shows this category in the Buff Duty window."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] = "Shows these buffs once they wear off, or once they're down to this much time."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "Show Missing Inventory"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'Shows "Missing Inventory!" in the window when the buff isn\'t on you and nothing in your bags gives it.'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "Timing"
L["BUFF_DUTY_MENU_EXTRAS"] = "Extras"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "In Your Bags"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "None in your bags."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "No buffs for your class."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "None"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "Form"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	"Picks the form the window offers you while you're not in it. None never shifts you."
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "Other Players"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "Party or Raid"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "Raid Groups"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "Group %d"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "Raid Players"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "Skip Offline Players"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] = "Offers %s in the window when you're missing its buff. Off skips it."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "Buff Food"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "Eats one from your bags. Stay seated until you're Well Fed."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "Casts on %s and their party."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "Needed by %s."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "Ask %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "Whispers %s a friendly ask."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "Already asked %s. You can ask again in %d min."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "Ask in %s"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "Whisper %s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "Missing"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d People"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	"Buff Duty is closed until you join a group, log in again, or reload. Toggle under Buff Duty in the mini-map menu brings it back."

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "Cast Next Buff"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "Waiting for %s to come into range."
L["BUFF_KEY_DONE"] = "Everyone's buffed. Good to Go!"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s is out of sight."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s is out of range."
L["BUFF_KEY_MOVING_ON"] = "Moving on to %s."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] = "Skipped %s, who's PvP-flagged. To buff them anyway, turn on Buff PvP-Flagged Players."
L["BUFF_KEY_OFF"] = "Buff Duty is off."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "Put Buff Duty on Your Bars"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"Couldn't make the %s macro because your General macros are full. Delete one you no longer use, then click again."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "Unlearned"
L["SECTION_CONSUMABLES"] = "Consumable Macros"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "Macro Text"
L["MENU_GROUP_MACRO_STORAGE"] = "Macro Storage"
L["MENU_MACRO_TAB_CHARACTER"] = "Character"
L["MENU_MACRO_TAB_GENERAL"] = "General"
L["MENU_MACRO_TAB_NOTE"] = "Moves the macro now and keeps it on your action bars."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "Dynamic Rank"
L["MENU_DYNAMIC_RANK_NOTE"] = "Dynamic Rank, based on a friendly player's level, only updates out of combat."
L["MENU_CAST_AT_CURSOR"] = "Cast at Cursor"
L["MENU_TARGET_NEAREST_ENEMY"] = "Target Nearest Enemy"
L["MENU_TARGET_NEAREST_FRIEND"] = "Target Nearest Friend"
L["MENU_CAST_IF_SUMMONED"] = "Cast %s If Summoned"
L["MENU_NEVER_TURN_OFF"] = "Never Turn Off"
L["MENU_LEAVE_FORM_BEFORE"] = "Leave Form Before Casting"
L["MENU_RIGHT_CLICK_FOR"] = "Right-Click for %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "Right-Click for Group Version"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "All %d %s"
L["MENU_ONCE_PER_COMBAT"] = "Cast Once per Combat"
L["MENU_ONCE_PER_TARGET"] = "Cast Once per Target"
L["MENU_HIDE_ERRORS"] = "Hide Errors"
L["MENU_MUTE_ERRORS"] = "Mute Errors"
L["MENU_SWITCH_TO"] = "Switch to %s"
L["MENU_START_AUTO_ATTACK"] = "Start Auto Attack"
L["MENU_STOP_ATTACK"] = "Stop Attack"
L["MENU_START_AUTO_SHOT"] = "Start Auto Shot"
L["MENU_START_PET_ATTACK"] = "Start Pet Attack"
L["MENU_START_WAND"] = "Start Wand"
L["MENU_STOP_CASTING"] = "Stop Casting"
L["MENU_STOP_CASTING_NOTE"] = "Use Stop Casting on spells that can't wait, like interrupts and dispels."
L["MENU_STOP_IF_CHANNELING"] = "Not While Channeling"
L["MENU_STOP_IF_STEALTHED"] = "Not While Stealthed"
L["MENU_DUPLICATE"] = "Duplicate"
L["MENU_DELETE"] = "Delete"
L["MENU_DELETE_USED_ONE"] = "Used on 1 Bar"
L["MENU_DELETE_USED"] = "Used on %d Bars"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "Cast"
L["MENU_HEADING_MACRO"] = "Macro"
L["MENU_GROUP_RANK"] = "Rank"
L["MENU_GROUP_WHEN"] = "When"
L["MENU_GROUP_FIRST"] = "First"
L["MENU_GROUP_THEN"] = "Then"
L["MENU_GROUP_ERRORS"] = "Error Messages"
L["MENU_GROUP_GROUPED"] = "Grouped Spells"
L["MENU_GROUP_TARGET"] = "Target"
L["MENU_PRIORITY_1"] = "First Priority"
L["MENU_PRIORITY_2"] = "Second Priority"
L["MENU_PRIORITY_3"] = "Third Priority"
L["MENU_UNIT_NONE"] = "None"
L["MENU_UNIT_TARGET"] = "Target"
L["MENU_UNIT_SELF"] = "Self"
L["MENU_UNIT_PET"] = "Pet"
L["MENU_UNIT_FOCUS"] = "Focus"
L["MENU_UNIT_TARGETS_TARGET"] = "Target of Target"
L["MENU_UNIT_MOUSEOVER"] = "Mouseover"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "Then %s."
L["MENU_TARGET_THEN_NEXT"] = ", then %s"
L["MENU_OPTIONS_COUNT"] = "%d Options"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d Condition"
L["MENU_CONDITIONS_COUNT"] = "%d Conditions"
L["MENU_HIGHEST"] = "Max Rank"
L["MENU_ANY_TIME"] = "Any Time"
L["MENU_IN_COMBAT"] = "In Combat"
L["MENU_EVERY_PRESS"] = "Every Press"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] = "Not learned yet. Check it now and the macro takes it up once you learn it."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "Use %s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "Conditionals"
L["MENU_RIGHT_CLICK_TAKEN"] = "A Conditional uses Right-Click. Remove it to turn this on."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "Conditionals"
L["CONDITIONALS_HINT"] = "Checked top to bottom; the first that matches casts."
L["CONDITIONALS_OTHERWISE"] = "Otherwise"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "and"
L["CONDITIONALS_AND_ADD"] = "+ And"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "Removes the second condition."
L["CONDITIONALS_ADD"] = "+ Add Condition"
L["CONDITIONALS_ADD_DESCRIPTION"] = "Adds a row at the bottom. Pick its condition, then the spell it casts."
L["CONDITIONALS_ADD_LIMIT"] = "Up to %d rows. Each one adds to the macro text, which holds 255 bytes."
L["CONDITIONALS_PICK_SPELL"] = "Pick a Spell"
L["CONDITIONALS_PICKING"] = "Click a Spell on the Page"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"Click here, then click a spell on the page to cast it in this row. Or drag a spell from the page onto this slot."
L["CONDITIONALS_PICK_BANNER"] = "Click a spell to use it. Esc or Right-Click cancels."
L["CONDITIONALS_CANNOT_PICK"] = "Only a learned spell can be cast by a conditional."
L["CONDITIONALS_EMPTY"] = "No conditions yet. Add one to cast another spell while Shift is held, in combat, and more."
L["CONDITIONALS_SHADOWED"] = "Never casts. Row %d above matches whenever this one does, and casts first."
L["CONDITIONALS_KEY_DRAG"] = "Drag a Spell Here"
L["CONDITIONALS_ACTION_DROP"] = "Cast It in This Row"
L["CONDITIONALS_ACTION_PICK"] = "Pick from the Page"
L["CONDITIONALS_ACTION_USE"] = "Use in Conditional"
L["CONDITIONALS_ACTION_CANCEL"] = "Cancel Picking"
L["CONDITIONALS_REMOVE"] = "Remove"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "Removes this row."
L["CONDITIONALS_REORDER"] = "Reorder"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"Drag onto another row to move this one there. The first row that matches casts."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s: %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Shift Held"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] = "Matches while you hold Shift as you press the macro."
L["CONDITION_CTRL"] = "Ctrl Held"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "Matches while you hold Ctrl as you press the macro."
L["CONDITION_ALT"] = "Alt Held"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "Matches while you hold Alt as you press the macro."
L["CONDITION_RIGHT_CLICK"] = "Right-Click"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] = "Matches when you Right-Click the macro on your action bar."
L["CONDITION_IN_COMBAT"] = "In Combat"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "Matches while you're in combat."
L["CONDITION_OUT_OF_COMBAT"] = "Out of Combat"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "Matches while you're out of combat."
L["CONDITION_SPEC_1"] = "Spec 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "Matches while your first talent spec is active."
L["CONDITION_SPEC_2"] = "Spec 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "Matches while your second talent spec is active."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (Current)"
L["CONDITION_COMBAT_BLOCKED"] =
	"Not available while When is set to In Combat or Out of Combat. The macro already does nothing on the other side, so this would always match, or never."
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	"Not available while Grouped Spells has Right-Click for %s on, which already takes the Right-Click. Turn that off to use Right-Click here."

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "Cast Sequence"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d Steps"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "Cast Sequence"
L["CAST_SEQUENCE_HINT"] = "Each press casts the next step. A step that fails is tried again on the next press."
L["CAST_SEQUENCE_FIRST"] = "First"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "The macro's own spell always comes first."
L["CAST_SEQUENCE_ADD"] = "+ Add Step"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "Adds a step at the end. Then pick the spell it casts."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"Up to %d steps after the macro's own. Each one adds to the macro text, which holds 255 bytes."
L["CAST_SEQUENCE_CANNOT_PICK"] = "Only a learned spell, and not Shoot, can be a step in a cast sequence."
L["CAST_SEQUENCE_ACTION_DROP"] = "Cast It in This Step"
L["CAST_SEQUENCE_ACTION_USE"] = "Use in Cast Sequence"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "Removes this step."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "Drag onto another step to move this one there."
L["CAST_SEQUENCE_END"] = "After the Last Step"
L["CAST_SEQUENCE_END_LOOP"] = "Start Over"
L["CAST_SEQUENCE_END_STOP"] = "Stop"
L["CAST_SEQUENCE_RESET"] = "Start Over When"
L["CAST_SEQUENCE_RESET_NEVER"] = "Off"
L["CAST_SEQUENCE_RESET_TARGET"] = "Target Changes"
L["CAST_SEQUENCE_RESET_COMBAT"] = "Combat Ends"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Shift Held"
L["CAST_SEQUENCE_RESET_CTRL"] = "Ctrl Held"
L["CAST_SEQUENCE_RESET_ALT"] = "Alt Held"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "Seconds Idle"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "Off"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d Seconds"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	"Stops for good. After the last step, this macro does nothing until you change it or reload. To start it over, pick something under Start Over When or Seconds Idle."
L["CAST_SEQUENCE_PET_BLOCKED"] =
	"Waits while Cast If Summoned casts %s, which writes a cast line of its own. Turn that off to use the sequence."
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"Click here, then click a spell on the page to cast it in this step. Or drag a spell from the page onto this slot."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "%d-Step Sequence"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "Show All Spell Ranks"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "Show Grouped Spells"
L["SETTINGS_SHOW_UNLEARNED"] = "Show Unlearned Spells"
L["SETTINGS_MARK_ALL_PLACED"] = "Mark All Spells as Placed"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	"Stops every macro on this page from glowing, whether or not it's on your bars. A spell you learn later still glows until you place it. Highlight Unplaced Spells Again in the gear menu undoes it."
L["SETTINGS_HIGHLIGHT_AGAIN"] = "Highlight Unplaced Spells Again"
L["SORT_BY_CATEGORY"] = "Sort by Category"
L["SORT_BY_SCHOOL"] = "Sort by School"
L["CATEGORY_ATTACKS"] = "Attacks"
L["CATEGORY_FINISHERS"] = "Finishing Moves"
L["CATEGORY_CROWD_CONTROL"] = "Crowd Control"
L["CATEGORY_HYBRID"] = "Hybrid"
L["CATEGORY_HEALS"] = "Heals"
L["CATEGORY_BUFFS"] = "Buffs"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "Offensive Cooldowns"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "Defensive Cooldowns"
L["CATEGORY_SELF_BUFFS"] = "Self-Buffs"
L["CATEGORY_SHOCKS"] = "Shocks"
L["CATEGORY_TRAPS"] = "Traps"
L["CATEGORY_TOTEMS"] = "Totems"
L["CATEGORY_SEALS"] = "Seals"
L["CATEGORY_BLESSINGS"] = "Blessings"
L["CATEGORY_CURSES"] = "Curses"
L["CATEGORY_PETS"] = "Pets"
L["KIND_RESURRECT"] = "Resurrections"
L["CATEGORY_TELEPORTS"] = "Teleports & Portals"
L["CATEGORY_UTILITY"] = "Utility"
L["CATEGORY_THREAT"] = "Taunts & Threat"
L["SUBCATEGORY_BASIC_ATTACKS"] = "Basic Attacks"
L["CATEGORY_STANCES"] = "Stances"
L["CATEGORY_FORMS"] = "Forms"
L["CATEGORY_AURAS"] = "Auras"
L["CATEGORY_ASPECTS"] = "Aspects"
L["CATEGORY_RACIALS"] = "Racials"
L["CATEGORY_TRACKING"] = "Tracking"
L["CATEGORY_PROFESSIONS"] = "Professions"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "Pet"
L["SUBTEXT_CURSOR"] = "Cursor"
L["SUBTEXT_STANCE"] = "Stance"
L["SUBTEXT_USE_ITEMS"] = "Use Items"
L["SUBTEXT_PET_ATTACK"] = "Pet Attack"
L["SUBTEXT_DYNAMIC_RANK"] = "Dynamic Rank"
L["SUBTEXT_DYNAMIC_ITEM"] = "Dynamic Item"
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "Dynamic Rank, Dynamic Item"
L["SUBTEXT_MAX_RANK"] = "Max Rank"
L["SUBTEXT_TARGET_ENEMY"] = "Nearest Enemy"
L["SUBTEXT_TARGET_FRIEND"] = "Nearest Friend"
L["SUBTEXT_TARGET_PRIORITY"] = "Target"
L["SUBTEXT_GROUPED_SPELLS"] = "Grouped"
L["SUBTEXT_ONCE_PER_COMBAT"] = "Once per Combat"
L["SUBTEXT_ONCE_PER_TARGET"] = "Once per Target"
L["SUBTEXT_NO_COMBAT"] = "Out of Combat"
L["SUBTEXT_LEAVE_FORM"] = "Leave Form"
L["SUBTEXT_NO_TOGGLE"] = "Never Turn Off"
L["SUBTEXT_WAND"] = "Wand"
L["SUBTEXT_START_ATTACK"] = "Auto Attack"
L["SUBTEXT_STOP_ATTACK"] = "Stop Attack"
L["SUBTEXT_STOP_CASTING"] = "Stop Casting"
L["SUBTEXT_STOP_IF_CHANNELING"] = "Not While Channeling"
L["SUBTEXT_STOP_IF_STEALTHED"] = "Not While Stealthed"
L["SUBTEXT_HIDE_ERRORS"] = "Hide Errors"
L["SUBTEXT_MUTE_ERRORS"] = "Mute Errors"
L["SUBTEXT_OPTIONS_COUNT"] = "%d Options"
L["SUBTEXT_TOO_LONG"] = "Too Long"
L["SUBTEXT_LEARN_LEVEL"] = "Level %d"
L["SUBTEXT_TALENT"] = "Talent"
L["SUBTEXT_LEARN_RANK"] = "Learn %s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "Teach Pet"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "Not Learned Yet"
L["TOOLTIP_LEARN_LEVEL"] = "Your class trainer teaches it at level %d."
L["TOOLTIP_LEARN_TALENT"] = "Learned from your talents."
L["TOOLTIP_NOT_ON_BARS"] = "Not on Your Action Bars"
L["TOOLTIP_TOO_LONG"] = "Too long at %d / %d bytes. Turn an option off to shorten it."
L["TOOLTIP_OPTIONS_ON"] = "Options On: %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "Click or Drag"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "Place on Your Action Bars"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "Right-Click"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "Macro Options"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "Settings and Ignore List"
L["MENU_CONSUMABLE_SETTINGS"] = "%s Settings"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "Middle-Click"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "Reset Macro Options"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "Reset All %d %s"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s is back to its default options."
L["CHAT_CATEGORY_OPTIONS_RESET"] = "Every macro in %s is back to its default options."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "Reset the options on %s's macro?"
L["POPUP_RESET_MACRO_BOTH"] = "Its Conditionals and Cast Sequence are cleared too."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "Its Conditionals are cleared too."
L["POPUP_RESET_MACRO_SEQUENCE"] = "Its Cast Sequence is cleared too."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "Delete %s's macro?"
L["POPUP_RESET_CATEGORY"] = "Reset the options on every macro in %s?"
L["POPUP_RESET_CATEGORY_NOTE"] = "Their Conditionals and Cast Sequences are cleared too."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "%s Macro"

L["TOOLTIP_KEY_CLICK"] = "Click"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "Show in Enhanced Spellbook"
L["WHATS_NEXT_CLICK_PET"] = "Show in Pet Spellbook"

-- Page: Layout
L["PAGE_EMPTY"] = "No macros yet. Visit your class trainer to learn your first spells."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "No macros match. Clear the filter box or pick %s."
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "Everything here is on your bars. Pick %s to see every spell."
L["PAGE_FILTER"] = "Filter Spells"
L["FILTER_ALL_SCHOOLS"] = "All Schools"
L["FILTER_ALL_CATEGORIES"] = "All Categories"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "Not on Your Bars"
L["PAGE_MACRO_SLOTS"] = "Macro Slots"
L["TOOLTIP_MACRO_SLOTS"] =
	"Each macro you place takes a macro slot. Character slots belong to this character and fill first. General slots are shared by every character on your account."
L["PAGE_MACRO_GENERAL"] = "General"
L["PAGE_MACRO_CHARACTER"] = "Character"
L["PAGE_NO_MATCHES_FOR"] = 'No spells match "%s".'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(Continued)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "What's Next?"
L["WHATS_NEXT_EMPTY"] = "No spells to list."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	"Nothing new to learn right now. Check %s in the gear menu to see what you've learned."
L["WHATS_NEXT_ALL_SOURCES"] = "All Sources"
L["WHATS_NEXT_ANY_LEVEL"] = "Any Level"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "Available Now"
L["WHATS_NEXT_TRAIN_ALL"] = "Train All"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "Total"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "Train %d spells for %s?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "Train 1 spell for %s?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "Trained %d of %d for %s. Not enough gold for %s."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "Not enough gold for %s."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "You can now learn:"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "Don't forget, you can also learn:"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "Your pet can now learn:"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "Don't forget, your pet can also learn:"
L["LEVEL_UP_DEMON_SPELLS"] = "Your demons can now learn:"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "Available Now"
L["WHATS_NEXT_STATUS_SOON"] = "Coming Soon"
L["WHATS_NEXT_STATUS_LATER"] = "Not Yet Available"
L["WHATS_NEXT_STATUS_MISSING"] = "Needs Another Spell"
L["WHATS_NEXT_STATUS_TALENT"] = "Talents Not Taken"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "Talents and Runes Not Taken"
L["WHATS_NEXT_STATUS_KNOWN"] = "Known"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "Available Now"
L["WHATS_NEXT_SHORT_SOON"] = "Coming Soon"
L["WHATS_NEXT_SHORT_LATER"] = "Not Yet"
L["WHATS_NEXT_SHORT_MISSING"] = "Needs Another Spell"
L["WHATS_NEXT_SHORT_TALENT"] = "Not Taken"
L["WHATS_NEXT_SHORT_KNOWN"] = "Known"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "Starting Spell"
L["WHATS_NEXT_SOURCE_TRAINER"] = "Trainer"
L["WHATS_NEXT_SOURCE_BOOK"] = "Book"
L["WHATS_NEXT_SOURCE_QUEST"] = "Quest"
L["WHATS_NEXT_SOURCE_TALENT"] = "Talent"
L["WHATS_NEXT_SOURCE_RUNE"] = "Rune"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "Learned From"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "Required Level"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "Your class starts with it."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "Your class trainer teaches it."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "An item teaches it, such as a book from a dungeon or raid."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "A class quest teaches it. Your class trainer can point you to it."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "Spend a talent point on it to learn it."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "Engrave its rune to learn it."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "Learn %s first."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "%s Ranks"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + Left-Click"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "Link in Chat"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "Sort by Availability"
L["WHATS_NEXT_SORT_LEVEL"] = "Sort by Level"
L["WHATS_NEXT_SHOW_KNOWN"] = "Show Known Spells"
L["WHATS_NEXT_SHOW_TALENTS"] = "Show Talents Not Taken"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "Show Talents and Runes Not Taken"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "Pet Spellbook"
L["PET_SPELLBOOK_EMPTY"] = "Your pet has no spells to list."
L["PET_SPELLBOOK_NO_PET"] = "No pet out. Summon your pet to see its spells."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "Abilities"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "Passive"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "Autocast On"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "Autocast Off"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "Pet What's Next?"
L["WHATS_NEXT_PET_EMPTY"] = "No pet abilities to list."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	"Nothing new to learn right now. Check %s in the gear menu to see what your pet knows."
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s, Level %d %s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s: %d of %d"
L["WHATS_NEXT_PET_NO_PET"] = "No pet out. Showing what you've learned with Beast Training."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] = "No pet out. Summon your pet to see what it already knows."
L["WHATS_NEXT_PET_NO_DEMON"] = "No demon out. Summon one to see what it already knows."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "Ready to Teach"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "Other Families' Abilities"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "Ready to Teach"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "Other Family"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "Pet Trainer"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "Hunter Trainer"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "Taming"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "Demon Trainer"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "Required Pet Level"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"A pet trainer teaches it to you. Then teach it to your pet with Beast Training."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] = "Your Hunter trainer teaches it to the pet you have out."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"Tame a beast that knows it and fight alongside it until you learn it. Then teach it to any pet that can learn it with Beast Training."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"Tame a beast that knows it, and your new pet comes with it. Nothing teaches it to a pet you already have."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] = "You know it. Teach it to your pet with Beast Training."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"Buy its grimoire from a demon trainer, then use it while the demon that learns it is summoned."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "Your demon trainer teaches it."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "Grimoire"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] = "Its grimoire is in your bags. Use it while this demon is summoned."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "Your pet can't learn it."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "Beasts That Know It"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "Show Known Abilities"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "Show Other Families' Abilities"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "Key Bindings"
L["OPTIONS_KEY_SET"] = "Set Key"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Opens the game's key binding list, where Good to Go has its own section."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"Opens and closes Enhanced Spellbook. It also has its own tab in your spellbook."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"Casts the next buff your Buff Duty window offers, one per press, out of combat."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"To press it from a macro, copy the line below into one. Click it, then press Ctrl+A and Ctrl+C."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "Spell Rank Tooltips"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	"Every ability's tooltip lists its ranks, each marked Known or with the level it needs. It's a quick self-check that you're using your best rank, so you can always play at your best. The ranks don't show during combat, so your tooltips stay short when it counts."
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "Enable Spell Rank Tooltips"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"Adds each ability's ranks to its tooltip on your action bars, in the game's spellbook, and in other add-ons. Off leaves those tooltips as the game shows them. Enhanced Spellbook's own window shows the ranks either way."
L["OPTIONS_SWAP_NEW_RANKS"] = "Swap New Ranks Onto Your Bars"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"When you close a class trainer's window, each spell you just learned takes the place of its lower ranks on your action bars. In combat, it waits until combat ends."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "Swapped %s Rank %d for Rank %d on 1 button."
L["SPELLBOOK_RANK_SWAP_BARS"] = "Swapped %s Rank %d for Rank %d on %d buttons."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "Swapped new ranks of %d spells onto %d buttons."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "Update Old Ranks on Your Bars"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d Buttons"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 Button"
L["OPTIONS_DELETE_MACROS_HEADER"] = "Delete Macros"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"Deletes the macros Enhanced Spellbook made, which also takes them off your action bars. Your own macros are never touched, and the page makes any of them again when you click or drag it."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "This Character's Macros"
L["OPTIONS_DELETE"] = "Delete"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"Deletes Enhanced Spellbook's macros from this character's macro tab. Your other characters keep theirs until you do the same on them."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"Delete all of Enhanced Spellbook's macros on this character? They come off your action bars too."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"Deletes Enhanced Spellbook's macros from the General macro tab, which every character on your account shares, so your other characters lose theirs there too."
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"Delete all of Enhanced Spellbook's General macros? Every character on your account loses them, and they come off your action bars too."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "Toggle Enhanced Spellbook"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "As a safety precaution, the key binding list cannot be opened during combat."
L["KEY_BINDINGS_LOCATION"] = "Open the game menu, then %s, then %s, and find the Good to Go section."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] = "No free macro slots. Delete a few of your macros in /m to make room."
L["ERROR_MACRO_WINDOW_OPEN"] = "Close the Macros window first."
L["ERROR_MACRO_COMBAT"] = "Macros can't change during combat. Try again once it ends."
L["CHAT_MACROS_DELETED"] = "Deleted %d macros."
L["CHAT_MACROS_DELETED_ONE"] = "Deleted 1 macro."
L["CHAT_MACRO_TOO_LONG"] =
	'The "%s" macro is %d bytes with its options on, over the %d a macro holds. Turn an option off to shorten it.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'The "%s" macro is %d bytes, over the %d a macro holds, so its last line is cut off.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "Currency Replenish"
L["CURRENCY_REPLENISH_OPEN"] = "Open Currency Replenish"
L["CURRENCY_REPLENISH_CLOSE"] = "Close Currency Replenish"
L["CURRENCY_REPLENISH_OPTIONS"] = "Options"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "All Currency Replenish Settings"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "Bank"
L["CURRENCY_REPLENISH_NO_BANK"] = "None"
L["CURRENCY_REPLENISH_CHARACTER"] = "Character"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "Current Amount"
L["CURRENCY_REPLENISH_KEEPS"] = "Target Amount"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "Recorded %s ago"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "Your bank sends the gold, so it's never topped up."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "Other Amount"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "Target Amount for %s, in gold\n\nLeave it empty to turn it off."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "Skip Top-Ups Under %s"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"Replenish leaves out a character short by less than %s, which isn't worth a mail."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "Replenish"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "Send Excess to Bank"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "Sending."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "Pick a bank first."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "Set your Target Amount first."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "At or under your Target Amount of %s."
L["CURRENCY_REPLENISH_REASON_FULL"] = "Everyone is full."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "Log in on your other characters to add them here."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "Set someone's Target Amount first."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "Not enough gold."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "Sent %s to %s."
L["CURRENCY_REPLENISH_REPLENISHED"] = "Replenished %d characters with %s."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "Replenished %d character with %s."
L["CURRENCY_REPLENISH_SHORT_BY"] = "%s is %s short"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "Out of gold. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "Stopped at %s. The mail didn't go through."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "Stopped at %s. The mailbox closed."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "Stopped at %s. Not enough gold for the mail."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "Currency Replenish"
L["SWITCH_CURRENCY_REPLENISH"] = "Enable Currency Replenish"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Adds a coins tab to the mailbox. Your characters mail your bank character the gold over what they keep, and the bank mails them back up to it. Off removes the tab; your bank and Target Amounts stay saved."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Pick a bank character and how much gold each character keeps, from the coins tab on the mailbox. Your other characters mail the bank what they have over their Target Amount, and the bank mails them back up to it."
