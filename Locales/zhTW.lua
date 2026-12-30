local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "zhTW")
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
	"版本 %s。設定（包括停用此訊息的選項）位於 選項 > 插件 > Good to Go。喜歡這個插件嗎？告訴朋友，在 CurseForge 上收藏它，或在它的 GitHub 頁面上點擊 Star。(="
L["OPTIONS_LEVEL_UP_TITLE"] = "幫助 Good to Go 升級"
L["OPTIONS_LEVEL_UP_THANKS"] = "感謝你選擇 Good to Go！"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- 繃帶"
L["MACRO_EXPLOSIVES"] = "- 爆炸物"
L["MACRO_FEED_PET"] = "- 餵養寵物"
L["MACRO_FISHING_LURE"] = "- 釣魚魚餌"
L["MACRO_FOOD"] = "- 食物"
L["MACRO_HEALTH_POTION"] = "- 治療藥水"
L["MACRO_HEALTHSTONE"] = "- 治療石"
L["MACRO_MANA_GEM"] = "- 法力寶石"
L["MACRO_MANA_POTION"] = "- 法力藥水"
L["MACRO_POISONS"] = "- 毒藥"
L["MACRO_SOULSTONE"] = "- 靈魂石"
L["MACRO_WATER"] = "- 水"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = "、"
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s和%s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s和%s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s或%s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s或%s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "還有 %d 個。"
--[[
    A name with a detail after it: a Spellbook note and its settings ("Target (Mouseover, Self)"), a pet and
    its owner, a spell and its rank in Rank Watch ("[Arcane Intellect] (Rank 3)"), a beast and its level or
    level range in Pet What's Next? ("Forest Spider (5-6)"), or the Readiness Report's main talent tree and
    its point spread ("Frost (0/11/40)").
]]
L["NAME_WITH_DETAIL_FORMAT"] = "%s（%s）"
-- The decimal mark in a number the code prints, such as the Readiness Report's 2.5-minute choice.
L["DECIMAL_SEPARATOR"] = "."
-- Removes another character from the add-on, on the Inventory Report page and in Currency Replenish's menu; the confirm's %s is the character's name.
L["REMOVE_CHARACTER"] = "移除角色"
L["REMOVE_CHARACTER_CONFIRM"] =
	"要移除 %s 嗎？\n\n該角色的物品、金幣和補貨清單選擇將從 Good to Go 的所有地方清除。再次登入該角色時會重新加入。"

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

L["DIET_BREAD"] = "麵包"
L["DIET_CHEESE"] = "乳酪"
L["DIET_FISH"] = "魚"
L["DIET_FRUIT"] = "水果"
L["DIET_FUNGUS"] = "蘑菇"
L["DIET_MEAT"] = "肉"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"看來你發現了一個錯誤！%s (%s) 無法在 %s > %s (%s) 使用。請將此問題回報給我們，以便修正。謝謝！%s"
L["MESSAGE_NO_ITEM"] = "背包中未找到合適的%s。"
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"你的巨集欄位已滿，部分 Good to Go 巨集無法建立。請刪除不再使用的巨集來騰出欄位，或在 選項 > 插件 > Good to Go > 消耗品巨集 中關閉不需要的 Good to Go 巨集。"
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"你的巨集已準備就緒。輸入 %s，開啟%s分頁，然後將 - 食物、- 水 等巨集拖到你的快捷列上。"
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s 已加入此角色的忽略列表。"
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s 已從此角色的忽略列表中移除。"
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "已從此角色的忽略列表中清除 1 件物品。"
L["MESSAGE_IGNORE_CLEARED_MANY"] = "已從此角色的忽略列表中清除 %d 件物品。"

L["CHAT_OPTIONS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟選項介面。"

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

L["READINESS_TITLE"] = "就緒報告"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "沒有需要處理的問題。你已準備就緒。"
L["READINESS_AURAS_HIDDEN"] = "遊戲在此處對插件隱藏了增益，因此報告無法檢查它們。"
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s%s"
L["READINESS_CLAUSE_SEPARATOR"] = "。"

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "缺少增益："
L["READINESS_EXPIRING"] = "即將到期："
L["READINESS_MISSING_ITEMS"] = "缺少物品："
L["READINESS_DAMAGED_GEAR"] = "受損裝備："
L["READINESS_CHARACTER"] = "角色："
L["READINESS_QUESTIONABLE_GEAR"] = "裝備了非戰鬥裝備："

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
L["READINESS_FLASK"] = "精煉藥劑或 2 種藥劑"
L["READINESS_PET_FORMAT"] = "%s（寵物）"
L["READINESS_SCROLLS"] = "卷軸"
L["READINESS_SOULSTONE"] = "靈魂石未啟用"
L["READINESS_HEALTHSTONE"] = "治療石"
L["READINESS_MANA_GEM"] = "法力寶石"
L["READINESS_HEALING_POTION"] = "治療藥水"
L["READINESS_MANA_POTION"] = "法力藥水"
L["READINESS_BANDAGES"] = "繃帶"
L["READINESS_PVP_ON"] = "PvP 已開啟"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d 分鐘"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s 不足 1 分鐘"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 個未使用的天賦點"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d 個未使用的天賦點"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "你目前沒有任何對寵物有用的食物。"
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "你目前還沒有學會%s、%s、%s或%s。"
L["TIP_NO_HAND_POISON"] = "這把武器所選的毒藥已用完。"
L["FISHING_ALL_SET"] = "你已做好釣魚的全部準備。"

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "你目前還沒有學會%s。"

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "你的背包裡沒有%s了。右鍵點擊 %s 製造更多。"
L["TIP_EMPTY_CREATE"] = "你的背包裡沒有%s了。右鍵點擊 %s 製造一顆。"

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
L["MINIMAP_BEST_FOOD"] = "當前食物"
L["MINIMAP_NO_FOOD"] = "背包中沒有食物巨集可以使用的食物。"

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "忽略列表"
L["MINIMAP_IGNORE_LIST_NOTE"] = "點擊物品即可將其移出列表。"
L["MENU_IGNORE"] = "忽略"
L["MENU_CLEAR_IGNORE"] = "清除忽略列表"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "恭喜，你的補給已全部備齊！"
L["MINIMAP_RESTOCKER_EMPTY"] = "你的清單是空的。開啟它來挑選基礎物資或新增物品。"
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "沒有快用完或已用完的物品。"

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "購買你清單上的物品，並在銀行存取。"
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "輸出就緒報告"
L["MENU_OPTIONS"] = "GtG 選項"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "已暫停"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	"已暫停，直到你加入隊伍、重新登入、重新載入介面或點擊切換。"
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "已隱藏"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] = "此職業已關閉。請在所有增益值班設定的職業下勾選它。"
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] = "在此處隱藏。所有增益值班設定的顯示時機下未勾選%s。"
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	'在此處隱藏。所有增益值班設定的顯示時機下，%s已設為"在副本中"。'

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"請在所有增益值班設定的自身增益頁面中設定提供時機和剩餘低於此值時補充。"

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
L["NOTE_MACRO_FEED_PET"] = "餵養寵物巨集"
L["NOTE_MACRO_FOOD_WATER"] = "食物與水巨集"
L["NOTE_MACRO_MANA_GEM"] = "法力寶石巨集"
L["NOTE_MACRO_HEALTHSTONE"] = "治療石巨集"
L["NOTE_MACRO_BANDAGE"] = "繃帶巨集"
L["NOTE_MACRO_HEALTH_POTION"] = "治療藥水巨集"
L["NOTE_MACRO_MANA_POTION"] = "法力藥水巨集"
L["NOTE_MACRO_FOOD"] = "食物巨集"
L["NOTE_MACRO_WATER"] = "水巨集"
L["NOTE_MACRO_SOULSTONE"] = "靈魂石巨集"
L["NOTE_MACRO_POISONS"] = "毒藥巨集"
L["NOTE_MACRO_EXPLOSIVES"] = "爆炸物巨集"
L["NOTE_MACRO_FISHING_LURE"] = "釣魚魚餌巨集"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "召喚、餵養或復活"
L["NOTE_PET_MEND_CLICK"] = "右鍵點擊，或戰鬥中點擊"
L["NOTE_HOLD_SHIFT"] = "按住 Shift"
L["NOTE_PET_FORCE_REVIVE"] = "強制復活"
L["NOTE_HOLD_CONTROL"] = "按住 Ctrl"
L["NOTE_PET_DISMISS"] = "解散"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "製造"
L["NOTE_CREATE"] = "製造"
L["NOTE_RIGHT_CLICK_AGAIN"] = "再次右鍵點擊"
L["NOTE_CONJURE_LOWER_RANK"] = "製造低等級"
L["NOTE_CREATE_LOWER_RANK"] = "製造低等級"
L["NOTE_MAGE_TARGET_LEVEL"] = "以等級較低的玩家為目標，即可依其等級製造。"
L["NOTE_WARLOCK_TARGET_LEVEL"] = "以等級較低的玩家為目標，即可依其等級製造一顆治療石。"

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "塗到副手"
L["NOTE_APPLY_MAIN_HAND"] = "塗到主手"
L["NOTE_OPEN_POISONS_WINDOW"] = "打開毒藥視窗"
L["NOTE_POISONS_REPLACED"] = "自動替換舊毒藥。"

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "繃帶"
L["LABEL_EXPLOSIVE"] = "爆炸物"
L["LABEL_FOOD"] = "食物"
L["LABEL_HEALTH_POTION"] = "治療藥水"
L["LABEL_HEALTHSTONE"] = "治療石"
L["LABEL_MANA_GEM"] = "法力寶石"
L["LABEL_MANA_POTION"] = "法力藥水"
L["LABEL_PET_FOOD"] = "寵物食物"
L["LABEL_POISON"] = "毒藥"
L["LABEL_SOULSTONE"] = "靈魂石"
L["LABEL_WATER"] = "水"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "切換"
L["MENU_OPEN"] = "開啟"
L["MENU_CLOSE"] = "關閉"
L["MENU_CLICK_LEFT"] = "左鍵點擊"
L["MENU_CLICK_RIGHT"] = "右鍵點擊"
L["MENU_CLICK_MIDDLE"] = "中鍵點擊"

-- The words on the right of a block's title.
L["MENU_ON"] = "開啟"
L["MENU_OFF"] = "關閉"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "還有 %d 項"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_FEATURE_COUNT_ON"] = "%d 項開啟"
L["MENU_FEATURE_COUNT_OFF"] = "%d 項關閉"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "為每個法術提供一鍵巨集，並始終保持最新。"
L["MENU_OPEN_SPELLBOOK"] = "開啟強化法術書"
L["MENU_CLOSE_SPELLBOOK"] = "關閉強化法術書"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "背包中沒有寵物食物。"

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "%s巨集"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "單人"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "不在隊伍或團隊中時。"
L["GROUP_CONTEXT_PARTY"] = "隊伍"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] = "在隊伍中時，包括透過地城搜尋器進入的地城。"
L["GROUP_CONTEXT_RAID"] = "團隊"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] = "在團隊中時。戰場中的團隊算作戰場。"
L["GROUP_CONTEXT_BATTLEGROUND"] = "戰場"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] = "在戰場或競技場內時，無論你在哪種隊伍中。"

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
	"選擇你的食物巨集在哪些等級提供%s。可選任何等級、僅練等時或僅滿等時。下方的核取方塊選擇在哪些隊伍中。"
