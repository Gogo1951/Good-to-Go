local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "koKR")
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
	"버전 %s. 설정(이 메시지 비활성화 옵션 포함)은 설정 > 애드온 > Good to Go에 있습니다. 이 애드온이 마음에 드시나요? 친구에게 알려 주거나, CurseForge에서 즐겨찾기에 추가하거나, GitHub에서 스타를 눌러 주세요. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Good to Go의 레벨 업을 도와주세요"
L["OPTIONS_LEVEL_UP_THANKS"] = "Good to Go를 선택해 주셔서 감사합니다!"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- 붕대"
L["MACRO_EXPLOSIVES"] = "- 폭발물"
L["MACRO_FEED_PET"] = "- 먹이 주기"
L["MACRO_FISHING_LURE"] = "- 낚시 미끼"
L["MACRO_FOOD"] = "- 음식"
L["MACRO_HEALTH_POTION"] = "- 치유 물약"
L["MACRO_HEALTHSTONE"] = "- 생명석"
L["MACRO_MANA_GEM"] = "- 마나 보석"
L["MACRO_MANA_POTION"] = "- 마나 물약"
L["MACRO_POISONS"] = "- 독"
L["MACRO_SOULSTONE"] = "- 영혼석"
L["MACRO_WATER"] = "- 물"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s, %s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s, %s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s 또는 %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s 또는 %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "그 외 %d개가 더 있습니다."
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
L["REMOVE_CHARACTER"] = "캐릭터 제거"
L["REMOVE_CHARACTER_CONFIRM"] =
	"%s 캐릭터를 제거할까요?\n\n그 캐릭터의 아이템, 골드, 보충 목록 선택이 Good to Go 전체에서 지워집니다. 그 캐릭터로 다시 접속하면 다시 추가됩니다."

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

L["DIET_BREAD"] = "빵"
L["DIET_CHEESE"] = "치즈"
L["DIET_FISH"] = "생선"
L["DIET_FRUIT"] = "과일"
L["DIET_FUNGUS"] = "버섯"
L["DIET_MEAT"] = "고기"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"버그를 발견한 것 같습니다! %s (%s) 아이템은 %s > %s (%s)에서 사용할 수 없습니다. 수정할 수 있도록 제보해 주세요. 감사합니다! %s"
L["MESSAGE_NO_ITEM"] = "가방에서 적합한 %s 아이템을 찾지 못했습니다."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"매크로 칸이 가득 차서 일부 Good to Go 매크로를 만들지 못했습니다. 더 이상 쓰지 않는 매크로를 삭제해 칸을 비우거나, 설정 > 애드온 > Good to Go > 소모품 매크로에서 필요 없는 Good to Go 매크로를 끄세요."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"매크로가 준비되었습니다. %s 명령어를 입력하고 %s 탭을 연 다음, - 음식, - 물 등의 매크로를 행동 단축바로 끌어다 놓으세요."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s 아이템이 이 캐릭터의 차단 목록에 추가되었습니다."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s 아이템이 이 캐릭터의 차단 목록에서 제거되었습니다."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "이 캐릭터의 차단 목록에서 아이템 1개를 제거했습니다."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "이 캐릭터의 차단 목록에서 아이템 %d개를 제거했습니다."

L["CHAT_OPTIONS_IN_COMBAT"] = "안전을 위해 전투 중에는 설정 인터페이스를 열 수 없습니다."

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

L["READINESS_TITLE"] = "준비 보고서"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "고칠 것이 없습니다. 준비되었습니다."
L["READINESS_AURAS_HIDDEN"] =
	"여기서는 게임이 애드온에 버프를 숨기므로 보고서가 확인할 수 없습니다."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "부족한 버프:"
L["READINESS_EXPIRING"] = "곧 만료:"
L["READINESS_MISSING_ITEMS"] = "부족한 아이템:"
L["READINESS_DAMAGED_GEAR"] = "손상된 장비:"
L["READINESS_CHARACTER"] = "캐릭터:"
L["READINESS_QUESTIONABLE_GEAR"] = "비전투용 장비 착용:"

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
L["READINESS_FLASK"] = "영약 또는 비약 2종"
L["READINESS_PET_FORMAT"] = "%s (소환수)"
L["READINESS_SCROLLS"] = "두루마리"
L["READINESS_SOULSTONE"] = "영혼석 비활성"
L["READINESS_HEALTHSTONE"] = "생명석"
L["READINESS_MANA_GEM"] = "마나 보석"
L["READINESS_HEALING_POTION"] = "치유 물약"
L["READINESS_MANA_POTION"] = "마나 물약"
L["READINESS_BANDAGES"] = "붕대"
L["READINESS_PVP_ON"] = "PvP 활성"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d분"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s 1분 미만"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "미사용 특성 포인트 1점"
L["READINESS_UNSPENT_TALENTS_MANY"] = "미사용 특성 포인트 %d점"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "현재 소환수에게 줄 수 있는 적절한 먹이가 없습니다."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "현재 %s, %s, %s, %s 주문을 배우지 않았습니다."
L["TIP_NO_HAND_POISON"] = "이 무기용으로 선택한 독이 다 떨어졌습니다."
L["FISHING_ALL_SET"] = "낚시할 준비가 모두 끝났습니다."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "현재 %s 기술을 배우지 않았습니다."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "가방에 %s이(가) 없습니다. %s을(를) 우클릭하여 더 창조하세요."
L["TIP_EMPTY_CREATE"] = "가방에 %s이(가) 없습니다. %s을(를) 우클릭하여 하나 창조하세요."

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
L["MINIMAP_BEST_FOOD"] = "현재 음식"
L["MINIMAP_NO_FOOD"] = "가방에 음식 매크로가 사용할 수 있는 음식이 없습니다."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "차단 목록"
L["MINIMAP_IGNORE_LIST_NOTE"] = "아이템을 클릭하면 목록에서 제거합니다."
L["MENU_IGNORE"] = "차단"
L["MENU_CLEAR_IGNORE"] = "차단 목록 초기화"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "축하합니다, 필요한 물품을 모두 갖췄습니다!"
L["MINIMAP_RESTOCKER_EMPTY"] =
	"목록이 비어 있습니다. 목록을 열어 기본 물품을 고르거나 아이템을 추가하세요."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "부족하거나 다 떨어진 것이 없습니다."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "목록에 있는 아이템을 구매하고 은행에 보관합니다."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "준비 보고서 출력"
L["MENU_OPTIONS"] = "GtG 설정"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "일시 중지"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	"파티에 참여하거나, 다시 접속하거나, UI를 다시 불러오거나, 켜기/끄기를 클릭할 때까지 일시 중지됩니다."
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "숨김"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] =
	"이 직업은 꺼져 있습니다. 버프 당번 전체 설정의 직업에서 체크하세요."
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] =
	"여기서는 숨겨집니다. 버프 당번 전체 설정의 표시 조건에서 %s 항목이 체크되어 있지 않습니다."
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	"여기서는 숨겨집니다. 버프 당번 전체 설정의 표시 조건에서 %s 항목이 인스턴스 안으로 설정되어 있습니다."

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"제안 시기와 갱신 기준 시간은 버프 당번 전체 설정의 자기 버프 페이지에서 설정하세요."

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
L["NOTE_MACRO_FEED_PET"] = "먹이 주기 매크로"
L["NOTE_MACRO_FOOD_WATER"] = "음식 및 물 매크로"
L["NOTE_MACRO_MANA_GEM"] = "마나 보석 매크로"
L["NOTE_MACRO_HEALTHSTONE"] = "생명석 매크로"
L["NOTE_MACRO_BANDAGE"] = "붕대 매크로"
L["NOTE_MACRO_HEALTH_POTION"] = "생명력 물약 매크로"
L["NOTE_MACRO_MANA_POTION"] = "마나 물약 매크로"
L["NOTE_MACRO_FOOD"] = "음식 매크로"
L["NOTE_MACRO_WATER"] = "물 매크로"
L["NOTE_MACRO_SOULSTONE"] = "영혼석 매크로"
L["NOTE_MACRO_POISONS"] = "독 매크로"
L["NOTE_MACRO_EXPLOSIVES"] = "폭발물 매크로"
L["NOTE_MACRO_FISHING_LURE"] = "낚시 미끼 매크로"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "부르기, 먹이 주기 또는 되살리기"
L["NOTE_PET_MEND_CLICK"] = "우클릭 또는 전투 중"
L["NOTE_HOLD_SHIFT"] = "Shift 누른 채"
L["NOTE_PET_FORCE_REVIVE"] = "강제 되살리기"
L["NOTE_HOLD_CONTROL"] = "Ctrl 누른 채"
L["NOTE_PET_DISMISS"] = "소환해제"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "창조"
L["NOTE_CREATE"] = "창조"
L["NOTE_RIGHT_CLICK_AGAIN"] = "다시 우클릭"
L["NOTE_CONJURE_LOWER_RANK"] = "낮은 레벨 창조"
L["NOTE_CREATE_LOWER_RANK"] = "낮은 레벨 창조"
L["NOTE_MAGE_TARGET_LEVEL"] =
	"레벨이 낮은 플레이어를 대상으로 지정하면 그 레벨에 맞게 창조합니다."
L["NOTE_WARLOCK_TARGET_LEVEL"] =
	"레벨이 낮은 플레이어를 대상으로 지정하면 그 레벨에 맞는 생명석을 창조합니다."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "보조장비에 바르기"
L["NOTE_APPLY_MAIN_HAND"] = "주장비에 바르기"
L["NOTE_OPEN_POISONS_WINDOW"] = "독 조제 창 열기"
L["NOTE_POISONS_REPLACED"] = "기존 독을 자동으로 교체합니다."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "붕대"
L["LABEL_EXPLOSIVE"] = "폭발물"
L["LABEL_FOOD"] = "음식"
L["LABEL_HEALTH_POTION"] = "치유 물약"
L["LABEL_HEALTHSTONE"] = "생명석"
L["LABEL_MANA_GEM"] = "마나 보석"
L["LABEL_MANA_POTION"] = "마나 물약"
L["LABEL_PET_FOOD"] = "소환수 음식"
L["LABEL_POISON"] = "독"
L["LABEL_SOULSTONE"] = "영혼석"
L["LABEL_WATER"] = "물"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "켜기/끄기"
L["MENU_OPEN"] = "열기"
L["MENU_CLOSE"] = "닫기"
L["MENU_CLICK_LEFT"] = "좌클릭"
L["MENU_CLICK_RIGHT"] = "우클릭"
L["MENU_CLICK_MIDDLE"] = "휠클릭"

-- The words on the right of a block's title.
L["MENU_ON"] = "켜짐"
L["MENU_OFF"] = "꺼짐"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "외 %d개"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "추가 기능"
L["MENU_FEATURE_COUNT_ON"] = "%d개 켜짐"
L["MENU_FEATURE_COUNT_OFF"] = "%d개 꺼짐"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "모든 주문의 원클릭 매크로를 항상 최신 상태로 유지합니다."
L["MENU_OPEN_SPELLBOOK"] = "향상된 마법책 열기"
L["MENU_CLOSE_SPELLBOOK"] = "향상된 마법책 닫기"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "가방에 소환수 먹이가 없습니다."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "%s 매크로"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "혼자"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "파티나 공격대에 속하지 않았을 때."
L["GROUP_CONTEXT_PARTY"] = "파티"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] = "파티에 속했을 때. 파티 찾기로 들어간 던전도 포함됩니다."
L["GROUP_CONTEXT_RAID"] = "공격대"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] = "공격대에 속했을 때. 전장의 공격대는 전장으로 칩니다."
L["GROUP_CONTEXT_BATTLEGROUND"] = "전장"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"전장이나 투기장 안에 있을 때. 어떤 그룹이든 상관없습니다."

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
	"음식 매크로에서 %s 기능을 사용할 레벨을 선택합니다. 모든 레벨, 레벨업 중일 때만, 또는 최고 레벨일 때만 중에서 고르세요. 아래 체크박스로 그룹을 선택합니다."
L["OPTIONS_MODE_CAPTION"] = "사용 시점"
L["OPTIONS_GROUPS_NONE"] = "아무것도 체크되지 않아 사용되지 않습니다."
L["LEVEL_FILTER_ANY"] = "모든 레벨에서"
L["LEVEL_FILTER_LEVELING"] = "레벨업 중일 때"
L["LEVEL_FILTER_MAX_LEVEL"] = "최고 레벨일 때"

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
L["INVENTORY_REPORT_TITLE"] = "보유량 보고서"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s 우편"
L["INVENTORY_REPORT_BAG"] = "%s 가방"
L["INVENTORY_REPORT_BANK"] = "%s 은행"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "합계"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"최고의 음식, 물, 물약, 생명석으로 자동 갱신되는 매크로, 재료와 탄약을 자동으로 구매하고 은행에 보관하는 보충 목록, 클릭 한 번으로 시전하는 빠진 버프, 낮은 주문 레벨 알림, 그리고 모든 주문의 마우스오버 매크로."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "향상된 마법책"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"모든 직업 주문에 대한 마우스오버, 커서, 자신 시전 매크로를 새 마법책 탭에서 클릭 한 번으로 만들며, 매크로 문법은 몰라도 됩니다. 레벨업하거나 주문을 배우거나 특성을 바꾸면 자동으로 갱신됩니다. 우클릭하면 주시 대상, 시전 중지, 자동 공격, 소환수 공격, 장신구를 추가할 수 있습니다."
L["SPELLBOOK_IS_OFF"] =
	"향상된 마법책이 꺼져 있습니다. 설정 > 애드온 > Good to Go > 향상된 마법책에서 켜세요."
