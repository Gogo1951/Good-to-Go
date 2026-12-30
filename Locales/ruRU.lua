local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "ruRU")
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
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в меню Настройки > Модификации > Good to Go. Нравится этот аддон? Расскажите другу, добавьте его в избранное на CurseForge или поставьте ему звезду на GitHub. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Good to Go прокачаться"
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Good to Go!"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Бинты"
L["MACRO_EXPLOSIVES"] = "- Взрывчатка"
L["MACRO_FEED_PET"] = "- Корм. питомца"
L["MACRO_FISHING_LURE"] = "- Рыб. приманка"
L["MACRO_FOOD"] = "- Еда"
L["MACRO_HEALTH_POTION"] = "- Леч. зелье"
L["MACRO_HEALTHSTONE"] = "- Кам. здоровья"
L["MACRO_MANA_GEM"] = "- Мана-камень"
L["MACRO_MANA_POTION"] = "- Зелье маны"
L["MACRO_POISONS"] = "- Яды"
L["MACRO_SOULSTONE"] = "- Кам. души"
L["MACRO_WATER"] = "- Вода"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s и %s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s и %s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s или %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s или %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "И ещё %d."
--[[
    A name with a detail after it: a Spellbook note and its settings ("Target (Mouseover, Self)"), a pet and
    its owner, a spell and its rank in Rank Watch ("[Arcane Intellect] (Rank 3)"), a beast and its level or
    level range in Pet What's Next? ("Forest Spider (5-6)"), or the Readiness Report's main talent tree and
    its point spread ("Frost (0/11/40)").
]]
L["NAME_WITH_DETAIL_FORMAT"] = "%s (%s)"
-- The decimal mark in a number the code prints, such as the Readiness Report's 2.5-minute choice.
L["DECIMAL_SEPARATOR"] = ","
-- Removes another character from the add-on, on the Inventory Report page and in Currency Replenish's menu; the confirm's %s is the character's name.
L["REMOVE_CHARACTER"] = "Удалить персонажа"
L["REMOVE_CHARACTER_CONFIRM"] =
	"Удалить персонажа %s?\n\nЕго предметы, золото и выбранный им список пополнения будут удалены везде в Good to Go. При входе в игру этим персонажем он добавится снова."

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

L["DIET_BREAD"] = "Хлеб"
L["DIET_CHEESE"] = "Сыр"
L["DIET_FISH"] = "Рыба"
L["DIET_FRUIT"] = "Фрукты"
L["DIET_FUNGUS"] = "Грибы"
L["DIET_MEAT"] = "Мясо"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"Похоже, вы нашли ошибку! Предмет %s (%s) нельзя использовать в локации %s > %s (%s). Пожалуйста, сообщите об этом, чтобы мы могли её исправить. Спасибо! %s"
L["MESSAGE_NO_ITEM"] = "В ваших сумках нет ничего подходящего (%s)."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"Некоторые макросы Good to Go не удалось создать, потому что все ячейки макросов заняты. Освободите ячейку, удалив ненужные макросы, или отключите лишние макросы Good to Go в меню Настройки > Модификации > Good to Go > Макросы расходуемых предметов."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"Ваши макросы готовы. Введите %s, откройте вкладку %s и перетащите - Еда, - Вода и остальные на панели команд."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s теперь в списке игнорирования этого персонажа."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] =
	"%s больше не в списке игнорирования этого персонажа."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] =
	"Из списка игнорирования этого персонажа убран 1 предмет."
L["MESSAGE_IGNORE_CLEARED_MANY"] =
	"Из списка игнорирования этого персонажа убрано %d шт."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности интерфейс настроек нельзя открыть в бою."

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

L["READINESS_TITLE"] = "Отчёт о готовности"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "Исправлять нечего. Всё готово."
L["READINESS_AURAS_HIDDEN"] =
	"Здесь игра скрывает баффы от аддонов, поэтому отчёт не может их проверить."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Не хватает баффов:"
L["READINESS_EXPIRING"] = "Скоро истекает:"
L["READINESS_MISSING_ITEMS"] = "Не хватает предметов:"
L["READINESS_DAMAGED_GEAR"] = "Повреждённое снаряжение:"
L["READINESS_CHARACTER"] = "Персонаж:"
L["READINESS_QUESTIONABLE_GEAR"] = "Надето небоевое снаряжение:"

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
L["READINESS_FLASK"] = "Настой или 2 эликсира"
L["READINESS_PET_FORMAT"] = "%s (питомец)"
L["READINESS_SCROLLS"] = "Свитки"
L["READINESS_SOULSTONE"] = "Камень души не активен"
L["READINESS_HEALTHSTONE"] = "Камень здоровья"
L["READINESS_MANA_GEM"] = "Мана-камень"
L["READINESS_HEALING_POTION"] = "Лечебное зелье"
L["READINESS_MANA_POTION"] = "Зелье маны"
L["READINESS_BANDAGES"] = "Бинты"
L["READINESS_PVP_ON"] = "PvP включён"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d мин"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s меньше 1 мин"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 нераспределённое очко талантов"
L["READINESS_UNSPENT_TALENTS_MANY"] = "Нераспределённых очков талантов: %d"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] =
	"В данный момент у вас нет подходящей еды для питомца."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] =
	"В данный момент вы не знаете способности %s, %s, %s или %s."
L["TIP_NO_HAND_POISON"] = "Выбранный яд для этого оружия закончился."
L["FISHING_ALL_SET"] = "Всё готово к рыбалке."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "В данный момент вы не знаете способность %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] =
	"В сумках ничего не осталось (%s). ПКМ по %s, чтобы сотворить ещё."
L["TIP_EMPTY_CREATE"] =
	"В сумках ничего не осталось (%s). ПКМ по %s, чтобы создать новый."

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
L["MINIMAP_BEST_FOOD"] = "Текущая еда"
L["MINIMAP_NO_FOOD"] =
	"В сумках нет еды, которую может использовать макрос Еды."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "Список игнорирования"
L["MINIMAP_IGNORE_LIST_NOTE"] =
	"Щёлкните по предмету, чтобы убрать его из списка."
L["MENU_IGNORE"] = "Игнорировать"
L["MENU_CLEAR_IGNORE"] = "Очистить список игнорирования"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "Поздравляем, запасы полностью пополнены!"
L["MINIMAP_RESTOCKER_EMPTY"] =
	"Ваш список пуст. Откройте его, чтобы выбрать припасы или добавить предметы."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "Ничего не на исходе и не закончилось."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] =
	"Покупает предметы из вашего списка и складывает их в банк."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "Вывести отчёт о готовности"
L["MENU_OPTIONS"] = "Настройки GtG"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "Пауза"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	'На паузе, пока вы не вступите в группу, не войдёте в игру снова, не перезагрузите интерфейс или не нажмёте "Переключить".'
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "Скрыто"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] =
	'Для этого класса выключено. Отметьте его в разделе "Классы" в "Все настройки Дежурства по баффам".'
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] =
	'Здесь скрыто. Пункт "%s" не отмечен в разделе "Когда показывать" в "Все настройки Дежурства по баффам".'
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	'Здесь скрыто. Для пункта "%s" выбрано "В подземелье" в разделе "Когда показывать" в "Все настройки Дежурства по баффам".'

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	'Настройте "Когда предлагать" и "Обновлять, если осталось меньше" на странице "Баффы на себя" в "Все настройки Дежурства по баффам".'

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
L["NOTE_MACRO_FEED_PET"] = 'Макрос "Корм. питомца"'
L["NOTE_MACRO_FOOD_WATER"] = 'Макросы "Еда" и "Вода"'
L["NOTE_MACRO_MANA_GEM"] = 'Макрос "Мана-камень"'
L["NOTE_MACRO_HEALTHSTONE"] = 'Макрос "Кам. здоровья"'
L["NOTE_MACRO_BANDAGE"] = 'Макрос "Бинт"'
L["NOTE_MACRO_HEALTH_POTION"] = 'Макрос "Зелье здоровья"'
L["NOTE_MACRO_MANA_POTION"] = 'Макрос "Зелье маны"'
L["NOTE_MACRO_FOOD"] = 'Макрос "Еда"'
L["NOTE_MACRO_WATER"] = 'Макрос "Вода"'
L["NOTE_MACRO_SOULSTONE"] = 'Макрос "Кам. души"'
L["NOTE_MACRO_POISONS"] = 'Макрос "Яды"'
L["NOTE_MACRO_EXPLOSIVES"] = 'Макрос "Взрывчатка"'
L["NOTE_MACRO_FISHING_LURE"] = 'Макрос "Рыб. приманка"'

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Призвать, накормить или воскресить"
L["NOTE_PET_MEND_CLICK"] = "ПКМ или в бою"
L["NOTE_HOLD_SHIFT"] = "Удерживая Shift"
L["NOTE_PET_FORCE_REVIVE"] = "Принудительно воскресить"
L["NOTE_HOLD_CONTROL"] = "Удерживая Ctrl"
L["NOTE_PET_DISMISS"] = "Прогнать"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Сотворить"
L["NOTE_CREATE"] = "Создать"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Ещё раз ПКМ"
L["NOTE_CONJURE_LOWER_RANK"] = "Сотворить ранг ниже"
L["NOTE_CREATE_LOWER_RANK"] = "Создать ранг ниже"
L["NOTE_MAGE_TARGET_LEVEL"] =
	"Выберите целью игрока более низкого уровня, чтобы сотворить еду или воду для его уровня."
L["NOTE_WARLOCK_TARGET_LEVEL"] =
	"Выберите целью игрока более низкого уровня, чтобы создать Камень здоровья для его уровня."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "Нанести на левую руку"
L["NOTE_APPLY_MAIN_HAND"] = "Нанести на правую руку"
L["NOTE_OPEN_POISONS_WINDOW"] = "Открыть окно ядов"
L["NOTE_POISONS_REPLACED"] = "Автоматически заменяет старые яды."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Бинты"
L["LABEL_EXPLOSIVE"] = "Взрывчатка"
L["LABEL_FOOD"] = "Еда"
L["LABEL_HEALTH_POTION"] = "Лечебное зелье"
L["LABEL_HEALTHSTONE"] = "Камень здоровья"
L["LABEL_MANA_GEM"] = "Мана-камень"
L["LABEL_MANA_POTION"] = "Зелье маны"
L["LABEL_PET_FOOD"] = "Еда для питомца"
L["LABEL_POISON"] = "Яд"
L["LABEL_SOULSTONE"] = "Камень души"
L["LABEL_WATER"] = "Вода"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "Переключить"
L["MENU_OPEN"] = "Открыть"
L["MENU_CLOSE"] = "Закрыть"
L["MENU_CLICK_LEFT"] = "ЛКМ"
L["MENU_CLICK_RIGHT"] = "ПКМ"
L["MENU_CLICK_MIDDLE"] = "СКМ"

-- The words on the right of a block's title.
L["MENU_ON"] = "Вкл."
L["MENU_OFF"] = "Выкл."

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "Ещё %d"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Другие функции"
L["MENU_FEATURE_COUNT_ON"] = "Вкл.: %d"
L["MENU_FEATURE_COUNT_OFF"] = "Выкл.: %d"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] =
	"Макросы в один клик для каждого заклинания, всегда актуальные."
L["MENU_OPEN_SPELLBOOK"] = "Открыть улучшенную книгу заклинаний"
L["MENU_CLOSE_SPELLBOOK"] = "Закрыть улучшенную книгу заклинаний"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "В сумках нет корма для питомца."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "%s: макросы"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "Соло"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Когда вы не в группе или рейде."
L["GROUP_CONTEXT_PARTY"] = "Группа"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] =
	"Когда вы в группе, в том числе в подземелье через поиск группы."
L["GROUP_CONTEXT_RAID"] = "Рейд"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Когда вы в рейде. Рейд на поле боя считается полем боя."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Поле боя"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"Когда вы на поле боя или арене, в любой группе."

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
	'Выбирает, на каких уровнях ваш макрос Еды предлагает "%s". Выберите любой уровень, только до максимального уровня или только на максимальном уровне. Флажки ниже выбирают, в каких группах.'
L["OPTIONS_MODE_CAPTION"] = "Когда использовать"
L["OPTIONS_GROUPS_NONE"] =
	"Ничего не отмечено, поэтому это никогда не используется."
L["LEVEL_FILTER_ANY"] = "На любом уровне"
L["LEVEL_FILTER_LEVELING"] = "До максимального уровня"
L["LEVEL_FILTER_MAX_LEVEL"] = "На максимальном уровне"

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
L["INVENTORY_REPORT_TITLE"] = "Отчёт об инвентаре"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s на почте"
L["INVENTORY_REPORT_BAG"] = "%s в сумках"
L["INVENTORY_REPORT_BANK"] = "%s в банке"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Всего"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Самообновляемые макросы для лучшей еды, воды, зелий и камней здоровья, список пополнения, который сам покупает и убирает в банк реагенты и боеприпасы, недостающие баффы в один клик, оповещения о низких рангах заклинаний и макросы по наведению для каждого заклинания."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "Улучшенная книга заклинаний"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"Макросы при наведении, у курсора и на себя для каждого заклинания класса создаются в один клик на новой вкладке книги заклинаний, без синтаксиса макросов. Они обновляются, когда вы повышаете уровень, обучаетесь и меняете специализацию. ПКМ, чтобы добавить фокус, прерывание заклинания, автоатаку, атаку питомца или аксессуары."
L["SPELLBOOK_IS_OFF"] =
	"Улучшенная книга заклинаний выключена. Включите её в меню Настройки > Модификации > Good to Go > Улучшенная книга заклинаний."
