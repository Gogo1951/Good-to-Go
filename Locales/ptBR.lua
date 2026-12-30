local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "ptBR")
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
	"Versão %s. As configurações (incluindo a opção de desativar esta mensagem) ficam em Opções > AddOns > Good to Go. Gostando deste addon? Conte para um amigo, favorite-o no CurseForge ou clique em Star na página dele no GitHub. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Ajude o Good to Go a subir de nível"
L["OPTIONS_LEVEL_UP_THANKS"] = "Obrigado por escolher o Good to Go!"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Bandagem"
L["MACRO_EXPLOSIVES"] = "- Explosivos"
L["MACRO_FEED_PET"] = "- Alim. Ajudante"
L["MACRO_FISHING_LURE"] = "- Isca de pesca"
L["MACRO_FOOD"] = "- Comida"
L["MACRO_HEALTH_POTION"] = "- Poção de Cura"
L["MACRO_HEALTHSTONE"] = "- Pedra de Vida"
L["MACRO_MANA_GEM"] = "- Gema de Mana"
L["MACRO_MANA_POTION"] = "- Poção de Mana"
L["MACRO_POISONS"] = "- Venenos"
L["MACRO_SOULSTONE"] = "- Pedra de Alma"
L["MACRO_WATER"] = "- Água"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s e %s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s e %s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s ou %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s ou %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "E mais %d."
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
L["REMOVE_CHARACTER"] = "Remover personagem"
L["REMOVE_CHARACTER_CONFIRM"] =
	"Remover %s?\n\nOs itens, o ouro e a escolha de lista de reabastecimento desse personagem são apagados em todo o Good to Go. Entrar no jogo com ele o adiciona novamente."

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

L["DIET_BREAD"] = "Pão"
L["DIET_CHEESE"] = "Queijo"
L["DIET_FISH"] = "Peixe"
L["DIET_FRUIT"] = "Fruta"
L["DIET_FUNGUS"] = "Fungo"
L["DIET_MEAT"] = "Carne"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"Parece que você encontrou um bug! %s (%s) não pode ser usado em %s > %s (%s). Por favor, informe o problema para que possamos corrigi-lo. Obrigado! %s"
L["MESSAGE_NO_ITEM"] = "Nenhum item adequado do tipo %s encontrado nas suas bolsas."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"Algumas macros do Good to Go não puderam ser criadas porque seus espaços de macro estão cheios. Libere um espaço excluindo macros que você não usa mais, ou desative as macros do Good to Go de que você não precisa em Opções > AddOns > Good to Go > Macros de Consumíveis."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"Suas macros estão prontas. Digite %s, abra a aba %s e arraste - Comida, - Água e as demais para suas barras de ação."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s agora está na Lista de Ignorados deste personagem."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s não está mais na Lista de Ignorados deste personagem."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "1 item removido da Lista de Ignorados deste personagem."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "%d itens removidos da Lista de Ignorados deste personagem."

L["CHAT_OPTIONS_IN_COMBAT"] = "Por segurança, a interface de opções não pode ser aberta durante o combate."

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

L["READINESS_TITLE"] = "Relatório de Prontidão"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "Nada a corrigir. Tudo pronto."
L["READINESS_AURAS_HIDDEN"] = "O jogo esconde os buffs dos addons aqui, então o relatório não pode verificá-los."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Buffs faltando:"
L["READINESS_EXPIRING"] = "Expirando em breve:"
L["READINESS_MISSING_ITEMS"] = "Itens faltando:"
L["READINESS_DAMAGED_GEAR"] = "Equipamento danificado:"
L["READINESS_CHARACTER"] = "Personagem:"
L["READINESS_QUESTIONABLE_GEAR"] = "Equipamento não combativo equipado:"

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
L["READINESS_FLASK"] = "Frasco ou 2x elixires"
L["READINESS_PET_FORMAT"] = "%s (ajudante)"
L["READINESS_SCROLLS"] = "Pergaminhos"
L["READINESS_SOULSTONE"] = "Pedra da Alma inativa"
L["READINESS_HEALTHSTONE"] = "Pedra de Vida"
L["READINESS_MANA_GEM"] = "Gema de Mana"
L["READINESS_HEALING_POTION"] = "Poção de Cura"
L["READINESS_MANA_POTION"] = "Poção de Mana"
L["READINESS_BANDAGES"] = "Bandagens"
L["READINESS_PVP_ON"] = "JxJ ativado"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d min"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s menos de 1 min"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 ponto de talento não gasto"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d pontos de talento não gastos"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "Atualmente você não tem nenhuma comida útil para o seu ajudante."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "Você ainda não aprendeu %s, %s, %s ou %s."
L["TIP_NO_HAND_POISON"] = "Você está sem o veneno escolhido para esta arma."
L["FISHING_ALL_SET"] = "Você está pronto para pescar."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "Você ainda não aprendeu %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "Sem %s nas suas bolsas. Clique com o botão direito em %s para conjurar mais."
L["TIP_EMPTY_CREATE"] = "Sem %s nas suas bolsas. Clique com o botão direito em %s para criar uma."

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
L["MINIMAP_BEST_FOOD"] = "Comida atual"
L["MINIMAP_NO_FOOD"] = "Nenhuma comida nas suas bolsas que a macro de Comida possa usar."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "Lista de Ignorados"
L["MINIMAP_IGNORE_LIST_NOTE"] = "Clique em um item para tirá-lo da lista."
L["MENU_IGNORE"] = "Ignorar"
L["MENU_CLEAR_IGNORE"] = "Limpar Lista de Ignorados"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "Parabéns, seu estoque está completo!"
L["MINIMAP_RESTOCKER_EMPTY"] = "Sua lista está vazia. Abra-a para escolher básicos ou adicionar itens."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "Nada está com pouco estoque nem em falta."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "Compra e guarda no banco os itens da sua lista."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "Exibir Relatório de Prontidão"
L["MENU_OPTIONS"] = "Opções do GtG"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "Pausado"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	"Pausado até você entrar em um grupo, fazer login de novo, recarregar a interface ou clicar em Alternar."
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "Oculto"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] =
	"Desligado para esta classe. Marque-a em Classes, em Todas as configurações do Plantão de buffs."
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] =
	"Oculto aqui. %s está desmarcado em Quando mostrar, em Todas as configurações do Plantão de buffs."
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	"Oculto aqui. %s está definido como Em instância em Quando mostrar, em Todas as configurações do Plantão de buffs."

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"Defina Quando oferecer e Renovar abaixo de na página Buffs próprios, em Todas as configurações do Plantão de buffs."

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
L["NOTE_MACRO_FEED_PET"] = "Macro de Alim. Ajudante"
L["NOTE_MACRO_FOOD_WATER"] = "Macros de Comida e Água"
L["NOTE_MACRO_MANA_GEM"] = "Macro de Gema de Mana"
L["NOTE_MACRO_HEALTHSTONE"] = "Macro de Pedra de Vida"
L["NOTE_MACRO_BANDAGE"] = "Macro de Atadura"
L["NOTE_MACRO_HEALTH_POTION"] = "Macro de Poção de Vida"
L["NOTE_MACRO_MANA_POTION"] = "Macro de Poção de Mana"
L["NOTE_MACRO_FOOD"] = "Macro de Comida"
L["NOTE_MACRO_WATER"] = "Macro de Água"
L["NOTE_MACRO_SOULSTONE"] = "Macro de Pedra de Alma"
L["NOTE_MACRO_POISONS"] = "Macro de Venenos"
L["NOTE_MACRO_EXPLOSIVES"] = "Macro de Explosivos"
L["NOTE_MACRO_FISHING_LURE"] = "Macro de Isca de pesca"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Chamar, alimentar ou reviver"
L["NOTE_PET_MEND_CLICK"] = "Clique direito, ou em combate"
L["NOTE_HOLD_SHIFT"] = "Segure Shift"
L["NOTE_PET_FORCE_REVIVE"] = "Forçar reviver"
L["NOTE_HOLD_CONTROL"] = "Segure Ctrl"
L["NOTE_PET_DISMISS"] = "Dispensar"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Conjurar"
L["NOTE_CREATE"] = "Criar"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Clique direito de novo"
L["NOTE_CONJURE_LOWER_RANK"] = "Conjurar grau inferior"
L["NOTE_CREATE_LOWER_RANK"] = "Criar grau inferior"
L["NOTE_MAGE_TARGET_LEVEL"] =
	"Selecione como alvo um jogador de nível mais baixo para conjurar de acordo com o nível dele."
L["NOTE_WARLOCK_TARGET_LEVEL"] =
	"Selecione como alvo um jogador de nível mais baixo para criar uma de acordo com o nível dele."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "Aplicar na mão secundária"
L["NOTE_APPLY_MAIN_HAND"] = "Aplicar na mão principal"
L["NOTE_OPEN_POISONS_WINDOW"] = "Abrir a janela de Venenos"
L["NOTE_POISONS_REPLACED"] = "Substitui os venenos antigos automaticamente."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Bandagem"
L["LABEL_EXPLOSIVE"] = "Explosivo"
L["LABEL_FOOD"] = "Comida"
L["LABEL_HEALTH_POTION"] = "Poção de Cura"
L["LABEL_HEALTHSTONE"] = "Pedra de Vida"
L["LABEL_MANA_GEM"] = "Gema de Mana"
L["LABEL_MANA_POTION"] = "Poção de Mana"
L["LABEL_PET_FOOD"] = "Comida de Ajudante"
L["LABEL_POISON"] = "Veneno"
L["LABEL_SOULSTONE"] = "Pedra da Alma"
L["LABEL_WATER"] = "Água"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "Alternar"
L["MENU_OPEN"] = "Abrir"
L["MENU_CLOSE"] = "Fechar"
L["MENU_CLICK_LEFT"] = "Clique esquerdo"
L["MENU_CLICK_RIGHT"] = "Clique direito"
L["MENU_CLICK_MIDDLE"] = "Clique do meio"

-- The words on the right of a block's title.
L["MENU_ON"] = "Ativado"
L["MENU_OFF"] = "Desativado"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "Mais %d"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Mais recursos"
L["MENU_FEATURE_COUNT_ON"] = "%d ativados"
L["MENU_FEATURE_COUNT_OFF"] = "%d desativados"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "Macros de um clique para cada feitiço, sempre atualizadas."
L["MENU_OPEN_SPELLBOOK"] = "Abrir o Grimório Aprimorado"
L["MENU_CLOSE_SPELLBOOK"] = "Fechar o Grimório Aprimorado"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "Nenhuma comida de mascote nas suas bolsas."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "Macros de %s"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "Sozinho"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Quando você não está em grupo ou raide."
L["GROUP_CONTEXT_PARTY"] = "Grupo"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] =
	"Quando você está em grupo, inclusive em uma masmorra do localizador de grupos."
L["GROUP_CONTEXT_RAID"] = "Raide"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Quando você está em raide. A raide de um campo de batalha conta como Campo de batalha."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Campo de batalha"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"Quando você está em um campo de batalha ou arena, seja qual for o seu grupo."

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
	"Escolhe em quais níveis sua macro de Comida oferece %s. Escolha qualquer nível, só subindo de nível ou só no nível máximo. As caixas abaixo escolhem em quais grupos."
L["OPTIONS_MODE_CAPTION"] = "Quando usar"
L["OPTIONS_GROUPS_NONE"] = "Nada está marcado, então isto nunca é usado."
L["LEVEL_FILTER_ANY"] = "Em qualquer nível"
L["LEVEL_FILTER_LEVELING"] = "Subindo de nível"
L["LEVEL_FILTER_MAX_LEVEL"] = "No nível máximo"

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
L["INVENTORY_REPORT_TITLE"] = "Relatório de Inventário"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s Correio"
L["INVENTORY_REPORT_BAG"] = "%s Bolsas"
L["INVENTORY_REPORT_BANK"] = "%s Banco"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Total"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Macros que se atualizam sozinhas com sua melhor comida, água, poções e Pedras de Vida, uma lista de reabastecimento que compra e guarda no banco reagentes e munição, buffs que faltam com um clique, alertas de graus de feitiço baixos e macros de mouseover para cada feitiço."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "Grimório Aprimorado"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"Macros sob o mouse, no cursor e em si mesmo para cada feitiço de classe, criadas com um clique a partir de uma nova aba do grimório, sem sintaxe de macro. Elas se atualizam quando você sobe de nível, treina e troca de especialização. Clique com o botão direito para adicionar foco, parar lançamento, ataque automático, ataque do ajudante ou berloques."
L["SPELLBOOK_IS_OFF"] =
	"O Grimório Aprimorado está desativado. Ative-o em Opções > AddOns > Good to Go > Grimório Aprimorado."
