local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "zhCN")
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
	"版本 %s。设置（包括关闭此消息的选项）位于 选项 > 插件 > Good to Go。喜欢这个插件吗？告诉朋友，在 CurseForge 上收藏它，或在 GitHub 上为它点 Star。(="
L["OPTIONS_LEVEL_UP_TITLE"] = "帮助 Good to Go 升级"
L["OPTIONS_LEVEL_UP_THANKS"] = "感谢你选择 Good to Go！"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- 绷带"
L["MACRO_EXPLOSIVES"] = "- 爆炸物"
L["MACRO_FEED_PET"] = "- 喂养宠物"
L["MACRO_FISHING_LURE"] = "- 钓鱼鱼饵"
L["MACRO_FOOD"] = "- 食物"
L["MACRO_HEALTH_POTION"] = "- 治疗药水"
L["MACRO_HEALTHSTONE"] = "- 治疗石"
L["MACRO_MANA_GEM"] = "- 法力宝石"
L["MACRO_MANA_POTION"] = "- 法力药水"
L["MACRO_POISONS"] = "- 毒药"
L["MACRO_SOULSTONE"] = "- 灵魂石"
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
L["LIST_MORE_SENTENCE"] = "还有 %d 个。"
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
	"移除 %s？\n\n该角色的物品、金币和补货清单选择将从 Good to Go 的所有地方清除。再次登录该角色时会重新添加。"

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

L["DIET_BREAD"] = "面包"
L["DIET_CHEESE"] = "奶酪"
L["DIET_FISH"] = "鱼"
L["DIET_FRUIT"] = "水果"
L["DIET_FUNGUS"] = "蘑菇"
L["DIET_MEAT"] = "肉"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"看来你发现了一个错误！%s（%s）无法在 %s > %s（%s）使用。请将此问题报告给我们，以便修复。谢谢！%s"
L["MESSAGE_NO_ITEM"] = "背包中未找到合适的%s。"
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"你的宏栏位已满，部分 Good to Go 宏无法创建。删除不再使用的宏以腾出栏位，或在 选项 > 插件 > Good to Go > 消耗品宏 中关闭你不需要的 Good to Go 宏。"
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	'你的宏已准备就绪。输入 %s，打开%s标签页，把"- 食物"、"- 水"和其他宏拖到你的动作条上。'
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s 已加入此角色的忽略列表。"
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s 已从此角色的忽略列表中移除。"
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "已从此角色的忽略列表中清除 1 件物品。"
L["MESSAGE_IGNORE_CLEARED_MANY"] = "已从此角色的忽略列表中清除 %d 件物品。"

L["CHAT_OPTIONS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开选项界面。"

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

L["READINESS_TITLE"] = "就绪报告"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "没有需要处理的问题。你已准备就绪。"
L["READINESS_AURAS_HIDDEN"] = "游戏在此处对插件隐藏了增益，因此报告无法检查它们。"
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s%s"
L["READINESS_CLAUSE_SEPARATOR"] = "。"

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "缺少增益："
L["READINESS_EXPIRING"] = "即将到期："
L["READINESS_MISSING_ITEMS"] = "缺少物品："
L["READINESS_DAMAGED_GEAR"] = "受损装备："
L["READINESS_CHARACTER"] = "角色："
L["READINESS_QUESTIONABLE_GEAR"] = "装备了非战斗装备："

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
L["READINESS_FLASK"] = "合剂或 2 种药剂"
L["READINESS_PET_FORMAT"] = "%s（宠物）"
L["READINESS_SCROLLS"] = "卷轴"
L["READINESS_SOULSTONE"] = "灵魂石未激活"
L["READINESS_HEALTHSTONE"] = "治疗石"
L["READINESS_MANA_GEM"] = "法力宝石"
L["READINESS_HEALING_POTION"] = "治疗药水"
L["READINESS_MANA_POTION"] = "法力药水"
L["READINESS_BANDAGES"] = "绷带"
L["READINESS_PVP_ON"] = "PvP 已开启"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d 分钟"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s 不足 1 分钟"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 个未使用的天赋点"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d 个未使用的天赋点"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "你目前没有任何对宠物有用的食物。"
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "你目前还没有学会%s、%s、%s或%s。"
L["TIP_NO_HAND_POISON"] = "这把武器所选的毒药已用完。"
L["FISHING_ALL_SET"] = "你已做好钓鱼的全部准备。"

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "你目前还没有学会%s。"

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "你的背包里没有%s了。右键点击 %s 制造更多。"
L["TIP_EMPTY_CREATE"] = "你的背包里没有%s了。右键点击 %s 制造一颗。"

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
L["MINIMAP_BEST_FOOD"] = "当前食物"
L["MINIMAP_NO_FOOD"] = "背包中没有食物宏可以使用的食物。"

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "忽略列表"
L["MINIMAP_IGNORE_LIST_NOTE"] = "点击物品可将其移出列表。"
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
L["MINIMAP_RESTOCKER_STOCKED"] = "恭喜，你的补给已全部备齐！"
L["MINIMAP_RESTOCKER_EMPTY"] = "你的清单是空的。打开它来挑选基础物资或添加物品。"
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "没有快用完或已用完的物品。"

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "购买你清单上的物品，并在银行存取。"
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "输出就绪报告"
L["MENU_OPTIONS"] = "GtG 选项"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "已暂停"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] = "已暂停，直到你加入队伍、重新登录、重载界面或点击切换。"
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "已隐藏"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] = "此职业已关闭。请在所有增益值班设置的职业下勾选它。"
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] = "在此处隐藏。所有增益值班设置的显示时机下未勾选%s。"
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	'在此处隐藏。所有增益值班设置的显示时机下，%s已设为"在副本中"。'

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"请在所有增益值班设置的自身增益页面中设置提供时机和剩余低于此值时补充。"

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
L["NOTE_MACRO_FEED_PET"] = "喂养宠物宏"
L["NOTE_MACRO_FOOD_WATER"] = "食物与水宏"
L["NOTE_MACRO_MANA_GEM"] = "法力宝石宏"
L["NOTE_MACRO_HEALTHSTONE"] = "治疗石宏"
L["NOTE_MACRO_BANDAGE"] = "绷带宏"
L["NOTE_MACRO_HEALTH_POTION"] = "治疗药水宏"
L["NOTE_MACRO_MANA_POTION"] = "法力药水宏"
L["NOTE_MACRO_FOOD"] = "食物宏"
L["NOTE_MACRO_WATER"] = "水宏"
L["NOTE_MACRO_SOULSTONE"] = "灵魂石宏"
L["NOTE_MACRO_POISONS"] = "毒药宏"
L["NOTE_MACRO_EXPLOSIVES"] = "爆炸物宏"
L["NOTE_MACRO_FISHING_LURE"] = "钓鱼鱼饵宏"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "召唤、喂养或复活"
L["NOTE_PET_MEND_CLICK"] = "右键点击，或战斗中点击"
L["NOTE_HOLD_SHIFT"] = "按住 Shift"
L["NOTE_PET_FORCE_REVIVE"] = "强制复活"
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
L["NOTE_CONJURE"] = "制造"
L["NOTE_CREATE"] = "制造"
L["NOTE_RIGHT_CLICK_AGAIN"] = "再次右键点击"
L["NOTE_CONJURE_LOWER_RANK"] = "制造低等级"
L["NOTE_CREATE_LOWER_RANK"] = "制造低等级"
L["NOTE_MAGE_TARGET_LEVEL"] = "以等级较低的玩家为目标，即可按其等级制造。"
L["NOTE_WARLOCK_TARGET_LEVEL"] = "以等级较低的玩家为目标，即可按其等级制造一颗治疗石。"

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "涂到副手"
L["NOTE_APPLY_MAIN_HAND"] = "涂到主手"
L["NOTE_OPEN_POISONS_WINDOW"] = "打开毒药窗口"
L["NOTE_POISONS_REPLACED"] = "自动替换旧毒药。"

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "绷带"
L["LABEL_EXPLOSIVE"] = "爆炸物"
L["LABEL_FOOD"] = "食物"
L["LABEL_HEALTH_POTION"] = "治疗药水"
L["LABEL_HEALTHSTONE"] = "治疗石"
L["LABEL_MANA_GEM"] = "法力宝石"
L["LABEL_MANA_POTION"] = "法力药水"
L["LABEL_PET_FOOD"] = "宠物食物"
L["LABEL_POISON"] = "毒药"
L["LABEL_SOULSTONE"] = "灵魂石"
L["LABEL_WATER"] = "水"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "切换"
L["MENU_OPEN"] = "打开"
L["MENU_CLOSE"] = "关闭"
L["MENU_CLICK_LEFT"] = "左键点击"
L["MENU_CLICK_RIGHT"] = "右键点击"
L["MENU_CLICK_MIDDLE"] = "中键点击"

-- The words on the right of a block's title.
L["MENU_ON"] = "开启"
L["MENU_OFF"] = "关闭"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "还有 %d 项"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "更多功能"
L["MENU_FEATURE_COUNT_ON"] = "%d 项开启"
L["MENU_FEATURE_COUNT_OFF"] = "%d 项关闭"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "为每个法术提供一键宏，并始终保持最新。"
L["MENU_OPEN_SPELLBOOK"] = "打开增强法术书"
L["MENU_CLOSE_SPELLBOOK"] = "关闭增强法术书"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "背包中没有宠物食物。"

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "%s宏"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "单人"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "不在小队或团队中时。"
L["GROUP_CONTEXT_PARTY"] = "小队"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] = "在小队中时，包括通过地下城查找器进入的地下城。"
L["GROUP_CONTEXT_RAID"] = "团队"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] = "在团队中时。战场中的团队算作战场。"
L["GROUP_CONTEXT_BATTLEGROUND"] = "战场"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] = "在战场或竞技场内时，无论你在哪种队伍中。"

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
	"选择你的食物宏在哪些等级提供%s。可选任何等级、仅练级时或仅满级时。下方的复选框选择在哪些队伍中。"