L["SPELLBOOK_IN_COMBAT"] = "향상된 마법책은 전투가 끝나면 열립니다."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "환영 메시지 활성화"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "로그인 시 대화창에 환영 메시지를 출력합니다."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "미니맵 버튼 활성화"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "미니맵 버튼을 표시합니다."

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
L["OPTIONS_FEATURES_HEADER"] = "기능"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"파티나 공격대에서 내가 걸어 줄 수 있는 버프가 없는 사람을 모두 보여 주는 창을 표시합니다. 아이콘을 클릭하면 그 버프를 시전합니다."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"보충 목록에 따라 가방을 채워 두며, 상인에게서 구매하고 은행과 가방 사이에서 아이템을 옮기고, 물품이 부족해지면 알려 줍니다. 끄면 보충 목록 창을 포함해 이 모든 기능이 멈춥니다. 목록은 그대로 저장됩니다."
L["SWITCH_SPELLBOOK"] = "향상된 마법책 활성화"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"마법책에 탭을 추가하여 주문의 마우스오버, 커서, 자신 시전 매크로를 만들고, 레벨업하거나 주문을 배울 때마다 최신 상태로 유지합니다. 끄면 탭이 숨겨지고 갱신이 멈춥니다. 매크로를 삭제하지는 않으며, 삭제는 향상된 마법책 페이지의 매크로 삭제 버튼으로 합니다."
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"향상된 마법책을 끄시겠습니까? 마법책에서 탭이 사라지고, 이 기능이 만든 매크로는 레벨업하거나 주문을 배워도 더 이상 갱신되지 않습니다. 매크로가 삭제되지는 않습니다. 지금 모습 그대로 행동 단축바에 남습니다."
L["SWITCH_MACROS"] = "소모품 매크로 활성화"
L["SWITCH_MACROS_DESCRIPTION"] =
	"가방 내용이 바뀔 때마다 음식, 물, 물약 등 소모품 매크로가 가방 속 가장 좋은 아이템을 사용하도록 유지합니다. 끄면 갱신이 멈추고 모든 매크로가 마지막 상태로 남습니다. 매크로를 삭제하지는 않으며, 삭제하려면 소모품 매크로 페이지의 생성할 매크로에서 체크를 해제하세요."
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"소모품 매크로를 끄시겠습니까? 가방 내용이 바뀌어도 매크로가 갱신되지 않으므로, 이미 다 쓴 아이템을 버튼이 계속 사용하려 할 수 있습니다. 매크로가 삭제되지는 않습니다. 지금 모습 그대로 행동 단축바에 남습니다."
L["SWITCH_INVENTORY_REPORT"] = "보유량 보고서 활성화"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"아이템 툴팁에 가방, 은행, 우편함, 그리고 이 서버의 다른 캐릭터가 가진 개수를 추가합니다. 다른 애드온이 이미 이 개수를 표시한다면 끄세요."
L["SWITCH_READINESS_REPORT"] = "준비 보고서 활성화"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"전투 준비 확인이 시작될 때와 던전이나 공격대에 들어갈 때, 빠진 버프나 물약, 손상된 장비처럼 아직 해결해야 할 것을 나만 볼 수 있게 출력합니다. 준비가 끝났다면 아무것도 출력하지 않습니다."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Restocker 활성화"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "예시"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "초기화"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "위치 초기화"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "창을 처음 나타나는 위치로 되돌립니다."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"%s 기능이 꺼져 있어 이 설정은 사용되지 않습니다. 켜고 끄는 스위치는 %s 페이지에 있습니다."

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "메시지 전송 언어"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Good to Go가 다른 플레이어에게 귓속말할 때 쓰는 언어를 정합니다. 다른 언어를 고르면 직접 쓴 문구가 아닌 한 그 언어의 기본 문구로 바뀝니다."
L["WHISPER_TEXT"] = "귓속말 메시지"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "%s 초기화"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "이 귓속말을 전송 언어의 기본 문구로 되돌립니다."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Good to Go가 보내는 모든 귓속말에 붙어, 다른 플레이어가 애드온이 보낸 것임을 알 수 있게 합니다."
L["WHISPER_TOO_LONG"] = "너무 길어서 기본 문구가 대신 전송됩니다."
L["WHISPER_TEST"] = "나에게 테스트 전송"
L["WHISPER_TEST_DESCRIPTION"] =
	"예시를 나에게 귓속말로 보내, 다른 플레이어가 보는 모습 그대로 확인할 수 있습니다."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "이 애드온의 설정 인터페이스를 엽니다."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "보충 목록을 엽니다."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"이 애드온은 이 게임을 사랑하고 모두가 최대한 재미있게 즐기기를 바라는 플레이어들이 만들었습니다. 저희는 절대 후원을 요청하지 않습니다. 저희의 작업이 여러분의 게임을 조금이라도 더 좋게 만든다는 것이 가장 큰 보람입니다. 그렇다면 꼭 이야기를 들려주세요!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"더 많은 플레이어에게 다가갈 수 있도록 도와주실 수 있는 몇 가지 방법을 소개합니다."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• 피드백 공유: 버그를 발견하셨거나 아이디어가 있으신가요? Discord에서 알려 주세요. 여러분의 피드백은 애드온을 개선하는 데 도움이 되며, 풀 리퀘스트도 언제나 환영합니다."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• 친구에게 알리기: 이 애드온을 좋아할 만한 분을 알고 계신가요? 그분께 알려 주세요. 입소문은 더 많은 플레이어가 좋은 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• CurseForge에서 즐겨찾기: 아래 CurseForge 링크를 열고 로그인한 다음, Download 버튼 아래의 별을 클릭하세요. 즐겨찾기는 더 많은 플레이어가 이 애드온을 발견하는 데 도움이 됩니다."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• GitHub에서 스타 누르기: 아래 GitHub 링크를 열고 로그인한 다음, 오른쪽 위의 Star 버튼을 클릭하세요. 스타는 프로젝트가 더 많은 무료 개발자 도구를 이용할 자격을 얻는 데 도움이 됩니다."

L["OPTIONS_FEEDBACK"] = "피드백 및 지원"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "피드백 및 지원 링크"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "링크를 복사하려면 해당 상자를 클릭한 다음 Ctrl+A와 Ctrl+C를 누르세요."
L["OPTIONS_VERSION"] = "버전 %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "소모품 매크로"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go는 소모품마다 매크로를 하나씩 만들고 가방 내용이 바뀔 때마다 최신 상태로 유지하므로, 단축바의 버튼은 항상 지금 가진 가장 좋은 아이템을 사용합니다. 아래에서 만들 매크로를 고르세요. 각 매크로의 설정은 이 페이지 아래의 개별 페이지에 있습니다."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "행동 단축바"
L["OPTIONS_MACRO_NAMES"] = "버튼에 매크로 이름 표시"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Good to Go가 기본적으로 숨기는 매크로 이름 텍스트를 행동 단축바 버튼에 표시합니다."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "생성할 매크로"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Good to Go가 생성하고 관리할 매크로를 선택하세요. 매크로를 끄면 해당 매크로도 삭제됩니다. 매크로는 매크로 창의 일반 매크로 탭에 있으며, 바로 행동 단축바로 끌어다 놓을 수 있습니다."
L["OPTIONS_MACROS_WINDOW"] = "매크로 창"
L["OPTIONS_OPEN"] = "열기"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"게임의 매크로 창을 이 매크로들이 있는 일반 매크로 탭으로 엽니다."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] =
	"이 매크로를 생성하고 관리하며, 체크를 해제하면 삭제합니다."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "음식 및 음료"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"음식 및 물 매크로는 가진 것 중 가장 좋은 것을 먹고 마십니다. 이 설정은 무엇을 가장 좋은 것으로 칠지, 그리고 어떻게 먹고 마실지를 바꿉니다. 버프를 위해 쓰는 버프 음식과 두루마리는 버프 당번 아래에 각자의 페이지가 있습니다. 마법사는 우클릭으로 더 창조할 수 있으며, 레벨이 낮은 플레이어를 대상으로 지정하면 그 레벨에 맞게 창조합니다."
L["OPTIONS_FOOD_ORDER_HEADER"] = "먼저 먹을 음식"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"음식이나 음료 두 가지 중에서는 매크로가 더 많이 회복하는 쪽을 사용합니다. 아래 설정은 그 순서를 바꿉니다."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "포만감이 없을 때 버프 음식 먹기"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'"%s"이(가) 없는 동안 음식 매크로가 버프 음식을 가장 먼저 먹으므로, 회복하려고 먹을 때 버프도 함께 얻습니다. 끄면 버프 음식을 아껴 두었다가 버프 당번이 제안합니다. 가진 음식이 버프 음식뿐이면 예외입니다.'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "포만감 상태에서도 버프 음식 먹기"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'"%s"이(가) 있는 동안 음식 및 물 매크로가 버프 음식을 다른 음식과 똑같이 취급하여 가장 많이 회복하는 것을 먹습니다. 끄면 버프가 없어질 때까지 버프 음식을 아껴 둡니다. 가진 음식이 버프 음식뿐이면 예외입니다.'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "보호"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = "빠진 버프를 확인할 때 %s 유형을 포함합니다."

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "창조된 음식 및 물 먼저 사용"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'창조된 음식과 물은 비용이 들지 않고 접속을 종료하면 곧 사라지므로, 가방에 더 많이 회복하는 아이템이 있더라도 음식 및 물 매크로가 이를 가장 먼저 사용합니다. "포만감이 없을 때 버프 음식 먹기"를 켜 두면 "%s"이(가) 없는 동안에는 음식 매크로가 버프 음식을 먼저 먹습니다.'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"창조된 음식과 물을 먼저 사용할 레벨을 선택합니다. 모든 레벨, 레벨업 중일 때만, 또는 최고 레벨일 때만 중에서 고르세요. 아래 체크박스로 그룹을 선택합니다."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "보충 목록의 음식 및 물 나중에 사용"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"회복량이 같은 음식이나 음료가 둘 있으면, 음식 및 물 매크로가 보충 목록에 없는 것을 먼저 사용하고 Restocker가 구매한 것은 나중을 위해 남겨 둡니다."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "물약 및 마나 보석"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"치유 물약, 마나 물약, 마나 보석 매크로는 가진 것 중 가장 좋은 것을 사용하며, 다 떨어질 때를 위한 예비 아이템 2개도 넣어 둡니다. 긴 전투에서는 아이콘이 잘못된 아이템을 표시할 수 있지만, 클릭하면 항상 가방에 있는 가장 좋은 아이템을 사용합니다."
L["TAB_BANDAGES"] = "붕대"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"붕대 매크로는 응급치료 숙련도로 쓸 수 있는 붕대 중 가장 많이 치유하는 붕대를 사용합니다."
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "붕대를 매크로에서 빼려면 차단 목록에 추가하세요."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] =
	"트롤의 빠른 재생 설정은 음식 및 음료 페이지에 있습니다."
L["TAB_HEALTHSTONE"] = "생명석"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"생명석 매크로는 가장 좋은 생명석을 사용하며, 예비 생명석도 넣어 둡니다. 흑마법사는 우클릭으로 생명석을 만들고, 휠클릭으로 영혼의 샘을 만듭니다(배운 경우). 레벨이 낮은 플레이어를 대상으로 지정하면 그 레벨에 맞는 생명석을 만듭니다."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "치유 물약"
L["OPTIONS_POTIONS_USE_FOOD"] = "비전투 시 치유 물약 매크로에서 음식 사용"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"전투 중이 아닐 때 치유 물약 매크로는 가장 좋은 음식을 먹습니다. 전투 중에는 평소처럼 물약을 사용합니다. 소환수 음식과 창조 주문은 계속 음식 매크로가 담당합니다."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "부작용이 있는 물약 포함"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"치유 물약 매크로가 단점이 있는 물약도 사용하게 합니다. 예를 들어 회복 후 시간이 지나며 다시 피해를 주는 치유 물약입니다. 끄면 이런 물약은 제외합니다."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "마나 물약"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "룬 및 기타 마나 회복 아이템을 마나 보석 매크로에 추가"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"%s, %s, 그리고 마나 보석과 재사용 대기시간을 공유하는 다른 마나 회복 아이템도 마나 보석과 함께 우선순위를 매겨, 그중 하나가 가장 좋은 선택이거나 보석이 다 떨어졌을 때 마나 보석 매크로가 이를 사용합니다."
L["OPTIONS_POTIONS_USE_WATER"] = "비전투 시 마나 물약 매크로에서 물 사용"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"전투 중이 아닐 때 마나 물약 매크로는 가장 좋은 물을 마십니다. 전투 중에는 평소처럼 물약을 사용합니다. 창조 주문은 계속 물 매크로가 담당합니다."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"마나 물약 매크로가 단점이 있는 물약도 사용하게 합니다. 예를 들어 무작위 부작용이 있는 물약입니다. 끄면 이런 물약은 제외합니다."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "생명석을 치유 물약 매크로에 결합"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"가장 좋은 생명석을 치유 물약 매크로의 하단에 추가하여, 한 번 누르면 물약과 생명석을 모두 사용합니다."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "음식 버프 갱신 기준 시간"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'"%s" 효과와 소환수의 음식 버프의 남은 시간이 설정한 기준값보다 적으면 만료된 것으로 간주하여, 전투 전에 매크로가 새 버프를 제안합니다.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"버프가 만료되기 얼마 전부터 매크로가 새 버프를 제안할지 설정합니다."
L["REAPPLY_THRESHOLD_ONE"] = "1분"
L["REAPPLY_THRESHOLD_MANY"] = "%d분"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "소환수 음식 버프"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "음식 매크로로 소환수의 포만감을 유지하세요."
L["OPTIONS_USE_PET_BUFFS"] = "소환수 음식 버프 사용"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'투기장을 제외하고, 소환수에게 "%s" 버프가 없을 때 음식 매크로에 소환수 음식을 추가합니다.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "확인할 소환수 음식 유형 포함"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "먹이 주기로 소환수에게 줄 음식을 고르세요."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "제작 재료 피하기"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	"먹이 주기가 요리나 제작에 쓰이는 고기와 생선을 건너뜁니다."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"먹이 주기가 %s, %s처럼 요리나 제작에 쓰이는 고기와 생선을 건너뜁니다."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "폭발물"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"한쪽 클릭은 폭발물을 발밑에서 바로 터뜨리며, 대상이 근접 거리일 때 가장 좋습니다. 다른 클릭은 평소처럼 폭발물을 던집니다."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "클릭 할당"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"어떤 클릭으로 폭발물을 던지고 어떤 클릭으로 발밑에서 터뜨릴지 선택합니다."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "좌클릭 @player"
L["EXPLOSIVES_MODE_TOSS"] = "좌클릭 던지기"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "낚시 미끼"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"누를 때마다 빠진 다음 단계를 실행합니다. 낚시 장비를 착용하고, 낚시 음식을 먹은 뒤, 가장 좋은 미끼를 사용합니다."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "장비"
L["OPTIONS_FISHING_HEADER_FOOD"] = "음식"
L["OPTIONS_FISHING_HEADER_LURES"] = "미끼"
L["OPTIONS_FISHING_EQUIP_POLE"] = "낚싯대 착용"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"낚시 숙련도로 쓸 수 있는 가방 속 가장 좋은 낚싯대가 손에 든 것보다 나으면 착용합니다."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "바지 착용"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"가방에 있는 사용 가능한 낚시 바지 중 가장 좋은 것을 착용합니다. 지금 입은 바지보다 좋을 때만 바꿉니다."
L["OPTIONS_FISHING_EQUIP_HAT"] = "모자 착용"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"가방에 있는 사용 가능한 낚시 모자 중 가장 좋은 것을 착용합니다. 지금 쓴 모자보다 좋을 때만 바꿉니다."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "신발 착용"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"가방에 있는 사용 가능한 낚시 신발 중 가장 좋은 것을 착용합니다. 지금 신은 신발보다 좋을 때만 바꿉니다."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "장갑 착용"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] =
	"낚시 마법부여가 된 장갑을 가방에서 꺼내 착용합니다."