L["OPTIONS_MODE_CAPTION"] = "使用時機"
L["OPTIONS_GROUPS_NONE"] = "沒有勾選任何項目，因此永遠不會使用。"
L["LEVEL_FILTER_ANY"] = "任何等級"
L["LEVEL_FILTER_LEVELING"] = "練等時"
L["LEVEL_FILTER_MAX_LEVEL"] = "滿等時"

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
L["INVENTORY_REPORT_TITLE"] = "庫存報告"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s 郵件"
L["INVENTORY_REPORT_BAG"] = "%s 背包"
L["INVENTORY_REPORT_BANK"] = "%s 銀行"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "總計"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"自動更新的巨集，總是使用你最好的食物、水、藥水和治療石；自動購買材料與彈藥並存入銀行的補貨清單；一鍵施放缺少的增益；低等級法術提醒；以及為每個法術產生的滑鼠指向巨集。"

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "強化法術書"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"從法術書的新分頁一鍵為每個職業法術建立滑鼠指向、游標施放與自我施放巨集，不需要任何巨集語法。巨集會隨你升級、訓練和切換天賦自動更新。右鍵點擊即可加入專注目標、停止施法、自動攻擊、寵物攻擊或飾品。"
L["SPELLBOOK_IS_OFF"] = "強化法術書已關閉。請在 選項 > 插件 > Good to Go > 強化法術書 中開啟。"
L["SPELLBOOK_IN_COMBAT"] = "強化法術書將在戰鬥結束後開啟。"

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "啟用歡迎訊息"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "登入時在聊天視窗中輸出歡迎訊息。"

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "啟用小地圖按鈕"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "顯示小地圖按鈕。"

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
L["OPTIONS_FEATURES_HEADER"] = "功能"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"顯示一個視窗，列出隊伍中所有缺少你可施放增益的人。點擊圖示即可施放。"
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"根據你的補貨清單保持背包物資充足，向商人購買並在背包與銀行之間搬運物品，物資不足時也會提醒你。關閉後以上功能全部停止，包括補貨清單視窗。你的清單仍會保留。"
L["SWITCH_SPELLBOOK"] = "啟用強化法術書"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"在你的法術書中加入一個分頁，為你的法術建立滑鼠指向、游標施放與自我施放巨集，並隨你升級和訓練保持更新。關閉後會隱藏該分頁並停止更新。它絕不會刪除巨集；要刪除請使用強化法術書頁面上的刪除巨集按鈕。"
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"要關閉強化法術書嗎？它的分頁會從你的法術書中移除，它建立的巨集也不再隨你升級和訓練更新。這不會刪除那些巨集。它們會以目前的樣子留在你的快捷列上。"
L["SWITCH_MACROS"] = "啟用消耗品巨集"
L["SWITCH_MACROS_DESCRIPTION"] =
	'隨著背包內容變化，讓你的食物、水、藥水和其他消耗品巨集始終指向背包中最好的物品。關閉後會停止更新，每個巨集都保持最後的狀態。它絕不會刪除巨集；要刪除請在消耗品巨集頁面的"要建立的巨集"中取消勾選。'
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"要關閉消耗品巨集嗎？你的巨集將不再隨背包變化而更新，因此某個按鈕可能會一直嘗試使用你已用完的物品。這不會刪除那些巨集。它們會以目前的樣子留在你的快捷列上。"
L["SWITCH_INVENTORY_REPORT"] = "啟用庫存報告"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"在物品提示中加入你的背包、銀行、郵箱以及本伺服器其他角色身上各有多少件該物品。如果其他插件已經顯示這些數量，可以將它關閉。"
L["SWITCH_READINESS_REPORT"] = "啟用就緒報告"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"準備確認開始時，以及進入地城或團隊副本時，輸出一份僅你可見的清單，列出你仍需處理的事項，例如缺少的增益、藥水或受損的裝備。你已準備就緒時則不會輸出任何內容。"

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "啟用 Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "範例"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "重設"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "重設位置"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "將視窗放回它最初出現的位置。"
L["OPTIONS_FEATURE_OFF_STATUS"] = "%s已關閉，因此這些設定不會生效。它的開關在%s頁面上。"

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "訊息傳送語言"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"設定 Good to Go 密語其他玩家時使用的語言。選擇其他語言會換成該語言的預設文字，除非你寫了自己的文字。"
L["WHISPER_TEXT"] = "密語內容"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "重設%s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "將此密語恢復為傳送語言的預設文字。"
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"附加在 Good to Go 傳送的每則密語後，讓其他玩家知道這是插件傳出的。"
L["WHISPER_TOO_LONG"] = "內容過長，將改為傳送預設文字。"
L["WHISPER_TEST"] = "傳送測試給自己"
L["WHISPER_TEST_DESCRIPTION"] = "將範例密語給你，讓你看到與其他玩家完全相同的樣子。"

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "開啟此插件的選項介面。"
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "開啟你的補貨清單。"

L["OPTIONS_LEVEL_UP_INTRO"] =
	"這個插件由熱愛這款遊戲、希望讓每個人都盡可能玩得開心的玩家打造。我們永遠不會請求捐款。真正讓我們滿足的，是知道我們的努力讓你的遊戲體驗更好了一點。如果確實如此，我們很想聽你說說！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是你可以幫助我們接觸更多玩家的幾種方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享回饋：發現了錯誤或有新點子？請在 Discord 上告訴我們。你的回饋能幫助我們改進插件，也隨時歡迎提交拉取請求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告訴朋友：認識可能會喜歡這個插件的人嗎？告訴他們吧。口耳相傳能幫助更多玩家發現優秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：打開下方的 CurseForge 連結，登入後點擊 Download 按鈕下方的星號。收藏能幫助更多玩家發現這個插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上點 Star：打開下方的 GitHub 連結，登入後點擊右上角的 Star。星號能幫助專案取得更多免費開發者工具的資格。"