L["OPTIONS_MODE_CAPTION"] = "使用时机"
L["OPTIONS_GROUPS_NONE"] = "没有勾选任何项，因此永远不会使用。"
L["LEVEL_FILTER_ANY"] = "任何等级"
L["LEVEL_FILTER_LEVELING"] = "练级时"
L["LEVEL_FILTER_MAX_LEVEL"] = "满级时"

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
L["INVENTORY_REPORT_TITLE"] = "库存报告"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s 邮件"
L["INVENTORY_REPORT_BAG"] = "%s 背包"
L["INVENTORY_REPORT_BANK"] = "%s 银行"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "总计"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"自动更新的宏，总是使用你最好的食物、水、药水和治疗石；自动购买材料和弹药并存入银行的补货清单；一键施放缺失的增益；低等级法术提醒；以及为每个法术生成的鼠标悬停宏。"

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "增强法术书"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"在法术书的新标签页中一键为每个职业法术生成鼠标悬停、光标和自我施法宏，无需任何宏语法。它们会随着你升级、训练和切换天赋自动更新。右键点击可添加焦点、停止施法、自动攻击、宠物攻击或饰品。"
L["SPELLBOOK_IS_OFF"] = "增强法术书已关闭。请在 选项 > 插件 > Good to Go > 增强法术书 中开启。"
L["SPELLBOOK_IN_COMBAT"] = "增强法术书将在战斗结束后打开。"

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "启用欢迎消息"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "登录时在聊天框中输出欢迎消息。"

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "启用小地图按钮"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "显示小地图按钮。"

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
	"显示一个窗口，列出队伍中所有缺少你能施放的增益的成员。点击图标即可施放。"
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"按照你的补货清单为背包备足补给，从商人处购买、在银行存取物品，并在存量不足时提醒你。关闭后这些功能全部停止，补货清单窗口也不再可用。你的清单仍会保存。"
L["SWITCH_SPELLBOOK"] = "启用增强法术书"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	'在你的法术书中添加一个标签页，为你的法术生成鼠标悬停、光标和自我施法宏，并在你升级和训练时保持更新。关闭后隐藏该标签页并停止更新。它从不删除宏，删除宏需使用增强法术书页面上的"删除宏"按钮。'
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"关闭增强法术书？它的标签页会从法术书中移除，它生成的宏也不再随你升级和训练而更新。这不会删除它们。它们会按现在的样子留在你的动作条上。"
L["SWITCH_MACROS"] = "启用消耗品宏"
L["SWITCH_MACROS_DESCRIPTION"] =
	'随着背包变化，让你的食物、水、药水和其他消耗品宏始终指向背包中最好的物品。关闭后停止更新，每个宏保持最后的状态。它从不删除宏，要删除宏，请在消耗品宏页面的"要创建的宏"中取消勾选。'
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"关闭消耗品宏？你的宏不再随背包变化而更新，按钮可能会继续去取你已经用完的物品。这不会删除它们。它们会按现在的样子留在你的动作条上。"
L["SWITCH_INVENTORY_REPORT"] = "启用库存报告"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"在物品的鼠标提示中显示你的背包、银行、邮箱以及本服务器其他角色各有多少件该物品。如果其他插件已显示这些数量，可以将其关闭。"
L["SWITCH_READINESS_REPORT"] = "启用就绪报告"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"就位确认开始时，以及进入地下城或团队副本时，私下列出你仍需处理的问题，例如缺少的增益、药水或受损的装备。一切就绪时不会输出任何内容。"

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "启用 Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "示例"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "重置"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "重置位置"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "将窗口放回它最初出现的位置。"
L["OPTIONS_FEATURE_OFF_STATUS"] = "%s已关闭，因此这些设置不会生效。它的开关在%s页面上。"

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "消息发送语言"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"设置 Good to Go 密语其他玩家时使用的语言。选择其他语言会换成该语言的默认文本，除非你写了自己的文本。"
L["WHISPER_TEXT"] = "密语内容"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "重置%s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "将此密语恢复为发送语言的默认文本。"
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"附加在 Good to Go 发送的每条密语后，让其他玩家知道这是插件发出的。"
L["WHISPER_TOO_LONG"] = "内容过长，将改为发送默认文本。"
L["WHISPER_TEST"] = "发送测试给自己"
L["WHISPER_TEST_DESCRIPTION"] = "将示例密语给你，让你看到与其他玩家完全相同的效果。"

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "打开此插件的选项界面。"
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "打开你的补货清单。"

L["OPTIONS_LEVEL_UP_INTRO"] =
	"这个插件由热爱这款游戏、希望让每个人都尽可能玩得开心的玩家打造。我们永远不会请求捐款。真正让我们满足的，是知道我们的工作让你的游戏体验更好了一点。如果确实如此，我们很想听你说说！"
L["OPTIONS_LEVEL_UP_WAYS"] = "以下是你可以帮助我们触达更多玩家的几种方式。"
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 分享反馈：发现了错误或有新想法？请在 Discord 上告诉我们。你的反馈能帮助我们改进插件，也随时欢迎提交拉取请求。"
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 告诉朋友：认识可能会喜欢这个插件的人吗？告诉他们吧。口口相传能帮助更多玩家发现优秀的插件。"
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• 在 CurseForge 上收藏：打开下方的 CurseForge 链接，登录后点击 Download 按钮下方的星标。收藏能帮助更多玩家发现这个插件。"
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• 在 GitHub 上点 Star：打开下方的 GitHub 链接，登录后点击右上角的 Star。星标能帮助项目获得更多免费开发者工具的资格。"

L["OPTIONS_FEEDBACK"] = "反馈与支持"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "反馈与支持链接"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "要复制链接，请点击其输入框，然后按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_VERSION"] = "版本 %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "消耗品宏"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go 会为每种消耗品各建立一个宏，并随着背包变化保持更新，让你动作条上的按钮始终取用你身上最好的物品。请在下方选择要创建哪些宏；每个宏的设置都在此页下方各自的页面中。"

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "动作条"
L["OPTIONS_MACRO_NAMES"] = "启用按钮上的宏名称"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"在你的动作条按钮上显示宏名称文字，Good to Go 默认会隐藏这些文字。"

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "要创建的宏"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	'选择 Good to Go 要创建并维护哪些宏。关闭某个宏也会将其移除。它们位于宏界面的"通用宏"标签页中，可直接拖到你的动作条上。'
L["OPTIONS_MACROS_WINDOW"] = "宏界面"
L["OPTIONS_OPEN"] = "打开"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	'打开游戏的宏界面并切换到"通用宏"标签页，这些宏就在那里。'
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "创建并维护此宏，取消勾选时会将其移除。"

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "食物与饮料"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"你的食物和水宏会吃喝你身上最好的东西。这些选项改变什么算是最好的，以及你如何进食和饮水。为了增益而使用的增益食物和卷轴在增益值班下有各自的页面。法师右键点击可制造更多；以等级较低的玩家为目标，即可按其等级制造。"
L["OPTIONS_FOOD_ORDER_HEADER"] = "哪种食物优先"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"在两种食物或饮料之间，你的宏会使用恢复量更高的那种。这些选项会改变这个顺序。"

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "缺少进食充分时食用增益食物"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'在你没有"%s"时，你的食物宏会最先食用增益食物，这样进食回血的同时也能获得增益。关闭后会把它留给增益值班来提供，除非你身上只有它。'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "已进食充分时仍食用增益食物"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'在你有"%s"时，你的食物和水宏会像对待其他食物一样对待增益食物，食用恢复量最高的那种。关闭后会把它留到你缺少该增益时，除非你身上只有它。'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "保护"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = '检查缺少的增益时包含"%s"。'

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "优先使用魔法制造的食物与水"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'魔法制造的食物和水不花钱，并会在你下线后不久消失，因此你的食物和水宏会优先使用它们，即使背包里有恢复量更高的物品。勾选"缺少进食充分时食用增益食物"后，在你没有"%s"时，你的食物宏会先吃增益食物。'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"选择魔法制造的食物和水在哪些等级优先。可选任何等级、仅练级时或仅满级时。下方的复选框选择在哪些队伍中。"

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "最后使用补货清单中的食物与水"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"当两种食物或饮料恢复量相同时，你的食物和水宏会先使用不在补货清单上的那种，把补货清单购买的留到以后。"

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "药水与法力宝石"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"你的治疗药水、法力药水和法力宝石宏会使用你身上最好的物品，并备有两个用完时的备用物品。在长时间的战斗中，图标可能显示错误的物品，但点击总会使用你背包中最好的那个。"
L["TAB_BANDAGES"] = "绷带"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"你的绷带宏会在你的急救技能允许的绷带中，使用治疗量最高的那种。"
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "要让某种绷带不进入宏，请将其加入忽略列表。"
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] = "巨魔的快速再生选项位于食物与饮料页面。"
L["TAB_HEALTHSTONE"] = "治疗石"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"你的治疗石宏会使用你最好的治疗石，并备有备用的治疗石。术士右键点击可制造一块，中键点击可制造灵魂之井（如果你已学会）。以等级较低的玩家为目标，可制造适合其等级的治疗石。"

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "治疗药水"
L["OPTIONS_POTIONS_USE_FOOD"] = "非战斗时在治疗药水宏中使用食物"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"非战斗时，你的治疗药水宏会食用你最好的食物。战斗中则照旧使用你的药水。宠物食物和魔法制造仍保留在食物宏中。"
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "包含有副作用的药水"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"让你的治疗药水宏也使用有缺点的药水，例如治疗后会在一段时间内反过来伤害你的治疗药水。关闭时则不使用它们。"

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "法力药水"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "将符文与其他法力物品加入法力宝石宏"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"将你的%s、%s，以及任何其他与法力宝石共享冷却时间的法力物品，和你的法力宝石一同排序，这样当其中某件物品是你的最佳选择，或你的法力宝石用完时，法力宝石宏就会使用该物品。"
L["OPTIONS_POTIONS_USE_WATER"] = "非战斗时在法力药水宏中使用水"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"非战斗时，你的法力药水宏会饮用你最好的水。战斗中则照旧使用你的药水。魔法制造仍保留在水宏中。"
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"让你的法力药水宏也使用有缺点的药水，例如带有随机副作用的药水。关闭时则不使用它们。"

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "将治疗石合并到治疗药水宏中"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"将你最好的治疗石添加到治疗药水宏的底部，这样按一次即可同时使用药水和治疗石。"

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "食物增益剩余低于此值时补充"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'当"%s"和你宠物的食物增益的剩余时间低于你所设阈值时，将其视为已到期，让你的宏在开怪前提供新的增益。'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"设置增益离到期还剩多久时，你的宏就会提供新的增益。"
L["REAPPLY_THRESHOLD_ONE"] = "1 分钟"
L["REAPPLY_THRESHOLD_MANY"] = "%d 分钟"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "宠物食物增益"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "通过你的食物宏让宠物保持进食充分。"
L["OPTIONS_USE_PET_BUFFS"] = "使用宠物食物增益"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'当你的宠物缺少"%s"增益时，将宠物食物加入你的食物宏，竞技场中除外。'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "在检查中包含宠物食物类型"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "选择喂养宠物给宠物吃什么。"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "避开制作材料"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] = "喂养宠物会跳过烹饪或专业制作要用的肉和鱼。"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"喂养宠物会跳过烹饪或专业制作要用的肉和鱼，例如%s和%s。"

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "爆炸物"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"其中一种点击会直接在你脚下引爆爆炸物，最适合目标在近战距离内时使用。另一种点击则照常投掷。"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "点击方式"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"选择用哪个键投掷爆炸物，用哪个键将它在你脚下引爆。"
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "左键点击 @player"
L["EXPLOSIVES_MODE_TOSS"] = "左键点击投掷"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "钓鱼鱼饵"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"每次按下执行你缺少的下一步。它会穿上钓鱼装备，吃钓鱼食物，然后使用你最好的鱼饵。"
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "装备"
L["OPTIONS_FISHING_HEADER_FOOD"] = "食物"
L["OPTIONS_FISHING_HEADER_LURES"] = "鱼饵"
L["OPTIONS_FISHING_EQUIP_POLE"] = "装备鱼竿"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"当背包中你的钓鱼技能允许的最佳鱼竿优于手中的鱼竿时，装备它。"
L["OPTIONS_FISHING_EQUIP_PANTS"] = "装备裤子"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"从背包中装备你可用的最佳钓鱼裤子，仅在比身上的更好时更换。"
L["OPTIONS_FISHING_EQUIP_HAT"] = "装备帽子"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"从背包中装备你可用的最佳钓鱼帽子，仅在比头上的更好时更换。"
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "装备靴子"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"从背包中装备你可用的最佳钓鱼靴子，仅在比脚上的更好时更换。"
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "装备手套"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] = "从背包中装备带有钓鱼附魔的手套。"
L["OPTIONS_FISHING_USE_FOOD"] = "缺少钓鱼食物效果时食用"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"当你没有其钓鱼技能进食充分加成时，食用背包中最好的钓鱼食物。"
L["OPTIONS_FISHING_USE_LURE"] = "使用最佳鱼饵"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"鱼竿上没有鱼饵时，为其装上你的钓鱼技能允许的最佳鱼饵。"

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "职业宏"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"只有部分职业会用到的宏的选项。喂养宠物、灵魂石和毒药在消耗品宏中开启。每个职业的分区都会在每个角色上显示。"

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "职业选项：%s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "种族选项：%s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"需要 DruidMacroHelper 插件。开启后，你的治疗药水、法力药水和治疗石宏会让你脱离形态、使用物品，再让你回到熊形态或猎豹形态，取决于你在复选框旁选择的那个。"
L["OPTIONS_DRUID_MACRO_HELPER"] = "使用 DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"你的治疗药水、法力药水和治疗石宏会让你脱离变形、使用物品，然后变回原来的形态。需要 DruidMacroHelper。"
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] = "选择你的变形宏在使用物品后让你返回哪种形态。"
L["DRUID_FORM_BEAR"] = "返回熊形态"
L["DRUID_FORM_CAT"] = "返回猎豹形态"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"让毒药宏始终装载每种毒药类型可用的最高等级。左键涂抹副手，右键涂抹主手，已有毒药会自动替换。"
L["OPTIONS_POISON_MAIN_HAND"] = "主手毒药类型"
L["OPTIONS_POISON_OFF_HAND"] = "副手毒药类型"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] = "选择你的毒药宏在右键点击时涂抹到主手的毒药。"
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] = "选择你的毒药宏在左键点击时涂抹到副手的毒药。"
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] = "坐下进食时进入潜行，让你在不被发现的情况下休息。"
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "启用进食时潜行"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "你坐下进食时施放%s。"

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "启用喝水时潜行"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "你坐下喝水时施放%s。"
L["OPTIONS_STEALTH_PICK_ONE"] =
	"只选一个。你可以同时进食和喝水，但潜行后再进食或喝水会解除潜行。"

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"选中一个你杀死的人型生物或亡灵，你的宏会在%s不在冷却中时施放它，节省你的食物和饮料。如果无法施放（尸体超出距离，或该技能正在冷却），则照常进食或喝水。"
L["OPTIONS_CANNIBALIZE_EATING"] = "使用%s代替进食"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"当你的目标是%s可用的尸体且该技能不在冷却中时，你的食物宏会施放它而不是进食。否则照常进食。"
L["OPTIONS_CANNIBALIZE_DRINKING"] = "使用%s代替喝水"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"当你的目标是%s可用的尸体且该技能不在冷却中时，你的水宏会施放它而不是喝水。否则照常喝水。增益饮料仍然优先。"

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s在无法进食的战斗中也能为你恢复生命值。你的食物宏可以在战斗中施放它，你的绷带宏可以在战斗外施放它，以节省绷带。"
L["OPTIONS_RAPID_REGENERATION_EATING"] = "战斗中使用%s代替进食"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"战斗中无法进食，你的食物宏会改为施放%s。战斗外照常进食。"
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "战斗外使用%s代替绷带"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"战斗外，当%s冷却完毕时，你的绷带宏会施放它来代替绷带，以节省绷带。冷却期间或战斗中，照常使用绷带。"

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
	"被忽略的物品永远不会被任何宏选用。食物、水、药水，任何东西都一样。全局列表对所有角色生效；角色列表只对该角色生效。右键点击小地图按钮可忽略你当前的最佳食物。"