L["OPTIONS_FISHING_USE_FOOD"] = "효과가 없을 때 낚시 음식 먹기"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"음식의 낚시 포만감 보너스가 없을 때 가방 속 가장 좋은 낚시 음식을 먹습니다."
L["OPTIONS_FISHING_USE_LURE"] = "가장 좋은 미끼 사용"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"낚싯대에 미끼가 없으면 낚시 숙련도로 쓸 수 있는 가장 좋은 미끼를 바릅니다."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "직업 매크로"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"일부 직업만 쓰는 매크로의 설정입니다. 먹이 주기, 영혼석, 독 매크로는 소모품 매크로에서 켜세요. 모든 직업의 항목이 모든 캐릭터에 표시됩니다."

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "직업 옵션: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "종족 옵션: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"DruidMacroHelper 애드온이 필요합니다. 켜면 치유 물약, 마나 물약, 생명석 매크로가 변신을 풀고 아이템을 사용한 뒤, 확인란 옆에서 고른 곰 변신 또는 표범 변신으로 다시 변신시킵니다."
L["OPTIONS_DRUID_MACRO_HELPER"] = "DruidMacroHelper 사용"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"치유 물약, 마나 물약, 생명석 매크로가 변신을 풀고 아이템을 사용한 뒤 다시 변신시킵니다. DruidMacroHelper가 필요합니다."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"변신 매크로로 아이템을 사용한 뒤 복귀할 형태를 선택합니다."
L["DRUID_FORM_BEAR"] = "곰으로 복귀"
L["DRUID_FORM_CAT"] = "표범으로 복귀"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"독 매크로를 각 독 종류의 사용 가능한 최고 등급으로 유지합니다. 좌클릭은 보조장비에, 우클릭은 주장비에 바르며, 기존 독은 자동으로 교체됩니다."
L["OPTIONS_POISON_MAIN_HAND"] = "주장비 독 종류"
L["OPTIONS_POISON_OFF_HAND"] = "보조장비 독 종류"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"독 매크로를 우클릭할 때 주장비에 바를 독을 선택합니다."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"독 매크로를 좌클릭할 때 보조장비에 바를 독을 선택합니다."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] =
	"음식을 먹으려고 앉을 때 은신하여 남의 눈에 띄지 않고 쉽니다."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "먹을 때 은신 사용"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "음식을 먹으려고 앉을 때 %s 주문을 시전합니다."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "마실 때 은신 사용"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "물을 마시려고 앉을 때 %s 주문을 시전합니다."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"하나만 선택하세요. 먹기와 마시기는 동시에 할 수 있지만, 은신한 뒤에 먹거나 마시면 은신이 풀립니다."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"처치한 인간형 또는 언데드를 대상으로 지정하면, 재사용 대기 중이 아닐 때 매크로가 %s 주문을 시전하여 음식과 음료를 아낍니다. 시전할 수 없으면(시체가 너무 멀거나 주문이 재사용 대기 중이면) 평소처럼 먹거나 마십니다."
L["OPTIONS_CANNIBALIZE_EATING"] = "음식 대신 %s 사용"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"대상이 %s 주문을 사용할 수 있는 시체이고 주문이 재사용 대기 중이 아니면, 음식 매크로가 음식을 먹는 대신 이 주문을 시전합니다. 그 외에는 평소처럼 음식을 먹습니다."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "물 대신 %s 사용"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"대상이 %s 주문을 사용할 수 있는 시체이고 주문이 재사용 대기 중이 아니면, 물 매크로가 물을 마시는 대신 이 주문을 시전합니다. 그 외에는 평소처럼 물을 마십니다. 버프 음료가 여전히 먼저입니다."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s은(는) 음식을 먹을 수 없는 전투 중에도 생명력을 회복시킵니다. 음식 매크로는 전투 중에, 붕대 매크로는 전투 밖에서 이 주문을 시전하여 붕대를 아낄 수 있습니다."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "전투 중 음식 대신 %s 사용"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"음식을 먹을 수 없는 전투 중에는 음식 매크로가 대신 %s을(를) 시전합니다. 전투 밖에서는 평소처럼 음식을 먹습니다."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "전투 밖에서 붕대 대신 %s 사용"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"전투 밖에서 %s이(가) 재사용 대기 중이 아니면 붕대 매크로가 대신 이 주문을 시전하여 붕대를 아낍니다. 재사용 대기 중이거나 전투 중에는 평소처럼 붕대를 사용합니다."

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
L["TAB_IGNORE_LIST"] = "차단 목록"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"차단한 아이템은 어떤 매크로에서도 선택되지 않습니다. 음식, 물, 물약 등 무엇이든 해당됩니다. 전체 목록은 모든 캐릭터에 적용되고, 캐릭터 목록은 해당 캐릭터에만 적용됩니다. 미니맵 버튼을 우클릭하면 현재 가장 좋은 음식을 차단합니다."
L["OPTIONS_IGNORE_GLOBAL"] = "전체"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	"이 아이템을 전체 목록으로 옮겨 모든 캐릭터에서 차단합니다."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "가방에서 추가"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"가지고 있는 아이템 중 하나를 고르세요. 설정 인터페이스가 열리면 가방이 닫히므로, 아이템을 여기로 끌어다 놓는 대신 사용합니다."
L["OPTIONS_IGNORE_ADD_ID"] = "아이템 ID로 추가"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"아이템 ID를 입력하거나, 이 입력란이 선택된 상태에서 대화창의 아이템 링크를 Shift + 좌클릭하세요."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"아이템 ID를 입력하거나, 대화창의 아이템 링크를 Shift + 좌클릭하세요."
L["OPTIONS_IGNORE_REMOVE"] = "제거"
L["OPTIONS_IGNORE_EMPTY"] = "목록이 비어 있습니다."
L["OPTIONS_IGNORE_CLEAR"] = "목록 비우기"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"이 목록에서 모든 아이템을 제거합니다. 목록이 빈 캐릭터는 지금 플레이 중인 캐릭터가 아니면 왼쪽 목록에서 사라집니다."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "이 목록에서 모든 아이템을 제거할까요? 되돌릴 수 없습니다."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "ID 불러오는 중: %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"보충 목록에 따라 가방을 채워 두며, 상인에게서 구매하고 은행과 가방 사이에서 아이템을 옮기는 작업을 자동으로 처리합니다. 목록을 열려면 %s 명령어를 입력하세요."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "은행에서 열기"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "은행을 방문하면 보충 목록을 엽니다."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "상인 방문 시 열기"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "상인을 방문하면 보충 목록을 엽니다."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "알림"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] =
	"보충 목록의 물품이 부족할 때 언제 알림을 받을지 선택하세요."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "부족 기준"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"보충 목록에서 요청한 수량 중 이 비율보다 적게 가지고 있으면 부족, 하나도 없으면 다 떨어진 것으로 칩니다. 기준 이상인 아이템은 언급하지 않습니다."
L["OPTIONS_RESTOCKER_REMIND"] = "마을 보충 알림 사용"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"보충 목록에 부족하거나 다 떨어진 것이 있고 도시나 마을에 도착하거나 이미 그곳에 있는 상태로 접속했을 때 대화창에 알림을 표시합니다."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "상인 보충 알림 사용"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"상인 창을 닫을 때 아직 부족하거나 다 떨어진 것을 알려 줍니다."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "은행 보충 알림 사용"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"은행을 닫을 때 아직 부족하거나 다 떨어진 것을 알려 줍니다."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "예비 골드"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] =
	"상인에게서 구매할 때 절대 쓰지 않을 골드를 따로 남겨 둡니다."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "예비 골드 사용"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] =
	"여기서 따로 남겨 둔 골드는 보충에 절대 사용하지 않습니다."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] =
	"보충 후에도 항상 남겨 둘 골드 양을 설정합니다."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "대체 음식"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"상인이 보충 목록의 음식을 팔지 않으면, 그 상인이 파는 음식 중 회복량이 같은 다른 음식을 제안합니다."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "대체품 제안"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "%d개 미만 남았을 때"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "%d개 미만 남았을 때"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"빠진 음식이 이 수보다 적게 남았을 때만 묻습니다."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "대체품 항상 구매"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "묻지 않고 대체 음식을 구매합니다."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"상인이 보충 목록의 음식을 팔지 않을 때 회복량이 같은 다른 음식을 구매할지 묻습니다."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] =
	"이 상인은 %s 음식을 팔지 않습니다.\n\n대신 %s 구매할까요?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "구매"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "나중에"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "설정 > 애드온 > Good to Go > Restocker에도 있습니다."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "탄약 확인"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "%s 장착 중입니다.\n\n화살을 탄환으로 바꿀까요?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "%s 장착 중입니다.\n\n탄환을 화살로 바꿀까요?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "바꾸기"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "화살 유지"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "탄환 유지"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "바꾸면 여기서 %s 구매합니다."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"이 상인은 팔지 않습니다. 바꾸면 파는 다음 상인에게서 구매합니다."
L["RESTOCKER_AMMO_CHECK_BANK"] = "바꾸면 %s을(를) 은행에 넣고, 은행에 %s이(가) 있으면 꺼냅니다."
L["RESTOCKER_AMMO_CHECK_LATER"] = "바꾸면 다음 은행 방문 때 %s을(를) 은행에 넣습니다."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"알림을 한 줄로만 표시할지, 부족하거나 다 떨어진 아이템마다 한 줄씩 추가할지 선택합니다."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "알림 상세도"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "간단히"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "자세히"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "소리 재생"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"대화창이 바쁠 때를 위해 알림과 함께 경고음을 재생합니다."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] =
	"소리가 켜져 있든 꺼져 있든 이 소리를 지금 재생해 보세요."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "보충 목록 창"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "보충 목록이 자동으로 열릴 시점을 선택하세요."
L["RESTOCKER_RESET_LIST_POSITION"] = "보충 목록 위치"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "기본 물품 위치"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"이 서버에 있는 모든 캐릭터를 통틀어 아이템을 몇 개 가지고 있는지 해당 아이템의 툴팁에 표시합니다. 캐릭터로 접속하면 그 캐릭터의 가방이 추가됩니다. 은행과 우편함은 한 번씩 열면 추가됩니다."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "기록된 캐릭터"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "준비 보고서"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"전투 준비 확인이 시작될 때와 던전이나 공격대에 들어갈 때, 아직 해결해야 할 항목을 자신만 볼 수 있는 목록으로 출력하고, 준비가 되어 있으면 아무것도 출력하지 않습니다."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "준비 보고서 설정 초기화"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"이 페이지의 모든 체크박스와 두 기준값을 기본값으로 되돌립니다."
L["OPTIONS_READINESS_RESET_CONFIRM"] = "준비 보고서의 모든 설정을 기본값으로 초기화할까요?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "부족한 버프"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "부족한 아이템"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "캐릭터"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "전투 전에 걸려 있어야 할 버프입니다."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "챙겨 다녀야 할 소모품과 수리할 가치가 있는 장비입니다."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "잊기 쉬운 캐릭터 설정입니다."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"영약이 없으면 알려 줍니다. 영약 하나, 또는 전투 비약과 수호 비약 각 하나가 있으면 충족된 것으로 봅니다."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = '"%s" 버프가 없으면 알려 줍니다.'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'소환수에게 "%s" 버프가 없으면 알려 줍니다. 직업 매크로 페이지에서 소환수 음식 버프 사용을 켜야 하며, 소환수를 불러낸 상태여야 합니다.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"버프 당번의 두루마리 페이지에서 체크한 두루마리 유형 중 없는 두루마리 버프를 알려 줍니다."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"그룹 내 누구에게도 영혼석이 활성화되어 있지 않으면 알려 줍니다. 가방에 있는 영혼석은 인정하지 않습니다. 영혼석을 창조할 수 있는 흑마법사에게만 알려 줍니다."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"주장비 무기에 일시적인 강화 효과가 없으면 알려 줍니다. 어떤 강화든 인정하며, 파티에 주술사가 있으면 알리지 않습니다."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"보조장비 무기에 일시적인 강화 효과가 없으면 알려 줍니다. 어떤 강화든 인정합니다. 숫돌이나 무게추, 오일, 독, 주술사 무기 버프 모두 됩니다."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"주장비 무기에 일시적인 강화 효과가 부족하면 알려 줍니다. 도적과 주술사는 독이나 무기 강화 하나와 오일이나 숫돌 하나, 총 두 가지가 필요하고, 다른 직업은 아무것이나 하나면 됩니다."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"보조장비 무기에 일시적인 강화 효과가 부족하면 알려 줍니다. 도적은 독 하나와 오일이나 숫돌 하나, 총 두 가지가 필요하고, 다른 직업은 아무것이나 하나면 됩니다."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "곧 만료"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"Good to Go가 거는 버프뿐 아니라 곧 만료될 내 모든 버프를 알려 주며, 음식 및 음료 페이지의 음식 버프 갱신 기준 시간과는 별개입니다."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s분"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1분"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"버프가 만료되기 얼마 전부터 보고서에 표시할지 설정합니다."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"생명석을 하나도 가지고 있지 않으면 알려 줍니다. 부탁할 흑마법사가 그룹에 있거나, 자신이 흑마법사일 때만 알려 줍니다."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"마나 보석을 하나도 가지고 있지 않으면 알려 줍니다. 마나 보석을 창조할 수 있는 마법사에게만 알려 줍니다."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"전투 중에는 아무도 물약을 건네줄 수 없으므로, 치유 물약을 하나도 가지고 있지 않으면 알려 줍니다."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"마나 물약을 하나도 가지고 있지 않으면 알려 줍니다. 마나를 사용하는 직업으로 플레이할 때만 알려 줍니다."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	"현재 %s 숙련도로 사용할 수 있는 붕대를 하나도 가지고 있지 않으면 알려 줍니다."
L["OPTIONS_READINESS_DURABILITY"] = "손상된 장비"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"내구도가 이 값보다 낮은 착용 장비를 모두 링크하며, 장비별로 측정하므로 무기 하나만 부서져도 표시됩니다."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"장비의 내구도가 얼마나 떨어지면 보고서에 링크할지 설정합니다."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "현재 특성"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"특성 분배와 아직 사용하지 않은 포인트를 출력합니다."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "PvP 상태가 켜져 있으면 경고합니다."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "비전투용 장비 착용"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"승마 장비나 낚시 장비처럼 전투에 어울리지 않는 착용 장비를 링크합니다."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "주문 레벨 감시"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"그룹에서 시전자가 쓸 수 있는 것보다 낮은 레벨로 시전된 주문을 감시하고, 상급자에게 더 높은 레벨이 기다리고 있다고 알려 줍니다. 레벨이 낮은 플레이어에게 거는 버프처럼 게임이 스스로 낮추는 레벨은 절대 알리지 않습니다."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s은(는) 주문 레벨 감시와 같은 일을 하므로 Good to Go가 껐습니다. UI를 다시 불러오면 전환됩니다. 그때까지는 %s만 귓속말을 보냅니다."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "레벨 %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s 님이 "Opt Out"이라고 귓속말을 보내서 이제 주문 레벨 감시가 이 플레이어를 제외합니다. 되돌리려면 설정 > 애드온 > Good to Go > 주문 레벨 감시 > 제외한 플레이어를 여세요.'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"%s을(를) 시전했습니다. %s은(는) %d레벨부터 배울 수 있습니다. 상급자를 찾아가거나 행동 단축바를 갱신하세요."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] =
	"소환수 %s이(가) %s을(를) 시전했습니다. %s은(는) 소환수 %d레벨부터 배울 수 있습니다."