L["OPTIONS_FEEDBACK"] = "回饋與支援"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "回饋與支援連結"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要複製連結，請點擊其輸入框，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "消耗品巨集"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go 會為每種消耗品各建立一個巨集，並隨著背包變化保持更新，讓你快捷列上的按鈕始終取用你身上最好的物品。請在下方選擇要建立哪些巨集；每個巨集的設定都在此頁下方各自的頁面中。"

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "快捷列"
L["OPTIONS_MACRO_NAMES"] = "在按鈕上顯示巨集名稱"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"在你的快捷列按鈕上顯示巨集名稱文字，Good to Go 預設會隱藏這些文字。"

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "要建立的巨集"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	'選擇 Good to Go 要建立並維護哪些巨集。關閉某個巨集也會將其移除。它們位於巨集視窗的"一般巨集指令"標籤頁中，可直接拖到你的快捷列上。'
L["OPTIONS_MACROS_WINDOW"] = "巨集視窗"
L["OPTIONS_OPEN"] = "開啟"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	'開啟遊戲的巨集視窗並切換到"一般巨集指令"標籤頁，這些巨集就在那裡。'
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "建立並維護此巨集，取消勾選時會將其移除。"

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "食物與飲料"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"你的食物和水巨集會吃喝你身上最好的東西。這些選項會改變什麼算是最好的，以及你如何進食和飲水。為了增益而使用的增益食物和卷軸在增益值班下有各自的頁面。法師右鍵點擊可製造更多；以等級較低的玩家為目標，即可依其等級製造。"
L["OPTIONS_FOOD_ORDER_HEADER"] = "哪種食物優先"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"在兩種食物或飲料之間，你的巨集會使用恢復量更高的那種。這些選項會改變這個順序。"

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "缺少充分進食時食用增益食物"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'在你沒有"%s"時，你的食物巨集會最先食用增益食物，這樣進食回血的同時也能獲得增益。關閉後會把它留給增益值班來提供，除非你身上只有它。'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "已充分進食時仍食用增益食物"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'在你有"%s"時，你的食物和水巨集會像對待其他食物一樣對待增益食物，食用恢復量最高的那種。關閉後會把它留到你缺少該增益時，除非你身上只有它。'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "保護"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = '檢查缺少的增益時包含"%s"。'

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "優先使用魔法製造的食物與水"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'魔法製造的食物和水不花錢，並會在你離線後不久消失，因此你的食物和水巨集會優先使用它們，即使背包裡有恢復量更高的物品。勾選"缺少充分進食時食用增益食物"後，在你沒有"%s"時，你的食物巨集會先吃增益食物。'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"選擇魔法製造的食物和水在哪些等級優先。可選任何等級、僅練等時或僅滿等時。下方的核取方塊選擇在哪些隊伍中。"

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "最後使用補貨清單中的食物與水"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"當兩種食物或飲料恢復量相同時，你的食物和水巨集會先使用不在補貨清單上的那種，把 Restocker 購買的留到以後。"

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "藥水與法力寶石"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"你的治療藥水、法力藥水和法力寶石巨集會使用你身上最好的物品，並備有兩個用完時的備用物品。在長時間的戰鬥中，圖示可能顯示錯誤的物品，但點擊總會使用你背包中最好的那個。"
L["TAB_BANDAGES"] = "繃帶"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"你的繃帶巨集會在你的急救技能允許的繃帶中，使用治療量最高的那種。"
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "要讓某種繃帶不進入巨集，請將其加入忽略列表。"
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] = "食人妖的快速再生選項位於食物與飲料頁面。"
L["TAB_HEALTHSTONE"] = "治療石"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"你的治療石巨集會使用你最好的治療石，並備有備用的治療石。術士右鍵點擊可製造一顆，中鍵點擊可製造靈魂之井（如果你已學會）。以等級較低的玩家為目標，可製造適合其等級的治療石。"

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "治療藥水"
L["OPTIONS_POTIONS_USE_FOOD"] = "非戰鬥時在治療藥水巨集中使用食物"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"非戰鬥時，你的治療藥水巨集會食用你最好的食物。戰鬥中則照舊使用你的藥水。寵物食物和魔法製造仍保留在食物巨集中。"
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "包含有副作用的藥水"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"讓你的治療藥水巨集也使用有缺點的藥水，例如治療後會在一段時間內反過來傷害你的治療藥水。關閉時則不使用它們。"

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "法力藥水"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "將符文與其他法力物品加入法力寶石巨集"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"將你的%s、%s，以及任何其他與法力寶石共用冷卻時間的法力物品，和你的法力寶石一同排序，這樣當其中某件物品是你的最佳選擇，或你的法力寶石用完時，法力寶石巨集就會使用該物品。"
L["OPTIONS_POTIONS_USE_WATER"] = "非戰鬥時在法力藥水巨集中使用水"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"非戰鬥時，你的法力藥水巨集會飲用你最好的水。戰鬥中則照舊使用你的藥水。魔法製造仍保留在水巨集中。"
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"讓你的法力藥水巨集也使用有缺點的藥水，例如帶有隨機副作用的藥水。關閉時則不使用它們。"

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "將治療石合併到治療藥水巨集中"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"將你最好的治療石加入治療藥水巨集的底部，這樣按一次即可同時使用藥水和治療石。"

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "食物增益剩餘低於此值時補充"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'當"%s"和你寵物的食物增益的剩餘時間低於你所設門檻時，將其視為已到期，讓你的巨集在開怪前提供新的增益。'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"設定增益離到期還剩多久時，你的巨集就會提供新的增益。"
L["REAPPLY_THRESHOLD_ONE"] = "1 分鐘"
L["REAPPLY_THRESHOLD_MANY"] = "%d 分鐘"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "寵物食物增益"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "透過你的食物巨集讓寵物保持充分進食。"
L["OPTIONS_USE_PET_BUFFS"] = "使用寵物食物增益"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'當你的寵物缺少"%s"增益時，將寵物食物加入你的食物巨集，競技場中除外。'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "在檢查中包含寵物食物類型"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "選擇餵養寵物給寵物吃什麼。"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "避開製作材料"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] = "餵養寵物會跳過烹飪或專業製作要用的肉和魚。"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"餵養寵物會跳過烹飪或專業製作要用的肉和魚，例如%s和%s。"

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "爆炸物"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"其中一種點擊會直接在你腳下引爆爆炸物，最適合目標在近戰距離內時使用。另一種點擊則照常投擲。"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "點擊方式"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"選擇用哪個鍵投擲爆炸物，用哪個鍵將它在你腳下引爆。"
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "左鍵點擊 @player"
L["EXPLOSIVES_MODE_TOSS"] = "左鍵點擊投擲"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "釣魚魚餌"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"每次按下執行你缺少的下一步。它會穿上釣魚裝備，吃釣魚食物，然後使用你最好的魚餌。"
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "裝備"
L["OPTIONS_FISHING_HEADER_FOOD"] = "食物"
L["OPTIONS_FISHING_HEADER_LURES"] = "魚餌"
L["OPTIONS_FISHING_EQUIP_POLE"] = "裝備釣竿"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"當背包中你的釣魚技能允許的最佳釣竿優於手中的釣竿時，裝備它。"
L["OPTIONS_FISHING_EQUIP_PANTS"] = "裝備褲子"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"從背包中裝備你可用的最佳釣魚褲子，僅在比身上的更好時更換。"
L["OPTIONS_FISHING_EQUIP_HAT"] = "裝備帽子"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"從背包中裝備你可用的最佳釣魚帽子，僅在比頭上的更好時更換。"
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "裝備靴子"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"從背包中裝備你可用的最佳釣魚靴子，僅在比腳上的更好時更換。"
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "裝備手套"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] = "從背包中裝備帶有釣魚附魔的手套。"
L["OPTIONS_FISHING_USE_FOOD"] = "缺少釣魚食物效果時食用"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"當你沒有其釣魚技能充分進食加成時，食用背包中最好的釣魚食物。"
L["OPTIONS_FISHING_USE_LURE"] = "使用最佳魚餌"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"釣竿上沒有魚餌時，為其裝上你的釣魚技能允許的最佳魚餌。"

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "職業巨集"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"只有部分職業會用到的巨集的選項。餵養寵物、靈魂石和毒藥在消耗品巨集中開啟。每個職業的區塊都會在每個角色上顯示。"

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "職業選項：%s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "種族選項：%s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"需要 DruidMacroHelper 插件。開啟後，你的治療藥水、法力藥水和治療石巨集會讓你脫離形態、使用物品，再讓你回到熊形態或獵豹形態，取決於你在核取方塊旁選擇的那個。"
L["OPTIONS_DRUID_MACRO_HELPER"] = "使用 DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"你的治療藥水、法力藥水和治療石巨集會讓你脫離變形、使用物品，然後變回原來的形態。需要 DruidMacroHelper。"
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] = "選擇你的變形巨集在使用物品後讓你返回哪種形態。"
L["DRUID_FORM_BEAR"] = "返回熊形態"
L["DRUID_FORM_CAT"] = "返回獵豹形態"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"讓毒藥巨集始終裝載每種毒藥類型可用的最高等級。左鍵塗抹副手，右鍵塗抹主手，既有毒藥會自動替換。"
L["OPTIONS_POISON_MAIN_HAND"] = "主手毒藥類型"
L["OPTIONS_POISON_OFF_HAND"] = "副手毒藥類型"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] = "選擇你的毒藥巨集在右鍵點擊時塗抹到主手的毒藥。"
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] = "選擇你的毒藥巨集在左鍵點擊時塗抹到副手的毒藥。"
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] = "坐下進食時進入潛行，讓你在不被發現的情況下休息。"
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "啟用進食時潛行"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "你坐下進食時施放%s。"

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "啟用喝水時潛行"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "你坐下喝水時施放%s。"
L["OPTIONS_STEALTH_PICK_ONE"] =
	"只選一個。你可以同時進食和喝水，但潛行後再進食或喝水會解除潛行。"

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"選取一個你殺死的人型生物或不死族，你的巨集會在%s不在冷卻中時施放它，節省你的食物和飲料。如果無法施放（屍體超出距離，或該技能正在冷卻），則照常進食或喝水。"
L["OPTIONS_CANNIBALIZE_EATING"] = "使用%s代替進食"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"當你的目標是%s可用的屍體且該技能不在冷卻中時，你的食物巨集會施放它而不是進食。否則照常進食。"
L["OPTIONS_CANNIBALIZE_DRINKING"] = "使用%s代替喝水"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"當你的目標是%s可用的屍體且該技能不在冷卻中時，你的水巨集會施放它而不是喝水。否則照常喝水。增益飲料仍然優先。"

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s在無法進食的戰鬥中也能為你恢復生命值。你的食物巨集可以在戰鬥中施放它，你的繃帶巨集可以在戰鬥外施放它，以節省繃帶。"
L["OPTIONS_RAPID_REGENERATION_EATING"] = "戰鬥中使用%s代替進食"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"戰鬥中無法進食，你的食物巨集會改為施放%s。戰鬥外照常進食。"
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "戰鬥外使用%s代替繃帶"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"戰鬥外，當%s冷卻完畢時，你的繃帶巨集會施放它來代替繃帶，以節省繃帶。冷卻期間或戰鬥中，照常使用繃帶。"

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
L["TAB_IGNORE_LIST"] = "忽略列表"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"被忽略的物品永遠不會被任何巨集選用。食物、水、藥水，任何東西都一樣。全域列表對所有角色生效；角色列表只對該角色生效。右鍵點擊小地圖按鈕可忽略你當前的最佳食物。"
L["OPTIONS_IGNORE_GLOBAL"] = "全域"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] = "將此物品移至全域列表，使其在所有角色上都被忽略。"
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "從背包新增"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"從你身上的物品中挑選。開啟選項介面時背包會關閉，所以這可以代替把物品拖到這裡。"
L["OPTIONS_IGNORE_ADD_ID"] = "以物品 ID 新增"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"輸入物品 ID，或在此輸入框取得焦點時按住 Shift + 左鍵點擊聊天中的物品連結。"
L["OPTIONS_IGNORE_ADD_ID_INVALID"] = "輸入物品 ID，或按住 Shift + 左鍵點擊聊天中的物品連結。"
L["OPTIONS_IGNORE_REMOVE"] = "移除"
L["OPTIONS_IGNORE_EMPTY"] = "此列表為空。"
L["OPTIONS_IGNORE_CLEAR"] = "清空列表"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"移除此列表中的所有物品。列表為空的角色會從左側的清單中消失，除非是你目前正在玩的角色。"
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "移除此列表中的所有物品？此動作無法復原。"
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "正在載入 ID：%d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"根據你的補貨清單保持背包物資充足，自動向商人購買，並在背包與銀行之間搬運物品。輸入 %s 開啟清單。"
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "在銀行開啟"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "造訪銀行時開啟你的補貨清單。"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "在商人處開啟"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "造訪商人時開啟你的補貨清單。"
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "提醒"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] = "選擇何時提醒你補貨清單存量不足。"
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "低於多少算快用完"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"物品數量低於補貨清單要求的這一比例時算快用完，一個都沒有時算已用完。高於此比例的物品不會提及。"
L["OPTIONS_RESTOCKER_REMIND"] = "啟用城鎮補貨提醒"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"當補貨清單中有物品快用完或已用完，且你抵達城市或城鎮，或登入時已身處其中，在聊天中輸出提醒。"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "啟用商人補貨提醒"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"關閉商人視窗時，回報仍快用完或已用完的物品。"
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "啟用銀行補貨提醒"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] = "關閉銀行時，回報仍快用完或已用完的物品。"

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "金幣儲備"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] = "預留一部分金幣，向商人購買時絕不動用。"
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "啟用金幣儲備"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "補貨絕不會花掉你在此預留的金幣。"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "設定補貨始終為你保留的金幣數量。"

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "替代食物"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"商人不販售你補貨清單上的某種食物時，提議購買他販售的恢復量相同的其他食物。"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "提供替代品"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "剩餘少於%d個時"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "剩餘少於%d個時"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"僅當缺少的食物剩餘少於此數量時才詢問。"
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "總是購買替代品"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "不詢問，直接購買替代食物。"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"當商人不販售你補貨清單上的食物時，詢問是否購買恢復量相同的其他食物。"
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "這個商人不販售%s。\n\n改為購買%s嗎？"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "購買"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "暫不"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "也可在 選項 > 插件 > Good to Go > Restocker 中設定。"

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "彈藥檢查"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "你裝備了%s。\n\n要把箭換成子彈嗎？"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "你裝備了%s。\n\n要把子彈換成箭嗎？"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "更換"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "保留箭"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "保留子彈"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "更換後將在這裡購買%s。"
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"這個商人不販售。更換後將在下一個販售它們的商人處購買。"
L["RESTOCKER_AMMO_CHECK_BANK"] = "更換後會把%s存入銀行，並取出銀行裡已有的%s。"
L["RESTOCKER_AMMO_CHECK_LATER"] = "更換後會在下次造訪銀行時存入%s。"

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"選擇提醒只有一行，還是為每件快用完或已用完的物品各加一行。"
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "提醒詳細程度"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "簡潔"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "詳細"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "播放音效"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] = "在提醒的同時播放提示音，適合聊天繁忙的時候。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放此音效，無論音效是否開啟。"

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "補貨清單視窗"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "選擇你的補貨清單何時自動開啟。"
L["RESTOCKER_RESET_LIST_POSITION"] = "補貨清單位置"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "基礎物資位置"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"在物品提示中顯示你在本伺服器所有角色上共有多少件該物品。登入某個角色即可加入其背包。打開一次該角色的銀行和郵箱，即可將它們也加入。"
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "已記錄的角色"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "就緒報告"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"準備確認開始時，以及進入地城或團隊副本時，輸出一份僅你可見的清單，列出仍需處理的事項；如果你已準備就緒，則完全不會輸出任何內容。"

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "重置就緒報告設定"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] = "將本頁的所有核取方塊和兩個門檻恢復為預設值。"
L["OPTIONS_READINESS_RESET_CONFIRM"] = "要將就緒報告的所有設定重置為預設值嗎？"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "缺少增益"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "缺少物品"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "角色"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "開怪前你身上應有的增益。"
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "你應隨身攜帶的消耗品，以及值得修理的裝備。"
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "角色身上容易忘記的設定。"

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"缺少精煉藥劑時提醒。一瓶精煉藥劑，或作戰藥劑與守護藥劑各一瓶，均視為已滿足。"
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = '缺少"%s"增益時提醒。'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'你的寵物缺少"%s"增益時提醒。需要在職業巨集頁面開啟使用寵物食物增益，且寵物已召喚。'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"提醒缺少的卷軸增益，適用於增益值班的卷軸頁面中勾選的卷軸類型。"
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"當隊伍中沒有人身上有生效的靈魂石時提醒；背包裡的靈魂石不算。僅提醒能製造靈魂石的術士。"
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"主手武器沒有臨時附魔時提醒。任何附魔都算，且隊伍中有薩滿時不會回報此項。"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"副手武器沒有臨時附魔時提醒。任何附魔都算。磨刀石、油劑、毒藥或薩滿的武器增益都可以。"
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"主手武器缺少臨時附魔時提醒。盜賊和薩滿需要兩項，毒藥或武器灌注，加上油劑或磨刀石；其他職業有任意一項即可。"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"副手武器缺少臨時附魔時提醒。盜賊需要兩項，毒藥加上油劑或磨刀石；其他職業有任意一項即可。"
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "即將到期"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"列出你身上所有即將到期的增益，不僅限於 Good to Go 施加的那些；此設定與食物與飲料頁面的食物增益剩餘低於此值時補充各自獨立。"
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s 分鐘"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 分鐘"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"設定增益離到期還剩多久時，報告才會列出它。"

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"當你身上沒有治療石時提醒。僅當隊伍中有可以索取的術士，或你自己就是術士時才提醒。"
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"當你身上沒有法力寶石時提醒。僅提醒能製造法力寶石的法師。"
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"當你身上沒有治療藥水時提醒，因為戰鬥中沒人能遞給你藥水。"
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"當你身上沒有法力藥水時提醒。僅當你的角色是使用法力的職業時才提醒。"
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] = "當你身上沒有%s技能允許使用的繃帶時提醒。"
L["OPTIONS_READINESS_DURABILITY"] = "受損裝備"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"連結耐久度低於該值的每件已裝備物品；按單件計算，因此即使只有一把武器損壞也會顯示。"
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"設定物品耐久度降到多低時，報告才會連結它。"

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "目前天賦"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] = "輸出你的天賦分配，以及尚未使用的點數。"
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "當你的 PvP 標記開啟時發出警告。"
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "裝備了非戰鬥裝備"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"連結不該出現在戰鬥中的已裝備物品，比如騎乘裝備或釣魚裝備。"

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "等級守望"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"留意你的隊伍中有誰施放了低於自己可用等級的法術，並告訴對方訓練師那裡有更高等級在等著。遊戲自動降低的等級（例如對低等級玩家施放的增益）永遠不會被回報。"
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s 與等級守望功能相同，因此 Good to Go 已將其停用。重新載入介面即可切換；在此之前，只有 %s 會發送密語。"

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "等級 %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s 密語了"Opt Out"，等級守望現在會忽略此玩家。要復原，請開啟 選項 > 插件 > Good to Go > 等級守望 > 已忽略的玩家。'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"你施放了%s，而%s從%d級起即可取得。去找訓練師或更新你的快捷列吧。"
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "你的寵物%s施放了%s，而%s從寵物%d級起即可取得。"
L["RANK_WATCH_PRINT_SELF_DEMON"] = "你的%s施放了%s，而%s從%d級起即可取得。"
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s 施放了%s，而%s對其來說從%d級起即可取得。"
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] = "%s 的寵物%s施放了%s，而%s對牠來說從寵物%d級起即可取得。"
L["RANK_WATCH_PRINT_OTHER_DEMON"] = "%s 的%s施放了%s，而%s對牠來說從%d級起即可取得。"
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s 會密語對方。"

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "啟用等級守望"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"當有人施放了低於自己可用等級的法術時，提醒你並密語你的隊伍成員，讓對方知道該去找訓練師了。"