L["OPTIONS_IGNORE_GLOBAL"] = "全局"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] = "将此物品移至全局列表，使其在所有角色上都被忽略。"
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "从背包添加"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"从你携带的物品中任选一件。打开选项界面时背包会关闭，所以这里代替了把物品拖到此处的操作。"
L["OPTIONS_IGNORE_ADD_ID"] = "按物品 ID 添加"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"输入物品 ID，或在此输入框处于焦点时按住 Shift + 左键点击聊天中的物品链接。"
L["OPTIONS_IGNORE_ADD_ID_INVALID"] = "输入物品 ID，或按住 Shift + 左键点击聊天中的物品链接。"
L["OPTIONS_IGNORE_REMOVE"] = "移除"
L["OPTIONS_IGNORE_EMPTY"] = "此列表为空。"
L["OPTIONS_IGNORE_CLEAR"] = "清空列表"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"移除此列表中的所有物品。列表为空的角色会从左侧列表中消失，除非是你当前正在玩的角色。"
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "移除此列表中的所有物品？此操作无法撤销。"
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "正在载入 ID：%d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"根据你的补货清单保持背包物资充足，自动向商人购买，并在背包与银行之间搬运物品。输入 %s 打开清单。"
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "在银行打开"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "访问银行时打开你的补货清单。"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "在商人处打开"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "访问商人时打开你的补货清单。"
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "提醒"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] = "选择何时提醒你补货清单存量不足。"
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "低于多少算快用完"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"物品数量低于补货清单要求的这一比例时算快用完，一个都没有时算已用完。高于此比例的物品不会提及。"
L["OPTIONS_RESTOCKER_REMIND"] = "启用城镇补货提醒"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"当补货清单中有物品快用完或已用完，且你抵达城市或城镇，或登录时已身处其中，在聊天中输出提醒。"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "启用商人补货提醒"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"关闭商人窗口时，报告仍快用完或已用完的物品。"
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "启用银行补货提醒"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] = "关闭银行时，报告仍快用完或已用完的物品。"

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "金币储备"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] = "预留一部分金币，向商人购买时绝不动用。"
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "启用金币储备"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "补货永远不会花掉你在此预留的金币。"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "设置补货始终为你保留的金币数量。"

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "替代食物"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"商人不出售你补货清单上的某种食物时，提议购买他出售的恢复量相同的其他食物。"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "提供替代品"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "剩余少于%d个时"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "剩余少于%d个时"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"仅当缺少的食物剩余少于此数量时才询问。"
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "始终购买替代品"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "不询问，直接购买替代食物。"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"当商人不出售你补货清单上的食物时，询问是否购买恢复量相同的其他食物。"
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "这个商人不出售%s。\n\n改为购买%s吗？"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "购买"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "暂不"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "也可在 选项 > 插件 > Good to Go > Restocker 中设置。"

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "弹药检查"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "你装备了%s。\n\n要把箭换成子弹吗？"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "你装备了%s。\n\n要把子弹换成箭吗？"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "更换"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "保留箭"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "保留子弹"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "更换后将在这里购买%s。"
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"这个商人不出售。更换后将在下一个出售它们的商人处购买。"
L["RESTOCKER_AMMO_CHECK_BANK"] = "更换后会把%s存入银行，并取出银行里已有的%s。"
L["RESTOCKER_AMMO_CHECK_LATER"] = "更换后会在下次访问银行时存入%s。"

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"选择提醒只有一行，还是为每件快用完或已用完的物品各加一行。"
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "提醒详略"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "简洁"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "详细"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "播放声音"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] = "在提醒的同时播放提示音，适合聊天繁忙的时候。"
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "立即播放此声音，无论声音是否开启。"

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "补货清单窗口"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "选择你的补货清单何时自动打开。"
L["RESTOCKER_RESET_LIST_POSITION"] = "补货清单位置"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "基础物资位置"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"在物品提示中显示你在本服务器所有角色上共有多少件该物品。登录某个角色即可加入其背包。打开一次该角色的银行和邮箱，即可将它们也加入。"
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "已记录的角色"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "就绪报告"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"就位确认开始时，以及进入地下城或团队副本时，输出一份仅你可见的清单，列出仍需处理的事项；如果你已准备就绪，则完全不会输出任何内容。"

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "重置就绪报告设置"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] = "将本页的所有复选框和两个阈值恢复为默认值。"
L["OPTIONS_READINESS_RESET_CONFIRM"] = "将就绪报告的所有设置重置为默认值？"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "缺少增益"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "缺少物品"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "角色"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "开怪前你身上应有的增益。"
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "你应随身携带的消耗品，以及值得修理的装备。"
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "角色身上容易忘记的设置。"

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"缺少合剂时提醒。一瓶合剂，或战斗药剂与守护药剂各一瓶，均视为已满足。"
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = '缺少"%s"增益时提醒。'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'你的宠物缺少"%s"增益时提醒。需要在职业宏页面开启使用宠物食物增益，并且宠物在场。'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"提醒缺少的卷轴增益，适用于增益值班的卷轴页面中勾选的卷轴类型。"
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"当队伍中没有人身上有生效的灵魂石时提醒；背包里的灵魂石不算。仅提醒能制造灵魂石的术士。"
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"主手武器没有临时附魔时提醒。任何附魔都算，且队伍中有萨满祭司时不会报告此项。"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"副手武器没有临时附魔时提醒。任何附魔都算。磨刀石、油剂、毒药或萨满祭司的武器增益都可以。"
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"主手武器缺少临时附魔时提醒。潜行者和萨满祭司需要两项，毒药或武器灌注，加上油剂或磨刀石；其他职业有任意一项即可。"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"副手武器缺少临时附魔时提醒。潜行者需要两项，毒药加上油剂或磨刀石；其他职业有任意一项即可。"
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "即将到期"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"列出你身上所有即将到期的增益，不只是 Good to Go 施加的那些；此项与食物与饮料页面的食物增益剩余低于此值时补充互不相关。"
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s 分钟"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 分钟"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"设置增益离到期还剩多久时，报告才会列出它。"

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"当你身上没有治疗石时提醒。仅当队伍中有可以索要的术士，或你自己就是术士时才提醒。"
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"当你身上没有法力宝石时提醒。仅提醒能制造法力宝石的法师。"
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"当你身上没有治疗药水时提醒，因为战斗中没人能递给你药水。"
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"当你身上没有法力药水时提醒。仅当你的角色是使用法力的职业时才提醒。"
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] = "当你身上没有%s技能允许使用的绷带时提醒。"
L["OPTIONS_READINESS_DURABILITY"] = "受损装备"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"链接耐久度低于该值的每件已装备物品；按单件计算，因此即使只有一把武器损坏也会显示。"
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"设置物品耐久度降到多低时，报告才会链接它。"

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "当前天赋"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] = "输出你的天赋分配，以及尚未使用的点数。"
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "当你的 PvP 标记开启时发出警告。"
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "装备了非战斗装备"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"链接不该出现在战斗中的已装备物品，比如骑乘装备或钓鱼装备。"

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "等级守望"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"留意你的队伍中有谁施放了低于自己可用等级的法术，并告诉对方训练师那里有更高等级在等着。游戏自动降低的等级（例如对低等级玩家施放的增益）永远不会被报告。"
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s 与等级守望功能相同，因此 Good to Go 已将其关闭。重载界面即可切换；在此之前，只有 %s 会发送密语。"

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "等级 %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s 密语了"Opt Out"，等级守望现在会忽略此玩家。要撤销，请打开 选项 > 插件 > Good to Go > 等级守望 > 已忽略的玩家。'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"你施放了%s，而%s从%d级起即可获得。去找训练师或更新你的动作条吧。"
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "你的宠物%s施放了%s，而%s从宠物%d级起即可获得。"
L["RANK_WATCH_PRINT_SELF_DEMON"] = "你的%s施放了%s，而%s从%d级起即可获得。"
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s 施放了%s，而%s对其来说从%d级起即可获得。"
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] = "%s 的宠物%s施放了%s，而%s对它来说从宠物%d级起即可获得。"
L["RANK_WATCH_PRINT_OTHER_DEMON"] = "%s 的%s施放了%s，而%s对它来说从%d级起即可获得。"
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s 会密语对方。"

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "启用等级守望"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"当有人施放了低于自己可用等级的法术时，提醒你并密语你的队伍成员，让对方知道该去找训练师了。"

