# Good to Go // Notes

> Where Good to Go departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### Pet diet words in Locales

- **Departs from:** GAME NAMES, game names never enter `Locales/`.
- **Instead:** The six `DIET_*` values are the client's own diet words, which the Feed Pet macro matches against the pet's diets.
- **Why:** The client names a pet's diets only as words and has no ID lookup for them.

### Docked Spellbook panels titled by spell

- **Departs from:** ADD-ON NAMES, window titles shaped `Title // Full Name`.
- **Instead:** The panels docked beside the Spellbook window are titled with the spell they edit, as `Fireball // Conditionals`.
- **Why:** They are part of the Spellbook window, whose own title already names the add-on.

### Per-character records kept off the profile

- **Departs from:** SAVED VARIABLES → The Two Models, per-character state in `ns.db.profile`.
- **Instead:** Each character's chosen Restock List lives in `ns.db.global`, and the record of character macros the Spellbook made lives in AceDB's `char` scope, so Reset Profile leaves both alone.
- **Why:** A profile reset must not lose which list a character shops from, or forget macros the add-on made and must still be able to clean up.

### English beast names in the Pet What's Next? tooltip

- **Departs from:** GAME NAMES, code never shows a name from a data row.
- **Instead:** The hunter's Pet What's Next? tooltip names tameable beasts in English, from the data file, on every client.
- **Why:** The client has no creature-name-by-ID lookup on every flavor, and an English name is more useful than none.

### Other-client cleanup reaches account-wide records

- **Departs from:** SAVED VARIABLES → Other-Client Characters, use this code as written.
- **Instead:** The prune also drops other-client characters' Restock List choices, Inventory Report records and Currency Replenish records from `ns.db.global`, telling a realm-free record by its name's shape and, for one with no surname, by its realm.
- **Why:** Those records are keyed by character outside AceDB's `char` and `profileKeys`, so the stock prune leaves copied characters in the Restock List and the Inventory Report.

### Rank Watch's reset reaches its account-wide settings

- **Departs from:** SAVED VARIABLES → Reset, Reset Profile clears only the active profile.
- **Instead:** Resetting a profile also turns Rank Watch off and clears its Reported Ranks choices in `ns.db.global`.
- **Why:** Rank Watch's settings are shared by every character, and Reset Profile is the one place a player expects to put them back.

### Readiness Report Example shows several lines

- **Departs from:** OPTIONS PANEL → Example Lines, one sample line, never a title.
- **Instead:** The Readiness Report's Example shows up to three of its lines, and its title when no check is switched on.
- **Why:** The report's lines differ by check, so one line can't show what the chosen checks will print.

### Currency Replenish Example shows several lines

- **Departs from:** OPTIONS PANEL → Example Lines, one sample line, never a title.
- **Instead:** The Currency Replenish Example shows its total line, then a line per character sent gold.
- **Why:** A top-up prints a total and a line per character, so one line can't show what a mailbox visit prints.

### Options command takes an ignore argument

- **Departs from:** OPTIONS PANEL → Slash Commands, the options command takes no arguments.
- **Instead:** `/gtg ignore Name` adds a player to Rank Watch's Ignored Players, and `/gtg` with anything else still opens the Options Interface.
- **Why:** Ignoring a player is reached from the add-on's one command rather than a second literal.

### Title Case capitalizes "on", "off" and "yet" outside prepositions

- **Departs from:** TONE AND COPY → English, Title Case's lowercase word list.
- **Instead:** Titles capitalize "on", "off" and "yet" wherever the word is not acting as a preposition or conjunction, as in "Turn On", "Options On" and "Not Yet Available".
- **Why:** Lowercased, a word that belongs to the verb reads as a typo in game.

### Buff Duty scroll choices kept per character

- **Departs from:** SAVED VARIABLES → The Two Models, a feature's settings live in one scope.
- **Instead:** Buff Duty's Scrolls choices, which scroll types it offers, live on the character's profile while its other settings are account-wide.
- **Why:** Which scrolls are worth offering differs from character to character, so each keeps its own choices.

### Buff Duty's window builds inside one error guard

- **Departs from:** COMPATIBILITY, wrap the risky call, never a block.
- **Instead:** Buff Duty builds its whole window inside one `xpcall`, so an error in any row reports itself and leaves the window empty until a redraw succeeds.
- **Why:** A half-built window of secure buttons could cast the wrong spell, and an empty one can't.