L["RANK_WATCH_PRINT_SELF_DEMON"] =
	"내 %s이(가) %s을(를) 시전했습니다. %s은(는) %d레벨부터 배울 수 있습니다."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] =
	"%s 님이 %s을(를) 시전했습니다. 이 플레이어는 %s을(를) %d레벨부터 배울 수 있습니다."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] =
	"%s 님의 소환수 %s이(가) %s을(를) 시전했습니다. 이 소환수는 %s을(를) 소환수 %d레벨부터 배울 수 있습니다."
L["RANK_WATCH_PRINT_OTHER_DEMON"] =
	"%s 님의 %s이(가) %s을(를) 시전했습니다. 이 악마는 %s을(를) %d레벨부터 배울 수 있습니다."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "귓속말은 %s 님이 보냅니다."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "주문 레벨 감시 활성화"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"누군가 배울 수 있는 것보다 낮은 레벨로 주문을 시전하면 나에게 알려 주고 그룹원에게 귓속말을 보내, 상급자를 찾아가도록 알려 줍니다."

L["RANK_WATCH_MESSAGES_HEADER"] = "알림"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] =
	"주문 레벨 감시가 낮은 레벨을 시전한 플레이어에게 알리는 방법입니다."
L["RANK_WATCH_WHISPER"] = "그룹원에게 귓속말"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"낮은 레벨을 시전한 그룹원에게 귓속말을 보냅니다. 그룹에서 여러 명이 주문 레벨 감시나 Rank Sentinel을 사용하면 그중 한 명만 귓속말을 보냅니다."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"낮은 레벨을 시전한 그룹원에게 Good to Go가 보낼 귓속말을 정합니다. {spell}은 시전한 주문과 레벨로, {level}은 상위 레벨을 배울 수 있는 레벨로 바뀝니다. 비워 두면 귓속말을 보내지 않습니다."
L["RANK_WATCH_TIP_TOKENS"] = "토큰: %s 시전한 주문과 레벨, %s 상위 레벨을 배울 수 있는 레벨"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "소환수 귓속말"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"소환수가 낮은 레벨을 시전한 사냥꾼에게 Good to Go가 보낼 귓속말을 정합니다. {pet}은 소환수 이름으로, {spell}은 시전한 주문과 레벨로, {level}은 상위 레벨을 배울 수 있는 소환수 레벨로 바뀝니다. 비워 두면 귓속말을 보내지 않습니다."
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"토큰: %s 소환수 이름, %s 주문과 레벨, %s 상위 레벨을 배울 수 있는 소환수 레벨"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "악마 귓속말"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"악마가 낮은 레벨을 시전한 흑마법사에게 Good to Go가 보낼 귓속말을 정합니다. {pet}은 임프 같은 악마 종류로, {spell}은 시전한 주문과 레벨로, {level}은 상위 레벨을 배울 수 있는 레벨로 바뀝니다. 비워 두면 귓속말을 보내지 않습니다."
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"토큰: %s 악마 종류, %s 주문과 레벨, %s 상위 레벨을 배울 수 있는 레벨"
L["RANK_WATCH_PRINT"] = "그룹원의 낮은 레벨 출력"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"그룹원의 낮은 레벨을 대화창에 출력합니다. 내 낮은 레벨은 항상 출력됩니다."
L["RANK_WATCH_GRACE_HEADER"] = "유예 기간"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"시전자의 레벨이 새 주문 레벨의 습득 레벨을 이 값만큼 넘어서기 전까지는 알리지 않으므로, 막 도달해 아직 배울 시간이 없었던 레벨 때문에 알림을 받는 사람이 없습니다."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "최고 레벨 유예 기간"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"최고 레벨 캐릭터의 경우, 최고 레벨과 이 값 이내로 차이 나는 레벨에서 배우는 주문 레벨은 알리지 않습니다. 0이면 배울 수 있는 모든 주문 레벨을 알립니다."
L["RANK_WATCH_GRACE_LEVELING"] = "레벨업 중 유예 기간"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"아직 레벨업 중인 캐릭터의 경우, 자기 레벨과 이 값 이내로 차이 나는 레벨에서 배우는 주문 레벨은 알리지 않아 상급자를 찾아갈 시간을 줍니다."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1레벨"
L["RANK_WATCH_GRACE_LEVELS"] = "%d레벨"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "수신 거부 안내"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'한 세션에서 플레이어에게 두 번째 주문 레벨 팁을 보낸 직후 Good to Go가 보낼 귓속말을 정합니다. "Opt Out"이라고 답장하라고 알려 주세요. 비워 두면 안내를 보내지 않습니다.'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "수신 거부 답장"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'"Opt Out"이라고 귓속말한 그룹원에게 Good to Go가 보낼 답장을 정합니다. 비워 두면 답장을 보내지 않습니다.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'주문 레벨 감시가 한 세션에서 같은 사람에게 두 번째로 귓속말을 보내면, 이어서 수신 거부 방법을 알려 줍니다. 그 사람이 내 그룹에 있는 동안 "Opt Out"이라고 귓속말하면 제외한 플레이어에 추가되고, 확인 답장이 나가며, 다시는 나에게서 주문 레벨 알림을 받지 않습니다. 직접 누군가를 제외하려면 대상으로 지정하고 %s를 입력하세요.'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "지금 그룹을 위해 누가 귓속말을 보내나요? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "나입니다."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s 님이 보내므로, 나는 출력만 봅니다."
L["RANK_WATCH_WHISPERER_NONE"] = "없음. 그룹원에게 귓속말이 꺼져 있습니다."

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "레벨업 시 기술 알림"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"레벨이 오르면 직업 상급자나 직업 퀘스트로 새로 배울 수 있는 기술을 채팅에 나열하며, 각각 마우스를 올려 볼 수 있는 링크로 표시됩니다."
L["SWITCH_ABILITY_ALERTS"] = "레벨업 시 기술 알림 사용"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"레벨이 오르면 직업 상급자나 직업 퀘스트로 새로 배울 수 있는 기술을 채팅에 나열합니다."
L["RANK_WATCH_LEVEL_UP_PAST"] = "건너뛴 기술 포함"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] =
	"이전 레벨에서 아직 배우지 않은 기술을 한 줄로 추가합니다."
L["RANK_WATCH_LEVEL_UP_PET"] = "소환수 기술 포함"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"새 레벨에서 배울 수 있는 사냥꾼의 야수 조련사 기술이나 흑마법사의 악마 훈련사 마법서를 추가합니다."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "건너뛴 소환수 기술 포함"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"이전 레벨에서 아직 배우지 않은 야수 조련사 기술을 한 줄로 추가합니다. 사냥꾼 전용입니다. 흑마법사는 이 줄이 표시되지 않습니다. 악마가 소환되어 있지 않으면 어떤 마법서를 배웠는지 게임이 알려주지 않기 때문입니다."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "제외한 플레이어"
L["RANK_WATCH_IGNORED_DESCRIPTION"] =
	"주문 레벨 감시는 이 플레이어들에 대해 절대 알리지 않습니다."
L["RANK_WATCH_IGNORED_NONE"] = "아직 없습니다."
L["RANK_WATCH_IGNORED_REMOVE"] = "제외 해제"
L["RANK_WATCH_IGNORE_TARGET"] = "대상 제외"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "대상으로 지정한 플레이어를 목록에 추가합니다."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "내 대상"
L["RANK_WATCH_IGNORE_ADDED"] = "이제 주문 레벨 감시가 %s 님을 제외합니다."
L["RANK_WATCH_IGNORE_REMOVED"] = "이제 주문 레벨 감시가 %s 님을 다시 알립니다."
L["RANK_WATCH_IGNORE_NOT_FOUND"] =
	"%s 님을 찾을 수 없습니다. 그룹을 맺거나 대상으로 지정한 다음 다시 시도하세요."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "플레이어를 대상으로 지정하거나 %s을(를) 입력하세요."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore 이름"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"주문 레벨 감시가 그 플레이어를 더 이상 알리지 않습니다. 이름을 생략하면 대상을 제외합니다."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"주문 레벨 감시가 알리는 주문 레벨을 직업별로 보여 줍니다. 일부러 낮춰 쓰는 레벨은 체크를 해제하면 주문 레벨 감시가 알리지 않습니다. 모든 능력이 표시됩니다. 치유, 특성, 불태우기 레벨 1처럼 주문 레벨 감시가 기본적으로 감시하지 않는 능력은 체크가 해제된 상태로 시작합니다. 능력의 가장 높은 레벨은 그 위가 없으므로 회색으로 표시됩니다."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (요구 레벨 %d)"
L["RANK_WATCH_RANK_DESCRIPTION"] = "더 높은 레벨을 배울 수 있으면 이 레벨을 알립니다."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "가장 높은 레벨입니다. 그 위가 없으므로 알리지 않습니다."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "%s 소환수"
L["RANK_WATCH_TRACK_ALL"] = "모두 체크"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "이 페이지에서 최고 레벨보다 낮은 모든 레벨을 알립니다."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "%s 페이지에서 최고 레벨보다 낮은 모든 레벨을 알릴까요?"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "%s 페이지의 모든 레벨 알림을 끌까요?"
L["RANK_WATCH_TRACK_NONE"] = "모두 체크 해제"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "이 페이지의 모든 레벨을 더 이상 알리지 않습니다."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = '"%s" 이름의 목록이 이미 있습니다.'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "ID %d인 아이템 없음"
L["RESTOCKER_DISABLED"] =
	"Restocker가 꺼져 있습니다. 설정 > 애드온 > Good to Go > Restocker에서 켜세요."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = '"%s"(이)라는 보충 목록이 없습니다.'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"보충이 완료되었습니다. 상인이나 은행을 열 때 Shift를 누르고 있으면 보충을 건너뜁니다. 보충 목록을 편집하려면 %s 명령어를 입력하세요."
L["RESTOCKER_COMPLETE_SHORT"] = "보충이 완료되었습니다."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "보충이 중단되었습니다. 가방과 은행이 모두 가득 찼습니다."
L["RESTOCKER_STOPPED_BANK_FULL"] =
	"보충이 중단되었습니다. 은행이 가득 찼습니다. 칸을 비우고 다시 여세요."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"보충이 중단되었습니다. 가방이 가득 찼습니다. 칸을 비우고 은행을 다시 여세요."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "보충이 중단되었습니다. 더 이상 진행할 수 없습니다."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "보충이 중단되었습니다. %s을(를) 옮기지 못했습니다."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (초과분)"
L["RESTOCKER_STOPPED_ERROR"] = "오류로 보충이 중단되었습니다. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"이 상인은 독에 필요한 재료를 전부 취급하지는 않습니다. 재료 구매를 모두 건너뜁니다."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "마을에 있는 동안 잊지 말고 보충하세요! %s"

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
L["RESTOCKER_SHORT_BUY"] = "아이템 %d개 부족, %d개 구매 예정."
L["RESTOCKER_SHORT_ONE_BUY"] = "아이템 1개 부족, 1개 구매 예정."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "아이템 %d개 부족. 구매가 꺼져 있습니다."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "아이템 1개 부족. 구매가 꺼져 있습니다."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "부족한 아이템"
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
L["RESTOCKER_LOW_ONE"] = "아이템 1종이 부족합니다."
L["RESTOCKER_LOW_MANY"] = "아이템 %d종이 부족합니다."
L["RESTOCKER_OUT_ONE"] = "아이템 1종이 다 떨어졌습니다."
L["RESTOCKER_OUT_MANY"] = "아이템 %d종이 다 떨어졌습니다."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "아이템 1종이 다 떨어졌고, %d종이 부족합니다."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "아이템 %d종이 다 떨어졌고, %d종이 부족합니다."
L["RESTOCKER_STILL_LOW_ONE"] = "아직 아이템 1종이 부족합니다."
L["RESTOCKER_STILL_LOW_MANY"] = "아직 아이템 %d종이 부족합니다."
L["RESTOCKER_STILL_OUT_ONE"] = "아직 아이템 1종이 다 떨어진 상태입니다."
L["RESTOCKER_STILL_OUT_MANY"] = "아직 아이템 %d종이 다 떨어진 상태입니다."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "아직 아이템 1종이 다 떨어졌고, %d종이 부족합니다."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "아직 아이템 %d종이 다 떨어졌고, %d종이 부족합니다."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "보충 목록이 업그레이드되었습니다."
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d에서 %s x%d(으)로 업그레이드되었습니다."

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
L["RESTOCKER_RESTOCKED_ONE"] = "보충 주문 1건을 완료했습니다."
L["RESTOCKER_RESTOCKED_MANY"] = "보충 주문 %d건을 완료했습니다."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "보충 주문 1건을 일부만 채웠습니다."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "보충 주문 %d건을 일부만 채웠습니다."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "%s을(를) %s에 구매했습니다."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "모든 아이템을 구매하기 전에 가방이 가득 찼습니다."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "보충을 마치기에 골드가 부족합니다."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"골드가 따로 남겨 둔 예비 골드인 %s 미만이라 아무것도 구매하지 않았습니다. 설정 > 애드온 > Good to Go > Restocker에서 변경하세요."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "보충 목록 명령어"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[이름]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "해당 이름의 목록을 추가합니다."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "해당 이름의 목록을 삭제합니다."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] =
	'알 수 없는 Restocker 명령어 "%s"입니다. 목록을 보려면 %s을(를) 입력하세요.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "현재 목록의 이름을 해당 이름으로 바꿉니다."