L["SPELLBOOK_IN_COMBAT"] =
	"Улучшенная книга заклинаний откроется, когда закончится бой."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Включить приветственное сообщение"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] =
	"Выводит приветственное сообщение в чат при входе в игру."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "Включить кнопку на миникарте"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Показывает кнопку на миникарте."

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
L["OPTIONS_FEATURES_HEADER"] = "Функции"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"Показывает окно со всеми участниками группы, которым не хватает баффа, доступного вам. Нажмите на значок, чтобы применить его."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"Поддерживает запасы в сумках по списку пополнения, покупая у торговцев и перемещая предметы в банк и из банка, и напоминает, когда что-то заканчивается. При выключении всё это прекращается, включая окно списка пополнения. Ваши списки сохраняются."
L["SWITCH_SPELLBOOK"] = "Включить улучшенную книгу заклинаний"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	'Добавляет в книгу заклинаний вкладку, которая создаёт макросы при наведении, у курсора и на себя для ваших заклинаний и обновляет их, когда вы повышаете уровень и обучаетесь. При выключении вкладка скрывается, а обновления прекращаются. Макросы при этом не удаляются; для этого служат кнопки в разделе "Удаление макросов" на странице "Улучшенная книга заклинаний".'
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"Выключить улучшенную книгу заклинаний? Её вкладка исчезнет из книги заклинаний, а созданные ею макросы перестанут обновляться при повышении уровня и обучении. Сами макросы не удаляются. Они останутся на панелях команд в нынешнем виде."
L["SWITCH_MACROS"] = "Включить макросы расходуемых предметов"
L["SWITCH_MACROS_DESCRIPTION"] =
	'Следит, чтобы ваши макросы еды, воды, зелий и других расходуемых предметов указывали на лучший предмет в сумках, когда их содержимое меняется. При выключении обновления прекращаются, и каждый макрос остаётся в последнем состоянии. Макросы при этом не удаляются; чтобы удалить макрос, снимите его флажок в разделе "Какие макросы создавать" на странице "Макросы расходуемых предметов".'
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"Выключить макросы расходуемых предметов? Ваши макросы перестанут обновляться при изменении содержимого сумок, и кнопка может тянуться к уже израсходованному предмету. Сами макросы не удаляются. Они останутся на панелях команд в нынешнем виде."
L["SWITCH_INVENTORY_REPORT"] = "Включить отчёт об инвентаре"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"Добавляет в подсказку предмета, сколько таких предметов у вас в сумках, в банке, на почте и у других ваших персонажей в этом игровом мире. Выключите, если эти данные уже показывает другой аддон."
L["SWITCH_READINESS_REPORT"] = "Включить отчёт о готовности"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"Когда начинается проверка готовности и когда вы входите в подземелье или рейд, выводит видимый только вам список того, что ещё нужно исправить, например недостающий бафф, зелье или повреждённое снаряжение. Если вы готовы, ничего не пишет."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Включить Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Пример"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "Сбросить"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "Сбросить положение"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] =
	"Возвращает окно туда, где оно появляется изначально."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	'Функция "%s" выключена, поэтому эти настройки не используются. Её переключатель находится на странице "%s".'

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "Язык сообщений"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Задаёт язык, на котором Good to Go пишет другим игрокам шепотом. При выборе другого языка подставляется его текст по умолчанию, если вы не написали свой."
L["WHISPER_TEXT"] = "Текст шепота"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "Сбросить: %s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] =
	"Возвращает этому шепоту текст по умолчанию на языке отправки."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Добавляется к каждому шепоту, который отправляет Good to Go, чтобы другие игроки понимали, что его прислал аддон."
L["WHISPER_TOO_LONG"] =
	"Слишком длинно, поэтому вместо этого уйдёт текст по умолчанию."
L["WHISPER_TEST"] = "Отправить тест себе"
L["WHISPER_TEST_DESCRIPTION"] =
	"Отправляет пример вам шепотом, чтобы вы увидели его именно так, как увидят другие игроки."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает интерфейс настроек этого аддона."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Открывает ваш список пополнения."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать её как можно интереснее для всех. Мы никогда не попросим пожертвований. Больше всего нас радует знать, что наша работа хоть немного улучшает для вас игру. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам охватить больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Сообщите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите ему. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звёздочку под кнопкой Download. Избранное помогает большему числу игроков находить этот аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте звезду на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звёзды помогают проекту получить доступ к большему числу бесплатных инструментов для разработчиков."

L["OPTIONS_FEEDBACK"] = "Обратная связь и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для обратной связи и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щёлкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "Макросы расходуемых предметов"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go создаёт по одному макросу на каждый тип расходуемых предметов и обновляет его вслед за содержимым сумок, так что кнопка на панели всегда тянется к лучшему предмету, который у вас есть. Выберите ниже, какие макросы создавать; настройки каждого находятся на отдельной странице под этой."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "Панели команд"
L["OPTIONS_MACRO_NAMES"] = "Включить названия макросов на кнопках"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Показывает названия макросов на кнопках панелей команд. По умолчанию Good to Go скрывает эти названия."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Какие макросы создавать"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	'Выберите, какие макросы Good to Go будет создавать и поддерживать. Отключённый макрос также удаляется. Они находятся на вкладке "Общие макросы" окна макросов, и их можно сразу перетащить на панели команд.'
L["OPTIONS_MACROS_WINDOW"] = "Окно макросов"
L["OPTIONS_OPEN"] = "Открыть"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	'Открывает игровое окно макросов на вкладке "Общие макросы", где хранятся эти макросы.'
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] =
	"Создаёт и поддерживает этот макрос, а при снятии флажка удаляет его."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Еда и питьё"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"Ваши макросы Еды и Воды едят и пьют лучшее, что у вас есть. Эти параметры меняют, что считается лучшим и как вы едите и пьёте. Еда с эффектом и свитки, которые используются ради баффов, вынесены на отдельные страницы Дежурства по баффам. Если вы маг, ПКМ сотворяет ещё; выберите целью игрока более низкого уровня, чтобы сотворить еду или воду для его уровня."
L["OPTIONS_FOOD_ORDER_HEADER"] = "Какая еда идёт первой"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"Из двух видов еды или питья макросы используют тот, что восполняет больше. Эти параметры меняют этот порядок."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "Есть еду с эффектом, когда нет Сытости"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'Пока у вас нет эффекта "%s", макрос Еды ест еду с эффектом раньше всего остального, поэтому, восстанавливая здоровье едой, вы получаете и эффект. Если выключено, она откладывается для Дежурства по баффам, которое предложит её, если только у вас нет другой еды.'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "Есть еду с эффектом даже при Сытости"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'Пока у вас есть эффект "%s", ваши макросы Еды и Воды считают еду с эффектом обычной едой и едят то, что восполняет больше всего. Если выключено, она откладывается, пока эффект не пропадёт, кроме случаев, когда другой еды у вас нет.'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "Защита"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = "Включает %s в проверку недостающих баффов."

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "Сначала использовать сотворенные еду и воду"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'Ваши макросы Еды и Воды используют сотворенные еду и воду раньше всего остального, даже если в сумках есть что-то, что восполняет больше, ведь они ничего не стоят и исчезают вскоре после выхода из игры. Пока у вас нет эффекта "%s", макрос Еды сначала ест еду с эффектом, если включён параметр "Есть еду с эффектом, когда нет Сытости".'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Выбирает, на каких уровнях сотворённые еда и вода идут первыми. Выберите любой уровень, только до максимального уровня или только на максимальном уровне. Флажки ниже выбирают, в каких группах."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] =
	"Использовать еду и воду из списка пополнения в последнюю очередь"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Из двух видов еды или питья, восполняющих одинаковое количество, ваши макросы Еды и Воды используют тот, которого нет в вашем списке пополнения, сохраняя купленное по списку на потом."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "Зелья и мана-камни"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"Ваши макросы Лечебного зелья, Зелья маны и Мана-камня используют лучшее, что у вас есть, с двумя запасными на случай, если оно закончится. В долгом бою иконка может показывать не тот предмет, но клик всегда использует лучший из ваших сумок."
L["TAB_BANDAGES"] = "Бинты"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	'Ваш макрос Бинтов использует бинты, которые лечат больше всего, из тех, что позволяет ваш навык "Первая помощь".'
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] =
	"Чтобы исключить бинты из макроса, добавьте их в список игнорирования."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] =
	'Выбор для Быстрой регенерации троллей находится на странице "Еда и питьё".'
L["TAB_HEALTHSTONE"] = "Камень здоровья"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"Ваш макрос Камня здоровья использует ваш лучший камень здоровья, с запасными. У чернокнижника ПКМ создаёт камень, а СКМ создаёт Источник душ, если вы его знаете. Возьмите в цель игрока ниже уровнем, чтобы создать камень для его уровня."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "Лечебные зелья"
L["OPTIONS_POTIONS_USE_FOOD"] =
	"Использовать еду в макросе Лечебного зелья вне боя"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"Вне боя ваш макрос Лечебного зелья использует вашу лучшую еду. В бою он, как и раньше, использует ваши зелья. Еда для питомца и сотворение остаются в макросе Еды."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "Включать зелья с побочными эффектами"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Позволяет макросу Лечебного зелья использовать зелья с недостатком, например лечебные зелья, которые потом со временем наносят вам урон. Если выключено, макрос их пропускает."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "Зелья маны"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] =
	"Добавить руны и другие предметы для восполнения маны в макрос Мана-камня"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Учитывает наравне с мана-камнями такие предметы, как %s и %s, а также любые другие предметы для восполнения маны с общим с ними временем восстановления, так что макрос Мана-камня использует такой предмет, когда это лучший вариант или когда у вас закончились камни."
L["OPTIONS_POTIONS_USE_WATER"] = "Использовать воду в макросе Зелья маны вне боя"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"Вне боя ваш макрос Зелья маны использует вашу лучшую воду. В бою он, как и раньше, использует ваши зелья. Сотворение остаётся в макросе Воды."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Позволяет макросу Зелья маны использовать зелья с недостатком, например зелья со случайными побочными эффектами. Если выключено, макрос их пропускает."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] =
	"Объединить Камни здоровья в макрос Лечебного зелья"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Добавляет ваш лучший Камень здоровья в конец макроса Лечебного зелья, поэтому одно нажатие использует и зелье, и Камень здоровья."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "Обновлять баффы от еды, если осталось меньше"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'Считает истёкшими эффект "%s" и бафф от еды у вашего питомца, если до их окончания осталось меньше заданного порога, чтобы ваши макросы предложили новый ещё до начала боя.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Задаёт, за сколько времени до истечения баффа макросы предложат новый."
L["REAPPLY_THRESHOLD_ONE"] = "1 мин"
L["REAPPLY_THRESHOLD_MANY"] = "%d мин"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "Баффы от еды для питомцев"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] =
	"Поддерживайте Сытость питомца через макрос Еды."
L["OPTIONS_USE_PET_BUFFS"] = "Использовать баффы от еды для питомцев"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Добавляет еду для питомца в ваш макрос Еды, когда у питомца нет эффекта "%s", кроме как на аренах.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Включить типы еды для питомцев в проверку"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] =
	'Выберите, чем "Кормление питомца" кормит вашего питомца.'
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Не тратить материалы для ремесла"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	'"Кормление питомца" пропускает мясо и рыбу, нужные для кулинарии или ремёсел.'
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	'"Кормление питомца" пропускает мясо и рыбу, нужные для кулинарии или ремёсел, например %s и %s.'

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Взрывчатка"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"Один клик подрывает взрывчатку прямо у ваших ног, лучше всего, когда цель в ближнем бою. Другой клик бросает её как обычно."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Назначение кнопок"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Выбирает, какая кнопка мыши бросает взрывчатку, а какая подрывает её у ваших ног."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "ЛКМ @player"
L["EXPLOSIVES_MODE_TOSS"] = "ЛКМ Бросок"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "Рыболовная приманка"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"Каждое нажатие выполняет следующий недостающий шаг. Оно надевает снаряжение для рыбалки, ест еду для рыбалки, затем применяет лучшую приманку."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "Снаряжение"
L["OPTIONS_FISHING_HEADER_FOOD"] = "Еда"
L["OPTIONS_FISHING_HEADER_LURES"] = "Приманки"
L["OPTIONS_FISHING_EQUIP_POLE"] = "Экипировать удочку"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"Экипирует лучшую удочку из сумок, доступную по навыку рыбной ловли, если она лучше той, что в руке."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "Экипировать штаны"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"Надевает лучшие рыболовные штаны из сумок, которые вы можете носить, если они лучше надетых."
L["OPTIONS_FISHING_EQUIP_HAT"] = "Экипировать шляпу"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"Надевает лучшую рыболовную шляпу из сумок, которую вы можете носить, если она лучше надетой."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "Экипировать сапоги"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"Надевает лучшие рыболовные сапоги из сумок, которые вы можете носить, если они лучше надетых."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "Экипировать перчатки"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] =
	"Экипирует перчатки из сумок с чарами на рыбную ловлю."
