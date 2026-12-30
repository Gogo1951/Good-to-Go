local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "itIT")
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
	"Versione %s. Le impostazioni (inclusa l'opzione per disattivare questo messaggio) si trovano in Opzioni > AddOn > Good to Go. Ti piace questo add-on? Parlane a un amico, aggiungilo ai preferiti su CurseForge o dagli una stella su GitHub. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Aiuta Good to Go a salire di livello"
L["OPTIONS_LEVEL_UP_THANKS"] = "Grazie per aver scelto Good to Go!"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Benda"
L["MACRO_EXPLOSIVES"] = "- Esplosivi"
L["MACRO_FEED_PET"] = "- Nutri Famiglio"
L["MACRO_FISHING_LURE"] = "- Esca da pesca"
L["MACRO_FOOD"] = "- Cibo"
L["MACRO_HEALTH_POTION"] = "- Poz. Salute"
L["MACRO_HEALTHSTONE"] = "- Pietra Salute"
L["MACRO_MANA_GEM"] = "- Gemma di Mana"
L["MACRO_MANA_POTION"] = "- Poz. Mana"
L["MACRO_POISONS"] = "- Veleni"
L["MACRO_SOULSTONE"] = "- Pietra Anima"
L["MACRO_WATER"] = "- Acqua"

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
L["LIST_OR_PAIR_FORMAT"] = "%s o %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s o %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "E altri %d."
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
L["REMOVE_CHARACTER"] = "Rimuovi personaggio"
L["REMOVE_CHARACTER_CONFIRM"] =
	"Rimuovere %s?\n\nI suoi oggetti, il suo oro e la sua scelta della lista di rifornimento vengono cancellati ovunque in Good to Go. Accedendo con quel personaggio verrà aggiunto di nuovo."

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

L["DIET_BREAD"] = "Pane"
L["DIET_CHEESE"] = "Formaggio"
L["DIET_FISH"] = "Pesce"
L["DIET_FRUIT"] = "Frutta"
L["DIET_FUNGUS"] = "Funghi"
L["DIET_MEAT"] = "Carne"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"Sembra che tu abbia trovato un bug! Non è possibile usare %s (%s) in %s > %s (%s). Segnalacelo, così potremo risolverlo. Grazie! %s"
L["MESSAGE_NO_ITEM"] = "Nessun oggetto adatto (%s) trovato nelle tue borse."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"Alcune macro di Good to Go non sono state create perché i tuoi spazi macro sono pieni. Libera uno spazio eliminando le macro che non usi più, oppure disattiva le macro di Good to Go che non ti servono in Opzioni > AddOn > Good to Go > Macro dei consumabili."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"Le tue macro sono pronte. Digita %s, apri la scheda %s e trascina - Cibo, - Acqua e le altre sulle tue barre delle azioni."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s ora è nella lista ignorati di questo personaggio."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s non è più nella lista ignorati di questo personaggio."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "Rimosso 1 oggetto dalla lista ignorati di questo personaggio."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "Rimossi %d oggetti dalla lista ignorati di questo personaggio."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"Per sicurezza, l'interfaccia delle opzioni non può essere aperta durante il combattimento."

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

L["READINESS_TITLE"] = "Rapporto di preparazione"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "Niente da sistemare. È tutto pronto."
L["READINESS_AURAS_HIDDEN"] =
	"Qui il gioco nasconde i potenziamenti agli add-on, quindi il rapporto non può controllarli."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Potenziamenti mancanti:"
L["READINESS_EXPIRING"] = "In scadenza:"
L["READINESS_MISSING_ITEMS"] = "Oggetti mancanti:"
L["READINESS_DAMAGED_GEAR"] = "Equipaggiamento danneggiato:"
L["READINESS_CHARACTER"] = "Personaggio:"
L["READINESS_QUESTIONABLE_GEAR"] = "Equipaggiamento non da combattimento:"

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
L["READINESS_FLASK"] = "Tonico o 2x elisir"
L["READINESS_PET_FORMAT"] = "%s (famiglio)"
L["READINESS_SCROLLS"] = "Pergamene"
L["READINESS_SOULSTONE"] = "Pietra dell'Anima inattiva"
L["READINESS_HEALTHSTONE"] = "Pietra della Salute"
L["READINESS_MANA_GEM"] = "Gemma di Mana"
L["READINESS_HEALING_POTION"] = "Pozione di Cura"
L["READINESS_MANA_POTION"] = "Pozione di Mana"
L["READINESS_BANDAGES"] = "Bende"
L["READINESS_PVP_ON"] = "PvP attivo"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d min"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s meno di 1 min"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 punto talento non speso"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d punti talento non spesi"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "Al momento non hai alcun cibo utile per il tuo famiglio."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "Al momento non conosci %s, %s, %s o %s."
L["TIP_NO_HAND_POISON"] = "Hai esaurito il veleno scelto per quest'arma."
L["FISHING_ALL_SET"] = "Sei pronto per pescare."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "Al momento non conosci %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "Non ne hai più nelle borse (%s). Fai clic destro su %s per evocarne ancora."
L["TIP_EMPTY_CREATE"] = "Non ne hai più nelle borse (%s). Fai clic destro su %s per crearne una."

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
L["MINIMAP_BEST_FOOD"] = "Cibo attuale"
L["MINIMAP_NO_FOOD"] = "Nessun cibo nelle tue borse che la macro Cibo possa usare."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "Lista ignorati"
L["MINIMAP_IGNORE_LIST_NOTE"] = "Clicca su un oggetto per toglierlo dalla lista."
L["MENU_IGNORE"] = "Ignora"
L["MENU_CLEAR_IGNORE"] = "Svuota lista ignorati"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "Complimenti, hai le scorte al completo!"
L["MINIMAP_RESTOCKER_EMPTY"] = "La tua lista è vuota. Aprila per scegliere i beni essenziali o aggiungere oggetti."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "Non sei a corto di nulla e non hai finito niente."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "Compra e deposita in banca gli oggetti della tua lista."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "Mostra il Rapporto di preparazione"
L["MENU_OPTIONS"] = "Opzioni di GtG"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "In pausa"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	"In pausa finché non entri in un gruppo, rientri nel gioco, ricarichi l'interfaccia o clicchi su Attiva/disattiva."
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "Nascosto"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] =
	"Disattivato per questa classe. Spuntala in Classi, dentro Tutte le impostazioni del Turno dei potenziamenti."
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] =
	"Nascosto qui. %s non è spuntato in Quando mostrare, dentro Tutte le impostazioni del Turno dei potenziamenti."
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	"Nascosto qui. %s è impostato su In istanza in Quando mostrare, dentro Tutte le impostazioni del Turno dei potenziamenti."

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"Imposta Quando proporre e Rinnova sotto nella pagina Potenziamenti personali, dentro Tutte le impostazioni del Turno dei potenziamenti."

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
L["NOTE_MACRO_FEED_PET"] = "Macro Nutri Famiglio"
L["NOTE_MACRO_FOOD_WATER"] = "Macro Cibo e Acqua"
L["NOTE_MACRO_MANA_GEM"] = "Macro Gemma di Mana"
L["NOTE_MACRO_HEALTHSTONE"] = "Macro Pietra Salute"
L["NOTE_MACRO_BANDAGE"] = "Macro Benda"
L["NOTE_MACRO_HEALTH_POTION"] = "Macro Pozione di Salute"
L["NOTE_MACRO_MANA_POTION"] = "Macro Pozione di Mana"
L["NOTE_MACRO_FOOD"] = "Macro Cibo"
L["NOTE_MACRO_WATER"] = "Macro Acqua"
L["NOTE_MACRO_SOULSTONE"] = "Macro Pietra Anima"
L["NOTE_MACRO_POISONS"] = "Macro Veleni"
L["NOTE_MACRO_EXPLOSIVES"] = "Macro Esplosivi"
L["NOTE_MACRO_FISHING_LURE"] = "Macro Esca da pesca"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Richiama, nutri o rianima"
L["NOTE_PET_MEND_CLICK"] = "Clic destro, o in combattimento"
L["NOTE_HOLD_SHIFT"] = "Tieni premuto Maiusc"
L["NOTE_PET_FORCE_REVIVE"] = "Forza la rianimazione"
L["NOTE_HOLD_CONTROL"] = "Tieni premuto Ctrl"
L["NOTE_PET_DISMISS"] = "Congeda"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Evoca"
L["NOTE_CREATE"] = "Crea"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Clic destro di nuovo"
L["NOTE_CONJURE_LOWER_RANK"] = "Evoca il grado inferiore"
L["NOTE_CREATE_LOWER_RANK"] = "Crea il grado inferiore"
L["NOTE_MAGE_TARGET_LEVEL"] = "Seleziona un giocatore di livello inferiore per evocare in base al suo livello."
L["NOTE_WARLOCK_TARGET_LEVEL"] = "Seleziona un giocatore di livello inferiore per crearne una in base al suo livello."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "Applica alla mano secondaria"
L["NOTE_APPLY_MAIN_HAND"] = "Applica alla mano primaria"
L["NOTE_OPEN_POISONS_WINDOW"] = "Apri la finestra dei veleni"
L["NOTE_POISONS_REPLACED"] = "Sostituisce automaticamente i vecchi veleni."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Benda"
L["LABEL_EXPLOSIVE"] = "Esplosivo"
L["LABEL_FOOD"] = "Cibo"
L["LABEL_HEALTH_POTION"] = "Pozione di Salute"
L["LABEL_HEALTHSTONE"] = "Pietra della Salute"
L["LABEL_MANA_GEM"] = "Gemma di Mana"
L["LABEL_MANA_POTION"] = "Pozione di Mana"
L["LABEL_PET_FOOD"] = "Cibo per famigli"
L["LABEL_POISON"] = "Veleno"
L["LABEL_SOULSTONE"] = "Pietra dell'Anima"
L["LABEL_WATER"] = "Acqua"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "Attiva/disattiva"
L["MENU_OPEN"] = "Apri"
L["MENU_CLOSE"] = "Chiudi"
L["MENU_CLICK_LEFT"] = "Clic sinistro"
L["MENU_CLICK_RIGHT"] = "Clic destro"
L["MENU_CLICK_MIDDLE"] = "Clic centrale"

-- The words on the right of a block's title.
L["MENU_ON"] = "Attivo"
L["MENU_OFF"] = "Disattivo"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "Altri %d"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Altre funzioni"
L["MENU_FEATURE_COUNT_ON"] = "%d attive"
L["MENU_FEATURE_COUNT_OFF"] = "%d disattive"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "Macro con un clic per ogni incantesimo, sempre aggiornate."
L["MENU_OPEN_SPELLBOOK"] = "Apri il Libro degli incantesimi avanzato"
L["MENU_CLOSE_SPELLBOOK"] = "Chiudi il Libro degli incantesimi avanzato"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "Nessun cibo per famigli nelle tue borse."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "Macro (%s)"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid.
]]
L["GROUP_CONTEXT_SOLO"] = "Da solo"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Quando non sei in un gruppo o in un'incursione."
L["GROUP_CONTEXT_PARTY"] = "Gruppo"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] =
	"Quando sei in un gruppo, anche in una spedizione trovata con la ricerca di gruppo."
L["GROUP_CONTEXT_RAID"] = "Incursione"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Quando sei in un'incursione. L'incursione di un campo di battaglia conta come Campo di battaglia."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Campo di battaglia"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"Quando sei in un campo di battaglia o in un'arena, qualunque sia il tuo gruppo."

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
	'Determina a quali livelli la tua macro Cibo propone "%s". Scegli qualsiasi livello, solo mentre sali di livello o solo al livello massimo. Le caselle qui sotto determinano in quali gruppi.'
L["OPTIONS_MODE_CAPTION"] = "Quando usarlo"
L["OPTIONS_GROUPS_NONE"] = "Non è spuntato nulla, quindi non viene mai usato."
L["LEVEL_FILTER_ANY"] = "A qualsiasi livello"
L["LEVEL_FILTER_LEVELING"] = "Mentre sali di livello"
L["LEVEL_FILTER_MAX_LEVEL"] = "Al livello massimo"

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
L["INVENTORY_REPORT_TITLE"] = "Rapporto di inventario"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s Posta"
L["INVENTORY_REPORT_BAG"] = "%s Borse"
L["INVENTORY_REPORT_BANK"] = "%s Banca"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Totale"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Macro che si aggiornano da sole con il tuo cibo, acqua, pozioni e Pietre della Salute migliori, una lista di rifornimento che compra e deposita in banca reagenti e munizioni, potenziamenti mancanti con un clic, avvisi sui gradi bassi degli incantesimi e macro mouseover per ogni incantesimo."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "Libro degli incantesimi avanzato"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"Macro al passaggio del mouse, sul cursore e su te stesso per ogni incantesimo di classe, create con un clic da una nuova scheda del libro degli incantesimi, senza sintassi delle macro. Si aggiornano quando sali di livello, ti addestri o cambi specializzazione. Fai clic destro per aggiungere focus, interruzione del lancio, attacco automatico, attacco del famiglio o monili."
L["SPELLBOOK_IS_OFF"] =
	"Il Libro degli incantesimi avanzato è disattivato. Attivalo in Opzioni > AddOn > Good to Go > Libro degli incantesimi avanzato."