L["RESTOCKER_HELP_PROFILE_COPY"] =
	"확인을 거친 뒤 현재 목록을 해당 이름의 목록 복사본으로 바꿉니다."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"%s의 모든 내용을 %s의 복사본으로 바꿀까요? 되돌릴 수 없습니다."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%2$s도 %1$s 목록을 사용 중입니다."
L["RESTOCKER_REPLACE"] = "바꾸기"
L["RESTOCKER_HELP_PROFILE_USE"] = "이 캐릭터가 해당 이름의 목록을 사용하도록 전환합니다."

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
L["STARTER_POPUP_TITLE"] = "기본 물품"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "완료"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "아직 직업과 레벨에 맞게 추가할 것이 없습니다."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"직업에 맞는 기본 물품 몇 가지를 보충 목록에 추가해 두었습니다. 원하지 않는 항목은 체크를 해제하세요."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"보충 목록이 비어 있으니, 시작할 수 있도록 아이템을 몇 가지 추가해 봅시다."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "계속 채워 둘 기본 물품을 고르세요."
L["STARTER_POPUP_INTRO_HOW"] =
	"체크한 항목은 상인이나 은행을 열 때마다 자동으로 보충됩니다. 대부분의 기본 물품은 레벨이 오르면 스스로 상위 등급으로 바뀌므로, 항상 구할 수 있는 가장 좋은 물건을 갖게 됩니다."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"%s 명령어를 입력하면 언제든지 이 목록을 조정하거나 아이템을 더 추가할 수 있습니다."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "음식 및 물"
L["STARTER_POPUP_FOOD_HEADER"] = "음식"
L["STARTER_POPUP_AMMO_HEADER"] = "탄약"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "탄환"
L["STARTER_POPUP_ARROWS"] = "화살"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "재료 및 도구"
L["STARTER_POPUP_POISONS_HEADER"] = "독"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"%s 직업이라면 완성된 독을 목록에 추가하세요. 재료를 모두 취급하는 상인이라면 어디서든 Good to Go가 재료를 자동으로 구매합니다."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"%s을(를) 보충 목록에 추가하고, 가방에 %d개를 유지하며 레벨에 맞춰 상위 등급으로 바꿔 줍니다."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] =
	"%s을(를) 보충 목록에 추가하고 가방에 %d개를 유지합니다."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1묶음"
L["STARTER_POPUP_STACK_MANY"] = "%d묶음"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "계속 채워 둘 묶음 수를 정하며, 한 묶음은 %d개입니다."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"계속 채워 둘 개수를 정하며, 이 아이템은 겹쳐지지 않으므로 하나당 가방 한 칸을 차지합니다."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "보충 목록"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "아이템 필터..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "지우기"
L["RESTOCKER_ADD_BUTTON"] = "추가"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "기본 물품 고르기"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"직업과 레벨에 맞는 기본 물품을 고르세요. 음식, 물, 탄약, 독, 재료가 있습니다. 체크하면 이 목록에 추가되고, 체크를 해제하면 제거됩니다."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "아이템 추가"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"가방에서 아이템을 끌어다 여기나 이 창의 아무 곳에나 놓거나, 아이템 ID를 입력하고 Enter를 누르세요."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "아이템 놓기 또는 ID 입력"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "대신 ID를 입력하세요."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "이미 이 목록에 있습니다."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "가방에서 아이템 추가"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"가방에 있지만 아직 이 목록에 없는 모든 아이템으로, 바로 추가할 수 있습니다."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "가방에 있는 모든 아이템이 이미 이 목록에 있습니다."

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
L["RESTOCKER_PROFILE_LABEL"] = "목록"
L["RESTOCKER_PROFILE_TOOLTIP"] = "이 캐릭터가 사용할 보충 목록을 다른 목록으로 바꿉니다."
L["RESTOCKER_USED_BY"] = "사용 중: %s"
L["RESTOCKER_MANAGE"] = "목록 관리"
L["RESTOCKER_MANAGE_TOOLTIP"] =
	"새 목록을 시작하거나, 이 목록을 복사하거나 이름을 바꾸거나 삭제할 수 있습니다."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "새 목록"
L["RESTOCKER_MANAGE_COPY"] = "이 목록을 새 목록으로 복사"
L["RESTOCKER_RENAME_PROFILE"] = "이 목록 이름 바꾸기"
L["RESTOCKER_MANAGE_DELETE"] = "이 목록 삭제"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "사용 중: %d명"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s 복사본"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "이름 바꾸기"
L["RESTOCKER_RENAME_TOOLTIP"] =
	"이 목록을 사용하는 모든 캐릭터에서 이 목록의 이름을 바꿉니다."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "이 목록을 정말 삭제하시겠습니까?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] =
	"%s도 이 목록을 사용 중이며, 다음 접속 시 같은 이름의 빈 목록으로 시작하게 됩니다."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s도 이 목록을 사용 중이며, 다음 접속 시 각자 같은 이름의 빈 목록으로 시작하게 됩니다."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "이 캐릭터는 %s 목록으로 전환됩니다."
L["RESTOCKER_DELETE_LIST_LAST"] =
	"남은 목록이 이것뿐이므로, 이 캐릭터는 새로운 빈 목록으로 시작합니다."
L["RESTOCKER_DELETE_LIST_FINAL"] = "되돌릴 수 없습니다."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "레벨에 맞춰 업그레이드"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"레벨이 오르면 Good to Go가 음식, 물, 탄약, 독, 물약, 두루마리, 직업 재료를 더 좋은 아이템으로 업그레이드하도록 허용합니다."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "업그레이드"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "아이템"
L["RESTOCKER_COLUMN_WITHDRAW"] = "꺼내기"
L["RESTOCKER_COLUMN_DEPOSIT"] = "보관"
L["RESTOCKER_COLUMN_REPUTATION"] = "평판"
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "유지"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "표시된 모든 아이템에 설정"
L["RESTOCKER_BULK_ON"] = "켜기"
L["RESTOCKER_BULK_OFF"] = "끄기"
L["RESTOCKER_BULK_SHOWN"] = "%d개 표시됨"

L["RESTOCKER_GROUP_OTHER"] = "미분류"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "신규"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "모든 아이템"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "아직 이 목록에 아무것도 없습니다"
L["RESTOCKER_EMPTY_BODY"] =
	"음식, 물, 직업 재료 같은 기본 물품을 고르거나, 위 메뉴에서 가방에 있는 아이템을 무엇이든 추가하세요. 이 목록에 있는 아이템은 자동으로 계속 채워지거나 은행에 보관되므로 가방이 깔끔하게 유지됩니다."
L["RESTOCKER_EMPTY_DROP_HINT"] = "이 창의 아무 곳에나 아이템을 끌어다 놓아도 추가됩니다."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "다른 캐릭터에 이미 목록이 있나요? 아래의 목록에서 고르세요."
L["RESTOCKER_NO_MATCH_FILTER"] = "이 목록에 필터와 일치하는 항목이 없습니다."
L["RESTOCKER_NO_MATCH_GROUP"] = "이 분류에 남은 항목이 없습니다."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "%s을(를) 제거했습니다."
L["RESTOCKER_UNDO"] = "되돌리기"
L["RESTOCKER_UNDO_TOOLTIP"] = "목록에 이 아이템 다시 추가"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "보충 목록에서 이 아이템 제거"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "목록이 바뀌기 전까지 해당 줄에서 되돌릴 수 있습니다."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "가방에 유지"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	"가방에 유지할 개수입니다. 가방에 이보다 적게 있으면 숫자가 노란색이 되며, 보관이 켜진 상태에서 0이면 전부 은행으로 보냅니다."
L["RESTOCKER_BUY_LABEL"] = "구매"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "상인에게서 구매"
L["RESTOCKER_BUY_TOOLTIP_BODY"] = "상인 창이 열려 있을 때 상인에게서 필요한 수량을 구매합니다."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "여분"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "여분 구매"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"상인이 가진 이 아이템의 한정 재고, 즉 조금씩 천천히 다시 채워지는 상품을 유지 개수를 넘더라도 모두 구매합니다."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "은행에 보관"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"은행이 열려 있을 때 초과분을 은행에 보관하며, 유지 열이 0이면 전부 보관합니다."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "은행에서 꺼내기"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "은행이 열려 있을 때 필요한 아이템을 은행에서 꺼냅니다."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] =
	"은행이나 길드 은행이 열려 있을 때 필요한 아이템을 그곳에서 꺼냅니다."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "길드 은행에서 %s을(를) 꺼냈습니다."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% 할인"
L["RESTOCKER_REPUTATION_ANY"] = "무관"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "필요한 상인 평판"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Good to Go가 상인에게서 구매하는 데 필요한 평판 단계를 설정합니다. 평판 단계마다 가격도 할인됩니다(%s 5%%, %s 10%%, %s 15%%, %s 20%%). 대시(-)로 표시되면 어느 상인에게서나 구매합니다."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	"이 아이템은 구매가 꺼져 있어 여분으로 구매할 것이 없습니다."
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	"이 아이템은 구매가 꺼져 있어 평판 단계가 적용되지 않습니다."
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "이 아이템에는 업그레이드할 상위 등급이 없습니다."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] =
	"버프 음식은 자동으로 업그레이드되지 않으므로 선택한 버프가 그대로 유지됩니다."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go로 대체되는 %s을(를) Good to Go가 꺼 두었습니다. 기존 애드온이 더 이상 실행되지 않도록 지금 UI를 다시 불러올까요?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "지금 다시 불러오기"
L["POPUP_REPLACED_LATER"] = "나중에"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] =
	"{old} 애드온은 이제 {new}에 포함되었습니다. 모든 설정을 옮겨 왔으며, {old} 애드온은 비활성화되었습니다."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} 애드온은 이제 {new}에 포함되어 있으므로 다시 비활성화되었습니다."
L["HANDOVER_RELOAD"] = "지금 다시 불러와서 마무리할까요?"
L["HANDOVER_RELOAD_NOW"] = "지금 다시 불러오기"
L["HANDOVER_LATER"] = "나중에"
L["HANDOVER_INSTALL"] =
	"{old} 애드온은 이제 {new}에 포함되었습니다. 계속 업데이트를 받으려면 {new} 애드온을 설치하세요."
L["HANDOVER_COPY_HINT"] = "{keys} 키를 눌러 링크를 복사하세요."
L["HANDOVER_OKAY"] = "확인"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "그룹 버프"
L["RANK_WATCH_TRACKED_HEADER"] = "알릴 주문 레벨"
L["TRACKED_SPELL_PENDING"] = "주문 #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "버프 당번"
L["BUFF_DUTY_DESCRIPTION"] =
	"내 버프가 빠진 사람을 보여 줍니다. 아이콘을 클릭하면 시전합니다."
L["BUFF_DUTY_ENABLE"] = "버프 당번 활성화"
L["BUFF_DUTY_NO_BUFFS"] =
	"당신의 직업에는 이 목록에 있는 버프가 없으므로 이 캐릭터에서는 창이 표시되지 않습니다."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "표시 조건"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "창이 나타날 때를 선택합니다."
L["BUFF_DUTY_WHEN_NONE"] = "아무것도 체크되지 않아 창이 표시되지 않습니다."
L["BUFF_DUTY_AURAS_HIDDEN"] =
	"버프 당번은 이곳에서 버프를 볼 수 없습니다. 이 지역에서는 게임이 애드온에게 버프를 숨깁니다."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"창을 표시할 곳을 정합니다. 어디서나, 또는 던전이나 공격대 같은 인스턴스 안에서만 중에서 고르세요."
L["BUFF_DUTY_WHERE_ALWAYS"] = "어디서나"
L["BUFF_DUTY_WHERE_INSTANCE"] = "인스턴스 안"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "이 직업들로 플레이할 때 창을 표시합니다."
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "이 직업으로 플레이할 때 창을 표시합니다."
L["BUFF_DUTY_HEADER"] = "창"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] =
	"창을 놓아 둔 자리에 두거나, 전투 중에는 방해되지 않게 치워 둡니다."
L["BUFF_DUTY_LOCK"] = "창 잠금"
L["BUFF_DUTY_LOCK_DESCRIPTION"] =
	"창이 움직이지 않도록 고정합니다. 잠금을 해제하면 창의 아무 곳이나 끌어서 옮길 수 있습니다."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "전투 중 숨기기"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"전투 중에는 창을 숨깁니다. 전투 중에는 목록을 갱신할 수 없으므로, 창을 표시해 두면 전투가 끝날 때까지 마지막 상태가 유지됩니다."
L["BUFF_DUTY_SHOW_HEADER"] = "창에 표시"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "자신의 버프를 창에 추가합니다."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"그룹에 버프를 요청하고, 대상과 버프를 준 낯선 사람을 창에 추가합니다."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "보답하기"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"최근 당신에게 버프를 준 낯선 사람과 그들에게 돌려줄 수 있는 버프를 보여 줍니다. 아이콘을 우클릭하면 해당 플레이어를 목록에서 제외합니다."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "PvP 활성 플레이어 버프"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"버프 당번이 PvP가 활성화된 플레이어에게 버프를 걸 수 있게 하며, 이 경우 당신도 PvP가 활성화됩니다. 끄면 당신의 PvP가 꺼져 있는 동안 그들과 그들에게 닿는 파티 버프를 건너뛰고 대화창으로 알려 줍니다."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] =
	"낯선 사람이 마지막 버프 후 목록에 남아 있는 시간을 설정합니다."