L["OPTIONS_FISHING_USE_FOOD"] = "Есть еду для рыбалки, если нет её эффекта"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"Съедает лучшую рыболовную еду из сумок, если у вас нет её бонуса Сытости к рыбной ловле."
L["OPTIONS_FISHING_USE_LURE"] = "Использовать лучшую приманку"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"Применяет к удочке лучшую приманку, доступную по навыку рыбной ловли, если на ней нет приманки."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "Макросы классов"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	'Параметры макросов, которые используют только некоторые классы. Кормление питомца, Камень души и Яды включаются в разделе "Макросы расходуемых предметов". Раздел каждого класса показывается на каждом персонаже.'

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Настройки класса: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Расовые настройки: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Требуется аддон DruidMacroHelper. Если включено, ваши макросы Лечебного зелья, Зелья маны и Камня здоровья выводят вас из облика, используют предмет и возвращают в Облик медведя или Облик кошки, смотря что вы выберете рядом с флажком."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Использовать DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Ваши макросы лечебного зелья, зелья маны и камня здоровья выводят вас из облика, используют предмет и возвращают облик. Нужен DruidMacroHelper."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Выбирает облик, в который вас возвращают макросы смены облика после использования предмета."
L["DRUID_FORM_BEAR"] = "Вернуться в облик медведя"
L["DRUID_FORM_CAT"] = "Вернуться в облик кошки"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Держит макрос Ядов заряженным лучшим доступным рангом каждого типа яда. ЛКМ наносит яд на левую руку, ПКМ на правую, а нанесённые яды заменяются автоматически."
L["OPTIONS_POISON_MAIN_HAND"] = "Тип яда для правой руки"
L["OPTIONS_POISON_OFF_HAND"] = "Тип яда для левой руки"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Выбирает яд, который ваш макрос Ядов наносит на правую руку по ПКМ."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Выбирает яд, который ваш макрос Ядов наносит на левую руку по ЛКМ."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] =
	"Входите в незаметность, садясь есть, чтобы отдыхать невидимым."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Включить незаметность при еде"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] =
	'Вы применяете способность "%s", когда садитесь поесть.'

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Включить незаметность при питье"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] =
	'Вы применяете способность "%s", когда садитесь попить.'
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Выберите что-то одно. Есть и пить можно одновременно, но еда или питьё после ухода в незаметность прервёт её."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	'Возьмите в цель убитого гуманоида или нежить, и ваш макрос применит способность "%s", пока она готова, экономя еду и питьё. Если это невозможно (труп вне досягаемости или способность восстанавливается), он, как обычно, использует еду или питьё.'
L["OPTIONS_CANNIBALIZE_EATING"] = 'Использовать "%s" вместо еды'
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	'Пока в цели труп, на котором срабатывает способность "%s", и она готова, макрос Еды применяет её вместо еды. Иначе он, как обычно, использует еду.'
L["OPTIONS_CANNIBALIZE_DRINKING"] = 'Использовать "%s" вместо питья'
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	'Пока в цели труп, на котором срабатывает способность "%s", и она готова, макрос Воды применяет её вместо питья. Иначе он, как обычно, использует воду. Напитки с эффектом по-прежнему идут первыми.'

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	'Способность "%s" лечит даже в бою, где есть нельзя. Макрос Еды может применять её в бою, а макрос Бинтов вне боя, экономя бинты.'
L["OPTIONS_RAPID_REGENERATION_EATING"] = 'Использовать "%s" вместо еды в бою'
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	'В бою, где есть нельзя, макрос Еды применяет способность "%s" вместо еды. Вне боя он, как обычно, использует еду.'
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = 'Использовать "%s" вместо бинтов вне боя'
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	'Вне боя, пока способность "%s" готова, макрос Бинтов применяет её вместо бинтов, экономя их. Пока она восстанавливается, или в бою, макрос, как обычно, использует бинты.'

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
L["TAB_IGNORE_LIST"] = "Список игнорирования"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	'Игнорируемые предметы никогда не выбираются ни одним макросом. Еда, вода, зелья, что угодно. Список "Общий" действует для всех персонажей; список персонажа действует только для него. ПКМ по кнопке на миникарте, чтобы игнорировать вашу текущую лучшую еду.'
L["OPTIONS_IGNORE_GLOBAL"] = "Общий"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	'Переносит этот предмет в список "Общий", чтобы он игнорировался на всех персонажах.'
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Добавить из сумок"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Выберите любой предмет из тех, что вы несёте. Сумки закрываются при открытии интерфейса настроек, поэтому это заменяет перетаскивание предмета сюда."
L["OPTIONS_IGNORE_ADD_ID"] = "Добавить по ID предмета"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Введите ID предмета или сделайте Shift + ЛКМ по ссылке на предмет в чате, пока это поле активно."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"Введите ID предмета или сделайте Shift + ЛКМ по ссылке на предмет в чате."
L["OPTIONS_IGNORE_REMOVE"] = "Убрать"
L["OPTIONS_IGNORE_EMPTY"] = "Список пуст."
L["OPTIONS_IGNORE_CLEAR"] = "Очистить список"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Убирает все предметы из этого списка. Персонаж с пустым списком исчезает из списка слева, если только это не тот, за которого вы играете."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] =
	"Убрать все предметы из этого списка? Это действие нельзя отменить."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Загрузка ID: %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Поддерживает запасы в ваших сумках по списку пополнения, автоматически покупая у торговцев и перемещая предметы в банк и из банка. Введите %s, чтобы открыть список."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Открывать в банке"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] =
	"Открывает ваш список пополнения при посещении банка."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Открывать у торговца"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] =
	"Открывает ваш список пополнения при посещении торговца."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Напоминания"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] =
	"Выберите, когда вам сообщать, что запасы по списку пополнения на исходе."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "На исходе, если меньше"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Предмет считается на исходе, когда у вас меньше этой доли от количества в списке пополнения, и закончившимся, когда его нет совсем. Выше порога он не упоминается."
L["OPTIONS_RESTOCKER_REMIND"] = "Включить напоминания о пополнении в городе"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Выводит напоминание в чат, когда что-то из списка пополнения на исходе или закончилось и вы добираетесь до города или поселения либо уже находитесь там при входе в игру."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] =
	"Включить напоминания о пополнении у торговца"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Сообщает, что всё ещё на исходе или закончилось, когда вы закрываете окно торговца."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Включить напоминания о пополнении в банке"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Сообщает, что всё ещё на исходе или закончилось, когда вы закрываете банк."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "Запас золота"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] =
	"Отложите золото, которое никогда не будет тратиться на покупки у торговцев."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Включить запас золота"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] =
	"Пополнение никогда не тратит золото, отложенное здесь."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] =
	"Задаёт, сколько золота пополнение всегда оставляет вам."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "Замена еды"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"Если торговец не продаёт еду из вашего списка пополнения, предлагает другую, которая у него есть и восстанавливает столько же здоровья."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "Предлагать замену"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "Когда осталось меньше %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "Когда осталось меньше %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"Спрашивает, только пока у вас меньше этого количества недостающей еды."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "Всегда покупать замену"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] =
	"Покупает замену еды, не спрашивая."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"Спрашивает, купить ли другую еду, которая восстанавливает столько же здоровья, когда торговец не продаёт ту, что в вашем списке пополнения."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] =
	"Этот торговец не продаёт %s.\n\nКупить %s вместо этого?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "Купить"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "Не сейчас"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] =
	"Также в меню Настройки > Модификации > Good to Go > Restocker."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "Проверка боеприпасов"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] =
	"У вас экипировано оружие %s.\n\nЗаменить стрелы на пули?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] =
	"У вас экипировано оружие %s.\n\nЗаменить пули на стрелы?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "Заменить"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "Оставить стрелы"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "Оставить пули"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] =
	"При замене здесь будут куплены боеприпасы %s."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"Этот торговец их не продаёт. При замене они будут куплены у следующего, кто их продаёт."
L["RESTOCKER_AMMO_CHECK_BANK"] =
	"При замене боеприпасы %s отправятся в банк, а из него будут взяты %s, если они там есть."
L["RESTOCKER_AMMO_CHECK_LATER"] =
	"При замене боеприпасы %s отправятся в банк при следующем его посещении."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Выбирает, состоит ли напоминание из одной строки или добавляет по строке на каждый предмет, который на исходе или закончился."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "Насколько подробно"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Кратко"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Подробно"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Проигрывать звук"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Проигрывает сигнал вместе с напоминанием на случай, если в чате оживлённо."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"Проиграйте этот звук сейчас, включён звук или нет."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Окно списка пополнения"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] =
	"Выберите, когда ваш список пополнения будет открываться сам."
L["RESTOCKER_RESET_LIST_POSITION"] = "Положение списка пополнения"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "Положение окна припасов"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Показывает в подсказке предмета, сколько таких предметов есть у всех ваших персонажей в этом игровом мире. Войдите в игру персонажем, чтобы добавить его сумки. Откройте один раз его банк и почтовый ящик, чтобы добавить и их."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Сохранённые персонажи"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Отчёт о готовности"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Когда начинается проверка готовности и когда вы входите в подземелье или рейд, выводит видимый только вам список того, что ещё нужно исправить, а если вы готовы, не пишет ничего."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "Сбросить настройки отчёта о готовности"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Возвращает все флажки и оба порога на этой странице к значениям по умолчанию."
L["OPTIONS_READINESS_RESET_CONFIRM"] =
	"Сбросить все настройки отчёта о готовности к значениям по умолчанию?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Не хватает баффов"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Не хватает предметов"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Персонаж"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] =
	"Баффы, которые должны быть на вас до начала боя."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] =
	"Расходуемые предметы, которые стоит иметь при себе, и снаряжение, которое стоит починить."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] =
	"Настройки персонажа, о которых легко забыть."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Сообщает об отсутствии настоя. Настой либо один боевой и один охранный эликсир засчитываются."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = 'Сообщает об отсутствии эффекта "%s".'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'Сообщает об отсутствии у питомца эффекта "%s". Требуется включённый параметр "Использовать баффы от еды для питомцев" на странице "Макросы классов" и призванный питомец.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	'Сообщает об отсутствующих баффах от свитков для типов свитков, отмеченных на странице "Свитки" Дежурства по баффам.'
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Сообщает, когда ни на ком из вашей группы нет активного Камня души; камень в сумке не считается. Сообщается только чернокнижнику, который может его создать."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Сообщает, если на оружии в правой руке нет временного улучшения. Засчитывается любое улучшение; если в вашей группе есть шаман, эта проверка не срабатывает."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Сообщает, если на оружии в левой руке нет временного улучшения. Засчитывается любое улучшение. Подойдут камень, масло, яд или шаманский бафф оружия."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"Сообщает, если на оружии в правой руке не хватает временного улучшения. От разбойников и шаманов требуется два, яд или чары оружия вместе с маслом или камнем; от остальных достаточно одного любого."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"Сообщает, если на оружии в левой руке не хватает временного улучшения. От разбойников требуется два, яд вместе с маслом или камнем; от остальных достаточно одного любого."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "Скоро истекает"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	'Называет все баффы на вас, которые скоро истекут, а не только те, что применяет Good to Go. Не зависит от параметра "Обновлять баффы от еды, если осталось меньше" на странице "Еда и питьё".'
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s мин"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 мин"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Задаёт, за сколько времени до истечения баффа отчёт назовёт его."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Сообщает, когда у вас нет Камня здоровья. Сообщается, только когда в группе есть чернокнижник, у которого можно попросить камень, или когда вы сами чернокнижник."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Сообщает, когда у вас нет мана-камня. Сообщается только магу, который может его сотворить."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Сообщает, когда у вас нет лечебного зелья, ведь посреди боя вам его никто не передаст."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Сообщает, когда у вас нет зелья маны. Сообщается, только если вы играете за класс, использующий ману."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	'Сообщает, когда у вас нет бинтов, которые позволяет использовать ваш навык "%s".'
L["OPTIONS_READINESS_DURABILITY"] = "Повреждённое снаряжение"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Приводит ссылки на все надетые предметы с прочностью ниже этого значения, считая по каждому предмету отдельно, так что даже одно сломанное оружие будет видно."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Задаёт, насколько низко должна упасть прочность предмета, чтобы отчёт привёл ссылку на него."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Текущая специализация"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"Выводит распределение талантов и очки, которые вы ещё не потратили."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] =
	"Предупреждает, когда у вас включён режим PvP."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Надето небоевое снаряжение"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Приводит ссылки на надетые предметы, которым не место в бою, например снаряжение для верховой езды или рыбалки."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "Дозор рангов"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"Следит, не применяет ли кто-то в вашей группе заклинание более низкого ранга, чем мог бы, и подсказывает ему, что у учителя его ждёт ранг повыше. О ранге, который игра понижает сама, например при баффе на игрока низкого уровня, никогда не сообщается."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s делает то же, что и дозор рангов, поэтому Good to Go его отключил. Перезагрузите интерфейс, чтобы переключиться; до тех пор шепчет только %s."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "Уровень %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'Игрок %s шепнул "Opt Out", и теперь дозор рангов его игнорирует. Чтобы отменить это, откройте Настройки > Модификации > Good to Go > Дозор рангов > Игнорируемые игроки.'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"Вы применили %s, а %s можно получить с %d-го уровня. Загляните к учителю или обновите панели команд."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] =
	"Ваш питомец %s применил %s, а %s можно получить с %d-го уровня питомца."