L["SPELLBOOK_IN_COMBAT"] = "O Grimório Aprimorado abre quando o combate terminar."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Ativar mensagem de boas-vindas"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "Exibe uma mensagem de boas-vindas no chat ao entrar no jogo."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "Ativar botão do minimapa"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Mostra o botão do minimapa."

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
L["OPTIONS_FEATURES_HEADER"] = "Recursos"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"Mostra uma janela com todos do seu grupo que estão sem um buff que você pode dar. Clique em um ícone para lançá-lo."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"Mantém suas bolsas abastecidas a partir da sua lista de reabastecimento, comprando dos mercadores e movendo itens de e para o banco, e avisa quando algo está acabando. Desativado, tudo isso para, inclusive a janela da lista de reabastecimento. Suas listas continuam salvas."
L["SWITCH_SPELLBOOK"] = "Ativar Grimório Aprimorado"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"Adiciona ao seu grimório uma aba que cria macros sob o mouse, no cursor e em si mesmo para seus feitiços, e as mantém atualizadas conforme você sobe de nível e treina. Desativado, a aba some e as atualizações param. Nunca exclui uma macro; os botões de Excluir macros na página do Grimório Aprimorado fazem isso."
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"Desativar o Grimório Aprimorado? A aba sai do seu grimório, e as macros que ele criou param de se atualizar conforme você sobe de nível e treina. Isso não as exclui. Elas continuam nas suas barras de ação como estão agora."
L["SWITCH_MACROS"] = "Ativar Macros de Consumíveis"
L["SWITCH_MACROS_DESCRIPTION"] =
	"Mantém suas macros de Comida, Água, Poção e outros consumíveis apontadas para o melhor item das suas bolsas conforme elas mudam. Desativado, as atualizações param e cada macro fica como estava por último. Nunca exclui uma macro; desmarcá-la em Quais macros criar, na página Macros de Consumíveis, faz isso."
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"Desativar as Macros de Consumíveis? Suas macros param de se atualizar conforme suas bolsas mudam, então um botão pode continuar tentando usar um item que já acabou. Isso não as exclui. Elas continuam nas suas barras de ação como estão agora."
L["SWITCH_INVENTORY_REPORT"] = "Ativar Relatório de Inventário"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"Adiciona à dica de interface de um item quantas unidades você tem nas bolsas, no banco, no correio e nos seus outros personagens deste reino. Desative se outro addon já mostra essas contagens."
L["SWITCH_READINESS_REPORT"] = "Ativar Relatório de Prontidão"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"Quando uma verificação de jogadores prontos começa, e quando você entra em uma masmorra ou raide, exibe uma lista privada de tudo o que você ainda precisa resolver, como um buff, uma poção ou um equipamento danificado. Não diz nada quando você está pronto."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Ativar Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Exemplo"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "Redefinir"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "Redefinir posição"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "Coloca a janela de volta onde ela aparece pela primeira vez."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"O recurso %s está desativado, então estas configurações não estão sendo usadas. A chave dele fica na página %s."

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "Enviar mensagens em"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Define o idioma em que o Good to Go escreve quando sussurra para outros jogadores. Escolher outro idioma troca para o texto padrão dele, a menos que você tenha escrito o seu."
L["WHISPER_TEXT"] = "Mensagem de sussurro"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "Redefinir %s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "Volta este sussurro para o texto padrão no idioma em que você envia."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Adicionado a todo sussurro que o Good to Go envia, para que outros jogadores saibam que veio de um addon."
L["WHISPER_TOO_LONG"] = "Longo demais, então o texto padrão é enviado no lugar."
L["WHISPER_TEST"] = "Enviar teste para mim"
L["WHISPER_TEST_DESCRIPTION"] =
	"Sussurra o exemplo para você, para que veja exatamente como os outros jogadores verão."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre a interface de opções deste addon."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Abre sua lista de reabastecimento."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este addon foi criado por jogadores que amam este jogo e querem deixá-lo o mais divertido possível para todos. Nunca vamos pedir doações. A verdadeira satisfação é saber que nosso trabalho deixa o jogo um pouco melhor para você. Se for o caso, adoraríamos saber!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Veja algumas formas de nos ajudar a alcançar mais jogadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Envie seu feedback: Encontrou um bug ou teve uma ideia? Conte para a gente no Discord. Seu feedback nos ajuda a melhorar o addon, e pull requests são sempre bem-vindos."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Conte para um amigo: Conhece alguém que pode gostar deste addon? Conte para essa pessoa. O boca a boca ajuda mais jogadores a descobrir ótimos addons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorite no CurseForge: Abra o link do CurseForge abaixo, entre na sua conta e clique na estrela abaixo do botão Download. Os favoritos ajudam mais jogadores a descobrir o addon."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Dê uma estrela no GitHub: Abra o link do GitHub abaixo, entre na sua conta e clique em Star no canto superior direito. As estrelas ajudam o projeto a se qualificar para mais ferramentas gratuitas de desenvolvimento."

L["OPTIONS_FEEDBACK"] = "Feedback e suporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Links de feedback e suporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar um link, clique na caixa dele e pressione Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versão %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "Macros de Consumíveis"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"O Good to Go cria uma macro por consumível e a mantém atualizada conforme suas bolsas mudam, então o botão na sua barra sempre busca o melhor item que você está carregando. Escolha abaixo quais macros criar; as configurações de cada uma ficam em uma página própria, abaixo desta."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "Barras de ação"
L["OPTIONS_MACRO_NAMES"] = "Ativar nomes de macro nos botões"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Mostra o nome das macros nos botões da sua barra de ações, texto que o Good to Go oculta por padrão."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Quais macros criar"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Escolha quais macros o Good to Go cria e mantém. Desativar uma também a remove. Elas ficam na aba Macros gerais da janela de macros, prontas para arrastar para suas barras de ação."
L["OPTIONS_MACROS_WINDOW"] = "Janela de macros"
L["OPTIONS_OPEN"] = "Abrir"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"Abre a janela de macros do jogo na aba Macros gerais, onde ficam estas macros."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "Cria e mantém esta macro, e a remove quando você desmarca esta opção."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Comida e bebida"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"Suas macros de Comida e Água comem e bebem o melhor que você carrega. Estas opções mudam o que conta como o melhor e como você come e bebe. Comida com buff e pergaminhos, usados pelos seus buffs, têm páginas próprias no Plantão de buffs. Se você for mago, o clique direito conjura mais; selecione como alvo um jogador de nível mais baixo para conjurar de acordo com o nível dele."
L["OPTIONS_FOOD_ORDER_HEADER"] = "Qual comida vem primeiro"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"Entre duas comidas ou bebidas, suas macros usam a que mais restaura. Estas opções mudam essa ordem."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "Comer comida com buff quando não estiver Bem Alimentado"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'Sua macro de Comida come a comida com buff antes de qualquer outra coisa enquanto você estiver sem "%s", então comer para se curar também dá o buff. Desativado, ela fica guardada para o Plantão de buffs oferecer, a menos que seja tudo o que você carrega.'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "Comer comida com buff mesmo já Bem Alimentado"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'Enquanto você tiver "%s", suas macros de Comida e Água tratam a comida com buff como qualquer outra comida e comem o que mais restaura. Desativado, ela fica guardada até faltar o buff, a menos que seja tudo o que você carrega.'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "Proteção"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = "Inclui %s na verificação de buffs faltando."

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "Usar primeiro comida e água conjuradas"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'Suas macros de Comida e Água usam comida e água conjuradas antes de qualquer outra coisa, mesmo quando algo nas suas bolsas restaurar mais, já que elas não custam nada e somem pouco depois que você sai do jogo. Enquanto você estiver sem "%s", sua macro de Comida come primeiro a comida com buff se a opção "Comer comida com buff quando não estiver Bem Alimentado" estiver marcada.'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Escolhe em quais níveis comida e água conjuradas vêm primeiro. Escolha qualquer nível, só subindo de nível ou só no nível máximo. As caixas abaixo escolhem em quais grupos."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "Usar por último comida e água da lista de reabastecimento"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Entre duas comidas ou bebidas que restauram a mesma quantidade, suas macros de Comida e Água usam a que não está na sua lista de reabastecimento, guardando para depois o que o Restocker compra."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "Poções e Gemas de Mana"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"Suas macros de Poção de Cura, Poção de Mana e Gema de Mana usam o melhor que você carrega, com duas alternativas para quando acabar. Em uma luta longa o ícone pode mostrar o item errado, mas um clique sempre usa o melhor que estiver nas suas bolsas."
L["TAB_BANDAGES"] = "Bandagens"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"Sua macro de Bandagem usa a bandagem que mais cura entre as que sua perícia em Primeiros Socorros permite."
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "Para deixar uma bandagem fora da macro, adicione-a à Lista de Ignorados."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] =
	"A opção de Regeneração Rápida dos trolls fica na página Comida e bebida."