L["RANK_WATCH_MESSAGES_HEADER"] = "通知"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] = "等級守望如何告知玩家他們施放了低等級法術。"
L["RANK_WATCH_WHISPER"] = "密語隊伍成員"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"密語施放了低等級法術的隊伍成員。當你的隊伍中有多名玩家使用等級守望或 Rank Sentinel 時，只有其中一人會傳送密語。"
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"設定 Good to Go 密語給施放了低等級法術的隊伍成員的內容。{spell} 會替換為對方施放的法術和等級，{level} 替換為可學更新等級的等級。留空則不傳送密語。"
L["RANK_WATCH_TIP_TOKENS"] = "佔位符：%s 對方施放的法術和等級，%s 更新等級的所需等級"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "寵物密語"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"設定 Good to Go 密語給寵物施放了低等級法術的獵人的內容。{pet} 會替換為寵物的名字，{spell} 替換為牠施放的法術和等級，{level} 替換為可學更新等級的寵物等級。留空則不傳送密語。"
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"佔位符：%s 寵物的名字，%s 法術和等級，%s 更新等級所需的寵物等級"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "惡魔密語"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"設定 Good to Go 密語給惡魔施放了低等級法術的術士的內容。{pet} 會替換為惡魔的種類，例如小鬼，{spell} 替換為牠施放的法術和等級，{level} 替換為可學更新等級的等級。留空則不傳送密語。"
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"佔位符：%s 惡魔的種類，%s 法術和等級，%s 更新等級的所需等級"
L["RANK_WATCH_PRINT"] = "輸出隊伍成員的低等級法術"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"在你的聊天視窗中輸出隊伍成員施放的低等級法術。你自己的低等級法術一律會輸出。"
L["RANK_WATCH_GRACE_HEADER"] = "寬限期"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"新的法術等級要等施法者超過其學習等級若干級（由此處設定）後才會回報，這樣就不會有人因為剛剛達到、還來不及訓練的法術等級而收到提醒。"
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "滿等寬限期"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"對於已滿等的角色，學習等級距滿等在這麼多級以內的法術等級不會被回報。設為 0 時，他們可擁有的每個法術等級都會被回報。"
L["RANK_WATCH_GRACE_LEVELING"] = "練等寬限期"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"對於仍在練等的角色，學習等級與其目前等級相差在這麼多級以內的法術等級不會被回報，讓他們有時間去找訓練師。"
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 級"
L["RANK_WATCH_GRACE_LEVELS"] = "%d 級"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "免打擾提示"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'設定 Good to Go 在一次登入期間向某玩家傳送第二則等級提示後緊接著密語的內容。請告訴對方回覆"Opt Out"。留空則不傳送。'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "免打擾回覆"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'設定 Good to Go 回覆密語"Opt Out"的隊伍成員的內容。留空則不傳送回覆。'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'等級守望在一次登入期間第二次密語某人時，會接著告訴對方如何退訂。如果對方在你的隊伍中時向你密語"Opt Out"，就會被加入"已忽略的玩家"，你會回覆確認，之後對方再也不會收到你發出的等級提醒。若要自行忽略某人，請選取對方並輸入 %s。'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "目前誰在為你的隊伍傳送密語？%s"
L["RANK_WATCH_WHISPERER_SELF"] = "由你傳送。"
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "由 %s 傳送，所以你只會看到聊天輸出。"
L["RANK_WATCH_WHISPERER_NONE"] = "無人。密語隊伍成員已關閉。"

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "升級時的技能提醒"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"升級時，聊天框會列出你可以學習的新技能，來自訓練師或職業任務，每個都以可懸停查看的連結顯示。"
L["SWITCH_ABILITY_ALERTS"] = "啟用升級時的技能提醒"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"升級時，在聊天框中列出你可以學習的新技能，來自訓練師或職業任務。"
L["RANK_WATCH_LEVEL_UP_PAST"] = "包含跳過的技能"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] = "新增一行，列出之前等級中你還沒有學習的技能。"
L["RANK_WATCH_LEVEL_UP_PET"] = "包含寵物技能"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"為獵人新增寵物訓練師的技能，為術士新增惡魔訓練師的魔典，均為新等級解鎖的內容。"
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "包含跳過的寵物技能"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"新增一行，列出之前等級中你還沒有學習的寵物訓練師技能。僅限獵人。術士不會顯示這一行，因為惡魔未被召喚時，遊戲不會告訴你它學過哪些魔典。"

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "已忽略的玩家"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "等級守望永遠不會回報這些玩家。"
L["RANK_WATCH_IGNORED_NONE"] = "目前沒有。"
L["RANK_WATCH_IGNORED_REMOVE"] = "取消忽略"
L["RANK_WATCH_IGNORE_TARGET"] = "忽略目標"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "將你目前選取的玩家加入列表。"
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "你的目標"
L["RANK_WATCH_IGNORE_ADDED"] = "等級守望現在會忽略 %s。"
L["RANK_WATCH_IGNORE_REMOVED"] = "等級守望會再次提醒 %s。"
L["RANK_WATCH_IGNORE_NOT_FOUND"] = "找不到 %s。請與對方組隊或選取對方，然後再試一次。"
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "請選取一名玩家，或輸入 %s。"
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore 名字"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"等級守望將不再回報該玩家。不加名字時，會忽略你的目標。"

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"等級守望會回報的法術等級，依職業列出。取消勾選你刻意降級使用的等級，等級守望就不會理會它。所有技能都會列出。等級守望預設不監看的技能，例如治療法術、天賦以及等級 1 的灼燒，一開始為未勾選。技能的最高等級會顯示為灰色，因為沒有比它更高的等級。"
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s（%d級）"
L["RANK_WATCH_RANK_DESCRIPTION"] = "有更高等級可用時回報此等級。"
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "最高等級。沒有比它更高的等級，因此永遠不會被回報。"
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "%s寵物"
L["RANK_WATCH_TRACK_ALL"] = "全部勾選"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "回報本頁上所有低於最高等級的等級。"
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "回報%s頁面上所有低於最高等級的等級？"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "停止回報%s頁面上的所有等級？"
L["RANK_WATCH_TRACK_NONE"] = "全部取消勾選"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "停止回報本頁上的所有等級。"

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = '已存在名為"%s"的清單。'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "沒有 ID 為 %d 的物品。"
L["RESTOCKER_DISABLED"] = "Restocker 已關閉。請在 選項 > 插件 > Good to Go > Restocker 中開啟。"
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = '沒有名為"%s"的補貨清單。'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"補貨完成。開啟商人或銀行時按住 Shift 可跳過補貨。輸入 %s 編輯你的補貨清單。"
L["RESTOCKER_COMPLETE_SHORT"] = "補貨完成。"
L["RESTOCKER_STOPPED_BOTH_FULL"] = "補貨已停止。你的背包和銀行都已滿。"
L["RESTOCKER_STOPPED_BANK_FULL"] = "補貨已停止。你的銀行已滿；請騰出一格後重新開啟。"
L["RESTOCKER_STOPPED_BAG_FULL"] = "補貨已停止。你的背包已滿；請騰出一格後重新開啟銀行。"
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "補貨已停止。無法繼續進行。"
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "補貨已停止。無法移動%s。"
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d（多餘）"
L["RESTOCKER_STOPPED_ERROR"] = "補貨因錯誤而停止。%s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"這個商人沒有販售你的毒藥所需的全部材料。跳過購買這些材料。"
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "在城裡的時候記得補貨！%s"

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
L["RESTOCKER_SHORT_BUY"] = "缺少 %d 種物品，需購買 %d 種。"
L["RESTOCKER_SHORT_ONE_BUY"] = "缺少 1 種物品，需購買 1 種。"
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "缺少 %d 種物品。它們的購買已關閉。"
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "缺少 1 種物品。它的購買已關閉。"
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "缺少的物品"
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
L["RESTOCKER_LOW_ONE"] = "有 1 種物品快用完了。"
L["RESTOCKER_LOW_MANY"] = "有 %d 種物品快用完了。"
L["RESTOCKER_OUT_ONE"] = "有 1 種物品已經用完了。"
L["RESTOCKER_OUT_MANY"] = "有 %d 種物品已經用完了。"
L["RESTOCKER_OUT_AND_LOW_ONE"] = "有 1 種物品已經用完，%d 種快用完了。"
L["RESTOCKER_OUT_AND_LOW_MANY"] = "有 %d 種物品已經用完，%d 種快用完了。"
L["RESTOCKER_STILL_LOW_ONE"] = "仍有 1 種物品快用完了。"
L["RESTOCKER_STILL_LOW_MANY"] = "仍有 %d 種物品快用完了。"
L["RESTOCKER_STILL_OUT_ONE"] = "仍有 1 種物品已經用完。"
L["RESTOCKER_STILL_OUT_MANY"] = "仍有 %d 種物品已經用完。"
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "仍有 1 種物品已經用完，%d 種快用完了。"
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "仍有 %d 種物品已經用完，%d 種快用完了。"

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "你的補貨清單已升級。"
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d 升級為 %s x%d。"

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
L["RESTOCKER_RESTOCKED_ONE"] = "已完成 1 項補貨訂單。"
L["RESTOCKER_RESTOCKED_MANY"] = "已完成 %d 項補貨訂單。"

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "有 1 項補貨訂單僅部分完成。"
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "有 %d 項補貨訂單僅部分完成。"
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "購買了 %s，花費 %s。"
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s%s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "背包在全部購買完成前就已裝滿。"
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "金幣不足，無法完成補貨。"
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"你的金幣少於%s，即你預留的金幣儲備，因此沒有購買任何物品。請在 選項 > 插件 > Good to Go > Restocker 中更改。"

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "補貨清單指令"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[名稱]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "新增一個以該名稱命名的清單。"
L["RESTOCKER_HELP_PROFILE_DELETE"] = "刪除該名稱的清單。"
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = '未知的 Restocker 指令"%s"。輸入 %s 查看清單。'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "將當前清單重新命名為該名稱。"
L["RESTOCKER_HELP_PROFILE_COPY"] = "確認後，用該名稱的清單副本取代當前清單。"
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] = "將 %s 的全部內容取代為 %s 的副本？此動作無法復原。"
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%2$s 也在使用 %1$s。"
L["RESTOCKER_REPLACE"] = "取代"
L["RESTOCKER_HELP_PROFILE_USE"] = "將此角色切換到該名稱的清單。"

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
L["STARTER_POPUP_TITLE"] = "基礎物資"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "完成"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "目前還沒有適合你職業和等級的物品可新增。"
L["STARTER_POPUP_INTRO_LOGIN"] =
	"我們已將一些適合你職業的基礎物資加入補貨清單。不需要的請取消勾選。"