L["RANK_WATCH_PRINT_SELF_DEMON"] =
	"Ваш %s применил %s, а %s можно получить с %d-го уровня."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] =
	"Игрок %s применил %s, хотя может получить %s с %d-го уровня."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] =
	"Питомец игрока %s (%s) применил %s, хотя может получить %s с %d-го уровня питомца."
L["RANK_WATCH_PRINT_OTHER_DEMON"] =
	"Демон игрока %s (%s) применил %s, хотя может получить %s с %d-го уровня."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "Шепнёт ему %s."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "Включить дозор рангов"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"Сообщает вам и пишет шепотом участникам группы, когда кто-то применяет заклинание более низкого ранга, чем мог бы, чтобы он знал, что пора к учителю."

L["RANK_WATCH_MESSAGES_HEADER"] = "Оповещения"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] =
	"Как дозор рангов сообщает игроку, что тот применил низкий ранг."
L["RANK_WATCH_WHISPER"] = "Шептать участникам группы"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"Пишет шепотом участнику группы, который применил низкий ранг. Если дозор рангов или Rank Sentinel есть у нескольких игроков в группе, шепчет только один из них."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"Задаёт, что Good to Go шепчет участнику группы, применившему низкий ранг. {spell} заменяется заклинанием и рангом, которые он применил, а {level} уровнем, с которого есть ранг выше. Оставьте пустым, чтобы не отправлять шепот."
L["RANK_WATCH_TIP_TOKENS"] = "Метки: %s заклинание и ранг, %s уровень ранга выше"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "Шепот о питомце"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"Задаёт, что Good to Go шепчет охотнику, чей питомец применил низкий ранг. {pet} заменяется именем питомца, {spell} заклинанием и рангом, а {level} уровнем питомца, с которого есть ранг выше. Оставьте пустым, чтобы не отправлять шепот."
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"Метки: %s имя питомца, %s заклинание и ранг, %s уровень питомца для ранга выше"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "Шепот о демоне"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"Задаёт, что Good to Go шепчет чернокнижнику, чей демон применил низкий ранг. {pet} заменяется видом демона, например бес, {spell} заклинанием и рангом, а {level} уровнем, с которого есть ранг выше. Оставьте пустым, чтобы не отправлять шепот."
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"Метки: %s вид демона, %s заклинание и ранг, %s уровень ранга выше"
L["RANK_WATCH_PRINT"] = "Выводить низкие ранги группы"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"Выводит в ваш чат низкий ранг участника группы. Ваши собственные низкие ранги выводятся всегда."
L["RANK_WATCH_GRACE_HEADER"] = "Отсрочка"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"О новом ранге не сообщается, пока заклинатель не перерастёт уровень его изучения на столько уровней, чтобы никто не слышал о ранге, до которого только что дорос и который ещё не успел изучить."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "Отсрочка на максимальном уровне"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"Для персонажа на максимальном уровне не трогает ранги, изучаемые в пределах стольких уровней от максимума. При 0 сообщается о каждом доступном ему ранге."
L["RANK_WATCH_GRACE_LEVELING"] = "Отсрочка при прокачке"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"Для персонажа, который ещё качается, не трогает ранги, изучаемые в пределах стольких уровней от его собственного, давая ему время добраться до учителя."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 уровень"
L["RANK_WATCH_GRACE_LEVELS"] = "Уровней: %d"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "Предложение отказа"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'Задаёт, что Good to Go шепчет игроку сразу после второй подсказки о ранге за сеанс. Попросите его ответить "Opt Out". Оставьте пустым, чтобы не отправлять предложение.'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "Ответ на отказ"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'Задаёт, что Good to Go шепчет в ответ участнику группы, который шепнул "Opt Out". Оставьте пустым, чтобы не отправлять ответ.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'Шепнув кому-то во второй раз за сеанс, дозор рангов следом объясняет, как отказаться от подсказок. Если игрок шепнёт вам "Opt Out", находясь в вашей группе, он попадёт в раздел "Игнорируемые игроки", вы ответите ему подтверждением, и он больше никогда не услышит от вас о рангах. Чтобы самому оставить кого-то в покое, возьмите его в цель и введите %s.'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "Кто сейчас шепчет за вашу группу? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "Вы."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s, поэтому вы видите только сообщение в чате."
L["RANK_WATCH_WHISPERER_NONE"] = 'Никто. "Шептать участникам группы" выключено.'

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] =
	"Оповещения о способностях при повышении уровня"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"При повышении уровня в чате появляется список новых способностей, которые можно изучить у учителя или в классовом задании, каждая в виде ссылки, на которую можно навести курсор."
L["SWITCH_ABILITY_ALERTS"] =
	"Включить оповещения о способностях при повышении уровня"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"При повышении уровня выводит в чат новые способности, которые можно изучить у учителя или в классовом задании."
L["RANK_WATCH_LEVEL_UP_PAST"] = "Включать пропущенные способности"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] =
	"Добавляет строку со способностями прошлых уровней, которые вы ещё не изучили."
L["RANK_WATCH_LEVEL_UP_PET"] = "Включать способности питомца"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"Добавляет способности наставника питомцев для охотников или гримуары наставника демонов для чернокнижников, которые открываются на новом уровне."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "Включать пропущенные способности питомца"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"Добавляет строку со способностями наставника питомцев прошлых уровней, которые вы ещё не изучили. Только для охотников. Чернокнижники эту строку не получают, потому что игра не сообщает, какие гримуары изучил демон, пока он не призван."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "Игнорируемые игроки"
L["RANK_WATCH_IGNORED_DESCRIPTION"] =
	"Дозор рангов никогда не сообщает об этих игроках."
L["RANK_WATCH_IGNORED_NONE"] = "Пока никого."
L["RANK_WATCH_IGNORED_REMOVE"] = "Не игнорировать"
L["RANK_WATCH_IGNORE_TARGET"] = "Игнорировать цель"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] =
	"Добавляет в список игрока, которого вы взяли в цель."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "Ваша цель"
L["RANK_WATCH_IGNORE_ADDED"] = "Дозор рангов теперь игнорирует игрока %s."
L["RANK_WATCH_IGNORE_REMOVED"] = "Дозор рангов снова сообщает об игроке %s."
L["RANK_WATCH_IGNORE_NOT_FOUND"] =
	"Не удаётся найти игрока %s. Вступите с ним в группу или возьмите его в цель, затем попробуйте снова."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "Возьмите игрока в цель или введите %s."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore Имя"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"Дозор рангов перестаёт сообщать об этом игроке. Без имени игнорирует вашу цель."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"Ранги, о которых сообщает дозор рангов, по классам. Снимите флажок с ранга, который вы понижаете намеренно, и дозор рангов оставит его в покое. Показаны все способности. Те, за которыми дозор рангов по умолчанию не следит, например исцеления, таланты и Ожог 1-го ранга, изначально без флажка. Высший ранг способности затенён, ведь выше него ничего нет."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (с %d-го уровня)"
L["RANK_WATCH_RANK_DESCRIPTION"] =
	"Сообщает об этом ранге, когда доступен более высокий."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] =
	"Высший ранг. Выше него ничего нет, поэтому о нём никогда не сообщается."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "%s: питомцы"
L["RANK_WATCH_TRACK_ALL"] = "Отметить все"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] =
	"Сообщает о каждом ранге ниже высшего на этой странице."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] =
	'Сообщать о каждом ранге ниже высшего на странице "%s"?'
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] =
	'Больше не сообщать ни о каких рангах на странице "%s"?'
L["RANK_WATCH_TRACK_NONE"] = "Снять все"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] =
	"Перестаёт сообщать обо всех рангах на этой странице."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Список с именем "%s" уже существует.'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "Нет предмета с ID %d."
L["RESTOCKER_DISABLED"] =
	"Restocker выключен. Включите его в меню Настройки > Модификации > Good to Go > Restocker."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = 'Нет списка пополнения с названием "%s".'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Пополнение завершено. Удерживайте Shift при открытии торговца или банка, чтобы пропустить пополнение. Введите %s, чтобы изменить список пополнения."
L["RESTOCKER_COMPLETE_SHORT"] = "Пополнение завершено."
L["RESTOCKER_STOPPED_BOTH_FULL"] =
	"Пополнение остановлено. Ваши сумки и банк переполнены."
L["RESTOCKER_STOPPED_BANK_FULL"] =
	"Пополнение остановлено. Ваш банк переполнен; освободите ячейку и откройте его снова."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Пополнение остановлено. Ваши сумки переполнены; освободите ячейку и откройте банк снова."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Пополнение остановлено. Продвижения нет."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] =
	"Пополнение остановлено. Не удалось переместить %s."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (лишнее)"
L["RESTOCKER_STOPPED_ERROR"] = "Пополнение остановлено из-за ошибки. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"У этого торговца есть не все ингредиенты, необходимые для ваших ядов. Ни один из них не будет куплен."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] =
	"Не забудьте пополнить запасы, пока вы в городе! %s"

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
L["RESTOCKER_SHORT_BUY"] = "Не хватает %d шт., купить нужно %d шт."
L["RESTOCKER_SHORT_ONE_BUY"] = "Не хватает 1 предмета, купить нужно 1."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = 'Не хватает %d шт. "Купить" для них выключено.'
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] =
	'Не хватает 1 предмета. "Купить" для него выключено.'
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Недостающие предметы"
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
L["RESTOCKER_LOW_ONE"] = "На исходе 1 предмет."
L["RESTOCKER_LOW_MANY"] = "На исходе %d шт."
L["RESTOCKER_OUT_ONE"] = "Закончился 1 предмет."
L["RESTOCKER_OUT_MANY"] = "Закончилось %d шт."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "Закончился 1 предмет, ещё %d шт. на исходе."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "Закончилось %d шт., ещё %d шт. на исходе."
L["RESTOCKER_STILL_LOW_ONE"] = "Всё ещё на исходе 1 предмет."
L["RESTOCKER_STILL_LOW_MANY"] = "Всё ещё на исходе %d шт."
L["RESTOCKER_STILL_OUT_ONE"] = "Всё ещё нет 1 предмета."
L["RESTOCKER_STILL_OUT_MANY"] = "Всё ещё нет %d шт."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "Всё ещё нет 1 предмета, ещё %d шт. на исходе."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "Всё ещё нет %d шт., ещё %d шт. на исходе."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Ваш список пополнения улучшен."
L["RESTOCKER_UPGRADED_ITEM"] = "Вместо %s x%d теперь %s x%d."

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
L["RESTOCKER_RESTOCKED_ONE"] = "1 заказ на пополнение выполнен."
L["RESTOCKER_RESTOCKED_MANY"] = "Выполнены заказы на пополнение (%d)."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 заказ на пополнение выполнен частично."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] =
	"Частично выполнены заказы на пополнение (%d)."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "Куплено %s на сумму %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] =
	"Сумки заполнились раньше, чем удалось всё купить."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] =
	"Недостаточно золота, чтобы завершить пополнение."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"У вас меньше %s, то есть меньше отложенного запаса золота, поэтому ничего не куплено. Изменить его можно в меню Настройки > Модификации > Good to Go > Restocker."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "Команды списка пополнения"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[имя]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Добавляет список с этим именем."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Удаляет список с этим именем."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] =
	'Неизвестная команда Restocker "%s". Введите %s, чтобы увидеть список.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Даёт текущему списку указанное имя."
L["RESTOCKER_HELP_PROFILE_COPY"] =
	"Заменяет текущий список копией списка с этим именем, предварительно спросив."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"Заменить всё содержимое списка %s копией списка %s? Это действие нельзя отменить."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "Список %s выбран также у %s."
L["RESTOCKER_REPLACE"] = "Заменить"
L["RESTOCKER_HELP_PROFILE_USE"] =
	"Переключает этого персонажа на список с этим именем."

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
L["STARTER_POPUP_TITLE"] = "Припасы"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "Готово"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] =
	"Для вашего класса и уровня пока нечего добавить."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"Мы добавили в ваш список пополнения несколько основных припасов для вашего класса. Снимите отметку с ненужных."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"Ваш список пополнения пуст, так что давайте добавим несколько предметов для начала."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] =
	"Выберите припасы, которые хотите держать в запасе."