L["SPELLBOOK_IN_COMBAT"] = "Il Libro degli incantesimi avanzato si apre quando finisce il combattimento."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Attiva il messaggio di benvenuto"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "Mostra un messaggio di benvenuto in chat all'accesso."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "Attiva il pulsante della minimappa"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Mostra il pulsante della minimappa."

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
L["OPTIONS_FEATURES_HEADER"] = "Funzionalità"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"Mostra una finestra con tutti i membri del tuo gruppo a cui manca un potenziamento che puoi dare. Fai clic su un'icona per lanciarlo."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"Tiene rifornite le tue borse in base alla tua lista di rifornimento, comprando dai mercanti e spostando oggetti da e verso la banca, e ti avvisa quando le scorte scarseggiano. Se lo disattivi si ferma tutto, compresa la finestra della lista di rifornimento. Le tue liste restano salvate."
L["SWITCH_SPELLBOOK"] = "Attiva il Libro degli incantesimi avanzato"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"Aggiunge al tuo libro degli incantesimi una scheda che crea macro al passaggio del mouse, sul cursore e su te stesso per i tuoi incantesimi, e le tiene aggiornate mentre sali di livello e ti addestri. Se lo disattivi, la scheda sparisce e gli aggiornamenti si fermano. Non elimina mai una macro; lo fanno i pulsanti Elimina macro nella pagina Libro degli incantesimi avanzato."
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"Disattivare il Libro degli incantesimi avanzato? La sua scheda scompare dal libro degli incantesimi e le macro che ha creato smettono di aggiornarsi mentre sali di livello e ti addestri. Non vengono eliminate. Restano sulle tue barre delle azioni così come sono ora."
L["SWITCH_MACROS"] = "Attiva le macro dei consumabili"
L["SWITCH_MACROS_DESCRIPTION"] =
	"Mantiene le tue macro di cibo, acqua, pozioni e altri consumabili puntate sul miglior oggetto nelle tue borse man mano che il contenuto cambia. Se lo disattivi, gli aggiornamenti si fermano e ogni macro resta com'era l'ultima volta. Non elimina mai una macro; per farlo, togli la spunta in Macro da creare nella pagina Macro dei consumabili."
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"Disattivare le macro dei consumabili? Le tue macro smettono di aggiornarsi quando cambia il contenuto delle borse, quindi un pulsante potrebbe continuare a cercare un oggetto che hai finito. Non vengono eliminate. Restano sulle tue barre delle azioni così come sono ora."
L["SWITCH_INVENTORY_REPORT"] = "Attiva il Rapporto di inventario"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"Aggiunge al tooltip di un oggetto quanti ne hai nelle borse, in banca, nella posta e sugli altri personaggi di questo reame. Disattivalo se un altro add-on mostra già questi conteggi."
L["SWITCH_READINESS_REPORT"] = "Attiva il Rapporto di preparazione"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"Quando inizia un appello, e quando entri in una spedizione o in un'incursione, mostra in privato un elenco di ciò che devi ancora sistemare, come un potenziamento mancante, una pozione o l'equipaggiamento danneggiato. Non dice nulla se sei pronto."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Attiva il Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Esempio"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "Ripristina"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "Ripristina posizione"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "Riporta la finestra dove appare all'inizio."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"La funzione %s è disattivata, quindi queste impostazioni non vengono usate. Il suo interruttore è nella pagina %s."

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "Invia i messaggi in"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Imposta la lingua in cui Good to Go scrive quando sussurra agli altri giocatori. Scegliendo un'altra lingua viene inserito il suo testo predefinito, a meno che tu non abbia scritto il tuo."
L["WHISPER_TEXT"] = "Messaggio sussurrato"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "Ripristina %s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "Riporta questo sussurro al testo predefinito nella lingua in cui invii."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Aggiunto a ogni sussurro inviato da Good to Go, così gli altri giocatori capiscono che arriva da un add-on."
L["WHISPER_TOO_LONG"] = "Troppo lungo, quindi verrà inviato il testo predefinito."
L["WHISPER_TEST"] = "Inviami una prova"
L["WHISPER_TEST_DESCRIPTION"] = "Ti sussurra l'esempio, così lo vedi esattamente come lo vedranno gli altri giocatori."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Apre l'interfaccia delle opzioni di questo add-on."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Apre la tua lista di rifornimento."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"Questo add-on è stato creato da giocatori che amano questo gioco e vogliono renderlo il più divertente possibile per tutti. Non chiederemo mai donazioni. La vera soddisfazione è sapere che il nostro lavoro rende il gioco un po' migliore per te. Se è così, ci piacerebbe saperlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Ecco alcuni modi in cui puoi aiutarci a raggiungere più giocatori."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Condividi il tuo feedback: Hai trovato un bug o hai un'idea? Faccelo sapere su Discord. Il tuo feedback ci aiuta a migliorare l'add-on, e le pull request sono sempre benvenute."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Dillo a un amico: Conosci qualcuno a cui potrebbe piacere questo add-on? Parlagliene. Il passaparola aiuta più giocatori a scoprire ottimi add-on."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Preferito su CurseForge: Apri il link di CurseForge qui sotto, accedi e clicca sulla stella sotto il pulsante Download. I preferiti aiutano più giocatori a scoprire l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Stella su GitHub: Apri il link di GitHub qui sotto, accedi e clicca su Star in alto a destra. Le stelle aiutano il progetto ad accedere a più strumenti gratuiti per sviluppatori."

L["OPTIONS_FEEDBACK"] = "Feedback e supporto"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Link di feedback e supporto"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Per copiare un link, clicca sulla sua casella, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_VERSION"] = "Versione %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "Macro dei consumabili"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go crea una macro per ogni consumabile e la tiene aggiornata mentre il contenuto delle tue borse cambia, così il pulsante sulla barra punta sempre al miglior oggetto che hai con te. Scegli qui sotto quali macro creare; le impostazioni di ciascuna sono in una pagina propria, sotto questa."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "Barre delle azioni"
L["OPTIONS_MACRO_NAMES"] = "Attiva i nomi delle macro sui pulsanti"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Mostra sui pulsanti della barra delle azioni il nome delle macro, che Good to Go nasconde per impostazione predefinita."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Macro da creare"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Scegli quali macro Good to Go crea e mantiene. Disattivarne una la rimuove anche. Si trovano nella scheda Macro generali della finestra delle macro, pronte da trascinare sulle tue barre delle azioni."
L["OPTIONS_MACROS_WINDOW"] = "Finestra delle macro"
L["OPTIONS_OPEN"] = "Apri"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"Apre la finestra delle macro del gioco sulla scheda Macro generali, dove si trovano queste macro."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "Crea e mantiene questa macro e la rimuove quando togli la spunta."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Cibo e bevande"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"Le tue macro Cibo e Acqua mangiano e bevono il meglio che hai con te. Queste opzioni cambiano cosa conta come il meglio e come mangi e bevi. Il cibo potenziante e le pergamene, usati per i loro potenziamenti, hanno pagine proprie sotto Turno dei potenziamenti. Se sei un mago, il clic destro ne evoca altro; seleziona un giocatore di livello inferiore per evocare in base al suo livello."
L["OPTIONS_FOOD_ORDER_HEADER"] = "Quale cibo viene prima"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"Tra due cibi o bevande, le tue macro usano quello che ripristina di più. Queste opzioni cambiano quell'ordine."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "Mangia cibo potenziante quando non sei Ben nutrito"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	'La tua macro Cibo mangia il cibo potenziante prima di qualsiasi altra cosa finché ti manca "%s", così mangiare per curarti ti dà anche il potenziamento. Disattivato, lo conserva perché il Turno dei potenziamenti te lo offra, a meno che non sia tutto ciò che hai.'
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "Mangia cibo potenziante anche se già Ben nutrito"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	'Finché hai "%s", le tue macro Cibo e Acqua trattano il cibo potenziante come qualsiasi altro cibo e mangiano quello che ripristina di più. Disattivato, lo conserva finché non ti manca il potenziamento, a meno che non sia tutto ciò che hai.'

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "Protezione"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = 'Include "%s" nel controllo dei potenziamenti mancanti.'

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "Usa prima cibo e acqua evocati"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	'Le tue macro Cibo e Acqua usano cibo e acqua evocati prima di qualsiasi altra cosa, anche se qualcosa nelle tue borse ripristina di più, perché non costano nulla e svaniscono poco dopo la disconnessione. Finché ti manca "%s", la tua macro Cibo mangia prima il cibo potenziante se è spuntata l\'opzione "Mangia cibo potenziante quando non sei Ben nutrito".'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Determina a quali livelli cibo e acqua evocati hanno la precedenza. Scegli qualsiasi livello, solo mentre sali di livello o solo al livello massimo. Le caselle qui sotto determinano in quali gruppi."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "Usa per ultimi cibo e acqua della lista di rifornimento"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Tra due cibi o bevande che ripristinano la stessa quantità, le tue macro Cibo e Acqua usano quello che non è nella tua lista di rifornimento, conservando per dopo ciò che compra il Restocker."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "Pozioni e gemme di mana"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"Le tue macro Pozione di Salute, Pozione di Mana e Gemma di Mana usano il meglio che hai con te, con due di riserva per quando finisce. In un combattimento lungo l'icona può mostrare l'oggetto sbagliato, ma un clic usa sempre il migliore nelle tue borse."
L["TAB_BANDAGES"] = "Bende"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"La tua macro Benda usa la benda che cura di più tra quelle consentite dalla tua abilità di Primo Soccorso."
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "Per tenere una benda fuori dalla macro, aggiungila alla lista ignorati."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] =
	"La scelta per la Rigenerazione rapida dei troll è nella pagina Cibo e bevande."
L["TAB_HEALTHSTONE"] = "Pietra della Salute"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"La tua macro Pietra della Salute usa la tua miglior pietra della salute, con pietre di riserva. Con uno stregone, il clic destro ne crea una e il clic centrale crea un Pozzo delle Anime, se lo conosci. Prendi di mira un giocatore di livello inferiore per crearne una del suo livello."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "Pozioni di Salute"
L["OPTIONS_POTIONS_USE_FOOD"] = "Usa il cibo nella macro Pozione di Salute fuori dal combattimento"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"Fuori dal combattimento, la tua macro Pozione di Salute mangia il tuo miglior cibo. In combattimento, usa le tue pozioni come prima. Il cibo per famigli e l'evocazione restano nella macro Cibo."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "Includi pozioni con effetti collaterali"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permette alla tua macro Pozione di Salute di usare pozioni con un difetto, come pozioni di salute che poi ti danneggiano nel tempo. Disattivata, le lascia fuori."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "Pozioni di Mana"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "Aggiungi le rune e gli altri oggetti per il mana alla macro Gemma di Mana"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Inserisce nella stessa classifica delle tue Gemme di Mana %s, %s e ogni altro oggetto per il mana che ne condivide il tempo di recupero, così la macro Gemma di Mana ne usa uno quando è la tua opzione migliore o quando hai finito le gemme."
L["OPTIONS_POTIONS_USE_WATER"] = "Usa l'acqua nella macro Pozione di Mana fuori dal combattimento"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"Fuori dal combattimento, la tua macro Pozione di Mana beve la tua miglior acqua. In combattimento, usa le tue pozioni come prima. L'evocazione resta nella macro Acqua."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permette alla tua macro Pozione di Mana di usare pozioni con un difetto, come quelle con effetti collaterali casuali. Disattivata, le lascia fuori."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "Combina le Pietre della Salute nella macro Pozione di Salute"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Aggiunge la tua migliore Pietra della Salute in fondo alla macro Pozione di Salute, così una singola pressione usa una pozione e una Pietra della Salute."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "Rinnova i potenziamenti del cibo sotto"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'Considera scaduti "%s" e il potenziamento del cibo del tuo famiglio quando resta meno tempo della tua soglia, così le tue macro te ne propongono uno nuovo prima dello scontro.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Imposta quanto vicino alla scadenza può arrivare un potenziamento prima che le tue macro te ne propongano uno nuovo."
L["REAPPLY_THRESHOLD_ONE"] = "1 minuto"
L["REAPPLY_THRESHOLD_MANY"] = "%d minuti"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "Potenziamenti del cibo per famigli"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "Tieni il tuo famiglio ben nutrito con la tua macro Cibo."
L["OPTIONS_USE_PET_BUFFS"] = "Usa i potenziamenti del cibo per famigli"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Aggiunge il cibo per famigli alla tua macro Cibo quando al tuo famiglio manca "%s", tranne nelle arene.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Includi i tipi di cibo per famigli nel controllo"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "Scegli cosa dà Nutri Famiglio al tuo famiglio."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Evita i materiali di creazione"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	"Nutri Famiglio salta la carne e il pesce usati in cucina o nelle professioni."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"Nutri Famiglio salta la carne e il pesce usati in cucina o nelle professioni, come %s e %s."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Esplosivi"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"Un clic fa detonare l'esplosivo proprio ai tuoi piedi, il meglio quando il bersaglio è in mischia. L'altro clic lo lancia come al solito."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Assegnazione dei clic"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Determina quale clic lancia l'esplosivo e quale lo fa detonare ai tuoi piedi."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "Clic sinistro: @player"
L["EXPLOSIVES_MODE_TOSS"] = "Clic sinistro: lancio"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "Esca da pesca"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"Ogni pressione esegue il passo successivo che ti manca. Indossa l'equipaggiamento da pesca, mangia cibo da pesca, poi applica la tua esca migliore."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "Equipaggiamento"
L["OPTIONS_FISHING_HEADER_FOOD"] = "Cibo"
L["OPTIONS_FISHING_HEADER_LURES"] = "Esche"
L["OPTIONS_FISHING_EQUIP_POLE"] = "Equipaggia canna da pesca"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"Equipaggia la migliore canna da pesca nelle tue borse consentita dalla tua abilità di Pesca, se è migliore di quella che impugni."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "Equipaggia pantaloni"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"Equipaggia i migliori pantaloni da pesca delle tue borse che puoi usare, se superano quelli che indossi."
L["OPTIONS_FISHING_EQUIP_HAT"] = "Equipaggia cappello"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"Equipaggia il miglior cappello da pesca delle tue borse che puoi usare, se supera quello che indossi."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "Equipaggia stivali"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"Equipaggia i migliori stivali da pesca delle tue borse che puoi usare, se superano quelli che indossi."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "Equipaggia guanti"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] =
	"Equipaggia dei guanti dalle tue borse che hanno un incantamento di Pesca."
