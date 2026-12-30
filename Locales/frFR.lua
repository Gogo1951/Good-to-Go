local L = LibStub("AceLocale-3.0"):NewLocale("Good-to-Go", "frFR")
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
	"Version %s. Les réglages (y compris l'option pour désactiver ce message) se trouvent dans Options > Add-ons > Good to Go. Vous aimez cet add-on ? Parlez-en à un ami, ajoutez-le à vos favoris sur CurseForge ou cliquez sur Star sur sa page GitHub. (="
L["OPTIONS_LEVEL_UP_TITLE"] = "Aidez Good to Go à monter de niveau"
L["OPTIONS_LEVEL_UP_THANKS"] = "Merci d'avoir choisi Good to Go !"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Bandage"
L["MACRO_EXPLOSIVES"] = "- Explosifs"
L["MACRO_FEED_PET"] = "- Nourrir fam."
L["MACRO_FISHING_LURE"] = "- Appât de pêche"
L["MACRO_FOOD"] = "- Manger"
L["MACRO_HEALTH_POTION"] = "- Pot. Soins"
L["MACRO_HEALTHSTONE"] = "- Pierre"
L["MACRO_MANA_GEM"] = "- Gemme de mana"
L["MACRO_MANA_POTION"] = "- Pot. Mana"
L["MACRO_POISONS"] = "- Poisons"
L["MACRO_SOULSTONE"] = "- Pierre d'âme"
L["MACRO_WATER"] = "- Boire"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of any list the add-on shows, such as a Readiness Report clause or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- Joins two names or spells in a sentence, such as a buff ask or a level-up line ("Katz and Aero").
L["LIST_PAIR_FORMAT"] = "%s et %s"
-- Joins the last one to the ones before it, already joined with LIST_SEPARATOR ("Katz, Aero, and Spek").
L["LIST_LAST_FORMAT"] = "%s et %s"
-- Joins two choices in a sentence, such as the buffs an ask to your target names ("[Fortitude] or [Shadow Protection]").
L["LIST_OR_PAIR_FORMAT"] = "%s ou %s"
-- Joins the last choice to the ones before it, already joined with LIST_SEPARATOR ("[Fortitude], [Shadow Protection], or [Divine Spirit]").
L["LIST_OR_LAST_FORMAT"] = "%s ou %s"
-- Closes a hover list cut short: %d is how many more it holds, such as the beasts that know a pet ability.
L["LIST_MORE_SENTENCE"] = "Et %d de plus."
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
L["REMOVE_CHARACTER"] = "Retirer le personnage"
L["REMOVE_CHARACTER_CONFIRM"] =
	"Retirer %s ?\n\nSes objets, son or et son choix de liste de réapprovisionnement sont effacés partout dans Good to Go. Se reconnecter avec ce personnage l'ajoute à nouveau."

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

L["DIET_BREAD"] = "Pain"
L["DIET_CHEESE"] = "Fromage"
L["DIET_FISH"] = "Poisson"
L["DIET_FRUIT"] = "Fruit"
L["DIET_FUNGUS"] = "Champignon"
L["DIET_MEAT"] = "Viande"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"On dirait que vous avez trouvé un bug ! %s (%s) est inutilisable dans %s > %s (%s). Veuillez nous le signaler pour que nous puissions le corriger. Merci ! %s"
L["MESSAGE_NO_ITEM"] = "Aucun objet approprié de type %s trouvé dans vos sacs."
L["MESSAGE_MACRO_SLOTS_ARE_FULL"] =
	"Certaines macros de Good to Go n'ont pas pu être créées car vos emplacements de macro sont pleins. Libérez un emplacement en supprimant les macros dont vous ne vous servez plus, ou désactivez les macros de Good to Go dont vous n'avez pas besoin dans Options > Add-ons > Good to Go > Macros de consommables."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. The first %s is "/m", the game's own macro
    command, colored at the call site; the second is the client's own name for
    the macro window's tab of account-wide macros (GENERAL_MACROS). The macro
    names are this locale's own MACRO_FOOD and MACRO_WATER values, written
    exactly as this locale ships them.
]]
L["MESSAGE_MACROS_READY_TAB"] =
	"Vos macros sont prêtes. Tapez %s, ouvrez l'onglet %s, puis faites glisser - Manger, - Boire et les autres sur vos barres d'action."
-- The mini-map button's Right-Click, or the menu's Ignore row. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s figure désormais dans la liste d'exclusion de ce personnage."
-- A click on an item in the mini-map menu's Ignore List. %s is the item's link.
L["MESSAGE_IGNORE_REMOVED"] = "%s ne figure plus dans la liste d'exclusion de ce personnage."
-- The mini-map menu's Clear Ignore List row: %d is how many items it took off the list, exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "1 objet retiré de la liste d'exclusion de ce personnage."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "%d objets retirés de la liste d'exclusion de ce personnage."

L["CHAT_OPTIONS_IN_COMBAT"] = "Par mesure de sécurité, l'interface des options ne peut pas être ouverte en combat."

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

L["READINESS_TITLE"] = "Rapport de préparation"
-- Under the title when the player asks for the report from the mini-map menu: nothing to fix, or buffs the game won't let add-ons read.
L["READINESS_ALL_CLEAR"] = "Rien à corriger. Tout est prêt."
L["READINESS_AURAS_HIDDEN"] =
	"Le jeu cache ici les améliorations aux add-ons, le rapport ne peut donc pas les vérifier."
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Améliorations manquantes :"
L["READINESS_EXPIRING"] = "Expiration imminente :"
L["READINESS_MISSING_ITEMS"] = "Objets manquants :"
L["READINESS_DAMAGED_GEAR"] = "Équipement endommagé :"
L["READINESS_CHARACTER"] = "Personnage :"
L["READINESS_QUESTIONABLE_GEAR"] = "Équipement hors combat porté :"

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
L["READINESS_FLASK"] = "Flacon ou 2x élixirs"
L["READINESS_PET_FORMAT"] = "%s (familier)"
L["READINESS_SCROLLS"] = "Parchemins"
L["READINESS_SOULSTONE"] = "Pierre d'âme inactive"
L["READINESS_HEALTHSTONE"] = "Pierre de soins"
L["READINESS_MANA_GEM"] = "Gemme de mana"
L["READINESS_HEALING_POTION"] = "Potion de soins"
L["READINESS_MANA_POTION"] = "Potion de mana"
L["READINESS_BANDAGES"] = "Bandages"
L["READINESS_PVP_ON"] = "JcJ activé"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d min"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s moins d'1 min"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 point de talent non dépensé"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d points de talent non dépensés"

--------------------------------------------------------------------------------
-- GtGTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run GtGTip("key") or GtGTipIf, and TIP_EMPTY_* via GtGNoItem. See Features/Macros-for-Consumables/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "Vous n'avez actuellement aucune nourriture utile pour votre familier."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "Vous ne connaissez actuellement pas %s, %s, %s ou %s."
L["TIP_NO_HAND_POISON"] = "Vous n'avez plus le poison choisi pour cette arme."
L["FISHING_ALL_SET"] = "Vous êtes prêt à pêcher."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "Vous ne connaissez actuellement pas %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "Vos sacs n'en contiennent plus (%s). Faites un clic droit sur %s pour en invoquer d'autres."
L["TIP_EMPTY_CREATE"] = "Vos sacs n'en contiennent plus (%s). Faites un clic droit sur %s pour en créer une."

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
L["MINIMAP_BEST_FOOD"] = "Nourriture actuelle"
L["MINIMAP_NO_FOOD"] = "Aucune nourriture utilisable par la macro Nourriture dans vos sacs."

--[[
    The Ignore List block: its heading, the note under it and the row that
    clears the list. MENU_IGNORE is the row under Current Food that ignores it.
]]
L["MINIMAP_IGNORE_LIST"] = "Liste d'exclusion"
L["MINIMAP_IGNORE_LIST_NOTE"] = "Cliquez sur un objet pour le retirer de la liste."
L["MENU_IGNORE"] = "Ignorer"
L["MENU_CLEAR_IGNORE"] = "Vider la liste d'exclusion"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "Félicitations, vos réserves sont au complet !"
L["MINIMAP_RESTOCKER_EMPTY"] =
	"Votre liste est vide. Ouvrez-la pour choisir des produits de base ou ajouter des objets."
L["MINIMAP_RESTOCKER_NOTHING_LOW"] = "Rien n'est en stock bas ni épuisé."