L["STARTER_POPUP_INTRO_HOW"] =
	"Всё, что вы отметите, будет автоматически пополняться при открытии окна торговца или банка. Большинство припасов сами улучшаются по мере роста уровня, так что у вас всегда будет лучшее из доступного."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"Вы всегда можете изменить этот список или добавить предметы позже, введя %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Еда и вода"
L["STARTER_POPUP_FOOD_HEADER"] = "Еда"
L["STARTER_POPUP_AMMO_HEADER"] = "Боеприпасы"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Пули"
L["STARTER_POPUP_ARROWS"] = "Стрелы"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Реагенты и инструменты"
L["STARTER_POPUP_POISONS_HEADER"] = "Яды"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"Если вы %s, добавьте готовый яд в список, и Good to Go будет автоматически покупать ингредиенты у любого торговца, который продаёт их все."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Добавляет предмет %s в список пополнения, держит в сумках %d шт. и улучшает их по мере роста уровня."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] =
	"Добавляет предмет %s в список пополнения и держит в сумках %d шт."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 стопка"
L["STARTER_POPUP_STACK_MANY"] = "Стопок: %d"
L["STARTER_POPUP_STACKS_DESCRIPTION"] =
	"Сколько стопок держать в запасе, по %d в каждой."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Сколько держать в запасе, каждый предмет в отдельной ячейке сумки, так как они не складываются в стопки."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Список пополнения"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Фильтр предметов..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Очистить"
L["RESTOCKER_ADD_BUTTON"] = "Добавить"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Выбрать припасы"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Выберите из припасов для вашего класса и уровня. Среди них еда, вода, боеприпасы, яды и реагенты. Отмеченный предмет добавляется в этот список, а при снятии отметки убирается из него."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Добавить предмет"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Перетащите предмет из сумок сюда или в любое место этого окна либо введите ID предмета и нажмите Enter."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Перетащите или введите ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Лучше введите ID предмета."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Уже в этом списке."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Добавить предмет из сумок"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Все предметы из ваших сумок, которых ещё нет в этом списке, готовые к добавлению."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "Всё из ваших сумок уже есть в этом списке."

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
L["RESTOCKER_PROFILE_LABEL"] = "Список"
L["RESTOCKER_PROFILE_TOOLTIP"] =
	"Переключает этого персонажа на другой список пополнения."
L["RESTOCKER_USED_BY"] = "Используют: %s"
L["RESTOCKER_MANAGE"] = "Управлять списками"
L["RESTOCKER_MANAGE_TOOLTIP"] =
	"Создайте новый список либо скопируйте, переименуйте или удалите этот."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "Новый список"
L["RESTOCKER_MANAGE_COPY"] = "Копировать этот список в новый"
L["RESTOCKER_RENAME_PROFILE"] = "Переименовать этот список"
L["RESTOCKER_MANAGE_DELETE"] = "Удалить этот список"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Используют: %d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s (копия)"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Переименовать"
L["RESTOCKER_RENAME_TOOLTIP"] =
	"Переименовывает этот список для всех персонажей, которые его используют."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Вы уверены, что хотите удалить этот список?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] =
	"%s тоже использует этот список и при входе в игру получит пустой список с тем же именем."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s тоже используют этот список, и каждый при входе в игру получит пустой список с тем же именем."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Вы переключитесь на список %s."
L["RESTOCKER_DELETE_LIST_LAST"] =
	"Это единственный оставшийся список, поэтому вы начнёте с нового пустого списка."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Это нельзя отменить."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Улучшать по мере роста уровня"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Позволяет Good to Go заменять еду, воду, боеприпасы, яды, зелья, свитки и классовые реагенты на более качественные по мере роста уровня."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "Улучшение"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Предмет"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Взять"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Сложить"
L["RESTOCKER_COLUMN_REPUTATION"] = "Реп."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Норма"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "Задать для всех показанных предметов"
L["RESTOCKER_BULK_ON"] = "Включить"
L["RESTOCKER_BULK_OFF"] = "Отключить"
L["RESTOCKER_BULK_SHOWN"] = "Показано: %d"

L["RESTOCKER_GROUP_OTHER"] = "Прочее"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Новые"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Все предметы"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "В этом списке пока ничего нет"
L["RESTOCKER_EMPTY_BODY"] =
	"Выберите припасы, такие как еда, вода или классовые реагенты, либо добавьте что угодно из сумок через меню выше. Предметы из этого списка автоматически пополняются или складываются в банк, так что в ваших сумках всегда порядок."
L["RESTOCKER_EMPTY_DROP_HINT"] =
	"Предмет также можно добавить, перетащив его в любое место этого окна."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] =
	'Уже есть список на другом персонаже? Выберите его ниже, в поле "Список".'
L["RESTOCKER_NO_MATCH_FILTER"] = "Ничто в этом списке не подходит под ваш фильтр."
L["RESTOCKER_NO_MATCH_GROUP"] = "В этой категории ничего не осталось."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "Предмет %s убран."
L["RESTOCKER_UNDO"] = "Отменить"
L["RESTOCKER_UNDO_TOOLTIP"] = "Вернуть этот предмет в список"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Убрать этот предмет из списка пополнения"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] =
	"Это можно отменить в строке предмета, пока список не изменится."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Норма в сумках"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	'Сколько держать в сумках. Число становится жёлтым, пока в сумках меньше нормы, а норма 0 при включённом "Сложить" отправляет в банк всё.'
L["RESTOCKER_BUY_LABEL"] = "Купить"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Покупать у торговца"
L["RESTOCKER_BUY_TOOLTIP_BODY"] =
	"Покупает нужное количество у торговца, когда открыто окно торговца."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Сверх"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Покупать сверх нормы"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Выкупает у торговца весь ограниченный запас этого предмета, который он понемногу пополняет, даже сверх вашей нормы."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Складывать в банк"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	'Складывает лишние предметы в банк, когда он открыт, или все, если в столбце "Норма" указан 0.'
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Брать из банка"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] =
	"Берёт нужные предметы из банка, когда он открыт."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] =
	"Берёт нужные предметы из вашего банка или банка гильдии, когда открыт любой из них."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "Из банка гильдии взято %s."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "Скидка %d%%"
L["RESTOCKER_REPUTATION_ANY"] = "Любая"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Требуемая репутация у торговца"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Задаёт уровень репутации, начиная с которого Good to Go покупает у торговца. Каждый уровень также снижает цену, %s на 5%%, %s на 10%%, %s на 15%% и %s на 20%%. Прочерк означает покупку у любого торговца."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	'Для этого предмета отключено "Купить", поэтому покупать сверх нормы нечего.'
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	'Для этого предмета отключено "Купить", поэтому репутация не учитывается.'
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] =
	"Для этого предмета нет более качественной замены."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] =
	"Еда с эффектом никогда не улучшается автоматически, поэтому выбранный вами эффект остаётся прежним."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go отключил заменяемый им аддон %s. Перезагрузить интерфейс сейчас, чтобы старая версия перестала работать?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "Перезагрузить"
L["POPUP_REPLACED_LATER"] = "Позже"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] =
	"{old} теперь входит в {new}. Все ваши настройки перенесены, а {old} отключён."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} теперь входит в {new}, поэтому он снова отключён."
L["HANDOVER_RELOAD"] = "Перезагрузить интерфейс сейчас, чтобы завершить?"
L["HANDOVER_RELOAD_NOW"] = "Перезагрузить сейчас"
L["HANDOVER_LATER"] = "Позже"
L["HANDOVER_INSTALL"] =
	"{old} теперь входит в {new}. Установите {new}, чтобы и дальше получать обновления."
L["HANDOVER_COPY_HINT"] = "Нажмите {keys}, чтобы скопировать ссылку."
L["HANDOVER_OKAY"] = "Хорошо"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "Баффы группы"
L["RANK_WATCH_TRACKED_HEADER"] = "Отслеживаемые ранги"
L["TRACKED_SPELL_PENDING"] = "Заклинание #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "Дежурство по баффам"
L["BUFF_DUTY_DESCRIPTION"] =
	"Показывает, кому не хватает ваших баффов. Нажмите на значок, чтобы применить."
L["BUFF_DUTY_ENABLE"] = "Включить дежурство по баффам"
L["BUFF_DUTY_NO_BUFFS"] =
	"У вашего класса нет баффов из этого списка, поэтому на этом персонаже окно никогда не появится."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "Когда показывать"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "Выберите, когда может появляться окно."
L["BUFF_DUTY_WHEN_NONE"] =
	"Ничего не отмечено, поэтому окно никогда не появится."
L["BUFF_DUTY_AURAS_HIDDEN"] =
	"Дежурство по баффам не видит баффы здесь. Игра скрывает их от аддонов в этой зоне."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"Определяет, где показывается окно. Выберите везде или только внутри инстанса, например подземелья или рейда."
L["BUFF_DUTY_WHERE_ALWAYS"] = "Везде"
L["BUFF_DUTY_WHERE_INSTANCE"] = "В подземелье"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] =
	"Показывает окно, когда вы играете этими классами."
L["BUFF_DUTY_CLASS_DESCRIPTION"] =
	"Показывает окно, когда вы играете этим классом."
L["BUFF_DUTY_HEADER"] = "Окно"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] =
	"Оставьте окно там, где вы его поставили, или уберите его с глаз в бою."
L["BUFF_DUTY_LOCK"] = "Закрепить окно"
L["BUFF_DUTY_LOCK_DESCRIPTION"] =
	"Не даёт перемещать окно. Когда оно откреплено, перетаскивайте его за любое место."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "Скрывать в бою"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"Скрывает окно во время боя. В бою список не может обновляться, поэтому оставленное на экране окно сохраняет последнее состояние до конца боя."
L["BUFF_DUTY_SHOW_HEADER"] = "Показывать в окне"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "Добавьте в окно свои баффы."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"Просите баффы у своей группы и добавьте в окно вашу цель и незнакомцев, наложивших на вас баффы."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "Ответная любезность"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"Показывает незнакомцев, недавно наложивших на вас баффы, и баффы, которыми вы можете им ответить. ПКМ по значку, чтобы убрать игрока из списка."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "Накладывать баффы на игроков с PvP"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"Позволяет Дежурству по баффам накладывать баффы на игроков с включённым PvP, из-за чего PvP включится и у вас. Если выключено, пока ваш PvP не включён, оно пропускает их и любые групповые баффы, которые их заденут, и сообщает об этом в чате."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] =
	"Задает, как долго незнакомец остается в списке после своего последнего баффа."