L["OPTIONS_FISHING_USE_FOOD"] = "Mangia cibo da pesca se manca il suo bonus"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"Mangia il miglior cibo da pesca nelle tue borse quando non hai il suo bonus di Pesca di Ben nutrito."
L["OPTIONS_FISHING_USE_LURE"] = "Usa l'esca migliore"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"Mette sulla tua canna da pesca la migliore esca consentita dalla tua abilità di Pesca quando non ne ha."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "Macro di classe"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"Opzioni per le macro che usano solo alcune classi. Attiva Nutri Famiglio, Pietra dell'Anima e Veleni in Macro dei consumabili. La sezione di ogni classe compare su ogni personaggio."

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Opzioni di classe: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Opzioni razziali: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Richiede l'add-on DruidMacroHelper. Se attivo, le tue macro Pozione di Salute, Pozione di Mana e Pietra della Salute ti fanno uscire dalla forma, usano l'oggetto e ti riportano in Forma d'Orso o Forma Felina, quella che scegli accanto alla casella."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Usa DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Le tue macro per Pozione di Salute, Pozione di Mana e Pietra della Salute ti fanno uscire dalla forma, usano l'oggetto e ti ci riportano. Richiede DruidMacroHelper."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Determina la forma in cui le tue macro di mutaforma ti riportano dopo l'uso dell'oggetto."
L["DRUID_FORM_BEAR"] = "Torna in Forma d'Orso"
L["DRUID_FORM_CAT"] = "Torna in Forma Felina"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Mantiene la macro Veleni carica con il miglior grado utilizzabile di ogni tipo di veleno. Clic sinistro applica alla mano secondaria, clic destro alla mano primaria, e i veleni esistenti vengono sostituiti automaticamente."
L["OPTIONS_POISON_MAIN_HAND"] = "Tipo di veleno mano primaria"
L["OPTIONS_POISON_OFF_HAND"] = "Tipo di veleno mano secondaria"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Determina il veleno che la tua macro Veleni applica alla mano primaria con il clic destro."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Determina il veleno che la tua macro Veleni applica alla mano secondaria con il clic sinistro."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] =
	"Entra in furtività mentre ti siedi a mangiare, così riposi senza essere visto."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Attiva la furtività mentre mangi"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "Lanci %s mentre ti siedi a mangiare."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Attiva la furtività mentre bevi"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "Lanci %s mentre ti siedi a bere."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Scegline uno. Puoi mangiare e bere allo stesso tempo, ma mangiare o bere dopo esserti reso furtivo interromperà la furtività."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"Prendi come bersaglio un umanoide o un non morto che hai ucciso e la tua macro usa %s finché l'abilità è pronta, risparmiando cibo e bevande. Se non può (il cadavere è fuori portata o l'abilità è in ricarica), mangia o beve come al solito."
L["OPTIONS_CANNIBALIZE_EATING"] = "Usa %s invece di mangiare"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"Finché il tuo bersaglio è un cadavere su cui funziona %s e l'abilità è pronta, la tua macro Cibo la usa invece di mangiare. Altrimenti mangia come al solito."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "Usa %s invece di bere"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"Finché il tuo bersaglio è un cadavere su cui funziona %s e l'abilità è pronta, la tua macro Acqua la usa invece di bere. Altrimenti beve come al solito. Le bevande potenzianti hanno comunque la precedenza."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s ti cura anche in combattimento, dove non puoi mangiare. La tua macro Cibo può usarla in combattimento e la tua macro Benda fuori dal combattimento, risparmiando le bende."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "Usa %s invece di mangiare in combattimento"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"In combattimento, dove non puoi mangiare, la tua macro Cibo usa %s al suo posto. Fuori dal combattimento mangia come al solito."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "Usa %s invece di una benda fuori dal combattimento"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"Fuori dal combattimento, finché %s non è in recupero, la tua macro Benda la usa al suo posto, risparmiando le bende. In recupero, o in combattimento, usa una benda come al solito."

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
L["TAB_IGNORE_LIST"] = "Lista ignorati"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Gli oggetti ignorati non vengono mai scelti da nessuna macro. Cibo, acqua, pozioni, qualsiasi cosa. La lista Globale vale per tutti i personaggi; quella di un personaggio vale solo per lui. Fai clic destro sul pulsante della minimappa per ignorare il tuo miglior cibo attuale."
L["OPTIONS_IGNORE_GLOBAL"] = "Globale"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	"Sposta questo oggetto nella lista Globale, così viene ignorato su tutti i personaggi."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Aggiungi dalle borse"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Scegli qualsiasi cosa tu abbia con te. Le borse si chiudono quando si apre l'interfaccia delle opzioni, quindi questo sostituisce il trascinamento di un oggetto qui."
L["OPTIONS_IGNORE_ADD_ID"] = "Aggiungi tramite ID oggetto"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Digita un ID oggetto, oppure fai Maiusc + Clic sinistro su un collegamento a un oggetto in chat mentre questo campo è attivo."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"Digita un ID oggetto, oppure fai Maiusc + Clic sinistro su un collegamento a un oggetto in chat."
L["OPTIONS_IGNORE_REMOVE"] = "Rimuovi"
L["OPTIONS_IGNORE_EMPTY"] = "Questa lista è vuota."
L["OPTIONS_IGNORE_CLEAR"] = "Svuota lista"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Rimuove tutti gli oggetti da questa lista. Un personaggio con la lista vuota sparisce dall'elenco a sinistra, a meno che non sia quello che stai giocando."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] =
	"Rimuovere tutti gli oggetti da questa lista? L'operazione non può essere annullata."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Caricamento ID: %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Mantiene rifornite le tue borse in base alla tua lista di rifornimento, comprando dai mercanti e spostando automaticamente gli oggetti da e verso la banca. Digita %s per aprire la lista."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Apri in banca"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "Apre la tua lista di rifornimento quando visiti la banca."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Apri dal mercante"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "Apre la tua lista di rifornimento quando visiti un mercante."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Promemoria"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] =
	"Scegli quando ricevere un avviso se ti mancano oggetti della lista di rifornimento."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "Poco significa sotto il"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Un oggetto conta come poco quando ne hai meno di questa quota di quanto chiede la tua lista di rifornimento, e come finito quando non ne hai più. Sopra la soglia non viene menzionato."
L["OPTIONS_RESTOCKER_REMIND"] = "Attiva i promemoria di rifornimento in città"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Mostra un promemoria in chat quando ti resta poco o hai finito qualcosa della tua lista di rifornimento e raggiungi una città o un villaggio, o ti trovi già lì all'accesso."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "Attiva i promemoria di rifornimento dal mercante"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Segnala ciò di cui ti resta poco o che hai finito quando chiudi la finestra di un mercante."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Attiva i promemoria di rifornimento in banca"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Segnala ciò di cui ti resta poco o che hai finito quando chiudi la banca."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "Riserva d'oro"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] =
	"Metti da parte l'oro che gli acquisti dai mercanti non spenderanno mai."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Attiva la riserva d'oro"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "Il rifornimento non spende mai l'oro che metti da parte qui."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "Imposta quanto oro il rifornimento ti lascia sempre."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "Cibo sostitutivo"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"Se un mercante non vende un cibo della tua lista di rifornimento, ne propone uno che vende e che cura altrettanto."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "Proponi una sostituzione"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "Se ne restano meno di %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "Se ne resta meno di %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"Chiede solo se porti meno di questa quantità del cibo mancante."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "Compra sempre i sostituti"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "Compra il cibo sostitutivo senza chiedere."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"Chiede se comprare un altro cibo che cura altrettanto quando un mercante non vende quello della tua lista di rifornimento."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "Questo mercante non vende %s.\n\nComprare %s al suo posto?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "Compra"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "Non ora"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "Anche in Opzioni > AddOn > Good to Go > Restocker."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "Controllo munizioni"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "Hai equipaggiato %s.\n\nVuoi passare dalle frecce ai proiettili?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "Hai equipaggiato %s.\n\nVuoi passare dai proiettili alle frecce?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "Cambia"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "Tieni le frecce"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "Tieni i proiettili"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "Cambiando si compra qui %s."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"Questo mercante non li vende. Cambiando si comprano dal prossimo che li vende."
L["RESTOCKER_AMMO_CHECK_BANK"] = "Cambiando, %s va in banca e si prende %s se ne hai lì."
L["RESTOCKER_AMMO_CHECK_LATER"] = "Cambiando, %s verrà depositato alla prossima visita in banca."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Determina se il promemoria sia una sola riga o ne aggiunga una per ogni oggetto di cui ti resta poco o che hai finito."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "Livello di dettaglio"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Semplice"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Dettagliato"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Riproduci suono"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Riproduce un avviso insieme al promemoria, per quando la chat è affollata."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Riproduci ora questo suono, che il suono sia attivo o no."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Finestra della lista di rifornimento"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "Scegli quando la tua lista di rifornimento si apre da sola."
L["RESTOCKER_RESET_LIST_POSITION"] = "Posizione della lista di rifornimento"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "Posizione dei Beni essenziali"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Mostra nel tooltip di un oggetto quanti ne possiedi, contando tutti i tuoi personaggi di questo reame. Accedi con un personaggio per aggiungere le sue borse. Apri una volta la sua banca e la sua cassetta postale per aggiungere anche quelle."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Personaggi registrati"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Rapporto di preparazione"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Quando inizia un appello, e quando entri in una spedizione o in un'incursione, mostra in chat una lista privata di ciò che va ancora sistemato e, se sei pronto, non dice proprio nulla."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "Ripristina le impostazioni del rapporto di preparazione"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Riporta ai valori predefiniti ogni casella ed entrambe le soglie di questa pagina."
L["OPTIONS_READINESS_RESET_CONFIRM"] =
	"Ripristinare tutte le impostazioni del rapporto di preparazione ai valori predefiniti?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Potenziamenti mancanti"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Oggetti mancanti"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Personaggio"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "I potenziamenti che dovresti avere prima dello scontro."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] =
	"I consumabili che dovresti avere con te, e l'equipaggiamento che vale la pena riparare."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "Impostazioni del tuo personaggio facili da dimenticare."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Segnala se manca un tonico. Basta un tonico, oppure un elisir di combattimento e un elisir di protezione."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = 'Segnala se ti manca il potenziamento "%s".'
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	'Segnala se al tuo famiglio manca il potenziamento "%s". Richiede Usa i potenziamenti del cibo per famigli attivo nella pagina Macro di classe e un famiglio evocato.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"Segnala i potenziamenti delle pergamene mancanti, per i tipi di pergamena spuntati nella pagina Pergamene del Turno dei potenziamenti."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Segnala quando nessuno nel tuo gruppo ha una Pietra dell'Anima attiva; una rimasta in una borsa non conta. Segnalato solo a uno Stregone che può crearne una."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Segnala un'arma nella mano primaria senza incantamento temporaneo. Conta qualsiasi incantamento, e resta in silenzio quando nel tuo gruppo c'è uno Sciamano."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Segnala un'arma nella mano secondaria senza incantamento temporaneo. Conta qualsiasi incantamento. Vanno bene una pietra, un olio, un veleno o un potenziamento d'arma da Sciamano."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"Segnala un'arma nella mano primaria a cui manca un incantamento temporaneo. A Ladri e Sciamani ne servono due, un veleno o un'infusione accanto a un olio o una pietra; agli altri, uno qualsiasi."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"Segnala un'arma nella mano secondaria a cui manca un incantamento temporaneo. Ai Ladri ne servono due, un veleno accanto a un olio o una pietra; agli altri, uno qualsiasi."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "In scadenza"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"Elenca ogni potenziamento su di te che sta per scadere, non solo quelli applicati da Good to Go, ed è separato da Rinnova i potenziamenti del cibo sotto nella pagina Cibo e bevande."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s minuti"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 minuto"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Imposta quanto vicino alla scadenza deve essere un potenziamento perché il rapporto lo elenchi."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Segnala quando non porti con te nessuna Pietra della Salute. Segnalato solo quando c'è uno Stregone nel gruppo a cui chiederla, o quando lo Stregone sei tu."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Segnala quando non porti con te nessuna Gemma di Mana. Segnalato solo a un Mago che può evocarne una."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Segnala quando non porti con te nessuna pozione di cura, perché nessuno può passartene una in pieno combattimento."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Segnala quando non porti con te nessuna pozione di mana. Segnalato solo quando giochi con una classe che usa il mana."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	"Segnala quando non porti con te nessuna benda che la tua abilità in %s ti permetta di usare."
L["OPTIONS_READINESS_DURABILITY"] = "Equipaggiamento danneggiato"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Mostra il collegamento di ogni oggetto equipaggiato con integrità inferiore a questa soglia, calcolata oggetto per oggetto, così compare anche una sola arma rotta."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Imposta quanto deve scendere l'integrità di un oggetto perché il rapporto ne mostri il collegamento."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Specializzazione attuale"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"Mostra la distribuzione dei talenti e gli eventuali punti che non hai speso."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "Avvisa quando la tua modalità PvP è attiva."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Equipaggiamento non da combattimento"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Mostra il collegamento degli oggetti equipaggiati che non c'entrano con un combattimento, come l'attrezzatura da equitazione o da pesca."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "Controllo dei gradi"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"Sorveglia il tuo gruppo alla ricerca di incantesimi lanciati a un grado inferiore a quello che chi li lancia potrebbe usare, e gli fa sapere che un grado più alto lo aspetta dal suo istruttore. Un grado che il gioco abbassa da solo, come un potenziamento su un giocatore di basso livello, non viene mai segnalato."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s fa la stessa cosa del Controllo dei gradi, quindi Good to Go l'ha disattivato. Ricarica l'interfaccia per passare al nuovo; fino ad allora, solo %s sussurra."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "Grado %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s ti ha sussurrato "Opt Out", quindi il Controllo dei gradi ora ignora questo giocatore. Per annullare, apri Opzioni > AddOn > Good to Go > Controllo dei gradi > Giocatori ignorati.'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"Hai lanciato %s, ma %s è disponibile dal livello %d. Visita il tuo istruttore o aggiorna le barre delle azioni."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "Il tuo famiglio %s ha lanciato %s, ma %s è disponibile dal livello %d del famiglio."
L["RANK_WATCH_PRINT_SELF_DEMON"] = "Il tuo demone %s ha lanciato %s, ma %s è disponibile dal livello %d."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s ha lanciato %s, ma ha a disposizione %s dal livello %d."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] =
	"Il famiglio di %s, %s, ha lanciato %s, ma ha a disposizione %s dal livello %d del famiglio."