L["RANK_WATCH_MESSAGES_HEADER"] = "通知"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] = "等级守望如何告知玩家他们施放了低等级法术。"
L["RANK_WATCH_WHISPER"] = "密语队伍成员"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"密语施放了低等级法术的队伍成员。当你的队伍中有多名玩家运行等级守望或 Rank Sentinel 时，只有其中一人会发送密语。"
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"设置 Good to Go 密语给施放了低等级法术的队伍成员的内容。{spell} 会替换为对方施放的法术和等级，{level} 替换为可学更新等级的等级。留空则不发送密语。"
L["RANK_WATCH_TIP_TOKENS"] = "占位符：%s 对方施放的法术和等级，%s 更新等级的所需等级"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "宠物密语"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"设置 Good to Go 密语给宠物施放了低等级法术的猎人的内容。{pet} 会替换为宠物的名字，{spell} 替换为它施放的法术和等级，{level} 替换为可学更新等级的宠物等级。留空则不发送密语。"
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"占位符：%s 宠物的名字，%s 法术和等级，%s 更新等级所需的宠物等级"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "恶魔密语"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"设置 Good to Go 密语给恶魔施放了低等级法术的术士的内容。{pet} 会替换为恶魔的种类，例如小鬼，{spell} 替换为它施放的法术和等级，{level} 替换为可学更新等级的等级。留空则不发送密语。"
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"占位符：%s 恶魔的种类，%s 法术和等级，%s 更新等级的所需等级"
L["RANK_WATCH_PRINT"] = "输出队伍成员的低等级法术"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"在你的聊天框中输出队伍成员施放的低等级法术。你自己的低等级法术总是会输出。"
L["RANK_WATCH_GRACE_HEADER"] = "宽限期"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"新的法术等级要等施法者超过其学习等级若干级（由此处设定）后才会报告，这样没人会因为刚刚达到、还没来得及训练的法术等级而收到提醒。"
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "满级宽限期"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"对于已满级的角色，学习等级距满级在这么多级以内的法术等级不会被报告。设为 0 时，他们可拥有的每个法术等级都会被报告。"
L["RANK_WATCH_GRACE_LEVELING"] = "练级宽限期"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"对于仍在练级的角色，学习等级与其当前等级相差在这么多级以内的法术等级不会被报告，给他们时间去找训练师。"
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 级"
L["RANK_WATCH_GRACE_LEVELS"] = "%d 级"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "免打扰提示"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'设置 Good to Go 在一次登录期间向某玩家发送第二条等级提示后紧接着密语的内容。请告诉对方回复"Opt Out"。留空则不发送。'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "免打扰回复"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'设置 Good to Go 回复密语"Opt Out"的队伍成员的内容。留空则不发送回复。'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'等级守望在一次登录期间第二次密语某人时，会接着告诉对方如何退订。如果对方在你的队伍中时向你密语"Opt Out"，就会被加入"已忽略的玩家"，你会回复确认，之后对方再也不会收到你发出的等级提醒。若要自己忽略某人，请选中对方并输入 %s。'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "目前谁在为你的队伍发送密语？%s"
L["RANK_WATCH_WHISPERER_SELF"] = "由你发送。"
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "由 %s 发送，所以你只会看到聊天输出。"
L["RANK_WATCH_WHISPERER_NONE"] = "无人。密语队伍成员已关闭。"

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "升级时的技能提醒"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"升级时，聊天框会列出你可以学习的新技能，来自训练师或职业任务，每个都以可悬停查看的链接显示。"
L["SWITCH_ABILITY_ALERTS"] = "启用升级时的技能提醒"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"升级时，在聊天框中列出你可以学习的新技能，来自训练师或职业任务。"
L["RANK_WATCH_LEVEL_UP_PAST"] = "包含跳过的技能"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] = "添加一行，列出之前等级中你还没有学习的技能。"
L["RANK_WATCH_LEVEL_UP_PET"] = "包含宠物技能"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"为猎人添加宠物训练师的技能，为术士添加恶魔训练师的魔典，均为新等级解锁的内容。"
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "包含跳过的宠物技能"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"添加一行，列出之前等级中你还没有学习的宠物训练师技能。仅限猎人。术士不会显示这一行，因为恶魔未被召唤时，游戏不会告诉你它学过哪些魔典。"

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "已忽略的玩家"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "等级守望永远不会报告这些玩家。"
L["RANK_WATCH_IGNORED_NONE"] = "暂时没有。"
L["RANK_WATCH_IGNORED_REMOVE"] = "取消忽略"
L["RANK_WATCH_IGNORE_TARGET"] = "忽略目标"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "将你当前选中的玩家加入列表。"
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "你的目标"
L["RANK_WATCH_IGNORE_ADDED"] = "等级守望现在会忽略 %s。"
L["RANK_WATCH_IGNORE_REMOVED"] = "等级守望会再次提醒 %s。"
L["RANK_WATCH_IGNORE_NOT_FOUND"] = "找不到 %s。请与对方组队或选中对方，然后再试一次。"
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "请选中一名玩家，或输入 %s。"
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore 名字"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"等级守望将不再报告该玩家。不带名字时，忽略你的目标。"

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"等级守望要报告的法术等级，按职业列出。取消勾选你有意降级使用的等级，等级守望就不会理会它。所有技能都会列出。等级守望默认不监视的技能，例如治疗法术、天赋以及等级 1 的灼烧，初始为未勾选。技能的最高等级显示为灰色，因为没有比它更高的等级。"
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s（%d级）"
L["RANK_WATCH_RANK_DESCRIPTION"] = "有更高等级可用时报告此等级。"
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "最高等级。没有比它更高的等级，因此永远不会被报告。"
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "%s宠物"
L["RANK_WATCH_TRACK_ALL"] = "全部勾选"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "报告本页上所有低于最高等级的等级。"
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "报告%s页面上所有低于最高等级的等级？"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "停止报告%s页面上的所有等级？"
L["RANK_WATCH_TRACK_NONE"] = "全部取消勾选"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "停止报告本页上的所有等级。"

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = '已存在名为"%s"的清单。'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "没有 ID 为 %d 的物品。"
L["RESTOCKER_DISABLED"] = "Restocker 已关闭。请在 选项 > 插件 > Good to Go > Restocker 中开启。"
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = '没有名为"%s"的补货清单。'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"补货完成。打开商人或银行时按住 Shift 可跳过补货。输入 %s 编辑你的补货清单。"
L["RESTOCKER_COMPLETE_SHORT"] = "补货完成。"
L["RESTOCKER_STOPPED_BOTH_FULL"] = "补货已停止。你的背包和银行都已满。"
L["RESTOCKER_STOPPED_BANK_FULL"] = "补货已停止。你的银行已满；请腾出一格后重新打开。"
L["RESTOCKER_STOPPED_BAG_FULL"] = "补货已停止。你的背包已满；请腾出一格后重新打开银行。"
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "补货已停止。无法继续进行。"
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "补货已停止。无法移动%s。"
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d（多余）"
L["RESTOCKER_STOPPED_ERROR"] = "补货因错误而停止。%s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"这个商人没有出售你的毒药所需的全部材料。跳过购买这些材料。"
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "在城里的时候记得补货！%s"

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
L["RESTOCKER_SHORT_BUY"] = "缺少 %d 种物品，需购买 %d 种。"
L["RESTOCKER_SHORT_ONE_BUY"] = "缺少 1 种物品，需购买 1 种。"
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "缺少 %d 种物品。它们的购买已关闭。"
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "缺少 1 种物品。它的购买已关闭。"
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
L["RESTOCKER_LOW_ONE"] = "有 1 种物品快用完了。"
L["RESTOCKER_LOW_MANY"] = "有 %d 种物品快用完了。"
L["RESTOCKER_OUT_ONE"] = "有 1 种物品已经用完了。"
L["RESTOCKER_OUT_MANY"] = "有 %d 种物品已经用完了。"
L["RESTOCKER_OUT_AND_LOW_ONE"] = "有 1 种物品已经用完，%d 种快用完了。"
L["RESTOCKER_OUT_AND_LOW_MANY"] = "有 %d 种物品已经用完，%d 种快用完了。"
L["RESTOCKER_STILL_LOW_ONE"] = "仍有 1 种物品快用完了。"
L["RESTOCKER_STILL_LOW_MANY"] = "仍有 %d 种物品快用完了。"
L["RESTOCKER_STILL_OUT_ONE"] = "仍有 1 种物品已经用完。"
L["RESTOCKER_STILL_OUT_MANY"] = "仍有 %d 种物品已经用完。"
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "仍有 1 种物品已经用完，%d 种快用完了。"
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "仍有 %d 种物品已经用完，%d 种快用完了。"

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "你的补货清单已升级。"
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d 升级为 %s x%d。"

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
L["RESTOCKER_RESTOCKED_ONE"] = "已完成 1 项补货订单。"
L["RESTOCKER_RESTOCKED_MANY"] = "已完成 %d 项补货订单。"

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "有 1 项补货订单仅部分完成。"
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "有 %d 项补货订单仅部分完成。"
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "购买了 %s，花费 %s。"
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s%s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "背包在全部购买完成前就已装满。"
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "金币不足，无法完成补货。"
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"你的金币少于%s，即你预留的金币储备，因此没有购买任何物品。请在 选项 > 插件 > Good to Go > Restocker 中更改。"

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "补货清单命令"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[名称]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "添加一个以该名称命名的清单。"
L["RESTOCKER_HELP_PROFILE_DELETE"] = "删除该名称的清单。"
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = '未知的 Restocker 命令"%s"。输入 %s 查看列表。'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "将当前清单重命名为该名称。"
L["RESTOCKER_HELP_PROFILE_COPY"] = "确认后，用该名称的清单副本替换当前清单。"
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] = "将 %s 的全部内容替换为 %s 的副本？此操作无法撤销。"
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%2$s 也在使用 %1$s。"
L["RESTOCKER_REPLACE"] = "替换"
L["RESTOCKER_HELP_PROFILE_USE"] = "将此角色切换到该名称的清单。"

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
L["STARTER_POPUP_TITLE"] = "基础物资"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "完成"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "目前还没有适合你职业和等级的物品可添加。"
L["STARTER_POPUP_INTRO_LOGIN"] =
	"我们已将一些适合你职业的基础物资加入补货清单。不需要的请取消勾选。"