L["STARTER_POPUP_INTRO_EMPTY"] = "你的補貨清單是空的，我們來新增一些物品好讓你上手。"
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "挑選你想保持備足的基礎物資。"
L["STARTER_POPUP_INTRO_HOW"] =
	"你勾選的一切都會在你開啟商人或銀行時自動補足。大多數基礎物資會隨著等級提升自動升級，所以你手上永遠是目前最好的。"
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] = "你隨時可以輸入 %s 來調整這份清單，或稍後新增更多物品。"
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "食物與水"
L["STARTER_POPUP_FOOD_HEADER"] = "食物"
L["STARTER_POPUP_AMMO_HEADER"] = "彈藥"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "子彈"
L["STARTER_POPUP_ARROWS"] = "箭矢"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "材料與工具"
L["STARTER_POPUP_POISONS_HEADER"] = "毒藥"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"身為%s，將成品毒藥加入你的清單，Good to Go 會在任何販售全部所需材料的商人處自動購買這些材料。"
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"將 %s 加入你的補貨清單，在背包中保留 %d 個，並隨著你的等級自動升級。"
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "將 %s 加入補貨清單，並在背包中保留 %d 個。"
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 疊"
L["STARTER_POPUP_STACK_MANY"] = "%d 疊"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "要保持備足多少疊，每疊 %d 個。"
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"要保持備足多少個；這些物品無法堆疊，因此每個都會佔用一個背包格。"

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "補貨清單"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "篩選物品……"
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "清除"
L["RESTOCKER_ADD_BUTTON"] = "新增"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "挑選基礎物資"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"從適合你職業和等級的基礎物資中選擇。包括食物、水、彈藥、毒藥和施法材料。勾選一項即可將其加入此清單，取消勾選則會將其移除。"
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "新增物品"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"將背包中的物品拖曳到這裡或此視窗的任意位置，或輸入物品 ID 後按 Enter。"
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "拖曳物品或輸入物品 ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "請改為輸入物品 ID。"
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "已在此清單中。"
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "從背包新增物品"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] = "你背包中尚未加入此清單的所有物品，隨時可以新增。"
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "背包中的所有物品都已在此清單中。"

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
L["RESTOCKER_PROFILE_LABEL"] = "清單"
L["RESTOCKER_PROFILE_TOOLTIP"] = "為此角色切換到其他補貨清單。"
L["RESTOCKER_USED_BY"] = "使用者：%s"
L["RESTOCKER_MANAGE"] = "管理清單"
L["RESTOCKER_MANAGE_TOOLTIP"] = "新建一個清單，或複製、重新命名、刪除此清單。"
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "新清單"
L["RESTOCKER_MANAGE_COPY"] = "將此清單複製為新清單"
L["RESTOCKER_RENAME_PROFILE"] = "重新命名此清單"
L["RESTOCKER_MANAGE_DELETE"] = "刪除此清單"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "使用者：%d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s 副本"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s（%d）"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "重新命名"
L["RESTOCKER_RENAME_TOOLTIP"] = "重新命名此清單，對所有使用它的角色生效。"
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "確定要刪除此清單嗎？"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] = "%s 也在使用此清單，下次登入時將進入一個同名的空清單。"
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s 也在使用此清單，下次登入時將各自進入一個同名的空清單。"
L["RESTOCKER_DELETE_LIST_SWITCH"] = "你將切換到 %s。"
L["RESTOCKER_DELETE_LIST_LAST"] = "這是僅剩的一個清單，因此你將從一個新的空清單開始。"
L["RESTOCKER_DELETE_LIST_FINAL"] = "此操作無法復原。"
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "隨等級升級"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"允許 Good to Go 在你升級時，將食物、水、彈藥、毒藥、藥水、卷軸和職業施法材料升級為更好的物品。"

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "升級"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "物品"
L["RESTOCKER_COLUMN_WITHDRAW"] = "取出"
L["RESTOCKER_COLUMN_DEPOSIT"] = "存入"
L["RESTOCKER_COLUMN_REPUTATION"] = "聲望"
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "保留"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "為顯示的所有物品設定"
L["RESTOCKER_BULK_ON"] = "開啟"
L["RESTOCKER_BULK_OFF"] = "關閉"
L["RESTOCKER_BULK_SHOWN"] = "顯示 %d 項"

L["RESTOCKER_GROUP_OTHER"] = "未分類"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "新加入"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "全部物品"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "此清單中還沒有物品"
L["RESTOCKER_EMPTY_BODY"] =
	"挑選食物、水或職業施法材料等基礎物資，或透過上方的選單新增背包中的任何物品。此清單中的物品會自動補足或存入你的銀行，讓你的背包保持整潔。"