L["TAB_HEALTHSTONE"] = "Pedra de Vida"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"Sua macro de Pedra de Vida usa sua melhor Pedra de Vida, com pedras reservas. Em um bruxo, o clique direito cria uma e o clique do meio cria um Poço das Almas, se você o conhecer. Selecione como alvo um jogador de nível mais baixo para criar uma para o nível dele."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "Poções de Cura"
L["OPTIONS_POTIONS_USE_FOOD"] = "Usar comida na macro de Poção de Cura fora de combate"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"Fora de combate, sua macro de Poção de Cura come sua melhor comida. Em combate, ela usa suas poções como antes. Comida de ajudante e conjuração continuam na macro de Comida."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "Incluir poções com efeitos colaterais"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permite que sua macro de Poção de Cura use poções com uma desvantagem, como poções de cura que depois causam dano a você com o tempo. Desativada, ela as deixa de fora."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "Poções de Mana"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "Adicionar Runas e outros itens de mana à macro de Gema de Mana"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Classifica %s, %s e qualquer outro item de mana que compartilhe o tempo de recarga das Gemas de Mana, junto com suas Gemas de Mana, para que a macro de Gema de Mana use um deles quando for sua melhor opção ou quando você estiver sem gemas."
L["OPTIONS_POTIONS_USE_WATER"] = "Usar água na macro de Poção de Mana fora de combate"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"Fora de combate, sua macro de Poção de Mana bebe sua melhor água. Em combate, ela usa suas poções como antes. A conjuração continua na macro de Água."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permite que sua macro de Poção de Mana use poções com uma desvantagem, como as que têm efeitos colaterais aleatórios. Desativada, ela as deixa de fora."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "Combinar Pedras de Vida na macro de Poção de Cura"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Adiciona sua melhor Pedra de Vida ao final da macro de Poção de Cura, para que um clique use uma poção e uma Pedra de Vida."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "Renovar buffs de comida abaixo de"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'Considera expirados "%s" e o buff de comida do seu ajudante quando restar menos tempo que o seu limite, para que suas macros ofereçam um novo antes do combate.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Define o quão perto de expirar um buff pode chegar antes que suas macros ofereçam um novo."
L["REAPPLY_THRESHOLD_ONE"] = "1 minuto"
L["REAPPLY_THRESHOLD_MANY"] = "%d minutos"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "Buffs de Comida de Ajudante"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "Mantenha seu ajudante Bem Alimentado com sua macro de Comida."
L["OPTIONS_USE_PET_BUFFS"] = "Usar Buffs de Comida de Ajudante"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Adiciona comida de ajudante à sua macro de Comida quando falta o buff "%s" no seu ajudante, exceto em arenas.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Incluir tipos de Comida de Ajudante na verificação"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "Escolha o que Alimentar Ajudante dá ao seu ajudante."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Evitar Reagentes de Profissão"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	"Alimentar Ajudante ignora carne e peixe usados em culinária ou em profissões."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"Alimentar Ajudante ignora carne e peixe usados em culinária ou em profissões, como %s e %s."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Explosivos"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"Um clique detona o explosivo bem aos seus pés, melhor quando o alvo está no corpo a corpo. Seu outro clique o arremessa normalmente."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Configuração de cliques"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Escolhe qual clique arremessa o explosivo e qual o detona aos seus pés."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "Clique esquerdo @player"
L["EXPLOSIVES_MODE_TOSS"] = "Clique esquerdo arremessar"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "Isca de pesca"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"Cada clique faz o próximo passo que falta. Ele equipa seu equipamento de pesca, come comida de pesca e depois aplica sua melhor isca."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "Equipamento"
L["OPTIONS_FISHING_HEADER_FOOD"] = "Comida"
L["OPTIONS_FISHING_HEADER_LURES"] = "Iscas"
L["OPTIONS_FISHING_EQUIP_POLE"] = "Equipar vara de pescar"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"Equipa a melhor vara de pescar das suas bolsas que sua perícia em Pesca permite, se for melhor que a da sua mão."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "Equipar calças"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"Equipa as melhores calças de pesca das suas bolsas que você pode usar, quando superam as que você está usando."
L["OPTIONS_FISHING_EQUIP_HAT"] = "Equipar chapéu"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"Equipa o melhor chapéu de pesca das suas bolsas que você pode usar, quando supera o que você está usando."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "Equipar botas"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"Equipa as melhores botas de pesca das suas bolsas que você pode usar, quando superam as que você está usando."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "Equipar luvas"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] = "Equipa luvas das suas bolsas que tenham um encantamento de Pesca."
L["OPTIONS_FISHING_USE_FOOD"] = "Comer comida de pesca quando o bônus dela faltar"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"Come a melhor comida de pesca das suas bolsas quando você não tem o bônus de Pesca de Bem Alimentado dela."
L["OPTIONS_FISHING_USE_LURE"] = "Usar a melhor isca"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"Coloca na sua vara de pescar a melhor isca que sua perícia em Pesca permite quando ela não tem nenhuma."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "Macros de Classe"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"Opções para macros que só algumas classes usam. Ative Alimentar Ajudante, Pedra da Alma e Venenos em Macros de Consumíveis. A seção de cada classe aparece em todos os personagens."

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Opções de classe: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Opções raciais: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Requer o addon DruidMacroHelper. Ativado, suas macros de Poção de Cura, Poção de Mana e Pedra de Vida tiram você da forma, usam o item e colocam você de volta em Forma de Urso ou Forma de Felino, a que você escolher ao lado da caixa de seleção."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Usar DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Suas macros de Poção de Cura, Poção de Mana e Pedra de Vida tiram você da forma, usam o item e colocam você de volta nela. Requer DruidMacroHelper."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Escolhe para qual forma suas macros de mudança de forma fazem você voltar depois de usar o item."
L["DRUID_FORM_BEAR"] = "Voltar para Urso"
L["DRUID_FORM_CAT"] = "Voltar para Felino"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Mantém a macro de Venenos carregada com o melhor grau utilizável de cada tipo de veneno. Clique esquerdo aplica na mão secundária, clique direito na mão principal, e venenos existentes são substituídos automaticamente."
L["OPTIONS_POISON_MAIN_HAND"] = "Tipo de veneno da mão principal"
L["OPTIONS_POISON_OFF_HAND"] = "Tipo de veneno da mão secundária"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Escolhe o veneno que sua macro de Venenos aplica na sua mão principal com o clique direito."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Escolhe o veneno que sua macro de Venenos aplica na sua mão secundária com o clique esquerdo."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] = "Entre em furtividade ao sentar para comer, para descansar sem ser visto."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Ativar furtividade ao comer"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "Você lança %s ao se sentar para comer."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Ativar furtividade ao beber"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "Você lança %s ao se sentar para beber."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Escolha um. Você pode comer e beber ao mesmo tempo, mas comer ou beber depois de entrar em furtividade quebrará sua furtividade."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"Tenha como alvo um humanoide ou morto-vivo que você matou e sua macro lança %s enquanto o feitiço estiver pronto, poupando sua comida e bebida. Se não puder (o cadáver está fora de alcance ou o feitiço está em recarga), ela come ou bebe como sempre."
L["OPTIONS_CANNIBALIZE_EATING"] = "Usar %s em vez de comer"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"Enquanto seu alvo for um cadáver em que %s funcione e o feitiço estiver pronto, sua macro de Comida o lança em vez de comer. Caso contrário, ela come como sempre."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "Usar %s em vez de beber"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"Enquanto seu alvo for um cadáver em que %s funcione e o feitiço estiver pronto, sua macro de Água o lança em vez de beber. Caso contrário, ela bebe como sempre. Bebidas com buff continuam tendo prioridade."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s cura você até em combate, onde não dá para comer. Sua macro de Comida pode lançá-lo em combate, e sua macro de Bandagem fora dele, poupando suas bandagens."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "Usar %s em vez de comer em combate"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"Em combate, onde não dá para comer, sua macro de Comida lança %s no lugar. Fora de combate, ela come normalmente."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "Usar %s em vez de bandagem fora de combate"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"Fora de combate, enquanto %s estiver disponível, sua macro de Bandagem o lança no lugar, poupando suas bandagens. Em recarga, ou em combate, ela usa a bandagem normalmente."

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
L["TAB_IGNORE_LIST"] = "Lista de Ignorados"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Itens ignorados nunca são escolhidos por nenhuma macro. Comida, água, poções, qualquer coisa. A lista Global vale para todos os personagens; a lista de um personagem vale só para ele. Clique com o botão direito no botão do minimapa para ignorar sua melhor comida atual."
L["OPTIONS_IGNORE_GLOBAL"] = "Global"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	"Move este item para a lista Global, para que seja ignorado em todos os personagens."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Adicionar das bolsas"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Escolha qualquer coisa que você carrega. As bolsas se fecham quando a interface de opções abre, então isto substitui arrastar um item para cá."
L["OPTIONS_IGNORE_ADD_ID"] = "Adicionar por ID do item"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Digite um ID de item, ou dê Shift + Clique esquerdo em um link de item no chat enquanto este campo estiver ativo."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] = "Digite um ID de item, ou dê Shift + Clique esquerdo em um link de item no chat."
L["OPTIONS_IGNORE_REMOVE"] = "Remover"
L["OPTIONS_IGNORE_EMPTY"] = "Esta lista está vazia."
L["OPTIONS_IGNORE_CLEAR"] = "Limpar lista"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Remove todos os itens desta lista. Um personagem com a lista vazia sai da lista à esquerda, a menos que seja o que você está jogando."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "Remover todos os itens desta lista? Isso não pode ser desfeito."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Carregando ID: %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Mantém suas bolsas abastecidas a partir da sua lista de reabastecimento, comprando dos mercadores e movendo itens de e para o banco automaticamente. Digite %s para abrir a lista."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Abrir no banco"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "Abre sua lista de reabastecimento quando você visita o banco."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Abrir no mercador"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "Abre sua lista de reabastecimento quando você visita um mercador."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Lembretes"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] =
	"Escolha quando você recebe um aviso de que algo da sua lista de reabastecimento está acabando."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "Pouco significa abaixo de"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Um item conta como pouco quando você tem menos que esta parte do que sua lista de reabastecimento pede, e como em falta quando não tem nenhum. Acima disso, ele não é mencionado."
L["OPTIONS_RESTOCKER_REMIND"] = "Ativar lembretes de reabastecimento na cidade"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Exibe um lembrete no chat quando você está com pouco ou sem algo da sua lista de reabastecimento e chega a uma cidade ou vila, ou já está lá ao entrar no jogo."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "Ativar lembretes de reabastecimento no mercador"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Informa os itens com pouco estoque ou em falta quando você fecha a janela de um mercador."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Ativar lembretes de reabastecimento no banco"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Informa os itens com pouco estoque ou em falta quando você fecha o banco."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "Reserva de ouro"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] =
	"Separe uma quantia de ouro que as compras em mercadores nunca vão gastar."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Ativar reserva de ouro"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "O reabastecimento nunca gasta o ouro que você separar aqui."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "Define quanto ouro o reabastecimento sempre deixa com você."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "Comida substituta"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"Se um mercador não vende uma comida da sua lista de reabastecimento, oferece outra que ele vende e que cura o mesmo tanto."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "Oferecer substituição"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "Quando restarem menos de %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "Quando restar menos de %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"Só pergunta enquanto você carregar menos do que isso da comida que falta."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "Sempre comprar substitutos"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "Compra a comida substituta sem perguntar."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"Pergunta se deve comprar outra comida que cura o mesmo tanto quando um mercador não vende a da sua lista de reabastecimento."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "Este mercador não vende %s.\n\nComprar %s no lugar?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "Comprar"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "Agora não"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "Também em Opções > AddOns > Good to Go > Restocker."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "Verificação de munição"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "Você equipou %s.\n\nQuer trocar flechas por balas?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "Você equipou %s.\n\nQuer trocar balas por flechas?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "Trocar"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "Manter flechas"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "Manter balas"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "Trocar compra %s aqui."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"Este mercador não as vende. Ao trocar, elas são compradas no próximo que as venda."
L["RESTOCKER_AMMO_CHECK_BANK"] = "Trocar guarda %s no banco e retira %s se você tiver lá."
L["RESTOCKER_AMMO_CHECK_LATER"] = "Trocar guarda %s na sua próxima visita ao banco."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Escolhe se o lembrete fica em uma única linha ou adiciona uma linha para cada item com pouco estoque ou em falta."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "Quanto detalhar"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Simples"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Detalhado"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Tocar som"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Toca um alerta junto com o lembrete, para quando o chat está agitado."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Toque este som agora, esteja o som ativado ou não."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Janela da lista de reabastecimento"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "Escolha quando sua lista de reabastecimento se abre sozinha."
L["RESTOCKER_RESET_LIST_POSITION"] = "Posição da lista de reabastecimento"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "Posição de Básicos"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Mostra na dica de interface de um item quantas unidades dele você possui, somando todos os seus personagens neste reino. Entre no jogo com um personagem para adicionar as bolsas dele. Abra uma vez o banco e a caixa de correio dele para adicioná-los também."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Personagens registrados"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Relatório de Prontidão"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Quando uma verificação de jogadores prontos começa, e quando você entra em uma masmorra ou raide, exibe uma lista privada do que ainda precisa ser resolvido e não diz absolutamente nada quando está tudo pronto."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "Redefinir configurações do Relatório de Prontidão"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Restaura todas as caixas de seleção e os dois limites desta página para os valores padrão."
L["OPTIONS_READINESS_RESET_CONFIRM"] = "Redefinir todas as configurações do Relatório de Prontidão para o padrão?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Buffs faltando"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Itens faltando"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Personagem"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "Buffs que você deve ter antes do combate."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "Consumíveis que você deve carregar, e equipamento que vale a pena reparar."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "Configurações do seu personagem fáceis de esquecer."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Avisa quando falta um frasco. Um frasco, ou um elixir de batalha e um elixir guardião, já é suficiente."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = 'Avisa quando falta o buff "%s".'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'Avisa quando falta o buff "%s" no seu ajudante. Requer Usar Buffs de Comida de Ajudante ativado na página Macros de Classe, e um ajudante invocado.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"Avisa sobre buffs de pergaminho faltando, para os tipos de pergaminho marcados na página Pergaminhos do Plantão de buffs."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Avisa quando ninguém do seu grupo tem uma Pedra da Alma ativa; uma guardada na bolsa não conta. Só avisa um Bruxo que possa criar uma."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Avisa quando a arma da mão principal não tem encantamento temporário. Qualquer encantamento conta, e o aviso não aparece quando há um Xamã no seu grupo."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Avisa quando a arma da mão secundária não tem encantamento temporário. Qualquer encantamento conta. Uma pedra, um óleo, um veneno ou um buff de arma de Xamã servem."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"Avisa quando falta um encantamento temporário na arma da mão principal. Ladinos e Xamãs precisam de dois, um veneno ou imbuição ao lado de um óleo ou pedra; os demais, de qualquer um."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"Avisa quando falta um encantamento temporário na arma da mão secundária. Ladinos precisam de dois, um veneno ao lado de um óleo ou pedra; os demais, de qualquer um."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "Expirando em breve"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"Lista todos os buffs em você que estão prestes a expirar, não só os que o Good to Go aplica, e é independente de Renovar buffs de comida abaixo de na página Comida e bebida."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s minutos"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 minuto"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Define o quão perto de expirar um buff precisa estar para que o relatório o liste."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Avisa quando você não carrega nenhuma Pedra de Vida. Só avisa quando há um Bruxo no grupo a quem pedir, ou quando o Bruxo é você."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Avisa quando você não carrega nenhuma Gema de Mana. Só avisa um Mago que possa conjurar uma."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Avisa quando você não carrega nenhuma poção de cura, já que ninguém pode entregar uma para você no meio da luta."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Avisa quando você não carrega nenhuma poção de mana. Só avisa quando você está jogando com uma classe que usa mana."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	"Avisa quando você não carrega nenhuma bandagem que sua perícia em %s permita usar."
L["OPTIONS_READINESS_DURABILITY"] = "Equipamento danificado"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Mostra o link de cada item equipado abaixo dessa durabilidade, medida por item para que uma única arma quebrada ainda apareça."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Define o quão baixa a durabilidade de um item precisa ficar para que o relatório mostre o link dele."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Especialização atual"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"Mostra sua distribuição de talentos, e os pontos que você não gastou."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "Avisa quando sua marcação JxJ está ativa."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Equipamento não combativo equipado"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Mostra o link de itens equipados que não têm lugar em combate, como equipamento de montaria ou de pesca."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "Vigia de graus"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"Observa seu grupo em busca de feitiços lançados num grau inferior ao que quem lançou poderia usar, e avisa que um grau mais alto está esperando no instrutor. Um grau que o próprio jogo reduz, como um buff num jogador de nível baixo, nunca é informado."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"O %s faz o mesmo que o Vigia de graus, então o Good to Go o desativou. Recarregue a interface para fazer a troca; até lá, só o %s sussurra."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "Grau %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s sussurrou "Opt Out", então o Vigia de graus agora ignora essa pessoa. Para desfazer, abra Opções > AddOns > Good to Go > Vigia de graus > Jogadores ignorados.'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"Você lançou %s, e %s está disponível a partir do nível %d. Visite seu instrutor ou atualize suas barras de ação."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "Seu ajudante %s lançou %s, e %s está disponível a partir do nível %d do ajudante."
L["RANK_WATCH_PRINT_SELF_DEMON"] = "Seu %s lançou %s, e %s está disponível a partir do nível %d."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s lançou %s, e %s fica disponível para esse jogador a partir do nível %d."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] =
	"O ajudante %2$s de %1$s lançou %3$s, e %4$s fica disponível para ele a partir do nível %5$d do ajudante."