L["STARTER_POPUP_INTRO_EMPTY"] = "你的补货清单是空的，我们来添加一些物品好让你上手。"
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "挑选你想保持备足的基础物资。"
L["STARTER_POPUP_INTRO_HOW"] =
	"你勾选的一切都会在你打开商人或银行时自动补足。大多数基础物资会随着等级提升自动升级，所以你手上永远是当前最好的。"
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] = "你随时可以输入 %s 来调整这份清单，或稍后添加更多物品。"
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "食物与水"
L["STARTER_POPUP_FOOD_HEADER"] = "食物"
L["STARTER_POPUP_AMMO_HEADER"] = "弹药"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "子弹"
L["STARTER_POPUP_ARROWS"] = "箭矢"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "施法材料与工具"
L["STARTER_POPUP_POISONS_HEADER"] = "毒药"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"身为%s，将成品毒药加入你的清单，Good to Go 会在任何出售全部所需材料的商人处自动购买这些材料。"
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"将 %s 加入你的补货清单，在背包中保留 %d 个，并随着你的等级自动升级。"
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "将 %s 加入补货清单，并在背包中保留 %d 个。"
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 组"
L["STARTER_POPUP_STACK_MANY"] = "%d 组"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "要保持备足多少组，每组 %d 个。"
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"要保持备足多少个；这些物品无法堆叠，因此每个都会占用一个背包格。"

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "补货清单"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "筛选物品……"
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "清除"
L["RESTOCKER_ADD_BUTTON"] = "添加"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "挑选基础物资"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"从适合你职业和等级的基础物资中选择。包括食物、水、弹药、毒药和施法材料。勾选一项即可将其加入此清单，取消勾选则会将其移除。"
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "添加物品"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"将背包中的物品拖到这里或此窗口的任意位置，或输入物品 ID 后按回车。"
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "拖入物品或输入物品 ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "请改为输入物品 ID。"
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "已在此清单中。"
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "从背包添加物品"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] = "你背包中尚未加入此清单的所有物品，随时可以添加。"
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "背包中的所有物品都已在此清单中。"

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
L["RESTOCKER_PROFILE_LABEL"] = "清单"
L["RESTOCKER_PROFILE_TOOLTIP"] = "为此角色切换到其他补货清单。"
L["RESTOCKER_USED_BY"] = "使用者：%s"
L["RESTOCKER_MANAGE"] = "管理清单"
L["RESTOCKER_MANAGE_TOOLTIP"] = "新建一个清单，或复制、重命名、删除此清单。"
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "新清单"
L["RESTOCKER_MANAGE_COPY"] = "将此清单复制为新清单"
L["RESTOCKER_RENAME_PROFILE"] = "重命名此清单"
L["RESTOCKER_MANAGE_DELETE"] = "删除此清单"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "使用者：%d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s 副本"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s（%d）"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "重命名"
L["RESTOCKER_RENAME_TOOLTIP"] = "重命名此清单，对所有使用它的角色生效。"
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "确定要删除此清单吗？"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] = "%s 也在使用此清单，下次登录时将进入一个同名的空清单。"
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s 也在使用此清单，下次登录时将各自进入一个同名的空清单。"
L["RESTOCKER_DELETE_LIST_SWITCH"] = "你将切换到 %s。"
L["RESTOCKER_DELETE_LIST_LAST"] = "这是仅剩的一个清单，因此你将从一个新的空清单开始。"
L["RESTOCKER_DELETE_LIST_FINAL"] = "此操作无法撤销。"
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "随等级升级"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"允许 Good to Go 在你升级时，将食物、水、弹药、毒药、药水、卷轴和职业施法材料升级为更好的物品。"

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "升级"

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
L["RESTOCKER_COLUMN_REPUTATION"] = "声望"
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
L["RESTOCKER_COLUMN_BULK_CLICK"] = "为显示的所有物品设置"
L["RESTOCKER_BULK_ON"] = "开启"
L["RESTOCKER_BULK_OFF"] = "关闭"
L["RESTOCKER_BULK_SHOWN"] = "显示 %d 项"

L["RESTOCKER_GROUP_OTHER"] = "未分类"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "新增"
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
L["RESTOCKER_EMPTY_TITLE"] = "此清单中还没有物品"
L["RESTOCKER_EMPTY_BODY"] =
	"挑选食物、水或职业施法材料等基础物资，或通过上方的菜单添加背包中的任何物品。此清单中的物品会自动补足或存入你的银行，让你的背包保持整洁。"