L["RESTOCKER_EMPTY_DROP_HINT"] = "將物品拖曳到此視窗的任意位置也能新增。"
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "其他角色已經有清單了？在下方的清單中選擇它。"
L["RESTOCKER_NO_MATCH_FILTER"] = "此清單中沒有符合篩選條件的物品。"
L["RESTOCKER_NO_MATCH_GROUP"] = "此分類中已沒有物品。"

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "已移除 %s。"
L["RESTOCKER_UNDO"] = "復原"
L["RESTOCKER_UNDO_TOOLTIP"] = "將此物品放回清單"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "將此物品從補貨清單中移除"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "在清單變動之前，你可以在該列復原此動作。"
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "在背包中保留"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	'要在背包中保留多少個。背包中的數量少於此數時，該數字會顯示為黃色；若設為 0 並開啟"存入"，則會將其全部存入銀行。'
L["RESTOCKER_BUY_LABEL"] = "購買"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "向商人購買"
L["RESTOCKER_BUY_TOOLTIP_BODY"] = "商人視窗開啟時，向商人購買所需數量。"

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "額外"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "額外購買"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"買下商人此物品的全部限量存貨（即每次只有少量、會慢慢刷新的商品），即使超出你的保留數量。"
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "存入銀行"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"銀行開啟時，將多餘的物品存入銀行；若保留欄填寫 0，則全部存入。"
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "從銀行取出"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "銀行開啟時，從銀行取出所需物品。"
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] = "你的銀行或公會銀行開啟時，從中取出所需物品。"
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "已從公會銀行取出%s。"

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "優惠 %d%%"
L["RESTOCKER_REPUTATION_ANY"] = "任意"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "所需商人聲望"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"設定 Good to Go 向商人購買前，該商人所需的聲望等級。每個聲望等級還會降低價格，%s 降低 5%%，%s 降低 10%%，%s 降低 15%%，%s 降低 20%%。短橫線表示向任何商人購買。"

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] = '此物品的"購買"已關閉，因此無法額外購買。'
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] = '此物品的"購買"已關閉，因此聲望要求不適用。'
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "此物品沒有可升級的更好版本。"
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] = "增益食物絕不會自動升級，因此你選擇的增益保持不變。"

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go 已停用被它取代的 %s。要立即重新載入，讓舊插件停止運作嗎？"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "立即重新載入"
L["POPUP_REPLACED_LATER"] = "稍後"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] = "{old} 現已併入 {new}。你的所有設定皆已轉移，{old} 已被停用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 現已併入 {new}，因此已再次將其停用。"
L["HANDOVER_RELOAD"] = "現在重新載入介面以完成？"
L["HANDOVER_RELOAD_NOW"] = "立即重新載入"
L["HANDOVER_LATER"] = "稍後"
L["HANDOVER_INSTALL"] = "{old} 現已併入 {new}。安裝 {new} 以繼續取得更新。"
L["HANDOVER_COPY_HINT"] = "按 {keys} 複製連結。"
L["HANDOVER_OKAY"] = "確定"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "隊伍增益"
L["RANK_WATCH_TRACKED_HEADER"] = "回報的法術等級"
L["TRACKED_SPELL_PENDING"] = "法術 #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "增益值班"
L["BUFF_DUTY_DESCRIPTION"] = "顯示誰缺少你的增益。點擊圖示即可施放。"
L["BUFF_DUTY_ENABLE"] = "啟用增益值班"
L["BUFF_DUTY_NO_BUFFS"] =
	"你的職業沒有此列表中的增益，因此該視窗在這個角色上永遠不會出現。"
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "顯示時機"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "選擇視窗何時可以出現。"
L["BUFF_DUTY_WHEN_NONE"] = "沒有勾選任何項目，因此視窗永遠不會出現。"
L["BUFF_DUTY_AURAS_HIDDEN"] = "增益值班在此處看不到增益。遊戲在這個區域對插件隱藏了增益。"
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"設定視窗在哪裡顯示。可選任何地方，或僅在副本內，例如地城或團隊副本。"
L["BUFF_DUTY_WHERE_ALWAYS"] = "任何地方"
L["BUFF_DUTY_WHERE_INSTANCE"] = "在副本中"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "在玩這些職業時顯示視窗。"
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "在玩此職業時顯示視窗。"
L["BUFF_DUTY_HEADER"] = "視窗"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "讓視窗留在你放置的位置，或在戰鬥中不擋視線。"
L["BUFF_DUTY_LOCK"] = "鎖定視窗"
L["BUFF_DUTY_LOCK_DESCRIPTION"] = "使視窗無法移動。解鎖後，可拖曳視窗的任意位置來移動它。"
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "戰鬥中隱藏"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"在戰鬥中隱藏視窗。戰鬥中列表無法更新，因此保持顯示的視窗會停留在最後的狀態，直到戰鬥結束。"
L["BUFF_DUTY_SHOW_HEADER"] = "在視窗中顯示"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "將你自己的增益加入視窗。"
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"向你的隊伍請求增益，並將你的目標以及為你施放增益的陌生人加入視窗。"
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "禮尚往來"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"列出最近為你施放增益的陌生人，以及你可以回贈他們的增益。右鍵點擊圖示可將某人從列表中移除。"
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "為已開啟 PvP 的玩家施放增益"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"讓增益值班為已開啟 PvP 的玩家施放增益，這也會讓你開啟 PvP。關閉時，在你未開啟 PvP 期間，會跳過他們以及會波及他們的隊伍增益，並在聊天中提示你。"
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] = "設定陌生人在最後一次施放增益後保留在列表中的時間。"
L["BUFF_DUTY_TARGET_ENABLE"] = "你的目標"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"當你的目標是缺少你可施放增益的隊伍外玩家時，將其列出。"
L["BUFF_DUTY_TARGET_NPCS"] = "包含NPC"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"同時列出你選取的友方NPC（例如任務中的受傷士兵），以及你可以為其施放的增益。"
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "剩餘低於50%時補充"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	'目標的增益剩餘一半時間時再次提供。關閉時，目標的增益依"隊伍增益剩餘低於此值時補充"。'
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "向你的目標請求增益"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"當你的目標能提供你缺少的增益時，在其下方的請求列中列出。點擊它或按下施放下一個增益鍵，即可禮貌地密語請求。同一增益對同一玩家每 5 分鐘最多請求一次。"
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"設定在請求列中向目標請求增益時 Good to Go 發送的密語。{name} 會替換為對方的名字，{spells} 為你請求的增益。留空則不發送密語。"
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "佔位符：%s 對方名字，%s 增益"
L["BUFF_DUTY_ASK_OTHERS"] = "請求增益"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"在視窗中加入請求增益一列。它顯示你的隊伍缺少的團隊增益，以及各有多少人需要。左鍵點擊可查看誰缺少該增益並請求，右鍵點擊則密語能施放它的玩家。"
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	'設定你在"請求增益"下右鍵點擊某個增益時，Good to Go 密語給能施放該增益的玩家的內容。{names} 會替換為缺少該增益的玩家或人數，{spell} 替換為該增益。留空則不傳送密語。'
L["BUFF_DUTY_ASK_TOKENS"] = "佔位符：%s 缺少增益的玩家或人數，%s 增益"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "補充"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "在增益消失前再次提供。"
L["BUFF_DUTY_REFRESH"] = "剩餘低於此值時補充"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "隊伍增益剩餘低於此值時補充"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"設定增益剩餘時間低於多少時視為缺失，方便你在增益消失前及時補上。持續時間不超過此值的增益，只有在消失後才會視為缺失。"
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "視為坦克"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"沒有自身職責時，誰能獲得你提供給坦克的增益，例如荊棘術。"
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"設定此職業的玩家何時視為坦克。他們自己的坦克或治療者職責始終優先。"
L["BUFF_DUTY_TANKS_PETS"] = "寵物"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"設定寵物何時視為坦克。寵物也會獲得你提供給所有人的增益。"
L["BUFF_DUTY_TANKS_NEVER"] = "從不"
L["BUFF_DUTY_TANKS_SOLO"] = "單人時"
L["BUFF_DUTY_TANKS_ALWAYS"] = "總是"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "關閉"
L["BUFF_DUTY_AUDIENCE_TANK"] = "坦克"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "治療者"
L["BUFF_DUTY_AUDIENCE_ALL"] = "所有人"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "設定 %s 提供給誰。"
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"選擇每個增益提供給誰。坦克和治療者依隊伍職責判定，但在團隊中只有被設為%s的玩家才算坦克。沒有職責的人視為傷害輸出，除非下方的視為坦克另有設定。"

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "自身增益"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "僅限自身"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"你能對自己施放的所有增益，固定在視窗頂部。你的隊伍增益也在這裡，用於它們在你身上時。其他人是否獲得由隊伍增益決定。"
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "任意一種守護即可。"
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "你的任意一種祝福即可。"
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "任意一種護甲即可。"
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "任意一種光環即可。"
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "任意一種護盾即可。"
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "任意一種護甲即可。"
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "兩種惡魔增益任意一種即可。"
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "關閉"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "缺失時"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "精煉藥劑和藥劑"
L["BUFF_DUTY_ROW_OTHER"] = "其他增益"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "提供時機"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"設定視窗何時顯示這些增益。可選總是、在任何隊伍或團隊中，或僅在團隊中。"
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "總是"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "隊伍或團隊中"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "團隊中"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "用於%s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] = "你的%s按鍵也會施放這些。關閉時，只能在視窗中點擊使用。"
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	'你攜帶的增益食物，在你缺少其增益時顯示在視窗中。要排除某種食物，請在視窗選項的"%s"下將它關閉。'
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'當你缺少"%s"且身上有增益食物時顯示。在視窗中點擊它即可食用最好的一種。'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "卷軸"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "消耗品"
L["BUFF_DUTY_SCROLL_TYPES"] = "卷軸類型"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	'你攜帶的卷軸，在你缺少其增益時顯示在視窗中。要排除某個卷軸，請在視窗選項的"卷軸"下將它關閉。'
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"對於你缺少的每種卷軸增益，只要身上帶有該卷軸，就顯示一個卷軸。在視窗中點擊即可閱讀。監視的卷軸類型為下方勾選的那些。"
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "法師卷軸"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"你攜帶且能閱讀的法師卷軸，在缺少其灌注、魔寵或增益時於視窗中提供。要排除某個卷軸，請在視窗選項的法師卷軸下將其關閉。"
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"在缺少灌注、魔寵或增益時，顯示你背包中每個能閱讀的法師卷軸。在視窗中點擊一個即可閱讀。"
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	'你攜帶的精煉藥劑和藥劑，在你缺少其增益時顯示在視窗中。要排除其中一種，請在視窗選項的"精煉藥劑和藥劑"下將它關閉。'
L["BUFF_DUTY_ELIXIRS"] = "藥劑"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"為背包中每個你缺少其增益的藥劑顯示一個圖示，除非你身上已有的增益佔據了它的位置。在視窗中點擊即可飲用。"
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"你攜帶的其他消耗品，各有各的設定，在你缺少其增益時顯示在視窗中。"
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "武器增益"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"勾選每把武器應保持的效果。當效果缺失或即將結束，且物品在你的背包中並適用於該武器時，視窗會提供它。"
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "油"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "磨刀石"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "魚餌"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"提供%s，用於你的%s武器。當武器上沒有任何已勾選的選項時，會提供你擁有的每一種。"
L["BUFF_DUTY_SELF_ENABLE"] = "自身增益"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"當你自己的增益缺失或即將結束時，將其顯示在視窗頂部。包括只能對自己施放的增益（例如護甲類法術或心靈之火），以及你身上的隊伍增益。可在自身增益中選擇要顯示哪些。"
L["BUFF_DUTY_WEAPON_ENABLE"] = "武器增益"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"將武器上缺失或即將結束的毒藥、武器強化、油、磨刀石和魚餌，與你的自身增益一起顯示在視窗頂部。點擊即可施加。可在武器增益中選擇要顯示哪些。"

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "對 %s 施放"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "從清單中移除"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "施加到你的%s武器。"
L["BUFF_DUTY_TOOLTIP_USE"] = "你的隊伍中還沒有人有靈魂石。對 %s 使用一顆。"
L["BUFF_DUTY_TOOLTIP_CREATE"] = "你的隊伍中還沒有人有靈魂石。製造一顆。"
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "你隊伍的靈魂石效果即將到期。對 %s 使用一顆。"
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "你隊伍的靈魂石效果即將到期。製造一顆。"
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "你的背包裡沒有。製造一顆。"
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "從你的背包中使用一個。"
L["BUFF_DUTY_TOOLTIP_READ"] = "從背包中閱讀一個。"
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "選項"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "所有增益值班設定"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "視窗不透明度"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "字型"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "遊戲預設"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "字型大小"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "顯示巨集提醒"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "缺少物品！"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "在增益值班中顯示"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "在增益值班視窗中顯示此類別。"
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] = "在這些增益消失或剩餘時間達到此值時顯示。"
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "顯示缺少物品"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'當你沒有該增益且背包中沒有能提供它的物品時，在視窗中顯示"缺少物品！"。'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "時機"
L["BUFF_DUTY_MENU_EXTRAS"] = "附加"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "背包中"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "背包中沒有。"
L["BUFF_DUTY_MENU_NO_SPELLS"] = "你的職業沒有增益。"
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "無"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "形態"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] = "選擇你不在該形態時視窗提供的形態。無則永不變形。"
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "其他玩家"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "隊伍或團隊"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "團隊小隊"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "第%d隊"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "團隊玩家"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "跳過離線玩家"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] = "缺少其增益時在視窗中提供%s。關閉則略過。"
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "增益食物"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "從背包中食用一個。請保持坐下，直到獲得充分進食效果。"
L["BUFF_DUTY_TOOLTIP_GROUP"] = "對 %s 及其隊伍施放。"
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "需要的人有%s。"
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "請求 %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "友善地密語 %s 請求該增益。"
L["BUFF_DUTY_TOOLTIP_ASKED"] = "已經請求過 %s。%d 分鐘後可再次請求。"
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "在%s中請求"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "密語%s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "缺少"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d 名玩家"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	'增益值班已關閉，直到你加入隊伍、下次登入或重新載入介面。在小地圖選單的"增益值班"下點擊"切換"即可恢復。'

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "施放下一個增益"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "正在等待 %s 進入範圍。"
L["BUFF_KEY_DONE"] = "大家都有增益了。Good to Go！"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s 不在視野內。"
L["BUFF_KEY_OUT_OF_RANGE"] = "%s 超出範圍。"
L["BUFF_KEY_MOVING_ON"] = "轉向 %s。"
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	'已跳過 %s，該玩家已開啟 PvP。要仍為其施放增益，請開啟"為已開啟 PvP 的玩家施放增益"。'
L["BUFF_KEY_OFF"] = "增益值班已關閉。"
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "將增益值班放到你的快捷列上"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"你的通用巨集已滿，因此無法建立巨集 %s。刪除一個不再使用的巨集，然後再次點擊。"

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "未學會"
L["SECTION_CONSUMABLES"] = "消耗品巨集"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "巨集內容"
L["MENU_GROUP_MACRO_STORAGE"] = "巨集儲存位置"
L["MENU_MACRO_TAB_CHARACTER"] = "角色"
L["MENU_MACRO_TAB_GENERAL"] = "一般"
L["MENU_MACRO_TAB_NOTE"] = "立即移動此巨集，並保留在你的快捷列上。"
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "動態等級"
L["MENU_DYNAMIC_RANK_NOTE"] = "動態等級依友方玩家的等級決定，只在非戰鬥狀態下更新。"
L["MENU_CAST_AT_CURSOR"] = "在游標處施放"
L["MENU_TARGET_NEAREST_ENEMY"] = "選取最近的敵人"
L["MENU_TARGET_NEAREST_FRIEND"] = "選取最近的友方"
L["MENU_CAST_IF_SUMMONED"] = "寵物已召喚時施放%s"
L["MENU_NEVER_TURN_OFF"] = "永不關閉"
L["MENU_LEAVE_FORM_BEFORE"] = "施法前取消形態"
L["MENU_RIGHT_CLICK_FOR"] = "右鍵點擊：%s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "右鍵點擊：群體版本"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "全部 %d 個%s"
L["MENU_ONCE_PER_COMBAT"] = "每場戰鬥施放一次"
L["MENU_ONCE_PER_TARGET"] = "每個目標施放一次"
L["MENU_HIDE_ERRORS"] = "隱藏錯誤"
L["MENU_MUTE_ERRORS"] = "錯誤靜音"
L["MENU_SWITCH_TO"] = "切換為%s"
L["MENU_START_AUTO_ATTACK"] = "開始自動攻擊"
L["MENU_STOP_ATTACK"] = "停止攻擊"
L["MENU_START_AUTO_SHOT"] = "開始自動射擊"
L["MENU_START_PET_ATTACK"] = "開始寵物攻擊"
L["MENU_START_WAND"] = "開始魔杖射擊"
L["MENU_STOP_CASTING"] = "停止施法"
L["MENU_STOP_CASTING_NOTE"] = "對斷法、驅散這類不能等待的法術使用停止施法。"
L["MENU_STOP_IF_CHANNELING"] = "引導時不施放"
L["MENU_STOP_IF_STEALTHED"] = "潛行時不施放"
L["MENU_DUPLICATE"] = "複製"
L["MENU_DELETE"] = "刪除"
L["MENU_DELETE_USED_ONE"] = "用於 1 個快捷列"
L["MENU_DELETE_USED"] = "用於 %d 個快捷列"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "施放"
L["MENU_HEADING_MACRO"] = "巨集"
L["MENU_GROUP_RANK"] = "等級"
L["MENU_GROUP_WHEN"] = "時機"
L["MENU_GROUP_FIRST"] = "先執行"
L["MENU_GROUP_THEN"] = "再執行"
L["MENU_GROUP_ERRORS"] = "錯誤訊息"
L["MENU_GROUP_GROUPED"] = "同組法術"
L["MENU_GROUP_TARGET"] = "目標"
L["MENU_PRIORITY_1"] = "第一優先"
L["MENU_PRIORITY_2"] = "第二優先"
L["MENU_PRIORITY_3"] = "第三優先"
L["MENU_UNIT_NONE"] = "無"
L["MENU_UNIT_TARGET"] = "目標"
L["MENU_UNIT_SELF"] = "自己"
L["MENU_UNIT_PET"] = "寵物"
L["MENU_UNIT_FOCUS"] = "專注目標"
L["MENU_UNIT_TARGETS_TARGET"] = "目標的目標"
L["MENU_UNIT_MOUSEOVER"] = "滑鼠指向"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "然後是%s。"
L["MENU_TARGET_THEN_NEXT"] = "，然後是%s"
L["MENU_OPTIONS_COUNT"] = "%d 個選項"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d 個條件"
L["MENU_CONDITIONS_COUNT"] = "%d 個條件"
L["MENU_HIGHEST"] = "最高等級"
L["MENU_ANY_TIME"] = "任何時候"
L["MENU_IN_COMBAT"] = "戰鬥中"
L["MENU_EVERY_PRESS"] = "每次按下"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] = "尚未學會。現在勾選，學會後巨集就會使用它。"
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "使用%s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "條件"
L["MENU_RIGHT_CLICK_TAKEN"] = "某個條件已使用右鍵點擊。移除該條件才能開啟此項。"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "條件"
L["CONDITIONALS_HINT"] = "由上往下檢查；第一個符合的條件會施放。"
L["CONDITIONALS_OTHERWISE"] = "否則"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "且"
L["CONDITIONALS_AND_ADD"] = "+ 且"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "移除第二個條件。"
L["CONDITIONALS_ADD"] = "+ 新增條件"
L["CONDITIONALS_ADD_DESCRIPTION"] = "在底部新增一列。先選擇條件，再選擇要施放的法術。"
L["CONDITIONALS_ADD_LIMIT"] =
	"最多 %d 列。每一列都會增加巨集內容的長度，而巨集最多只能容納 255 位元組。"