L["BUFF_DUTY_TARGET_ENABLE"] = "내 대상"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"대상이 그룹 외부의 플레이어이고 당신이 줄 수 있는 버프가 빠져 있으면 대상을 보여 줍니다."
L["BUFF_DUTY_TARGET_NPCS"] = "NPC 포함"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"대상으로 잡은 우호적 NPC(퀘스트의 부상병 등)도 당신이 줄 수 있는 버프와 함께 보여 줍니다."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "50% 미만 시 갱신"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	"대상의 버프가 지속시간의 절반만 남으면 다시 제안합니다. 끄면 대상의 버프는 그룹 버프 갱신 기준 시간을 따릅니다."
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "대상에게 버프 요청"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"대상이 당신에게 없는 버프를 줄 수 있으면 그 아래 요청 줄에 표시합니다. 클릭하거나 다음 버프 시전 키를 누르면 정중하게 귓속말로 요청합니다. 같은 버프는 한 사람에게 5분에 한 번만 요청합니다."
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"요청 줄에서 대상에게 버프를 요청할 때 Good to Go가 보낼 귓속말을 설정합니다. {name}은 대상의 이름, {spells}는 요청하는 버프로 바뀝니다. 비워 두면 귓속말을 보내지 않습니다."
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "토큰: %s 대상 이름, %s 버프"
L["BUFF_DUTY_ASK_OTHERS"] = "버프 요청"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"창에 버프 요청 줄을 추가합니다. 파티에 필요한 공격대 버프와 각 버프가 필요한 인원 수를 보여 줍니다. 좌클릭하면 누구에게 없는지 보고 요청할 수 있고, 우클릭하면 그 버프를 걸 수 있는 플레이어에게 귓속말을 보냅니다."
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	"버프 요청에서 버프를 우클릭할 때, 그 버프를 걸 수 있는 플레이어에게 Good to Go가 보낼 귓속말을 정합니다. {names}은 버프가 없는 플레이어 이름이나 인원 수로, {spell}은 버프로 바뀝니다. 비워 두면 귓속말을 보내지 않습니다."
L["BUFF_DUTY_ASK_TOKENS"] = "토큰: %s 버프가 없는 플레이어 또는 인원 수, %s 버프"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "갱신"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "버프가 사라지기 전에 다시 제안합니다."
L["BUFF_DUTY_REFRESH"] = "갱신 기준 시간"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "그룹 버프 갱신 기준 시간"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"버프의 남은 시간이 얼마 이하가 되면 누락으로 간주할지 설정하여, 버프가 사라지기 전에 다시 걸 수 있게 합니다. 지속시간이 이 값 이하인 버프는 사라진 뒤에만 누락으로 간주합니다."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "방어 전담으로 간주"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"자신의 역할이 없는 대상 중 누가 방어 전담에게 제공하는 버프(가시 등)를 받을지 정합니다."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"이 직업의 플레이어를 언제 방어 전담으로 간주할지 설정합니다. 플레이어에게 방어 전담이나 치유 전담 역할이 있으면 항상 그 역할이 우선합니다."
L["BUFF_DUTY_TANKS_PETS"] = "소환수"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"소환수를 언제 방어 전담으로 간주할지 설정합니다. 소환수는 모두에게 제공하는 버프도 받습니다."
L["BUFF_DUTY_TANKS_NEVER"] = "안 함"
L["BUFF_DUTY_TANKS_SOLO"] = "혼자일 때"
L["BUFF_DUTY_TANKS_ALWAYS"] = "항상"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "끄기"
L["BUFF_DUTY_AUDIENCE_TANK"] = "방어 전담"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "치유 전담"
L["BUFF_DUTY_AUDIENCE_ALL"] = "모두"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "%s을(를) 제공할 대상을 설정합니다."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"각 버프를 누구에게 제공할지 선택합니다. 방어 전담과 치유 전담은 그룹 역할을 따르지만, 공격대에서는 %s(으)로 지정된 플레이어만 방어 전담으로 간주합니다. 역할이 없으면 공격 전담으로 간주합니다. 단, 아래 방어 전담으로 간주에서 다르게 설정했다면 그 설정을 따릅니다."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "자기 버프"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "자신 전용"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"자신에게 걸 수 있는 모든 버프로, 창 맨 위에 고정됩니다. 그룹 버프도 자신에게 걸려 있을 때를 위해 여기 있습니다. 다른 사람에게 줄지는 그룹 버프에서 고르세요."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "상 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "내 축복 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "갑옷 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "오라 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "보호막 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "갑옷 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "두 악마 버프 중 하나면 충분합니다."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "끄기"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "없을 때"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "영약 및 비약"
L["BUFF_DUTY_ROW_OTHER"] = "기타 버프"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "제안 시기"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"창에 이 버프들을 표시할 때를 정합니다. 항상, 파티나 공격대에 있을 때, 또는 공격대에 있을 때만 중에서 고르세요."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "항상"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "파티 또는 공격대"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "공격대"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "%s에 사용"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] =
	"%s 키로도 이것들을 시전합니다. 끄면 창에서 클릭할 때만 사용합니다."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	"가지고 있는 버프 음식을 버프가 없을 때 창에 표시합니다. 빼고 싶은 음식은 창의 설정에서 %s 아래에서 끄세요."
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'"%s" 효과가 없고 버프 음식을 가지고 있는 동안 표시됩니다. 창에서 클릭하면 가장 좋은 버프 음식을 먹습니다.'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "두루마리"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "소모품"
L["BUFF_DUTY_SCROLL_TYPES"] = "두루마리 종류"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	"가지고 있는 두루마리를 버프가 없을 때 창에 표시합니다. 빼고 싶은 두루마리는 창의 설정에서 두루마리 아래에서 끄세요."
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"없는 두루마리 버프마다, 해당 두루마리를 가지고 있는 동안 두루마리를 하나씩 표시합니다. 창에서 클릭하면 읽습니다. 감시하는 두루마리 유형은 아래에서 체크한 것입니다."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "마법사 두루마리"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"가지고 있고 읽을 수 있는 마법사 두루마리로, 부여 효과나 사역마 또는 강화 효과가 없을 때 창에 표시됩니다. 빼려면 창의 설정에서 마법사 두루마리 아래에서 끄세요."
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"읽을 수 있는 가방 속 마법사 두루마리를 부여 효과나 사역마 또는 강화 효과가 없는 동안 각각 표시합니다. 창에서 클릭하면 읽습니다."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	"가지고 있는 영약과 비약을 버프가 없을 때 창에 표시합니다. 빼고 싶은 것은 창의 설정에서 영약 및 비약 아래에서 끄세요."
L["BUFF_DUTY_ELIXIRS"] = "비약"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"가방에 있는 비약 중 버프가 없는 것을 하나씩 표시합니다. 이미 걸린 버프가 그 자리를 차지하면 표시하지 않습니다. 창에서 클릭하면 마십니다."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"가지고 있는 그 밖의 소모품을 버프가 없을 때 창에 표시합니다. 소모품마다 설정이 따로 있습니다."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "무기 버프"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"각 무기에 무엇을 유지할지 선택하세요. 가방에 있고 무기에 맞으면, 없거나 곧 끝날 때 창에 표시됩니다."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "오일"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "숫돌"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "미끼"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"%s을(를) %s 무기용으로 제공합니다. 선택한 항목이 무기에 하나도 없으면, 가지고 있는 항목을 각각 제공합니다."
L["BUFF_DUTY_SELF_ENABLE"] = "자기 버프"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"자신의 버프가 없거나 곧 끝날 때 창 맨 위에 표시합니다. 갑옷 주문이나 내면의 열정처럼 자신에게만 걸 수 있는 버프와, 자신에게 건 그룹 버프입니다. 어떤 버프를 표시할지는 자기 버프에서 고르세요."
L["BUFF_DUTY_WEAPON_ENABLE"] = "무기 버프"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"무기에 없거나 곧 끝나는 독, 무기 강화, 오일, 숫돌, 미끼를 창 맨 위에 자기 버프와 함께 표시합니다. 클릭하면 적용합니다. 표시할 항목은 무기 버프에서 고르세요."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "%s에게 시전"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "목록에서 제거"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "%s 무기에 적용합니다."
L["BUFF_DUTY_TOOLTIP_USE"] =
	"아직 파티에 영혼석을 지닌 사람이 없습니다. %s에게 영혼석을 사용합니다."
L["BUFF_DUTY_TOOLTIP_CREATE"] =
	"아직 파티에 영혼석을 지닌 사람이 없습니다. 영혼석을 만듭니다."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] =
	"파티의 영혼석 효과가 곧 끝납니다. %s에게 영혼석을 사용합니다."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "파티의 영혼석 효과가 곧 끝납니다. 영혼석을 만듭니다."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "가방에 없습니다. 하나 만듭니다."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "가방에서 하나를 사용합니다."
L["BUFF_DUTY_TOOLTIP_READ"] = "가방에서 하나를 읽습니다."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "설정"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "버프 당번 전체 설정"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "창 불투명도"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "글꼴"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "게임 기본값"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "글꼴 크기"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "매크로 알림 표시"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "소지품 없음!"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "버프 당번에 표시"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "이 분류를 버프 당번 창에 표시합니다."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] =
	"이 버프들이 사라지거나 남은 시간이 이만큼일 때 표시합니다."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "소지품 없음 표시"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'버프가 없고 가방에 그 버프를 주는 것이 없을 때 창에 "소지품 없음!"을 표시합니다.'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "시기"
L["BUFF_DUTY_MENU_EXTRAS"] = "추가 기능"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "가방 안"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "가방에 없습니다."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "직업에 맞는 버프가 없습니다."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "없음"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "변신"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	"변신하지 않은 동안 창에서 제안할 변신을 고릅니다. 없음은 절대 변신시키지 않습니다."
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "다른 플레이어"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "파티 또는 공격대"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "공격대 파티"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "%d파티"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "공격대원"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "오프라인 플레이어 건너뛰기"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] =
	"버프가 없을 때 창에서 %s을(를) 제안합니다. 끄면 건너뜁니다."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "버프 음식"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] =
	"가방에서 하나를 먹습니다. 포만감 상태가 될 때까지 앉아 있으세요."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "%s와(과) 그 파티에게 시전합니다."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "%s 님에게 필요합니다."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "%s 님에게 요청"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "%s 님에게 정중하게 귓속말로 요청합니다."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "이미 %s 님에게 요청했습니다. %d분 후 다시 요청할 수 있습니다."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "%s에 요청"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "%s에게 귓속말"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "없음"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d명"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	"버프 당번은 파티에 참여하거나 다음 접속 또는 재시작 전까지 닫혀 있습니다. 미니맵 메뉴의 버프 당번 아래 켜기/끄기로 다시 열 수 있습니다."

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "다음 버프 시전"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "%s님이 사거리 안에 들어오기를 기다리는 중입니다."
L["BUFF_KEY_DONE"] = "모두 버프를 받았습니다. Good to Go!"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s 님이 시야 밖에 있습니다."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s 님이 사거리 밖에 있습니다."
L["BUFF_KEY_MOVING_ON"] = "%s 님에게 넘어갑니다."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	"%s님은 PvP가 활성화되어 있어 건너뛰었습니다. 그래도 버프를 걸려면 PvP 활성 플레이어 버프를 켜세요."
L["BUFF_KEY_OFF"] = "버프 당번이 꺼져 있습니다."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "버프 당번을 단축바에 배치"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"일반 매크로 칸이 가득 차서 %s 매크로를 만들 수 없습니다. 더 이상 쓰지 않는 매크로를 지운 뒤 다시 클릭하세요."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "배우지 않음"
L["SECTION_CONSUMABLES"] = "소모품 매크로"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "매크로 내용"
L["MENU_GROUP_MACRO_STORAGE"] = "매크로 저장 위치"
L["MENU_MACRO_TAB_CHARACTER"] = "캐릭터"
L["MENU_MACRO_TAB_GENERAL"] = "일반"
L["MENU_MACRO_TAB_NOTE"] = "매크로를 즉시 옮기고 행동 단축바에 그대로 둡니다."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "동적 레벨"
L["MENU_DYNAMIC_RANK_NOTE"] =
	"동적 레벨은 우호적인 플레이어의 레벨에 맞춰지며, 전투 중이 아닐 때만 갱신됩니다."
L["MENU_CAST_AT_CURSOR"] = "커서 위치에 시전"
L["MENU_TARGET_NEAREST_ENEMY"] = "가장 가까운 적 대상 지정"
L["MENU_TARGET_NEAREST_FRIEND"] = "가장 가까운 아군 대상 지정"
L["MENU_CAST_IF_SUMMONED"] = "소환수가 있으면 %s 시전"
L["MENU_NEVER_TURN_OFF"] = "끄지 않기"
L["MENU_LEAVE_FORM_BEFORE"] = "시전 전에 변신 해제"
L["MENU_RIGHT_CLICK_FOR"] = "우클릭 시 %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "우클릭 시 그룹 버전"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "%2$s 전체 %1$d개"
L["MENU_ONCE_PER_COMBAT"] = "전투당 한 번 시전"
L["MENU_ONCE_PER_TARGET"] = "대상당 한 번 시전"
L["MENU_HIDE_ERRORS"] = "오류 숨기기"
L["MENU_MUTE_ERRORS"] = "오류 음소거"
L["MENU_SWITCH_TO"] = "%s(으)로 전환"
L["MENU_START_AUTO_ATTACK"] = "자동 공격 시작"
L["MENU_STOP_ATTACK"] = "공격 중지"
L["MENU_START_AUTO_SHOT"] = "자동 사격 시작"
L["MENU_START_PET_ATTACK"] = "소환수 공격 시작"
L["MENU_START_WAND"] = "마법봉 시작"
L["MENU_STOP_CASTING"] = "시전 중지"
L["MENU_STOP_CASTING_NOTE"] =
	"차단이나 해제처럼 기다릴 수 없는 주문에는 시전 중지를 사용하세요."
L["MENU_STOP_IF_CHANNELING"] = "정신 집중 중 안 함"
L["MENU_STOP_IF_STEALTHED"] = "은신 중 안 함"
L["MENU_DUPLICATE"] = "복제"
L["MENU_DELETE"] = "삭제"
L["MENU_DELETE_USED_ONE"] = "단축바 1개에서 사용 중"
L["MENU_DELETE_USED"] = "단축바 %d개에서 사용 중"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "시전"
L["MENU_HEADING_MACRO"] = "매크로"
L["MENU_GROUP_RANK"] = "레벨"
L["MENU_GROUP_WHEN"] = "시점"
L["MENU_GROUP_FIRST"] = "먼저"
L["MENU_GROUP_THEN"] = "그다음"
L["MENU_GROUP_ERRORS"] = "오류 메시지"
L["MENU_GROUP_GROUPED"] = "묶음 주문"
L["MENU_GROUP_TARGET"] = "대상"
L["MENU_PRIORITY_1"] = "1순위"
L["MENU_PRIORITY_2"] = "2순위"
L["MENU_PRIORITY_3"] = "3순위"
L["MENU_UNIT_NONE"] = "없음"
L["MENU_UNIT_TARGET"] = "대상"
L["MENU_UNIT_SELF"] = "자신"
L["MENU_UNIT_PET"] = "소환수"
L["MENU_UNIT_FOCUS"] = "주시 대상"
L["MENU_UNIT_TARGETS_TARGET"] = "대상의 대상"
L["MENU_UNIT_MOUSEOVER"] = "마우스오버"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "그다음 %s."
L["MENU_TARGET_THEN_NEXT"] = ", 그다음 %s"
L["MENU_OPTIONS_COUNT"] = "옵션 %d개"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "조건 %d개"
L["MENU_CONDITIONS_COUNT"] = "조건 %d개"
L["MENU_HIGHEST"] = "최고 레벨"
L["MENU_ANY_TIME"] = "항상"
L["MENU_IN_COMBAT"] = "전투 중"
L["MENU_EVERY_PRESS"] = "누를 때마다"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] =
	"아직 배우지 않았습니다. 지금 체크해 두면 배우는 즉시 매크로에 반영됩니다."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "%s 사용"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "조건"