L["RANK_WATCH_PRINT_OTHER_DEMON"] = "Il demone di %s, %s, ha lanciato %s, ma ha a disposizione %s dal livello %d."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s glielo farà sapere con un sussurro."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "Attiva il Controllo dei gradi"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"Avvisa te, e sussurra ai membri del tuo gruppo, quando qualcuno lancia un incantesimo a un grado inferiore a quello che potrebbe usare, così sa che deve passare dal suo istruttore."

L["RANK_WATCH_MESSAGES_HEADER"] = "Notifiche"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] = "Come il Controllo dei gradi avvisa un giocatore che ha lanciato un grado basso."
L["RANK_WATCH_WHISPER"] = "Sussurra ai membri del gruppo"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"Sussurra a un membro del gruppo che ha lanciato un grado basso. Quando più giocatori del tuo gruppo usano il Controllo dei gradi o Rank Sentinel, solo uno di loro sussurra."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra Good to Go a un membro del gruppo che ha lanciato un grado basso. {spell} diventa l'incantesimo e il grado lanciati, e {level} il livello in cui arriva un grado più alto. Lascialo vuoto per non inviare alcun sussurro."
L["RANK_WATCH_TIP_TOKENS"] = "Segnaposto: %s l'incantesimo e il grado lanciati, %s il livello del grado più alto"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "Sussurro per il famiglio"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra Good to Go a un cacciatore il cui famiglio ha lanciato un grado basso. {pet} diventa il nome del famiglio, {spell} l'incantesimo e il grado lanciati, e {level} il livello del famiglio in cui arriva un grado più alto. Lascialo vuoto per non inviare alcun sussurro."
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"Segnaposto: %s il nome del famiglio, %s l'incantesimo e il grado, %s il livello del famiglio per il grado più alto"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "Sussurro per il demone"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra Good to Go a uno stregone il cui demone ha lanciato un grado basso. {pet} diventa il tipo di demone, come l'imp, {spell} l'incantesimo e il grado lanciati, e {level} il livello in cui arriva un grado più alto. Lascialo vuoto per non inviare alcun sussurro."
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"Segnaposto: %s il tipo di demone, %s l'incantesimo e il grado, %s il livello del grado più alto"
L["RANK_WATCH_PRINT"] = "Mostra i gradi bassi dei membri del gruppo"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"Mostra nella tua chat il grado basso di un membro del gruppo. I tuoi gradi bassi vengono sempre mostrati."
L["RANK_WATCH_GRACE_HEADER"] = "Periodo di tolleranza"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"Un nuovo grado non viene segnalato finché chi lancia non ha superato il suo livello di questo numero di livelli, così nessuno viene avvisato di un grado appena raggiunto che non ha ancora avuto tempo di apprendere."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "Tolleranza al livello massimo"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"Per un personaggio al livello massimo, ignora qualsiasi grado appreso entro questo numero di livelli dal massimo. A 0, viene segnalato ogni grado che potrebbe avere."
L["RANK_WATCH_GRACE_LEVELING"] = "Tolleranza mentre si sale di livello"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"Per un personaggio che sta ancora salendo di livello, ignora qualsiasi grado appreso entro questo numero di livelli dal suo, dandogli il tempo di raggiungere un istruttore."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 livello"
L["RANK_WATCH_GRACE_LEVELS"] = "%d livelli"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "Offerta di esclusione"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	'Imposta cosa sussurra Good to Go subito dopo il secondo consiglio sui gradi a un giocatore in una sessione. Digli di rispondere "Opt Out". Lascialo vuoto per non inviare l\'offerta.'
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "Risposta all'esclusione"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'Imposta cosa risponde Good to Go con un sussurro a un membro del gruppo che sussurra "Opt Out". Lascialo vuoto per non inviare risposta.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	'La seconda volta che il Controllo dei gradi sussurra a qualcuno in una sessione, gli spiega subito dopo come escludersi. Se ti sussurra "Opt Out" mentre è nel tuo gruppo, finisce tra i Giocatori ignorati, gli rispondi per confermare e non riceverà mai più tuoi messaggi sui gradi. Per lasciare in pace qualcuno di tua iniziativa, selezionalo come bersaglio e digita %s.'
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "Chi sussurra per il tuo gruppo in questo momento? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "Tu."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s, quindi tu vedi solo il messaggio in chat."
L["RANK_WATCH_WHISPERER_NONE"] = "Nessuno. Sussurra ai membri del gruppo è disattivato."

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "Avvisi abilità durante il livellamento"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"Quando sali di livello, la chat elenca le nuove abilità che puoi imparare, dal tuo istruttore o da una missione di classe, ognuna come link su cui passare il mouse."
L["SWITCH_ABILITY_ALERTS"] = "Attiva gli avvisi abilità durante il livellamento"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"Quando sali di livello, elenca in chat le nuove abilità che puoi imparare, dal tuo istruttore o da una missione di classe."
L["RANK_WATCH_LEVEL_UP_PAST"] = "Includi le abilità saltate"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] =
	"Aggiunge una riga per le abilità dei livelli precedenti che non hai ancora imparato."
L["RANK_WATCH_LEVEL_UP_PET"] = "Includi le abilità del famiglio"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"Aggiunge le abilità dell'addestratore di famigli per i cacciatori, o i grimori dell'addestratore di demoni per gli stregoni, che si sbloccano al tuo nuovo livello."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "Includi le abilità del famiglio saltate"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"Aggiunge una riga per le abilità dell'addestratore di famigli dei livelli precedenti che non hai ancora imparato. Solo cacciatori. Gli stregoni non ricevono questa riga, perché il gioco non indica quali grimori un demone ha imparato finché non è evocato."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "Giocatori ignorati"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "Il Controllo dei gradi non segnala mai questi giocatori."
L["RANK_WATCH_IGNORED_NONE"] = "Ancora nessuno."
L["RANK_WATCH_IGNORED_REMOVE"] = "Non ignorare più"
L["RANK_WATCH_IGNORE_TARGET"] = "Ignora bersaglio"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "Aggiunge alla lista il giocatore che hai selezionato."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "Il tuo bersaglio"
L["RANK_WATCH_IGNORE_ADDED"] = "Il Controllo dei gradi ora ignora %s."
L["RANK_WATCH_IGNORE_REMOVED"] = "Il Controllo dei gradi segnala di nuovo %s."
L["RANK_WATCH_IGNORE_NOT_FOUND"] =
	"Impossibile trovare %s. Forma un gruppo con questo giocatore o selezionalo, poi riprova."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "Seleziona un giocatore, oppure digita %s."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore Nome"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"Il Controllo dei gradi smette di segnalare quel giocatore. Senza nome, ignora il tuo bersaglio."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"I gradi segnalati dal Controllo dei gradi, classe per classe. Togli la spunta a un grado che abbassi di proposito e il Controllo dei gradi lo lascerà stare. Ogni abilità è elencata. Quelle che il Controllo dei gradi non sorveglia per impostazione predefinita, come cure, talenti e Bruciatura di grado 1, partono senza spunta. Il grado più alto di un'abilità è in grigio, perché non c'è nulla sopra."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (livello %d)"
L["RANK_WATCH_RANK_DESCRIPTION"] = "Segnala questo grado quando ne è disponibile uno più alto."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "Il grado più alto. Non c'è nulla sopra, quindi non viene mai segnalato."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "Famigli (%s)"
L["RANK_WATCH_TRACK_ALL"] = "Spunta tutto"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "Segnala ogni grado sotto il più alto in questa pagina."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "Segnalare ogni grado sotto il più alto nella pagina %s?"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "Smettere di segnalare tutti i gradi nella pagina %s?"
L["RANK_WATCH_TRACK_NONE"] = "Togli tutte le spunte"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "Smette di segnalare tutti i gradi di questa pagina."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Esiste già una lista chiamata "%s".'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "L'ID %d non esiste."
L["RESTOCKER_DISABLED"] = "Il Restocker è disattivato. Attivalo in Opzioni > AddOn > Good to Go > Restocker."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = 'Nessuna lista di rifornimento chiamata "%s".'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Rifornimento completato. Tieni premuto Maiusc mentre apri un mercante o la banca per saltare il rifornimento. Digita %s per modificare la tua lista di rifornimento."
L["RESTOCKER_COMPLETE_SHORT"] = "Rifornimento completato."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "Rifornimento interrotto. Le tue borse e la tua banca sono piene."
L["RESTOCKER_STOPPED_BANK_FULL"] = "Rifornimento interrotto. La tua banca è piena; libera uno spazio e riaprila."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Rifornimento interrotto. Le tue borse sono piene; libera uno spazio e riapri la banca."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Rifornimento interrotto. Nessun progresso possibile."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "Rifornimento interrotto. Impossibile spostare %s."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (in eccesso)"
L["RESTOCKER_STOPPED_ERROR"] = "Rifornimento interrotto a causa di un errore. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"Questo mercante non vende tutti gli ingredienti necessari ai tuoi veleni. Non ne verrà comprato nessuno."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "Ricorda di fare rifornimento mentre sei in città! %s"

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
L["RESTOCKER_SHORT_BUY"] = "Mancano %d oggetti, %d da comprare."
L["RESTOCKER_SHORT_ONE_BUY"] = "Manca 1 oggetto, 1 da comprare."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "Mancano %d oggetti. Compra è disattivato per loro."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "Manca 1 oggetto. Compra è disattivato."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Oggetti mancanti"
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
L["RESTOCKER_LOW_ONE"] = "Ti resta poco di 1 oggetto."
L["RESTOCKER_LOW_MANY"] = "Ti resta poco di %d oggetti."
L["RESTOCKER_OUT_ONE"] = "Hai finito 1 oggetto."
L["RESTOCKER_OUT_MANY"] = "Hai finito %d oggetti."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "Hai finito 1 oggetto, e ti resta poco di %d."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "Hai finito %d oggetti, e ti resta poco di %d."
L["RESTOCKER_STILL_LOW_ONE"] = "Ti resta ancora poco di 1 oggetto."
L["RESTOCKER_STILL_LOW_MANY"] = "Ti resta ancora poco di %d oggetti."
L["RESTOCKER_STILL_OUT_ONE"] = "Ti manca ancora del tutto 1 oggetto."
L["RESTOCKER_STILL_OUT_MANY"] = "Ti mancano ancora del tutto %d oggetti."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "Ti manca ancora del tutto 1 oggetto, e ti resta poco di %d."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "Ti mancano ancora del tutto %d oggetti, e ti resta poco di %d."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "La tua lista di rifornimento è stata migliorata."
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d diventa %s x%d."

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
L["RESTOCKER_RESTOCKED_ONE"] = "1 ordine di rifornimento evaso."
L["RESTOCKER_RESTOCKED_MANY"] = "%d ordini di rifornimento evasi."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 ordine di rifornimento evaso in parte."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "%d ordini di rifornimento evasi in parte."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "Hai acquistato %s per %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "Le tue borse si sono riempite prima che fosse comprato tutto."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "Oro insufficiente per completare il rifornimento."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"Hai meno di %s, la riserva d'oro che hai messo da parte, quindi non è stato comprato nulla. Modificala in Opzioni > AddOn > Good to Go > Restocker."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "Comandi della lista di rifornimento"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[nome]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Aggiunge una lista con quel nome."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Elimina la lista con quel nome."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = 'Comando Restocker sconosciuto "%s". Digita %s per l\'elenco.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Rinomina la lista attuale con quel nome."
L["RESTOCKER_HELP_PROFILE_COPY"] =
	"Sostituisce la lista attuale con una copia della lista con quel nome, dopo averti chiesto conferma."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"Sostituire tutto il contenuto di %s con una copia di %s? L'operazione non può essere annullata."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%s è usata anche da %s."
L["RESTOCKER_REPLACE"] = "Sostituisci"
L["RESTOCKER_HELP_PROFILE_USE"] = "Assegna a questo personaggio la lista con quel nome."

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
L["STARTER_POPUP_TITLE"] = "Beni essenziali"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "Fatto"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "Ancora niente da aggiungere per la tua classe e il tuo livello."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"Abbiamo aggiunto alcuni beni essenziali della tua classe alla tua lista di rifornimento. Togli la spunta a quelli che non vuoi."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"La tua lista di rifornimento è vuota, quindi aggiungiamo qualche oggetto per iniziare."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "Scegli i beni essenziali che vuoi tenere di scorta."
L["STARTER_POPUP_INTRO_HOW"] =
	"Tutto ciò che spunti viene rifornito automaticamente ogni volta che apri un mercante o la tua banca. La maggior parte dei beni essenziali migliora da sola man mano che sali di livello, così avrai sempre il meglio disponibile."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"Puoi sempre modificare questa lista, o aggiungere altri oggetti in seguito, digitando %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Cibo e acqua"