L["BUFF_DUTY_TARGET_ENABLE"] = "Ваша цель"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"Показывает вашу цель, если это игрок вне вашей группы, которому не хватает баффа, доступного вам."
L["BUFF_DUTY_TARGET_NPCS"] = "Включать НИП"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"Также показывает дружественного НИП в цели, например раненого солдата из задания, с баффами, которые вы можете ему дать."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "Обновлять, если осталось меньше 50%"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	'Снова предлагает бафф вашей цели, когда остаётся половина его времени. Если выключено, баффы цели следуют настройке "Обновлять баффы группы, если осталось меньше".'
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "Просить баффы у цели"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	'Если ваша цель может дать недостающий вам бафф, он появится в строке "Попросить" под ней. Нажмите на него или клавишу "Наложить следующий бафф", чтобы вежливо попросить шепотом. Об одном баффе одного игрока просят не чаще раза в 5 минут.'
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	'Задает, что Good to Go шепчет вашей цели, когда вы просите бафф из строки "Попросить". {name} заменяется ее именем, {spells} нужными баффами. Оставьте пустым, чтобы не шептать.'
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "Метки: %s имя, %s баффы"
L["BUFF_DUTY_ASK_OTHERS"] = "Просить баффы"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	'Добавляет в окно строку "Просить баффы". Она показывает рейдовые баффы, которых не хватает вашей группе, и сколько игроков нуждается в каждом. ЛКМ по баффу, чтобы увидеть, кому его не хватает, и попросить его, или ПКМ, чтобы шепотом обратиться к игрокам, которые могут его наложить.'
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	'Задаёт, что Good to Go шепчет игрокам, которые могут наложить недостающий бафф, когда вы нажимаете по нему ПКМ в строке "Просить баффы". {names} заменяется игроками без баффа или их числом, а {spell} баффом. Оставьте пустым, чтобы не отправлять шепот.'
L["BUFF_DUTY_ASK_TOKENS"] = "Метки: %s игроки без баффа или их число, %s бафф"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "Обновление"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "Предлагать бафф снова до того, как он спадёт."
L["BUFF_DUTY_REFRESH"] = "Обновлять, если осталось меньше"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "Обновлять баффы группы, если осталось меньше"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"Задает, при каком оставшемся времени бафф считается отсутствующим, чтобы вы успели обновить его до того, как он спадет. Бафф, который длится не дольше этого времени, учитывается только после того, как спадет."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "Считать танками"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"Кто получает баффы, которые вы предлагаете танкам, например Шипы, если у игрока нет своей роли."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"Задает, когда игроки этого класса считаются танками. Роль танка или лекаря, если она у них есть, всегда важнее."
L["BUFF_DUTY_TANKS_PETS"] = "Питомцы"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"Задает, когда питомцы считаются танками. Питомцы также получают баффы, которые вы предлагаете всем."
L["BUFF_DUTY_TANKS_NEVER"] = "Никогда"
L["BUFF_DUTY_TANKS_SOLO"] = "В одиночку"
L["BUFF_DUTY_TANKS_ALWAYS"] = "Всегда"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "Выкл."
L["BUFF_DUTY_AUDIENCE_TANK"] = "Танки"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "Лекари"
L["BUFF_DUTY_AUDIENCE_ALL"] = "Все"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "Задает, кому предлагать %s."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"Выберите, кому предлагать каждый бафф. Танки и лекари определяются по роли в группе, но в рейде танками считаются только игроки с отметкой %s. Все без роли считаются бойцами, если в разделе Считать танками ниже не указано иное."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "Баффы на себя"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "Только на себя"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"Все баффы, которые вы можете наложить на себя, закреплённые вверху окна. Здесь и ваши групповые баффы, на случай, когда они на вас. Кому ещё их давать, выбирается в разделе Баффы группы."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "Подойдёт любой дух."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "Подойдёт любое ваше благословение."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "Подойдёт любая броня."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "Подойдёт любая аура."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "Подойдёт любой щит."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "Подойдёт любая броня."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] =
	"Подойдёт любой из двух демонических баффов."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "Выкл."
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "Если нет"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "Настои и эликсиры"
L["BUFF_DUTY_ROW_OTHER"] = "Другие баффы"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "Когда предлагать"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"Задаёт, когда окно показывает эти баффы. Выберите всегда, в любой группе или рейде, или только в рейде."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "Всегда"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "В группе или рейде"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "В рейде"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "Использовать с %s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] =
	"Клавиша %s тоже их накладывает. Если выключено, они срабатывают только по щелчку в окне."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	'Еда с эффектом из ваших сумок, предлагаемая в окне, когда у вас нет её баффа. Чтобы убрать еду, выключите её в разделе "%s" в параметрах окна.'
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'Показывается, пока у вас нет эффекта "%s", а в сумках есть еда с эффектом. Нажмите на него в окне, чтобы съесть лучшую.'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "Свитки"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "Расходуемые предметы"
L["BUFF_DUTY_SCROLL_TYPES"] = "Типы свитков"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	'Свитки из ваших сумок, предлагаемые в окне, когда у вас нет их баффа. Чтобы убрать свиток, выключите его в разделе "Свитки" в параметрах окна.'
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"Показывает свиток для каждого недостающего баффа от свитка, пока этот свиток есть у вас в сумках. Нажмите на свиток в окне, чтобы прочитать его. Отслеживаются типы свитков, отмеченные ниже."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "Свитки мага"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	'Свитки мага, которые у вас есть и которые вы можете прочесть, предлагаются в окне, когда нет их зачарования, фамильяра или баффа. Чтобы убрать свиток, отключите его в разделе "Свитки мага" в настройках окна.'
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"Показывает каждый свиток мага в сумках, который вы можете прочесть, пока нет его зачарования, фамильяра или баффа. Нажмите на свиток в окне, чтобы прочесть его."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	'Настои и эликсиры из ваших сумок, предлагаемые в окне, когда у вас нет их баффа. Чтобы убрать один из них, выключите его в разделе "Настои и эликсиры" в параметрах окна.'
L["BUFF_DUTY_ELIXIRS"] = "Эликсиры"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"Показывает каждый эликсир из ваших сумок, баффа которого у вас нет, если его место не занимает уже действующий бафф. Щёлкните по нему в окне, чтобы выпить."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"Прочие расходуемые предметы из ваших сумок, у каждого своя настройка, предлагаемые в окне, когда у вас нет их баффа."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "Баффы оружия"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"Отметьте, что должно быть на каждом оружии. Окно предложит это, когда эффекта нет или он скоро закончится, если предмет есть в сумках и подходит к оружию."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "Масла"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "Камни"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "Приманки"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"Предлагает %s для оружия (%s). Пока на оружии нет ни одного из отмеченных вариантов, предлагается каждый, который у вас есть."
L["BUFF_DUTY_SELF_ENABLE"] = "Баффы на себя"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"Показывает вверху окна ваши собственные баффы, когда их нет или они скоро закончатся. Это те, что можно наложить только на себя, например броню или Внутренний огонь, и ваши групповые баффы на вас. Выберите нужные в разделе Баффы на себя."
L["BUFF_DUTY_WEAPON_ENABLE"] = "Баффы оружия"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"Показывает яды, чары оружия, масла, камни и приманки, которых нет на вашем оружии или которые скоро закончатся, вместе с баффами на себя вверху окна. Нажмите на один из них, чтобы нанести его. Выберите нужные в разделе Баффы оружия."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "Применить к игроку %s"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "Убрать из списка"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "Наносит на оружие (%s)."
L["BUFF_DUTY_TOOLTIP_USE"] =
	"Ни у кого в группе пока нет камня души. Использует его на игроке %s."
L["BUFF_DUTY_TOOLTIP_CREATE"] =
	"Ни у кого в группе пока нет камня души. Создаёт его."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] =
	"Действие камня души в вашей группе скоро закончится. Использует новый на игроке %s."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] =
	"Действие камня души в вашей группе скоро закончится. Создаёт новый."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "В сумках нет ни одного. Создаёт его."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "Использует один из ваших сумок."
L["BUFF_DUTY_TOOLTIP_READ"] = "Читает один из ваших сумок."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "Параметры"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "Все настройки Дежурства по баффам"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "Непрозрачность окна"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "Шрифт"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "Шрифт игры"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "Размер шрифта"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "Показывать напоминание о макросе"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "Нет в сумках!"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "Показывать в Дежурстве по баффам"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] =
	"Показывает эту категорию в окне Дежурства по баффам."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] =
	"Показывает эти баффы, когда они спадают или когда остаётся столько времени."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "Показывать нехватку в сумках"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'Показывает "Нет в сумках!" в окне, когда баффа на вас нет и в сумках нет ничего, что его дает.'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "Время"
L["BUFF_DUTY_MENU_EXTRAS"] = "Дополнительно"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "В ваших сумках"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "В сумках ничего нет."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "Для вашего класса баффов нет."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "Нет"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "Облик"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	'Выбирает облик, который окно предлагает, пока вы не в нём. "Нет" никогда не меняет облик.'
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "Другие игроки"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "Группа или рейд"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "Группы рейда"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "Группа %d"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "Игроки рейда"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "Пропускать игроков не в сети"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] =
	"Предлагает %s в окне, когда у вас нет его баффа. Если выключено, пропускается."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "Еда с эффектом"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] =
	"Съедает одну из ваших сумок. Сидите, пока не получите Сытость."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "Применяет к игроку %s и его группе."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "Нужен %s."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "Попросить: %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "Вежливо шепчет игроку %s просьбу."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "Уже попросили %s. Снова можно через %d мин."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "Попросить (%s)"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "Шепнуть: %s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "Нет"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d чел."
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	'Дежурство по баффам закрыто, пока вы не вступите в группу, не войдёте в игру снова или не перезагрузите интерфейс. Вернуть его можно кнопкой "Переключить" под "Дежурство по баффам" в меню у миникарты.'

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "Наложить следующий бафф"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "Ждём, пока игрок %s подойдёт ближе."
L["BUFF_KEY_DONE"] = "Все с баффами. Good to Go!"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s вне поля зрения."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s слишком далеко."
L["BUFF_KEY_MOVING_ON"] = "Переходим к %s."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	'Игрок %s пропущен, у него включён PvP. Чтобы всё равно наложить баффы, включите "Накладывать баффы на игроков с PvP".'
L["BUFF_KEY_OFF"] = "Дежурство по баффам выключено."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = 'Разместить "Дежурство по баффам" на панелях'
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"Не удалось создать макрос %s, потому что общие макросы заполнены. Удалите ненужный макрос и нажмите ещё раз."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "Не изучено"
L["SECTION_CONSUMABLES"] = "Макросы расходуемых предметов"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "Текст макроса"
L["MENU_GROUP_MACRO_STORAGE"] = "Хранение макроса"
L["MENU_MACRO_TAB_CHARACTER"] = "Персонаж"
L["MENU_MACRO_TAB_GENERAL"] = "Общие"
L["MENU_MACRO_TAB_NOTE"] =
	"Переносит макрос сразу и оставляет его на панелях команд."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "Динамический уровень"
L["MENU_DYNAMIC_RANK_NOTE"] =
	"Динамический уровень зависит от уровня дружественного игрока и обновляется только вне боя."
L["MENU_CAST_AT_CURSOR"] = "Применять у курсора"
L["MENU_TARGET_NEAREST_ENEMY"] = "Выбрать ближайшего врага"
L["MENU_TARGET_NEAREST_FRIEND"] = "Выбрать ближайшего союзника"
L["MENU_CAST_IF_SUMMONED"] = "Применять %s, если питомец призван"
L["MENU_NEVER_TURN_OFF"] = "Не выключать"
L["MENU_LEAVE_FORM_BEFORE"] = "Выходить из облика перед применением"
L["MENU_RIGHT_CLICK_FOR"] = "ПКМ: %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "ПКМ: групповая версия"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "%2$s (%1$d)"
L["MENU_ONCE_PER_COMBAT"] = "Применять раз за бой"
L["MENU_ONCE_PER_TARGET"] = "Применять раз на цель"
L["MENU_HIDE_ERRORS"] = "Скрывать ошибки"
L["MENU_MUTE_ERRORS"] = "Заглушать ошибки"
L["MENU_SWITCH_TO"] = "Переходить в %s"
L["MENU_START_AUTO_ATTACK"] = "Начинать автоатаку"
L["MENU_STOP_ATTACK"] = "Прекращать атаку"
L["MENU_START_AUTO_SHOT"] = "Начинать автоматическую стрельбу"
L["MENU_START_PET_ATTACK"] = "Начинать атаку питомца"
L["MENU_START_WAND"] = "Начинать стрельбу жезлом"
L["MENU_STOP_CASTING"] = "Прерывать заклинание"
L["MENU_STOP_CASTING_NOTE"] =
	"Используйте Прерывать заклинание для заклинаний, которые не могут ждать, например прерываний и рассеиваний."
L["MENU_STOP_IF_CHANNELING"] = "Не при поддержании"
L["MENU_STOP_IF_STEALTHED"] = "Не в незаметности"
L["MENU_DUPLICATE"] = "Дублировать"
L["MENU_DELETE"] = "Удалить"
L["MENU_DELETE_USED_ONE"] = "На 1 панели"
L["MENU_DELETE_USED"] = "Панелей: %d"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "Применение"
L["MENU_HEADING_MACRO"] = "Макрос"
L["MENU_GROUP_RANK"] = "Уровень"
L["MENU_GROUP_WHEN"] = "Когда"
L["MENU_GROUP_FIRST"] = "Сначала"
L["MENU_GROUP_THEN"] = "Затем"
L["MENU_GROUP_ERRORS"] = "Сообщения об ошибках"
L["MENU_GROUP_GROUPED"] = "Сгруппированные заклинания"
L["MENU_GROUP_TARGET"] = "Цель"
L["MENU_PRIORITY_1"] = "Первый приоритет"
L["MENU_PRIORITY_2"] = "Второй приоритет"
L["MENU_PRIORITY_3"] = "Третий приоритет"
L["MENU_UNIT_NONE"] = "Нет"
L["MENU_UNIT_TARGET"] = "Цель"
L["MENU_UNIT_SELF"] = "На себя"
L["MENU_UNIT_PET"] = "Питомец"
L["MENU_UNIT_FOCUS"] = "Фокус"
L["MENU_UNIT_TARGETS_TARGET"] = "Цель цели"
L["MENU_UNIT_MOUSEOVER"] = "Под курсором"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "Затем %s."
L["MENU_TARGET_THEN_NEXT"] = ", затем %s"
L["MENU_OPTIONS_COUNT"] = "Параметров: %d"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d условие"
L["MENU_CONDITIONS_COUNT"] = "Условий: %d"
L["MENU_HIGHEST"] = "Высший уровень"
L["MENU_ANY_TIME"] = "В любое время"
L["MENU_IN_COMBAT"] = "В бою"
L["MENU_EVERY_PRESS"] = "Каждое нажатие"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] =
	"Ещё не изучено. Отметьте сейчас, и макрос начнёт его использовать, как только вы его изучите."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "Использовать: %s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "Условия"
L["MENU_RIGHT_CLICK_TAKEN"] =
	"ПКМ занята одним из условий. Удалите его, чтобы включить это."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "Условия"