L["CONDITIONALS_PICK_SPELL"] = "選擇法術"
L["CONDITIONALS_PICKING"] = "點擊頁面上的法術"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"點擊這裡，再點擊頁面上的法術，讓它在這一列施放。也可以將法術從頁面拖曳到此欄位。"
L["CONDITIONALS_PICK_BANNER"] = "點擊法術以使用它。按 Esc 或右鍵點擊取消。"
L["CONDITIONALS_CANNOT_PICK"] = "只有已學會的法術才能由條件施放。"
L["CONDITIONALS_EMPTY"] =
	"還沒有條件。新增一個，即可在按住 Shift、戰鬥中等情況下施放其他法術。"
L["CONDITIONALS_SHADOWED"] =
	"永遠不會施放。只要此列符合，上方的第 %d 列也一定符合，且會先施放。"
L["CONDITIONALS_KEY_DRAG"] = "將法術拖曳到這裡"
L["CONDITIONALS_ACTION_DROP"] = "在此列施放"
L["CONDITIONALS_ACTION_PICK"] = "從頁面選擇"
L["CONDITIONALS_ACTION_USE"] = "用於條件"
L["CONDITIONALS_ACTION_CANCEL"] = "取消選擇"
L["CONDITIONALS_REMOVE"] = "移除"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "移除此列。"
L["CONDITIONALS_REORDER"] = "重新排序"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"拖曳到另一列上，將此列移到該處。第一個符合的列會施放。"
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s：%s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "按住 Shift"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] = "按下巨集時按住 Shift 即符合。"
L["CONDITION_CTRL"] = "按住 Ctrl"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "按下巨集時按住 Ctrl 即符合。"
L["CONDITION_ALT"] = "按住 Alt"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "按下巨集時按住 Alt 即符合。"
L["CONDITION_RIGHT_CLICK"] = "右鍵點擊"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] = "在快捷列上右鍵點擊巨集時符合。"
L["CONDITION_IN_COMBAT"] = "戰鬥中"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "你在戰鬥中時符合。"
L["CONDITION_OUT_OF_COMBAT"] = "非戰鬥時"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "你不在戰鬥中時符合。"
L["CONDITION_SPEC_1"] = "天賦 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "你的第一套天賦啟用時符合。"
L["CONDITION_SPEC_2"] = "天賦 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "你的第二套天賦啟用時符合。"
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s（目前）"
L["CONDITION_COMBAT_BLOCKED"] =
	'"時機"設為"戰鬥中"或"非戰鬥時"時無法使用。巨集在另一種情況下本來就不做任何事，因此這個條件會永遠符合，或永遠不符合。'
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	'同組法術已開啟"右鍵點擊：%s"，右鍵點擊已被佔用，因此無法使用。關閉該選項即可在此使用右鍵點擊。'

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "施法序列"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d 步"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "施法序列"
L["CAST_SEQUENCE_HINT"] = "每按一次施放下一步。施放失敗的步驟會在下次按下時再次嘗試。"
L["CAST_SEQUENCE_FIRST"] = "第一步"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "巨集本身的法術永遠是第一步。"
L["CAST_SEQUENCE_ADD"] = "+ 新增步驟"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "在最後新增一個步驟。然後選擇它要施放的法術。"
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"巨集本身的法術之後最多 %d 步。每一步都會增加巨集內容的長度，而巨集最多只能容納 255 位元組。"
L["CAST_SEQUENCE_CANNOT_PICK"] = "只有已學會的法術才能成為施法序列中的步驟，射擊除外。"
L["CAST_SEQUENCE_ACTION_DROP"] = "在此步驟施放"
L["CAST_SEQUENCE_ACTION_USE"] = "用於施法序列"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "移除此步驟。"
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "拖曳到另一個步驟上，將此步驟移到該處。"
L["CAST_SEQUENCE_END"] = "最後一步之後"
L["CAST_SEQUENCE_END_LOOP"] = "重新開始"
L["CAST_SEQUENCE_END_STOP"] = "停止"
L["CAST_SEQUENCE_RESET"] = "重新開始的時機"
L["CAST_SEQUENCE_RESET_NEVER"] = "關閉"
L["CAST_SEQUENCE_RESET_TARGET"] = "目標改變"
L["CAST_SEQUENCE_RESET_COMBAT"] = "戰鬥結束"
L["CAST_SEQUENCE_RESET_SHIFT"] = "按住 Shift"
L["CAST_SEQUENCE_RESET_CTRL"] = "按住 Ctrl"
L["CAST_SEQUENCE_RESET_ALT"] = "按住 Alt"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "閒置秒數"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "關閉"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d 秒"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	'永久停止。最後一步之後，此巨集不再做任何事，直到你變更它或重新載入介面。要讓它重新開始，請在"重新開始的時機"或"閒置秒數"中選擇一項。'
L["CAST_SEQUENCE_PET_BLOCKED"] =
	'"寵物已召喚時施放"正在施放%s，並會寫入自己的施法指令行，因此序列暫停作用。關閉該選項即可使用序列。'
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"點擊這裡，再點擊頁面上的法術，讓它在此步驟施放。也可以將法術從頁面拖曳到此欄位。"
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "%d 步序列"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "顯示所有法術等級"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "顯示同組法術"
L["SETTINGS_SHOW_UNLEARNED"] = "顯示未學會的法術"
L["SETTINGS_MARK_ALL_PLACED"] = "將所有法術標記為已放置"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	'本頁的所有巨集不再發光，無論是否在你的快捷列上。之後學會的法術在放置前仍會發光。齒輪選單中的"重新醒目提示未放置的法術"可以復原此操作。'
L["SETTINGS_HIGHLIGHT_AGAIN"] = "重新醒目提示未放置的法術"
L["SORT_BY_CATEGORY"] = "依類別排序"
L["SORT_BY_SCHOOL"] = "依系別排序"
L["CATEGORY_ATTACKS"] = "攻擊"
L["CATEGORY_FINISHERS"] = "終結技"
L["CATEGORY_CROWD_CONTROL"] = "群體控制"
L["CATEGORY_HYBRID"] = "混合"
L["CATEGORY_HEALS"] = "治療"
L["CATEGORY_BUFFS"] = "增益"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "進攻冷卻技"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "防禦冷卻技"
L["CATEGORY_SELF_BUFFS"] = "自身增益"
L["CATEGORY_SHOCKS"] = "震擊"
L["CATEGORY_TRAPS"] = "陷阱"
L["CATEGORY_TOTEMS"] = "圖騰"
L["CATEGORY_SEALS"] = "聖印"
L["CATEGORY_BLESSINGS"] = "祝福"
L["CATEGORY_CURSES"] = "詛咒"
L["CATEGORY_PETS"] = "寵物"
L["KIND_RESURRECT"] = "復活法術"
L["CATEGORY_TELEPORTS"] = "傳送與傳送門"
L["CATEGORY_UTILITY"] = "輔助"
L["CATEGORY_THREAT"] = "嘲諷與仇恨"
L["SUBCATEGORY_BASIC_ATTACKS"] = "基本攻擊"
L["CATEGORY_STANCES"] = "姿態"
L["CATEGORY_FORMS"] = "形態"
L["CATEGORY_AURAS"] = "光環"
L["CATEGORY_ASPECTS"] = "守護"
L["CATEGORY_RACIALS"] = "種族技能"
L["CATEGORY_TRACKING"] = "追蹤"
L["CATEGORY_PROFESSIONS"] = "專業技能"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "寵物"
L["SUBTEXT_CURSOR"] = "游標"
L["SUBTEXT_STANCE"] = "姿態"
L["SUBTEXT_USE_ITEMS"] = "使用物品"
L["SUBTEXT_PET_ATTACK"] = "寵物攻擊"
L["SUBTEXT_DYNAMIC_RANK"] = "動態等級"
L["SUBTEXT_DYNAMIC_ITEM"] = "動態物品"
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "動態等級，動態物品"
L["SUBTEXT_MAX_RANK"] = "最高等級"
L["SUBTEXT_TARGET_ENEMY"] = "最近敵人"
L["SUBTEXT_TARGET_FRIEND"] = "最近友方"
L["SUBTEXT_TARGET_PRIORITY"] = "目標"
L["SUBTEXT_GROUPED_SPELLS"] = "同組"
L["SUBTEXT_ONCE_PER_COMBAT"] = "每戰一次"
L["SUBTEXT_ONCE_PER_TARGET"] = "每目標一次"
L["SUBTEXT_NO_COMBAT"] = "非戰鬥時"
L["SUBTEXT_LEAVE_FORM"] = "取消形態"
L["SUBTEXT_NO_TOGGLE"] = "永不關閉"
L["SUBTEXT_WAND"] = "魔杖"
L["SUBTEXT_START_ATTACK"] = "自動攻擊"
L["SUBTEXT_STOP_ATTACK"] = "停止攻擊"
L["SUBTEXT_STOP_CASTING"] = "停止施法"
L["SUBTEXT_STOP_IF_CHANNELING"] = "引導時不施放"
L["SUBTEXT_STOP_IF_STEALTHED"] = "潛行時不施放"
L["SUBTEXT_HIDE_ERRORS"] = "隱藏錯誤"
L["SUBTEXT_MUTE_ERRORS"] = "錯誤靜音"
L["SUBTEXT_OPTIONS_COUNT"] = "%d 個選項"
L["SUBTEXT_TOO_LONG"] = "過長"
L["SUBTEXT_LEARN_LEVEL"] = "%d級"
L["SUBTEXT_TALENT"] = "天賦"
L["SUBTEXT_LEARN_RANK"] = "學習%s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s，%s"
L["SUBTEXT_TEACH_PET"] = "教給寵物"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "尚未學會"
L["TOOLTIP_LEARN_LEVEL"] = "你的職業訓練師在%d級時傳授。"
L["TOOLTIP_LEARN_TALENT"] = "透過天賦學會。"
L["TOOLTIP_NOT_ON_BARS"] = "不在你的快捷列上"
L["TOOLTIP_TOO_LONG"] = "過長，為 %d / %d 位元組。關閉一個選項來縮短它。"
L["TOOLTIP_OPTIONS_ON"] = "已開啟選項：%s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "點擊或拖曳"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "放到你的快捷列上"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "右鍵點擊"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "巨集選項"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "設定和忽略列表"
L["MENU_CONSUMABLE_SETTINGS"] = "%s設定"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "中鍵點擊"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "重設巨集選項"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "重設全部 %d 個%s"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s已恢復為預設選項。"
L["CHAT_CATEGORY_OPTIONS_RESET"] = "%s中的每個巨集都已恢復為預設選項。"
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "重設%s巨集的選項？"
L["POPUP_RESET_MACRO_BOTH"] = "它的條件和施法序列也會被清除。"
L["POPUP_RESET_MACRO_CONDITIONALS"] = "它的條件也會被清除。"
L["POPUP_RESET_MACRO_SEQUENCE"] = "它的施法序列也會被清除。"
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "刪除%s巨集？"
L["POPUP_RESET_CATEGORY"] = "重設%s中所有巨集的選項？"
L["POPUP_RESET_CATEGORY_NOTE"] = "它們的條件和施法序列也會被清除。"

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "%s巨集"