L["RANK_WATCH_PRINT_OTHER_DEMON"] =
	"O %2$s de %1$s lançou %3$s, e %4$s fica disponível para ele a partir do nível %5$d."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s vai sussurrar para o jogador."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "Ativar Vigia de graus"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"Avisa você, e sussurra para os membros do seu grupo, quando alguém lança um feitiço num grau inferior ao que poderia usar, para que saibam que é hora de visitar o instrutor."

L["RANK_WATCH_MESSAGES_HEADER"] = "Notificações"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] = "Como o Vigia de graus avisa um jogador que lançou um grau baixo."
L["RANK_WATCH_WHISPER"] = "Sussurrar aos membros do grupo"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"Sussurra para um membro do grupo que lançou um grau baixo. Quando vários jogadores do seu grupo usam o Vigia de graus ou o Rank Sentinel, só um deles sussurra."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"Define o que o Good to Go sussurra para um membro do grupo que lançou um grau baixo. {spell} vira o feitiço e o grau lançados, e {level} o nível em que sai um grau mais novo. Deixe vazio para não enviar sussurro."
L["RANK_WATCH_TIP_TOKENS"] = "Marcadores: %s o feitiço e o grau lançados, %s o nível do grau mais novo"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "Sussurro de ajudante"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"Define o que o Good to Go sussurra para um caçador cujo ajudante lançou um grau baixo. {pet} vira o nome do ajudante, {spell} o feitiço e o grau lançados, e {level} o nível de ajudante em que sai um grau mais novo. Deixe vazio para não enviar sussurro."
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"Marcadores: %s o nome do ajudante, %s o feitiço e o grau, %s o nível de ajudante do grau mais novo"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "Sussurro de demônio"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"Define o que o Good to Go sussurra para um bruxo cujo demônio lançou um grau baixo. {pet} vira o tipo de demônio, como diabrete, {spell} o feitiço e o grau lançados, e {level} o nível em que sai um grau mais novo. Deixe vazio para não enviar sussurro."
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"Marcadores: %s o tipo de demônio, %s o feitiço e o grau, %s o nível do grau mais novo"
L["RANK_WATCH_PRINT"] = "Exibir graus baixos do grupo"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"Exibe no seu chat o grau baixo de um membro do grupo. Seus próprios graus baixos sempre são exibidos."
L["RANK_WATCH_GRACE_HEADER"] = "Período de tolerância"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"Um grau novo só é informado depois que quem lançou já passou do nível dele por esta quantidade de níveis, para que ninguém seja avisado de um grau que acabou de alcançar e ainda não teve tempo de treinar."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "Tolerância no nível máximo"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"Para um personagem no nível máximo, ignora qualquer grau aprendido a até esta quantidade de níveis do máximo. Em 0, todo grau que ele poderia ter é informado."
L["RANK_WATCH_GRACE_LEVELING"] = "Tolerância ao subir de nível"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"Para um personagem ainda subindo de nível, ignora qualquer grau aprendido até esta quantidade de níveis abaixo do nível dele, dando tempo para ir até um instrutor."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 nível"
L["RANK_WATCH_GRACE_LEVELS"] = "%d níveis"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "Oferta de recusa"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'Define o que o Good to Go sussurra logo depois da segunda dica de grau de um jogador numa sessão. Diga para responder "Opt Out". Deixe vazio para não enviar a oferta.'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "Resposta de recusa"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'Define o que o Good to Go responde por sussurro a um membro do grupo que sussurra "Opt Out". Deixe vazio para não enviar resposta.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'Na segunda vez que o Vigia de graus sussurra para alguém numa sessão, ele explica em seguida como recusar as dicas. Se a pessoa sussurrar "Opt Out" para você enquanto estiver no seu grupo, ela vai para Jogadores ignorados, você responde confirmando e ela nunca mais recebe avisos de grau seus. Para deixar alguém em paz por conta própria, selecione essa pessoa como alvo e digite %s.'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "Quem sussurra pelo seu grupo agora? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "Você."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s, então você só vê o aviso no chat."
L["RANK_WATCH_WHISPERER_NONE"] = "Ninguém. Sussurrar aos membros do grupo está desativado."

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "Alertas de habilidades ao subir de nível"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"Quando você sobe de nível, o chat lista as novas habilidades que você pode aprender, do seu instrutor ou de uma missão de classe, cada uma como um link para passar o mouse."
L["SWITCH_ABILITY_ALERTS"] = "Ativar alertas de habilidades ao subir de nível"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"Quando você sobe de nível, lista no chat as novas habilidades que você pode aprender, do seu instrutor ou de uma missão de classe."
L["RANK_WATCH_LEVEL_UP_PAST"] = "Incluir habilidades puladas"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] =
	"Adiciona uma linha com as habilidades de níveis anteriores que você ainda não aprendeu."
L["RANK_WATCH_LEVEL_UP_PET"] = "Incluir habilidades do ajudante"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"Adiciona as habilidades do instrutor de ajudantes para caçadores, ou os grimórios do instrutor de demônios para bruxos, liberadas no seu novo nível."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "Incluir habilidades do ajudante puladas"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"Adiciona uma linha com as habilidades do instrutor de ajudantes de níveis anteriores que você ainda não aprendeu. Só caçadores. Bruxos não recebem esta linha, porque o jogo não informa quais grimórios um demônio aprendeu enquanto ele não está invocado."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "Jogadores ignorados"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "O Vigia de graus nunca informa sobre estes jogadores."
L["RANK_WATCH_IGNORED_NONE"] = "Ninguém ainda."
L["RANK_WATCH_IGNORED_REMOVE"] = "Parar de ignorar"
L["RANK_WATCH_IGNORE_TARGET"] = "Ignorar alvo"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "Adiciona à lista o jogador que você tem como alvo."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "Seu alvo"
L["RANK_WATCH_IGNORE_ADDED"] = "O Vigia de graus agora ignora %s."
L["RANK_WATCH_IGNORE_REMOVED"] = "O Vigia de graus volta a avisar sobre %s."
L["RANK_WATCH_IGNORE_NOT_FOUND"] =
	"Não foi possível encontrar %s. Entre em grupo com essa pessoa ou selecione-a como alvo e tente de novo."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "Selecione um jogador como alvo, ou digite %s."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore Nome"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"O Vigia de graus para de informar sobre esse jogador. Sem nome, ignora seu alvo."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"Os graus que o Vigia de graus informa, classe por classe. Desmarque um grau que você reduz de propósito e o Vigia de graus o deixa em paz. Todas as habilidades estão listadas. As que o Vigia de graus não monitora por padrão, como curas, talentos e o Grau 1 de Chamuscar, começam desmarcadas. O grau mais alto de uma habilidade fica acinzentado, já que não há nada acima dele."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (nível %d)"
L["RANK_WATCH_RANK_DESCRIPTION"] = "Informa este grau quando houver um mais alto disponível."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "O grau mais alto. Não há nada acima dele, então nunca é informado."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "Ajudantes de %s"
L["RANK_WATCH_TRACK_ALL"] = "Marcar todos"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "Informa todos os graus abaixo do mais alto nesta página."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "Informar todos os graus abaixo do mais alto na página %s?"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "Parar de informar todos os graus na página %s?"
L["RANK_WATCH_TRACK_NONE"] = "Desmarcar todos"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "Para de informar todos os graus desta página."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Já existe uma lista chamada "%s".'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "Não há item com ID %d."
L["RESTOCKER_DISABLED"] = "O Restocker está desativado. Ative-o em Opções > AddOns > Good to Go > Restocker."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = 'Nenhuma lista de reabastecimento chamada "%s".'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Reabastecimento concluído. Segure Shift ao abrir um mercador ou o banco para pular o reabastecimento. Digite %s para editar sua lista de reabastecimento."
L["RESTOCKER_COMPLETE_SHORT"] = "Reabastecimento concluído."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "Reabastecimento interrompido. Suas bolsas e seu banco estão cheios."
L["RESTOCKER_STOPPED_BANK_FULL"] = "Reabastecimento interrompido. Seu banco está cheio; libere um espaço e reabra-o."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Reabastecimento interrompido. Suas bolsas estão cheias; libere um espaço e reabra o banco."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Reabastecimento interrompido. Nenhum progresso foi possível."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "Reabastecimento interrompido. Não foi possível mover %s."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (excedente)"
L["RESTOCKER_STOPPED_ERROR"] = "Reabastecimento interrompido por um erro. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"Este mercador não tem todos os ingredientes de que seus venenos precisam. Nenhum será comprado."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "Lembre-se de reabastecer enquanto estiver na cidade! %s"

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
L["RESTOCKER_SHORT_BUY"] = "Faltam %d itens, %d para comprar."
L["RESTOCKER_SHORT_ONE_BUY"] = "Falta 1 item, 1 para comprar."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "Faltam %d itens. Comprar está desligado para eles."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "Falta 1 item. Comprar está desligado para ele."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Itens faltando"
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
L["RESTOCKER_LOW_ONE"] = "Você está com pouco de 1 item."
L["RESTOCKER_LOW_MANY"] = "Você está com pouco de %d itens."
L["RESTOCKER_OUT_ONE"] = "Você está sem 1 item."
L["RESTOCKER_OUT_MANY"] = "Você está sem %d itens."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "Você está sem 1 item, e com pouco de %d."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "Você está sem %d itens, e com pouco de %d."
L["RESTOCKER_STILL_LOW_ONE"] = "Você ainda está com pouco de 1 item."
L["RESTOCKER_STILL_LOW_MANY"] = "Você ainda está com pouco de %d itens."
L["RESTOCKER_STILL_OUT_ONE"] = "Você ainda está sem 1 item."
L["RESTOCKER_STILL_OUT_MANY"] = "Você ainda está sem %d itens."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "Você ainda está sem 1 item, e com pouco de %d."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "Você ainda está sem %d itens, e com pouco de %d."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Sua lista de reabastecimento recebeu melhorias."
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d passa a %s x%d."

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
L["RESTOCKER_RESTOCKED_ONE"] = "1 pedido de reabastecimento atendido."
L["RESTOCKER_RESTOCKED_MANY"] = "%d pedidos de reabastecimento atendidos."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 pedido de reabastecimento atendido em parte."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "%d pedidos de reabastecimento atendidos em parte."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "Você comprou %s por %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "Suas bolsas encheram antes de tudo ser comprado."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "Ouro insuficiente para concluir o reabastecimento."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"Você tem menos de %s, a reserva de ouro que separou, então nada foi comprado. Altere-a em Opções > AddOns > Good to Go > Restocker."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "Comandos da lista de reabastecimento"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[nome]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Adiciona uma lista com esse nome."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Exclui a lista com esse nome."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = 'Comando do Restocker desconhecido "%s". Digite %s para ver a lista.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Renomeia a lista atual para esse nome."
L["RESTOCKER_HELP_PROFILE_COPY"] = "Substitui a lista atual por uma cópia da lista com esse nome, após confirmação."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"Substituir todo o conteúdo de %s por uma cópia de %s? Isso não pode ser desfeito."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%s também é usada por %s."
L["RESTOCKER_REPLACE"] = "Substituir"
L["RESTOCKER_HELP_PROFILE_USE"] = "Troca este personagem para a lista com esse nome."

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
L["STARTER_POPUP_TITLE"] = "Básicos"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "Concluído"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "Ainda não há nada a adicionar para sua classe e nível."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"Adicionamos alguns básicos da sua classe à sua lista de reabastecimento. Desmarque os que não quiser."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"Sua lista de reabastecimento está vazia, então vamos adicionar alguns itens para você começar."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "Escolha os básicos que você quer manter abastecidos."
L["STARTER_POPUP_INTRO_HOW"] =
	"Tudo o que você marcar é reabastecido automaticamente sempre que você visitar um mercador ou o seu banco. A maioria dos básicos melhora sozinha conforme você sobe de nível, então você sempre terá o melhor disponível."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] = "Você sempre pode ajustar esta lista, ou adicionar mais itens depois, digitando %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Comida e água"