L["STARTER_POPUP_FOOD_HEADER"] = "Cibo"
L["STARTER_POPUP_AMMO_HEADER"] = "Munizioni"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Proiettili"
L["STARTER_POPUP_ARROWS"] = "Frecce"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Reagenti e strumenti"
L["STARTER_POPUP_POISONS_HEADER"] = "Veleni"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"Come %s, aggiungi il veleno finito alla tua lista e Good to Go comprerà automaticamente gli ingredienti da qualsiasi mercante che li venda tutti."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Aggiunge %s alla tua lista di rifornimento, mantenendone %d nelle borse e migliorandoli man mano che sali di livello."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "Aggiunge %s alla tua lista di rifornimento, mantenendone %d nelle borse."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 pila"
L["STARTER_POPUP_STACK_MANY"] = "%d pile"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "Quante pile tenere di scorta, dove una pila equivale a %d."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Quanti tenerne di scorta, ognuno in uno spazio a sé nelle borse, perché non si impilano."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Lista di rifornimento"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Filtra oggetti..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Cancella"
L["RESTOCKER_ADD_BUTTON"] = "Aggiungi"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Scegli beni essenziali"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Scegli tra i beni essenziali per la tua classe e il tuo livello. Comprendono cibo, acqua, munizioni, veleni e reagenti. Spuntarne uno lo aggiunge a questa lista e togliere la spunta lo rimuove."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Aggiungi un oggetto"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Trascina un oggetto dalle tue borse qui o in qualsiasi punto di questa finestra, oppure digita un ID oggetto e premi Invio."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Trascina o digita l'ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Digita invece un ID."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Già in questa lista."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Aggiungi oggetto dalle borse"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Ogni oggetto nelle tue borse che non è ancora in questa lista, pronto da aggiungere."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "Tutto ciò che hai nelle borse è già in questa lista."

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
L["RESTOCKER_PROFILE_TOOLTIP"] = "Assegna a questo personaggio un'altra lista di rifornimento."
L["RESTOCKER_USED_BY"] = "Usata da %s"
L["RESTOCKER_MANAGE"] = "Gestisci liste"
L["RESTOCKER_MANAGE_TOOLTIP"] = "Inizia una nuova lista, oppure copia, rinomina o elimina questa."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "Nuova lista"
L["RESTOCKER_MANAGE_COPY"] = "Copia questa lista in una nuova"
L["RESTOCKER_RENAME_PROFILE"] = "Rinomina questa lista"
L["RESTOCKER_MANAGE_DELETE"] = "Elimina questa lista"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Usata da %d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s - Copia"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Rinomina"
L["RESTOCKER_RENAME_TOOLTIP"] = "Rinomina questa lista per tutti i personaggi che la usano."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Vuoi davvero eliminare questa lista?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] = "Anche %s la usa e, all'accesso, troverà una lista vuota con lo stesso nome."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"Anche %s la usano e, all'accesso, ognuno troverà una lista vuota con lo stesso nome."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Passerai alla lista %s."
L["RESTOCKER_DELETE_LIST_LAST"] = "È l'unica lista rimasta, quindi ripartirai da una nuova lista vuota."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Questa azione non può essere annullata."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Migliora salendo di livello"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Permette a Good to Go di migliorare cibo, acqua, munizioni, veleni, pozioni, pergamene e reagenti di classe, passando a oggetti migliori man mano che sali di livello."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "Migliora"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Oggetto"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Preleva"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Deposita"
L["RESTOCKER_COLUMN_REPUTATION"] = "Rep."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Tieni"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "Imposta per ogni oggetto mostrato"
L["RESTOCKER_BULK_ON"] = "Attiva"
L["RESTOCKER_BULK_OFF"] = "Disattiva"
L["RESTOCKER_BULK_SHOWN"] = "%d mostrati"

L["RESTOCKER_GROUP_OTHER"] = "Altro"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Nuovi"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Tutti gli oggetti"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "Questa lista è ancora vuota"
L["RESTOCKER_EMPTY_BODY"] =
	"Scegli beni essenziali come cibo, acqua o reagenti di classe, oppure aggiungi qualsiasi cosa dalle tue borse con il menu qui sopra. Gli oggetti in questa lista vengono tenuti di scorta o depositati in banca automaticamente, così le tue borse restano in ordine."
L["RESTOCKER_EMPTY_DROP_HINT"] = "Puoi anche aggiungere un oggetto trascinandolo ovunque in questa finestra."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] = "Hai già una lista su un altro personaggio? Sceglila qui sotto, in Lista."
L["RESTOCKER_NO_MATCH_FILTER"] = "Nessun oggetto in questa lista corrisponde al tuo filtro."
L["RESTOCKER_NO_MATCH_GROUP"] = "Non è rimasto nulla in questa categoria."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "Hai rimosso %s."
L["RESTOCKER_UNDO"] = "Annulla"
L["RESTOCKER_UNDO_TOOLTIP"] = "Rimetti questo oggetto nella lista"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Rimuovi questo oggetto dalla lista di rifornimento"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "Puoi annullare dalla sua riga finché la lista non cambia."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Tieni nelle borse"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	'Quanti tenerne nelle borse. Il numero diventa giallo finché le tue borse ne contengono di meno, e 0 con "Deposita" attivo manda tutto in banca.'
L["RESTOCKER_BUY_LABEL"] = "Compra"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Compra dal mercante"
L["RESTOCKER_BUY_TOOLTIP_BODY"] =
	"Compra dal mercante la quantità necessaria quando la finestra del mercante è aperta."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Extra"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Compra extra"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Compra da un mercante tutta la scorta limitata di questo oggetto, cioè la merce che vende pochi pezzi alla volta e rifornisce lentamente, anche oltre il numero della colonna Tieni."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Deposita in banca"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"Deposita in banca gli oggetti in eccesso quando la banca è aperta, oppure tutti se nella colonna Tieni imposti 0."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Preleva dalla banca"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "Preleva dalla banca gli oggetti necessari quando la banca è aperta."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] =
	"Preleva gli oggetti necessari dalla tua banca o dalla banca della gilda quando una delle due è aperta."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "Hai prelevato %s dalla banca della gilda."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% di sconto"
L["RESTOCKER_REPUTATION_ANY"] = "Qualsiasi"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Reputazione richiesta con il mercante"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Imposta la reputazione che un mercante richiede prima che Good to Go compri da lui. Ogni livello riduce anche il prezzo, %s del 5%%, %s del 10%%, %s del 15%% e %s del 20%%. Con un trattino compra da qualsiasi mercante."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	'"Compra" è disattivato per questo oggetto, quindi non c\'è nulla di extra da comprare.'
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	'"Compra" è disattivato per questo oggetto, quindi la reputazione non si applica.'
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "Questo oggetto non ha una versione migliore a cui passare."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] =
	"Il cibo potenziante non passa mai automaticamente a una versione migliore, così il potenziamento che hai scelto resta lo stesso."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go ha disattivato %s, che sostituisce. Vuoi ricaricare ora, così la vecchia copia smette di funzionare?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "Ricarica ora"
L["POPUP_REPLACED_LATER"] = "Più tardi"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] =
	"{old} ora fa parte di {new}. Tutte le tue impostazioni sono state trasferite e {old} è stato disattivato."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ora fa parte di {new}, quindi è stato disattivato di nuovo."
L["HANDOVER_RELOAD"] = "Ricaricare ora per completare?"
L["HANDOVER_RELOAD_NOW"] = "Ricarica ora"
L["HANDOVER_LATER"] = "Più tardi"
L["HANDOVER_INSTALL"] = "{old} ora fa parte di {new}. Installa {new} per continuare a ricevere aggiornamenti."
L["HANDOVER_COPY_HINT"] = "Premi {keys} per copiare il link."
L["HANDOVER_OKAY"] = "Ok"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "Potenziamenti di gruppo"
L["RANK_WATCH_TRACKED_HEADER"] = "Gradi segnalati"
L["TRACKED_SPELL_PENDING"] = "Incantesimo #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "Turno dei potenziamenti"
L["BUFF_DUTY_DESCRIPTION"] =
	"Mostra a chi mancano i tuoi potenziamenti. Clicca su un'icona per lanciare il potenziamento."
L["BUFF_DUTY_ENABLE"] = "Attiva il turno dei potenziamenti"
L["BUFF_DUTY_NO_BUFFS"] =
	"La tua classe non ha potenziamenti in questa lista, quindi la finestra non compare mai con questo personaggio."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "Quando mostrare"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "Scegli quando la finestra può apparire."
L["BUFF_DUTY_WHEN_NONE"] = "Non è spuntato nulla, quindi la finestra non compare mai."
L["BUFF_DUTY_AURAS_HIDDEN"] =
	"Il Turno dei potenziamenti non vede i potenziamenti qui. Il gioco li nasconde agli add-on in questa zona."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"Imposta dove appare la finestra. Scegli ovunque, o solo in un'istanza, come una spedizione o un'incursione."
L["BUFF_DUTY_WHERE_ALWAYS"] = "Ovunque"
L["BUFF_DUTY_WHERE_INSTANCE"] = "In istanza"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "Mostra la finestra quando giochi queste classi."
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "Mostra la finestra quando giochi questa classe."
L["BUFF_DUTY_HEADER"] = "Finestra"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "Tieni la finestra dove l'hai messa, o toglila di mezzo in combattimento."
L["BUFF_DUTY_LOCK"] = "Blocca la finestra"
L["BUFF_DUTY_LOCK_DESCRIPTION"] =
	"Impedisce di spostare la finestra. Quando è sbloccata, trascinala da qualsiasi punto."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "Nascondi in combattimento"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"Nasconde la finestra durante il combattimento. In combattimento la lista non può aggiornarsi, quindi una finestra lasciata visibile mantiene il suo ultimo stato fino alla fine del combattimento."
L["BUFF_DUTY_SHOW_HEADER"] = "Mostra nella finestra"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "Aggiungi alla finestra i tuoi potenziamenti."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"Chiedi potenziamenti al tuo gruppo e aggiungi alla finestra il tuo bersaglio e gli sconosciuti che ti hanno potenziato."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "Ricambia il favore"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"Elenca gli sconosciuti che ti hanno potenziato di recente, con i potenziamenti che puoi restituire loro. Clic destro su un'icona per togliere qualcuno dalla lista."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "Potenzia i giocatori con PvP attivo"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"Permette al Turno dei potenziamenti di potenziare i giocatori con il PvP attivo, il che attiva il PvP anche a te. Disattivata, finché non hai il PvP attivo, li salta, insieme a ogni potenziamento di gruppo che li raggiungerebbe, e te lo fa sapere in chat."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] =
	"Imposta per quanto tempo uno sconosciuto resta nella lista dopo il suo ultimo potenziamento."