L["CONDITIONALS_HINT"] =
	"Проверяются сверху вниз; срабатывает первое подходящее."
L["CONDITIONALS_OTHERWISE"] = "Иначе"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "и"
L["CONDITIONALS_AND_ADD"] = "+ И"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "Убирает второе условие."
L["CONDITIONALS_ADD"] = "+ Добавить условие"
L["CONDITIONALS_ADD_DESCRIPTION"] =
	"Добавляет строку внизу. Выберите для неё условие, а затем заклинание."
L["CONDITIONALS_ADD_LIMIT"] =
	"Не более %d строк. Каждая удлиняет текст макроса, а он вмещает 255 байт."
L["CONDITIONALS_PICK_SPELL"] = "Выбрать заклинание"
L["CONDITIONALS_PICKING"] = "Нажмите на заклинание на странице"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"Нажмите здесь, а затем на заклинание на странице, чтобы применять его в этой строке. Или перетащите заклинание со страницы в эту ячейку."
L["CONDITIONALS_PICK_BANNER"] =
	"Нажмите на заклинание, чтобы выбрать его. Esc или ПКМ для отмены."
L["CONDITIONALS_CANNOT_PICK"] =
	"Условие может применять только изученное заклинание."
L["CONDITIONALS_EMPTY"] =
	"Условий пока нет. Добавьте условие, чтобы применять другое заклинание при зажатом Shift, в бою и не только."
L["CONDITIONALS_SHADOWED"] =
	"Никогда не срабатывает. Строка %d выше выполняется всякий раз, когда выполняется эта, и срабатывает первой."
L["CONDITIONALS_KEY_DRAG"] = "Перетащите заклинание сюда"
L["CONDITIONALS_ACTION_DROP"] = "Применять в этой строке"
L["CONDITIONALS_ACTION_PICK"] = "Выбрать на странице"
L["CONDITIONALS_ACTION_USE"] = "Использовать в условии"
L["CONDITIONALS_ACTION_CANCEL"] = "Отменить выбор"
L["CONDITIONALS_REMOVE"] = "Убрать"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "Убирает эту строку."
L["CONDITIONALS_REORDER"] = "Переместить"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"Перетащите на другую строку, чтобы переместить эту туда. Срабатывает первая подходящая строка."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s: %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Зажат Shift"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] =
	"Выполняется, если при нажатии макроса зажат Shift."
L["CONDITION_CTRL"] = "Зажат Ctrl"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] =
	"Выполняется, если при нажатии макроса зажат Ctrl."
L["CONDITION_ALT"] = "Зажат Alt"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "Выполняется, если при нажатии макроса зажат Alt."
L["CONDITION_RIGHT_CLICK"] = "ПКМ"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] =
	"Выполняется, когда вы нажимаете ПКМ по макросу на панели команд."
L["CONDITION_IN_COMBAT"] = "В бою"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "Выполняется, пока вы в бою."
L["CONDITION_OUT_OF_COMBAT"] = "Вне боя"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "Выполняется, пока вы вне боя."
L["CONDITION_SPEC_1"] = "Специализация 1"
L["CONDITION_SPEC_1_DESCRIPTION"] =
	"Выполняется, пока активна ваша первая специализация."
L["CONDITION_SPEC_2"] = "Специализация 2"
L["CONDITION_SPEC_2_DESCRIPTION"] =
	"Выполняется, пока активна ваша вторая специализация."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (текущая)"
L["CONDITION_COMBAT_BLOCKED"] =
	'Недоступно, пока для "Когда" выбрано "В бою" или "Вне боя". Макрос и так ничего не делает в другом случае, поэтому это условие выполнялось бы всегда или никогда.'
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	'Недоступно, пока в разделе "Сгруппированные заклинания" включено "ПКМ: %s", которое уже занимает ПКМ. Отключите его, чтобы использовать ПКМ здесь.'

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "Последовательность"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "Шагов: %d"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "Последовательность"
L["CAST_SEQUENCE_HINT"] =
	"Каждое нажатие применяет следующий шаг. Неудавшийся шаг повторяется при следующем нажатии."
L["CAST_SEQUENCE_FIRST"] = "Первым"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] =
	"Собственное заклинание макроса всегда идёт первым."
L["CAST_SEQUENCE_ADD"] = "+ Добавить шаг"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] =
	"Добавляет шаг в конец. Затем выберите для него заклинание."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"Не более %d шагов после собственного заклинания макроса. Каждый удлиняет текст макроса, а он вмещает 255 байт."
L["CAST_SEQUENCE_CANNOT_PICK"] =
	'Шагом последовательности может быть только изученное заклинание, кроме "Выстрела".'
L["CAST_SEQUENCE_ACTION_DROP"] = "Применять на этом шаге"
L["CAST_SEQUENCE_ACTION_USE"] = "Использовать в последовательности"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "Убирает этот шаг."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] =
	"Перетащите на другой шаг, чтобы переместить этот туда."
L["CAST_SEQUENCE_END"] = "После последнего шага"
L["CAST_SEQUENCE_END_LOOP"] = "Начать заново"
L["CAST_SEQUENCE_END_STOP"] = "Стоп"
L["CAST_SEQUENCE_RESET"] = "Начинать заново, когда"
L["CAST_SEQUENCE_RESET_NEVER"] = "Выкл."
L["CAST_SEQUENCE_RESET_TARGET"] = "Сменилась цель"
L["CAST_SEQUENCE_RESET_COMBAT"] = "Закончился бой"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Зажат Shift"
L["CAST_SEQUENCE_RESET_CTRL"] = "Зажат Ctrl"
L["CAST_SEQUENCE_RESET_ALT"] = "Зажат Alt"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "Секунд бездействия"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "Выкл."
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d сек."
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	'Остановится навсегда. После последнего шага макрос ничего не делает, пока вы не измените его или не перезагрузите интерфейс. Чтобы он начинал заново, выберите что-нибудь в "Начинать заново, когда" или "Секунд бездействия".'
L["CAST_SEQUENCE_PET_BLOCKED"] =
	'Ожидает, пока "Применять, если питомец призван" применяет %s, ведь у этого параметра своя строка применения. Отключите его, чтобы использовать последовательность.'
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"Нажмите здесь, а затем на заклинание на странице, чтобы применять его на этом шаге. Или перетащите заклинание со страницы в эту ячейку."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "Шагов: %d"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "Показывать все уровни заклинаний"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "Показывать сгруппированные заклинания"
L["SETTINGS_SHOW_UNLEARNED"] = "Показывать неизученные заклинания"
L["SETTINGS_MARK_ALL_PLACED"] = "Отметить все заклинания как размещённые"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	'Ни один макрос на этой странице больше не светится, есть он на ваших панелях или нет. Заклинание, изученное позже, светится, пока вы его не разместите. Отменить это можно через "Снова подсвечивать неразмещённые заклинания" в меню шестерёнки.'
L["SETTINGS_HIGHLIGHT_AGAIN"] = "Снова подсвечивать неразмещённые заклинания"
L["SORT_BY_CATEGORY"] = "Сортировать по категории"
L["SORT_BY_SCHOOL"] = "Сортировать по школе"
L["CATEGORY_ATTACKS"] = "Атаки"
L["CATEGORY_FINISHERS"] = "Завершающие приёмы"
L["CATEGORY_CROWD_CONTROL"] = "Контроль"
L["CATEGORY_HYBRID"] = "Гибридные"
L["CATEGORY_HEALS"] = "Исцеление"
L["CATEGORY_BUFFS"] = "Баффы"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "Атакующие способности"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "Защитные способности"
L["CATEGORY_SELF_BUFFS"] = "Баффы на себя"
L["CATEGORY_SHOCKS"] = "Шоки"
L["CATEGORY_TRAPS"] = "Ловушки"
L["CATEGORY_TOTEMS"] = "Тотемы"
L["CATEGORY_SEALS"] = "Печати"
L["CATEGORY_BLESSINGS"] = "Благословения"
L["CATEGORY_CURSES"] = "Проклятия"
L["CATEGORY_PETS"] = "Питомцы"
L["KIND_RESURRECT"] = "Воскрешение"
L["CATEGORY_TELEPORTS"] = "Телепорты и порталы"
L["CATEGORY_UTILITY"] = "Вспомогательные"
L["CATEGORY_THREAT"] = "Провокация и угроза"
L["SUBCATEGORY_BASIC_ATTACKS"] = "Основные атаки"
L["CATEGORY_STANCES"] = "Стойки"
L["CATEGORY_FORMS"] = "Облики"
L["CATEGORY_AURAS"] = "Ауры"
L["CATEGORY_ASPECTS"] = "Духи"
L["CATEGORY_RACIALS"] = "Расовые"
L["CATEGORY_TRACKING"] = "Выслеживание"
L["CATEGORY_PROFESSIONS"] = "Профессии"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "Питомец"
L["SUBTEXT_CURSOR"] = "Курсор"
L["SUBTEXT_STANCE"] = "Стойка"
L["SUBTEXT_USE_ITEMS"] = "Предметы"
L["SUBTEXT_PET_ATTACK"] = "Атака питомца"
L["SUBTEXT_DYNAMIC_RANK"] = "Дин. уровень"
L["SUBTEXT_DYNAMIC_ITEM"] = "Дин. предмет"
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "Дин. уровень, Дин. предмет"
L["SUBTEXT_MAX_RANK"] = "Высший уровень"
L["SUBTEXT_TARGET_ENEMY"] = "Ближ. враг"
L["SUBTEXT_TARGET_FRIEND"] = "Ближ. союзник"
L["SUBTEXT_TARGET_PRIORITY"] = "Цель"
L["SUBTEXT_GROUPED_SPELLS"] = "Группа"
L["SUBTEXT_ONCE_PER_COMBAT"] = "Раз за бой"
L["SUBTEXT_ONCE_PER_TARGET"] = "Раз на цель"
L["SUBTEXT_NO_COMBAT"] = "Вне боя"
L["SUBTEXT_LEAVE_FORM"] = "Выход из облика"
L["SUBTEXT_NO_TOGGLE"] = "Не выключать"
L["SUBTEXT_WAND"] = "Жезл"
L["SUBTEXT_START_ATTACK"] = "Автоатака"
L["SUBTEXT_STOP_ATTACK"] = "Стоп атака"
L["SUBTEXT_STOP_CASTING"] = "Стоп каст"
L["SUBTEXT_STOP_IF_CHANNELING"] = "Не при поддержании"
L["SUBTEXT_STOP_IF_STEALTHED"] = "Не в незаметности"
L["SUBTEXT_HIDE_ERRORS"] = "Без ошибок"
L["SUBTEXT_MUTE_ERRORS"] = "Без звука ошибок"
L["SUBTEXT_OPTIONS_COUNT"] = "Параметров: %d"
L["SUBTEXT_TOO_LONG"] = "Не умещается"
L["SUBTEXT_LEARN_LEVEL"] = "%d ур."
L["SUBTEXT_TALENT"] = "Талант"
L["SUBTEXT_LEARN_RANK"] = "Изучить: %s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "Обучить питомца"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "Еще не изучено"
L["TOOLTIP_LEARN_LEVEL"] = "Учитель вашего класса обучает этому на %d уровне."
L["TOOLTIP_LEARN_TALENT"] = "Изучается через таланты."
L["TOOLTIP_NOT_ON_BARS"] = "Нет на ваших панелях команд"
L["TOOLTIP_TOO_LONG"] =
	"Слишком длинный, %d / %d байт. Отключите параметр, чтобы сократить его."
L["TOOLTIP_OPTIONS_ON"] = "Включенные параметры: %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "Клик или перетаскивание"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "Разместить на панелях команд"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "ПКМ"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "Параметры макроса"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "Настройки и список игнорирования"
L["MENU_CONSUMABLE_SETTINGS"] = "Настройки: %s"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "СКМ"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "Сбросить параметры макроса"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "Сбросить: %2$s (%1$d)"
L["CHAT_MACRO_OPTIONS_RESET"] = "Параметры макроса %s возвращены к стандартным."
L["CHAT_CATEGORY_OPTIONS_RESET"] =
	"Параметры всех макросов в категории %s возвращены к стандартным."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "Сбросить параметры макроса %s?"
L["POPUP_RESET_MACRO_BOTH"] =
	"Его условия и последовательность тоже будут удалены."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "Его условия тоже будут удалены."
L["POPUP_RESET_MACRO_SEQUENCE"] = "Его последовательность тоже будет удалена."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "Удалить макрос %s?"
L["POPUP_RESET_CATEGORY"] = "Сбросить параметры всех макросов в категории %s?"
L["POPUP_RESET_CATEGORY_NOTE"] =
	"Их условия и последовательности тоже будут удалены."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "Макрос: %s"

L["TOOLTIP_KEY_CLICK"] = "Клик"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "Показать в улучшенной книге заклинаний"
L["WHATS_NEXT_CLICK_PET"] = "Показать в книге заклинаний питомца"