L["STARTER_POPUP_FOOD_HEADER"] = "Comida"
L["STARTER_POPUP_AMMO_HEADER"] = "Munição"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Balas"
L["STARTER_POPUP_ARROWS"] = "Flechas"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Reagentes e ferramentas"
L["STARTER_POPUP_POISONS_HEADER"] = "Venenos"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"Como %s, adicione o veneno pronto à sua lista, e o Good to Go compra os ingredientes automaticamente em qualquer mercador que venda todos eles."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Adiciona %s à sua lista de reabastecimento, mantendo %d nas suas bolsas e melhorando-os conforme você sobe de nível."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "Adiciona %s à sua lista de reabastecimento, mantendo %d nas suas bolsas."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 pilha"
L["STARTER_POPUP_STACK_MANY"] = "%d pilhas"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "Quantas pilhas manter em estoque, sendo que uma pilha equivale a %d."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Quantos manter em estoque, cada um em seu próprio espaço na bolsa, já que não empilham."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Lista de reabastecimento"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Filtrar itens..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Limpar"
L["RESTOCKER_ADD_BUTTON"] = "Adicionar"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Escolher básicos"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Escolha entre os básicos da sua classe e do seu nível. Eles incluem comida, água, munição, venenos e reagentes. Ao marcar um, ele é adicionado a esta lista; ao desmarcá-lo, ele é removido."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Adicionar um item"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Solte um item das suas bolsas aqui ou em qualquer lugar desta janela, ou digite um ID de item e pressione Enter."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Solte o item ou digite o ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Em vez disso, digite o ID."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Já está nesta lista."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Adicionar item das bolsas"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Todos os itens das suas bolsas que ainda não estão nesta lista, prontos para adicionar."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "Tudo nas suas bolsas já está nesta lista."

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
L["RESTOCKER_PROFILE_LABEL"] = "Lista"
L["RESTOCKER_PROFILE_TOOLTIP"] = "Troca este personagem para outra lista de reabastecimento."
L["RESTOCKER_USED_BY"] = "Usada por %s"
L["RESTOCKER_MANAGE"] = "Gerenciar listas"
L["RESTOCKER_MANAGE_TOOLTIP"] = "Comece uma nova lista, ou copie, renomeie ou exclua esta."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "Nova lista"
L["RESTOCKER_MANAGE_COPY"] = "Copiar esta lista para uma nova"
L["RESTOCKER_RENAME_PROFILE"] = "Renomear esta lista"
L["RESTOCKER_MANAGE_DELETE"] = "Excluir esta lista"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Usada por %d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s - Cópia"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Renomear"
L["RESTOCKER_RENAME_TOOLTIP"] = "Renomeia esta lista para todos os personagens que a usam."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Tem certeza de que deseja excluir esta lista?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] = "%s também a usa e, ao entrar no jogo, terá uma lista vazia com o mesmo nome."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s também a usam e, ao entrar no jogo, cada um terá uma lista vazia com o mesmo nome."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Você passará a usar %s."
L["RESTOCKER_DELETE_LIST_LAST"] = "É a única lista que resta, então você começará com uma nova lista vazia."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Isso não pode ser desfeito."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Melhorar conforme você sobe de nível"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Permite que o Good to Go substitua comida, água, munição, venenos, poções, pergaminhos e reagentes de classe por itens melhores conforme você sobe de nível."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "Melhoria"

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
L["RESTOCKER_COLUMN_WITHDRAW"] = "Pegar"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Guardar"
L["RESTOCKER_COLUMN_REPUTATION"] = "Rep."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Manter"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "Definir para todos os itens mostrados"
L["RESTOCKER_BULK_ON"] = "Ativar"
L["RESTOCKER_BULK_OFF"] = "Desativar"
L["RESTOCKER_BULK_SHOWN"] = "%d exibidos"

L["RESTOCKER_GROUP_OTHER"] = "Outros"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Novos"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Todos os itens"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "Nada nesta lista ainda"
L["RESTOCKER_EMPTY_BODY"] =
	"Escolha básicos como comida, água ou reagentes de classe, ou adicione qualquer coisa das suas bolsas pelo menu acima. Os itens desta lista são mantidos em estoque ou guardados no seu banco automaticamente, deixando suas bolsas organizadas."
L["RESTOCKER_EMPTY_DROP_HINT"] = "Soltar um item em qualquer lugar desta janela também o adiciona."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "Já tem uma lista em outro personagem? Escolha-a abaixo, em Lista."
L["RESTOCKER_NO_MATCH_FILTER"] = "Nada nesta lista corresponde ao seu filtro."
L["RESTOCKER_NO_MATCH_GROUP"] = "Não resta nada nesta categoria."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "Você removeu %s."
L["RESTOCKER_UNDO"] = "Desfazer"
L["RESTOCKER_UNDO_TOOLTIP"] = "Devolver este item à lista"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Remover este item da lista de reabastecimento"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "Você pode desfazer isso na linha do item até a lista mudar."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Manter nas suas bolsas"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	"Quantos manter nas suas bolsas. O número fica amarelo enquanto suas bolsas tiverem menos, e 0, com Guardar ativado, envia tudo para o banco."
L["RESTOCKER_BUY_LABEL"] = "Comprar"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Comprar do mercador"
L["RESTOCKER_BUY_TOOLTIP_BODY"] =
	"Compra a quantidade necessária do mercador quando a janela do mercador está aberta."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Extra"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Comprar extra"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Compra todo o estoque limitado que um mercador tem deste item, as mercadorias de poucas unidades que ele repõe devagar, mesmo acima do valor da coluna Manter."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Guardar no banco"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"Guarda os itens excedentes no banco quando o banco está aberto, ou todos eles com 0 na coluna Manter."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Pegar do banco"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "Pega os itens necessários do banco quando o banco está aberto."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] =
	"Pega os itens necessários do seu banco ou do banco da guilda quando qualquer um deles está aberto."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "%s retirado do banco da guilda."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% de desconto"
L["RESTOCKER_REPUTATION_ANY"] = "Qualquer"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Reputação exigida com o mercador"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Define a reputação que um mercador exige antes que o Good to Go compre dele. Cada nível também reduz o preço, %s em 5%%, %s em 10%%, %s em 15%% e %s em 20%%. Com um traço, compra de qualquer mercador."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	"Comprar está desativado para este item, então não há nada extra para comprar."
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	"Comprar está desativado para este item, então nenhuma reputação se aplica."
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "Este item não tem uma versão melhor para substituí-lo."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] =
	"Comida com buff nunca é aprimorada automaticamente, para que o buff que você escolheu continue o mesmo."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"O Good to Go desativou o %s, que ele substitui. Recarregar agora para que a cópia antiga pare de rodar?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "Recarregar agora"
L["POPUP_REPLACED_LATER"] = "Depois"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] =
	"{old} agora faz parte de {new}. Todas as suas configurações foram migradas, e {old} foi desativado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} agora faz parte de {new}, então foi desativado novamente."
L["HANDOVER_RELOAD"] = "Recarregar agora para concluir?"
L["HANDOVER_RELOAD_NOW"] = "Recarregar agora"
L["HANDOVER_LATER"] = "Depois"
L["HANDOVER_INSTALL"] = "{old} agora faz parte de {new}. Instale {new} para continuar recebendo atualizações."
L["HANDOVER_COPY_HINT"] = "Pressione {keys} para copiar o link."
L["HANDOVER_OKAY"] = "OK"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "Buffs de grupo"
L["RANK_WATCH_TRACKED_HEADER"] = "Graus informados"
L["TRACKED_SPELL_PENDING"] = "Feitiço nº %d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "Plantão de buffs"
L["BUFF_DUTY_DESCRIPTION"] = "Mostra quem está sem os seus buffs. Clique em um ícone para lançar."
L["BUFF_DUTY_ENABLE"] = "Ativar Plantão de buffs"
L["BUFF_DUTY_NO_BUFFS"] = "Sua classe não tem buffs nesta lista, então a janela nunca aparece neste personagem."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "Quando mostrar"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "Escolha quando a janela pode aparecer."
L["BUFF_DUTY_WHEN_NONE"] = "Nada está marcado, então a janela nunca aparece."
L["BUFF_DUTY_AURAS_HIDDEN"] =
	"O Plantão de buffs não consegue ver buffs aqui. O jogo os esconde dos addons nesta área."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"Define onde a janela aparece. Escolha em qualquer lugar, ou só dentro de uma instância, como uma masmorra ou raide."
L["BUFF_DUTY_WHERE_ALWAYS"] = "Em qualquer lugar"
L["BUFF_DUTY_WHERE_INSTANCE"] = "Em instância"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "Mostra a janela quando você joga com estas classes."
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "Mostra a janela quando você joga com esta classe."
L["BUFF_DUTY_HEADER"] = "Janela"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "Mantenha a janela onde você a deixou, ou tire-a do caminho em combate."
L["BUFF_DUTY_LOCK"] = "Travar janela"
L["BUFF_DUTY_LOCK_DESCRIPTION"] = "Impede que a janela seja movida. Destravada, arraste-a por qualquer ponto."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "Ocultar em combate"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"Oculta a janela durante o combate. A lista não pode ser atualizada em combate, então uma janela deixada à mostra mantém o último estado até o combate terminar."
L["BUFF_DUTY_SHOW_HEADER"] = "Mostrar na janela"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "Adicione à janela os seus próprios buffs."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"Peça buffs ao seu grupo e adicione à janela o seu alvo e os estranhos que buffaram você."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "Retribuir o favor"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"Lista os estranhos que buffaram você recentemente, com os buffs que você pode devolver a eles. Clique com o botão direito em um ícone para tirar alguém da lista."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "Buffar jogadores com JxJ ativado"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"Deixa o Plantão de buffs buffar jogadores com JxJ ativado, o que também ativa o seu. Desligado, enquanto seu JxJ não estiver ativado, ele os pula, assim como qualquer buff de grupo que os alcance, e avisa você no chat."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] =
	"Define por quanto tempo um estranho fica na lista após o último buff dele."