L["BUFF_DUTY_TARGET_ENABLE"] = "Il tuo bersaglio"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"Elenca il tuo bersaglio quando è un giocatore fuori dal tuo gruppo a cui manca un potenziamento che puoi lanciare."
L["BUFF_DUTY_TARGET_NPCS"] = "Includi PNG"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"Elenca anche un PNG amico che hai come bersaglio, come il soldato ferito di una missione, con i potenziamenti che puoi lanciargli."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "Rinnova sotto il 50%"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	"Offre di nuovo un potenziamento al tuo bersaglio quando gli resta metà della sua durata. Disattivato, i potenziamenti del tuo bersaglio seguono Rinnova potenziamenti di gruppo sotto."
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "Chiedi potenziamenti al tuo bersaglio"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"Quando il tuo bersaglio può darti un potenziamento che ti manca, lo mostra in una riga Chiedi sotto di lui. Cliccalo, o premi Lancia il prossimo potenziamento, per sussurrargli una richiesta gentile. A nessuno viene chiesto lo stesso potenziamento più di una volta ogni 5 minuti."
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"Imposta cosa Good to Go sussurra al tuo bersaglio quando gli chiedi un potenziamento dalla riga Chiedi. {name} diventa il suo nome e {spells} i potenziamenti richiesti. Lascia vuoto per non inviare sussurri."
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "Segnaposto: %s il suo nome, %s i potenziamenti"
L["BUFF_DUTY_ASK_OTHERS"] = "Chiedi potenziamenti"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"Aggiunge alla finestra una riga Chiedi potenziamenti. Mostra i potenziamenti d'incursione che mancano al tuo gruppo, con quanti giocatori ne hanno bisogno. Fai clic sinistro su uno per vedere a chi manca e chiederlo, oppure clic destro per sussurrare ai giocatori che possono lanciarlo."
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	"Imposta cosa sussurra Good to Go ai giocatori che possono lanciare un potenziamento mancante quando ci fai clic destro sotto Chiedi potenziamenti. {names} diventa i giocatori a cui manca, o quanti sono, e {spell} il potenziamento. Lascialo vuoto per non inviare alcun sussurro."
L["BUFF_DUTY_ASK_TOKENS"] = "Segnaposto: %s i giocatori a cui manca, o quanti sono, %s il potenziamento"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "Rinnovo"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "Riproponi un potenziamento prima che svanisca."
L["BUFF_DUTY_REFRESH"] = "Rinnova sotto"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "Rinnova potenziamenti di gruppo sotto"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"Imposta sotto quale tempo residuo un potenziamento viene considerato mancante, così puoi rinnovarlo prima che svanisca. Un potenziamento che non dura più di questo tempo conta solo quando è svanito."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "Considera come difensori"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"Chi riceve i potenziamenti che offri ai Difensori, come Spine, quando non ha un ruolo proprio."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"Imposta quando i giocatori di questa classe contano come difensori. Un ruolo da difensore o guaritore che abbiano ha sempre la precedenza."
L["BUFF_DUTY_TANKS_PETS"] = "Famigli"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"Imposta quando i famigli contano come difensori. I famigli ricevono anche i potenziamenti che offri a Tutti."
L["BUFF_DUTY_TANKS_NEVER"] = "Mai"
L["BUFF_DUTY_TANKS_SOLO"] = "Da solo"
L["BUFF_DUTY_TANKS_ALWAYS"] = "Sempre"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "Disattivato"
L["BUFF_DUTY_AUDIENCE_TANK"] = "Difensori"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "Guaritori"
L["BUFF_DUTY_AUDIENCE_ALL"] = "Tutti"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "Imposta a chi offrire %s."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"Scegli a chi offrire ogni potenziamento. Difensori e Guaritori si basano sul ruolo nel gruppo, ma in incursione contano come difensori solo i giocatori designati come %s. Chi non ha un ruolo conta come Assaltatore, a meno che Considera come difensori qui sotto non indichi altrimenti."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "Potenziamenti personali"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "Solo su di te"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"Ogni potenziamento che puoi lanciare su te stesso, fissato in cima alla finestra. Ci sono anche i tuoi potenziamenti di gruppo, per quando li hai tu. In Potenziamenti di gruppo scegli chi altro li riceve."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "Vale un aspetto qualsiasi."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "Vale una qualsiasi delle tue benedizioni."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "Vale un'armatura qualsiasi."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "Vale un'aura qualsiasi."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "Vale uno scudo qualsiasi."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "Vale un'armatura qualsiasi."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "Vale uno qualsiasi dei due potenziamenti demoniaci."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "Disattivato"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "Se manca"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "Fiale ed elisir"
L["BUFF_DUTY_ROW_OTHER"] = "Altri potenziamenti"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "Quando proporre"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"Imposta quando la finestra mostra questi potenziamenti. Scegli sempre, in qualsiasi gruppo o incursione, o solo in incursione."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "Sempre"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "In gruppo o incursione"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "In incursione"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "Usa con %s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] =
	"Anche il tuo tasto %s li lancia. Disattivato, si usano solo con un clic nella finestra."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	"Il cibo potenziante che hai con te, offerto nella finestra quando ti manca il suo potenziamento. Per escluderne uno, disattivalo in %s nelle Opzioni della finestra."
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	'Compare mentre ti manca "%s" e hai con te cibo potenziante. Cliccalo nella finestra per mangiare il migliore.'
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "Pergamene"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "Consumabili"
L["BUFF_DUTY_SCROLL_TYPES"] = "Tipi di pergamena"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	"Le pergamene che hai con te, offerte nella finestra quando ti manca il loro potenziamento. Per escluderne una, disattivala in Pergamene nelle Opzioni della finestra."
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"Mostra una pergamena per ogni potenziamento delle pergamene che ti manca, finché hai con te quella pergamena. Cliccane una nella finestra per leggerla. I tipi di pergamena controllati sono quelli spuntati qui sotto."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "Pergamene da mago"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"Le pergamene da mago che porti e sai leggere, offerte nella finestra quando manca il loro incanto, il loro famiglio o il loro potenziamento. Per escluderne una, disattivala in Pergamene da mago nelle Opzioni della finestra."
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"Mostra ogni pergamena da mago nelle tue borse che sai leggere finché manca il suo incanto, il suo famiglio o il suo potenziamento. Cliccane una nella finestra per leggerla."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	"Le fiale e gli elisir che hai con te, offerti nella finestra quando ti manca il loro potenziamento. Per escluderne uno, disattivalo in Fiale ed elisir nelle Opzioni della finestra."
L["BUFF_DUTY_ELIXIRS"] = "Elisir"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"Mostra ogni elisir nelle tue borse di cui ti manca il potenziamento, a meno che un potenziamento che hai già ne prenda il posto. Fai clic su uno nella finestra per berlo."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"Altri consumabili che hai con te, ognuno con la sua impostazione, offerti nella finestra quando ti manca il loro potenziamento."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "Potenziamenti delle armi"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"Spunta cosa deve avere ogni arma. La finestra lo propone quando manca o sta per scadere, se è nelle tue borse ed è adatto all'arma."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "Oli"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "Pietre"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "Esche"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"Offre %s per la tua arma (%s). Finché l'arma non ha nessuna delle scelte spuntate, viene offerta ognuna di quelle che possiedi."
L["BUFF_DUTY_SELF_ENABLE"] = "Potenziamenti personali"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"Mostra in cima alla finestra i tuoi potenziamenti quando mancano o stanno per scadere. Sono quelli che solo tu puoi lanciare su te stesso, come un'armatura o Fuoco Interiore, e i tuoi potenziamenti di gruppo su di te. Scegli quali in Potenziamenti personali."
L["BUFF_DUTY_WEAPON_ENABLE"] = "Potenziamenti delle armi"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"Mostra i veleni, le infusioni, gli oli, le pietre e le esche che mancano alle tue armi o stanno per scadere, insieme ai tuoi potenziamenti personali in cima alla finestra. Cliccane uno per applicarlo. Scegli quali in Potenziamenti delle armi."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "Lancia su %s"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "Rimuovi dalla lista"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "Lo applica alla tua arma (%s)."
L["BUFF_DUTY_TOOLTIP_USE"] = "Nessuno nel tuo gruppo ha ancora una Pietra dell'Anima. Ne usa una su %s."
L["BUFF_DUTY_TOOLTIP_CREATE"] = "Nessuno nel tuo gruppo ha ancora una Pietra dell'Anima. Ne crea una."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "La Pietra dell'Anima del tuo gruppo sta per scadere. Ne usa una su %s."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "La Pietra dell'Anima del tuo gruppo sta per scadere. Ne crea una."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "Nessuna nelle tue borse. Ne crea una."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "Ne usa uno dalle tue borse."
L["BUFF_DUTY_TOOLTIP_READ"] = "Ne legge una dalle tue borse."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "Opzioni"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "Tutte le impostazioni del Turno dei potenziamenti"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "Opacità della finestra"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "Carattere"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "Predefinito del gioco"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "Dimensione carattere"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "Mostra promemoria macro"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "Inventario mancante!"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "Mostra in Turno dei potenziamenti"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] = "Mostra questa categoria nella finestra Turno dei potenziamenti."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] = "Mostra questi potenziamenti quando svaniscono o quando resta loro questo tempo."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "Mostra inventario mancante"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	'Mostra "Inventario mancante!" nella finestra quando non hai il potenziamento e niente nelle tue borse lo fornisce.'
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "Tempistica"
L["BUFF_DUTY_MENU_EXTRAS"] = "Extra"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "Nelle tue borse"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "Niente nelle tue borse."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "Nessun potenziamento per la tua classe."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "Nessuna"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "Forma"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	"Sceglie la forma che la finestra ti offre finché non sei in essa. Nessuna non ti trasforma mai."
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "Altri giocatori"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "Gruppo o incursione"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "Gruppi d'incursione"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "Gruppo %d"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "Giocatori dell'incursione"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "Salta i giocatori non in linea"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] =
	"Offre %s nella finestra quando ti manca il suo potenziamento. Disattivato, viene saltato."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "Cibo potenziante"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "Ne mangia uno dalle tue borse. Resta seduto finché non sei Ben nutrito."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "Lo lancia su %s e sul suo gruppo."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "Serve a %s."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "Chiedi a %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "Sussurra a %s una richiesta gentile."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "Già chiesto a %s. Puoi chiedere di nuovo tra %d min."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "Chiedi (%s)"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "Sussurra a %s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "Mancante"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d giocatori"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	"Il Turno dei potenziamenti è chiuso finché non entri in un gruppo, rientri nel gioco o ricarichi l'interfaccia. Attiva/disattiva sotto Turno dei potenziamenti, nel menu della minimappa, lo riporta."

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "Lancia il prossimo potenziamento"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "In attesa che %s arrivi a portata."
L["BUFF_KEY_DONE"] = "Tutti potenziati. Good to Go!"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s è fuori dalla linea di vista."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s è fuori portata."
L["BUFF_KEY_MOVING_ON"] = "Si passa a %s."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	"%s saltato perché ha il PvP attivo. Per potenziarlo comunque, attiva Potenzia i giocatori con PvP attivo."
L["BUFF_KEY_OFF"] = "Il turno dei potenziamenti è disattivato."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "Metti il Turno dei potenziamenti sulle tue barre"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"Impossibile creare la macro %s perché le tue macro generali sono piene. Eliminane una che non usi più, poi fai di nuovo clic."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "Non appresi"
L["SECTION_CONSUMABLES"] = "Macro dei consumabili"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "Testo della macro"
L["MENU_GROUP_MACRO_STORAGE"] = "Archiviazione macro"
L["MENU_MACRO_TAB_CHARACTER"] = "Personaggio"
L["MENU_MACRO_TAB_GENERAL"] = "Generali"
L["MENU_MACRO_TAB_NOTE"] = "Sposta subito la macro e la lascia sulle tue barre delle azioni."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "Grado dinamico"
L["MENU_DYNAMIC_RANK_NOTE"] =
	"Il grado dinamico, basato sul livello di un giocatore amico, si aggiorna solo fuori dal combattimento."
L["MENU_CAST_AT_CURSOR"] = "Lancia sul cursore"
L["MENU_TARGET_NEAREST_ENEMY"] = "Seleziona il nemico più vicino"
L["MENU_TARGET_NEAREST_FRIEND"] = "Seleziona l'alleato più vicino"
L["MENU_CAST_IF_SUMMONED"] = "Lancia %s se evocato"
L["MENU_NEVER_TURN_OFF"] = "Non disattivare mai"
L["MENU_LEAVE_FORM_BEFORE"] = "Esci dalla forma prima del lancio"
L["MENU_RIGHT_CLICK_FOR"] = "Clic destro per %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "Clic destro per la versione di gruppo"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "%2$s (%1$d)"
L["MENU_ONCE_PER_COMBAT"] = "Lancia una volta per combattimento"
L["MENU_ONCE_PER_TARGET"] = "Lancia una volta per bersaglio"
L["MENU_HIDE_ERRORS"] = "Nascondi errori"
L["MENU_MUTE_ERRORS"] = "Silenzia errori"
L["MENU_SWITCH_TO"] = "Passa a %s"
L["MENU_START_AUTO_ATTACK"] = "Avvia l'attacco automatico"
L["MENU_STOP_ATTACK"] = "Ferma l'attacco"
L["MENU_START_AUTO_SHOT"] = "Avvia il tiro automatico"
L["MENU_START_PET_ATTACK"] = "Avvia l'attacco del famiglio"
L["MENU_START_WAND"] = "Avvia la bacchetta"
L["MENU_STOP_CASTING"] = "Interrompi il lancio"
L["MENU_STOP_CASTING_NOTE"] =
	"Usa Interrompi il lancio per gli incantesimi che non possono aspettare, come interruzioni e dissoluzioni."
L["MENU_STOP_IF_CHANNELING"] = "Non mentre canalizzi"
L["MENU_STOP_IF_STEALTHED"] = "Non mentre sei furtivo"
L["MENU_DUPLICATE"] = "Duplica"
L["MENU_DELETE"] = "Elimina"
L["MENU_DELETE_USED_ONE"] = "Usata su 1 barra"
L["MENU_DELETE_USED"] = "Usata su %d barre"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "Lancia"
L["MENU_HEADING_MACRO"] = "Macro"
L["MENU_GROUP_RANK"] = "Grado"
L["MENU_GROUP_WHEN"] = "Quando"
L["MENU_GROUP_FIRST"] = "Prima"
L["MENU_GROUP_THEN"] = "Poi"
L["MENU_GROUP_ERRORS"] = "Messaggi di errore"
L["MENU_GROUP_GROUPED"] = "Incantesimi raggruppati"
L["MENU_GROUP_TARGET"] = "Bersaglio"
L["MENU_PRIORITY_1"] = "Prima priorità"
L["MENU_PRIORITY_2"] = "Seconda priorità"
L["MENU_PRIORITY_3"] = "Terza priorità"
L["MENU_UNIT_NONE"] = "Nessuno"
L["MENU_UNIT_TARGET"] = "Bersaglio"
L["MENU_UNIT_SELF"] = "Te stesso"
L["MENU_UNIT_PET"] = "Famiglio"
L["MENU_UNIT_FOCUS"] = "Focus"
L["MENU_UNIT_TARGETS_TARGET"] = "Bersaglio del bersaglio"
L["MENU_UNIT_MOUSEOVER"] = "Sotto il mouse"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "Poi %s."
L["MENU_TARGET_THEN_NEXT"] = ", poi %s"
L["MENU_OPTIONS_COUNT"] = "%d opzioni"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d condizione"
L["MENU_CONDITIONS_COUNT"] = "%d condizioni"
L["MENU_HIGHEST"] = "Grado massimo"
L["MENU_ANY_TIME"] = "Sempre"
L["MENU_IN_COMBAT"] = "In combattimento"
L["MENU_EVERY_PRESS"] = "A ogni pressione"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] = "Non ancora appreso. Spuntalo ora e la macro lo userà appena lo apprendi."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "Usa %s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "Condizioni"
L["MENU_RIGHT_CLICK_TAKEN"] = "Una condizione usa il clic destro. Rimuovila per attivare questa opzione."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "Condizioni"
L["CONDITIONALS_HINT"] = "Controllate dall'alto in basso; lancia la prima soddisfatta."
L["CONDITIONALS_OTHERWISE"] = "Altrimenti"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "e"
L["CONDITIONALS_AND_ADD"] = "+ E"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "Rimuove la seconda condizione."
L["CONDITIONALS_ADD"] = "+ Aggiungi condizione"
L["CONDITIONALS_ADD_DESCRIPTION"] =
	"Aggiunge una riga in fondo. Scegli la sua condizione, poi l'incantesimo da lanciare."