L["MENU_RIGHT_CLICK_TAKEN"] =
	"조건 중 하나가 우클릭을 사용하고 있습니다. 이 기능을 켜려면 그 조건을 제거하세요."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "조건"
L["CONDITIONALS_HINT"] = "위에서부터 차례로 확인하며, 처음 일치하는 줄을 시전합니다."
L["CONDITIONALS_OTHERWISE"] = "그 외"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "그리고"
L["CONDITIONALS_AND_ADD"] = "+ 그리고"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "두 번째 조건을 제거합니다."
L["CONDITIONALS_ADD"] = "+ 조건 추가"
L["CONDITIONALS_ADD_DESCRIPTION"] =
	"맨 아래에 줄을 추가합니다. 조건을 고른 다음 시전할 주문을 고르세요."
L["CONDITIONALS_ADD_LIMIT"] =
	"최대 %d줄까지 추가할 수 있습니다. 줄마다 매크로 내용이 늘어나며, 매크로 내용은 255바이트까지 담을 수 있습니다."
L["CONDITIONALS_PICK_SPELL"] = "주문 고르기"
L["CONDITIONALS_PICKING"] = "페이지에서 주문 클릭"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"여기를 클릭한 다음 페이지에서 주문을 클릭하면 이 줄에서 그 주문을 시전합니다. 또는 페이지에서 주문을 이 칸으로 끌어다 놓으세요."
L["CONDITIONALS_PICK_BANNER"] = "사용할 주문을 클릭하세요. Esc나 우클릭으로 취소합니다."
L["CONDITIONALS_CANNOT_PICK"] = "배운 주문만 조건으로 시전할 수 있습니다."
L["CONDITIONALS_EMPTY"] =
	"아직 조건이 없습니다. 조건을 추가하면 Shift를 누르고 있을 때, 전투 중일 때 등에 다른 주문을 시전할 수 있습니다."
L["CONDITIONALS_SHADOWED"] =
	"시전되지 않습니다. 이 줄이 일치할 때마다 위의 %d번 줄도 일치하므로 그 줄이 먼저 시전됩니다."
L["CONDITIONALS_KEY_DRAG"] = "여기로 주문 끌어 놓기"
L["CONDITIONALS_ACTION_DROP"] = "이 줄에서 시전"
L["CONDITIONALS_ACTION_PICK"] = "페이지에서 고르기"
L["CONDITIONALS_ACTION_USE"] = "조건에 사용"
L["CONDITIONALS_ACTION_CANCEL"] = "고르기 취소"
L["CONDITIONALS_REMOVE"] = "제거"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "이 줄을 제거합니다."
L["CONDITIONALS_REORDER"] = "순서 변경"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"다른 줄 위로 끌어다 놓으면 이 줄이 그 자리로 옮겨집니다. 처음 일치하는 줄이 시전됩니다."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s: %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Shift 누름"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] = "매크로를 누를 때 Shift를 누르고 있으면 일치합니다."
L["CONDITION_CTRL"] = "Ctrl 누름"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "매크로를 누를 때 Ctrl을 누르고 있으면 일치합니다."
L["CONDITION_ALT"] = "Alt 누름"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "매크로를 누를 때 Alt를 누르고 있으면 일치합니다."
L["CONDITION_RIGHT_CLICK"] = "우클릭"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] = "행동 단축바의 매크로를 우클릭하면 일치합니다."
L["CONDITION_IN_COMBAT"] = "전투 중"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "전투 중일 때 일치합니다."
L["CONDITION_OUT_OF_COMBAT"] = "비전투"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "전투 중이 아닐 때 일치합니다."
L["CONDITION_SPEC_1"] = "특성 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "첫 번째 특성이 활성화되어 있으면 일치합니다."
L["CONDITION_SPEC_2"] = "특성 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "두 번째 특성이 활성화되어 있으면 일치합니다."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (현재)"
L["CONDITION_COMBAT_BLOCKED"] =
	"시점이 전투 중 또는 비전투로 설정된 동안에는 사용할 수 없습니다. 매크로가 이미 반대 상황에서는 아무것도 하지 않으므로, 이 조건은 항상 일치하거나 절대 일치하지 않습니다."
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	'묶음 주문에서 "우클릭 시 %s"이(가) 켜져 있어 이미 우클릭을 사용하고 있으므로 사용할 수 없습니다. 여기서 우클릭을 사용하려면 그 설정을 끄세요.'

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "시전 순서"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d단계"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "시전 순서"
L["CAST_SEQUENCE_HINT"] =
	"누를 때마다 다음 단계를 시전합니다. 실패한 단계는 다음에 누를 때 다시 시도합니다."
L["CAST_SEQUENCE_FIRST"] = "첫 단계"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "매크로 자체의 주문이 항상 처음입니다."
L["CAST_SEQUENCE_ADD"] = "+ 단계 추가"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] =
	"맨 끝에 단계를 추가합니다. 그런 다음 시전할 주문을 고르세요."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"매크로 자체의 주문 뒤로 최대 %d단계까지 추가할 수 있습니다. 단계마다 매크로 내용이 늘어나며, 매크로 내용은 255바이트까지 담을 수 있습니다."
L["CAST_SEQUENCE_CANNOT_PICK"] =
	"배운 주문만 시전 순서의 단계가 될 수 있으며, 사격은 제외됩니다."
L["CAST_SEQUENCE_ACTION_DROP"] = "이 단계에서 시전"
L["CAST_SEQUENCE_ACTION_USE"] = "시전 순서에 사용"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "이 단계를 제거합니다."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] =
	"다른 단계 위로 끌어다 놓으면 이 단계가 그 자리로 옮겨집니다."
L["CAST_SEQUENCE_END"] = "마지막 단계 이후"
L["CAST_SEQUENCE_END_LOOP"] = "처음부터 다시"
L["CAST_SEQUENCE_END_STOP"] = "정지"
L["CAST_SEQUENCE_RESET"] = "처음부터 다시 시작 조건"
L["CAST_SEQUENCE_RESET_NEVER"] = "끄기"
L["CAST_SEQUENCE_RESET_TARGET"] = "대상 변경 시"
L["CAST_SEQUENCE_RESET_COMBAT"] = "전투 종료 시"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Shift 누름"
L["CAST_SEQUENCE_RESET_CTRL"] = "Ctrl 누름"
L["CAST_SEQUENCE_RESET_ALT"] = "Alt 누름"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "입력 없음 시간(초)"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "끄기"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d초"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	"완전히 정지합니다. 마지막 단계가 끝나면 매크로를 바꾸거나 UI를 다시 불러올 때까지 아무것도 하지 않습니다. 다시 시작하게 하려면 처음부터 다시 시작 조건이나 입력 없음 시간(초)에서 고르세요."
L["CAST_SEQUENCE_PET_BLOCKED"] =
	'"소환수가 있으면 시전"이 %s을(를) 시전하는 동안에는 대기합니다. 이 옵션은 자체 시전 줄을 쓰기 때문입니다. 시전 순서를 사용하려면 그 옵션을 끄세요.'
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"여기를 클릭한 다음 페이지에서 주문을 클릭하면 이 단계에서 그 주문을 시전합니다. 또는 페이지에서 주문을 이 칸으로 끌어다 놓으세요."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "%d단계 순서"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "모든 주문 레벨 표시"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "묶음 주문 표시"
L["SETTINGS_SHOW_UNLEARNED"] = "배우지 않은 주문 표시"
L["SETTINGS_MARK_ALL_PLACED"] = "모든 주문을 배치됨으로 표시"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	"단축바에 있든 없든 이 페이지의 모든 매크로가 더 이상 빛나지 않습니다. 나중에 배우는 주문은 배치할 때까지 계속 빛납니다. 톱니바퀴 메뉴의 배치하지 않은 주문 다시 강조로 되돌릴 수 있습니다."
L["SETTINGS_HIGHLIGHT_AGAIN"] = "배치하지 않은 주문 다시 강조"
L["SORT_BY_CATEGORY"] = "분류별 정렬"
L["SORT_BY_SCHOOL"] = "계열별 정렬"
L["CATEGORY_ATTACKS"] = "공격"
L["CATEGORY_FINISHERS"] = "마무리 일격"
L["CATEGORY_CROWD_CONTROL"] = "군중 제어"
L["CATEGORY_HYBRID"] = "복합"
L["CATEGORY_HEALS"] = "치유"
L["CATEGORY_BUFFS"] = "버프"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "공격 쿨기"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "방어 쿨기"
L["CATEGORY_SELF_BUFFS"] = "자기 버프"
L["CATEGORY_SHOCKS"] = "충격"
L["CATEGORY_TRAPS"] = "덫"
L["CATEGORY_TOTEMS"] = "토템"
L["CATEGORY_SEALS"] = "문장"
L["CATEGORY_BLESSINGS"] = "축복"
L["CATEGORY_CURSES"] = "저주"
L["CATEGORY_PETS"] = "소환수"
L["KIND_RESURRECT"] = "부활"
L["CATEGORY_TELEPORTS"] = "순간이동 및 차원문"
L["CATEGORY_UTILITY"] = "보조"
L["CATEGORY_THREAT"] = "도발 및 위협"
L["SUBCATEGORY_BASIC_ATTACKS"] = "기본 공격"
L["CATEGORY_STANCES"] = "태세"
L["CATEGORY_FORMS"] = "변신"
L["CATEGORY_AURAS"] = "오라"
L["CATEGORY_ASPECTS"] = "상"
L["CATEGORY_RACIALS"] = "종족 특성"
L["CATEGORY_TRACKING"] = "추적"
L["CATEGORY_PROFESSIONS"] = "전문 기술"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "소환수"
L["SUBTEXT_CURSOR"] = "커서"
L["SUBTEXT_STANCE"] = "태세"
L["SUBTEXT_USE_ITEMS"] = "아이템 사용"
L["SUBTEXT_PET_ATTACK"] = "소환수 공격"
L["SUBTEXT_DYNAMIC_RANK"] = "동적 레벨"
L["SUBTEXT_DYNAMIC_ITEM"] = "동적 아이템"
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "동적 레벨, 동적 아이템"
L["SUBTEXT_MAX_RANK"] = "최고 레벨"
L["SUBTEXT_TARGET_ENEMY"] = "가까운 적"
L["SUBTEXT_TARGET_FRIEND"] = "가까운 아군"
L["SUBTEXT_TARGET_PRIORITY"] = "대상"
L["SUBTEXT_GROUPED_SPELLS"] = "묶음"
L["SUBTEXT_ONCE_PER_COMBAT"] = "전투당 1회"
L["SUBTEXT_ONCE_PER_TARGET"] = "대상당 1회"
L["SUBTEXT_NO_COMBAT"] = "비전투"
L["SUBTEXT_LEAVE_FORM"] = "변신 해제"
L["SUBTEXT_NO_TOGGLE"] = "끄지 않기"
L["SUBTEXT_WAND"] = "마법봉"
L["SUBTEXT_START_ATTACK"] = "자동 공격"
L["SUBTEXT_STOP_ATTACK"] = "공격 중지"
L["SUBTEXT_STOP_CASTING"] = "시전 중지"
L["SUBTEXT_STOP_IF_CHANNELING"] = "정신 집중 중 안 함"
L["SUBTEXT_STOP_IF_STEALTHED"] = "은신 중 안 함"
L["SUBTEXT_HIDE_ERRORS"] = "오류 숨김"
L["SUBTEXT_MUTE_ERRORS"] = "오류 음소거"
L["SUBTEXT_OPTIONS_COUNT"] = "옵션 %d개"
L["SUBTEXT_TOO_LONG"] = "너무 김"
L["SUBTEXT_LEARN_LEVEL"] = "%d레벨"
L["SUBTEXT_TALENT"] = "특성"
L["SUBTEXT_LEARN_RANK"] = "%s 배우기"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "소환수에게 가르치기"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "아직 배우지 않음"
L["TOOLTIP_LEARN_LEVEL"] = "직업 상급자에게 %d레벨에 배울 수 있습니다."
L["TOOLTIP_LEARN_TALENT"] = "특성으로 배웁니다."
L["TOOLTIP_NOT_ON_BARS"] = "행동 단축바에 없음"
L["TOOLTIP_TOO_LONG"] = "%d / %d바이트로 너무 깁니다. 옵션을 하나 꺼서 줄이세요."
L["TOOLTIP_OPTIONS_ON"] = "켜진 옵션: %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "클릭 또는 드래그"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "행동 단축바에 배치"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "우클릭"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "매크로 옵션"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "설정 및 차단 목록"
L["MENU_CONSUMABLE_SETTINGS"] = "%s 설정"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "휠클릭"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "매크로 옵션 초기화"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "%2$s 전체 %1$d개 초기화"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s의 옵션이 기본값으로 돌아갔습니다."
L["CHAT_CATEGORY_OPTIONS_RESET"] = "%s의 모든 매크로가 기본 옵션으로 돌아갔습니다."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "%s 매크로의 옵션을 초기화할까요?"
L["POPUP_RESET_MACRO_BOTH"] = "조건과 시전 순서도 지워집니다."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "조건도 지워집니다."
L["POPUP_RESET_MACRO_SEQUENCE"] = "시전 순서도 지워집니다."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "%s 매크로를 삭제할까요?"
L["POPUP_RESET_CATEGORY"] = "%s의 모든 매크로 옵션을 초기화할까요?"
L["POPUP_RESET_CATEGORY_NOTE"] = "각 매크로의 조건과 시전 순서도 지워집니다."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "%s 매크로"