--[[
    The mini-map menu's Restocker block: a line saying what the list is
    for, then its Toggle row and, while it's on, Open or Close.
    "Your list" in the description and in MINIMAP_RESTOCKER_EMPTY is this
    list. The Options row is always the menu's last.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "Achète et range à la banque les objets de votre liste."
-- The last row of the More Features flyout; the name is READINESS_TITLE's.
L["MENU_PRINT_READINESS"] = "Afficher le Rapport de préparation"
L["MENU_OPTIONS"] = "Options de GtG"

-- Buff Duty's block in the menu while its close button has hidden it: the word on its right, and the note under it.
L["MENU_BUFF_DUTY_PAUSED"] = "En pause"
L["MENU_BUFF_DUTY_PAUSED_NOTE"] =
	"En pause jusqu'à ce que vous rejoigniez un groupe, vous reconnectiez, rechargiez l'interface ou cliquiez sur Activer/désactiver."
-- The same while its When to Show settings hide it here: the word, then the note for the reason. In CONTEXT, %s is Solo, Party, Raid or Battleground.
L["MENU_BUFF_DUTY_HIDDEN"] = "Masquée"
L["MENU_BUFF_DUTY_HIDDEN_CLASS"] =
	"Désactivée pour cette classe. Cochez-la sous Classes dans Tous les réglages de la Corvée d'améliorations."
L["MENU_BUFF_DUTY_HIDDEN_CONTEXT"] =
	"Masquée ici. %s est décoché sous Quand afficher dans Tous les réglages de la Corvée d'améliorations."
-- TRANSLATORS: %s is Solo, Party or Raid; the rest names BUFF_DUTY_WHERE_INSTANCE, BUFF_DUTY_WHEN_HEADER and BUFF_DUTY_MENU_ALL_SETTINGS.
L["MENU_BUFF_DUTY_HIDDEN_INSTANCE"] =
	"Masquée ici. %s est réglé sur En instance sous Quand afficher dans Tous les réglages de la Corvée d'améliorations."

-- Under the Self-Buffs toggles in the menu's Buff Duty flyout, which has no room for each type's own menu.
L["MENU_BUFF_DUTY_SELF_TYPES_NOTE"] =
	"Réglez Quand proposer et Renouveler sous sur la page Améliorations personnelles dans Tous les réglages de la Corvée d'améliorations."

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
L["NOTE_MACRO_FEED_PET"] = "Macro Nourrir fam."
L["NOTE_MACRO_FOOD_WATER"] = "Macros Manger et Boire"
L["NOTE_MACRO_MANA_GEM"] = "Macro Gemme de mana"
L["NOTE_MACRO_HEALTHSTONE"] = "Macro Pierre"
L["NOTE_MACRO_BANDAGE"] = "Macro Bandage"
L["NOTE_MACRO_HEALTH_POTION"] = "Macro Potion de soins"
L["NOTE_MACRO_MANA_POTION"] = "Macro Potion de mana"
L["NOTE_MACRO_FOOD"] = "Macro Manger"
L["NOTE_MACRO_WATER"] = "Macro Boire"
L["NOTE_MACRO_SOULSTONE"] = "Macro Pierre d'âme"
L["NOTE_MACRO_POISONS"] = "Macro Poisons"
L["NOTE_MACRO_EXPLOSIVES"] = "Macro Explosifs"
L["NOTE_MACRO_FISHING_LURE"] = "Macro Appât de pêche"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Appeler, nourrir ou ressusciter"
L["NOTE_PET_MEND_CLICK"] = "Clic droit, ou en combat"
L["NOTE_HOLD_SHIFT"] = "Maintenir Maj"
L["NOTE_PET_FORCE_REVIVE"] = "Forcer la résurrection"
L["NOTE_HOLD_CONTROL"] = "Maintenir Ctrl"
L["NOTE_PET_DISMISS"] = "Renvoyer"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Invoquer"
L["NOTE_CREATE"] = "Créer"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Nouveau clic droit"
L["NOTE_CONJURE_LOWER_RANK"] = "Invoquer le rang inférieur"
L["NOTE_CREATE_LOWER_RANK"] = "Créer le rang inférieur"
L["NOTE_MAGE_TARGET_LEVEL"] = "Ciblez un joueur de niveau inférieur pour invoquer à son niveau."
L["NOTE_WARLOCK_TARGET_LEVEL"] = "Ciblez un joueur de niveau inférieur pour en créer une à son niveau."

-- Rogue. The Poisons macro's click rows: Left-Click applies to the off hand, Right-Click to the main hand, Middle-Click opens the Poisons window.
L["NOTE_APPLY_OFF_HAND"] = "Appliquer à la main gauche"
L["NOTE_APPLY_MAIN_HAND"] = "Appliquer à la main droite"
L["NOTE_OPEN_POISONS_WINDOW"] = "Ouvrir la fenêtre Poisons"
L["NOTE_POISONS_REPLACED"] = "Remplace automatiquement les anciens poisons."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from GtGNoItem. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Bandage"
L["LABEL_EXPLOSIVE"] = "Explosif"
L["LABEL_FOOD"] = "Nourriture"
L["LABEL_HEALTH_POTION"] = "Potion de soins"
L["LABEL_HEALTHSTONE"] = "Pierre de soins"
L["LABEL_MANA_GEM"] = "Gemme de mana"
L["LABEL_MANA_POTION"] = "Potion de mana"
L["LABEL_PET_FOOD"] = "Nourriture pour familier"
L["LABEL_POISON"] = "Poison"
L["LABEL_SOULSTONE"] = "Pierre d'âme"
L["LABEL_WATER"] = "Eau"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle row, a window's Open or Close row, and the button clicks rows name on their right.

L["MENU_TOGGLE"] = "Activer/désactiver"
L["MENU_OPEN"] = "Ouvrir"
L["MENU_CLOSE"] = "Fermer"
L["MENU_CLICK_LEFT"] = "Clic gauche"
L["MENU_CLICK_RIGHT"] = "Clic droit"
L["MENU_CLICK_MIDDLE"] = "Clic milieu"

-- The words on the right of a block's title.
L["MENU_ON"] = "Activé"
L["MENU_OFF"] = "Désactivé"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "%d de plus"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are on and off,
    side by side ("3 Off | 4 On"), so the On count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Autres fonctions"
L["MENU_FEATURE_COUNT_ON"] = "%d activées"
L["MENU_FEATURE_COUNT_OFF"] = "%d désactivées"

--[[
    The mini-map menu's Enhanced Spellbook block, above the class macros: a line saying what it's for, a Toggle row, then
    Open or Close while it's on. MENU_OPEN_SPELLBOOK and MENU_CLOSE_SPELLBOOK are the Open or Close row of
    the spellbook tab's hover menu.
]]
L["MENU_SPELLBOOK_DESCRIPTION"] = "Des macros en un clic pour chaque sort, toujours à jour."
L["MENU_OPEN_SPELLBOOK"] = "Ouvrir le Grimoire enrichi"
L["MENU_CLOSE_SPELLBOOK"] = "Fermer le Grimoire enrichi"

-- A gray note under Hunter Macros in the mini-map menu when no pet food is in the bags.
L["MENU_NO_PET_FOOD"] = "Aucune nourriture pour familier dans vos sacs."

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "Macros (%s)"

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
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Quand vous n'êtes pas en groupe ou en raid."
L["GROUP_CONTEXT_PARTY"] = "Groupe"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] =
	"Quand vous êtes en groupe, y compris dans un donjon de l'outil de recherche de groupe."
L["GROUP_CONTEXT_RAID"] = "Raid"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Quand vous êtes en raid. Le raid d'un champ de bataille compte comme Champ de bataille."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Champ de bataille"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"Quand vous êtes dans un champ de bataille ou une arène, quel que soit votre groupe."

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
	'Détermine à quels niveaux votre macro Nourriture propose "%s". Choisissez tout niveau, seulement en montant en niveau ou seulement au niveau maximum. Les cases ci-dessous déterminent dans quels groupes.'
L["OPTIONS_MODE_CAPTION"] = "Quand l'utiliser"
L["OPTIONS_GROUPS_NONE"] = "Rien n'est coché, cela n'est donc jamais utilisé."
L["LEVEL_FILTER_ANY"] = "À tout niveau"
L["LEVEL_FILTER_LEVELING"] = "En montant en niveau"
L["LEVEL_FILTER_MAX_LEVEL"] = "Au niveau maximum"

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
L["INVENTORY_REPORT_TITLE"] = "Rapport d'inventaire"
-- A character's mail, bags and bank, three columns in that order. Each count shows white and the words gray.
L["INVENTORY_REPORT_MAIL"] = "%s Courrier"
L["INVENTORY_REPORT_BAG"] = "%s Sacs"
L["INVENTORY_REPORT_BANK"] = "%s Banque"
-- The last line's left, in white: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Total"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Des macros qui se mettent à jour seules pour votre meilleure nourriture, eau, potions et pierres de soins, une liste de réapprovisionnement qui achète et range en banque composants et munitions, les améliorations manquantes en un clic, des alertes de rangs de sort trop bas et des macros de survol pour chaque sort."

-- Enhanced Spellbook: its tree label, its panel's description, and the prints when it's off or in combat.
L["TAB_ENHANCED_SPELLBOOK"] = "Grimoire enrichi"
L["OPTIONS_SPELLBOOK_DESCRIPTION"] =
	"Des macros au survol, au curseur et sur soi pour chaque sort de classe, créées en un clic depuis un nouvel onglet du grimoire, sans aucune syntaxe de macro. Elles se mettent à jour quand vous montez de niveau, vous entraînez ou changez de spécialisation. Clic droit pour ajouter la focalisation, l'arrêt de l'incantation, l'attaque automatique, l'attaque du familier ou les bijoux."
L["SPELLBOOK_IS_OFF"] =
	"Le Grimoire enrichi est désactivé. Activez-le dans Options > Add-ons > Good to Go > Grimoire enrichi."
L["SPELLBOOK_IN_COMBAT"] = "Le Grimoire enrichi s'ouvrira à la fin du combat."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Activer le message de bienvenue"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "Affiche un message de bienvenue dans le chat lors de la connexion."

-- Mini-map Button
L["OPTIONS_MINIMAP_BUTTON"] = "Activer le bouton de la minicarte"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Affiche le bouton de la minicarte."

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
L["OPTIONS_FEATURES_HEADER"] = "Fonctionnalités"
L["SWITCH_BUFF_DUTY_DESCRIPTION"] =
	"Affiche une fenêtre listant tous les membres de votre groupe à qui il manque une amélioration que vous pouvez donner. Cliquez sur une icône pour la lancer."
L["SWITCH_RESTOCKER_DESCRIPTION"] =
	"Garde vos sacs approvisionnés grâce à votre liste de réapprovisionnement, en achetant chez les marchands et en déplaçant des objets vers et depuis la banque, et vous prévient quand vous commencez à manquer. Désactivé, tout s'arrête, y compris la fenêtre de la liste de réapprovisionnement. Vos listes restent enregistrées."
L["SWITCH_SPELLBOOK"] = "Activer le Grimoire enrichi"
L["SWITCH_SPELLBOOK_DESCRIPTION"] =
	"Ajoute à votre grimoire un onglet qui crée des macros au survol, au curseur et sur soi pour vos sorts, et les tient à jour quand vous montez de niveau et vous entraînez. Désactivé, l'onglet est masqué et les mises à jour s'arrêtent. Aucune macro n'est jamais supprimée ; ce sont les boutons Supprimer les macros de la page Grimoire enrichi qui s'en chargent."
L["SWITCH_SPELLBOOK_CONFIRM_OFF"] =
	"Désactiver le Grimoire enrichi ? Son onglet quitte votre grimoire, et les macros qu'il a créées ne se mettent plus à jour quand vous montez de niveau et vous entraînez. Elles ne sont pas supprimées. Elles restent sur vos barres d'action telles qu'elles sont maintenant."
L["SWITCH_MACROS"] = "Activer les macros de consommables"
L["SWITCH_MACROS_DESCRIPTION"] =
	"Garde vos macros Nourriture, Eau, Potion et autres macros de consommables pointées sur le meilleur objet de vos sacs, au fil de leurs changements. Désactivé, les mises à jour s'arrêtent et chaque macro reste telle qu'elle était. Aucune macro n'est jamais supprimée ; c'est en la décochant sous Macros à créer, sur la page Macros de consommables, qu'on la supprime."
L["SWITCH_MACROS_CONFIRM_OFF"] =
	"Désactiver les macros de consommables ? Vos macros ne se mettent plus à jour quand vos sacs changent, si bien qu'un bouton peut continuer à chercher un objet que vous avez épuisé. Elles ne sont pas supprimées. Elles restent sur vos barres d'action telles qu'elles sont maintenant."
L["SWITCH_INVENTORY_REPORT"] = "Activer le rapport d'inventaire"
L["SWITCH_INVENTORY_REPORT_DESCRIPTION"] =
	"Ajoute à l'infobulle d'un objet combien vous en avez dans vos sacs, à la banque, dans votre courrier et sur vos autres personnages de ce royaume. Désactivez-le si un autre add-on affiche déjà ces quantités."
L["SWITCH_READINESS_REPORT"] = "Activer le rapport de préparation"
L["SWITCH_READINESS_REPORT_DESCRIPTION"] =
	"Quand un appel commence, et quand vous entrez dans un donjon ou un raid, affiche une liste privée de tout ce qu'il vous reste à régler, comme une amélioration manquante, une potion ou un équipement endommagé. Ne dit rien quand vous êtes prêt."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_RESTOCKER_ENABLE"] = "Activer le Restocker"

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Exemple"

-- A Reset button, which puts the settings it sits under, or the whisper box above it, back to their defaults.
L["OPTIONS_RESET"] = "Réinitialiser"
-- Reset Position: a window's row on its own panel; the button puts the window back where it first appears.
L["OPTIONS_RESET_POSITION"] = "Réinitialiser la position"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "Remet la fenêtre là où elle apparaît au départ."
L["OPTIONS_FEATURE_OFF_STATUS"] =
	"La fonction %s est désactivée, ces réglages ne sont donc pas utilisés. Son interrupteur se trouve sur la page %s."

--[[
    The whisper composer around every whisper a player words themselves, on the Buff Duty and Rank Watch
    panels: the language they go out in, the caption beside each box, the Reset row under it (its caption
    WHISPER_RESET_FORMAT, its button OPTIONS_RESET), the tooltip on the marker and the "// GtG" either side of
    it, the line shown when a whisper is too long, and the test button.
    The whispers' default text lives in Data/Message-Languages.lua, not here.
]]
L["SEND_MESSAGES_IN"] = "Envoyer les messages en"
L["SEND_MESSAGES_IN_DESCRIPTION"] =
	"Définit la langue dans laquelle Good to Go écrit quand il chuchote aux autres joueurs. Choisir une autre langue met son texte par défaut à la place, sauf si vous avez écrit le vôtre."
L["WHISPER_TEXT"] = "Message chuchoté"
-- TRANSLATORS: the caption of a whisper's Reset row; %s is that whisper's caption ("Reset Whisper Message").
L["WHISPER_RESET_FORMAT"] = "Réinitialiser %s"
L["WHISPER_TEXT_RESET_DESCRIPTION"] = "Remet ce chuchotement au texte par défaut dans la langue d'envoi."
L["WHISPER_SIGN_OFF_DESCRIPTION"] =
	"Ajouté à chaque chuchotement envoyé par Good to Go, pour que les autres joueurs sachent qu'il vient d'un add-on."
L["WHISPER_TOO_LONG"] = "Trop long, c'est donc le texte par défaut qui sera envoyé."
L["WHISPER_TEST"] = "M'envoyer un test"
L["WHISPER_TEST_DESCRIPTION"] = "Vous chuchote l'exemple, pour que vous le voyiez exactement comme les autres joueurs."

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/gtg"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Ouvre l'interface des options de cet add-on."
L["RESTOCKER_COMMAND"] = "/restock"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Ouvre votre liste de réapprovisionnement."

L["OPTIONS_LEVEL_UP_INTRO"] =
	"Cet add-on a été créé par des joueurs qui aiment ce jeu et veulent le rendre aussi amusant que possible pour tout le monde. Nous ne demanderons jamais de dons. Notre vraie satisfaction, c'est de savoir que notre travail rend le jeu un peu meilleur pour vous. Si c'est le cas, nous serions ravis de le savoir !"
L["OPTIONS_LEVEL_UP_WAYS"] = "Voici quelques façons de nous aider à toucher plus de joueurs."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Donnez votre avis : Vous avez trouvé un bug ou vous avez une idée ? Dites-le-nous sur Discord. Vos retours nous aident à améliorer l'add-on, et les pull requests sont toujours les bienvenues."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Parlez-en à un ami : Vous connaissez quelqu'un qui pourrait aimer cet add-on ? Parlez-lui-en. Le bouche-à-oreille aide plus de joueurs à découvrir de bons add-ons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favori sur CurseForge : Ouvrez le lien CurseForge ci-dessous, connectez-vous et cliquez sur l'étoile sous le bouton Download. Les favoris aident plus de joueurs à découvrir l'add-on."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star sur GitHub : Ouvrez le lien GitHub ci-dessous, connectez-vous et cliquez sur Star en haut à droite. Les étoiles aident le projet à accéder à davantage d'outils gratuits pour les développeurs."

L["OPTIONS_FEEDBACK"] = "Commentaires et assistance"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Liens de commentaires et d'assistance"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Pour copier un lien, cliquez dans sa case, puis appuyez sur Ctrl+A et Ctrl+C."
L["OPTIONS_VERSION"] = "Version %s"

--[[
    Consumable Macros panel. TAB_CONSUMABLE_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's headerless Enable Consumable Macros toggle; Enable
    Macro Names on Buttons sits under Action Bars at the foot of the page.
]]
L["TAB_CONSUMABLE_MACROS"] = "Macros de consommables"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Good to Go crée une macro par consommable et la tient à jour au fil des changements dans vos sacs, pour que le bouton de votre barre aille toujours chercher le meilleur objet que vous transportez. Choisissez ci-dessous les macros à créer ; les réglages de chacune se trouvent sur sa propre page, sous celle-ci."

-- Action Bars, at the foot of the Consumable Macros page: Macro Names on Buttons
L["OPTIONS_ACTION_BARS_HEADER"] = "Barres d'action"
L["OPTIONS_MACRO_NAMES"] = "Activer les noms de macro sur les boutons"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Affiche le nom des macros sur les boutons de vos barres d'action, que Good to Go masque par défaut."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Macros à créer"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Choisissez les macros que Good to Go crée et gère. En désactiver une la supprime aussi. Elles se trouvent dans l'onglet Macros générales de la fenêtre des macros, prêtes à être glissées sur vos barres d'action."
L["OPTIONS_MACROS_WINDOW"] = "Fenêtre des macros"
L["OPTIONS_OPEN"] = "Ouvrir"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"Ouvre la fenêtre des macros du jeu sur son onglet Macros générales, où se trouvent ces macros."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "Crée et gère cette macro, et la supprime quand la case est décochée."

--[[
    Food & Drinks, the page under Consumable Macros (Options-Food-Drinks.lua).
    OPTIONS_FOOD_WATER_HEADER is its label in the settings tree and the end of
    its title. Its sections: Which Food Comes First (Use Conjured Food & Water
    First, Use Restock List Food & Water Last, Eat Buff Food When Missing Well
    Fed, Eat Buff Food When Already Well Fed), then the class and race options
    that change how you eat and drink.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Nourriture et boissons"
L["OPTIONS_FOOD_DRINKS_DESCRIPTION"] =
	"Vos macros Nourriture et Eau mangent et boivent le meilleur de ce que vous transportez. Ces options changent ce qui compte comme le meilleur, et la façon dont vous mangez et buvez. La nourriture à amélioration et les parchemins, utilisés pour leurs améliorations, ont leurs propres pages sous Corvée d'améliorations. En tant que mage, un clic droit en invoque davantage ; ciblez un joueur de niveau inférieur pour invoquer à son niveau."
L["OPTIONS_FOOD_ORDER_HEADER"] = "Quelle nourriture passe en premier"
L["OPTIONS_FOOD_ORDER_DESCRIPTION"] =
	"Entre deux nourritures ou boissons, vos macros utilisent celle qui rend le plus. Ces options changent cet ordre."

--[[
    Eat Buff Food When Missing Well Fed and Eat Buff Food When Already Well
    Fed, last under Which Food Comes First, and in Buff Duty's Buff Food
    flyout. %s in their hover text is the client's name for the Well Fed buff.
]]
L["OPTIONS_BUFF_FOOD_WHEN_MISSING"] = "Manger de la nourriture à amélioration sans être Bien nourri"
L["OPTIONS_BUFF_FOOD_WHEN_MISSING_DESCRIPTION_FORMAT"] =
	"Votre macro Nourriture mange la nourriture à amélioration avant tout le reste tant que vous n'avez pas \"%s\", si bien que manger pour vous soigner vous donne aussi l'amélioration. Désactivé, elle est gardée pour que la Corvée d'améliorations la propose, sauf si c'est tout ce que vous avez."
L["OPTIONS_BUFF_FOOD_WHEN_FED"] = "Manger de la nourriture à amélioration même déjà Bien nourri"
L["OPTIONS_BUFF_FOOD_AS_FOOD_DESCRIPTION_FORMAT"] =
	"Tant que vous avez \"%s\", vos macros Nourriture et Eau traitent la nourriture à amélioration comme n'importe quelle nourriture et mangent ce qui rend le plus. Désactivé, elle est gardée jusqu'à ce que l'amélioration vous manque, sauf si c'est tout ce que vous avez."

-- The Protection scroll type's label on Buff Duty's Scrolls page. The other five use the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME).
L["OPTIONS_SCROLL_PROTECTION"] = "Protection"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = 'Inclut "%s" lors de la vérification des améliorations manquantes.'

-- Use Conjured Food & Water First, the first option under Which Food Comes First.
L["OPTIONS_CONJURED_FIRST"] = "Utiliser d'abord la nourriture et l'eau invoquées"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION_FORMAT"] =
	"Vos macros Nourriture et Eau utilisent la nourriture et l'eau invoquées avant tout le reste, même si un objet de vos sacs rend davantage, car elles ne coûtent rien et disparaissent peu après la déconnexion. Tant que vous n'avez pas \"%s\", votre macro Nourriture mange d'abord la nourriture à amélioration si l'option \"Manger de la nourriture à amélioration sans être Bien nourri\" est cochée."
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Détermine à quels niveaux la nourriture et l'eau invoquées passent en premier. Choisissez tout niveau, seulement en montant en niveau ou seulement au niveau maximum. Les cases ci-dessous déterminent dans quels groupes."

-- Use Restock List Food & Water Last, the second option under Which Food Comes First.
L["OPTIONS_RESTOCK_LAST"] = "Utiliser en dernier la nourriture et l'eau de la liste de réapprovisionnement"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Entre deux nourritures ou boissons qui rendent la même quantité, vos macros Nourriture et Eau utilisent celle qui n'est pas sur votre liste de réapprovisionnement, et gardent pour plus tard ce qu'achète le Restocker."

--[[
    The pages under Consumable Macros for the smaller macro families
    (Options-Potions-Mana-Gems.lua and its neighbors): each TAB_* is its label in the settings tree
    and the end of its title, and each *_DESCRIPTION the intro under it.
    Explosives takes OPTIONS_EXPLOSIVES_HEADER.
]]
L["TAB_POTIONS_MANA_GEMS"] = "Potions et gemmes de mana"
L["OPTIONS_POTIONS_MANA_GEMS_DESCRIPTION"] =
	"Vos macros de Potion de soins, de Potion de mana et de Gemme de mana utilisent le meilleur de ce que vous transportez, avec deux objets de secours quand il vient à manquer. Lors d'un long combat, l'icône peut afficher le mauvais objet, mais un clic utilise toujours le meilleur de vos sacs."
L["TAB_BANDAGES"] = "Bandages"
L["OPTIONS_BANDAGES_DESCRIPTION"] =
	"Votre macro Bandage utilise le bandage qui soigne le plus parmi ceux que votre compétence de Secourisme permet."
-- The Bandages page's line under its description, pointing at the settings that change the Bandage macro.
L["OPTIONS_BANDAGES_SUMMARY"] = "Pour garder un bandage hors de la macro, ajoutez-le à la liste d'exclusion."
-- Follows it on WoW Forever, the one game with the spell.
L["OPTIONS_BANDAGES_RAPID_REGENERATION"] =
	"Le choix de Régénération rapide des trolls se trouve sur la page Nourriture et boissons."
L["TAB_HEALTHSTONE"] = "Pierre de soins"
L["OPTIONS_HEALTHSTONE_DESCRIPTION"] =
	"Votre macro Pierre de soins utilise votre meilleure pierre de soins, avec des pierres de secours. Pour un démoniste, le clic droit en crée une et le clic milieu crée un Puits des âmes, si vous le connaissez. Ciblez un joueur de niveau inférieur pour en créer une à son niveau."

-- Health Potions, the first section on Potions & Mana Gems.
L["OPTIONS_HEALING_POTIONS_HEADER"] = "Potions de soins"
L["OPTIONS_POTIONS_USE_FOOD"] = "Utiliser la nourriture dans la macro de Potion de soins hors combat"
L["OPTIONS_POTIONS_USE_FOOD_DESCRIPTION"] =
	"Hors combat, votre macro de Potion de soins vous fait manger votre meilleure nourriture. En combat, elle utilise vos potions comme avant. La nourriture pour familier et l'invocation restent dans la macro Nourriture."
-- Include Potions with Side Effects: the checkbox in both sections, each with its own description.
L["OPTIONS_POTIONS_SIDE_EFFECTS"] = "Inclure les potions à effets secondaires"
L["OPTIONS_HEALTH_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permet à votre macro de Potion de soins d'utiliser des potions avec un inconvénient, comme des potions de soins qui vous blessent ensuite peu à peu. Désactivé, elle les laisse de côté."

-- Mana Potions, the second section on Potions & Mana Gems.
L["OPTIONS_MANA_POTIONS_HEADER"] = "Potions de mana"
-- The two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_INCLUDE_MANA_RUNES"] = "Ajouter les runes et autres objets de mana à la macro Gemme de mana"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Intègre %s, %s, ainsi que tout autre objet de mana qui partage le temps de recharge des Gemmes de mana, au classement de vos Gemmes de mana, pour que la macro Gemme de mana utilise l'un d'eux quand c'est votre meilleure option ou quand vous n'avez plus de gemmes."
L["OPTIONS_POTIONS_USE_WATER"] = "Utiliser l'eau dans la macro de Potion de mana hors combat"
L["OPTIONS_POTIONS_USE_WATER_DESCRIPTION"] =
	"Hors combat, votre macro de Potion de mana vous fait boire votre meilleure eau. En combat, elle utilise vos potions comme avant. L'invocation reste dans la macro Eau."
L["OPTIONS_MANA_POTIONS_SIDE_EFFECTS_DESCRIPTION"] =
	"Permet à votre macro de Potion de mana d'utiliser des potions avec un inconvénient, comme celles aux effets secondaires aléatoires. Désactivé, elle les laisse de côté."

-- Combine Healthstones, on the Healthstone page.
L["OPTIONS_COMBINE_HEALTHSTONES"] = "Combiner les Pierres de soins dans la macro de Potion de soins"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Ajoute votre meilleure Pierre de soins à la fin de la macro de Potion de soins, de sorte qu'une seule pression utilise une potion et une Pierre de soins."

-- Refresh Food Buffs Under, after the buff food rows on Food & Drinks: "Refresh Under", as Buff Duty names its timing.
L["OPTIONS_REAPPLY"] = "Renouveler les améliorations de nourriture sous"
L["OPTIONS_REAPPLY_DESCRIPTION_FORMAT"] =
	'Considère comme expirés "%s" et l\'amélioration de nourriture de votre familier quand il leur reste moins de temps que votre seuil, afin que vos macros en proposent une nouvelle avant le combat.'
--[[
    Threshold dropdown, beside the Refresh Food Buffs Under toggle, whose label
    carries the "under", so the values are plain durations.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Définit à quel point une amélioration peut être proche d'expirer avant que vos macros en proposent une nouvelle."
L["REAPPLY_THRESHOLD_ONE"] = "1 minute"
L["REAPPLY_THRESHOLD_MANY"] = "%d minutes"

-- Pet Food Buffs, in the Hunter section on Class Macros. OPTIONS_PET_HEADER names the feature in its When to Use hover text.
L["OPTIONS_PET_HEADER"] = "Améliorations de nourriture pour familier"
-- The summary line under Class Macros' Hunter header.
L["OPTIONS_CLASS_MACROS_HUNTER_SUMMARY"] = "Gardez votre familier bien nourri grâce à votre macro Nourriture."
L["OPTIONS_USE_PET_BUFFS"] = "Utiliser les améliorations de nourriture pour familier"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	"Ajoute de la nourriture pour familier à votre macro Nourriture quand votre familier n'a pas l'amélioration \"%s\", sauf en arène."
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Types de nourriture pour familier à vérifier"
-- Avoid Crafting Reagents, in the Hunter section on Class Macros where only Feed Pet's row shows (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_CLASS_MACROS_HUNTER_FEED_PET_SUMMARY"] = "Choisissez ce que Nourrir le familier donne à votre familier."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Éviter les composants d'artisanat"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	"Nourrir le familier ignore la viande et le poisson utilisés en cuisine ou en artisanat."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"Nourrir le familier ignore la viande et le poisson utilisés en cuisine ou en artisanat, comme %s et %s."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Explosifs"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"Un clic déclenche l'explosif juste à vos pieds, idéal quand votre cible est au corps à corps. Votre autre clic le lance comme d'habitude."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Attribution des clics"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Détermine quel clic lance l'explosif et lequel le déclenche à vos pieds."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "Clic gauche : @player"
L["EXPLOSIVES_MODE_TOSS"] = "Clic gauche : lancer"

--[[
    Fishing Lure (Options-Fishing-Lure.lua): TAB_FISHING_LURE is its label in the settings tree and the end of
    its title.
]]
L["TAB_FISHING_LURE"] = "Appât de pêche"
L["OPTIONS_FISHING_LURE_DESCRIPTION"] =
	"Chaque appui fait l'étape suivante qui vous manque. Il met votre équipement de pêche, mange de la nourriture de pêche, puis applique votre meilleur appât."
-- The page's three section headers.
L["OPTIONS_FISHING_HEADER_GEAR"] = "Équipement"
L["OPTIONS_FISHING_HEADER_FOOD"] = "Nourriture"
L["OPTIONS_FISHING_HEADER_LURES"] = "Appâts"
L["OPTIONS_FISHING_EQUIP_POLE"] = "Équiper une canne à pêche"
L["OPTIONS_FISHING_EQUIP_POLE_DESCRIPTION"] =
	"Équipe la meilleure canne à pêche de vos sacs que votre compétence de Pêche permet, si elle surpasse celle en main."
L["OPTIONS_FISHING_EQUIP_PANTS"] = "Équiper un pantalon"
L["OPTIONS_FISHING_EQUIP_PANTS_DESCRIPTION"] =
	"Équipe le meilleur pantalon de pêche de vos sacs que vous pouvez porter, s'il surpasse celui que vous portez."
L["OPTIONS_FISHING_EQUIP_HAT"] = "Équiper un chapeau"
L["OPTIONS_FISHING_EQUIP_HAT_DESCRIPTION"] =
	"Équipe le meilleur chapeau de pêche de vos sacs que vous pouvez porter, s'il surpasse celui que vous portez."
L["OPTIONS_FISHING_EQUIP_BOOTS"] = "Équiper des bottes"
L["OPTIONS_FISHING_EQUIP_BOOTS_DESCRIPTION"] =
	"Équipe les meilleures bottes de pêche de vos sacs que vous pouvez porter, si elles surpassent celles que vous portez."
L["OPTIONS_FISHING_EQUIP_GLOVES"] = "Équiper des gants"
L["OPTIONS_FISHING_EQUIP_GLOVES_DESCRIPTION"] = "Équipe des gants de vos sacs portant un enchantement de Pêche."
L["OPTIONS_FISHING_USE_FOOD"] = "Manger de la nourriture de pêche si son bonus manque"
L["OPTIONS_FISHING_USE_FOOD_DESCRIPTION"] =
	"Mange la meilleure nourriture de pêche de vos sacs quand son bonus de Pêche de Bien nourri vous manque."
L["OPTIONS_FISHING_USE_LURE"] = "Utiliser le meilleur appât"
L["OPTIONS_FISHING_USE_LURE_DESCRIPTION"] =
	"Pose sur votre canne à pêche le meilleur appât que votre compétence de Pêche permet quand elle n'en a aucun."

--[[
    Class Macros panel (Options-Class-Macros.lua), nested under Consumable Macros. TAB_CLASS_MACROS
    is its label in the settings tree and the end of its title; OPTIONS_CLASS_MACROS_DESCRIPTION is the
    intro beneath it. The class and race headers below also head Food & Drinks' racial sections.
]]
L["TAB_CLASS_MACROS"] = "Macros de classe"
L["OPTIONS_CLASS_MACROS_DESCRIPTION"] =
	"Options des macros que seules certaines classes utilisent. Activez Nourrir le familier, Pierre d'âme et Poisons dans Macros de consommables. La section de chaque classe s'affiche sur tous les personnages."

-- The class and race sections' headers; %s is the client's name for the class or race.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Options de classe : %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Options raciales : %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Nécessite l'add-on DruidMacroHelper. Activé, vos macros de Potion de soins, de Potion de mana et de Pierre de soins vous font quitter votre forme par powershifting, utilisent l'objet et vous remettent en Forme d'ours ou en Forme de félin, selon ce que vous choisissez à côté de la case."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Utiliser DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Vos macros de Potion de soins, Potion de mana et Pierre de soins vous font quitter votre forme, utilisent l'objet et vous y remettent. Nécessite DruidMacroHelper."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Détermine la forme dans laquelle vos macros de powershifting vous ramènent après l'utilisation de l'objet."
L["DRUID_FORM_BEAR"] = "Retour en ours"
L["DRUID_FORM_CAT"] = "Retour en félin"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Garde la macro Poisons chargée avec le meilleur rang utilisable de chaque type de poison. Clic gauche pour la main gauche, clic droit pour la main droite ; les poisons existants sont remplacés automatiquement."
L["OPTIONS_POISON_MAIN_HAND"] = "Type de poison de main droite"
L["OPTIONS_POISON_OFF_HAND"] = "Type de poison de main gauche"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Détermine le poison que votre macro Poisons applique à votre main droite lors d'un clic droit."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Détermine le poison que votre macro Poisons applique à votre main gauche lors d'un clic gauche."
-- The summary line under Food & Drinks' Rogue header.
L["OPTIONS_FOOD_DRINKS_ROGUE_SUMMARY"] =
	"Passez en camouflage en vous asseyant pour manger, afin de vous reposer sans être vu."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating and
    drinking toggles. In both hover texts %s is the client's name for the
    spell the macro appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Activer le camouflage en mangeant"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "Vous lancez %s en vous asseyant pour manger."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Activer le camouflage en buvant"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "Vous lancez %s en vous asseyant pour boire."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Choisissez-en un. Vous pouvez manger et boire en même temps, mais manger ou boire après vous être camouflé rompra le camouflage."

--[[
    Forsaken, headed with the client's name for the race (Undead). In the
    five texts below, %s is the client's name for Cannibalize. Drinking shows
    only where Cannibalize restores mana.
]]
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"Ciblez un humanoïde ou un mort-vivant que vous avez tué et votre macro lance %s tant que le sort est prêt, ce qui économise votre nourriture et votre boisson. Si elle ne peut pas (le cadavre est hors de portée ou le sort est en recharge), elle mange ou boit comme d'habitude."
L["OPTIONS_CANNIBALIZE_EATING"] = "Utiliser %s au lieu de manger"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"Tant que votre cible est un cadavre sur lequel %s fonctionne et que le sort est prêt, votre macro Nourriture le lance au lieu de manger. Sinon, elle mange comme d'habitude."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "Utiliser %s au lieu de boire"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"Tant que votre cible est un cadavre sur lequel %s fonctionne et que le sort est prêt, votre macro Eau le lance au lieu de boire. Sinon, elle boit comme d'habitude. Les boissons à amélioration restent prioritaires."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s vous soigne même en combat, où l'on ne peut pas manger. Votre macro Nourriture peut le lancer en combat, et votre macro Bandage hors combat, ce qui économise vos bandages."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "Utiliser %s au lieu de manger en combat"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"En combat, où l'on ne peut pas manger, votre macro Nourriture lance %s à la place. Hors combat, elle mange comme d'habitude."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "Utiliser %s au lieu d'un bandage hors combat"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"Hors combat, tant que %s est disponible, votre macro Bandage le lance à la place, ce qui économise vos bandages. En recharge, ou en combat, elle utilise un bandage comme d'habitude."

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
L["TAB_IGNORE_LIST"] = "Liste d'exclusion"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Les objets ignorés ne sont jamais choisis par aucune macro. Nourriture, eau, potions, tout. La liste globale couvre tous les personnages ; celle d'un personnage ne couvre que lui. Faites un clic droit sur le bouton de la minicarte pour ignorer votre meilleure nourriture du moment."
L["OPTIONS_IGNORE_GLOBAL"] = "Globale"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	"Déplace cet objet vers la liste globale, afin qu'il soit ignoré sur tous les personnages."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Ajouter depuis les sacs"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Choisissez n'importe quel objet que vous transportez. Les sacs se ferment à l'ouverture de l'interface des options, ceci remplace donc le glisser-déposer d'un objet ici."
L["OPTIONS_IGNORE_ADD_ID"] = "Ajouter par ID d'objet"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Saisissez un ID d'objet, ou faites Maj + Clic gauche sur un lien d'objet dans le chat pendant que ce champ est actif."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"Saisissez un ID d'objet, ou faites Maj + Clic gauche sur un lien d'objet dans le chat."
L["OPTIONS_IGNORE_REMOVE"] = "Retirer"
L["OPTIONS_IGNORE_EMPTY"] = "Cette liste est vide."
L["OPTIONS_IGNORE_CLEAR"] = "Vider la liste"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Retire tous les objets de cette liste. Un personnage dont la liste est vide disparaît de la liste de gauche, sauf s'il s'agit de celui que vous jouez."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "Retirer tous les objets de cette liste ? Cette action est irréversible."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Chargement de l'ID : %d"
-- %d is how many of an item you carry, after its name in a menu ("x12").
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Garde vos sacs approvisionnés grâce à votre liste de réapprovisionnement, en achetant chez les marchands et en déplaçant automatiquement les objets entre vos sacs et la banque. Tapez %s pour ouvrir la liste."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Ouvrir à la banque"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] =
	"Ouvre votre liste de réapprovisionnement quand vous vous rendez à la banque."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Ouvrir chez le marchand"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] =
	"Ouvre votre liste de réapprovisionnement quand vous vous rendez chez un marchand."
-- The header over the three reminder rows below, which follow the Gold Reserve section on the page, and its description.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Rappels"
L["OPTIONS_RESTOCKER_REMINDERS_DESCRIPTION"] =
	"Choisissez quand être prévenu qu'il vous manque des objets de votre liste de réapprovisionnement."
-- Low Means Under, the dropdown above the three reminders: the share of a row's amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "Stock bas sous"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Un objet est en stock bas quand vous en avez moins que cette part de la quantité demandée par votre liste de réapprovisionnement, et épuisé quand vous n'en avez plus. Au-dessus, il n'est pas mentionné."
L["OPTIONS_RESTOCKER_REMIND"] = "Activer les rappels de réapprovisionnement en ville"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Affiche un rappel dans le chat quand un objet de votre liste de réapprovisionnement est en stock bas ou épuisé et que vous arrivez dans une ville ou un village, ou que vous vous y trouvez déjà à la connexion."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "Activer les rappels de réapprovisionnement chez le marchand"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Signale ce qui est encore en stock bas ou épuisé quand vous fermez une fenêtre de marchand."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Activer les rappels de réapprovisionnement à la banque"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Signale ce qui est encore en stock bas ou épuisé quand vous fermez la banque."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text. HEADER
    and SECTION_DESCRIPTION head its section, and HEADER is also the
    dropdown's hover title.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE_HEADER"] = "Réserve d'or"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_SECTION_DESCRIPTION"] =
	"Mettez de côté de l'or que les achats chez les marchands ne dépensent jamais."
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Activer la réserve d'or"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] =
	"Le réapprovisionnement ne dépense jamais l'or que vous mettez de côté ici."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] =
	"Définit la quantité d'or que le réapprovisionnement vous laisse toujours."

--[[
    Substitute Food: at a merchant without a food on the Restock List, one
    popup offers a food it does sell (Restocker-Substitute-Food.lua). In
    QUESTION the first %s is the missing foods joined with "or", the second
    the substitute and its count as RESTOCKER_PURCHASED_ITEM writes it. HEADER
    and SECTION_DESCRIPTION head its section on the Restocker page.
]]
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_HEADER"] = "Nourriture de remplacement"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_SECTION_DESCRIPTION"] =
	"Si un marchand ne vend pas une nourriture de votre liste de réapprovisionnement, en propose une qu'il vend et qui soigne autant."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD"] = "Proposer une substitution"
-- The switch's dropdown: how few of the missing food the bags hold before it asks. %d is the count.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER"] = "S'il en reste moins de %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_UNDER_ONE"] = "S'il en reste moins de %d"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_THRESHOLD_DESCRIPTION"] =
	"Ne demande que si vous portez moins que ce nombre de la nourriture manquante."
-- The child switch under it: buy the substitute without the popup.
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO"] = "Toujours acheter les substituts"
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_AUTO_DESCRIPTION"] = "Achète la nourriture de remplacement sans demander."
L["OPTIONS_RESTOCKER_SUBSTITUTE_FOOD_DESCRIPTION"] =
	"Demande s'il faut acheter une autre nourriture qui soigne autant quand un marchand ne vend pas celle de votre liste de réapprovisionnement."
L["RESTOCKER_SUBSTITUTE_FOOD_QUESTION"] = "Ce marchand ne vend pas %s.\n\nAcheter %s à la place ?"
L["RESTOCKER_SUBSTITUTE_FOOD_BUY"] = "Acheter"
L["RESTOCKER_SUBSTITUTE_FOOD_NOT_NOW"] = "Pas maintenant"
-- The popup's gray line under its two switches: where else they live.
L["RESTOCKER_SUBSTITUTE_FOOD_ALSO_IN_OPTIONS"] = "Aussi dans Options > Add-ons > Good to Go > Restocker."

--[[
    Ammo Check: arrows on the Restock List with a gun equipped, or bullets with
    a bow or crossbow (Restocker-Ammo-Check.lua). In TO_BULLETS and TO_ARROWS %s
    is the ranged weapon's link. The gray hint under the separator says what
    Switch does where the player stands: BUYS_HERE's %s is the ammo and its
    count as RESTOCKER_PURCHASED_ITEM writes it; BANK's first %s is the old
    ammo, its second the ammo taken out; LATER's %s is the old ammo.
]]
L["RESTOCKER_AMMO_CHECK_HEADER"] = "Vérification des munitions"
L["RESTOCKER_AMMO_CHECK_TO_BULLETS"] = "Vous avez équipé %s.\n\nVoulez-vous remplacer les flèches par des balles ?"
L["RESTOCKER_AMMO_CHECK_TO_ARROWS"] = "Vous avez équipé %s.\n\nVoulez-vous remplacer les balles par des flèches ?"
L["RESTOCKER_AMMO_CHECK_SWITCH"] = "Changer"
L["RESTOCKER_AMMO_CHECK_KEEP_ARROWS"] = "Garder les flèches"
L["RESTOCKER_AMMO_CHECK_KEEP_BULLETS"] = "Garder les balles"
L["RESTOCKER_AMMO_CHECK_BUYS_HERE"] = "Changer achète %s ici."
L["RESTOCKER_AMMO_CHECK_NOT_SOLD_HERE"] =
	"Ce marchand n'en vend pas. Changer les achète chez le prochain marchand qui en vend."
L["RESTOCKER_AMMO_CHECK_BANK"] = "Changer range %s à la banque et en sort %s si vous en avez là-bas."
L["RESTOCKER_AMMO_CHECK_LATER"] = "Changer rangera %s à votre prochaine visite à la banque."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item it counted (out, then low), showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown under each reminder,
    beside its How Much to Say caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Détermine si le rappel tient en une seule ligne ou ajoute une ligne pour chaque objet en stock bas ou épuisé."
L["OPTIONS_RESTOCKER_REMIND_MODE_CAPTION"] = "Niveau de détail"
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Simple"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Détaillé"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Jouer un son"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Joue une alerte en même temps que le rappel, pour quand le chat est chargé."
L["OPTIONS_SOUND_PREVIEW_DESCRIPTION"] = "Jouez ce son maintenant, que le son soit activé ou non."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Fenêtre de la liste de réapprovisionnement"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "Choisissez quand votre liste de réapprovisionnement s'ouvre d'elle-même."
L["RESTOCKER_RESET_LIST_POSITION"] = "Position de la liste de réapprovisionnement"
L["RESTOCKER_RESET_STAPLES_POSITION"] = "Position des Produits de base"

--[[
    The Inventory Report's page, named by the report's own title
    (INVENTORY_REPORT_TITLE, in the Inventory Report section above): its
    description. Its switch is SWITCH_INVENTORY_REPORT, under Features.
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Affiche dans l'infobulle d'un objet combien vous en possédez, sur l'ensemble de vos personnages de ce royaume. Connectez-vous avec un personnage pour ajouter ses sacs. Ouvrez une fois sa banque et sa boîte aux lettres pour les ajouter aussi."
-- The other characters the Inventory Report remembers, each with a remove icon (REMOVE_CHARACTER).
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Personnages enregistrés"

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Rapport de préparation"
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Quand un appel commence, et quand vous entrez dans un donjon ou un raid, affiche une liste privée de ce qu'il reste à corriger, et ne dit rien du tout quand vous êtes prêt."

--[[
    The reset button at the foot of the page. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.
]]
L["OPTIONS_READINESS_RESET"] = "Réinitialiser les réglages du rapport de préparation"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Remet chaque case à cocher et les deux seuils de cette page à leurs valeurs par défaut."
L["OPTIONS_READINESS_RESET_CONFIRM"] =
	"Réinitialiser tous les réglages du rapport de préparation à leurs valeurs par défaut ?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Améliorations manquantes"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Objets manquants"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Personnage"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "Les améliorations à avoir sur vous avant le combat."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] =
	"Les consommables à avoir sur vous, et l'équipement qui mérite une réparation."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "Les réglages de votre personnage faciles à oublier."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Signale un flacon manquant. Un flacon, ou un élixir de bataille et un élixir du gardien, compte comme couvert."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] = "Signale l'absence de l'amélioration \"%s\"."
L["OPTIONS_READINESS_PET_FOOD_BUFF_DESCRIPTION_FORMAT"] =
	"Signale l'absence de l'amélioration \"%s\" sur votre familier. Nécessite que Utiliser les améliorations de nourriture pour familier soit activé sur la page Macros de classe, et un familier présent."
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"Signale les améliorations de parchemins manquantes, pour les types de parchemins cochés sur la page Parchemins de la Corvée d'améliorations."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Signale quand aucun membre de votre groupe n'a de Pierre d'âme active ; une pierre dans un sac ne compte pas. Signalé uniquement à un démoniste capable d'en créer une."
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Signale une arme en main droite sans enchantement temporaire. Tout enchantement compte, et rien n'est signalé quand il y a un chaman dans votre groupe."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Signale une arme en main gauche sans enchantement temporaire. Tout enchantement compte. Une pierre, une huile, un poison ou une amélioration d'arme de chaman font tous l'affaire."
-- WoW Forever, where an imbue sits beside an oil or stone (ns.WEAPON_ENCHANTS_STACK).
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_STACKED"] =
	"Signale une arme en main droite à laquelle il manque un enchantement temporaire. Les voleurs et les chamans en ont besoin de deux, un poison ou une imprégnation à côté d'une huile ou d'une pierre ; les autres, d'un seul, quel qu'il soit."
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION_STACKED"] =
	"Signale une arme en main gauche à laquelle il manque un enchantement temporaire. Les voleurs en ont besoin de deux, un poison à côté d'une huile ou d'une pierre ; les autres, d'un seul, quel qu'il soit."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Food & Drinks page has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "Expiration imminente"
L["OPTIONS_READINESS_EXPIRING_BUFFS_DESCRIPTION"] =
	"Nomme chaque amélioration sur vous qui est sur le point d'expirer, pas seulement celles que Good to Go applique. Ce seuil est distinct de Renouveler les améliorations de nourriture sous, sur la page Nourriture et boissons."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s minutes"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 minute"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Définit à quel point une amélioration doit être proche d'expirer pour que le rapport la nomme."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Signale quand vous ne portez aucune Pierre de soins. Signalé uniquement quand un démoniste de votre groupe peut vous en donner une, ou quand le démoniste, c'est vous."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Signale quand vous ne portez aucune Gemme de mana. Signalé uniquement à un mage capable d'en invoquer une."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Signale quand vous ne portez aucune potion de soins, car personne ne peut vous en passer une en plein combat."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Signale quand vous ne portez aucune potion de mana. Signalé uniquement quand vous jouez une classe qui utilise du mana."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	"Signale quand vous ne portez aucun bandage que votre compétence en %s vous permet d'utiliser."
L["OPTIONS_READINESS_DURABILITY"] = "Équipement endommagé"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Affiche le lien de chaque objet équipé dont la durabilité est inférieure à ce seuil, mesurée objet par objet pour qu'une seule arme cassée apparaisse quand même."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Définit jusqu'où la durabilité d'un objet doit baisser pour que le rapport en affiche le lien."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Spécialisation actuelle"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"Affiche votre répartition de talents, et les points que vous n'avez pas dépensés."
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "Avertit quand vous portez un marqueur JcJ."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Équipement hors combat porté"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Affiche le lien des objets équipés qui n'ont rien à faire dans un combat, comme l'équipement d'équitation ou de pêche."

--------------------------------------------------------------------------------
-- Rank Watch
--------------------------------------------------------------------------------

--[[
    Rank Watch tells a group member who cast a spell at a lower rank than they could have. Its whispers are the
    player's to word on the Rank Watch panel, with their default text in Data/Message-Languages.lua; its prints
    are fixed. Rank Sentinel is the standalone add-on Rank Watch replaces; its name stays as written in every
    locale.
]]
L["TAB_RANK_WATCH"] = "Veille des rangs"
L["OPTIONS_RANK_WATCH_DESCRIPTION"] =
	"Surveille votre groupe pour repérer les sorts lancés à un rang inférieur à celui que le lanceur pourrait avoir, et le prévient qu'un rang supérieur l'attend chez son maître. Un rang que le jeu abaisse de lui-même, comme une amélioration lancée sur un joueur de bas niveau, n'est jamais signalé."
--[[
    Printed at login, and when the switch is turned on, while the standalone add-on runs; also shown on the
    panel. Both %s are the standalone add-on's title.
]]
L["RANK_WATCH_STANDALONE"] =
	"%s fait la même chose que la Veille des rangs, donc Good to Go l'a désactivé. Rechargez l'interface pour changer ; d'ici là, seul %s chuchote."

-- A rank's number, where the client hasn't loaded the spell's own rank text yet.
L["RANK_WATCH_RANK"] = "Rang %d"

-- Printed when a group member whispers "Opt Out". %s is their name.
L["RANK_WATCH_OPT_OUT_ADDED"] =
	'%s vous a chuchoté "Opt Out", la Veille des rangs l\'ignore donc désormais. Pour annuler, ouvrez Options > Add-ons > Good to Go > Veille des rangs > Joueurs ignorés.'
-- Printed when you cast a low rank yourself. { the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF"] =
	"Vous avez lancé %s, et %s est disponible dès le niveau %d. Rendez visite à votre maître de classe ou mettez à jour vos barres d'action."
-- Printed when your own pet casts one. { the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_SELF_PET"] = "Votre familier %s a lancé %s, et %s lui est accessible dès le niveau %d."
L["RANK_WATCH_PRINT_SELF_DEMON"] = "Votre démon (%s) a lancé %s, et %s est disponible dès le niveau %d."
-- Printed when a group member casts one. { their name, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER"] = "%s a lancé %s, et %s lui est accessible dès le niveau %d."
-- A group member's pet. { the owner's name, the pet, the spell and rank, the higher spell and rank, its level }
L["RANK_WATCH_PRINT_OTHER_PET"] =
	"Le familier %2$s de %1$s a lancé %3$s, et %4$s lui est accessible dès le niveau %5$d."
L["RANK_WATCH_PRINT_OTHER_DEMON"] =
	"Le démon (%2$s) de %1$s a lancé %3$s, et %4$s est disponible dès le niveau %5$d."
-- Added after the print when another player's add-on whispers for the group. %s is that player's name.
L["RANK_WATCH_PRINT_WHISPERER"] = "%s lui enverra un chuchotement."

-- Features: the switch, also on the panel.
L["SWITCH_RANK_WATCH"] = "Activer la Veille des rangs"
L["SWITCH_RANK_WATCH_DESCRIPTION"] =
	"Vous prévient, et chuchote aux membres de votre groupe, quand quelqu'un lance un sort à un rang inférieur à celui qu'il pourrait avoir, pour qu'il sache qu'il doit passer voir son maître."

L["RANK_WATCH_MESSAGES_HEADER"] = "Notifications"
L["RANK_WATCH_MESSAGES_DESCRIPTION"] =
	"Comment la Veille des rangs prévient un joueur qu'il a lancé un rang inférieur."
L["RANK_WATCH_WHISPER"] = "Chuchoter aux membres du groupe"
L["RANK_WATCH_WHISPER_DESCRIPTION"] =
	"Chuchote au membre du groupe qui a lancé un rang inférieur. Quand plusieurs joueurs de votre groupe utilisent la Veille des rangs ou Rank Sentinel, un seul d'entre eux chuchote."
--[[
    The tip's whisper composer, under the whisper toggle: one box for the caster's own low rank, one for a
    hunter's pet, one for a warlock's demon.
    TRANSLATORS: keep {spell}, {level} and {pet} exactly as written; they are the tokens players type into the
    whisper. In the TOKENS lines each %s is a token, in the order shown, drawn in blue.
]]
L["RANK_WATCH_TIP_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote au membre du groupe qui a lancé un rang inférieur. {spell} devient le sort et le rang lancés, et {level} le niveau où un rang supérieur est disponible. Laissez vide pour n'envoyer aucun chuchotement."
L["RANK_WATCH_TIP_TOKENS"] = "Balises : %s le sort et le rang lancés, %s le niveau du rang supérieur"
L["RANK_WATCH_TIP_PET_MESSAGE"] = "Chuchotement du familier"
L["RANK_WATCH_TIP_PET_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote au chasseur dont le familier a lancé un rang inférieur. {pet} devient le nom du familier, {spell} le sort et le rang lancés, et {level} le niveau du familier où un rang supérieur est disponible. Laissez vide pour n'envoyer aucun chuchotement."
L["RANK_WATCH_TIP_PET_TOKENS"] =
	"Balises : %s le nom du familier, %s le sort et le rang, %s le niveau du familier pour le rang supérieur"
L["RANK_WATCH_TIP_DEMON_MESSAGE"] = "Chuchotement du démon"
L["RANK_WATCH_TIP_DEMON_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote au démoniste dont le démon a lancé un rang inférieur. {pet} devient le type de démon, comme diablotin, {spell} le sort et le rang lancés, et {level} le niveau où un rang supérieur est disponible. Laissez vide pour n'envoyer aucun chuchotement."
L["RANK_WATCH_TIP_DEMON_TOKENS"] =
	"Balises : %s le type de démon, %s le sort et le rang, %s le niveau du rang supérieur"
L["RANK_WATCH_PRINT"] = "Afficher les rangs inférieurs du groupe"
L["RANK_WATCH_PRINT_DESCRIPTION"] =
	"Affiche dans votre chat le rang inférieur lancé par un membre du groupe. Vos propres rangs inférieurs s'affichent toujours."
L["RANK_WATCH_GRACE_HEADER"] = "Délai de grâce"
L["RANK_WATCH_GRACE_DESCRIPTION"] =
	"Un nouveau rang n'est signalé qu'une fois que le lanceur a dépassé son niveau d'autant de niveaux, pour que personne n'entende parler d'un rang qu'il vient tout juste d'atteindre et n'a pas encore eu le temps d'apprendre."
L["RANK_WATCH_GRACE_MAX_LEVEL"] = "Délai de grâce au niveau maximum"
L["RANK_WATCH_GRACE_MAX_LEVEL_DESCRIPTION"] =
	"Pour un personnage au niveau maximum, laisse de côté tout rang appris à ce nombre de niveaux du maximum, ou moins. À 0, chaque rang qu'il pourrait avoir est signalé."
L["RANK_WATCH_GRACE_LEVELING"] = "Délai de grâce en montant en niveau"
L["RANK_WATCH_GRACE_LEVELING_DESCRIPTION"] =
	"Pour un personnage qui monte encore en niveau, laisse de côté tout rang appris à ce nombre de niveaux du sien ou moins, pour lui laisser le temps d'aller voir un maître."
-- The grace period dropdowns' choices: 1, then 0 and 2 to 5.
L["RANK_WATCH_GRACE_LEVEL"] = "1 niveau"
L["RANK_WATCH_GRACE_LEVELS"] = "%d niveaux"

--[[
    The opt-out whispers' composer, under the tip's, while Whisper Group Members is on: the offer sent with a
    player's second tip in a session, and the reply to a group member who whispers "Opt Out" back.
    TRANSLATORS: keep "Opt Out" in English; it is the words a player whispers back, and Good to Go listens for
    exactly those.
]]
L["RANK_WATCH_OPT_OUT_MESSAGE"] = "Offre de désinscription"
L["RANK_WATCH_OPT_OUT_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote juste après le deuxième conseil de rang d'un joueur au cours d'une session. Dites-lui de répondre \"Opt Out\". Laissez vide pour n'envoyer aucune offre."
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE"] = "Réponse de désinscription"
L["RANK_WATCH_OPT_OUT_DONE_MESSAGE_DESCRIPTION"] =
	'Définit ce que Good to Go répond en chuchotant au membre du groupe qui chuchote "Opt Out". Laissez vide pour n\'envoyer aucune réponse.'
-- %s is the command /gtg ignore, drawn in blue.
L["RANK_WATCH_OPT_OUT_DESCRIPTION"] =
	"La deuxième fois que la Veille des rangs chuchote à quelqu'un au cours d'une session, elle lui explique ensuite comment se désinscrire. S'il vous chuchote \"Opt Out\" pendant qu'il est dans votre groupe, il rejoint les Joueurs ignorés, vous lui répondez pour confirmer et il n'entend plus jamais parler de rangs de votre part. Pour laisser vous-même quelqu'un tranquille, ciblez-le et tapez %s."
--[[
    Who whispers for your group: a silver line under Whisper Group Members. %s is one of the three answers
    below, RANK_WATCH_WHISPERER_SELF, _OTHER or _NONE.
]]
L["RANK_WATCH_WHO_WHISPERS_FORMAT"] = "Qui chuchote pour votre groupe en ce moment ? %s"
L["RANK_WATCH_WHISPERER_SELF"] = "Vous."
-- %s is the player whose Rank Watch or Rank Sentinel whispers for the group.
L["RANK_WATCH_WHISPERER_OTHER"] = "%s, vous ne voyez donc que le message dans le chat."
L["RANK_WATCH_WHISPERER_NONE"] = "Personne. Chuchoter aux membres du groupe est désactivé."

--[[
    Ability Alerts While Leveling: the panel for the level-up prints (LEVEL_UP_SPELLS and the rest), its own
    page right after Enhanced Spellbook. RANK_WATCH_LEVEL_UP_HEADER is its name in the settings tree, the page title and the
    mini-map menu; its switch is SWITCH_ABILITY_ALERTS, also in the root panel's Features section.
]]
L["RANK_WATCH_LEVEL_UP_HEADER"] = "Alertes de compétences en montant de niveau"
L["ABILITY_ALERTS_DESCRIPTION"] =
	"Quand vous montez de niveau, le chat liste les nouvelles compétences que vous pouvez apprendre, auprès de votre maître ou par une quête de classe, chacune sous forme de lien à survoler."
L["SWITCH_ABILITY_ALERTS"] = "Activer les alertes de compétences en montant de niveau"
L["SWITCH_ABILITY_ALERTS_DESCRIPTION"] =
	"Quand vous montez de niveau, liste dans le chat les nouvelles compétences que vous pouvez apprendre, auprès de votre maître ou par une quête de classe."
L["RANK_WATCH_LEVEL_UP_PAST"] = "Inclure les compétences manquées"
L["RANK_WATCH_LEVEL_UP_PAST_DESCRIPTION"] =
	"Ajoute une ligne pour les compétences des niveaux précédents que vous n'avez pas encore apprises."
L["RANK_WATCH_LEVEL_UP_PET"] = "Inclure les compétences du familier"
L["RANK_WATCH_LEVEL_UP_PET_DESCRIPTION"] =
	"Ajoute les compétences du maître des familiers pour les chasseurs, ou les grimoires du maître des démons pour les démonistes, qui se débloquent à votre nouveau niveau."
L["RANK_WATCH_LEVEL_UP_PET_PAST"] = "Inclure les compétences du familier manquées"
L["RANK_WATCH_LEVEL_UP_PET_PAST_DESCRIPTION"] =
	"Ajoute une ligne pour les compétences du maître des familiers des niveaux précédents que vous n'avez pas encore apprises. Chasseurs uniquement. Les démonistes n'ont pas cette ligne, car le jeu n'indique pas quels grimoires un démon a appris tant qu'il n'est pas invoqué."

-- Ignored Players, under Rank Watch.
L["RANK_WATCH_IGNORED_HEADER"] = "Joueurs ignorés"
L["RANK_WATCH_IGNORED_DESCRIPTION"] = "La Veille des rangs ne signale jamais ces joueurs."
L["RANK_WATCH_IGNORED_NONE"] = "Personne pour l'instant."
L["RANK_WATCH_IGNORED_REMOVE"] = "Ne plus ignorer"
L["RANK_WATCH_IGNORE_TARGET"] = "Ignorer la cible"
L["RANK_WATCH_IGNORE_TARGET_DESCRIPTION"] = "Ajoute à la liste le joueur que vous ciblez."
L["RANK_WATCH_IGNORE_TARGET_CAPTION"] = "Votre cible"
L["RANK_WATCH_IGNORE_ADDED"] = "La Veille des rangs ignore désormais %s."
L["RANK_WATCH_IGNORE_REMOVED"] = "La Veille des rangs signale de nouveau %s."
L["RANK_WATCH_IGNORE_NOT_FOUND"] =
	"Impossible de trouver %s. Groupez-vous avec ce joueur ou ciblez-le, puis réessayez."
-- %s is the command, /gtg ignore Name (RANK_WATCH_IGNORE_COMMAND), drawn in blue.
L["RANK_WATCH_IGNORE_NO_TARGET"] = "Ciblez un joueur, ou tapez %s."
L["RANK_WATCH_IGNORE_COMMAND"] = "/gtg ignore Nom"
L["RANK_WATCH_IGNORE_COMMAND_DESCRIPTION"] =
	"La Veille des rangs cesse de signaler ce joueur. Sans nom, ignore votre cible."

-- Reported Ranks, under Rank Watch.
L["RANK_WATCH_TRACKED_DESCRIPTION"] =
	"Les rangs que signale la Veille des rangs, classe par classe. Décochez un rang inférieur que vous utilisez exprès et la Veille des rangs le laisse tranquille. Toutes les capacités sont listées. Celles que la Veille des rangs ne surveille pas par défaut, comme les soins, les talents et Brûlure rang 1, sont décochées au départ. Le rang le plus élevé d'une capacité est grisé, puisque rien n'est au-dessus."
-- A rank's checkbox. %s is the rank ("Rank 3"), %d the level it is learned at.
L["RANK_WATCH_RANK_LEVEL"] = "%s (niveau %d)"
L["RANK_WATCH_RANK_DESCRIPTION"] = "Signale ce rang quand un rang supérieur est disponible."
L["RANK_WATCH_TOP_RANK_DESCRIPTION"] = "Le rang le plus élevé. Rien n'est au-dessus, il n'est donc jamais signalé."
-- The tree entry after Hunter and Warlock listing their pets' and demons' abilities. %s is the class name.
L["RANK_WATCH_PETS"] = "Familiers (%s)"
L["RANK_WATCH_TRACK_ALL"] = "Tout cocher"
L["RANK_WATCH_TRACK_ALL_DESCRIPTION"] = "Signale tous les rangs inférieurs au plus élevé sur cette page."
-- Asked before Check All or Uncheck All goes through; %s is the page's class, or its pets ("Hunter Pets").
L["RANK_WATCH_TRACK_ALL_CONFIRM"] = "Signaler tous les rangs inférieurs au plus élevé sur la page %s ?"
L["RANK_WATCH_UNTRACK_ALL_CONFIRM"] = "Ne plus signaler aucun rang sur la page %s ?"
L["RANK_WATCH_TRACK_NONE"] = "Tout décocher"
L["RANK_WATCH_TRACK_NONE_DESCRIPTION"] = "Ne signale plus aucun rang de cette page."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Une liste nommée "%s" existe déjà.'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "Aucun objet d'ID %d."
L["RESTOCKER_DISABLED"] = "Le Restocker est désactivé. Activez-le dans Options > Add-ons > Good to Go > Restocker."
-- %s is the list name the player typed after /restock profile use, delete or copy.
L["RESTOCKER_LIST_NOT_FOUND"] = 'Aucune liste de réapprovisionnement nommée "%s".'
--[[
    %s is the /restock slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session; later visits print
    RESTOCKER_COMPLETE_SHORT. Shift skips a merchant's buying too, so the hint
    names both. Shift is read as the window opens, not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Réapprovisionnement terminé. Maintenez Maj en ouvrant un marchand ou la banque pour ignorer le réapprovisionnement. Tapez %s pour modifier votre liste de réapprovisionnement."
L["RESTOCKER_COMPLETE_SHORT"] = "Réapprovisionnement terminé."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "Réapprovisionnement arrêté. Vos sacs et votre banque sont pleins."
L["RESTOCKER_STOPPED_BANK_FULL"] =
	"Réapprovisionnement arrêté. Votre banque est pleine ; libérez un emplacement et rouvrez-la."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Réapprovisionnement arrêté. Vos sacs sont pleins ; libérez un emplacement et rouvrez la banque."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Réapprovisionnement arrêté. Aucun progrès possible."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "Réapprovisionnement arrêté. Impossible de déplacer %s."
-- { item link, count }, as the purchase line writes a count
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%s x%d"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%s x%d (en trop)"
L["RESTOCKER_STOPPED_ERROR"] = "Réapprovisionnement arrêté à cause d'une erreur. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"Ce marchand ne vend pas tous les ingrédients dont vos poisons ont besoin. Aucun ne sera acheté."
-- Printed on reaching a city or a town while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "Pensez à vous réapprovisionner tant que vous êtes en ville ! %s"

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
L["RESTOCKER_SHORT_BUY"] = "%d objets manquants, %d à acheter."
L["RESTOCKER_SHORT_ONE_BUY"] = "1 objet manquant, 1 à acheter."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "%d objets manquants. Acheter est désactivé pour eux."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "1 objet manquant. Acheter est désactivé pour lui."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Objets manquants"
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
L["RESTOCKER_LOW_ONE"] = "Stock bas pour 1 objet."
L["RESTOCKER_LOW_MANY"] = "Stock bas pour %d objets."
L["RESTOCKER_OUT_ONE"] = "1 objet est épuisé."
L["RESTOCKER_OUT_MANY"] = "%d objets sont épuisés."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "1 objet est épuisé, et le stock est bas pour %d."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "%d objets sont épuisés, et le stock est bas pour %d."
L["RESTOCKER_STILL_LOW_ONE"] = "Stock toujours bas pour 1 objet."
L["RESTOCKER_STILL_LOW_MANY"] = "Stock toujours bas pour %d objets."
L["RESTOCKER_STILL_OUT_ONE"] = "1 objet est toujours épuisé."
L["RESTOCKER_STILL_OUT_MANY"] = "%d objets sont toujours épuisés."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "1 objet est toujours épuisé, et le stock est bas pour %d."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "%d objets sont toujours épuisés, et le stock est bas pour %d."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Votre liste de réapprovisionnement a été mise à niveau."
L["RESTOCKER_UPGRADED_ITEM"] = "%s x%d devient %s x%d."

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
L["RESTOCKER_RESTOCKED_ONE"] = "1 commande de réapprovisionnement honorée."
L["RESTOCKER_RESTOCKED_MANY"] = "%d commandes de réapprovisionnement honorées."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    line rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 commande de réapprovisionnement partiellement honorée."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "%d commandes de réapprovisionnement partiellement honorées."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_PAIR_FORMAT or
    LIST_LAST_FORMAT; the second %s is what it cost, in gold, silver and copper
    coins. "Purchased [Item] x10, [Item] x12, and [Item] x1 for 9s 30c."
]]
L["RESTOCKER_PURCHASED"] = "Vous avez acheté %s pour %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "Vos sacs se sont remplis avant que tout soit acheté."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "Pas assez d'or pour terminer le réapprovisionnement."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing was bought at this merchant; the second sentence says where
    the reserve is changed, by the options panel's own path.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"Vous avez moins de %s, la réserve d'or que vous avez mise de côté, donc rien n'a été acheté. Modifiez-la dans Options > Add-ons > Good to Go > Restocker."

-- /restock help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

L["RESTOCKER_HELP_TITLE"] = "Commandes de la liste de réapprovisionnement"
-- Stands for the list name the player types after a /restock profile subcommand.
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[nom]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Ajoute une liste portant ce nom."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Supprime la liste portant ce nom."
-- Printed for a /restock word the command doesn't know, before the command list. The first %s is the word typed, the second /restock help, drawn in blue.
L["RESTOCKER_SLASH_UNKNOWN"] = 'Commande Restocker inconnue "%s". Tapez %s pour voir la liste.'
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Renomme la liste actuelle avec ce nom."
L["RESTOCKER_HELP_PROFILE_COPY"] =
	"Remplace la liste actuelle par une copie de la liste portant ce nom, après confirmation."
--[[
    TRANSLATORS: /restock profile copy's confirm. The first %s is the list in
    use, which is replaced, the second the list copied, both in gold.
    ALSO_USED_BY follows it when another character uses the list in use: the
    first %s is the list, the second their names, joined like the window's
    Used By line. REPLACE is the confirm's button.
]]
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"Remplacer tout le contenu de %s par une copie de %s ? Cette action est irréversible."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%s est aussi utilisée par %s."
L["RESTOCKER_REPLACE"] = "Remplacer"
L["RESTOCKER_HELP_PROFILE_USE"] = "Fait passer ce personnage à la liste portant ce nom."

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
L["STARTER_POPUP_TITLE"] = "Produits de base"
-- The button at the Staples window's footer end that closes it once you've picked.
L["STARTER_POPUP_DONE"] = "Terminé"
-- Gray, in the Staples window's body when no staple fits this character yet.
L["STARTER_NOTHING_TO_OFFER"] = "Rien à ajouter pour votre classe et votre niveau pour l'instant."
L["STARTER_POPUP_INTRO_LOGIN"] =
	"Nous avons ajouté quelques produits de base pour votre classe à votre liste de réapprovisionnement. Décochez ceux dont vous ne voulez pas."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"Votre liste de réapprovisionnement est vide, alors ajoutons quelques objets pour bien démarrer."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "Choisissez les produits de base à garder en réserve."
L["STARTER_POPUP_INTRO_HOW"] =
	"Tout ce que vous cochez est réapprovisionné automatiquement dès que vous ouvrez un marchand ou votre banque. La plupart des produits de base s'améliorent d'eux-mêmes à mesure que vous montez en niveau, pour que vous ayez toujours le meilleur disponible."
-- %s is the /restock slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"Vous pouvez à tout moment ajuster cette liste, ou ajouter d'autres objets plus tard, en tapant %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Nourriture et eau"
L["STARTER_POPUP_FOOD_HEADER"] = "Nourriture"
L["STARTER_POPUP_AMMO_HEADER"] = "Munitions"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Balles"
L["STARTER_POPUP_ARROWS"] = "Flèches"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header names the class with the client's name for it
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Composants et outils"
L["STARTER_POPUP_POISONS_HEADER"] = "Poisons"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"En tant que %s, ajoutez le poison fini à votre liste, et Good to Go achète automatiquement les ingrédients chez tout marchand qui les vend tous."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Ajoute %s à votre liste de réapprovisionnement, en gardant %d dans vos sacs et en les améliorant à mesure que vous montez en niveau."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] =
	"Ajoute %s à votre liste de réapprovisionnement et garde %d dans vos sacs."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 pile"
L["STARTER_POPUP_STACK_MANY"] = "%d piles"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "Nombre de piles à garder en réserve, une pile valant %d."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Nombre d'exemplaires à garder en réserve, chacun dans son propre emplacement de sac puisqu'ils ne s'empilent pas."

--[[
    Restock List window UI. The title names what the window holds, before the
    add-on's short name (RESTOCKER_WINDOW_TITLE // ADDON_SHORT_NAME); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Liste de réapprovisionnement"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Filtrer les objets..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Effacer"
L["RESTOCKER_ADD_BUTTON"] = "Ajouter"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Choisir des produits de base"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Choisissez parmi les produits de base de votre classe et de votre niveau. Ils comprennent nourriture, eau, munitions, poisons et composants. Cocher un produit l'ajoute à cette liste ; le décocher l'en retire."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Ajouter un objet"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Déposez un objet depuis vos sacs ici ou n'importe où sur cette fenêtre, ou saisissez un ID d'objet et appuyez sur Entrée."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Déposer objet ou saisir ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Saisissez plutôt un ID."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Déjà dans cette liste."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. Title case and
    no terminal punctuation, like every menu entry. ALL_LISTED is the tooltip's
    body while the field is gray because the bags hold nothing the list lacks.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Ajouter un objet depuis vos sacs"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Tous les objets de vos sacs qui ne figurent pas encore sur cette liste, prêts à être ajoutés."
L["RESTOCKER_ADD_FROM_BAGS_ALL_LISTED"] = "Tout ce qui est dans vos sacs est déjà dans cette liste."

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
L["RESTOCKER_PROFILE_LABEL"] = "Liste"
L["RESTOCKER_PROFILE_TOOLTIP"] = "Fait passer ce personnage à une autre liste de réapprovisionnement."
L["RESTOCKER_USED_BY"] = "Utilisée par %s"
L["RESTOCKER_MANAGE"] = "Gérer les listes"
L["RESTOCKER_MANAGE_TOOLTIP"] = "Commencez une nouvelle liste, ou copiez, renommez ou supprimez celle-ci."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window.
]]
L["RESTOCKER_NEW_PROFILE"] = "Nouvelle liste"
L["RESTOCKER_MANAGE_COPY"] = "Copier cette liste dans une nouvelle"
L["RESTOCKER_RENAME_PROFILE"] = "Renommer cette liste"
L["RESTOCKER_MANAGE_DELETE"] = "Supprimer cette liste"
-- TRANSLATORS: gray on Delete This List's right, how many characters use the list ("Used by 2").
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Utilisée par %d"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s - Copie"
-- A list name already taken, numbered: a new list's class name ("Warrior (2)"), and a copy's name ("Fishing Copy 2").
L["RESTOCKER_LIST_NAME_NUMBERED"] = "%s (%d)"
L["RESTOCKER_LIST_NAME_COPY"] = "%s %d"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Renommer"
L["RESTOCKER_RENAME_TOOLTIP"] = "Renomme cette liste pour tous les personnages qui l'utilisent."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Voulez-vous vraiment supprimer cette liste ?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] =
	"%s l'utilise aussi et retrouvera une liste vide du même nom à sa prochaine connexion."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s l'utilisent aussi et retrouveront chacun une liste vide du même nom à leur prochaine connexion."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Vous passerez à la liste %s."
L["RESTOCKER_DELETE_LIST_LAST"] = "C'est la seule liste restante, vous commencerez donc avec une nouvelle liste vide."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Cette action est irréversible."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Améliorer au fil des niveaux"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Permet à Good to Go de remplacer la nourriture, l'eau, les munitions, les poisons, les potions, les parchemins et les composants de classe par de meilleurs objets à mesure que vous montez en niveau."

--[[
    The Upgrade column's caption. The Bank and Merchant bands over the other
    columns are the client's own BANK and MERCHANT strings.
]]
L["RESTOCKER_ROW_UPGRADE"] = "Améliorer"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Objet"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Retirer"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Ranger"
L["RESTOCKER_COLUMN_REPUTATION"] = "Rép."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Garder"

--[[
    A toggle column's heading sets the column for every item shown. CLICK is
    the click line that closes the heading's tooltip, with TOOLTIP_KEY_CLICK
    gray on its right; ON and OFF are the two entries of the menu a click on
    the heading opens; SHOWN, gray on their right, is how many of the items shown
    the column can be set on. Click lines and menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_CLICK"] = "Appliquer à chaque objet affiché"
L["RESTOCKER_BULK_ON"] = "Activer"
L["RESTOCKER_BULK_OFF"] = "Désactiver"
L["RESTOCKER_BULK_SHOWN"] = "%d affichés"

L["RESTOCKER_GROUP_OTHER"] = "Autre"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Nouveaux"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Tous les objets"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "Rien sur cette liste pour l'instant"
L["RESTOCKER_EMPTY_BODY"] =
	"Choisissez des produits de base comme la nourriture, l'eau ou les composants de classe, ou ajoutez n'importe quel objet de vos sacs avec le menu ci-dessus. Les objets de cette liste sont automatiquement gardés en réserve ou rangés à la banque, pour que vos sacs restent désencombrés."
L["RESTOCKER_EMPTY_DROP_HINT"] = "Déposer un objet n'importe où sur cette fenêtre l'ajoute aussi."
-- Under it while another Restock List has items. List is the picker's own label (RESTOCKER_PROFILE_LABEL), at the window's foot.
L["RESTOCKER_EMPTY_OTHER_LIST"] =
	"Vous avez déjà une liste sur un autre personnage ? Choisissez-la en bas, sous Liste."
L["RESTOCKER_NO_MATCH_FILTER"] = "Rien sur cette liste ne correspond à votre filtre."
L["RESTOCKER_NO_MATCH_GROUP"] = "Il ne reste rien dans cette catégorie."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REMOVED_ITEM is a removed row's text, gray in its place on the list: %s is the item's name. UNDO is the button where
    its remove button was, which puts the item back; UNDO_TOOLTIP renders in
    the title slot.
]]
L["RESTOCKER_REMOVED_ITEM"] = "%s retiré."
L["RESTOCKER_UNDO"] = "Annuler"
L["RESTOCKER_UNDO_TOOLTIP"] = "Remettre cet objet sur la liste"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Retirer cet objet de la liste de réapprovisionnement"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "Vous pouvez annuler ceci sur sa ligne tant que la liste ne change pas."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Garder dans vos sacs"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	"Nombre d'exemplaires à garder dans vos sacs. Ce nombre passe au jaune tant que vos sacs en contiennent moins, et 0 avec Ranger activé envoie tout à la banque."
L["RESTOCKER_BUY_LABEL"] = "Acheter"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Acheter chez le marchand"
L["RESTOCKER_BUY_TOOLTIP_BODY"] = "Achète la quantité nécessaire chez le marchand quand sa fenêtre est ouverte."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Surplus"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Acheter en surplus"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Achète tout le stock limité de cet objet chez un marchand, ces marchandises vendues au compte-gouttes qu'il réapprovisionne peu à peu, même au-delà de votre quantité à garder."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Ranger à la banque"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"Range les objets en trop à la banque quand elle est ouverte, ou la totalité si la colonne Garder indique 0."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Retirer de la banque"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "Retire les objets nécessaires de la banque quand elle est ouverte."
-- In its place on a client with a guild bank.
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY_GUILD"] =
	"Retire les objets nécessaires de votre banque ou de votre banque de guilde quand l'une des deux est ouverte."
-- One line per item a guild bank visit took; %s is the item and count, as RESTOCKER_STUCK_ITEM_FORMAT writes them.
L["RESTOCKER_GUILD_BANK_TOOK"] = "%s retiré de la banque de guilde."

-- Required-reputation control (per-item vendor gate).
--[[
    A standing's discount, gray on its row's right in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% de remise"
L["RESTOCKER_REPUTATION_ANY"] = "Aucune"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Réputation requise auprès du marchand"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Définit la réputation qu'un marchand exige avant que Good to Go n'achète chez lui. Chaque niveau réduit aussi le prix, %s de 5%%, %s de 10%%, %s de 15%% et %s de 20%%. Avec un tiret, Good to Go achète chez n'importe quel marchand."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	"Acheter est désactivé pour cet objet, il n'y a donc rien à acheter en surplus."
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	"Acheter est désactivé pour cet objet, la réputation requise ne s'applique donc pas."
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "Cet objet n'a pas de meilleure version vers laquelle évoluer."
-- The Upgrade cell on a row of buff food.
L["RESTOCKER_UPGRADE_BUFF_FOOD"] =
	"La nourriture à amélioration n'évolue jamais automatiquement, pour que l'amélioration choisie reste la même."

-- The add-ons this one replaces, turned off at login whenever they run (ns.REPLACED_ADDONS).
L["POPUP_REPLACED_RELOAD"] =
	"Good to Go a désactivé %s, qu'il remplace. Recharger maintenant pour que l'ancienne version cesse de fonctionner ?"
L["POPUP_REPLACED_RELOAD_ACCEPT"] = "Recharger maintenant"
L["POPUP_REPLACED_LATER"] = "Plus tard"

-- Handover-Kit's popups when Connoisseur & Restocker is taken over (Features/Handover-Kit.lua, Features/Core.lua).
L["HANDOVER_TAKEN_OVER"] =
	"{old} fait désormais partie de {new}. Tous vos réglages ont été transférés, et {old} a été désactivé."
L["HANDOVER_DISABLED_AGAIN"] = "{old} fait désormais partie de {new}, il a donc été désactivé à nouveau."
L["HANDOVER_RELOAD"] = "Recharger maintenant pour terminer ?"
L["HANDOVER_RELOAD_NOW"] = "Recharger maintenant"
L["HANDOVER_LATER"] = "Plus tard"
L["HANDOVER_INSTALL"] =
	"{old} fait désormais partie de {new}. Installez {new} pour continuer à recevoir les mises à jour."
L["HANDOVER_COPY_HINT"] = "Appuyez sur {keys} pour copier le lien."
L["HANDOVER_OKAY"] = "D'accord"

--------------------------------------------------------------------------------
-- Options: Group Buffs and Reported Ranks
--------------------------------------------------------------------------------

--[[
    The Group Buffs and Reported Ranks panels' titles, and the stand-in for a spell whose name the client hasn't loaded
    yet (an item's is LOADING_ITEM).
]]
L["BUFF_DUTY_TRACKED_HEADER"] = "Améliorations de groupe"
L["RANK_WATCH_TRACKED_HEADER"] = "Rangs signalés"
L["TRACKED_SPELL_PENDING"] = "Sort #%d"

--------------------------------------------------------------------------------
-- Options: Buff Duty
--------------------------------------------------------------------------------

L["TAB_BUFF_DUTY"] = "Corvée d'améliorations"
L["BUFF_DUTY_DESCRIPTION"] = "Indique qui n'a pas vos améliorations. Cliquez sur une icône pour lancer le sort."
L["BUFF_DUTY_ENABLE"] = "Activer la corvée d'améliorations"
L["BUFF_DUTY_NO_BUFFS"] =
	"Votre classe n'a aucune amélioration dans cette liste, la fenêtre n'apparaît donc jamais sur ce personnage."
-- When to Show: the group context checkboxes (GROUP_CONTEXT_*), Anywhere or In Instance beside the first three, then the classes.
L["BUFF_DUTY_WHEN_HEADER"] = "Quand afficher"
L["BUFF_DUTY_WHEN_DESCRIPTION"] = "Choisissez quand la fenêtre peut apparaître."
L["BUFF_DUTY_WHEN_NONE"] = "Rien n'est coché, la fenêtre n'apparaît donc jamais."
L["BUFF_DUTY_AURAS_HIDDEN"] =
	"La Corvée d'améliorations ne voit pas les améliorations ici. Le jeu les cache aux add-ons dans cette zone."
L["BUFF_DUTY_WHERE_DESCRIPTION"] =
	"Définit où la fenêtre s'affiche. Choisissez partout, ou seulement dans une instance, comme un donjon ou un raid."
L["BUFF_DUTY_WHERE_ALWAYS"] = "Partout"
L["BUFF_DUTY_WHERE_INSTANCE"] = "En instance"
L["BUFF_DUTY_CLASSES_DESCRIPTION"] = "Affiche la fenêtre quand vous jouez ces classes."
L["BUFF_DUTY_CLASS_DESCRIPTION"] = "Affiche la fenêtre quand vous jouez cette classe."
L["BUFF_DUTY_HEADER"] = "Fenêtre"
L["BUFF_DUTY_WINDOW_DESCRIPTION"] = "Gardez la fenêtre là où vous l'avez placée, ou écartez-la pendant le combat."
L["BUFF_DUTY_LOCK"] = "Verrouiller la fenêtre"
L["BUFF_DUTY_LOCK_DESCRIPTION"] =
	"Empêche la fenêtre d'être déplacée. Déverrouillée, faites-la glisser depuis n'importe quel endroit."
L["BUFF_DUTY_HIDE_IN_COMBAT"] = "Masquer en combat"
L["BUFF_DUTY_HIDE_IN_COMBAT_DESCRIPTION"] =
	"Masque la fenêtre pendant le combat. La liste ne peut pas se mettre à jour en combat, donc une fenêtre laissée affichée garde son dernier état jusqu'à la fin du combat."
L["BUFF_DUTY_SHOW_HEADER"] = "Afficher dans la fenêtre"
L["BUFF_DUTY_SHOW_DESCRIPTION"] = "Ajoutez vos propres améliorations à la fenêtre."
L["BUFF_DUTY_OTHERS_DESCRIPTION"] =
	"Demandez des améliorations à votre groupe, et ajoutez à la fenêtre votre cible et les inconnus qui vous ont amélioré."
-- Return the Favor, Your Target and Ask for Buffs each name both their switch and the window row it adds.
L["BUFF_DUTY_FAVOR_ENABLE"] = "Rendre la pareille"
L["BUFF_DUTY_FAVOR_ENABLE_DESCRIPTION"] =
	"Liste les inconnus qui vous ont amélioré récemment, avec les améliorations que vous pouvez leur rendre. Faites un clic droit sur une icône pour retirer quelqu'un de la liste."
L["BUFF_DUTY_BUFF_PVP_FLAGGED"] = "Améliorer les joueurs avec JcJ activé"
L["BUFF_DUTY_BUFF_PVP_FLAGGED_DESCRIPTION"] =
	"Permet à la Corvée d'améliorations d'améliorer les joueurs avec le JcJ activé, ce qui vous l'active aussi. Désactivé, tant que votre JcJ ne l'est pas, elle les ignore, ainsi que toute amélioration de groupe qui les atteindrait, et vous prévient dans la discussion."
L["BUFF_DUTY_FAVOR_SECONDS_DESCRIPTION"] =
	"Définit combien de temps un inconnu reste dans la liste après sa dernière amélioration."
L["BUFF_DUTY_TARGET_ENABLE"] = "Votre cible"
L["BUFF_DUTY_TARGET_ENABLE_DESCRIPTION"] =
	"Liste votre cible quand c'est un joueur hors de votre groupe à qui il manque une amélioration que vous pouvez lancer."
L["BUFF_DUTY_TARGET_NPCS"] = "Inclure les PNJ"
L["BUFF_DUTY_TARGET_NPCS_DESCRIPTION"] =
	"Liste aussi un PNJ amical que vous ciblez, comme le soldat blessé d'une quête, avec les améliorations que vous pouvez lui lancer."
-- Under Your Target: offers your target a buff again at half its time, instead of at Refresh Group Buffs Under.
L["BUFF_DUTY_TARGET_REFRESH_HALF"] = "Renouveler sous 50 %"
L["BUFF_DUTY_TARGET_REFRESH_HALF_DESCRIPTION"] =
	"Propose de nouveau une amélioration à votre cible dès qu'il ne lui reste que la moitié de sa durée. Désactivé, les améliorations de votre cible suivent Renouveler les améliorations de groupe sous."
-- Under Your Target: an Ask row of the buffs of theirs you're missing, whispered for on a click or Cast Next Buff.
L["BUFF_DUTY_ASK_TARGET"] = "Demander des améliorations à votre cible"
L["BUFF_DUTY_ASK_TARGET_DESCRIPTION"] =
	"Quand votre cible peut vous donner une amélioration qui vous manque, l'affiche sur une ligne Demander sous elle. Cliquez dessus, ou appuyez sur Lancer l'amélioration suivante, pour lui chuchoter une demande polie. Personne n'est sollicité pour la même amélioration plus d'une fois toutes les 5 minutes."
--[[
    The ask to your target's composer, under Ask Your Target for Buffs.
    TRANSLATORS: keep {name} and {spells} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {name} then {spells}, drawn in blue.
]]
L["BUFF_DUTY_ASK_TARGET_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote à votre cible quand vous lui demandez une amélioration depuis la ligne Demander. {name} devient son nom et {spells} les améliorations demandées. Laissez vide pour n'envoyer aucun chuchotement."
L["BUFF_DUTY_ASK_TARGET_TOKENS"] = "Balises : %s son nom, %s les améliorations"
L["BUFF_DUTY_ASK_OTHERS"] = "Demander des améliorations"
L["BUFF_DUTY_ASK_OTHERS_DESCRIPTION"] =
	"Ajoute à la fenêtre une ligne Demander des améliorations. Elle montre les améliorations de raid qui manquent à votre groupe, avec le nombre de joueurs concernés par chacune. Clic gauche sur l'une d'elles pour voir à qui elle manque et la demander, ou clic droit pour chuchoter aux joueurs qui peuvent la lancer."
--[[
    The whispered ask's composer, under Ask for Buffs.
    TRANSLATORS: keep {names} and {spell} exactly as written; they are the tokens players type into the whisper.
    In the TOKENS line each %s is a token, {names} then {spell}, drawn in blue.
]]
L["BUFF_DUTY_ASK_MESSAGE_DESCRIPTION"] =
	"Définit ce que Good to Go chuchote aux joueurs qui peuvent lancer une amélioration manquante quand vous faites un clic droit dessus sous Demander des améliorations. {names} devient les joueurs à qui elle manque, ou leur nombre, et {spell} l'amélioration. Laissez vide pour n'envoyer aucun chuchotement."
L["BUFF_DUTY_ASK_TOKENS"] = "Balises : %s les joueurs à qui elle manque, ou leur nombre, %s l'amélioration"
-- Group Buffs page: the Refresh section around Refresh Group Buffs Under.
L["BUFF_DUTY_REFRESH_HEADER"] = "Renouvellement"
L["BUFF_DUTY_REFRESH_SUMMARY"] = "Proposer à nouveau une amélioration avant qu'elle ne disparaisse."
L["BUFF_DUTY_REFRESH"] = "Renouveler sous"
-- The group buffs' Refresh Under, on the Group Buffs page and in the window's Options menu, named apart from each category's own.
L["BUFF_DUTY_REFRESH_GROUP"] = "Renouveler les améliorations de groupe sous"
L["BUFF_DUTY_REFRESH_DESCRIPTION"] =
	"Définit en dessous de quel temps restant une amélioration est considérée comme manquante, pour que vous puissiez la renouveler avant qu'elle ne disparaisse. Une amélioration qui ne dure pas plus longtemps que cela n'est comptée qu'une fois disparue."
-- Count as Tanks: one dropdown per class, then Pets, each with these three choices.
L["BUFF_DUTY_TANKS_HEADER"] = "Compter comme tanks"
L["BUFF_DUTY_TANKS_DESCRIPTION"] =
	"Qui reçoit les améliorations que vous proposez aux Tanks, comme Épines, quand il n'a pas de rôle défini."
L["BUFF_DUTY_TANKS_CLASS_DESCRIPTION"] =
	"Définit quand les joueurs de cette classe comptent comme tanks. Un rôle de tank ou de soigneur qu'ils ont passe toujours en premier."
L["BUFF_DUTY_TANKS_PETS"] = "Familiers"
L["BUFF_DUTY_TANKS_PETS_DESCRIPTION"] =
	"Définit quand les familiers comptent comme tanks. Les familiers reçoivent aussi les améliorations que vous proposez à Tous."
L["BUFF_DUTY_TANKS_NEVER"] = "Jamais"
L["BUFF_DUTY_TANKS_SOLO"] = "En solo"
L["BUFF_DUTY_TANKS_ALWAYS"] = "Toujours"
-- Who each buff is offered to: one dropdown per buff, these four choices.
L["BUFF_DUTY_AUDIENCE_OFF"] = "Désactivé"
L["BUFF_DUTY_AUDIENCE_TANK"] = "Tanks"
L["BUFF_DUTY_AUDIENCE_HEALER"] = "Soigneurs"
L["BUFF_DUTY_AUDIENCE_ALL"] = "Tous"
-- Each buff's dropdown tooltip; hovering the buff's name shows the spell itself.
L["BUFF_DUTY_AUDIENCE_DESCRIPTION"] = "Définit à qui proposer %s."
-- %s is the game's own Main Tank label.
L["BUFF_DUTY_BUFFS_DESCRIPTION"] =
	"Choisissez à qui chaque amélioration est proposée. Tanks et Soigneurs dépendent du rôle dans le groupe, mais en raid, seuls les joueurs désignés %s comptent comme tanks. Quiconque n'a pas de rôle compte comme Dégâts, sauf indication contraire de Compter comme tanks ci-dessous."

-- The Self-Buffs panel, under Buff Duty: its name and description.
L["BUFF_DUTY_SELF_HEADER"] = "Améliorations personnelles"
-- Under the Self-Buffs heading, the self-buffs that aren't a group buff (Inner Fire, Frost Armor): their line, menu and Options section.
L["BUFF_DUTY_SELF_ONLY"] = "Sur vous uniquement"
L["BUFF_DUTY_SELF_DESCRIPTION"] =
	"Toutes les améliorations que vous pouvez vous lancer, épinglées en haut de la fenêtre. Vos améliorations de groupe y figurent aussi, pour quand elles sont sur vous. Améliorations de groupe choisit qui d'autre les reçoit."
--[[
    Muted note after a class name on the Self-Buffs panel, for a family of self
    buffs only one of which can be up at a time. Keyed by the family.
]]
L["BUFF_DUTY_SELF_NOTE_ASPECT"] = "N'importe quel aspect compte."
L["BUFF_DUTY_SELF_NOTE_BLESSING"] = "N'importe laquelle de vos bénédictions compte."
L["BUFF_DUTY_SELF_NOTE_MAGE_ARMOR"] = "N'importe quelle armure compte."
L["BUFF_DUTY_SELF_NOTE_PALADIN_AURA"] = "N'importe quelle aura compte."
L["BUFF_DUTY_SELF_NOTE_SHAMAN_SHIELD"] = "N'importe quel bouclier compte."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_ARMOR"] = "N'importe quelle armure compte."
L["BUFF_DUTY_SELF_NOTE_WARLOCK_DEMON"] = "L'un ou l'autre effet démoniaque compte."
L["BUFF_DUTY_SELF_REFRESH_OFF"] = "Désactivé"
L["BUFF_DUTY_SELF_REFRESH_MISSING"] = "Si absente"
--[[
    Categories of buffs you keep up on yourself, each a section of the Buff
    Duty window and a page under Buff Duty, after Self-Buffs, Well Fed (the
    client's name), Weapon Buffs and Scrolls: elixirs, then consumables with
    a setting of their own.
]]
L["BUFF_DUTY_ROW_ELIXIRS"] = "Flacons et élixirs"
L["BUFF_DUTY_ROW_OTHER"] = "Autres améliorations"
-- Each category's page opens with When to Offer, a dropdown of when the window shows that category.
L["BUFF_DUTY_ROW_WHEN"] = "Quand proposer"
L["BUFF_DUTY_ROW_WHEN_DESCRIPTION"] =
	"Définit quand la fenêtre affiche ces améliorations. Choisissez toujours, dans tout groupe ou raid, ou seulement en raid."
L["BUFF_DUTY_ROW_WHEN_ALWAYS"] = "Toujours"
L["BUFF_DUTY_ROW_WHEN_GROUP"] = "En groupe ou raid"
L["BUFF_DUTY_ROW_WHEN_RAID"] = "En raid"
-- Then a checkbox for whether the key uses the category's icons. %s is the key's name, BUFF_KEY.
L["BUFF_DUTY_ROW_KEY"] = "Utiliser avec %s"
L["BUFF_DUTY_ROW_KEY_DESCRIPTION"] =
	"Votre touche %s les lance aussi. Désactivé, elles ne s'utilisent que d'un clic dans la fenêtre."
-- The Well Fed page's description. %s is the client's name for Well Fed.
L["BUFF_DUTY_FOOD_PAGE_DESCRIPTION_FORMAT"] =
	"La nourriture à amélioration que vous transportez, proposée dans la fenêtre quand il vous manque son amélioration. Pour en exclure une, désactivez-la sous %s dans les Options de la fenêtre."
--[[
    Hover text on the Well Fed page's Well Fed row, whose buff food is
    whichever the Food macro would eat. %s is the client's name for Well Fed.
]]
L["BUFF_DUTY_WELL_FED_DESCRIPTION_FORMAT"] =
	"S'affiche tant qu'il vous manque \"%s\" et que vous avez de la nourriture à amélioration. Cliquez dessus dans la fenêtre pour manger la meilleure."
--[[
    The Scrolls page and its row: one icon per scroll buff you're missing, for the types checked under it.
    SCROLL_TYPES heads those types, on the page and in the window's Scrolls menu.
]]
L["BUFF_DUTY_SCROLLS"] = "Parchemins"
-- The heading over Well Fed, Scrolls, Flasks & Elixirs and Other Buffs in the window.
L["BUFF_DUTY_CONSUMABLES"] = "Consommables"
L["BUFF_DUTY_SCROLL_TYPES"] = "Types de parchemins"
L["BUFF_DUTY_SCROLLS_PAGE_DESCRIPTION"] =
	"Les parchemins que vous transportez, proposés dans la fenêtre quand il vous manque leur amélioration. Pour en exclure un, désactivez-le sous Parchemins dans les Options de la fenêtre."
L["BUFF_DUTY_SCROLLS_DESCRIPTION"] =
	"Affiche un parchemin pour chaque amélioration de parchemin qui vous manque, tant que vous avez ce parchemin. Cliquez sur l'un d'eux dans la fenêtre pour le lire. Les types de parchemins surveillés sont ceux cochés ci-dessous."
-- The Mage Scrolls category (a Mage's, on WoW Forever): its name, its page's description, and its row's hover text.
L["BUFF_DUTY_ROW_MAGE_SCROLLS"] = "Parchemins de mage"
L["BUFF_DUTY_MAGE_SCROLLS_PAGE_DESCRIPTION"] =
	"Les parchemins de mage que vous portez et pouvez lire, proposés dans la fenêtre quand leur imprégnation, leur familier ou leur amélioration manque. Pour en exclure un, désactivez-le sous Parchemins de mage dans les Options de la fenêtre."
L["BUFF_DUTY_MAGE_SCROLLS_DESCRIPTION"] =
	"Affiche chaque parchemin de mage de vos sacs que vous pouvez lire tant que son imprégnation, son familier ou son amélioration manque. Cliquez sur l'un d'eux dans la fenêtre pour le lire."
-- The Flasks & Elixirs page's description, and its Elixirs row: one icon per elixir in your bags whose buff you're missing.
L["BUFF_DUTY_ELIXIRS_PAGE_DESCRIPTION"] =
	"Les flacons et élixirs que vous transportez, proposés dans la fenêtre quand il vous manque leur amélioration. Pour en exclure un, désactivez-le sous Flacons et élixirs dans les Options de la fenêtre."
L["BUFF_DUTY_ELIXIRS"] = "Élixirs"
L["BUFF_DUTY_ELIXIRS_DESCRIPTION"] =
	"Affiche chaque élixir de vos sacs dont il vous manque l'amélioration, sauf si une amélioration déjà sur vous prend sa place. Cliquez sur l'un d'eux dans la fenêtre pour le boire."
-- The Other Buffs page's description: consumables with a dropdown of their own, like Winterfall Firewater.
L["BUFF_DUTY_OTHER_PAGE_DESCRIPTION"] =
	"Autres consommables que vous transportez, chacun avec son propre réglage, proposés dans la fenêtre quand il vous manque leur amélioration."
-- The Weapon Buffs panel, under Buff Duty after Self-Buffs.
L["BUFF_DUTY_WEAPON_PANEL_HEADER"] = "Améliorations d'arme"
L["BUFF_DUTY_WEAPON_DESCRIPTION"] =
	"Cochez ce que chaque arme doit porter. La fenêtre le propose quand il manque ou arrive bientôt à expiration, s'il est dans vos sacs et convient à l'arme."
-- The boxes for the weapon items any class can use, after the rogue and shaman boxes.
L["BUFF_DUTY_WEAPON_KIND_OIL"] = "Huiles"
L["BUFF_DUTY_WEAPON_KIND_STONE"] = "Pierres"
L["BUFF_DUTY_WEAPON_KIND_LURE"] = "Appâts"
--[[
    One choice's checkbox under one hand. The first %s is the poison, imbue,
    oil, stone or lure, the second the client's "Main Hand" or "Off Hand".
]]
L["BUFF_DUTY_WEAPON_PICK_DESCRIPTION"] =
	"Propose %s pour votre arme (%s). Tant que l'arme ne porte aucun de vos choix cochés, chacun de ceux que vous possédez est proposé."
L["BUFF_DUTY_SELF_ENABLE"] = "Améliorations personnelles"
L["BUFF_DUTY_SELF_ENABLE_DESCRIPTION"] =
	"Affiche en haut de la fenêtre vos propres améliorations quand elles manquent ou arrivent bientôt à expiration. Ce sont celles que vous seul pouvez vous lancer, comme une armure ou Feu intérieur, et vos améliorations de groupe sur vous. Choisissez lesquelles dans Améliorations personnelles."
L["BUFF_DUTY_WEAPON_ENABLE"] = "Améliorations d'arme"
L["BUFF_DUTY_WEAPON_ENABLE_DESCRIPTION"] =
	"Affiche les poisons, imprégnations, huiles, pierres et appâts qui manquent à vos armes ou arrivent bientôt à expiration, avec vos améliorations personnelles en haut de la fenêtre. Cliquez sur l'un d'eux pour l'appliquer. Choisissez lesquelles dans Améliorations d'arme."

-- The window itself
--[[
    A buff icon's tooltip, a line per click: the job on the left, the click (TOOLTIP_KEY_CLICK, TOOLTIP_KEY_RIGHT_CLICK)
    on the right. %s is who the cast lands on; TAKE_OFF is a Return the Favor icon's right-click.
]]
L["BUFF_DUTY_TOOLTIP_CAST"] = "Lancer sur %s"
L["BUFF_DUTY_TOOLTIP_TAKE_OFF"] = "Retirer de la liste"
-- %s is the client's "Main Hand" or "Off Hand".
L["BUFF_DUTY_TOOLTIP_WEAPON"] = "S'applique à votre arme (%s)."
L["BUFF_DUTY_TOOLTIP_USE"] = "Personne dans votre groupe n'a encore de pierre d'âme. En utilise une sur %s."
L["BUFF_DUTY_TOOLTIP_CREATE"] = "Personne dans votre groupe n'a encore de pierre d'âme. En crée une."
-- The same two while the group's Soulstone is running low.
L["BUFF_DUTY_TOOLTIP_USE_LOW"] = "La pierre d'âme de votre groupe va bientôt expirer. En utilise une sur %s."
L["BUFF_DUTY_TOOLTIP_CREATE_LOW"] = "La pierre d'âme de votre groupe va bientôt expirer. En crée une."
-- A Firestone or Spellstone icon with none in the bags conjures one.
L["BUFF_DUTY_TOOLTIP_CREATE_WEAPON"] = "Aucune dans vos sacs. En crée une."
-- A Self-Buffs consumable's icon (Winterfall Firewater).
L["BUFF_DUTY_TOOLTIP_USE_ITEM"] = "En utilise un de vos sacs."
L["BUFF_DUTY_TOOLTIP_READ"] = "En lit un depuis vos sacs."
--[[
    The Options line at the foot of the Buff Duty window, and the menu it opens: the window's switches, its
    consumables and weapon buffs.
]]
L["BUFF_DUTY_MENU_OPTIONS"] = "Options"
L["BUFF_DUTY_MENU_ALL_SETTINGS"] = "Tous les réglages de la Corvée d'améliorations"
-- The Options menu's Window Opacity row, and its flyout of 0% to 100%. %d is the percent.
L["BUFF_DUTY_MENU_OPACITY"] = "Opacité de la fenêtre"
L["BUFF_DUTY_MENU_OPACITY_PERCENT"] = "%d%%"
-- The Options menu's Font and Font Size rows. Font's flyout lists Game Default, then SharedMedia's fonts by their own names; Font Size's lists bare numbers.
L["BUFF_DUTY_MENU_FONT"] = "Police"
L["BUFF_DUTY_MENU_FONT_DEFAULT"] = "Par défaut du jeu"
L["BUFF_DUTY_MENU_FONT_SIZE"] = "Taille de police"
-- The Options menu's switch for the window's Put Buff Duty on Your Bars row (BUFF_DUTY_KEY_ROW).
L["BUFF_DUTY_MENU_MACRO_REMINDER"] = "Afficher le rappel de macro"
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
L["BUFF_DUTY_MISSING_INVENTORY"] = "Inventaire manquant !"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY"] = "Afficher dans Corvée d'améliorations"
L["BUFF_DUTY_MENU_SHOW_IN_BUFF_DUTY_DESCRIPTION"] =
	"Affiche cette catégorie dans la fenêtre Corvée d'améliorations."
L["BUFF_DUTY_ROW_SHOW_DESCRIPTION"] =
	"Affiche ces améliorations dès qu'elles expirent, ou dès qu'il leur reste ce temps."
L["BUFF_DUTY_MENU_SHOW_MISSING_INVENTORY"] = "Afficher l'inventaire manquant"
L["BUFF_DUTY_ROW_OUT_DESCRIPTION"] =
	"Affiche \"Inventaire manquant !\" dans la fenêtre quand vous n'avez pas l'amélioration et que rien dans vos sacs ne la donne."
-- A category's menu: the group over When to Offer and Refresh Under, then the group over Use with Cast Next Buff and Show Missing Inventory.
L["BUFF_DUTY_MENU_TIMING"] = "Moment"
L["BUFF_DUTY_MENU_EXTRAS"] = "Compléments"
L["BUFF_DUTY_MENU_IN_YOUR_BAGS"] = "Dans vos sacs"
L["BUFF_DUTY_MENU_NONE_IN_BAGS"] = "Rien dans vos sacs."
L["BUFF_DUTY_MENU_NO_SPELLS"] = "Aucune amélioration pour votre classe."
-- A pick-one family's choice of none of them: no druid form, under Forms.
L["BUFF_DUTY_MENU_PICK_NONE"] = "Aucune"
-- The druid form dropdown on the Self-Buffs settings page: its caption and tooltip.
L["BUFF_DUTY_SELF_FORM_PICK"] = "Forme"
L["BUFF_DUTY_SELF_FORM_PICK_DESCRIPTION"] =
	"Choisit la forme que la fenêtre vous propose tant que vous n'y êtes pas. Aucune ne vous transforme jamais."
L["BUFF_DUTY_MENU_OTHER_PLAYERS"] = "Autres joueurs"
-- The Options menu's group over Refresh Under and Group Buffs.
L["BUFF_DUTY_MENU_PARTY_OR_RAID"] = "Groupe ou raid"
-- The Options menu's group over a toggle per raid group (%d is 1 to 8).
L["BUFF_DUTY_MENU_RAID_GROUPS"] = "Groupes de raid"
L["BUFF_DUTY_MENU_GROUP_NUMBER"] = "Groupe %d"
-- The Options menu's group over Skip Offline Players.
L["BUFF_DUTY_MENU_RAID_PLAYERS"] = "Joueurs du raid"
L["BUFF_DUTY_MENU_SKIP_OFFLINE"] = "Ignorer les joueurs hors ligne"
L["BUFF_DUTY_MENU_ITEM_DESCRIPTION_FORMAT"] =
	"Propose %s dans la fenêtre quand son amélioration vous manque. Désactivé, il est ignoré."
-- The Well Fed category's name while the client hasn't named the Well Fed buff yet.
L["BUFF_DUTY_MENU_BUFF_FOOD"] = "Nourriture à amélioration"
-- The Self-Buffs buff food icon, while you aren't Well Fed.
L["BUFF_DUTY_TOOLTIP_EAT"] = "En mange une depuis vos sacs. Restez assis jusqu'à être Bien nourri."
L["BUFF_DUTY_TOOLTIP_GROUP"] = "Lance le sort sur %s et son groupe."
-- A raid group icon's tooltip, the line under its title: the members who need it (%s, joined with LIST_PAIR_FORMAT or LIST_LAST_FORMAT).
L["BUFF_DUTY_TOOLTIP_NEEDS"] = "Nécessaire pour %s."
-- The Ask row under Target: its label (%s is the target's name in their class color), and its icons' tooltip: who the whisper goes to, or, once asked, who and the whole minutes until they can be asked again.
L["BUFF_DUTY_ASK_TARGET_ROW"] = "Demander à %s"
L["BUFF_DUTY_TOOLTIP_ASK_TARGET"] = "Chuchote une demande amicale à %s."
L["BUFF_DUTY_TOOLTIP_ASKED"] = "Déjà demandé à %s. Nouvelle demande possible dans %d min."
-- An Ask for Buffs icon's menu, its ask rows: one asks the group for the buff (PARTY, RAID, BATTLEGROUND or INSTANCE, the client's own word), the other whispers the players who can cast it, as a Right-Click on the icon does (MENU_CLICK_RIGHT on its right): %s is one or two names (LIST_PAIR_FORMAT), or BUFF_DUTY_OTHERS_ASK_PEOPLE past two.
L["BUFF_DUTY_OTHERS_HINT_ASK"] = "Demander (%s)"
L["BUFF_DUTY_OTHERS_HINT_WHISPER"] = "Chuchoter à %s"
-- An Ask for Buffs menu's name row, on the right, once that player's buff is gone (the minutes left are the client's own wording).
L["BUFF_DUTY_OTHERS_MISSING"] = "Manquant"
-- BUFF_DUTY_OTHERS_HINT_WHISPER's %s past two players ("Whisper 3 People"). %d is how many. A whisper's own count of players is askPeople in Data/Message-Languages.lua.
L["BUFF_DUTY_OTHERS_ASK_PEOPLE"] = "%d joueurs"
-- The window's close button.
L["BUFF_DUTY_CLOSED"] =
	"La Corvée d'améliorations est fermée jusqu'à ce que vous rejoigniez un groupe, vous reconnectiez ou rechargiez l'interface. Activer/désactiver sous Corvée d'améliorations, dans le menu de la minicarte, la fait revenir."

-- The Cast Next Buff key: its name in the game's Key Bindings list and the root panel's Key Bindings section, then the notices a press shows.
L["BUFF_KEY"] = "Lancer l'amélioration suivante"
-- %s is a player's name.
L["BUFF_KEY_WAITING"] = "En attente que %s arrive à portée."
L["BUFF_KEY_DONE"] = "Tout le monde est amélioré. Good to Go !"
--[[
    Shown when a press's cast fails for line of sight or range, and the key moves that player to
    the end of its list. %s is a player's name. MOVING_ON follows after a space, naming who the
    next press goes to, and is left off when nobody else is left.
]]
L["BUFF_KEY_OUT_OF_SIGHT"] = "%s est hors de vue."
L["BUFF_KEY_OUT_OF_RANGE"] = "%s est hors de portée."
L["BUFF_KEY_MOVING_ON"] = "Au tour de %s."
-- Printed when Buff Duty or the key skips a PvP-flagged player. %s is the player's name.
L["BUFF_DUTY_PVP_FLAGGED"] =
	"%s ignoré, car son JcJ est activé. Pour l'améliorer quand même, activez Améliorer les joueurs avec JcJ activé."
L["BUFF_KEY_OFF"] = "La corvée d'améliorations est désactivée."
--[[
    The Buff Duty window's row above Options, shown until the Cast Next Buff key (BUFF_KEY) has a key or the Buff
    Duty macro is on a bar; a click picks the macro up to put on a bar. One row that never wraps.
]]
L["BUFF_DUTY_KEY_ROW"] = "Placer la Corvée d'améliorations sur vos barres"
-- Shown in the middle of the screen when that click can't make the macro. %s is the macro's name, "- Buff Duty", which stays as it is.
L["BUFF_KEY_MACRO_SLOTS_FULL"] =
	"Impossible de créer la macro %s, car vos macros générales sont pleines. Supprimez-en une que vous n'utilisez plus, puis cliquez à nouveau."

--------------------------------------------------------------------------------
-- Spellbook
--------------------------------------------------------------------------------

-- The window's first tab, and its title before "// GtG", is TAB_ENHANCED_SPELLBOOK (Options Panel above).

-- Page: Sections
L["SECTION_UNLEARNED"] = "Non apprises"
L["SECTION_CONSUMABLES"] = "Macros de consommables"

-- Page: WoW Macro Names. Each ends a macro's name, which WoW caps at 16 bytes in all; the spell name is cut to make room.
-- a lower rank's own macro ("Fireball R3"); %s is the rank's number
L["MACRO_NAME_RANK_SUFFIX"] = " R%s"

-- Page: Macro Menu
L["MACRO_TEXT"] = "Texte de la macro"
L["MENU_GROUP_MACRO_STORAGE"] = "Stockage de la macro"
L["MENU_MACRO_TAB_CHARACTER"] = "Personnage"
L["MENU_MACRO_TAB_GENERAL"] = "Générales"
L["MENU_MACRO_TAB_NOTE"] = "Déplace la macro tout de suite et la garde sur vos barres d'action."
L["MENU_MACRO_LENGTH"] = "%d / %d"
L["MENU_DYNAMIC_RANK"] = "Rang dynamique"
L["MENU_DYNAMIC_RANK_NOTE"] =
	"Le rang dynamique, basé sur le niveau d'un joueur allié, ne se met à jour qu'hors combat."
L["MENU_CAST_AT_CURSOR"] = "Lancer au curseur"
L["MENU_TARGET_NEAREST_ENEMY"] = "Cibler l'ennemi le plus proche"
L["MENU_TARGET_NEAREST_FRIEND"] = "Cibler l'allié le plus proche"
L["MENU_CAST_IF_SUMMONED"] = "Lancer %s s'il est invoqué"
L["MENU_NEVER_TURN_OFF"] = "Ne jamais désactiver"
L["MENU_LEAVE_FORM_BEFORE"] = "Quitter la forme avant de lancer"
L["MENU_RIGHT_CLICK_FOR"] = "Clic droit pour %s"
-- the category menu's version of it, for spells with different group versions
L["MENU_RIGHT_CLICK_GROUP"] = "Clic droit pour la version de groupe"
-- TRANSLATORS: the category menu's title; %d is how many spells it lists, %s its name ("All 6 Heals").
L["MENU_CATEGORY_TITLE"] = "%2$s (%1$d)"
L["MENU_ONCE_PER_COMBAT"] = "Lancer une fois par combat"
L["MENU_ONCE_PER_TARGET"] = "Lancer une fois par cible"
L["MENU_HIDE_ERRORS"] = "Masquer les erreurs"
L["MENU_MUTE_ERRORS"] = "Couper le son des erreurs"
L["MENU_SWITCH_TO"] = "Passer en %s"
L["MENU_START_AUTO_ATTACK"] = "Lancer l'attaque automatique"
L["MENU_STOP_ATTACK"] = "Arrêter l'attaque"
L["MENU_START_AUTO_SHOT"] = "Lancer le tir automatique"
L["MENU_START_PET_ATTACK"] = "Lancer l'attaque du familier"
L["MENU_START_WAND"] = "Lancer la baguette"
L["MENU_STOP_CASTING"] = "Interrompre l'incantation"
L["MENU_STOP_CASTING_NOTE"] =
	"Utilisez Interrompre l'incantation pour les sorts qui ne peuvent pas attendre, comme les interruptions et les dissipations."
L["MENU_STOP_IF_CHANNELING"] = "Pas en canalisation"
L["MENU_STOP_IF_STEALTHED"] = "Pas en camouflage"
L["MENU_DUPLICATE"] = "Dupliquer"
L["MENU_DELETE"] = "Supprimer"
L["MENU_DELETE_USED_ONE"] = "Utilisée sur 1 barre"
L["MENU_DELETE_USED"] = "Utilisée sur %d barres"
-- the spell menu's gold headings over its Cast group (Conditionals to Rank) and its Macro group (Storage, Text)
L["MENU_HEADING_CAST"] = "Lancer"
L["MENU_HEADING_MACRO"] = "Macro"
L["MENU_GROUP_RANK"] = "Rang"
L["MENU_GROUP_WHEN"] = "Quand"
L["MENU_GROUP_FIRST"] = "D'abord"
L["MENU_GROUP_THEN"] = "Ensuite"
L["MENU_GROUP_ERRORS"] = "Messages d'erreur"
L["MENU_GROUP_GROUPED"] = "Sorts groupés"
L["MENU_GROUP_TARGET"] = "Cible"
L["MENU_PRIORITY_1"] = "Première priorité"
L["MENU_PRIORITY_2"] = "Deuxième priorité"
L["MENU_PRIORITY_3"] = "Troisième priorité"
L["MENU_UNIT_NONE"] = "Aucune"
L["MENU_UNIT_TARGET"] = "Cible"
L["MENU_UNIT_SELF"] = "Soi-même"
L["MENU_UNIT_PET"] = "Familier"
L["MENU_UNIT_FOCUS"] = "Focalisation"
L["MENU_UNIT_TARGETS_TARGET"] = "Cible de la cible"
L["MENU_UNIT_MOUSEOVER"] = "Survol"
--[[
    TRANSLATORS: the note under Target naming the targets after the first ("Then Target, then Self."); %s is the
    second target, followed by MENU_TARGET_THEN_NEXT for each one after it.
]]
L["MENU_TARGET_THEN"] = "Puis %s."
L["MENU_TARGET_THEN_NEXT"] = ", puis %s"
L["MENU_OPTIONS_COUNT"] = "%d options"
-- the Conditionals row's value and a tile's note: how many rows are set
L["MENU_CONDITIONS_COUNT_ONE"] = "%d condition"
L["MENU_CONDITIONS_COUNT"] = "%d conditions"
L["MENU_HIGHEST"] = "Rang max"
L["MENU_ANY_TIME"] = "À tout moment"
L["MENU_IN_COMBAT"] = "En combat"
L["MENU_EVERY_PRESS"] = "À chaque pression"
L["MENU_GROUPED_SPELL_NOT_LEARNED"] =
	"Pas encore appris. Cochez-le maintenant et la macro l'utilisera dès que vous l'aurez appris."
-- an equipped item with a Use effect, in the First menu and the tooltip ("Use Trinket 1: Burst of Knowledge")
L["MENU_USE_SLOT"] = "Utiliser %s"

-- Page: Conditionals
L["MENU_GROUP_CONDITIONALS"] = "Conditions"
L["MENU_RIGHT_CLICK_TAKEN"] = "Une condition utilise le clic droit. Retirez-la pour activer cette option."
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Fireball // Conditionals").
L["CONDITIONALS_TITLE"] = "Conditions"
L["CONDITIONALS_HINT"] = "Vérifiées de haut en bas ; la première remplie lance son sort."
L["CONDITIONALS_OTHERWISE"] = "Sinon"
-- TRANSLATORS: joins a row's two conditions ("Spec 2 and Alt Held").
L["CONDITIONALS_AND"] = "et"
L["CONDITIONALS_AND_ADD"] = "+ Et"
L["CONDITIONALS_DROP_SECOND_DESCRIPTION"] = "Retire la seconde condition."
L["CONDITIONALS_ADD"] = "+ Ajouter une condition"
L["CONDITIONALS_ADD_DESCRIPTION"] = "Ajoute une ligne en bas. Choisissez sa condition, puis le sort qu'elle lance."
L["CONDITIONALS_ADD_LIMIT"] = "Jusqu'à %d lignes. Chacune s'ajoute au texte de la macro, limité à 255 octets."
L["CONDITIONALS_PICK_SPELL"] = "Choisir un sort"
L["CONDITIONALS_PICKING"] = "Cliquez sur un sort de la page"
L["CONDITIONALS_SLOT_DESCRIPTION"] =
	"Cliquez ici, puis cliquez sur un sort de la page pour le lancer dans cette ligne. Vous pouvez aussi faire glisser un sort de la page sur cet emplacement."
L["CONDITIONALS_PICK_BANNER"] = "Cliquez sur un sort pour l'utiliser. Échap ou clic droit pour annuler."
L["CONDITIONALS_CANNOT_PICK"] = "Seul un sort appris peut être lancé par une condition."
L["CONDITIONALS_EMPTY"] =
	"Aucune condition pour l'instant. Ajoutez-en une pour lancer un autre sort quand Maj est enfoncée, en combat, et plus encore."
L["CONDITIONALS_SHADOWED"] =
	"Ne lance jamais rien. La ligne %d au-dessus est remplie chaque fois que celle-ci l'est, et lance son sort en premier."
L["CONDITIONALS_KEY_DRAG"] = "Glissez un sort ici"
L["CONDITIONALS_ACTION_DROP"] = "Le lancer dans cette ligne"
L["CONDITIONALS_ACTION_PICK"] = "Choisir sur la page"
L["CONDITIONALS_ACTION_USE"] = "Utiliser dans une condition"
L["CONDITIONALS_ACTION_CANCEL"] = "Annuler la sélection"
L["CONDITIONALS_REMOVE"] = "Retirer"
L["CONDITIONALS_REMOVE_DESCRIPTION"] = "Retire cette ligne."
L["CONDITIONALS_REORDER"] = "Réordonner"
L["CONDITIONALS_REORDER_DESCRIPTION"] =
	"Faites-la glisser sur une autre ligne pour l'y déplacer. La première ligne remplie lance son sort."
-- TRANSLATORS: a row in short, for the macro menu's value and the spell's tooltip ("Shift: Frost Nova").
L["CONDITIONALS_SUMMARY"] = "%s : %s"
-- TRANSLATORS: a row's two conditions in short ("Spec 2 + Alt").
L["CONDITIONALS_JOIN"] = "%s + %s"
L["CONDITION_SHIFT"] = "Maj enfoncée"
L["CONDITION_SHIFT_SHORT"] = "Maj"
L["CONDITION_SHIFT_DESCRIPTION"] = "Remplie quand vous maintenez Maj en appuyant sur la macro."
L["CONDITION_CTRL"] = "Ctrl enfoncée"
L["CONDITION_CTRL_SHORT"] = "Ctrl"
L["CONDITION_CTRL_DESCRIPTION"] = "Remplie quand vous maintenez Ctrl en appuyant sur la macro."
L["CONDITION_ALT"] = "Alt enfoncée"
L["CONDITION_ALT_SHORT"] = "Alt"
L["CONDITION_ALT_DESCRIPTION"] = "Remplie quand vous maintenez Alt en appuyant sur la macro."
L["CONDITION_RIGHT_CLICK"] = "Clic droit"
L["CONDITION_RIGHT_CLICK_DESCRIPTION"] =
	"Remplie quand vous faites un clic droit sur la macro dans votre barre d'action."
L["CONDITION_IN_COMBAT"] = "En combat"
L["CONDITION_IN_COMBAT_DESCRIPTION"] = "Remplie quand vous êtes en combat."
L["CONDITION_OUT_OF_COMBAT"] = "Hors combat"
L["CONDITION_OUT_OF_COMBAT_DESCRIPTION"] = "Remplie quand vous êtes hors combat."
L["CONDITION_SPEC_1"] = "Spé 1"
L["CONDITION_SPEC_1_DESCRIPTION"] = "Remplie quand votre première spécialisation de talents est active."
L["CONDITION_SPEC_2"] = "Spé 2"
L["CONDITION_SPEC_2_DESCRIPTION"] = "Remplie quand votre seconde spécialisation de talents est active."
-- TRANSLATORS: %s is "Spec 1" or "Spec 2", marking the talent spec active now in a condition's menu.
L["CONDITION_SPEC_CURRENT"] = "%s (actuelle)"
L["CONDITION_COMBAT_BLOCKED"] =
	"Indisponible quand l'option Quand est réglée sur En combat ou Hors combat. La macro ne fait déjà rien dans l'autre cas, donc cette condition serait toujours remplie, ou jamais."
L["CONDITION_RIGHT_CLICK_BLOCKED"] =
	"Indisponible quand Clic droit pour %s est activé dans Sorts groupés, ce qui utilise déjà le clic droit. Désactivez cette option pour utiliser le clic droit ici."

-- Page: Cast Sequence
L["MENU_GROUP_CAST_SEQUENCE"] = "Séquence de sorts"
-- TRANSLATORS: how many spells a Cast Sequence casts in turn, the macro's own included ("3 Steps").
L["MENU_CAST_SEQUENCE_STEPS"] = "%d étapes"
-- TRANSLATORS: the panel's title after the spell's name and "//" ("Corruption // Cast Sequence").
L["CAST_SEQUENCE_TITLE"] = "Séquence de sorts"
L["CAST_SEQUENCE_HINT"] =
	"Chaque pression lance l'étape suivante. Une étape qui échoue est retentée à la pression suivante."
L["CAST_SEQUENCE_FIRST"] = "En premier"
L["CAST_SEQUENCE_FIRST_DESCRIPTION"] = "Le sort propre à la macro passe toujours en premier."
L["CAST_SEQUENCE_ADD"] = "+ Ajouter une étape"
L["CAST_SEQUENCE_ADD_DESCRIPTION"] = "Ajoute une étape à la fin. Choisissez ensuite le sort qu'elle lance."
L["CAST_SEQUENCE_ADD_LIMIT"] =
	"Jusqu'à %d étapes après celle de la macro. Chacune s'ajoute au texte de la macro, limité à 255 octets."
L["CAST_SEQUENCE_CANNOT_PICK"] =
	"Seul un sort appris, à l'exception de Tir, peut être une étape d'une séquence de sorts."
L["CAST_SEQUENCE_ACTION_DROP"] = "Le lancer à cette étape"
L["CAST_SEQUENCE_ACTION_USE"] = "Utiliser dans la séquence de sorts"
L["CAST_SEQUENCE_REMOVE_DESCRIPTION"] = "Retire cette étape."
L["CAST_SEQUENCE_REORDER_DESCRIPTION"] = "Faites-la glisser sur une autre étape pour l'y déplacer."
L["CAST_SEQUENCE_END"] = "Après la dernière étape"
L["CAST_SEQUENCE_END_LOOP"] = "Recommencer"
L["CAST_SEQUENCE_END_STOP"] = "Arrêt"
L["CAST_SEQUENCE_RESET"] = "Recommencer quand"
L["CAST_SEQUENCE_RESET_NEVER"] = "Désactivé"
L["CAST_SEQUENCE_RESET_TARGET"] = "La cible change"
L["CAST_SEQUENCE_RESET_COMBAT"] = "Le combat se termine"
L["CAST_SEQUENCE_RESET_SHIFT"] = "Maj enfoncée"
L["CAST_SEQUENCE_RESET_CTRL"] = "Ctrl enfoncée"
L["CAST_SEQUENCE_RESET_ALT"] = "Alt enfoncée"
L["CAST_SEQUENCE_RESET_SECONDS_MENU"] = "Secondes d'inactivité"
L["CAST_SEQUENCE_RESET_SECONDS_OFF"] = "Désactivé"
-- TRANSLATORS: the Seconds Idle row's value, the seconds it waits ("5 Seconds").
L["CAST_SEQUENCE_RESET_SECONDS_VALUE"] = "%d secondes"
L["CAST_SEQUENCE_STOP_NO_RESET"] =
	"S'arrête pour de bon. Après la dernière étape, cette macro ne fait plus rien tant que vous ne la modifiez pas ou ne rechargez pas. Pour la relancer, choisissez une option dans Recommencer quand ou Secondes d'inactivité."
L["CAST_SEQUENCE_PET_BLOCKED"] =
	"En attente tant que l'option Lancer s'il est invoqué lance %s, car elle écrit sa propre ligne de lancement. Désactivez-la pour utiliser la séquence."
L["CAST_SEQUENCE_SLOT_DESCRIPTION"] =
	"Cliquez ici, puis cliquez sur un sort de la page pour le lancer à cette étape. Vous pouvez aussi faire glisser un sort de la page sur cet emplacement."
-- TRANSLATORS: the spell's note on the page, counting the spells its Cast Sequence casts in turn ("3-Step Sequence").
L["SUBTEXT_CAST_SEQUENCE"] = "Séquence en %d étapes"

-- Page: Settings Menu
L["SETTINGS_SHOW_ALL_RANKS"] = "Afficher tous les rangs des sorts"
L["SETTINGS_SHOW_GROUPED_SPELLS"] = "Afficher les sorts groupés"
L["SETTINGS_SHOW_UNLEARNED"] = "Afficher les sorts non appris"
L["SETTINGS_MARK_ALL_PLACED"] = "Marquer tous les sorts comme placés"
L["SETTINGS_MARK_ALL_PLACED_DESCRIPTION"] =
	"Plus aucune macro de cette page ne brille, qu'elle soit sur vos barres ou non. Un sort appris plus tard brille tant que vous ne l'avez pas placé. Surligner à nouveau les sorts non placés, dans le menu de l'engrenage, annule cela."
L["SETTINGS_HIGHLIGHT_AGAIN"] = "Surligner à nouveau les sorts non placés"
L["SORT_BY_CATEGORY"] = "Trier par catégorie"
L["SORT_BY_SCHOOL"] = "Trier par école"
L["CATEGORY_ATTACKS"] = "Attaques"
L["CATEGORY_FINISHERS"] = "Coups de grâce"
L["CATEGORY_CROWD_CONTROL"] = "Contrôle de foule"
L["CATEGORY_HYBRID"] = "Hybride"
L["CATEGORY_HEALS"] = "Soins"
L["CATEGORY_BUFFS"] = "Améliorations"
L["CATEGORY_OFFENSIVE_COOLDOWNS"] = "Temps de recharge offensifs"
L["CATEGORY_DEFENSIVE_COOLDOWNS"] = "Temps de recharge défensifs"
L["CATEGORY_SELF_BUFFS"] = "Améliorations personnelles"
L["CATEGORY_SHOCKS"] = "Horions"
L["CATEGORY_TRAPS"] = "Pièges"
L["CATEGORY_TOTEMS"] = "Totems"
L["CATEGORY_SEALS"] = "Sceaux"
L["CATEGORY_BLESSINGS"] = "Bénédictions"
L["CATEGORY_CURSES"] = "Malédictions"
L["CATEGORY_PETS"] = "Familiers"
L["KIND_RESURRECT"] = "Résurrections"
L["CATEGORY_TELEPORTS"] = "Téléportations et portails"
L["CATEGORY_UTILITY"] = "Utilitaires"
L["CATEGORY_THREAT"] = "Provocations et menace"
L["SUBCATEGORY_BASIC_ATTACKS"] = "Attaques de base"
L["CATEGORY_STANCES"] = "Postures"
L["CATEGORY_FORMS"] = "Formes"
L["CATEGORY_AURAS"] = "Auras"
L["CATEGORY_ASPECTS"] = "Aspects"
L["CATEGORY_RACIALS"] = "Capacités raciales"
L["CATEGORY_TRACKING"] = "Pistage"
L["CATEGORY_PROFESSIONS"] = "Métiers"

-- Page: Macro Buttons
-- TRANSLATORS: each note fills the small slot under a macro button, so keep it short.
L["SUBTEXT_PET"] = "Familier"
L["SUBTEXT_CURSOR"] = "Curseur"
L["SUBTEXT_STANCE"] = "Posture"
L["SUBTEXT_USE_ITEMS"] = "Objets"
L["SUBTEXT_PET_ATTACK"] = "Attaque familier"
L["SUBTEXT_DYNAMIC_RANK"] = "Rang dyn."
L["SUBTEXT_DYNAMIC_ITEM"] = "Objet dyn."
L["SUBTEXT_DYNAMIC_RANK_ITEM"] = "Rang dyn., Objet dyn."
L["SUBTEXT_MAX_RANK"] = "Rang maximum"
L["SUBTEXT_TARGET_ENEMY"] = "Ennemi proche"
L["SUBTEXT_TARGET_FRIEND"] = "Allié proche"
L["SUBTEXT_TARGET_PRIORITY"] = "Cible"
L["SUBTEXT_GROUPED_SPELLS"] = "Groupés"
L["SUBTEXT_ONCE_PER_COMBAT"] = "1x par combat"
L["SUBTEXT_ONCE_PER_TARGET"] = "1x par cible"
L["SUBTEXT_NO_COMBAT"] = "Hors combat"
L["SUBTEXT_LEAVE_FORM"] = "Quitte la forme"
L["SUBTEXT_NO_TOGGLE"] = "Jamais désactivé"
L["SUBTEXT_WAND"] = "Baguette"
L["SUBTEXT_START_ATTACK"] = "Attaque auto"
L["SUBTEXT_STOP_ATTACK"] = "Stop attaque"
L["SUBTEXT_STOP_CASTING"] = "Interrompt"
L["SUBTEXT_STOP_IF_CHANNELING"] = "Pas en canalisation"
L["SUBTEXT_STOP_IF_STEALTHED"] = "Pas en camouflage"
L["SUBTEXT_HIDE_ERRORS"] = "Sans erreurs"
L["SUBTEXT_MUTE_ERRORS"] = "Erreurs muettes"
L["SUBTEXT_OPTIONS_COUNT"] = "%d options"
L["SUBTEXT_TOO_LONG"] = "Trop longue"
L["SUBTEXT_LEARN_LEVEL"] = "Niveau %d"
L["SUBTEXT_TALENT"] = "Talent"
L["SUBTEXT_LEARN_RANK"] = "Apprendre %s"
L["SUBTEXT_SOURCE_LEVEL"] = "%s, %s"
L["SUBTEXT_TEACH_PET"] = "Enseigner au familier"

-- Page: Macro Tooltip
L["TOOLTIP_NOT_LEARNED"] = "Pas encore appris"
L["TOOLTIP_LEARN_LEVEL"] = "Votre maître de classe l'enseigne au niveau %d."
L["TOOLTIP_LEARN_TALENT"] = "S'apprend avec vos talents."
L["TOOLTIP_NOT_ON_BARS"] = "Pas sur vos barres d'action"
L["TOOLTIP_TOO_LONG"] = "Trop longue avec %d / %d octets. Désactivez une option pour la raccourcir."
L["TOOLTIP_OPTIONS_ON"] = "Options activées : %s"
L["TOOLTIP_KEY_CLICK_DRAG"] = "Clic ou glisser"
L["TOOLTIP_ACTION_PLACE_ON_BAR"] = "Placer sur vos barres d'action"
L["TOOLTIP_KEY_RIGHT_CLICK"] = "Clic droit"
L["TOOLTIP_ACTION_MACRO_OPTIONS"] = "Options de la macro"
-- A consumable's tile: what its right-click opens, then that menu's first row, %s its options page's name ("Bandages Settings").
L["TOOLTIP_ACTION_CONSUMABLE_SETTINGS"] = "Réglages et liste d'exclusion"
L["MENU_CONSUMABLE_SETTINGS"] = "Réglages : %s"
L["TOOLTIP_KEY_MIDDLE_CLICK"] = "Clic milieu"
L["TOOLTIP_ACTION_RESET_OPTIONS"] = "Réinitialiser les options de la macro"
-- TRANSLATORS: the category menu's last action; %d and %s as in MENU_CATEGORY_TITLE ("Reset All 6 Heals").
L["TOOLTIP_ACTION_RESET_CATEGORY"] = "Réinitialiser %2$s (%1$d)"
L["CHAT_MACRO_OPTIONS_RESET"] = "%s a retrouvé ses options par défaut."
L["CHAT_CATEGORY_OPTIONS_RESET"] = "Toutes les macros de %s ont retrouvé leurs options par défaut."
-- The question before a reset, then one of the notes under it; a macro with neither resets without asking.
L["POPUP_RESET_MACRO"] = "Réinitialiser les options de la macro de %s ?"
L["POPUP_RESET_MACRO_BOTH"] = "Ses conditions et sa séquence de sorts sont aussi effacées."
L["POPUP_RESET_MACRO_CONDITIONALS"] = "Ses conditions sont aussi effacées."
L["POPUP_RESET_MACRO_SEQUENCE"] = "Sa séquence de sorts est aussi effacée."
-- The question before a delete, then the same notes; one with neither note asks only when the macro is a Duplicate.
L["POPUP_DELETE_MACRO"] = "Supprimer la macro de %s ?"
L["POPUP_RESET_CATEGORY"] = "Réinitialiser les options de toutes les macros de %s ?"
L["POPUP_RESET_CATEGORY_NOTE"] = "Leurs conditions et leurs séquences de sorts sont aussi effacées."

-- TRANSLATORS: %s is a spell's name, the gold title of its macro's part of a tile's tooltip, "GtG" on its right ("Immolate Macro").
L["TOOLTIP_MACRO_HEADING"] = "Macro %s"

L["TOOLTIP_KEY_CLICK"] = "Clic"
-- What's Next rows' click lines: a spell row turns the Enhanced Spellbook to its tile, a pet ability row opens the Pet Spellbook tab.
L["WHATS_NEXT_CLICK_SPELL"] = "Afficher dans le Grimoire enrichi"
L["WHATS_NEXT_CLICK_PET"] = "Afficher dans le Grimoire du familier"

-- Page: Layout
L["PAGE_EMPTY"] = "Pas encore de macros. Rendez visite à votre maître de classe pour apprendre vos premiers sorts."
-- TRANSLATORS: %s is the filter's show-everything choice, FILTER_ALL_CATEGORIES or FILTER_ALL_SCHOOLS.
L["PAGE_NO_MATCHES"] = "Aucune macro ne correspond. Videz le champ du filtre ou choisissez %s."
-- TRANSLATORS: the page while FILTER_NOT_ON_BARS is picked and every macro is placed; %s as in PAGE_NO_MATCHES.
L["PAGE_ALL_ON_BARS"] = "Tout est déjà sur vos barres. Choisissez %s pour voir tous les sorts."
L["PAGE_FILTER"] = "Filtrer les sorts"
L["FILTER_ALL_SCHOOLS"] = "Toutes les écoles"
L["FILTER_ALL_CATEGORIES"] = "Toutes les catégories"
-- The filter's choice of the macros that glow, short for TOOLTIP_NOT_ON_BARS.
L["FILTER_NOT_ON_BARS"] = "Pas sur vos barres"
L["PAGE_MACRO_SLOTS"] = "Emplacements de macros"
L["TOOLTIP_MACRO_SLOTS"] =
	"Chaque macro que vous placez occupe un emplacement de macro. Les emplacements de personnage appartiennent à ce personnage et se remplissent en premier. Les emplacements généraux sont partagés par tous les personnages de votre compte."
L["PAGE_MACRO_GENERAL"] = "Générales"
L["PAGE_MACRO_CHARACTER"] = "Personnage"
L["PAGE_NO_MATCHES_FOR"] = 'Aucun sort ne correspond à "%s".'
-- after a category's count, where it carries on from the column before
L["PAGE_CONTINUED"] = "(suite)"

-- What's Next? Tab: the window's second tab and its title before "// GtG"
L["WHATS_NEXT_TITLE"] = "Et ensuite ?"
L["WHATS_NEXT_EMPTY"] = "Aucun sort à afficher."
-- The same page while Show Known Spells is off: %s is that toggle's name (WHATS_NEXT_SHOW_KNOWN).
L["WHATS_NEXT_EMPTY_KNOWN_HIDDEN"] =
	"Rien de nouveau à apprendre pour le moment. Cochez %s dans le menu de l'engrenage pour voir ce que vous avez appris."
L["WHATS_NEXT_ALL_SOURCES"] = "Toutes les sources"
L["WHATS_NEXT_ANY_LEVEL"] = "Tous les niveaux"
-- TRANSLATORS: %s is a spell's rank or "Passive", after its name ("Rend (Rank 2)").
L["WHATS_NEXT_SUBTEXT"] = "(%s)"
-- at the top while a class trainer's window is open with spells to learn: the count follows the first
L["WHATS_NEXT_TRAIN_AVAILABLE"] = "Disponible maintenant"
L["WHATS_NEXT_TRAIN_ALL"] = "Tout apprendre"
-- before their summed cost, in coins
L["WHATS_NEXT_TRAIN_TOTAL"] = "Total"
-- TRANSLATORS: asked before Train All buys; %d is how many spells, %s their summed cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM"] = "Apprendre %d sorts pour %s ?"
-- TRANSLATORS: the same question when the trainer offers just one spell; %s is its cost in coins.
L["WHATS_NEXT_TRAIN_ALL_CONFIRM_ONE"] = "Apprendre 1 sort pour %s ?"
-- TRANSLATORS: printed, and shown on the Train All strip, when Train All stops for gold. %d is how many it bought, %d how many were confirmed, %s the gold spent in coins, %s the spell it couldn't afford, a link with its rank ("[Frostbolt] (Rank 4)").
L["TRAIN_ALL_OUT_OF_GOLD"] = "%d sur %d appris pour %s. Pas assez d'or pour %s."
-- TRANSLATORS: the same, when it couldn't afford even the first spell; %s is that spell with its rank.
L["TRAIN_ALL_NO_GOLD"] = "Pas assez d'or pour %s."

--[[
    TRANSLATORS: printed on a level-up as a header; the spells the character can learn now print under it,
    one to a line ("[Moonfire] (Rank 3)").
]]
L["LEVEL_UP_SPELLS"] = "Vous pouvez maintenant apprendre :"
-- the header over the spells from earlier levels still not learned, listed the same way
L["LEVEL_UP_SPELLS_NOT_LEARNED"] = "N'oubliez pas, vous pouvez aussi apprendre :"
-- the same two for a hunter's pet, and a warlock's grimoires (the first only)
L["LEVEL_UP_PET_SPELLS"] = "Votre familier peut maintenant apprendre :"
L["LEVEL_UP_PET_SPELLS_NOT_LEARNED"] = "N'oubliez pas, votre familier peut aussi apprendre :"
L["LEVEL_UP_DEMON_SPELLS"] = "Vos démons peuvent maintenant apprendre :"

-- What's Next? Tab: section headers, and the counts in the footer
L["WHATS_NEXT_STATUS_AVAILABLE"] = "Disponibles maintenant"
L["WHATS_NEXT_STATUS_SOON"] = "Bientôt disponibles"
L["WHATS_NEXT_STATUS_LATER"] = "Pas encore disponibles"
L["WHATS_NEXT_STATUS_MISSING"] = "Requiert un autre sort"
L["WHATS_NEXT_STATUS_TALENT"] = "Talents non pris"
L["WHATS_NEXT_STATUS_TALENT_RUNE"] = "Talents et runes non pris"
L["WHATS_NEXT_STATUS_KNOWN"] = "Connus"

-- What's Next? Tab: each row's status at its right under Sort by Level
L["WHATS_NEXT_SHORT_AVAILABLE"] = "Disponible"
L["WHATS_NEXT_SHORT_SOON"] = "Bientôt"
L["WHATS_NEXT_SHORT_LATER"] = "Pas encore"
L["WHATS_NEXT_SHORT_MISSING"] = "Requiert un autre sort"
L["WHATS_NEXT_SHORT_TALENT"] = "Non pris"
L["WHATS_NEXT_SHORT_KNOWN"] = "Connu"

-- What's Next? Tab: where a spell is learned
L["WHATS_NEXT_SOURCE_START"] = "Sort de départ"
L["WHATS_NEXT_SOURCE_TRAINER"] = "Maître de classe"
L["WHATS_NEXT_SOURCE_BOOK"] = "Livre"
L["WHATS_NEXT_SOURCE_QUEST"] = "Quête"
L["WHATS_NEXT_SOURCE_TALENT"] = "Talent"
L["WHATS_NEXT_SOURCE_RUNE"] = "Rune"

-- What's Next? Tab: a row's tooltip, under the spell's own
L["WHATS_NEXT_TOOLTIP_SOURCE"] = "Source d'apprentissage"
L["WHATS_NEXT_TOOLTIP_LEVEL"] = "Niveau requis"
L["WHATS_NEXT_TOOLTIP_HOW_START"] = "Votre classe commence avec ce sort."
L["WHATS_NEXT_TOOLTIP_HOW_TRAINER"] = "Votre maître de classe l'enseigne."
L["WHATS_NEXT_TOOLTIP_HOW_BOOK"] = "Un objet l'enseigne, comme un livre trouvé en donjon ou en raid."
L["WHATS_NEXT_TOOLTIP_HOW_QUEST"] = "Une quête de classe l'enseigne. Votre maître de classe peut vous y orienter."
L["WHATS_NEXT_TOOLTIP_HOW_TALENT"] = "Dépensez un point de talent dessus pour l'apprendre."
L["WHATS_NEXT_TOOLTIP_HOW_RUNE"] = "Gravez sa rune pour l'apprendre."
-- TRANSLATORS: %s is a spell's name, with its rank where it has one ("Learn Rend (Rank 1) first.").
L["WHATS_NEXT_TOOLTIP_NEEDS"] = "Apprenez d'abord %s."
-- TRANSLATORS: %s is a spell's name, the gold title over the list of its ranks, "GtG" on its right ("Immolate Ranks").
L["WHATS_NEXT_TOOLTIP_RANKS"] = "Rangs de %s"
L["TOOLTIP_KEY_SHIFT_CLICK"] = "Maj + Clic gauche"
L["TOOLTIP_ACTION_LINK_IN_CHAT"] = "Insérer un lien dans le chat"

-- What's Next? Tab: the sort dropdown and the settings menu
L["WHATS_NEXT_SORT_AVAILABILITY"] = "Trier par disponibilité"
L["WHATS_NEXT_SORT_LEVEL"] = "Trier par niveau"
L["WHATS_NEXT_SHOW_KNOWN"] = "Afficher les sorts connus"
L["WHATS_NEXT_SHOW_TALENTS"] = "Afficher les talents non pris"
L["WHATS_NEXT_SHOW_TALENTS_RUNES"] = "Afficher les talents et runes non pris"

-- Pet Spellbook Tab: a pet class's third tab and its title before "// GtG"
L["PET_SPELLBOOK_TITLE"] = "Grimoire du familier"
L["PET_SPELLBOOK_EMPTY"] = "Votre familier n'a aucun sort à afficher."
L["PET_SPELLBOOK_NO_PET"] = "Aucun familier présent. Invoquez votre familier pour voir ses sorts."
-- its section headers
L["PET_SPELLBOOK_STATUS_ABILITY"] = "Capacités"
L["PET_SPELLBOOK_STATUS_PASSIVE"] = "Passif"
-- at an ability's right: whether the pet casts it on its own
L["PET_SPELLBOOK_AUTOCAST_ON"] = "Incantation auto activée"
L["PET_SPELLBOOK_AUTOCAST_OFF"] = "Incantation auto désactivée"

-- Pet What's Next? Tab: a hunter's or warlock's fourth tab and its title before "// GtG"
L["WHATS_NEXT_PET_TITLE"] = "Familier : et ensuite ?"
L["WHATS_NEXT_PET_EMPTY"] = "Aucune capacité de familier à afficher."
-- The same page while Show Known Abilities is off: %s is that toggle's name (WHATS_NEXT_PET_SHOW_KNOWN).
L["WHATS_NEXT_PET_EMPTY_KNOWN_HIDDEN"] =
	"Rien de nouveau à apprendre pour le moment. Cochez %s dans le menu de l'engrenage pour voir ce que votre familier connaît."
-- the footer's right: the pet out, or that there's none
-- TRANSLATORS: the first %s is the pet's name, %d its level, the second %s its family ("Fang, Level 23 Wolf").
L["WHATS_NEXT_PET_FOOTER"] = "%1$s, %3$s de niveau %2$d"
-- TRANSLATORS: %s is the game's own "Training Points", the first %d the points left, the second the total.
L["WHATS_NEXT_PET_FOOTER_TRAINING_POINTS"] = "%s : %d sur %d"
L["WHATS_NEXT_PET_NO_PET"] = "Aucun familier présent. Affichage de ce que vous avez appris avec Dressage des bêtes."
L["WHATS_NEXT_PET_NO_PET_SUMMON"] =
	"Aucun familier présent. Appelez votre familier pour voir ce qu'il connaît déjà."
L["WHATS_NEXT_PET_NO_DEMON"] = "Aucun démon présent. Invoquez-en un pour voir ce qu'il connaît déjà."

-- Pet What's Next? Tab: the pet's own section headers (the rest are the What's Next? tab's)
L["WHATS_NEXT_PET_STATUS_TEACH"] = "Prêtes à enseigner"
L["WHATS_NEXT_PET_STATUS_OTHER"] = "Capacités d'autres familles"
L["WHATS_NEXT_PET_SHORT_TEACH"] = "Prête à enseigner"
L["WHATS_NEXT_PET_SHORT_OTHER"] = "Autre famille"

-- Pet What's Next? Tab: where the hunter learns an ability
L["WHATS_NEXT_PET_SOURCE_TRAINER"] = "Maître des familiers"
L["WHATS_NEXT_PET_SOURCE_HUNTER_TRAINER"] = "Maître des chasseurs"
L["WHATS_NEXT_PET_SOURCE_TAMING"] = "Apprivoisement"
L["WHATS_NEXT_PET_SOURCE_DEMON_TRAINER"] = "Maître des démons"

-- Pet What's Next? Tab: a row's tooltip, under the ability's own
L["WHATS_NEXT_PET_TOOLTIP_LEVEL"] = "Niveau de familier requis"
L["WHATS_NEXT_PET_TOOLTIP_HOW_TRAINER"] =
	"Un maître des familiers vous l'enseigne. Enseignez-la ensuite à votre familier avec Dressage des bêtes."
L["WHATS_NEXT_PET_TOOLTIP_HOW_HUNTER_TRAINER"] = "Votre maître des chasseurs l'enseigne au familier présent."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING"] =
	"Apprivoisez une bête qui la connaît et combattez à ses côtés jusqu'à l'apprendre. Enseignez-la ensuite avec Dressage des bêtes à tout familier capable de l'apprendre."
L["WHATS_NEXT_PET_TOOLTIP_HOW_TAMING_NEW_PET"] =
	"Apprivoisez une bête qui la connaît, et votre nouveau familier l'aura déjà. Rien ne l'enseigne à un familier que vous avez déjà."
L["WHATS_NEXT_PET_TOOLTIP_HUNTER_KNOWS"] =
	"Vous la connaissez. Enseignez-la à votre familier avec Dressage des bêtes."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER"] =
	"Achetez son grimoire auprès d'un maître des démons, puis utilisez-le pendant que le démon qui l'apprend est invoqué."
L["WHATS_NEXT_PET_TOOLTIP_HOW_DEMON_TRAINER_TEACHES"] = "Votre maître des démons l'enseigne."
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE"] = "Grimoire"
L["WHATS_NEXT_PET_TOOLTIP_GRIMOIRE_IN_BAGS"] =
	"Son grimoire est dans vos sacs. Utilisez-le pendant que ce démon est invoqué."
L["WHATS_NEXT_PET_TOOLTIP_OTHER"] = "Votre familier ne peut pas l'apprendre."
L["WHATS_NEXT_PET_TOOLTIP_BEASTS"] = "Bêtes qui la connaissent"

-- Pet What's Next? Tab: the settings menu (its sort is the What's Next? tab's)
L["WHATS_NEXT_PET_SHOW_KNOWN"] = "Afficher les capacités connues"
L["WHATS_NEXT_PET_SHOW_OTHER"] = "Afficher les capacités d'autres familles"

L["OPTIONS_KEY_BINDINGS_HEADER"] = "Raccourcis clavier"
L["OPTIONS_KEY_SET"] = "Définir la touche"
L["OPTIONS_KEY_SET_DESCRIPTION"] = "Ouvre la liste des raccourcis clavier du jeu, où Good to Go a sa propre section."
L["OPTIONS_KEY_BINDING_TOGGLE_DESCRIPTION"] =
	"Ouvre et ferme le Grimoire enrichi. Il a aussi son propre onglet dans votre grimoire."
L["OPTIONS_KEY_BINDING_BUFF_DESCRIPTION"] =
	"Lance la prochaine amélioration proposée par votre fenêtre Corvée d'améliorations, une par pression, hors combat."
L["OPTIONS_BUFF_KEY_MACRO_DESCRIPTION"] =
	"Pour l'activer depuis une macro, copiez-y la ligne ci-dessous. Cliquez dessus, puis appuyez sur Ctrl+A et Ctrl+C."
L["OPTIONS_ABILITY_TOOLTIPS_HEADER"] = "Infobulles des rangs de sorts"
L["OPTIONS_ABILITY_TOOLTIPS_DESCRIPTION"] =
	"L'infobulle de chaque capacité liste ses rangs, chacun marqué Connu ou avec le niveau requis. C'est un moyen rapide de vérifier que vous utilisez votre meilleur rang, pour toujours jouer à votre meilleur niveau. Les rangs ne s'affichent pas en combat, pour que vos infobulles restent courtes quand ça compte."
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE"] = "Activer les infobulles des rangs de sorts"
L["OPTIONS_ABILITY_TOOLTIPS_ENABLE_DESCRIPTION"] =
	"Ajoute les rangs de chaque capacité à son infobulle sur vos barres d'action, dans le grimoire du jeu et dans d'autres add-ons. Désactivé, ces infobulles restent telles que le jeu les affiche. La fenêtre du Grimoire enrichi affiche les rangs dans tous les cas."
L["OPTIONS_SWAP_NEW_RANKS"] = "Placer les nouveaux rangs sur vos barres"
L["OPTIONS_SWAP_NEW_RANKS_DESCRIPTION"] =
	"Quand vous fermez la fenêtre d'un maître de classe, chaque sort que vous venez d'apprendre prend la place de ses rangs inférieurs sur vos barres d'action. En combat, cela attend la fin du combat."
--[[
    TRANSLATORS: printed once a trainer visit's new ranks are on the bars. %s is the spell's link, then its old and
    new rank numbers; the BARS form ends with the number of action buttons.
]]
L["SPELLBOOK_RANK_SWAP_ONE_BAR"] = "%s rang %d remplacé par le rang %d sur 1 bouton."
L["SPELLBOOK_RANK_SWAP_BARS"] = "%s rang %d remplacé par le rang %d sur %d boutons."
-- the same for several spells: how many spells, then how many action buttons
L["SPELLBOOK_RANK_SWAP_SPELLS"] = "Nouveaux rangs de %d sorts placés sur %d boutons."
-- The spellbook gear menu's button, every spell button on your bars to its highest known rank, and how many it would change.
L["SPELLBOOK_UPDATE_OLD_RANKS"] = "Mettre à jour les anciens rangs sur vos barres"
-- { number of buttons }
L["SPELLBOOK_UPDATE_OLD_RANKS_COUNT"] = "%d boutons"
L["SPELLBOOK_UPDATE_OLD_RANKS_ONE"] = "1 bouton"
L["OPTIONS_DELETE_MACROS_HEADER"] = "Supprimer les macros"
L["OPTIONS_DELETE_MACROS_DESCRIPTION"] =
	"Supprime les macros créées par le Grimoire enrichi, ce qui les retire aussi de vos barres d'action. Vos propres macros ne sont jamais touchées, et la page recrée chacune d'elles quand vous cliquez dessus ou la faites glisser."
-- The character row's caption, beside its Delete button (OPTIONS_DELETE); the General row reads the client's GENERAL_MACROS.
L["OPTIONS_DELETE_CHARACTER_MACROS_CAPTION"] = "Macros de ce personnage"
L["OPTIONS_DELETE"] = "Supprimer"
L["OPTIONS_DELETE_CHARACTER_MACROS_DESCRIPTION"] =
	"Supprime les macros du Grimoire enrichi de l'onglet de macros de ce personnage. Vos autres personnages gardent les leurs jusqu'à ce que vous fassiez de même sur eux."
L["OPTIONS_DELETE_CHARACTER_MACROS_CONFIRM"] =
	"Supprimer toutes les macros du Grimoire enrichi sur ce personnage ? Elles sont aussi retirées de vos barres d'action."
L["OPTIONS_DELETE_GENERAL_MACROS_DESCRIPTION"] =
	"Supprime les macros du Grimoire enrichi de l'onglet Macros générales, partagé par tous les personnages de votre compte, si bien que vos autres personnages y perdent aussi les leurs."
L["OPTIONS_DELETE_GENERAL_MACROS_CONFIRM"] =
	"Supprimer toutes les macros générales du Grimoire enrichi ? Tous les personnages de votre compte les perdent, et elles sont aussi retirées de vos barres d'action."

-- Key Bindings
L["BINDING_TOGGLE_PAGE"] = "Afficher/masquer le Grimoire enrichi"

L["CHAT_KEY_BINDINGS_IN_COMBAT"] =
	"Par mesure de sécurité, la liste des raccourcis clavier ne peut pas être ouverte en combat."
L["KEY_BINDINGS_LOCATION"] = "Ouvrez le menu du jeu, puis %s, puis %s, et cherchez la section Good to Go."

-- Macro errors and prints: the Enhanced Spellbook's, then the Consumable Macros' too-long notice.
L["ERROR_MACRO_SLOTS_FULL"] =
	"Aucun emplacement de macro libre. Supprimez quelques-unes de vos macros dans /m pour faire de la place."
L["ERROR_MACRO_WINDOW_OPEN"] = "Fermez d'abord la fenêtre des macros."
L["ERROR_MACRO_COMBAT"] = "Les macros ne peuvent pas changer en combat. Réessayez une fois le combat terminé."
L["CHAT_MACROS_DELETED"] = "%d macros supprimées."
L["CHAT_MACROS_DELETED_ONE"] = "1 macro supprimée."
L["CHAT_MACRO_TOO_LONG"] =
	'La macro "%s" fait %d octets avec ses options activées, au-delà des %d qu\'une macro peut contenir. Désactivez une option pour la raccourcir.'
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'La macro "%s" fait %d octets, au-delà des %d qu\'une macro peut contenir, donc sa dernière ligne est coupée.'

--------------------------------------------------------------------------------
-- Currency Replenish
--------------------------------------------------------------------------------

--[[
    Currency Replenish: the coins tab on the mailbox and its window
    (Features/Currency-Replenish/). The tab's menu opens or closes the window; the
    window's title is CURRENCY_REPLENISH // ADDON_SHORT_NAME.
]]
L["CURRENCY_REPLENISH"] = "Réapprovisionnement de monnaie"
L["CURRENCY_REPLENISH_OPEN"] = "Ouvrir Réapprovisionnement de monnaie"
L["CURRENCY_REPLENISH_CLOSE"] = "Fermer Réapprovisionnement de monnaie"
L["CURRENCY_REPLENISH_OPTIONS"] = "Options"
L["CURRENCY_REPLENISH_ALL_SETTINGS"] = "Tous les réglages de Réapprovisionnement de monnaie"

-- The window's Bank line and its column heads. RECORDED_AGO is the note atop a character's Target Amount menu; %s is how long ago.
L["CURRENCY_REPLENISH_BANK"] = "Banque"
L["CURRENCY_REPLENISH_NO_BANK"] = "Aucune"
L["CURRENCY_REPLENISH_CHARACTER"] = "Personnage"
L["CURRENCY_REPLENISH_GOLD_NOW"] = "Montant actuel"
L["CURRENCY_REPLENISH_KEEPS"] = "Montant cible"
L["CURRENCY_REPLENISH_RECORDED_AGO"] = "Relevé il y a %s"

-- A gray note atop the bank character's Target Amount list, which holds only Off.
L["CURRENCY_REPLENISH_BANK_NOTE"] = "Votre banque envoie l'or, elle n'est donc jamais réapprovisionnée."

-- The Target Amount list's last row, its popup (%s is the character's name; it takes whole gold, and an empty box means Off), and the Skip Top-Ups Under 1g switch (%s is 1 gold with its coin icon).
L["CURRENCY_REPLENISH_OTHER_AMOUNT"] = "Autre montant"
L["CURRENCY_REPLENISH_KEEPS_FOR"] = "Montant cible de %s, en or\n\nLaissez vide pour le désactiver."
L["CURRENCY_REPLENISH_SKIP_SMALL"] = "Ignorer les compléments sous %s"
L["CURRENCY_REPLENISH_SKIP_SMALL_DESCRIPTION"] =
	"Le réapprovisionnement laisse de côté un personnage à qui il manque moins de %s, ce qui ne vaut pas un courrier."

-- The window's red button, Replenish on the bank and Send Excess to Bank anywhere else. The reasons show under it while it can't be pressed; in AT_KEEPS, %s is what the character keeps.
L["CURRENCY_REPLENISH_REPLENISH"] = "Réapprovisionner"
L["CURRENCY_REPLENISH_SEND_EXCESS"] = "Envoyer l'excédent à la banque"
L["CURRENCY_REPLENISH_REASON_SENDING"] = "Envoi."
L["CURRENCY_REPLENISH_REASON_NO_BANK"] = "Choisissez d'abord une banque."
L["CURRENCY_REPLENISH_REASON_NO_KEEPS"] = "Réglez d'abord votre Montant cible."
L["CURRENCY_REPLENISH_REASON_AT_KEEPS"] = "À votre montant cible de %s ou en dessous."
L["CURRENCY_REPLENISH_REASON_FULL"] = "Tout le monde est plein."
-- In place of "Everyone is full." while this character is the only one recorded.
L["CURRENCY_REPLENISH_REASON_ALONE"] = "Connectez-vous avec vos autres personnages pour les ajouter ici."
-- In place of "Everyone is full." while every other character's Target Amount is Off.
L["CURRENCY_REPLENISH_REASON_NO_TARGETS"] = "Réglez d'abord le Montant cible d'un personnage."
L["CURRENCY_REPLENISH_REASON_NO_GOLD"] = "Pas assez d'or."

-- Chat after a send. %s is gold and %s a character, except where %d counts characters. OUT_OF_GOLD's %s is a list of SHORT_BY lines.
L["CURRENCY_REPLENISH_SENT"] = "%s envoyé à %s."
L["CURRENCY_REPLENISH_REPLENISHED"] = "%d personnages réapprovisionnés avec %s."
L["CURRENCY_REPLENISH_REPLENISHED_ONE"] = "%d personnage réapprovisionné avec %s."
L["CURRENCY_REPLENISH_SHORT_BY"] = "Il manque %2$s à %1$s"
L["CURRENCY_REPLENISH_OUT_OF_GOLD"] = "Plus d'or. %s."
L["CURRENCY_REPLENISH_STOPPED_FAILED"] = "Arrêté à %s. Le courrier n'est pas parti."
L["CURRENCY_REPLENISH_STOPPED_MAILBOX"] = "Arrêté à %s. La boîte aux lettres s'est fermée."
L["CURRENCY_REPLENISH_STOPPED_GOLD"] = "Arrêté à %s. Pas assez d'or pour le courrier."

-- Its options page's name, the feature's switch, and the description at the top of that page.
L["TAB_CURRENCY_REPLENISH"] = "Réapprovisionnement de monnaie"
L["SWITCH_CURRENCY_REPLENISH"] = "Activer Réapprovisionnement de monnaie"
L["SWITCH_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Ajoute un onglet de pièces à la boîte aux lettres. Vos personnages envoient à votre personnage banque l'or au-delà de ce qu'ils gardent, et la banque les remet à ce montant. Désactivé retire l'onglet ; votre banque et vos montants cibles restent enregistrés."
L["OPTIONS_CURRENCY_REPLENISH_DESCRIPTION"] =
	"Choisissez un personnage banque et l'or que garde chaque personnage, depuis l'onglet de pièces de la boîte aux lettres. Vos autres personnages envoient à la banque ce qu'ils ont au-delà de leur Montant cible, et la banque les remet à ce montant."