### Windows move from anywhere

- **Departs from:** WINDOWS, a window moves by its title bar only.
- **Instead:** Every window moves when dragged from anywhere on it, its headers and names included.
- **Why:** The maintainer prefers a window that moves wherever it is grabbed.

### Buff Duty's window settings live in its flyout

- **Departs from:** MINIMAP MENU → Two Homes for Every Setting, the options panel is complete.
- **Instead:** Buff Duty's Window Opacity, Font, Font Size, Raid Groups, Skip Offline Players and its choices to skip a buff food, scroll or elixir are set only in the Options flyout on its window.
- **Why:** They are about the window itself, so they are changed while looking at it.

### Escape leaves Buff Duty open

- **Departs from:** WINDOWS, the close button and Escape close it.
- **Instead:** Only Buff Duty's close button hides its window; Escape opens the game menu and leaves the window up.
- **Why:** The maintainer keeps the window up through Escape.

### Macros Window refusal reuses the Options combat line

- **Departs from:** OPTIONS PANEL → Combat Guard, its refusal line used nowhere else.
- **Instead:** The Macros Window button's refusal in combat prints the same line as the options command.
- **Why:** The maintainer keeps one combat refusal line for both.

### Fishing Lure and Poisons macros start off

- **Departs from:** DATA → Default-Settings.lua, a macro the add-on writes starts on.
- **Instead:** The Fishing Lure and Poisons macros start off, and a player ticks them on in Consumable Macros.
- **Why:** Most characters never fish, and Buff Duty already offers poisons.

### Currency Replenish docks beside the mailbox

- **Departs from:** WINDOWS, a window moves, reopens where the player left it and has a Reset Position.
- **Instead:** The Currency Replenish window opens docked beside the mailbox every time and doesn't move.
- **Why:** It belongs to the mailbox, so the maintainer keeps it beside it.

### Restock List Keep box fits four digits, takes five

- **Departs from:** WINDOWS → Tables, a number column is as wide as the widest value it can hold, with its head right-aligned over the values.
- **Instead:** The Keep box is wide enough to show four digits ("3600") and still takes up to five, so an amount past 9999 scrolls inside it. The Keep heading is left-aligned with the box's front edge.
- **Why:** A hunter's ammo runs into the thousands (3600 arrows is common); the fifth digit's room stays with the item name.

## Rejected Ideas

- **Lowercase "Hey mate" in the default target ask:** declined. "Hey Mate" stays, because "Mate" is a name there, as in "Hey Joe".
- **An unhappy hunter pet shows a Feed Pet line in Buff Duty:** declined in the UX Review of 2026-12-08.
- **The player's own macros that click Cast Next Buff hide the Use Buff Duty Macro row:** declined 2026-12-18. Only the "- Buff Duty" macro on a bar, or a key bound to Cast Next Buff, hides it.
- **Conjured food beats buff food while missing Well Fed:** declined 2026-12-10. The Food macro still eats buff food first until Well Fed is up, then conjured.
- **Use Conjured Food & Water First on at any level by default:** declined 2026-12-10. Its When to Use level stays Leveling.
- **The mini-map menu's restock list matches the Restock List's short count:** declined in the UX Review of 2026-12-10. The menu keeps listing only items under Low Means Under.
- **Spell rank lines say "Learn Now" or "At Trainer Now" in place of "Trainer":** declined in the UX Review of 2026-12-10. A rank isn't always learned at a trainer; it can come from a quest or a book.
- **The Restock List shows what a restock will cost:** declined in the UX Review of 2026-12-10.
- **A Bag Space check in the Readiness Report:** declined in the UX Review of 2026-12-10.
- **Group Readiness at a ready check, listing who in the group is missing food or flasks:** declined in the UX Review of 2026-12-12. The Readiness Report checks only you.
- **The substitute food offered at a vendor follows a hunter pet's diet:** declined 2026-12-17. Food restocking is for the player and has nothing to do with pets.
- **Buff Duty shared with Thanks for the Buff as a Buff-Duty-Kit folder:** declined 2026-12-19. Thanks for the Buff keeps its own lite version of Good to Go, and the two stay apart.
- **The Restock List window grows with the list:** declined in the UX Review of 2026-12-26. It keeps its eight rows and scrolls past them.
- **The Restocker upgrades fish on WoW Forever:** declined 2026-12-29. Most fish there are buff food, so fish stay in Staples and never upgrade.