L["RESTOCKER_EMPTY_DROP_HINT"] = "将物品拖到此窗口的任意位置也能添加。"
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "其他角色已经有清单了？在下方的清单中选择它。"
L["RESTOCKER_NO_MATCH_FILTER"] = "此清单中没有符合筛选条件的物品。"
L["RESTOCKER_NO_MATCH_GROUP"] = "此分类中已没有物品。"

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "已移除 %s。"
L["RESTOCKER_UNDO"] = "撤销"
L["RESTOCKER_UNDO_TOOLTIP"] = "将此物品放回清单"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "将此物品从补货清单中移除"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "在清单变化之前，你可以在该行撤销此操作。"
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "在背包中保留"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	'要在背包中保留多少个。背包中的数量少于此数时，该数字会显示为黄色；若设为 0 并开启"存入"，则会将其全部存入银行。'
L["RESTOCKER_BUY_LABEL"] = "购买"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "向商人购买"
L["RESTOCKER_BUY_TOOLTIP_BODY"] = "商人窗口打开时，向商人购买所需数量。"

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "额外"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "额外购买"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"买下商人此物品的全部限量库存（即每次只有少量、会慢慢刷新的商品），即使超出你的保留数量。"
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "存入银行"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"银行打开时，将多余的物品存入银行；若保留栏填写 0，则全部存入。"
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "从银行取出"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "银行打开时，从银行取出所需物品。"
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] = "你的银行或公会银行打开时，从中取出所需物品。"
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "已从公会银行取出%s。"

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "优惠 %d%%"
L["RESTOCKER_REPUTATION_ANY"] = "任意"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "所需商人声望"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"设置 Good to Go 向商人购买前所需的声望等级。每个声望等级还会降低价格，%s 降低 5%%，%s 降低 10%%，%s 降低 15%%，%s 降低 20%%。短横线表示向任何商人购买。"

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] = '此物品的"购买"已关闭，因此无法额外购买。'
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] = '此物品的"购买"已关闭，因此声望要求不适用。'
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "此物品没有可升级的更好版本。"
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] = "增益食物绝不会自动升级，因此你选择的增益保持不变。"

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go 已关闭被它取代的 %s。现在重载界面，让旧插件停止运行吗？"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "立即重载"
L["POPUP_REPLACED_LATER"] = "稍后"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] = "{old} 现已并入 {new}。你的所有设置均已迁移，{old} 已被禁用。"
L["HANDOVER_DISABLED_AGAIN"] = "{old} 现已并入 {new}，因此已再次将其禁用。"
L["HANDOVER_RELOAD"] = "现在重载界面以完成？"
L["HANDOVER_RELOAD_NOW"] = "立即重载"
L["HANDOVER_LATER"] = "稍后"
L["HANDOVER_INSTALL"] = "{old} 现已并入 {new}。安装 {new} 以继续获得更新。"
L["HANDOVER_COPY_HINT"] = "按 {keys} 复制链接。"
L["HANDOVER_OKAY"] = "确定"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "队伍增益"
L["RANK_WATCH_TRACKED_HEADER"] = "报告的法术等级"
L["TRACKED_SPELL_PENDING"] = "法术 #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "增益值班"
L["BUFF_DUTY_DESCRIPTION"] = "显示谁缺少你的增益。点击图标即可施放。"
L["BUFF_DUTY_ENABLE"] = "启用增益值班"
L["BUFF_DUTY_NO_BUFFS"] =
	"你的职业没有此列表中的增益，因此该窗口在这个角色上永远不会出现。"
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "显示时机"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "选择窗口何时可以出现。"
L["BUFF_DUTY_WHEN_NONE"] = "没有勾选任何项，因此窗口永远不会出现。"
L["BUFF_DUTY_AURAS_HIDDEN"] = "增益值班在此处看不到增益。游戏在这个区域对插件隐藏了增益。"
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"设置窗口在哪里显示。可选任何地方，或仅在副本内，例如地下城或团队副本。"
L["BUFF_DUTY_WHERE_ALWAYS"] = "任何地方"
L["BUFF_DUTY_WHERE_INSTANCE"] = "在副本中"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "在玩这些职业时显示窗口。"
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "在玩此职业时显示窗口。"
L["BUFF_DUTY_HEADER"] = "窗口"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "让窗口留在你放置的位置，或在战斗中不挡视线。"
L["BUFF_DUTY_LOCK"] = "锁定窗口"
L["BUFF_DUTY_LOCK_DESCRIPTION"] = "使窗口无法移动。解锁后，可拖动窗口的任意位置来移动它。"
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "战斗中隐藏"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"在战斗中隐藏窗口。战斗中列表无法更新，因此保持显示的窗口会停留在最后的状态，直到战斗结束。"
L["BUFF_DUTY_SHOW_HEADER"] = "在窗口中显示"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "将你自己的增益加入窗口。"
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"向你的队伍请求增益，并将你的目标以及为你施放增益的陌生人加入窗口。"
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "礼尚往来"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"列出最近为你施放增益的陌生人，以及你可以回赠他们的增益。右键点击图标可将某人从列表中移除。"
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "为已开启 PvP 的玩家施放增益"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"让增益值班为已开启 PvP 的玩家施放增益，这也会让你开启 PvP。关闭时，在你未开启 PvP 期间，会跳过他们以及会波及他们的小队增益，并在聊天中提示你。"
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] = "设置陌生人在最后一次施放增益后保留在列表中的时间。"
L["BUFF_DUTY_TARGET_ENABLE"] = "你的目标"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"当你的目标是缺少你可施放增益的队伍外玩家时，将其列出。"
L["BUFF_DUTY_TARGET_NPCS"] = "包括NPC"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"同时列出你选中的友方NPC（例如任务中的受伤士兵），以及你可以为其施放的增益。"
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "剩余低于50%时补充"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	'目标的增益剩余一半时间时再次提供。关闭时，目标的增益按"队伍增益剩余低于此值时补充"。'
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "向你的目标请求增益"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"当你的目标能提供你缺少的增益时，在其下方的请求行中列出。点击它或按下施放下一个增益键，即可礼貌地密语请求。同一增益对同一玩家每 5 分钟最多请求一次。"
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"设置在请求行中向目标请求增益时 Good to Go 发送的密语。{name} 会替换为对方的名字，{spells} 为你请求的增益。留空则不发送密语。"
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "占位符：%s 对方名字，%s 增益"
L["BUFF_DUTY_ASK_OTHERS"] = "请求增益"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"在窗口中加入请求增益一行。它显示你的队伍缺少的团队增益，以及每种增益有多少人需要。左键点击一个可查看谁缺少它并请求，右键点击则密语能施放它的玩家。"
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	'设置你在"请求增益"下右键点击某个增益时，Good to Go 密语给能施放该增益的玩家的内容。{names} 会替换为缺少该增益的玩家或人数，{spell} 替换为该增益。留空则不发送密语。'
L["BUFF_DUTY_ASK_TOKENS"] = "占位符：%s 缺少增益的玩家或人数，%s 增益"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "补充"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "在增益消失前再次提供。"
L["BUFF_DUTY_REFRESH"] = "剩余低于此值时补充"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "队伍增益剩余低于此值时补充"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"设置增益剩余时间低于多少时视为缺失，方便你在增益消失前及时补上。持续时间不超过此值的增益，只有在消失后才会视为缺失。"
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "视为坦克"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"没有自身职责时，谁能获得你提供给坦克的增益，例如荆棘术。"
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"设置此职业的玩家何时视为坦克。他们自己的坦克或治疗职责始终优先。"
L["BUFF_DUTY_TANKS_PETS"] = "宠物"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"设置宠物何时视为坦克。宠物也会获得你提供给所有人的增益。"
L["BUFF_DUTY_TANKS_NEVER"] = "从不"
L["BUFF_DUTY_TANKS_SOLO"] = "单人时"
L["BUFF_DUTY_TANKS_ALWAYS"] = "总是"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "关闭"
L["BUFF_DUTY_AUDIENCE_TANK"] = "坦克"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "治疗"
L["BUFF_DUTY_AUDIENCE_ALL"] = "所有人"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "设置 %s 提供给谁。"
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"选择每个增益提供给谁。坦克和治疗按队伍职责判定，但在团队中只有被设为%s的玩家才算坦克。没有职责的人视为伤害输出，除非下方的视为坦克另有设置。"

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "自身增益"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "仅限自身"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"你能对自己施放的所有增益，固定在窗口顶部。你的队伍增益也在这里，用于它们在你身上时。其他人是否获得由队伍增益决定。"
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "任意一种守护即可。"
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "你的任意一种祝福即可。"
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "任意一种护甲即可。"
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "任意一种光环即可。"
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "任意一种护盾即可。"
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "任意一种护甲即可。"
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "两种恶魔增益任意一种即可。"
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "关闭"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "缺失时"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "合剂和药剂"
L["BUFF_DUTY_ROW_OTHER"] = "其他增益"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "提供时机"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"设置窗口何时显示这些增益。可选总是、在任何小队或团队中，或仅在团队中。"
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "总是"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "小队或团队中"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "团队中"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "用于%s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] = "你的%s按键也会施放这些。关闭时，只能在窗口中点击使用。"
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	'你携带的增益食物，在你缺少其增益时显示在窗口中。要排除某种食物，请在窗口选项的"%s"下将它关闭。'
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'当你缺少"%s"且身上有增益食物时显示。在窗口中点击它即可食用最好的一种。'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "卷轴"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "消耗品"
L["BUFF_DUTY_SCROLL_TYPES"] = "卷轴类型"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	'你携带的卷轴，在你缺少其增益时显示在窗口中。要排除某个卷轴，请在窗口选项的"卷轴"下将它关闭。'
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"对于你缺少的每种卷轴增益，只要身上带有该卷轴，就显示一个卷轴。在窗口中点击即可阅读。监视的卷轴类型为下方勾选的那些。"
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "法师卷轴"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"你携带且能阅读的法师卷轴，在缺少其灌注、魔宠或增益时于窗口中提供。要排除某个卷轴，请在窗口选项的法师卷轴下将其关闭。"
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"在缺少灌注、魔宠或增益时，显示你背包中每个能阅读的法师卷轴。在窗口中点击一个即可阅读。"
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	'你携带的合剂和药剂，在你缺少其增益时显示在窗口中。要排除其中一种，请在窗口选项的"合剂和药剂"下将它关闭。'
L["BUFF_DUTY_ELIXIRS"] = "药剂"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"为背包中每个你缺少其增益的药剂显示一个图标，除非你身上已有的增益占据了它的位置。在窗口中点击即可饮用。"
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"你携带的其他消耗品，各有各的设置，在你缺少其增益时显示在窗口中。"
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "武器增益"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"勾选每把武器应保持的效果。当效果缺失或即将结束，且物品在你的背包中并适用于该武器时，窗口会提供它。"
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "油"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "磨刀石"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "鱼饵"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"提供%s，用于你的%s武器。当武器上没有任何已勾选的选项时，会提供你拥有的每一种。"
L["BUFF_DUTY_SELF_ENABLE"] = "自身增益"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"当你自己的增益缺失或即将结束时，将其显示在窗口顶部。包括只能对自己施放的增益（例如护甲类法术或心灵之火），以及你身上的队伍增益。可在自身增益中选择要显示哪些。"
L["BUFF_DUTY_WEAPON_ENABLE"] = "武器增益"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"将武器上缺失或即将结束的毒药、武器强化、油、磨刀石和鱼饵，与你的自身增益一起显示在窗口顶部。点击即可施加。可在武器增益中选择要显示哪些。"

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "对 %s 施放"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "从列表中移除"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "施加到你的%s武器。"
L["BUFF_DUTY_TOOLTIP_USE"] = "你的队伍中还没有人有灵魂石。对 %s 使用一块。"
L["BUFF_DUTY_TOOLTIP_CREATE"] = "你的队伍中还没有人有灵魂石。制造一块。"
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "你队伍的灵魂石效果即将到期。对 %s 使用一块。"
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "你队伍的灵魂石效果即将到期。制造一块。"
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "你的背包里没有。制造一块。"
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "从你的背包中使用一个。"
L["BUFF_DUTY_TOOLTIP_READ"] = "从背包中阅读一个。"
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "选项"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "所有增益值班设置"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "窗口不透明度"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "字体"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "游戏默认"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "字体大小"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "显示宏提醒"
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
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "在增益值班中显示"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "在增益值班窗口中显示此类别。"
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] = "在这些增益消失或剩余时间达到此值时显示。"
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "显示缺少物品"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'当你没有该增益且背包中没有能提供它的物品时，在窗口中显示"缺少物品！"。'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "时机"
L["BUFF_DUTY_MENU_EXTRAS"] = "附加"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "背包中"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "背包中没有。"
L["BUFF_DUTY_MENU_NO_SPELLS"] = "你的职业没有增益。"
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "无"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "形态"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] = "选择你不在该形态时窗口提供的形态。无则永不变形。"
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "其他玩家"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "小队或团队"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "团队小队"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "第%d队"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "团队玩家"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "跳过离线玩家"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] = "缺少其增益时在窗口中提供%s。关闭则跳过。"
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "增益食物"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "从背包中食用一个。请保持坐下，直到获得进食充分效果。"
L["BUFF_DUTY_TOOLTIP_GROUP"] = "对 %s 及其小队施放。"
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "需要的人有%s。"
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "请求 %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "友好地密语 %s 请求该增益。"
L["BUFF_DUTY_TOOLTIP_ASKED"] = "已经请求过 %s。%d 分钟后可再次请求。"
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "在%s中请求"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "密语%s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "缺少"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d 名玩家"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	'增益值班已关闭，直到你加入队伍、下次登录或重载界面。在小地图菜单的"增益值班"下点击"切换"即可恢复。'

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "施放下一个增益"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "正在等待 %s 进入范围。"
L["BUFF_KEY_DONE"] = "大家都有增益了。Good to Go！"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s 不在视野内。"
L["BUFF_KEY_OUT_OF_RANGE"] = "%s 超出范围。"
L["BUFF_KEY_MOVING_ON"] = "转向 %s。"
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	'已跳过 %s，该玩家已开启 PvP。要仍为其施放增益，请开启"为已开启 PvP 的玩家施放增益"。'
L["BUFF_KEY_OFF"] = "增益值班已关闭。"
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "将增益值班放到你的动作条上"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"你的通用宏已满，因此无法创建宏 %s。删除一个不再使用的宏，然后再次点击。"

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "未学会"
L["SECTION_CONSUMABLES"] = "消耗品宏"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "宏文本"
L["MENU_GROUP_MACRO_STORAGE"] = "宏存储位置"
L["MENU_MACRO_TAB_CHARACTER"] = "角色"
L["MENU_MACRO_TAB_GENERAL"] = "通用"
L["MENU_MACRO_TAB_NOTE"] = "立即移动此宏，并保留在你的动作条上。"
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "动态等级"
L["MENU_DYNAMIC_RANK_NOTE"] = "动态等级根据友方玩家的等级决定，只在非战斗状态下更新。"
L["MENU_CAST_AT_CURSOR"] = "在光标处施放"
L["MENU_TARGET_NEAREST_ENEMY"] = "选择最近的敌人"
L["MENU_TARGET_NEAREST_FRIEND"] = "选择最近的友方"
L["MENU_CAST_IF_SUMMONED"] = "宠物已召唤时施放%s"
L["MENU_NEVER_TURN_OFF"] = "永不关闭"
L["MENU_LEAVE_FORM_BEFORE"] = "施法前取消形态"
L["MENU_RIGHT_CLICK_FOR"] = "右键点击施放%s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "右键点击施放群体版本"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "全部 %d 个%s"
L["MENU_ONCE_PER_COMBAT"] = "每场战斗施放一次"
L["MENU_ONCE_PER_TARGET"] = "每个目标施放一次"
L["MENU_HIDE_ERRORS"] = "隐藏错误"
L["MENU_MUTE_ERRORS"] = "错误静音"
L["MENU_SWITCH_TO"] = "切换为%s"
L["MENU_START_AUTO_ATTACK"] = "开始自动攻击"
L["MENU_STOP_ATTACK"] = "停止攻击"
L["MENU_START_AUTO_SHOT"] = "开始自动射击"
L["MENU_START_PET_ATTACK"] = "开始宠物攻击"
L["MENU_START_WAND"] = "开始魔杖射击"
L["MENU_STOP_CASTING"] = "停止施法"
L["MENU_STOP_CASTING_NOTE"] = "对打断、驱散这类不能等待的法术使用停止施法。"
L["MENU_STOP_IF_CHANNELING"] = "引导时不施放"
L["MENU_STOP_IF_STEALTHED"] = "潜行时不施放"
L["MENU_DUPLICATE"] = "复制"
L["MENU_DELETE"] = "删除"
L["MENU_DELETE_USED_ONE"] = "用于 1 个动作条"
L["MENU_DELETE_USED"] = "用于 %d 个动作条"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "施放"
L["MENU_HEADING_MACRO"] = "宏"
L["MENU_GROUP_RANK"] = "等级"
L["MENU_GROUP_WHEN"] = "时机"
L["MENU_GROUP_FIRST"] = "首先"
L["MENU_GROUP_THEN"] = "然后"
L["MENU_GROUP_ERRORS"] = "错误信息"
L["MENU_GROUP_GROUPED"] = "合并法术"
L["MENU_GROUP_TARGET"] = "目标"
L["MENU_PRIORITY_1"] = "第一优先"
L["MENU_PRIORITY_2"] = "第二优先"
L["MENU_PRIORITY_3"] = "第三优先"
L["MENU_UNIT_NONE"] = "无"
L["MENU_UNIT_TARGET"] = "目标"
L["MENU_UNIT_SELF"] = "自己"
L["MENU_UNIT_PET"] = "宠物"
L["MENU_UNIT_FOCUS"] = "焦点"
L["MENU_UNIT_TARGETS_TARGET"] = "目标的目标"
L["MENU_UNIT_MOUSEOVER"] = "鼠标悬停"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "然后是%s。"
L["MENU_TARGET_THEN_NEXT"] = "，然后是%s"
L["MENU_OPTIONS_COUNT"] = "%d 个选项"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d 个条件"
L["MENU_CONDITIONS_COUNT"] = "%d 个条件"
L["MENU_HIGHEST"] = "最高等级"
L["MENU_ANY_TIME"] = "任何时候"
L["MENU_IN_COMBAT"] = "战斗中"
L["MENU_EVERY_PRESS"] = "每次按下"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] = "尚未学会。现在勾选，学会后宏就会使用它。"
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "使用%s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "条件"
L["MENU_RIGHT_CLICK_TAKEN"] = "某个条件已使用右键点击。移除它才能开启此项。"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "条件"
L["CONDITIONALS_HINT"] = "从上到下检查；第一个满足的条件会施放。"
L["CONDITIONALS_OTHERWISE"] = "否则"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "且"
L["CONDITIONALS_AND_ADD"] = "+ 且"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "移除第二个条件。"
L["CONDITIONALS_ADD"] = "+ 添加条件"
L["CONDITIONALS_ADD_DESCRIPTION"] = "在底部添加一行。先选择它的条件，再选择它施放的法术。"
L["CONDITIONALS_ADD_LIMIT"] =
	"最多 %d 行。每一行都会增加宏文本的长度，而宏文本最多 255 字节。"