L["BUFF_DUTY_TARGET_ENABLE"] = "Seu alvo"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"Lista o seu alvo quando ele é um jogador de fora do seu grupo sem um buff que você pode dar."
L["BUFF_DUTY_TARGET_NPCS"] = "Incluir PNJs"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"Também lista um PNJ amistoso que você tem como alvo, como o soldado ferido de uma missão, com os buffs que você pode dar a ele."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "Renovar abaixo de 50%"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	"Oferece de novo um buff ao seu alvo quando restar metade da duração. Desligado, os buffs do seu alvo seguem Renovar buffs de grupo abaixo de."
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "Pedir buffs ao seu alvo"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"Quando seu alvo pode dar um buff que está faltando em você, mostra-o numa linha Pedir abaixo dele. Clique nele, ou aperte Lançar próximo buff, para sussurrar um pedido educado. Ninguém recebe pedido do mesmo buff mais de uma vez a cada 5 minutos."
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"Define o que o Good to Go sussurra ao seu alvo quando você pede um buff pela linha Pedir. {name} vira o nome dele e {spells} os buffs pedidos. Deixe vazio para não enviar sussurro."
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "Marcadores: %s o nome dele, %s os buffs"
L["BUFF_DUTY_ASK_OTHERS"] = "Pedir buffs"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"Adiciona à janela uma linha Pedir buffs. Ela mostra os buffs de raide de que seu grupo precisa e quantos jogadores precisam de cada um. Clique com o botão esquerdo em um para ver quem está sem ele e pedi-lo, ou com o botão direito para sussurrar aos jogadores que podem lançá-lo."
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	"Define o que o Good to Go sussurra para os jogadores que podem lançar um buff faltando quando você clica com o botão direito nele em Pedir buffs. {names} vira os jogadores sem o buff, ou quantos são, e {spell} o buff. Deixe vazio para não enviar sussurro."
L["BUFF_DUTY_ASK_TOKENS"] = "Marcadores: %s os jogadores sem o buff, ou quantos são, %s o buff"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "Renovação"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "Ofereça um buff de novo antes que ele acabe."
L["BUFF_DUTY_REFRESH"] = "Renovar abaixo de"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "Renovar buffs de grupo abaixo de"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"Define com quanto tempo restante um buff passa a contar como ausente, para que você possa renová-lo antes que ele acabe. Um buff que não dura mais do que isso só conta depois que acaba."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "Contar como tanques"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"Quem recebe os buffs que você oferece a Tanques, como Espinhos, quando não tem uma função própria."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"Define quando os jogadores desta classe contam como tanques. Uma função de tanque ou curador que eles tenham sempre vem primeiro."
L["BUFF_DUTY_TANKS_PETS"] = "Ajudantes"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"Define quando os ajudantes contam como tanques. Os ajudantes também recebem os buffs que você oferece a Todos."
L["BUFF_DUTY_TANKS_NEVER"] = "Nunca"
L["BUFF_DUTY_TANKS_SOLO"] = "Jogando sozinho"
L["BUFF_DUTY_TANKS_ALWAYS"] = "Sempre"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "Desativado"
L["BUFF_DUTY_AUDIENCE_TANK"] = "Tanques"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "Curadores"
L["BUFF_DUTY_AUDIENCE_ALL"] = "Todos"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "Define para quem oferecer %s."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"Escolha para quem cada buff é oferecido. Tanques e Curadores seguem a função no grupo, mas em raide só contam como tanques os jogadores marcados como %s. Quem não tiver função conta como Dano, a menos que Contar como tanques, abaixo, diga o contrário."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "Buffs próprios"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "Só em você"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"Todos os buffs que você pode lançar em si mesmo, fixados no topo da janela. Seus buffs de grupo também estão aqui, para quando estão em você. Em Buffs de grupo você escolhe quem mais os recebe."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "Qualquer aspecto conta."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "Qualquer uma das suas bênçãos conta."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "Qualquer armadura conta."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "Qualquer aura conta."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "Qualquer escudo conta."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "Qualquer armadura conta."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "Qualquer um dos dois buffs demoníacos conta."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "Desativado"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "Quando faltar"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "Frascos e elixires"
L["BUFF_DUTY_ROW_OTHER"] = "Outros buffs"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "Quando oferecer"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"Define quando a janela mostra estes buffs. Escolha sempre, em qualquer grupo ou raide, ou só em raide."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "Sempre"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "Em grupo ou raide"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "Em raide"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "Usar com %s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] = "Sua tecla %s também os lança. Desligado, eles são só um clique na janela."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	"Comida com buff que você carrega, oferecida na janela quando falta o buff dela. Para deixar uma de fora, desative-a em %s, nas Opções da janela."
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'Aparece enquanto você estiver sem "%s" e carregar comida com buff. Clique nele na janela para comer a melhor.'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "Pergaminhos"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "Consumíveis"
L["BUFF_DUTY_SCROLL_TYPES"] = "Tipos de Pergaminho"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	"Pergaminhos que você carrega, oferecidos na janela quando falta o buff deles. Para deixar um de fora, desative-o em Pergaminhos, nas Opções da janela."
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"Mostra um pergaminho para cada buff de pergaminho que estiver faltando enquanto você carregar esse pergaminho. Clique em um na janela para lê-lo. Os tipos de pergaminho observados são os marcados abaixo."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "Pergaminhos de mago"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"Pergaminhos de mago que você carrega e consegue ler, oferecidos na janela quando falta o encantamento, o familiar ou o buff deles. Para deixar um de fora, desative-o em Pergaminhos de mago nas Opções da janela."
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"Mostra cada pergaminho de mago nas suas bolsas que você consegue ler enquanto falta o encantamento, o familiar ou o buff dele. Clique em um na janela para lê-lo."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	"Frascos e elixires que você carrega, oferecidos na janela quando falta o buff deles. Para deixar um de fora, desative-o em Frascos e elixires, nas Opções da janela."
L["BUFF_DUTY_ELIXIRS"] = "Elixires"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"Mostra cada elixir nas suas bolsas cujo buff está faltando, a menos que um buff que você já tem ocupe o lugar dele. Clique em um na janela para bebê-lo."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"Outros consumíveis que você carrega, cada um com sua própria opção, oferecidos na janela quando falta o buff deles."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "Buffs de arma"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"Marque o que cada arma deve ter. A janela oferece quando estiver faltando ou acabando, se estiver nas suas bolsas e servir na arma."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "Óleos"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "Pedras"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "Iscas"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"Oferece %s para a sua arma (%s). Enquanto a arma não tiver nenhuma das opções marcadas, cada uma que você tiver é oferecida."
L["BUFF_DUTY_SELF_ENABLE"] = "Buffs próprios"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"Mostra no topo da janela seus próprios buffs quando estão faltando ou acabando. São os que só você pode lançar em si mesmo, como uma armadura ou Fogo Interior, e seus buffs de grupo em você. Escolha quais em Buffs próprios."
L["BUFF_DUTY_WEAPON_ENABLE"] = "Buffs de arma"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"Mostra os venenos, imbuições, óleos, pedras e iscas que estão faltando ou acabando nas suas armas, junto com seus buffs próprios no topo da janela. Clique em um para aplicá-lo. Escolha quais em Buffs de arma."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "Lançar em %s"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "Remover da lista"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "Aplica na sua arma (%s)."
L["BUFF_DUTY_TOOLTIP_USE"] = "Ninguém no seu grupo tem uma Pedra da Alma ainda. Usa uma em %s."
L["BUFF_DUTY_TOOLTIP_CREATE"] = "Ninguém no seu grupo tem uma Pedra da Alma ainda. Cria uma."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "A Pedra da Alma do seu grupo está prestes a acabar. Usa uma em %s."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "A Pedra da Alma do seu grupo está prestes a acabar. Cria uma."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "Nenhuma nas suas bolsas. Cria uma."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "Usa um das suas bolsas."
L["BUFF_DUTY_TOOLTIP_READ"] = "Lê um das suas bolsas."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "Opções"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "Todas as configurações do Plantão de buffs"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "Opacidade da janela"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "Fonte"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "Padrão do jogo"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "Tamanho da fonte"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "Mostrar lembrete de macro"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "Inventário em falta!"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "Mostrar no Plantão de buffs"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "Mostra esta categoria na janela do Plantão de buffs."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] = "Mostra estes buffs quando acabam, ou quando resta este tempo."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "Mostrar inventário em falta"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'Mostra "Inventário em falta!" na janela quando você está sem o buff e nada nas suas bolsas o dá.'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "Momento"
L["BUFF_DUTY_MENU_EXTRAS"] = "Extras"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "Nas suas bolsas"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "Nada nas suas bolsas."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "Nenhum buff para a sua classe."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "Nenhuma"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "Forma"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	"Escolhe a forma que a janela oferece enquanto você não estiver nela. Nenhuma nunca muda sua forma."
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "Outros jogadores"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "Grupo ou raide"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "Grupos da raide"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "Grupo %d"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "Jogadores da raide"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "Pular jogadores offline"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] =
	"Oferece %s na janela quando você está sem o buff dele. Desligado, é ignorado."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "Comida com buff"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "Come uma das suas bolsas. Fique sentado até ficar Bem Alimentado."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "Lança em %s e no grupo dele."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "Necessário para %s."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "Pedir a %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "Sussurra um pedido gentil para %s."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "Já pediu a %s. Você pode pedir de novo em %d min."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "Pedir (%s)"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "Sussurrar para %s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "Faltando"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d pessoas"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	"O Plantão de buffs está fechado até você entrar em um grupo, entrar de novo ou recarregar. Alternar, abaixo de Plantão de buffs no menu do minimapa, traz ele de volta."

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "Lançar próximo buff"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "Esperando %s chegar ao alcance."
L["BUFF_KEY_DONE"] = "Todo mundo buffado. Good to Go!"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s está fora da linha de visão."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s está fora de alcance."
L["BUFF_KEY_MOVING_ON"] = "Passando para %s."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	"%s foi pulado por estar com JxJ ativado. Para buffá-lo mesmo assim, ative Buffar jogadores com JxJ ativado."
L["BUFF_KEY_OFF"] = "O Plantão de buffs está desativado."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "Colocar o Plantão de buffs nas suas barras"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"Não foi possível criar a macro %s porque suas macros gerais estão cheias. Apague uma que você não usa mais e clique de novo."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "Não aprendidos"
L["SECTION_CONSUMABLES"] = "Macros de Consumíveis"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "Texto da macro"
L["MENU_GROUP_MACRO_STORAGE"] = "Armazenamento da macro"
L["MENU_MACRO_TAB_CHARACTER"] = "Personagem"
L["MENU_MACRO_TAB_GENERAL"] = "Gerais"
L["MENU_MACRO_TAB_NOTE"] = "Move a macro agora e a mantém nas suas barras de ação."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "Grau dinâmico"
L["MENU_DYNAMIC_RANK_NOTE"] =
	"O grau dinâmico, baseado no nível de um jogador amistoso, só é atualizado fora de combate."
L["MENU_CAST_AT_CURSOR"] = "Lançar no cursor"
L["MENU_TARGET_NEAREST_ENEMY"] = "Selecionar o inimigo mais próximo"
L["MENU_TARGET_NEAREST_FRIEND"] = "Selecionar o aliado mais próximo"
L["MENU_CAST_IF_SUMMONED"] = "Lançar %s se invocado"
L["MENU_NEVER_TURN_OFF"] = "Nunca desativar"
L["MENU_LEAVE_FORM_BEFORE"] = "Sair da forma antes de lançar"
L["MENU_RIGHT_CLICK_FOR"] = "Clique direito para %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "Clique direito para versão de grupo"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "%2$s (%1$d)"
L["MENU_ONCE_PER_COMBAT"] = "Lançar uma vez por combate"
L["MENU_ONCE_PER_TARGET"] = "Lançar uma vez por alvo"
L["MENU_HIDE_ERRORS"] = "Ocultar erros"
L["MENU_MUTE_ERRORS"] = "Silenciar erros"
L["MENU_SWITCH_TO"] = "Mudar para %s"
L["MENU_START_AUTO_ATTACK"] = "Iniciar ataque automático"
L["MENU_STOP_ATTACK"] = "Parar ataque"
L["MENU_START_AUTO_SHOT"] = "Iniciar disparo automático"
L["MENU_START_PET_ATTACK"] = "Iniciar ataque do ajudante"
L["MENU_START_WAND"] = "Iniciar varinha"
L["MENU_STOP_CASTING"] = "Parar lançamento"
L["MENU_STOP_CASTING_NOTE"] =
	"Use Parar lançamento em feitiços que não podem esperar, como interrupções e dissipações."
L["MENU_STOP_IF_CHANNELING"] = "Não ao canalizar"
L["MENU_STOP_IF_STEALTHED"] = "Não em furtividade"
L["MENU_DUPLICATE"] = "Duplicar"
L["MENU_DELETE"] = "Excluir"
L["MENU_DELETE_USED_ONE"] = "Usada em 1 barra"
L["MENU_DELETE_USED"] = "Usada em %d barras"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "Lançar"
L["MENU_HEADING_MACRO"] = "Macro"
L["MENU_GROUP_RANK"] = "Grau"
L["MENU_GROUP_WHEN"] = "Quando"
L["MENU_GROUP_FIRST"] = "Primeiro"
L["MENU_GROUP_THEN"] = "Depois"
L["MENU_GROUP_ERRORS"] = "Mensagens de erro"
L["MENU_GROUP_GROUPED"] = "Feitiços agrupados"
L["MENU_GROUP_TARGET"] = "Alvo"
L["MENU_PRIORITY_1"] = "Primeira prioridade"
L["MENU_PRIORITY_2"] = "Segunda prioridade"
L["MENU_PRIORITY_3"] = "Terceira prioridade"
L["MENU_UNIT_NONE"] = "Nenhum"
L["MENU_UNIT_TARGET"] = "Alvo"
L["MENU_UNIT_SELF"] = "Você mesmo"
L["MENU_UNIT_PET"] = "Ajudante"
L["MENU_UNIT_FOCUS"] = "Foco"
L["MENU_UNIT_TARGETS_TARGET"] = "Alvo do alvo"
L["MENU_UNIT_MOUSEOVER"] = "Sob o mouse"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "Depois, %s."
L["MENU_TARGET_THEN_NEXT"] = ", depois %s"
L["MENU_OPTIONS_COUNT"] = "%d opções"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d condicional"
L["MENU_CONDITIONS_COUNT"] = "%d condicionais"
L["MENU_HIGHEST"] = "Grau máximo"
L["MENU_ANY_TIME"] = "A qualquer momento"
L["MENU_IN_COMBAT"] = "Em combate"
L["MENU_EVERY_PRESS"] = "Toda vez"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] =
	"Ainda não aprendido. Marque agora e a macro passa a usá-lo quando você o aprender."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "Usar %s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "Condicionais"