L["CONDITIONALS_ADD_LIMIT"] =
	"Fino a %d righe. Ognuna si aggiunge al testo della macro, che contiene al massimo 255 byte."
L["CONDITIONALS_PICK_SPELL"] = "Scegli un incantesimo"
L["CONDITIONALS_PICKING"] = "Clicca su un incantesimo nella pagina"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"Clicca qui, poi clicca su un incantesimo nella pagina per lanciarlo in questa riga. Oppure trascina un incantesimo dalla pagina su questo spazio."
L["CONDITIONALS_PICK_BANNER"] = "Clicca su un incantesimo per usarlo. Esc o clic destro per annullare."
L["CONDITIONALS_CANNOT_PICK"] = "Solo un incantesimo appreso può essere lanciato da una condizione."
L["CONDITIONALS_EMPTY"] =
	"Ancora nessuna condizione. Aggiungine una per lanciare un altro incantesimo mentre tieni premuto Maiusc, in combattimento e altro ancora."
L["CONDITIONALS_SHADOWED"] =
	"Non lancia mai. La riga %d più in alto è soddisfatta ogni volta che lo è questa, e lancia per prima."
L["CONDITIONALS_KEY_DRAG"] = "Trascina qui un incantesimo"
L["CONDITIONALS_ACTION_DROP"] = "Lancialo in questa riga"
L["CONDITIONALS_ACTION_PICK"] = "Scegli dalla pagina"
L["CONDITIONALS_ACTION_USE"] = "Usa in una condizione"
L["CONDITIONALS_ACTION_CANCEL"] = "Annulla la scelta"
L["CONDITIONALS_REMOVE"] = "Rimuovi"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "Rimuove questa riga."
L["CONDITIONALS_REORDER"] = "Riordina"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"Trascina su un'altra riga per spostare lì questa. Lancia la prima riga soddisfatta."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s: %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Maiusc premuto"
L["CONDITION_SHIFT_SHORT"] = "Maiusc"
L["CONDITION_SHIFT_DESCRIPTION"] = "Soddisfatta quando tieni premuto Maiusc mentre premi la macro."
L["CONDITION_CTRL"] = "Ctrl premuto"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "Soddisfatta quando tieni premuto Ctrl mentre premi la macro."
L["CONDITION_ALT"] = "Alt premuto"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "Soddisfatta quando tieni premuto Alt mentre premi la macro."
L["CONDITION_RIGHT_CLICK"] = "Clic destro"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] = "Soddisfatta quando fai clic destro sulla macro nella barra delle azioni."
L["CONDITION_IN_COMBAT"] = "In combattimento"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "Soddisfatta mentre sei in combattimento."
L["CONDITION_OUT_OF_COMBAT"] = "Fuori dal combattimento"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "Soddisfatta mentre sei fuori dal combattimento."
L["CONDITION_SPEC_1"] = "Spec. 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "Soddisfatta mentre è attiva la tua prima specializzazione dei talenti."
L["CONDITION_SPEC_2"] = "Spec. 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "Soddisfatta mentre è attiva la tua seconda specializzazione dei talenti."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (attuale)"
L["CONDITION_COMBAT_BLOCKED"] =
	"Non disponibile mentre Quando è impostato su In combattimento o Fuori dal combattimento. Nell'altro caso la macro già non fa nulla, quindi questa condizione sarebbe sempre soddisfatta, o mai."
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	"Non disponibile mentre in Incantesimi raggruppati è attivo Clic destro per %s, che usa già il clic destro. Disattivalo per usare qui il clic destro."

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "Sequenza di lancio"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d passi"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "Sequenza di lancio"
L["CAST_SEQUENCE_HINT"] =
	"Ogni pressione lancia il passo successivo. Un passo che fallisce viene ritentato alla pressione seguente."
L["CAST_SEQUENCE_FIRST"] = "Primo"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "L'incantesimo della macro viene sempre per primo."
L["CAST_SEQUENCE_ADD"] = "+ Aggiungi passo"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "Aggiunge un passo alla fine. Poi scegli l'incantesimo da lanciare."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"Fino a %d passi dopo quello della macro. Ognuno si aggiunge al testo della macro, che contiene al massimo 255 byte."
L["CAST_SEQUENCE_CANNOT_PICK"] =
	"Solo un incantesimo appreso, e non Spara, può essere un passo di una sequenza di lancio."
L["CAST_SEQUENCE_ACTION_DROP"] = "Lancialo in questo passo"
L["CAST_SEQUENCE_ACTION_USE"] = "Usa nella sequenza di lancio"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "Rimuove questo passo."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "Trascina su un altro passo per spostare lì questo."
L["CAST_SEQUENCE_END"] = "Dopo l'ultimo passo"
L["CAST_SEQUENCE_END_LOOP"] = "Ricomincia"
L["CAST_SEQUENCE_END_STOP"] = "Ferma"
L["CAST_SEQUENCE_RESET"] = "Ricomincia quando"
L["CAST_SEQUENCE_RESET_NEVER"] = "Disattivato"
L["CAST_SEQUENCE_RESET_TARGET"] = "Cambia il bersaglio"
L["CAST_SEQUENCE_RESET_COMBAT"] = "Finisce il combattimento"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Maiusc premuto"
L["CAST_SEQUENCE_RESET_CTRL"] = "Ctrl premuto"
L["CAST_SEQUENCE_RESET_ALT"] = "Alt premuto"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "Secondi di inattività"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "Disattivato"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d secondi"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	"Si ferma per sempre. Dopo l'ultimo passo, questa macro non fa nulla finché non la modifichi o non ricarichi. Per farla ricominciare, scegli qualcosa in Ricomincia quando o Secondi di inattività."
L["CAST_SEQUENCE_PET_BLOCKED"] =
	"In attesa mentre Lancia se evocato lancia %s, che scrive una propria riga di lancio. Disattivalo per usare la sequenza."
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"Clicca qui, poi clicca su un incantesimo nella pagina per lanciarlo in questo passo. Oppure trascina un incantesimo dalla pagina su questo spazio."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "Sequenza di %d passi"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "Mostra tutti i gradi degli incantesimi"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "Mostra gli incantesimi raggruppati"
L["SETTINGS_SHOW_UNLEARNED"] = "Mostra gli incantesimi non appresi"
L["SETTINGS_MARK_ALL_PLACED"] = "Segna tutti gli incantesimi come piazzati"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	"Nessuna macro di questa pagina si illumina più, che sia sulle tue barre o no. Un incantesimo che impari in seguito resta illuminato finché non lo piazzi. Evidenzia di nuovo gli incantesimi non piazzati, nel menu dell'ingranaggio, lo annulla."
L["SETTINGS_HIGHLIGHT_AGAIN"] = "Evidenzia di nuovo gli incantesimi non piazzati"
L["SORT_BY_CATEGORY"] = "Ordina per categoria"
L["SORT_BY_SCHOOL"] = "Ordina per scuola"
L["CATEGORY_ATTACKS"] = "Attacchi"
L["CATEGORY_FINISHERS"] = "Mosse finali"
L["CATEGORY_CROWD_CONTROL"] = "Controllo dei nemici"
L["CATEGORY_HYBRID"] = "Ibridi"
L["CATEGORY_HEALS"] = "Cure"
L["CATEGORY_BUFFS"] = "Potenziamenti"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "Abilità offensive"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "Abilità difensive"
L["CATEGORY_SELF_BUFFS"] = "Potenziamenti personali"
L["CATEGORY_SHOCKS"] = "Shock"
L["CATEGORY_TRAPS"] = "Trappole"
L["CATEGORY_TOTEMS"] = "Totem"
L["CATEGORY_SEALS"] = "Sigilli"
L["CATEGORY_BLESSINGS"] = "Benedizioni"
L["CATEGORY_CURSES"] = "Maledizioni"
L["CATEGORY_PETS"] = "Famigli"
L["KIND_RESURRECT"] = "Resurrezioni"
L["CATEGORY_TELEPORTS"] = "Teletrasporti e portali"
L["CATEGORY_UTILITY"] = "Utilità"
L["CATEGORY_THREAT"] = "Provocazioni e minaccia"
L["SUBCATEGORY_BASIC_ATTACKS"] = "Attacchi base"
L["CATEGORY_STANCES"] = "Posture"
L["CATEGORY_FORMS"] = "Forme"
L["CATEGORY_AURAS"] = "Aure"
L["CATEGORY_ASPECTS"] = "Aspetti"
L["CATEGORY_RACIALS"] = "Razziali"
L["CATEGORY_TRACKING"] = "Rilevamento"
L["CATEGORY_PROFESSIONS"] = "Professioni"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "Famiglio"
L["SUBTEXT_CURSOR"] = "Cursore"
L["SUBTEXT_STANCE"] = "Postura"
L["SUBTEXT_USE_ITEMS"] = "Usa oggetti"
L["SUBTEXT_PET_ATTACK"] = "Attacco famiglio"
L["SUBTEXT_DYNAMIC_RANK"] = "Grado din."
L["SUBTEXT_DYNAMIC_ITEM"] = "Oggetto din."
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "Grado din., Oggetto din."
L["SUBTEXT_MAX_RANK"] = "Grado massimo"
L["SUBTEXT_TARGET_ENEMY"] = "Nemico vicino"
L["SUBTEXT_TARGET_FRIEND"] = "Alleato vicino"
L["SUBTEXT_TARGET_PRIORITY"] = "Bersaglio"
L["SUBTEXT_GROUPED_SPELLS"] = "Raggruppati"
L["SUBTEXT_ONCE_PER_COMBAT"] = "1 per combatt."
L["SUBTEXT_ONCE_PER_TARGET"] = "1 per bersaglio"
L["SUBTEXT_NO_COMBAT"] = "Fuori combatt."
L["SUBTEXT_LEAVE_FORM"] = "Esce da forma"
L["SUBTEXT_NO_TOGGLE"] = "Mai disattivare"
L["SUBTEXT_WAND"] = "Bacchetta"
L["SUBTEXT_START_ATTACK"] = "Attacco auto"
L["SUBTEXT_STOP_ATTACK"] = "Ferma attacco"
L["SUBTEXT_STOP_CASTING"] = "Interrompe"
L["SUBTEXT_STOP_IF_CHANNELING"] = "Non se canalizzi"
L["SUBTEXT_STOP_IF_STEALTHED"] = "Non se furtivo"
L["SUBTEXT_HIDE_ERRORS"] = "Senza errori"
L["SUBTEXT_MUTE_ERRORS"] = "Errori muti"
L["SUBTEXT_OPTIONS_COUNT"] = "%d opzioni"
L["SUBTEXT_TOO_LONG"] = "Troppo lunga"
L["SUBTEXT_LEARN_LEVEL"] = "Livello %d"
L["SUBTEXT_TALENT"] = "Talento"
L["SUBTEXT_LEARN_RANK"] = "Impara %s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "Insegna al famiglio"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "Non ancora appreso"
L["TOOLTIP_LEARN_LEVEL"] = "Il tuo istruttore di classe lo insegna al livello %d."
L["TOOLTIP_LEARN_TALENT"] = "Si impara dai tuoi talenti."
L["TOOLTIP_NOT_ON_BARS"] = "Non è sulle tue barre delle azioni"
L["TOOLTIP_TOO_LONG"] = "Troppo lunga con %d / %d byte. Disattiva un'opzione per accorciarla."
L["TOOLTIP_OPTIONS_ON"] = "Opzioni attive: %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "Clic o trascina"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "Piazza sulle tue barre delle azioni"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "Clic destro"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "Opzioni della macro"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "Impostazioni e lista ignorati"
L["MENU_CONSUMABLE_SETTINGS"] = "Impostazioni: %s"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "Clic centrale"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "Ripristina le opzioni della macro"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "Ripristina %2$s (%1$d)"
L["CHAT_MACRO_OPTIONS_RESET"] = "La macro %s è tornata alle opzioni predefinite."
L["CHAT_CATEGORY_OPTIONS_RESET"] = "Ogni macro in %s è tornata alle opzioni predefinite."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "Ripristinare le opzioni della macro di %s?"
L["POPUP_RESET_MACRO_BOTH"] = "Vengono cancellate anche le sue condizioni e la sua sequenza di lancio."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "Vengono cancellate anche le sue condizioni."
L["POPUP_RESET_MACRO_SEQUENCE"] = "Viene cancellata anche la sua sequenza di lancio."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "Eliminare la macro di %s?"
L["POPUP_RESET_CATEGORY"] = "Ripristinare le opzioni di ogni macro in %s?"
L["POPUP_RESET_CATEGORY_NOTE"] = "Vengono cancellate anche le loro condizioni e sequenze di lancio."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "Macro %s"

L["TOOLTIP_KEY_CLICK"] = "Clic"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "Mostra nel Libro degli incantesimi avanzato"
L["WHATS_NEXT_CLICK_PET"] = "Mostra nel Libro del famiglio"