L["CONDITIONALS_PICK_SPELL"] = "选择法术"
L["CONDITIONALS_PICKING"] = "点击本页上的法术"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"点击这里，然后点击本页上的一个法术，让这一行施放它。也可以把本页上的法术拖到这个栏位上。"
L["CONDITIONALS_PICK_BANNER"] = "点击一个法术来使用它。按 Esc 或右键点击取消。"
L["CONDITIONALS_CANNOT_PICK"] = "只有已学会的法术才能由条件施放。"
L["CONDITIONALS_EMPTY"] =
	"还没有条件。添加一个，就能在按住 Shift、战斗中等情况下施放另一个法术。"
L["CONDITIONALS_SHADOWED"] =
	"永远不会施放。上方第 %d 行在这一行满足时也必定满足，并且会先施放。"
L["CONDITIONALS_KEY_DRAG"] = "把法术拖到这里"
L["CONDITIONALS_ACTION_DROP"] = "在这一行施放"
L["CONDITIONALS_ACTION_PICK"] = "从本页选择"
L["CONDITIONALS_ACTION_USE"] = "用于条件"
L["CONDITIONALS_ACTION_CANCEL"] = "取消选择"
L["CONDITIONALS_REMOVE"] = "移除"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "移除这一行。"
L["CONDITIONALS_REORDER"] = "调整顺序"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"拖到另一行上，把这一行移到那里。第一个满足的行会施放。"
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s：%s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "按住 Shift"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] = "按下宏时按住 Shift 即满足。"
L["CONDITION_CTRL"] = "按住 Ctrl"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "按下宏时按住 Ctrl 即满足。"
L["CONDITION_ALT"] = "按住 Alt"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "按下宏时按住 Alt 即满足。"
L["CONDITION_RIGHT_CLICK"] = "右键点击"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] = "在动作条上右键点击该宏时满足。"
L["CONDITION_IN_COMBAT"] = "战斗中"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "你处于战斗中时满足。"
L["CONDITION_OUT_OF_COMBAT"] = "非战斗"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "你不在战斗中时满足。"
L["CONDITION_SPEC_1"] = "天赋 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "你的第一套天赋启用时满足。"
L["CONDITION_SPEC_2"] = "天赋 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "你的第二套天赋启用时满足。"
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s（当前）"
L["CONDITION_COMBAT_BLOCKED"] =
	'"时机"设为"战斗中"或"非战斗"时不可用。宏在另一种状态下本来就不做任何事，因此这个条件要么总是满足，要么永远不满足。'
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	'"合并法术"中开启了"右键点击施放%s"时不可用，它已经占用了右键点击。关闭它才能在这里使用右键点击。'

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "施法序列"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d 步"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "施法序列"
L["CAST_SEQUENCE_HINT"] = "每次按下施放下一步。失败的步骤会在下次按下时重试。"
L["CAST_SEQUENCE_FIRST"] = "第一步"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "宏本身的法术总是最先施放。"
L["CAST_SEQUENCE_ADD"] = "+ 添加步骤"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "在末尾添加一个步骤，然后选择它施放的法术。"
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"宏本身的法术之后最多 %d 步。每一步都会增加宏文本的长度，而宏文本最多 255 字节。"
L["CAST_SEQUENCE_CANNOT_PICK"] = "只有已学会的法术才能作为施法序列中的步骤，射击除外。"
L["CAST_SEQUENCE_ACTION_DROP"] = "在这一步施放"
L["CAST_SEQUENCE_ACTION_USE"] = "用于施法序列"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "移除这一步。"
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "拖到另一步上，把这一步移到那里。"
L["CAST_SEQUENCE_END"] = "最后一步之后"
L["CAST_SEQUENCE_END_LOOP"] = "重新开始"
L["CAST_SEQUENCE_END_STOP"] = "停止"
L["CAST_SEQUENCE_RESET"] = "重新开始的时机"
L["CAST_SEQUENCE_RESET_NEVER"] = "关闭"
L["CAST_SEQUENCE_RESET_TARGET"] = "切换目标"
L["CAST_SEQUENCE_RESET_COMBAT"] = "战斗结束"
L["CAST_SEQUENCE_RESET_SHIFT"] = "按住 Shift"
L["CAST_SEQUENCE_RESET_CTRL"] = "按住 Ctrl"
L["CAST_SEQUENCE_RESET_ALT"] = "按住 Alt"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "闲置秒数"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "关闭"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d 秒"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	'永久停止。最后一步之后，此宏不再做任何事，直到你更改它或重载界面。要让它重新开始，请在"重新开始的时机"或"闲置秒数"中选择一项。'
L["CAST_SEQUENCE_PET_BLOCKED"] =
	'"宠物已召唤时施放"正在施放%s，它会写入自己的施法行，因此暂不可用。关闭它才能使用施法序列。'
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"点击这里，然后点击本页上的一个法术，让这一步施放它。也可以把本页上的法术拖到这个栏位上。"
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "%d 步序列"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "显示所有法术等级"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "显示合并法术"
L["SETTINGS_SHOW_UNLEARNED"] = "显示未学会的法术"
L["SETTINGS_MARK_ALL_PLACED"] = "将所有法术标记为已放置"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	'本页的所有宏不再发光，无论是否在你的动作条上。之后学会的法术在放置前仍会发光。齿轮菜单中的"重新高亮未放置的法术"可以撤销此操作。'
L["SETTINGS_HIGHLIGHT_AGAIN"] = "重新高亮未放置的法术"
L["SORT_BY_CATEGORY"] = "按类别排序"
L["SORT_BY_SCHOOL"] = "按系别排序"
L["CATEGORY_ATTACKS"] = "攻击"
L["CATEGORY_FINISHERS"] = "终结技"
L["CATEGORY_CROWD_CONTROL"] = "控制"
L["CATEGORY_HYBRID"] = "混合"
L["CATEGORY_HEALS"] = "治疗"
L["CATEGORY_BUFFS"] = "增益"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "进攻冷却"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "防御冷却"
L["CATEGORY_SELF_BUFFS"] = "自身增益"
L["CATEGORY_SHOCKS"] = "震击"
L["CATEGORY_TRAPS"] = "陷阱"
L["CATEGORY_TOTEMS"] = "图腾"
L["CATEGORY_SEALS"] = "圣印"
L["CATEGORY_BLESSINGS"] = "祝福"
L["CATEGORY_CURSES"] = "诅咒"
L["CATEGORY_PETS"] = "宠物"
L["KIND_RESURRECT"] = "复活法术"
L["CATEGORY_TELEPORTS"] = "传送与传送门"
L["CATEGORY_UTILITY"] = "辅助"
L["CATEGORY_THREAT"] = "嘲讽与仇恨"
L["SUBCATEGORY_BASIC_ATTACKS"] = "基础攻击"
L["CATEGORY_STANCES"] = "姿态"
L["CATEGORY_FORMS"] = "形态"
L["CATEGORY_AURAS"] = "光环"
L["CATEGORY_ASPECTS"] = "守护"
L["CATEGORY_RACIALS"] = "种族技能"
L["CATEGORY_TRACKING"] = "追踪"
L["CATEGORY_PROFESSIONS"] = "专业技能"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "宠物"
L["SUBTEXT_CURSOR"] = "光标"
L["SUBTEXT_STANCE"] = "姿态"
L["SUBTEXT_USE_ITEMS"] = "使用物品"
L["SUBTEXT_PET_ATTACK"] = "宠物攻击"
L["SUBTEXT_DYNAMIC_RANK"] = "动态等级"
L["SUBTEXT_DYNAMIC_ITEM"] = "动态物品"
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "动态等级，动态物品"
L["SUBTEXT_MAX_RANK"] = "最高等级"
L["SUBTEXT_TARGET_ENEMY"] = "最近敌人"
L["SUBTEXT_TARGET_FRIEND"] = "最近友方"
L["SUBTEXT_TARGET_PRIORITY"] = "目标"
L["SUBTEXT_GROUPED_SPELLS"] = "合并"
L["SUBTEXT_ONCE_PER_COMBAT"] = "每战一次"
L["SUBTEXT_ONCE_PER_TARGET"] = "每目标一次"
L["SUBTEXT_NO_COMBAT"] = "非战斗"
L["SUBTEXT_LEAVE_FORM"] = "取消形态"
L["SUBTEXT_NO_TOGGLE"] = "永不关闭"
L["SUBTEXT_WAND"] = "魔杖"
L["SUBTEXT_START_ATTACK"] = "自动攻击"
L["SUBTEXT_STOP_ATTACK"] = "停止攻击"
L["SUBTEXT_STOP_CASTING"] = "停止施法"
L["SUBTEXT_STOP_IF_CHANNELING"] = "引导时不施放"
L["SUBTEXT_STOP_IF_STEALTHED"] = "潜行时不施放"
L["SUBTEXT_HIDE_ERRORS"] = "隐藏错误"
L["SUBTEXT_MUTE_ERRORS"] = "错误静音"
L["SUBTEXT_OPTIONS_COUNT"] = "%d 个选项"
L["SUBTEXT_TOO_LONG"] = "过长"
L["SUBTEXT_LEARN_LEVEL"] = "%d级"
L["SUBTEXT_TALENT"] = "天赋"
L["SUBTEXT_LEARN_RANK"] = "学习%s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s，%s"
L["SUBTEXT_TEACH_PET"] = "教给宠物"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "尚未学会"
L["TOOLTIP_LEARN_LEVEL"] = "你的职业训练师在%d级时教授。"
L["TOOLTIP_LEARN_TALENT"] = "通过天赋学会。"
L["TOOLTIP_NOT_ON_BARS"] = "不在你的动作条上"
L["TOOLTIP_TOO_LONG"] = "过长，为 %d / %d 字节。关闭一个选项来缩短它。"
L["TOOLTIP_OPTIONS_ON"] = "已开启选项：%s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "点击或拖动"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "放到你的动作条上"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "右键点击"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "宏选项"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "设置和忽略列表"
L["MENU_CONSUMABLE_SETTINGS"] = "%s设置"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "中键点击"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "重置宏选项"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "重置全部 %d 个%s"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s已恢复为默认选项。"
L["CHAT_CATEGORY_OPTIONS_RESET"] = "%s中的所有宏都已恢复为默认选项。"
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "重置%s宏的选项？"
L["POPUP_RESET_MACRO_BOTH"] = "它的条件和施法序列也会被清除。"
L["POPUP_RESET_MACRO_CONDITIONALS"] = "它的条件也会被清除。"
L["POPUP_RESET_MACRO_SEQUENCE"] = "它的施法序列也会被清除。"
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "删除%s宏？"
L["POPUP_RESET_CATEGORY"] = "重置%s中所有宏的选项？"
L["POPUP_RESET_CATEGORY_NOTE"] = "它们的条件和施法序列也会被清除。"

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "%s宏"

L["TOOLTIP_KEY_CLICK"] = "点击"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "在增强法术书中显示"
L["WHATS_NEXT_CLICK_PET"] = "在宠物法术书中显示"