L["TOOLTIP_KEY_CLICK"] = "클릭"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "향상된 마법책에서 보기"
L["WHATS_NEXT_CLICK_PET"] = "소환수 마법책에서 보기"

-- Page: Layout
L["PAGE_EMPTY"] = "아직 매크로가 없습니다. 직업 상급자를 찾아가 첫 주문을 배우세요."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] =
	"일치하는 매크로가 없습니다. 필터 상자를 비우거나 %s 항목을 선택하세요."
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] =
	"모두 이미 단축바에 있습니다. 모든 주문을 보려면 %s 항목을 선택하세요."
L["PAGE_FILTER"] = "주문 필터"
L["FILTER_ALL_SCHOOLS"] = "모든 계열"
L["FILTER_ALL_CATEGORIES"] = "모든 분류"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "단축바에 없음"
L["PAGE_MACRO_SLOTS"] = "매크로 칸"
L["TOOLTIP_MACRO_SLOTS"] =
	"배치하는 매크로마다 매크로 칸을 하나씩 차지합니다. 캐릭터 칸은 이 캐릭터 전용이며 먼저 채워집니다. 일반 칸은 계정의 모든 캐릭터가 함께 씁니다."
L["PAGE_MACRO_GENERAL"] = "일반"
L["PAGE_MACRO_CHARACTER"] = "캐릭터"
L["PAGE_NO_MATCHES_FOR"] = '"%s"와(과) 일치하는 주문이 없습니다.'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(계속)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "다음 배울 주문"
L["WHATS_NEXT_EMPTY"] = "표시할 주문이 없습니다."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	"지금은 새로 배울 것이 없습니다. 배운 주문을 보려면 톱니바퀴 메뉴에서 %s을(를) 체크하세요."
L["WHATS_NEXT_ALL_SOURCES"] = "모든 습득처"
L["WHATS_NEXT_ANY_LEVEL"] = "모든 레벨"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "지금 배울 수 있음"
L["WHATS_NEXT_TRAIN_ALL"] = "모두 배우기"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "합계"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "주문 %d개를 %s에 배우시겠습니까?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "주문 1개를 %s에 배우시겠습니까?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "%d/%d개를 %s에 배웠습니다. %s에 필요한 골드가 부족합니다."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "%s에 필요한 골드가 부족합니다."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "이제 다음을 배울 수 있습니다:"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "잊지 마세요, 다음도 배울 수 있습니다:"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "이제 소환수가 다음을 배울 수 있습니다:"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "잊지 마세요, 소환수가 다음도 배울 수 있습니다:"
L["LEVEL_UP_DEMON_SPELLS"] = "이제 악마가 다음을 배울 수 있습니다:"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "지금 배울 수 있음"
L["WHATS_NEXT_STATUS_SOON"] = "곧 배울 수 있음"
L["WHATS_NEXT_STATUS_LATER"] = "아직 배울 수 없음"
L["WHATS_NEXT_STATUS_MISSING"] = "다른 주문 필요"
L["WHATS_NEXT_STATUS_TALENT"] = "선택하지 않은 특성"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "선택하지 않은 특성 및 룬"
L["WHATS_NEXT_STATUS_KNOWN"] = "배운 주문"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "지금 가능"
L["WHATS_NEXT_SHORT_SOON"] = "곧 가능"
L["WHATS_NEXT_SHORT_LATER"] = "아직 불가"
L["WHATS_NEXT_SHORT_MISSING"] = "다른 주문 필요"
L["WHATS_NEXT_SHORT_TALENT"] = "미선택"
L["WHATS_NEXT_SHORT_KNOWN"] = "배움"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "시작 주문"
L["WHATS_NEXT_SOURCE_TRAINER"] = "상급자"
L["WHATS_NEXT_SOURCE_BOOK"] = "책"
L["WHATS_NEXT_SOURCE_QUEST"] = "퀘스트"
L["WHATS_NEXT_SOURCE_TALENT"] = "특성"
L["WHATS_NEXT_SOURCE_RUNE"] = "룬"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "습득처"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "요구 레벨"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "처음부터 가지고 있는 직업 주문입니다."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "직업 상급자가 가르쳐 줍니다."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "던전이나 공격대에서 얻는 책 같은 아이템으로 배웁니다."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] =
	"직업 퀘스트로 배웁니다. 직업 상급자가 퀘스트를 안내해 줄 수 있습니다."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "특성 포인트를 투자하면 배웁니다."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "룬을 각인하면 배웁니다."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "먼저 %s을(를) 배우세요."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "%s 레벨 목록"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + 좌클릭"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "대화창에 링크"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "배울 수 있는 순으로 정렬"
L["WHATS_NEXT_SORT_LEVEL"] = "레벨순 정렬"
L["WHATS_NEXT_SHOW_KNOWN"] = "배운 주문 표시"
L["WHATS_NEXT_SHOW_TALENTS"] = "선택하지 않은 특성 표시"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "선택하지 않은 특성 및 룬 표시"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "소환수 마법책"
L["PET_SPELLBOOK_EMPTY"] = "소환수에게 표시할 주문이 없습니다."
L["PET_SPELLBOOK_NO_PET"] = "소환수가 없습니다. 소환수를 불러내면 주문을 볼 수 있습니다."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "능력"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "지속 효과"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "자동 시전 켜짐"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "자동 시전 꺼짐"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "소환수 다음 배울 기술"
L["WHATS_NEXT_PET_EMPTY"] = "표시할 소환수 기술이 없습니다."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	"지금은 새로 배울 것이 없습니다. 소환수가 배운 기술을 보려면 톱니바퀴 메뉴에서 %s을(를) 체크하세요."
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s, %d레벨 %s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s: %d / %d"
L["WHATS_NEXT_PET_NO_PET"] = "소환수가 없습니다. 야수 조련으로 배운 기술을 표시합니다."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] =
	"소환수가 없습니다. 소환수를 불러내면 이미 아는 기술을 볼 수 있습니다."
L["WHATS_NEXT_PET_NO_DEMON"] =
	"악마가 없습니다. 악마를 소환하면 이미 아는 기술을 볼 수 있습니다."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "가르칠 수 있음"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "다른 종류의 기술"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "가르칠 수 있음"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "다른 종류"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "야수 조련사"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "사냥꾼 상급자"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "길들이기"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "악마 조련사"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "요구 소환수 레벨"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"야수 조련사에게 배운 다음, 야수 조련으로 소환수에게 가르치세요."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] =
	"사냥꾼 상급자가 지금 불러낸 소환수에게 가르칩니다."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"이 기술을 아는 야수를 길들이고 기술을 배울 때까지 함께 싸우세요. 그런 다음 야수 조련으로 이 기술을 배울 수 있는 소환수에게 가르치세요."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"이 기술을 아는 야수를 길들이면 새 소환수가 기술을 가지고 옵니다. 이미 있는 소환수에게는 이 기술을 가르칠 방법이 없습니다."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] =
	"이미 알고 있습니다. 야수 조련으로 소환수에게 가르치세요."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"악마 조련사에게서 마법서를 구매한 다음, 그 기술을 배우는 악마를 소환한 상태에서 사용하세요."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "악마 조련사가 가르칩니다."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "마법서"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] =
	"가방에 마법서가 있습니다. 이 악마를 소환한 상태에서 사용하세요."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "소환수가 배울 수 없습니다."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "이 기술을 아는 야수"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "배운 기술 표시"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "다른 종류의 기술 표시"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "단축키 설정"
L["OPTIONS_KEY_SET"] = "단축키 지정"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Good to Go 전용 항목이 있는 게임의 단축키 설정 목록을 엽니다."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"향상된 마법책을 열고 닫습니다. 마법책에도 전용 탭이 있습니다."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"전투 중이 아닐 때 누를 때마다 버프 당번 창이 제안하는 다음 버프를 하나씩 시전합니다."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"매크로에서 누르려면 아래 줄을 매크로에 복사하세요. 줄을 클릭한 다음 Ctrl+A와 Ctrl+C를 누르면 됩니다."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "주문 레벨 툴팁"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	"모든 능력의 툴팁에 주문 레벨을 표시하고, 각각 배움 또는 필요한 캐릭터 레벨을 함께 보여 줍니다. 가장 좋은 레벨을 쓰고 있는지 빠르게 스스로 확인할 수 있어, 언제나 최고의 실력으로 플레이할 수 있습니다. 전투 중에는 레벨이 표시되지 않으므로, 중요한 순간에는 툴팁이 짧게 유지됩니다."
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "주문 레벨 툴팁 활성화"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"행동 단축바, 게임의 마법책, 다른 애드온에서 보이는 각 능력의 툴팁에 주문 레벨을 추가합니다. 끄면 이 툴팁은 게임 기본 상태로 표시됩니다. 향상된 마법책 창에는 어느 쪽이든 주문 레벨이 표시됩니다."
L["OPTIONS_SWAP_NEW_RANKS"] = "새 주문 레벨을 단축바에 교체"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"직업 상급자 창을 닫으면 방금 배운 각 주문이 행동 단축바에 있는 하위 레벨을 대신합니다. 전투 중이면 전투가 끝날 때까지 기다립니다."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "%s %d레벨을 %d레벨로 버튼 1개에서 교체했습니다."
L["SPELLBOOK_RANK_SWAP_BARS"] = "%s %d레벨을 %d레벨로 버튼 %d개에서 교체했습니다."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "주문 %d개의 새 레벨을 버튼 %d개에 교체했습니다."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "단축바의 이전 주문 레벨 갱신"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "버튼 %d개"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "버튼 1개"
L["OPTIONS_DELETE_MACROS_HEADER"] = "매크로 삭제"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"향상된 마법책이 만든 매크로를 삭제하며, 행동 단축바에서도 사라집니다. 직접 만든 매크로는 절대 건드리지 않으며, 페이지에서 클릭하거나 끌어 놓으면 다시 만들어집니다."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "이 캐릭터의 매크로"
L["OPTIONS_DELETE"] = "삭제"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"이 캐릭터의 매크로 탭에서 향상된 마법책의 매크로를 삭제합니다. 다른 캐릭터는 그 캐릭터에서 같은 작업을 할 때까지 매크로를 유지합니다."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"이 캐릭터의 향상된 마법책 매크로를 모두 삭제할까요? 행동 단축바에서도 사라집니다."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"계정의 모든 캐릭터가 공유하는 일반 매크로 탭에서 향상된 마법책의 매크로를 삭제하므로, 다른 캐릭터도 그곳의 매크로를 잃습니다."
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"향상된 마법책의 일반 매크로를 모두 삭제할까요? 계정의 모든 캐릭터가 잃게 되며, 행동 단축바에서도 사라집니다."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "향상된 마법책 열기/닫기"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "안전을 위해 전투 중에는 단축키 설정 목록을 열 수 없습니다."
L["KEY_BINDINGS_LOCATION"] = "게임 메뉴를 열고 %s, %s 순으로 들어가 Good to Go 항목을 찾으세요."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] =
	"빈 매크로 칸이 없습니다. /m에서 매크로 몇 개를 삭제해 자리를 만드세요."
L["ERROR_MACRO_WINDOW_OPEN"] = "먼저 매크로 창을 닫으세요."
L["ERROR_MACRO_COMBAT"] =
	"전투 중에는 매크로를 변경할 수 없습니다. 전투가 끝난 후 다시 시도하세요."
L["CHAT_MACROS_DELETED"] = "매크로 %d개를 삭제했습니다."
L["CHAT_MACROS_DELETED_ONE"] = "매크로 1개를 삭제했습니다."
L["CHAT_MACRO_TOO_LONG"] =
	'"%s" 매크로는 옵션을 켠 상태로 %d바이트라서 매크로 최대 길이인 %d바이트를 넘습니다. 옵션을 하나 꺼서 줄이세요.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'"%s" 매크로는 %d바이트로 매크로 최대 길이인 %d바이트를 넘으므로 마지막 줄이 잘립니다.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "골드 보충"
L["CURRENCY_REPLENISH_OPEN"] = "골드 보충 열기"
L["CURRENCY_REPLENISH_CLOSE"] = "골드 보충 닫기"
L["CURRENCY_REPLENISH_OPTIONS"] = "설정"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "골드 보충 전체 설정"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "은행"
L["CURRENCY_REPLENISH_NO_BANK"] = "없음"
L["CURRENCY_REPLENISH_CHARACTER"] = "캐릭터"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "현재 금액"
L["CURRENCY_REPLENISH_KEEPS"] = "목표 금액"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "%s 전에 기록됨"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "은행 캐릭터가 골드를 보내므로 보충되지 않습니다."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "다른 금액"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "%s의 목표 금액(골드 단위)\n\n끄려면 비워 두세요."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "%s 미만 보충 건너뛰기"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"부족분이 %s 미만인 캐릭터는 우편을 보낼 만하지 않으므로 보충에서 제외합니다."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "보충"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "초과분을 은행으로 보내기"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "보내는 중입니다."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "먼저 은행을 고르세요."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "먼저 목표 금액을 정하세요."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "목표 금액 %s 이하."
L["CURRENCY_REPLENISH_REASON_FULL"] = "모두 충분합니다."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "다른 캐릭터로 접속하면 여기에 추가됩니다."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "먼저 다른 캐릭터의 목표 금액을 정하세요."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "골드가 부족합니다."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "%2$s에게 %1$s을 보냈습니다."
L["CURRENCY_REPLENISH_REPLENISHED"] = "캐릭터 %d명을 %s으로 보충했습니다."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "캐릭터 %d명을 %s으로 보충했습니다."
L["CURRENCY_REPLENISH_SHORT_BY"] = "%s 님은 %s 부족"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "골드가 떨어졌습니다. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "%s에서 멈췄습니다. 우편이 발송되지 않았습니다."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "%s에서 멈췄습니다. 우체통이 닫혔습니다."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "%s에서 멈췄습니다. 우편을 보낼 골드가 부족합니다."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "골드 보충"
L["SWITCH_CURRENCY_REPLENISH"] = "골드 보충 활성화"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"우체통에 동전 탭을 추가합니다. 캐릭터들은 남겨 둘 골드를 넘는 만큼을 은행 캐릭터에게 보내고, 은행은 다시 그만큼 채워 줍니다. 끄면 탭이 사라지며, 은행과 목표 금액은 저장된 채로 남습니다."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"우체통의 동전 탭에서 은행 캐릭터와 각 캐릭터의 보유 골드를 정하세요. 다른 캐릭터들은 목표 금액을 넘는 골드를 은행에 보내고, 은행은 다시 목표 금액까지 채워 줍니다."