L["MENU_RIGHT_CLICK_TAKEN"] = "Uma condicional usa o clique direito. Remova-a para ativar isto."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "Condicionais"
L["CONDITIONALS_HINT"] = "Verificadas de cima para baixo; a primeira que corresponder é lançada."
L["CONDITIONALS_OTHERWISE"] = "Caso contrário"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "e"
L["CONDITIONALS_AND_ADD"] = "+ E"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "Remove a segunda condição."
L["CONDITIONALS_ADD"] = "+ Adicionar condição"
L["CONDITIONALS_ADD_DESCRIPTION"] =
	"Adiciona uma linha no final. Escolha a condição dela e depois o feitiço que ela lança."
L["CONDITIONALS_ADD_LIMIT"] = "Até %d linhas. Cada uma aumenta o texto da macro, que comporta 255 bytes."
L["CONDITIONALS_PICK_SPELL"] = "Escolher um feitiço"
L["CONDITIONALS_PICKING"] = "Clique em um feitiço na página"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"Clique aqui e depois em um feitiço na página para lançá-lo nesta linha. Ou arraste um feitiço da página para este espaço."
L["CONDITIONALS_PICK_BANNER"] = "Clique em um feitiço para usá-lo. Esc ou clique direito cancela."
L["CONDITIONALS_CANNOT_PICK"] = "Só um feitiço aprendido pode ser lançado por uma condicional."
L["CONDITIONALS_EMPTY"] =
	"Nenhuma condição ainda. Adicione uma para lançar outro feitiço enquanto Shift estiver pressionado, em combate e mais."
L["CONDITIONALS_SHADOWED"] =
	"Nunca lança. A linha %d acima corresponde sempre que esta corresponde, e lança primeiro."
L["CONDITIONALS_KEY_DRAG"] = "Arraste um feitiço para cá"
L["CONDITIONALS_ACTION_DROP"] = "Lançar nesta linha"
L["CONDITIONALS_ACTION_PICK"] = "Escolher na página"
L["CONDITIONALS_ACTION_USE"] = "Usar em condicional"
L["CONDITIONALS_ACTION_CANCEL"] = "Cancelar escolha"
L["CONDITIONALS_REMOVE"] = "Remover"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "Remove esta linha."
L["CONDITIONALS_REORDER"] = "Reordenar"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"Arraste para outra linha para movê-la para lá. A primeira linha que corresponder é lançada."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s: %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Shift pressionado"
L["CONDITION_SHIFT_SHORT"] = "Shift"
L["CONDITION_SHIFT_DESCRIPTION"] = "Corresponde quando você segura Shift ao apertar a macro."
L["CONDITION_CTRL"] = "Ctrl pressionado"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "Corresponde quando você segura Ctrl ao apertar a macro."
L["CONDITION_ALT"] = "Alt pressionado"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "Corresponde quando você segura Alt ao apertar a macro."
L["CONDITION_RIGHT_CLICK"] = "Clique direito"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] =
	"Corresponde quando você clica com o botão direito na macro na sua barra de ação."
L["CONDITION_IN_COMBAT"] = "Em combate"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "Corresponde enquanto você está em combate."
L["CONDITION_OUT_OF_COMBAT"] = "Fora de combate"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "Corresponde enquanto você está fora de combate."
L["CONDITION_SPEC_1"] = "Especialização 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "Corresponde enquanto sua primeira especialização de talentos está ativa."
L["CONDITION_SPEC_2"] = "Especialização 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "Corresponde enquanto sua segunda especialização de talentos está ativa."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (atual)"
L["CONDITION_COMBAT_BLOCKED"] =
	"Indisponível enquanto Quando estiver definido como Em combate ou Fora de combate. A macro já não faz nada na outra situação, então isto sempre corresponderia, ou nunca."
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	"Indisponível enquanto Feitiços agrupados estiver com Clique direito para %s ativado, que já ocupa o clique direito. Desative isso para usar o clique direito aqui."

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "Sequência de lançamento"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d etapas"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "Sequência de lançamento"
L["CAST_SEQUENCE_HINT"] =
	"Cada clique lança a próxima etapa. Uma etapa que falha é tentada de novo no clique seguinte."
L["CAST_SEQUENCE_FIRST"] = "Primeiro"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "O feitiço da própria macro sempre vem primeiro."
L["CAST_SEQUENCE_ADD"] = "+ Adicionar etapa"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "Adiciona uma etapa no final. Depois escolha o feitiço que ela lança."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"Até %d etapas depois do feitiço da macro. Cada uma aumenta o texto da macro, que comporta 255 bytes."
L["CAST_SEQUENCE_CANNOT_PICK"] =
	"Só um feitiço aprendido, e não Atirar, pode ser uma etapa de uma sequência de lançamento."
L["CAST_SEQUENCE_ACTION_DROP"] = "Lançar nesta etapa"
L["CAST_SEQUENCE_ACTION_USE"] = "Usar na sequência de lançamento"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "Remove esta etapa."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "Arraste para outra etapa para movê-la para lá."
L["CAST_SEQUENCE_END"] = "Depois da última etapa"
L["CAST_SEQUENCE_END_LOOP"] = "Recomeçar"
L["CAST_SEQUENCE_END_STOP"] = "Parar"
L["CAST_SEQUENCE_RESET"] = "Recomeçar quando"
L["CAST_SEQUENCE_RESET_NEVER"] = "Desativado"
L["CAST_SEQUENCE_RESET_TARGET"] = "Mudança de alvo"
L["CAST_SEQUENCE_RESET_COMBAT"] = "Fim do combate"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Shift pressionado"
L["CAST_SEQUENCE_RESET_CTRL"] = "Ctrl pressionado"
L["CAST_SEQUENCE_RESET_ALT"] = "Alt pressionado"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "Segundos sem uso"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "Desativado"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d segundos"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	"Para de vez. Depois da última etapa, esta macro não faz nada até você alterá-la ou recarregar. Para ela recomeçar, escolha algo em Recomeçar quando ou Segundos sem uso."
L["CAST_SEQUENCE_PET_BLOCKED"] =
	"Fica em espera enquanto Lançar se invocado lança %s, que escreve uma linha de lançamento própria. Desative isso para usar a sequência."
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"Clique aqui e depois em um feitiço na página para lançá-lo nesta etapa. Ou arraste um feitiço da página para este espaço."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "Sequência de %d etapas"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "Mostrar todos os graus dos feitiços"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "Mostrar feitiços agrupados"
L["SETTINGS_SHOW_UNLEARNED"] = "Mostrar feitiços não aprendidos"
L["SETTINGS_MARK_ALL_PLACED"] = "Marcar todos os feitiços como colocados"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	"Nenhuma macro desta página brilha mais, esteja ou não nas suas barras. Um feitiço que você aprender depois continua brilhando até ser colocado. Destacar de novo feitiços não colocados, no menu da engrenagem, desfaz isso."
L["SETTINGS_HIGHLIGHT_AGAIN"] = "Destacar de novo feitiços não colocados"
L["SORT_BY_CATEGORY"] = "Ordenar por categoria"
L["SORT_BY_SCHOOL"] = "Ordenar por escola"
L["CATEGORY_ATTACKS"] = "Ataques"
L["CATEGORY_FINISHERS"] = "Finalizadores"
L["CATEGORY_CROWD_CONTROL"] = "Controle de multidão"
L["CATEGORY_HYBRID"] = "Híbridos"
L["CATEGORY_HEALS"] = "Curas"
L["CATEGORY_BUFFS"] = "Bônus"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "Recargas ofensivas"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "Recargas defensivas"
L["CATEGORY_SELF_BUFFS"] = "Bônus próprios"
L["CATEGORY_SHOCKS"] = "Choques"
L["CATEGORY_TRAPS"] = "Armadilhas"
L["CATEGORY_TOTEMS"] = "Totens"
L["CATEGORY_SEALS"] = "Selos"
L["CATEGORY_BLESSINGS"] = "Bênçãos"
L["CATEGORY_CURSES"] = "Maldições"
L["CATEGORY_PETS"] = "Ajudantes"
L["KIND_RESURRECT"] = "Ressurreições"
L["CATEGORY_TELEPORTS"] = "Teleportes e portais"
L["CATEGORY_UTILITY"] = "Utilidade"
L["CATEGORY_THREAT"] = "Provocações e ameaça"
L["SUBCATEGORY_BASIC_ATTACKS"] = "Ataques básicos"
L["CATEGORY_STANCES"] = "Posturas"
L["CATEGORY_FORMS"] = "Formas"
L["CATEGORY_AURAS"] = "Auras"
L["CATEGORY_ASPECTS"] = "Aspectos"
L["CATEGORY_RACIALS"] = "Raciais"
L["CATEGORY_TRACKING"] = "Rastreamento"
L["CATEGORY_PROFESSIONS"] = "Profissões"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "Ajudante"
L["SUBTEXT_CURSOR"] = "No cursor"
L["SUBTEXT_STANCE"] = "Postura"
L["SUBTEXT_USE_ITEMS"] = "Usar itens"
L["SUBTEXT_PET_ATTACK"] = "Ataque ajudante"
L["SUBTEXT_DYNAMIC_RANK"] = "Grau dinâm."
L["SUBTEXT_DYNAMIC_ITEM"] = "Item dinâm."
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "Grau dinâm., Item dinâm."
L["SUBTEXT_MAX_RANK"] = "Grau máximo"
L["SUBTEXT_TARGET_ENEMY"] = "Inimigo próximo"
L["SUBTEXT_TARGET_FRIEND"] = "Aliado próximo"
L["SUBTEXT_TARGET_PRIORITY"] = "Alvo"
L["SUBTEXT_GROUPED_SPELLS"] = "Agrupado"
L["SUBTEXT_ONCE_PER_COMBAT"] = "1 por combate"
L["SUBTEXT_ONCE_PER_TARGET"] = "1 por alvo"
L["SUBTEXT_NO_COMBAT"] = "Fora de combate"
L["SUBTEXT_LEAVE_FORM"] = "Sai da forma"
L["SUBTEXT_NO_TOGGLE"] = "Nunca desativa"
L["SUBTEXT_WAND"] = "Varinha"
L["SUBTEXT_START_ATTACK"] = "Ataque auto."
L["SUBTEXT_STOP_ATTACK"] = "Para ataque"
L["SUBTEXT_STOP_CASTING"] = "Para lançam."
L["SUBTEXT_STOP_IF_CHANNELING"] = "Não ao canalizar"
L["SUBTEXT_STOP_IF_STEALTHED"] = "Não em furtividade"
L["SUBTEXT_HIDE_ERRORS"] = "Sem erros"
L["SUBTEXT_MUTE_ERRORS"] = "Erros mudos"
L["SUBTEXT_OPTIONS_COUNT"] = "%d opções"
L["SUBTEXT_TOO_LONG"] = "Muito longa"
L["SUBTEXT_LEARN_LEVEL"] = "Nível %d"
L["SUBTEXT_TALENT"] = "Talento"
L["SUBTEXT_LEARN_RANK"] = "Aprender %s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "Ensinar ao ajudante"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "Ainda não aprendido"
L["TOOLTIP_LEARN_LEVEL"] = "Seu instrutor de classe ensina no nível %d."
L["TOOLTIP_LEARN_TALENT"] = "Aprendido pelos seus talentos."
L["TOOLTIP_NOT_ON_BARS"] = "Não está nas suas barras de ação"
L["TOOLTIP_TOO_LONG"] = "Longa demais com %d / %d bytes. Desative uma opção para encurtá-la."
L["TOOLTIP_OPTIONS_ON"] = "Opções ativadas: %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "Clicar ou arrastar"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "Colocar nas suas barras de ação"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "Clique direito"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "Opções da macro"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "Configurações e Lista de Ignorados"
L["MENU_CONSUMABLE_SETTINGS"] = "Configurações: %s"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "Clique do meio"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "Redefinir opções da macro"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "Redefinir %2$s (%1$d)"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s voltou às opções padrão."
L["CHAT_CATEGORY_OPTIONS_RESET"] = "Todas as macros em %s voltaram às opções padrão."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "Redefinir as opções da macro de %s?"
L["POPUP_RESET_MACRO_BOTH"] = "As condicionais e a sequência de lançamento dela também são apagadas."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "As condicionais dela também são apagadas."
L["POPUP_RESET_MACRO_SEQUENCE"] = "A sequência de lançamento dela também é apagada."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "Excluir a macro de %s?"
L["POPUP_RESET_CATEGORY"] = "Redefinir as opções de todas as macros em %s?"
L["POPUP_RESET_CATEGORY_NOTE"] = "As condicionais e sequências de lançamento delas também são apagadas."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "Macro de %s"

L["TOOLTIP_KEY_CLICK"] = "Clicar"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "Mostrar no Grimório Aprimorado"
L["WHATS_NEXT_CLICK_PET"] = "Mostrar no Grimório do Ajudante"