-- Page: Layout
L["PAGE_EMPTY"] =
	"Макросов пока нет. Посетите учителя своего класса, чтобы изучить первые заклинания."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] =
	'Нет подходящих макросов. Очистите поле фильтра или выберите "%s".'
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] =
	'Здесь всё уже на ваших панелях. Выберите "%s", чтобы увидеть все заклинания.'
L["PAGE_FILTER"] = "Фильтр заклинаний"
L["FILTER_ALL_SCHOOLS"] = "Все школы"
L["FILTER_ALL_CATEGORIES"] = "Все категории"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "Нет на ваших панелях"
L["PAGE_MACRO_SLOTS"] = "Ячейки макросов"
L["TOOLTIP_MACRO_SLOTS"] =
	"Каждый размещенный макрос занимает ячейку макроса. Ячейки персонажа принадлежат этому персонажу и заполняются первыми. Общие ячейки делят все персонажи вашей учетной записи."
L["PAGE_MACRO_GENERAL"] = "Общие"
L["PAGE_MACRO_CHARACTER"] = "Персонаж"
L["PAGE_NO_MATCHES_FOR"] = 'Нет заклинаний, подходящих под "%s".'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(продолжение)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "Что дальше?"
L["WHATS_NEXT_EMPTY"] = "Нет заклинаний для показа."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	'Сейчас нечему учиться. Отметьте "%s" в меню шестерёнки, чтобы увидеть изученное.'
L["WHATS_NEXT_ALL_SOURCES"] = "Все источники"
L["WHATS_NEXT_ANY_LEVEL"] = "Любой уровень"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "Доступно сейчас"
L["WHATS_NEXT_TRAIN_ALL"] = "Изучить всё"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "Всего"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "Изучить заклинания (%d) за %s?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "Изучить 1 заклинание за %s?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "Изучено %d из %d за %s. Не хватает золота на %s."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "Не хватает золота на %s."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "Теперь вы можете изучить:"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "Не забудьте, вы также можете изучить:"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "Теперь ваш питомец может изучить:"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] =
	"Не забудьте, ваш питомец также может изучить:"
L["LEVEL_UP_DEMON_SPELLS"] = "Теперь ваши демоны могут изучить:"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "Доступно сейчас"
L["WHATS_NEXT_STATUS_SOON"] = "Скоро"
L["WHATS_NEXT_STATUS_LATER"] = "Пока недоступно"
L["WHATS_NEXT_STATUS_MISSING"] = "Нужно другое заклинание"
L["WHATS_NEXT_STATUS_TALENT"] = "Не взятые таланты"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "Не взятые таланты и руны"
L["WHATS_NEXT_STATUS_KNOWN"] = "Изучено"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "Доступно сейчас"
L["WHATS_NEXT_SHORT_SOON"] = "Скоро"
L["WHATS_NEXT_SHORT_LATER"] = "Пока нет"
L["WHATS_NEXT_SHORT_MISSING"] = "Нужно другое заклинание"
L["WHATS_NEXT_SHORT_TALENT"] = "Не взято"
L["WHATS_NEXT_SHORT_KNOWN"] = "Изучено"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "Начальное заклинание"
L["WHATS_NEXT_SOURCE_TRAINER"] = "Учитель"
L["WHATS_NEXT_SOURCE_BOOK"] = "Книга"
L["WHATS_NEXT_SOURCE_QUEST"] = "Задание"
L["WHATS_NEXT_SOURCE_TALENT"] = "Талант"
L["WHATS_NEXT_SOURCE_RUNE"] = "Руна"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "Источник"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "Требуемый уровень"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "Доступно вашему классу с самого начала."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "Обучает учитель вашего класса."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] =
	"Обучает предмет, например книга из подземелья или рейда."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] =
	"Обучает классовое задание. Учитель вашего класса подскажет, где его взять."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] =
	"Потратьте на него очко талантов, чтобы изучить."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "Выгравируйте его руну, чтобы изучить."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "Сначала изучите %s."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "%s: уровни"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + ЛКМ"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "Ссылка в чат"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "Сортировать по доступности"
L["WHATS_NEXT_SORT_LEVEL"] = "Сортировать по уровню"
L["WHATS_NEXT_SHOW_KNOWN"] = "Показывать изученные заклинания"
L["WHATS_NEXT_SHOW_TALENTS"] = "Показывать не взятые таланты"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "Показывать не взятые таланты и руны"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "Книга заклинаний питомца"
L["PET_SPELLBOOK_EMPTY"] = "У вашего питомца нет заклинаний для показа."
L["PET_SPELLBOOK_NO_PET"] =
	"Питомец не призван. Призовите питомца, чтобы увидеть его заклинания."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "Способности"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "Пассивные"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "Автоприменение вкл."
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "Автоприменение выкл."

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "Что дальше у питомца?"
L["WHATS_NEXT_PET_EMPTY"] = "Нет способностей питомца для показа."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	'Сейчас нечему учиться. Отметьте "%s" в меню шестерёнки, чтобы увидеть, что умеет ваш питомец.'
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s, уровень %d, %s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s: %d из %d"
L["WHATS_NEXT_PET_NO_PET"] =
	"Питомец не призван. Показано то, что вы изучили с помощью Дрессировки."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] =
	"Питомец не призван. Призовите питомца, чтобы увидеть, что он уже знает."
L["WHATS_NEXT_PET_NO_DEMON"] =
	"Демон не призван. Призовите его, чтобы увидеть, что он уже знает."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "Можно обучить"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "Способности других семейств"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "Можно обучить"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "Другое семейство"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "Учитель питомцев"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "Учитель охотников"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "Приручение"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "Учитель демонов"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "Требуемый уровень питомца"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"Вас обучает учитель питомцев. Затем обучите этому питомца с помощью Дрессировки."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] =
	"Ваш учитель охотников обучает этому призванного питомца."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"Приручите зверя, который это знает, и сражайтесь вместе с ним, пока не изучите. Затем обучите этому любого питомца, который может это изучить, с помощью Дрессировки."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"Приручите зверя, который это знает, и новый питомец придёт с этим умением. Уже имеющегося питомца этому ничто не обучит."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] =
	"Вы это знаете. Обучите этому питомца с помощью Дрессировки."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"Купите гримуар у учителя демонов, затем используйте его, когда призван демон, который может это изучить."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] =
	"Этому обучает ваш учитель демонов."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "Гримуар"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] =
	"Гримуар есть в ваших сумках. Используйте его, когда призван этот демон."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "Ваш питомец не может это изучить."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "Звери, которые это знают"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "Показывать известные способности"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "Показывать способности других семейств"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "Назначение клавиш"
L["OPTIONS_KEY_SET"] = "Назначить клавишу"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Открывает в игре список назначения клавиш, где у Good to Go есть свой раздел."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"Открывает и закрывает улучшенную книгу заклинаний. У неё также есть своя вкладка в вашей книге заклинаний."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"Применяет следующий бафф, предлагаемый окном Дежурства по баффам, по одному за нажатие, вне боя."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"Чтобы нажимать эту кнопку из макроса, скопируйте в него строку ниже. Щёлкните по ней, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "Подсказки уровней заклинаний"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	'Подсказка каждой способности показывает её уровни, каждый с пометкой "Изучено" или с нужным уровнем персонажа. Это быстрая самопроверка, что вы используете лучший уровень заклинания и всегда играете на пределе возможностей. В бою уровни не показываются, чтобы подсказки оставались короткими, когда это важно.'
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "Включить подсказки уровней заклинаний"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"Добавляет уровни каждой способности в её подсказку на панелях команд, в игровой книге заклинаний и в других аддонах. При выключении эти подсказки остаются такими, какими их показывает игра. Собственное окно улучшенной книги заклинаний показывает уровни в любом случае."
L["OPTIONS_SWAP_NEW_RANKS"] = "Ставить новые уровни на панели"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"Когда вы закрываете окно учителя класса, каждое только что изученное заклинание занимает место своих низших уровней на панелях команд. В бою замена ждёт окончания боя."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] =
	"Заклинание %s уровня %d заменено на уровень %d на 1 кнопке."
L["SPELLBOOK_RANK_SWAP_BARS"] =
	"Заклинание %s уровня %d заменено на уровень %d на кнопках (%d)."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] =
	"Новые уровни заклинаний (%d) поставлены на кнопки (%d)."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "Обновить старые уровни на панелях"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "Кнопки (%d)"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 кнопка"
L["OPTIONS_DELETE_MACROS_HEADER"] = "Удаление макросов"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"Удаляет макросы, созданные улучшенной книгой заклинаний, и тем самым убирает их с панелей команд. Ваши собственные макросы не затрагиваются, а страница создаст любой из них заново, если нажать на него или перетащить."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "Макросы этого персонажа"
L["OPTIONS_DELETE"] = "Удалить"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"Удаляет макросы улучшенной книги заклинаний со вкладки макросов этого персонажа. Другие ваши персонажи сохранят свои, пока вы не сделаете то же самое на них."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"Удалить все макросы улучшенной книги заклинаний на этом персонаже? Они также исчезнут с панелей команд."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	'Удаляет макросы улучшенной книги заклинаний со вкладки "Общие макросы", общей для всех персонажей вашей учётной записи, поэтому другие ваши персонажи тоже их там лишатся.'
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"Удалить все общие макросы улучшенной книги заклинаний? Их лишатся все персонажи вашей учётной записи, и они также исчезнут с панелей команд."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "Показать/скрыть улучшенную книгу заклинаний"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"В целях безопасности список назначения клавиш нельзя открыть во время боя."
L["KEY_BINDINGS_LOCATION"] =
	"Откройте меню игры, затем %s, затем %s, и найдите раздел Good to Go."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] =
	"Нет свободных ячеек для макросов. Удалите несколько макросов в /m, чтобы освободить место."
L["ERROR_MACRO_WINDOW_OPEN"] = "Сначала закройте окно макросов."
L["ERROR_MACRO_COMBAT"] =
	"Макросы нельзя изменить во время боя. Попробуйте снова, когда бой закончится."
L["CHAT_MACROS_DELETED"] = "Макросы удалены (%d)."
L["CHAT_MACROS_DELETED_ONE"] = "Удалён 1 макрос."
L["CHAT_MACRO_TOO_LONG"] =
	'Макрос "%s" с включенными параметрами занимает %d байт, больше %d, которые вмещает макрос. Отключите параметр, чтобы сократить его.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'Макрос "%s" занимает %d байт, больше %d, которые вмещает макрос, поэтому его последняя строка обрезана.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "Пополнение золота"
L["CURRENCY_REPLENISH_OPEN"] = "Открыть пополнение золота"
L["CURRENCY_REPLENISH_CLOSE"] = "Закрыть пополнение золота"
L["CURRENCY_REPLENISH_OPTIONS"] = "Параметры"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "Все параметры пополнения золота"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "Банк"
L["CURRENCY_REPLENISH_NO_BANK"] = "Нет"
L["CURRENCY_REPLENISH_CHARACTER"] = "Персонаж"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "Текущая сумма"
L["CURRENCY_REPLENISH_KEEPS"] = "Целевая сумма"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "Записано %s назад"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] =
	"Банк отправляет золото, поэтому его никогда не пополняют."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "Другая сумма"
L["CURRENCY_REPLENISH_KEEPS_FOR"] =
	"Целевая сумма в золоте: %s\n\nОставьте поле пустым, чтобы отключить."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "Пропускать пополнения меньше %s"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"Пополнение пропускает персонажа, которому не хватает меньше %s, потому что это не стоит письма."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "Пополнить"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "Отправить излишек в банк"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "Отправка."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "Сначала выберите банк."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "Сначала задайте целевую сумму."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "На уровне целевой суммы %s или ниже."
L["CURRENCY_REPLENISH_REASON_FULL"] = "Всем хватает."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] =
	"Зайдите в игру другими персонажами, чтобы добавить их сюда."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] =
	"Сначала задайте кому-нибудь целевую сумму."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "Не хватает золота."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "Отправлено %s персонажу %s."
L["CURRENCY_REPLENISH_REPLENISHED"] =
	"Пополнение получили персонажи (%d) на сумму %s."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "Пополнение получил %d персонаж на сумму %s."
L["CURRENCY_REPLENISH_SHORT_BY"] = "%s не хватает %s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "Золото закончилось. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "Остановлено на %s. Письмо не ушло."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "Остановлено на %s. Почтовый ящик закрыт."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] =
	"Остановлено на %s. Не хватает золота на письмо."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "Пополнение золота"
L["SWITCH_CURRENCY_REPLENISH"] = "Включить пополнение золота"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Добавляет к почтовому ящику вкладку с монетами. Ваши персонажи отправляют банковскому персонажу золото сверх того, что оставляют, а банк пополняет их до этой суммы. Выкл. убирает вкладку; банк и целевые суммы сохраняются."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Выберите банковского персонажа и сколько золота оставляет каждый персонаж на вкладке с монетами у почтового ящика. Остальные персонажи отправляют в банк то, что сверх их целевой суммы, а банк пополняет их до неё."