-- Page: Layout
L["PAGE_EMPTY"] = "还没有宏。去找你的职业训练师学习第一批法术。"
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "没有匹配的宏。清空筛选框或选择%s。"
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "这里的宏都已在你的动作条上。选择%s可查看所有法术。"
L["PAGE_FILTER"] = "筛选法术"
L["FILTER_ALL_SCHOOLS"] = "所有系别"
L["FILTER_ALL_CATEGORIES"] = "所有类别"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "不在动作条上"
L["PAGE_MACRO_SLOTS"] = "宏栏位"
L["TOOLTIP_MACRO_SLOTS"] =
	"你放置的每个宏都会占用一个宏栏位。角色栏位专属于这个角色，并优先占用。通用栏位由你账号中的所有角色共享。"
L["PAGE_MACRO_GENERAL"] = "通用"
L["PAGE_MACRO_CHARACTER"] = "角色"
L["PAGE_NO_MATCHES_FOR"] = '没有符合"%s"的法术。'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "（续）"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "接下来学什么？"
L["WHATS_NEXT_EMPTY"] = "没有可列出的法术。"
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	'目前没有新的可学内容。在齿轮菜单中勾选"%s"即可查看已学会的法术。'
L["WHATS_NEXT_ALL_SOURCES"] = "所有来源"
L["WHATS_NEXT_ANY_LEVEL"] = "任意等级"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "（%s）"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "现在可学"
L["WHATS_NEXT_TRAIN_ALL"] = "全部训练"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "总计"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "训练 %d 个法术，花费 %s？"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "训练 1 个法术，花费 %s？"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "已训练 %d/%d 个，花费 %s。金币不足，无法训练 %s。"
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "金币不足，无法训练 %s。"

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "你现在可以学习："
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "别忘了，你还可以学习："
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "你的宠物现在可以学习："
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "别忘了，你的宠物还可以学习："
L["LEVEL_UP_DEMON_SPELLS"] = "你的恶魔现在可以学习："

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "现在可学"
L["WHATS_NEXT_STATUS_SOON"] = "即将可学"
L["WHATS_NEXT_STATUS_LATER"] = "暂不可学"
L["WHATS_NEXT_STATUS_MISSING"] = "需要其他法术"
L["WHATS_NEXT_STATUS_TALENT"] = "未选的天赋"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "未选的天赋和符文"
L["WHATS_NEXT_STATUS_KNOWN"] = "已学会"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "现在可学"
L["WHATS_NEXT_SHORT_SOON"] = "即将可学"
L["WHATS_NEXT_SHORT_LATER"] = "暂不可学"
L["WHATS_NEXT_SHORT_MISSING"] = "需要其他法术"
L["WHATS_NEXT_SHORT_TALENT"] = "未选"
L["WHATS_NEXT_SHORT_KNOWN"] = "已学会"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "初始法术"
L["WHATS_NEXT_SOURCE_TRAINER"] = "训练师"
L["WHATS_NEXT_SOURCE_BOOK"] = "书籍"
L["WHATS_NEXT_SOURCE_QUEST"] = "任务"
L["WHATS_NEXT_SOURCE_TALENT"] = "天赋"
L["WHATS_NEXT_SOURCE_RUNE"] = "符文"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "学习来源"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "需要等级"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "你的职业一开始就会。"
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "由你的职业训练师教授。"
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "通过物品学会，例如地下城或团队副本中掉落的书籍。"
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "通过职业任务学会。你的职业训练师可以为你指路。"
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "在它上面花费一个天赋点即可学会。"
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "雕刻它的符文即可学会。"
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "先学会%s。"
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "%s的等级"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + 左键点击"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "在聊天中链接"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "按可学状态排序"
L["WHATS_NEXT_SORT_LEVEL"] = "按等级排序"
L["WHATS_NEXT_SHOW_KNOWN"] = "显示已学会的法术"
L["WHATS_NEXT_SHOW_TALENTS"] = "显示未选的天赋"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "显示未选的天赋和符文"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "宠物法术书"
L["PET_SPELLBOOK_EMPTY"] = "你的宠物没有可列出的法术。"
L["PET_SPELLBOOK_NO_PET"] = "宠物不在场。召唤你的宠物来查看它的法术。"
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "技能"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "被动"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "自动施法开启"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "自动施法关闭"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "宠物接下来学什么？"
L["WHATS_NEXT_PET_EMPTY"] = "没有可列出的宠物技能。"
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	'目前没有新的可学内容。在齿轮菜单中勾选"%s"即可查看你的宠物已掌握的技能。'
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s，%d级%s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s：%d / %d"
L["WHATS_NEXT_PET_NO_PET"] = "宠物不在场。显示你通过训练野兽学会的技能。"
L["WHATS_NEXT_PET_NO_PET_SUMMON"] = "宠物不在场。召唤你的宠物来查看它已经掌握的技能。"
L["WHATS_NEXT_PET_NO_DEMON"] = "恶魔不在场。召唤一个来查看它已经掌握的技能。"

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "可以教授"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "其他家族的技能"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "可以教授"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "其他家族"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "宠物训练师"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "猎人训练师"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "驯服"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "恶魔训练师"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "需要宠物等级"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] = "由宠物训练师教给你。然后用训练野兽教给你的宠物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] = "由猎人训练师直接教给你召唤出的宠物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"驯服一只掌握它的野兽，并与它并肩作战，直到你学会它。然后用训练野兽教给任何能学会它的宠物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"驯服一只掌握它的野兽，新宠物就会自带它。已有的宠物无法再学会它。"
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] = "你已学会。用训练野兽教给你的宠物。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"从恶魔训练师处购买它的魔典，然后在能学会它的恶魔被召唤时使用。"
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "由恶魔训练师传授。"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "魔典"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] = "它的魔典在你的背包里。在召唤此恶魔时使用。"
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "你的宠物无法学会它。"
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "掌握它的野兽"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "显示已掌握的技能"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "显示其他家族的技能"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "按键设置"
L["OPTIONS_KEY_SET"] = "设置按键"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "打开游戏的按键设置列表，Good to Go 在其中有自己的分类。"
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"打开或关闭增强法术书。它在你的法术书中也有自己的标签页。"
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"非战斗时，每按一次施放你的增益值班窗口提供的下一个增益。"
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"要在宏中按下它，请将下面这一行复制到宏中。点击该行，然后按 Ctrl+A 和 Ctrl+C。"
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "法术等级提示"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	'每个技能的鼠标提示都会列出它的各个等级，每级标注"已学会"或所需的角色等级。这能让你快速自查是否在使用最高等级，始终发挥最佳水平。战斗中不会显示这些等级，让你的提示在关键时刻保持简短。'
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "启用法术等级提示"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"在动作条、游戏法术书和其他插件中，把每个技能的等级加入它的鼠标提示。关闭后这些提示保持游戏原样。增强法术书自己的窗口无论如何都会显示等级。"
L["OPTIONS_SWAP_NEW_RANKS"] = "将新等级换到动作条上"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"关闭职业训练师窗口时，你刚学会的每个法术会在动作条上替换其低等级版本。战斗中会等到战斗结束。"
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "已将%s 等级 %d 换成等级 %d，共 1 个按钮。"
L["SPELLBOOK_RANK_SWAP_BARS"] = "已将%s 等级 %d 换成等级 %d，共 %d 个按钮。"
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "已将 %d 个法术的新等级换到 %d 个按钮上。"
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "更新动作条上的旧等级"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d 个按钮"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 个按钮"
L["OPTIONS_DELETE_MACROS_HEADER"] = "删除宏"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"删除增强法术书创建的宏，这也会将它们从动作条上移除。你自己的宏绝不会被改动，在页面上点击或拖动任意一个法术即可重新创建它的宏。"
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "此角色的宏"
L["OPTIONS_DELETE"] = "删除"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"从此角色的宏标签页中删除增强法术书的宏。你的其他角色会保留各自的宏，直到你在那些角色上也这样做。"
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"删除此角色上增强法术书的所有宏？它们也会从你的动作条上移除。"
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"从通用宏标签页中删除增强法术书的宏。该标签页由账号内所有角色共享，因此你的其他角色也会失去那里的这些宏。"
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"删除增强法术书的所有通用宏？账号内所有角色都会失去它们，它们也会从你的动作条上移除。"

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "打开/关闭增强法术书"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "出于安全考虑，战斗中无法打开按键设置列表。"
L["KEY_BINDINGS_LOCATION"] = "打开游戏菜单，依次进入 %s 和 %s，找到 Good to Go 分类。"

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] = "没有空余的宏栏位。请在 /m 中删除几个宏来腾出位置。"
L["ERROR_MACRO_WINDOW_OPEN"] = "请先关闭宏界面。"
L["ERROR_MACRO_COMBAT"] = "战斗中无法更改宏。请在战斗结束后重试。"
L["CHAT_MACROS_DELETED"] = "已删除 %d 个宏。"
L["CHAT_MACROS_DELETED_ONE"] = "已删除 1 个宏。"
L["CHAT_MACRO_TOO_LONG"] =
	'"%s"宏在开启选项后为 %d 字节，超过了宏能容纳的 %d 字节。关闭一个选项来缩短它。'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'"%s"宏有 %d 字节，超过了宏能容纳的 %d 字节，因此最后一行被截断。'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "货币补充"
L["CURRENCY_REPLENISH_OPEN"] = "打开货币补充"
L["CURRENCY_REPLENISH_CLOSE"] = "关闭货币补充"
L["CURRENCY_REPLENISH_OPTIONS"] = "选项"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "货币补充全部设置"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "银行"
L["CURRENCY_REPLENISH_NO_BANK"] = "无"
L["CURRENCY_REPLENISH_CHARACTER"] = "角色"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "当前金额"
L["CURRENCY_REPLENISH_KEEPS"] = "目标金额"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "%s前记录"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "银行角色负责寄出金币，因此不会被补充。"

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "其他金额"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "%s的目标金额（以金币计）\n\n留空即可关闭。"
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "跳过不足%s的补充"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"补充时跳过缺口不足%s的角色，不值得为此寄一封信。"

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "补充"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "将多余部分寄给银行"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "正在发送。"
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "请先选择银行。"
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "请先设置你的目标金额。"
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "不超过你的目标金额%s。"
L["CURRENCY_REPLENISH_REASON_FULL"] = "大家都已满。"
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "登录你的其他角色即可将其添加到这里。"
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "请先为某个角色设置目标金额。"
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "金币不足。"

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "已将%1$s寄给%2$s。"
L["CURRENCY_REPLENISH_REPLENISHED"] = "已为%d个角色补充%s。"
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "已为%d个角色补充%s。"
L["CURRENCY_REPLENISH_SHORT_BY"] = "%s缺%s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "金币用完了。%s。"
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "在%s处停止。邮件未能寄出。"
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "在%s处停止。邮箱已关闭。"
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "在%s处停止。金币不够支付邮资。"

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "货币补充"
L["SWITCH_CURRENCY_REPLENISH"] = "启用货币补充"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"在邮箱上添加一个硬币标签。你的角色会把超出保留部分的金币寄给银行角色，银行再把他们补回到该数额。关闭会移除该标签；银行和目标金额仍会保存。"
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"在邮箱的硬币标签中选择一个银行角色，并设置每个角色保留多少金币。其他角色会把超出目标金额的金币寄给银行，银行再把他们补回到目标金额。"