L["TOOLTIP_KEY_CLICK"] = "點擊"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "在強化法術書中顯示"
L["WHATS_NEXT_CLICK_PET"] = "在寵物法術書中顯示"

-- Page: Layout
L["PAGE_EMPTY"] = "還沒有巨集。去找你的職業訓練師學習第一批法術。"
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "沒有符合的巨集。清空篩選框或選擇%s。"
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "這裡的巨集都已在你的快捷列上。選擇%s可查看所有法術。"
L["PAGE_FILTER"] = "篩選法術"
L["FILTER_ALL_SCHOOLS"] = "所有系別"
L["FILTER_ALL_CATEGORIES"] = "所有類別"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "不在快捷列上"
L["PAGE_MACRO_SLOTS"] = "巨集欄位"
L["TOOLTIP_MACRO_SLOTS"] =
	"你放置的每個巨集都會佔用一個巨集欄位。角色欄位專屬於這個角色，並優先佔用。一般欄位由你帳號中的所有角色共用。"
L["PAGE_MACRO_GENERAL"] = "一般"
L["PAGE_MACRO_CHARACTER"] = "角色"
L["PAGE_NO_MATCHES_FOR"] = '沒有符合"%s"的法術。'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "（續）"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "接下來學什麼？"
L["WHATS_NEXT_EMPTY"] = "沒有可列出的法術。"
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	'目前沒有新的可學內容。在齒輪選單中勾選"%s"即可查看已學會的法術。'
L["WHATS_NEXT_ALL_SOURCES"] = "所有來源"
L["WHATS_NEXT_ANY_LEVEL"] = "任何等級"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "（%s）"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "現在可學"
L["WHATS_NEXT_TRAIN_ALL"] = "全部訓練"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "總計"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "訓練 %d 個法術，花費 %s？"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "訓練 1 個法術，花費 %s？"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "已訓練 %d/%d 個，花費 %s。金幣不足，無法訓練 %s。"
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "金幣不足，無法訓練 %s。"

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "你現在可以學習："
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "別忘了，你還可以學習："
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "你的寵物現在可以學習："
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "別忘了，你的寵物還可以學習："
L["LEVEL_UP_DEMON_SPELLS"] = "你的惡魔現在可以學習："

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "現在可學"
L["WHATS_NEXT_STATUS_SOON"] = "即將可學"
L["WHATS_NEXT_STATUS_LATER"] = "尚無法學習"
L["WHATS_NEXT_STATUS_MISSING"] = "需要其他法術"
L["WHATS_NEXT_STATUS_TALENT"] = "未取得的天賦"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "未取得的天賦與符文"
L["WHATS_NEXT_STATUS_KNOWN"] = "已學會"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "現在可學"
L["WHATS_NEXT_SHORT_SOON"] = "即將可學"
L["WHATS_NEXT_SHORT_LATER"] = "尚未可學"
L["WHATS_NEXT_SHORT_MISSING"] = "需要其他法術"
L["WHATS_NEXT_SHORT_TALENT"] = "未取得"
L["WHATS_NEXT_SHORT_KNOWN"] = "已學會"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "初始法術"
L["WHATS_NEXT_SOURCE_TRAINER"] = "訓練師"
L["WHATS_NEXT_SOURCE_BOOK"] = "書籍"
L["WHATS_NEXT_SOURCE_QUEST"] = "任務"
L["WHATS_NEXT_SOURCE_TALENT"] = "天賦"
L["WHATS_NEXT_SOURCE_RUNE"] = "符文"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "學習來源"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "需要等級"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "你的職業一開始就會。"
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "由你的職業訓練師傳授。"
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "由物品傳授，例如來自地城或團隊副本的書。"
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "由職業任務傳授。你的職業訓練師可以為你指引。"
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "投入一點天賦點數即可學會。"
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "銘刻它的符文即可學會。"
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "請先學會%s。"
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "%s的等級"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + 左鍵點擊"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "在聊天中連結"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "依可學狀態排序"
L["WHATS_NEXT_SORT_LEVEL"] = "依等級排序"
L["WHATS_NEXT_SHOW_KNOWN"] = "顯示已學會的法術"
L["WHATS_NEXT_SHOW_TALENTS"] = "顯示未取得的天賦"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "顯示未取得的天賦與符文"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "寵物法術書"
L["PET_SPELLBOOK_EMPTY"] = "你的寵物沒有可列出的法術。"
L["PET_SPELLBOOK_NO_PET"] = "寵物未召喚。召喚你的寵物以查看牠的法術。"
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "技能"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "被動"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "自動施放：開"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "自動施放：關"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "寵物接下來學什麼？"
L["WHATS_NEXT_PET_EMPTY"] = "沒有可列出的寵物技能。"
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	'目前沒有新的可學內容。在齒輪選單中勾選"%s"即可查看你的寵物已會的技能。'
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s，%d級%s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s：剩餘 %d / 共 %d"
L["WHATS_NEXT_PET_NO_PET"] = "寵物未召喚。顯示你透過訓練野獸學會的技能。"
L["WHATS_NEXT_PET_NO_PET_SUMMON"] = "寵物未召喚。召喚你的寵物以查看牠已經會的技能。"
L["WHATS_NEXT_PET_NO_DEMON"] = "惡魔未召喚。召喚一隻以查看牠已經會的技能。"

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "可以傳授"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "其他家族的技能"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "可以傳授"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "其他家族"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "寵物訓練師"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "獵人訓練師"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "馴服"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "惡魔訓練師"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "需要寵物等級"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"由寵物訓練師傳授給你。之後再用訓練野獸傳授給你的寵物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] = "由獵人訓練師直接傳授給你召喚出的寵物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"馴服一隻會此技能的野獸，並與牠並肩作戰直到你學會。之後再用訓練野獸傳授給任何能學會它的寵物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"馴服一隻會此技能的野獸，新寵物就會自帶它。已有的寵物無法再學會它。"
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] = "你已學會。用訓練野獸將它傳授給你的寵物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"向惡魔訓練師購買它的魔典，然後在會學習它的惡魔被召喚時使用。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "由惡魔訓練師傳授。"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "魔典"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] = "它的魔典在你的背包中。在召喚此惡魔時使用。"
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "你的寵物無法學會它。"
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "會此技能的野獸"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "顯示已會的技能"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "顯示其他家族的技能"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "按鍵設定"
L["OPTIONS_KEY_SET"] = "設定按鍵"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "開啟遊戲的按鍵設定清單，Good to Go 在其中有自己的分類。"
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"開啟或關閉強化法術書。它在你的法術書中也有自己的分頁。"
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"在非戰鬥中，每按一次就施放增益值班視窗提供的下一個增益。"
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"若要從巨集中觸發，請將下方這一行複製到巨集中。點擊該行，然後按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "法術等級提示"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	'每個技能的提示都會列出它的各個等級，每級標示"已學會"或所需的角色等級。這能讓你快速自我檢查是否在使用最高等級，好讓你隨時發揮最佳水準。戰鬥中不會顯示這些等級，讓你的提示在關鍵時刻保持簡短。'
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "啟用法術等級提示"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"在快捷列、遊戲內建法術書及其他插件中，將每個技能的等級加入它的提示。關閉後，這些提示會維持遊戲原本的樣子。強化法術書自己的視窗無論如何都會顯示這些等級。"
L["OPTIONS_SWAP_NEW_RANKS"] = "將新等級換到快捷列上"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"關閉職業訓練師視窗時，你剛學會的每個法術會在快捷列上取代其低等級版本。戰鬥中會等到戰鬥結束。"
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "已將%s 等級 %d 換成等級 %d，共 1 個按鈕。"
L["SPELLBOOK_RANK_SWAP_BARS"] = "已將%s 等級 %d 換成等級 %d，共 %d 個按鈕。"
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "已將 %d 個法術的新等級換到 %d 個按鈕上。"
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "更新快捷列上的舊等級"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d 個按鈕"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 個按鈕"
L["OPTIONS_DELETE_MACROS_HEADER"] = "刪除巨集"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"刪除強化法術書建立的巨集，同時會將它們從快捷列上移除。你自己的巨集絕不會被改動，在頁面上點擊或拖曳任一個巨集即可重新建立。"
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "此角色的巨集"
L["OPTIONS_DELETE"] = "刪除"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"從此角色的巨集分頁中刪除強化法術書的巨集。你的其他角色會保留各自的巨集，直到你在那些角色上也這樣做。"
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"刪除此角色上強化法術書的所有巨集？它們也會從你的快捷列上移除。"
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"從一般巨集分頁中刪除強化法術書的巨集。該分頁由帳號內所有角色共用，因此你的其他角色也會失去那裡的巨集。"
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"刪除強化法術書的所有一般巨集？帳號內所有角色都會失去它們，並且它們也會從你的快捷列上移除。"

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "開啟/關閉強化法術書"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "基於安全考量，戰鬥中無法開啟按鍵設定清單。"
L["KEY_BINDINGS_LOCATION"] = "開啟遊戲選單，依序進入 %s 和 %s，找到 Good to Go 分類。"

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] = "沒有空的巨集欄位。請在 /m 中刪除幾個巨集來騰出位置。"
L["ERROR_MACRO_WINDOW_OPEN"] = "請先關閉巨集視窗。"
L["ERROR_MACRO_COMBAT"] = "戰鬥中無法變更巨集。請在戰鬥結束後再試一次。"
L["CHAT_MACROS_DELETED"] = "已刪除 %d 個巨集。"
L["CHAT_MACROS_DELETED_ONE"] = "已刪除 1 個巨集。"
L["CHAT_MACRO_TOO_LONG"] =
	'"%s"巨集在開啟選項後為 %d 位元組，超過了巨集能容納的 %d 位元組。關閉一個選項來縮短它。'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'"%s"巨集長度為 %d 位元組，超過了巨集能容納的 %d 位元組，因此最後一行被截斷。'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "貨幣補充"
L["CURRENCY_REPLENISH_OPEN"] = "開啟貨幣補充"
L["CURRENCY_REPLENISH_CLOSE"] = "關閉貨幣補充"
L["CURRENCY_REPLENISH_OPTIONS"] = "選項"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "貨幣補充全部設定"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "銀行"
L["CURRENCY_REPLENISH_NO_BANK"] = "無"
L["CURRENCY_REPLENISH_CHARACTER"] = "角色"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "目前金額"
L["CURRENCY_REPLENISH_KEEPS"] = "目標金額"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "%s前記錄"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "銀行角色負責寄出金幣，因此不會被補充。"

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "其他金額"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "%s的目標金額（以金幣計）\n\n留空即可關閉。"
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "略過不足%s的補充"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"補充時略過缺口不足%s的角色，不值得為此寄一封信。"

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "補充"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "將多餘部分寄給銀行"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "正在寄送。"
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "請先選擇銀行。"
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "請先設定你的目標金額。"
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "不超過你的目標金額%s。"
L["CURRENCY_REPLENISH_REASON_FULL"] = "大家都已滿。"
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "登入你的其他角色即可將其新增到這裡。"
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "請先為某個角色設定目標金額。"
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "金幣不足。"

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "已將%1$s寄給%2$s。"
L["CURRENCY_REPLENISH_REPLENISHED"] = "已為%d個角色補充%s。"
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "已為%d個角色補充%s。"
L["CURRENCY_REPLENISH_SHORT_BY"] = "%s缺%s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "金幣用完了。%s。"
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "在%s處停止。郵件未能寄出。"
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "在%s處停止。郵箱已關閉。"
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "在%s處停止。金幣不夠支付郵資。"

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "貨幣補充"
L["SWITCH_CURRENCY_REPLENISH"] = "啟用貨幣補充"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"在郵箱上新增一個硬幣標籤。你的角色會把超出保留部分的金幣寄給銀行角色，銀行再把他們補回到該數額。關閉會移除該標籤；銀行和目標金額仍會保存。"
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"在郵箱的硬幣標籤中選擇一個銀行角色，並設定每個角色保留多少金幣。其他角色會把超出目標金額的金幣寄給銀行，銀行再把他們補回到目標金額。"