-- Page: Layout
L["PAGE_EMPTY"] = "Ancora nessuna macro. Visita il tuo istruttore di classe per imparare i tuoi primi incantesimi."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "Nessuna macro corrisponde. Svuota la casella del filtro o scegli %s."
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "Qui è già tutto sulle tue barre. Scegli %s per vedere tutti gli incantesimi."
L["PAGE_FILTER"] = "Filtra incantesimi"
L["FILTER_ALL_SCHOOLS"] = "Tutte le scuole"
L["FILTER_ALL_CATEGORIES"] = "Tutte le categorie"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "Non è sulle tue barre"
L["PAGE_MACRO_SLOTS"] = "Spazi per le macro"
L["TOOLTIP_MACRO_SLOTS"] =
	"Ogni macro che piazzi occupa uno spazio per le macro. Gli spazi del personaggio appartengono a questo personaggio e si riempiono per primi. Gli spazi generali sono condivisi da tutti i personaggi del tuo account."
L["PAGE_MACRO_GENERAL"] = "Generali"
L["PAGE_MACRO_CHARACTER"] = "Personaggio"
L["PAGE_NO_MATCHES_FOR"] = 'Nessun incantesimo corrisponde a "%s".'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(continua)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "Cosa c'è dopo?"
L["WHATS_NEXT_EMPTY"] = "Nessun incantesimo da elencare."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	"Al momento non c'è niente di nuovo da imparare. Spunta %s nel menu dell'ingranaggio per vedere cosa hai imparato."
L["WHATS_NEXT_ALL_SOURCES"] = "Tutte le fonti"
L["WHATS_NEXT_ANY_LEVEL"] = "Qualsiasi livello"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "Disponibili ora"
L["WHATS_NEXT_TRAIN_ALL"] = "Apprendi tutto"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "Totale"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "Apprendere %d incantesimi per %s?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "Apprendere 1 incantesimo per %s?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "Appresi %d su %d per %s. Oro insufficiente per %s."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "Oro insufficiente per %s."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "Ora puoi imparare:"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "Non dimenticare, puoi anche imparare:"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "Il tuo famiglio ora può imparare:"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "Non dimenticare, il tuo famiglio può anche imparare:"
L["LEVEL_UP_DEMON_SPELLS"] = "I tuoi demoni ora possono imparare:"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "Disponibili ora"
L["WHATS_NEXT_STATUS_SOON"] = "In arrivo"
L["WHATS_NEXT_STATUS_LATER"] = "Non ancora disponibili"
L["WHATS_NEXT_STATUS_MISSING"] = "Serve un altro incantesimo"
L["WHATS_NEXT_STATUS_TALENT"] = "Talenti non presi"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "Talenti e rune non presi"
L["WHATS_NEXT_STATUS_KNOWN"] = "Conosciuti"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "Disponibile ora"
L["WHATS_NEXT_SHORT_SOON"] = "In arrivo"
L["WHATS_NEXT_SHORT_LATER"] = "Non ancora"
L["WHATS_NEXT_SHORT_MISSING"] = "Serve un altro incantesimo"
L["WHATS_NEXT_SHORT_TALENT"] = "Non preso"
L["WHATS_NEXT_SHORT_KNOWN"] = "Conosciuto"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "Incantesimo iniziale"
L["WHATS_NEXT_SOURCE_TRAINER"] = "Istruttore"
L["WHATS_NEXT_SOURCE_BOOK"] = "Libro"
L["WHATS_NEXT_SOURCE_QUEST"] = "Missione"
L["WHATS_NEXT_SOURCE_TALENT"] = "Talento"
L["WHATS_NEXT_SOURCE_RUNE"] = "Runa"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "Si impara da"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "Livello richiesto"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "La tua classe lo possiede fin dall'inizio."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "Lo insegna il tuo istruttore di classe."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "Lo insegna un oggetto, come un libro trovato in una spedizione o in un'incursione."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "Lo insegna una missione di classe. Il tuo istruttore di classe può indicartela."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "Spendi un punto talento per impararlo."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "Incidi la sua runa per impararlo."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "Prima impara %s."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "Gradi di %s"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Maiusc + Clic sinistro"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "Collega in chat"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "Ordina per disponibilità"
L["WHATS_NEXT_SORT_LEVEL"] = "Ordina per livello"
L["WHATS_NEXT_SHOW_KNOWN"] = "Mostra gli incantesimi conosciuti"
L["WHATS_NEXT_SHOW_TALENTS"] = "Mostra i talenti non presi"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "Mostra i talenti e le rune non presi"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "Libro del famiglio"
L["PET_SPELLBOOK_EMPTY"] = "Il tuo famiglio non ha incantesimi da elencare."
L["PET_SPELLBOOK_NO_PET"] = "Nessun famiglio evocato. Evoca il tuo famiglio per vederne gli incantesimi."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "Abilità"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "Passive"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "Lancio automatico attivo"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "Lancio automatico disattivato"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "Famiglio: cosa c'è dopo?"
L["WHATS_NEXT_PET_EMPTY"] = "Nessuna abilità del famiglio da elencare."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	"Al momento non c'è niente di nuovo da imparare. Spunta %s nel menu dell'ingranaggio per vedere cosa conosce il tuo famiglio."
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%s, livello %d, %s"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s: %d su %d"
L["WHATS_NEXT_PET_NO_PET"] =
	"Nessun famiglio evocato. Vengono mostrate le abilità che hai appreso con Addestramento bestie."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] = "Nessun famiglio evocato. Richiama il tuo famiglio per vedere cosa conosce già."
L["WHATS_NEXT_PET_NO_DEMON"] = "Nessun demone evocato. Evocane uno per vedere cosa conosce già."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "Pronte da insegnare"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "Abilità di altre famiglie"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "Pronta da insegnare"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "Altra famiglia"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "Istruttore di famigli"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "Istruttore dei cacciatori"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "Addomesticamento"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "Istruttore di demoni"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "Livello del famiglio richiesto"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"Te la insegna un istruttore di famigli. Poi insegnala al tuo famiglio con Addestramento bestie."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] =
	"Il tuo istruttore dei cacciatori la insegna al famiglio che hai evocato."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"Addomestica una bestia che la conosce e combatti al suo fianco finché non la impari. Poi insegnala con Addestramento bestie a qualsiasi famiglio in grado di impararla."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"Addomestica una bestia che la conosce e il tuo nuovo famiglio la avrà già. Niente la insegna a un famiglio che hai già."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] = "La conosci. Insegnala al tuo famiglio con Addestramento bestie."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"Compra il suo grimorio da un istruttore di demoni, poi usalo mentre è evocato il demone che la impara."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "Il tuo istruttore dei demoni la insegna."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "Grimorio"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] =
	"Il suo grimorio è nelle tue borse. Usalo mentre questo demone è evocato."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "Il tuo famiglio non può impararla."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "Bestie che la conoscono"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "Mostra le abilità conosciute"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "Mostra le abilità di altre famiglie"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "Assegnazione tasti"
L["OPTIONS_KEY_SET"] = "Assegna tasto"
L["OPTIONS_KEY_SET_DESCRIPTION"] =
	"Apre l'elenco di assegnazione tasti del gioco, dove Good to Go ha una sezione tutta sua."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"Apre e chiude il Libro degli incantesimi avanzato. Ha anche una scheda tutta sua nel tuo libro degli incantesimi."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"Lancia il prossimo potenziamento proposto dalla finestra Turno dei potenziamenti, uno per pressione, fuori dal combattimento."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"Per premerlo da una macro, copiaci la riga qui sotto. Cliccala, poi premi Ctrl+A e Ctrl+C."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "Tooltip dei gradi degli incantesimi"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	"Il tooltip di ogni abilità elenca i suoi gradi, ciascuno segnato come Conosciuto o con il livello richiesto. È un rapido controllo per assicurarti di usare il grado migliore, così puoi sempre giocare al meglio. I gradi non compaiono durante il combattimento, così i tooltip restano brevi quando conta."
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "Attiva i tooltip dei gradi degli incantesimi"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"Aggiunge i gradi di ogni abilità al suo tooltip sulle barre delle azioni, nel libro degli incantesimi del gioco e in altri add-on. Se disattivato, quei tooltip restano come li mostra il gioco. La finestra del Libro degli incantesimi avanzato mostra comunque i gradi."
L["OPTIONS_SWAP_NEW_RANKS"] = "Metti i nuovi gradi sulle barre"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"Quando chiudi la finestra di un istruttore di classe, ogni incantesimo appena appreso prende il posto dei suoi gradi inferiori sulle barre delle azioni. In combattimento, aspetta la fine del combattimento."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "%s grado %d sostituito con il grado %d su 1 pulsante."
L["SPELLBOOK_RANK_SWAP_BARS"] = "%s grado %d sostituito con il grado %d su %d pulsanti."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "Nuovi gradi di %d incantesimi messi su %d pulsanti."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "Aggiorna i vecchi gradi sulle tue barre"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d pulsanti"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 pulsante"
L["OPTIONS_DELETE_MACROS_HEADER"] = "Elimina macro"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"Elimina le macro create dal Libro degli incantesimi avanzato, togliendole anche dalle tue barre delle azioni. Le tue macro non vengono mai toccate, e la pagina ricrea ognuna di esse quando la clicchi o la trascini."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "Macro di questo personaggio"
L["OPTIONS_DELETE"] = "Elimina"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"Elimina le macro del Libro degli incantesimi avanzato dalla scheda macro di questo personaggio. Gli altri tuoi personaggi tengono le loro finché non fai lo stesso su di loro."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"Eliminare tutte le macro del Libro degli incantesimi avanzato di questo personaggio? Vengono tolte anche dalle tue barre delle azioni."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"Elimina le macro del Libro degli incantesimi avanzato dalla scheda Macro generali, condivisa da tutti i personaggi del tuo account, quindi anche gli altri tuoi personaggi perdono lì le loro."
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"Eliminare tutte le macro generali del Libro degli incantesimi avanzato? Tutti i personaggi del tuo account le perdono, e vengono tolte anche dalle tue barre delle azioni."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "Mostra/nascondi il Libro degli incantesimi avanzato"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Per sicurezza, l'elenco di assegnazione tasti non può essere aperto durante il combattimento."
L["KEY_BINDINGS_LOCATION"] = "Apri il menu di gioco, poi %s, poi %s, e cerca la sezione Good to Go."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] =
	"Nessuno spazio libero per le macro. Elimina qualcuna delle tue macro in /m per fare spazio."
L["ERROR_MACRO_WINDOW_OPEN"] = "Chiudi prima la finestra delle macro."
L["ERROR_MACRO_COMBAT"] = "Le macro non possono cambiare durante il combattimento. Riprova quando finisce."
L["CHAT_MACROS_DELETED"] = "%d macro eliminate."
L["CHAT_MACROS_DELETED_ONE"] = "1 macro eliminata."
L["CHAT_MACRO_TOO_LONG"] =
	'La macro "%s" è di %d byte con le sue opzioni attive, oltre i %d che una macro può contenere. Disattiva un\'opzione per accorciarla.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'La macro "%s" è di %d byte, oltre i %d che una macro può contenere, quindi la sua ultima riga viene tagliata.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "Rifornimento valuta"
L["CURRENCY_REPLENISH_OPEN"] = "Apri Rifornimento valuta"
L["CURRENCY_REPLENISH_CLOSE"] = "Chiudi Rifornimento valuta"
L["CURRENCY_REPLENISH_OPTIONS"] = "Opzioni"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "Tutte le impostazioni di Rifornimento valuta"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "Banca"
L["CURRENCY_REPLENISH_NO_BANK"] = "Nessuna"
L["CURRENCY_REPLENISH_CHARACTER"] = "Personaggio"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "Importo attuale"
L["CURRENCY_REPLENISH_KEEPS"] = "Importo obiettivo"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "Registrato %s fa"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "La tua banca invia l'oro, quindi non viene mai rifornita."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "Altro importo"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "Importo obiettivo di %s, in oro\n\nLascia vuoto per disattivarlo."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "Salta ricariche sotto %s"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"Il rifornimento salta un personaggio a cui manca meno di %s, che non vale una lettera."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "Rifornisci"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "Invia l'eccedenza alla banca"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "Invio in corso."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "Scegli prima una banca."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "Imposta prima il tuo Importo obiettivo."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "Pari o inferiore al tuo importo obiettivo di %s."
L["CURRENCY_REPLENISH_REASON_FULL"] = "Sono tutti pieni."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "Accedi con gli altri tuoi personaggi per aggiungerli qui."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "Imposta prima l'Importo obiettivo di qualcuno."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "Oro insufficiente."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "%s inviato a %s."
L["CURRENCY_REPLENISH_REPLENISHED"] = "%d personaggi riforniti con %s."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "%d personaggio rifornito con %s."
L["CURRENCY_REPLENISH_SHORT_BY"] = "A %s mancano %s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "Oro esaurito. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "Fermato a %s. La lettera non è partita."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "Fermato a %s. La cassetta della posta si è chiusa."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "Fermato a %s. Oro insufficiente per la lettera."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "Rifornimento valuta"
L["SWITCH_CURRENCY_REPLENISH"] = "Attiva Rifornimento valuta"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Aggiunge una scheda con le monete alla cassetta della posta. I tuoi personaggi inviano al personaggio banca l'oro oltre quello che tengono, e la banca li riporta a quella cifra. Disattivato toglie la scheda; banca e importi obiettivo restano salvati."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Scegli un personaggio banca e quanto oro tiene ogni personaggio, dalla scheda con le monete della cassetta della posta. Gli altri personaggi inviano alla banca quello che hanno oltre il loro Importo obiettivo, e la banca li riporta a quella cifra."