-- Page: Layout
L["PAGE_EMPTY"] = "Ainda não há macros. Visite seu instrutor de classe para aprender seus primeiros feitiços."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "Nenhuma macro corresponde. Limpe a caixa do filtro ou escolha %s."
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "Tudo aqui já está nas suas barras. Escolha %s para ver todos os feitiços."
L["PAGE_FILTER"] = "Filtrar feitiços"
L["FILTER_ALL_SCHOOLS"] = "Todas as escolas"
L["FILTER_ALL_CATEGORIES"] = "Todas as categorias"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "Não está nas suas barras"
L["PAGE_MACRO_SLOTS"] = "Espaços de macro"
L["TOOLTIP_MACRO_SLOTS"] =
	"Cada macro que você coloca ocupa um espaço de macro. Os espaços de personagem são deste personagem e são preenchidos primeiro. Os espaços gerais são compartilhados por todos os personagens da sua conta."
L["PAGE_MACRO_GENERAL"] = "Gerais"
L["PAGE_MACRO_CHARACTER"] = "Personagem"
L["PAGE_NO_MATCHES_FOR"] = 'Nenhum feitiço corresponde a "%s".'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(continuação)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "Próximos Passos"
L["WHATS_NEXT_EMPTY"] = "Nenhum feitiço para listar."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	"Nada novo para aprender agora. Marque %s no menu da engrenagem para ver o que você já aprendeu."
L["WHATS_NEXT_ALL_SOURCES"] = "Todas as origens"
L["WHATS_NEXT_ANY_LEVEL"] = "Qualquer nível"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "Disponível agora"
L["WHATS_NEXT_TRAIN_ALL"] = "Treinar tudo"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "Total"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "Treinar %d feitiços por %s?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "Treinar 1 feitiço por %s?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "Treinou %d de %d por %s. Ouro insuficiente para %s."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "Ouro insuficiente para %s."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "Agora você pode aprender:"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "Não se esqueça, você também pode aprender:"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "Seu ajudante agora pode aprender:"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "Não se esqueça, seu ajudante também pode aprender:"
L["LEVEL_UP_DEMON_SPELLS"] = "Seus demônios agora podem aprender:"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "Disponível agora"
L["WHATS_NEXT_STATUS_SOON"] = "Em breve"
L["WHATS_NEXT_STATUS_LATER"] = "Ainda indisponível"
L["WHATS_NEXT_STATUS_MISSING"] = "Requer outro feitiço"
L["WHATS_NEXT_STATUS_TALENT"] = "Talentos não escolhidos"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "Talentos e runas não escolhidos"
L["WHATS_NEXT_STATUS_KNOWN"] = "Conhecidos"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "Disponível agora"
L["WHATS_NEXT_SHORT_SOON"] = "Em breve"
L["WHATS_NEXT_SHORT_LATER"] = "Ainda não"
L["WHATS_NEXT_SHORT_MISSING"] = "Requer outro feitiço"
L["WHATS_NEXT_SHORT_TALENT"] = "Não escolhido"
L["WHATS_NEXT_SHORT_KNOWN"] = "Conhecido"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "Feitiço inicial"
L["WHATS_NEXT_SOURCE_TRAINER"] = "Instrutor"
L["WHATS_NEXT_SOURCE_BOOK"] = "Livro"
L["WHATS_NEXT_SOURCE_QUEST"] = "Missão"
L["WHATS_NEXT_SOURCE_TALENT"] = "Talento"
L["WHATS_NEXT_SOURCE_RUNE"] = "Runa"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "Aprendido com"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "Nível necessário"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "Sua classe já começa com ele."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "Seu instrutor de classe o ensina."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "Um item o ensina, como um livro de uma masmorra ou raide."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "Uma missão de classe o ensina. Seu instrutor de classe pode indicar o caminho."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "Gaste um ponto de talento nele para aprendê-lo."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "Grave a runa dele para aprendê-lo."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "Aprenda %s primeiro."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "Graus de %s"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Shift + Clique esquerdo"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "Mostrar link no chat"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "Ordenar por disponibilidade"
L["WHATS_NEXT_SORT_LEVEL"] = "Ordenar por nível"
L["WHATS_NEXT_SHOW_KNOWN"] = "Mostrar feitiços conhecidos"
L["WHATS_NEXT_SHOW_TALENTS"] = "Mostrar talentos não escolhidos"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "Mostrar talentos e runas não escolhidos"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "Grimório do Ajudante"
L["PET_SPELLBOOK_EMPTY"] = "Seu ajudante não tem feitiços para listar."
L["PET_SPELLBOOK_NO_PET"] = "Nenhum ajudante invocado. Invoque seu ajudante para ver os feitiços dele."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "Habilidades"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "Passivas"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "Automático ativado"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "Automático desativado"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "Próximos Passos do Ajudante"
L["WHATS_NEXT_PET_EMPTY"] = "Nenhuma habilidade de ajudante para listar."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	"Nada novo para aprender agora. Marque %s no menu da engrenagem para ver o que seu ajudante já sabe."
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s, nível %d, %s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s: %d de %d"
L["WHATS_NEXT_PET_NO_PET"] = "Nenhum ajudante invocado. Mostrando o que você aprendeu com Treinamento de Feras."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] = "Nenhum ajudante invocado. Invoque seu ajudante para ver o que ele já conhece."
L["WHATS_NEXT_PET_NO_DEMON"] = "Nenhum demônio invocado. Invoque um para ver o que ele já conhece."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "Pronto para ensinar"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "Habilidades de outras famílias"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "Pronto para ensinar"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "Outra família"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "Instrutor de ajudantes"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "Instrutor de caçadores"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "Domesticação"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "Instrutor de demônios"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "Nível de ajudante necessário"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"Um instrutor de ajudantes a ensina a você. Depois ensine-a ao seu ajudante com Treinamento de Feras."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] =
	"Seu instrutor de caçadores a ensina ao ajudante que você tem invocado."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"Domestique uma fera que a conheça e lute ao lado dela até aprendê-la. Depois ensine-a a qualquer ajudante que possa aprendê-la com Treinamento de Feras."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"Domestique uma fera que a conheça e seu novo ajudante já virá com ela. Nada a ensina a um ajudante que você já tem."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] = "Você a conhece. Ensine-a ao seu ajudante com Treinamento de Feras."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"Compre o grimório dela com um instrutor de demônios e use-o enquanto o demônio que a aprende estiver invocado."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "Seu instrutor de demônios a ensina."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "Grimório"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] =
	"O grimório dela está nas suas bolsas. Use-o enquanto este demônio estiver invocado."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "Seu ajudante não pode aprendê-la."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "Feras que a conhecem"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "Mostrar habilidades conhecidas"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "Mostrar habilidades de outras famílias"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "Teclas de atalho"
L["OPTIONS_KEY_SET"] = "Definir tecla"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Abre a lista de teclas de atalho do jogo, onde o Good to Go tem sua própria seção."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"Abre e fecha o Grimório Aprimorado. Ele também tem sua própria aba no seu grimório."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"Lança o próximo buff que a janela do Plantão de buffs oferece, um por toque na tecla, fora de combate."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"Para acioná-lo a partir de uma macro, copie a linha abaixo para ela. Clique na linha e pressione Ctrl+A e Ctrl+C."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "Dicas de grau de feitiço"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	"A dica de cada habilidade lista seus graus, cada um marcado como Conhecido ou com o nível que exige. É uma checagem rápida de que você está usando seu melhor grau, para jogar sempre no seu melhor. Os graus não aparecem durante o combate, para que suas dicas fiquem curtas quando mais importa."
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "Ativar dicas de grau de feitiço"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"Adiciona os graus de cada habilidade à dica dela nas suas barras de ação, no grimório do jogo e em outros addons. Desativado, essas dicas ficam como o jogo as mostra. A própria janela do Grimório Aprimorado mostra os graus de qualquer forma."
L["OPTIONS_SWAP_NEW_RANKS"] = "Trocar os novos graus nas suas barras"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"Ao fechar a janela de um instrutor de classe, cada feitiço que você acabou de aprender toma o lugar dos graus inferiores nas suas barras de ação. Em combate, isso espera o combate acabar."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "%s Grau %d trocado pelo Grau %d em 1 botão."
L["SPELLBOOK_RANK_SWAP_BARS"] = "%s Grau %d trocado pelo Grau %d em %d botões."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "Novos graus de %d feitiços colocados em %d botões."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "Atualizar graus antigos nas suas barras"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d botões"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 botão"
L["OPTIONS_DELETE_MACROS_HEADER"] = "Excluir macros"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"Exclui as macros que o Grimório Aprimorado criou, o que também as tira das suas barras de ação. Suas próprias macros nunca são tocadas, e a página recria qualquer uma delas quando você clica nela ou a arrasta."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "Macros deste personagem"
L["OPTIONS_DELETE"] = "Excluir"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"Exclui as macros do Grimório Aprimorado da aba de macros deste personagem. Seus outros personagens mantêm as deles até você fazer o mesmo neles."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"Excluir todas as macros do Grimório Aprimorado deste personagem? Elas também saem das suas barras de ação."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"Exclui as macros do Grimório Aprimorado da aba Macros gerais, compartilhada por todos os personagens da sua conta, então seus outros personagens também perdem as deles ali."
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"Excluir todas as macros gerais do Grimório Aprimorado? Todos os personagens da sua conta as perdem, e elas também saem das suas barras de ação."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "Mostrar/ocultar Grimório Aprimorado"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] = "Por segurança, a lista de teclas de atalho não pode ser aberta durante o combate."
L["KEY_BINDINGS_LOCATION"] = "Abra o menu do jogo, depois %s, depois %s, e procure a seção Good to Go."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] =
	"Não há espaços de macro livres. Apague algumas das suas macros em /m para abrir espaço."
L["ERROR_MACRO_WINDOW_OPEN"] = "Feche a janela de macros primeiro."
L["ERROR_MACRO_COMBAT"] = "Macros não podem mudar durante o combate. Tente de novo quando ele terminar."
L["CHAT_MACROS_DELETED"] = "%d macros excluídas."
L["CHAT_MACROS_DELETED_ONE"] = "1 macro excluída."
L["CHAT_MACRO_TOO_LONG"] =
	'A macro "%s" tem %d bytes com as opções ativadas, acima dos %d que cabem em uma macro. Desative uma opção para encurtá-la.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'A macro "%s" tem %d bytes, acima dos %d que cabem em uma macro, então a última linha dela é cortada.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "Reabastecer Moeda"
L["CURRENCY_REPLENISH_OPEN"] = "Abrir Reabastecer Moeda"
L["CURRENCY_REPLENISH_CLOSE"] = "Fechar Reabastecer Moeda"
L["CURRENCY_REPLENISH_OPTIONS"] = "Opções"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "Todas as configurações de Reabastecer Moeda"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "Banco"
L["CURRENCY_REPLENISH_NO_BANK"] = "Nenhum"
L["CURRENCY_REPLENISH_CHARACTER"] = "Personagem"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "Valor atual"
L["CURRENCY_REPLENISH_KEEPS"] = "Valor-alvo"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "Registrado há %s"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "Seu banco envia o ouro, então nunca é reabastecido."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "Outro valor"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "Valor-alvo de %s, em ouro\n\nDeixe vazio para desativar."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "Pular reposições abaixo de %s"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"O reabastecimento deixa de fora um personagem a quem falta menos de %s, que não vale uma correspondência."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "Reabastecer"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "Enviar o excedente ao banco"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "Enviando."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "Escolha um banco primeiro."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "Defina primeiro seu Valor-alvo."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "No seu valor-alvo de %s ou abaixo dele."
L["CURRENCY_REPLENISH_REASON_FULL"] = "Todos estão cheios."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "Entre com seus outros personagens para adicioná-los aqui."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "Defina primeiro o Valor-alvo de alguém."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "Ouro insuficiente."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "%s enviado para %s."
L["CURRENCY_REPLENISH_REPLENISHED"] = "%d personagens reabastecidos com %s."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "%d personagem reabastecido com %s."
L["CURRENCY_REPLENISH_SHORT_BY"] = "Faltam %2$s para %1$s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "Sem ouro. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "Parado em %s. A correspondência não foi enviada."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "Parado em %s. A caixa de correio fechou."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "Parado em %s. Ouro insuficiente para a correspondência."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "Reabastecer Moeda"
L["SWITCH_CURRENCY_REPLENISH"] = "Ativar Reabastecer Moeda"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Adiciona uma aba de moedas à caixa de correio. Seus personagens enviam ao personagem banco o ouro acima do que mantêm, e o banco os reabastece até esse valor. Desativado remove a aba; seu banco e seus valores-alvo continuam salvos."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Escolha um personagem banco e quanto ouro cada personagem mantém, pela aba de moedas da caixa de correio. Seus outros personagens enviam ao banco o que têm acima do Valor-alvo, e o banco os reabastece até esse valor."
