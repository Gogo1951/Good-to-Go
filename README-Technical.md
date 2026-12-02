# Good to Go // Technical Reference

> Code map for working on Good to Go: where things live, how they connect, and the traps. Where this and the code disagree, the code wins.

## File Map

```
Good-to-Go/
├── .github/                    Issue forms; workflows/ci.yml, package.yml, issue-labels.yml: Calls Common-Core (CI checks, tag-push release, issue labels)
├── .luacheckrc                 Lint config; the add-on's own globals, slash commands and popups listed in globals
├── .pkgmeta                    Externals; ignores Tests, Tools, Data/Wrath, Data/Mainline
├── Bindings.xml                Spellbook toggle, Buff Key CLICK binding, a hidden MIGRATION binding; in no TOC
├── Good-to-Go_{Vanilla,TBC,Camelot,Mists}.toc   Mists loads no Rank-Watch files (Ability Alerts included)
├── Data/
│   ├── Flavor.lua, Data.lua, Default-Settings.lua   Standard; Default-Settings also builds class-dependent scrollTypes defaults
│   ├── Message-Languages.lua   Data.MESSAGE_LANGUAGES (every editable whisper's default text per language), Data.EDITABLE_MESSAGES
│   ├── {Vanilla,Discovery,TBC,Camelot,Mists}/   One complete table set each; Vanilla and Discovery files return early for each other
│   └── {Wrath,Mainline}/       Forward-prep: no TOC loads them; Tools/ scripts still write them
├── Diagnostics/                Copied framework; ours: Manifests.lua, Manifests-<Feature>.lua, Message-Length-<Feature>.lua
├── Features/
│   ├── Core.lua                ns.EVENT_NAMES, event modules and dispatch, InitializeDatabase (migration order), other-client prune, ns:ApplyProfile
│   ├── Utilities.lua           Client-difference accessors, secret-value tests, character name and key readers, group context
│   ├── Announcements.lua       Every sent line: sign-off, ns:Announce, whisper queue, editable-whisper fill/build pairs
│   ├── Item-Info.lua           Item memo, keyed GET_ITEM_INFO_RECEIVED waiters, window warming
│   ├── Minimap-Menu.lua        The mini-map menu's blocks and flyouts, on Menu-Kit.lua (shared kit, copied unchanged)
│   ├── Replaced-Addons.lua     Permanent: turns off ns.REPLACED_ADDONS at login, offers the reload
│   ├── Legacy-Migration.lua, Group-Context-Migration.lua, Restock-Reminders-Migration.lua   MIGRATION only
│   ├── Macros-for-Consumables/ The consumable macros (Main Pipeline); Character-Key- and Default-Profile-Migration.lua are MIGRATION only
│   │   ├── Scanner/            ns.ScanBags, ranking ladder, auras snapshot, scroll picks Buff Duty and Readiness read
│   │   └── Macros/             Engine.lua (ns.UpdateMacros), Writer.lua (the one writer), Body-Builder.lua, one file per macro, class/race tools
│   ├── Buff-Duty/              Click-to-cast buff window and the Buff Key; Buff-Duty-Events.lua loads first, Buff-Duty-Castable.lua creates ns.BuffDuty
│   ├── Restocker/              Restock Lists, merchant buying, bank run, reminders, Staples, the Restock List window; Restocker-Events.lua dispatches
│   ├── Inventory-Report/       Bags and bank of every character in item tooltips; rides the Restocker's dispatcher
│   ├── Currency-Replenish/     Mailbox coins tab: per-realm bank, keeps, Send Excess / Replenish; -Math.lua is pure and tested offline
│   ├── Readiness-Report/       Private report on a ready check; -Probes.lua holds the live reads
│   ├── Rank-Watch/             Low ranks cast in the group, and Ability Alerts While Leveling; -Detection-Combat-Log.lua (Vanilla, TBC) or -Detection-Forever.lua (Camelot)
│   └── Enhanced-Spellbook/     Own spellbook window, a macro per spell; Macro-Builder/ (ns.macros, docked panels), Whats-Next/ (the What's Next tabs)
│       └── Spellbook-Host-Classic.lua   Vanilla, TBC, Mists launcher; Camelot loads Spellbook-Host-Modern.lua and Spellbook-Tabs.lua instead
├── Includes/                   Vendored: Images, Libraries (from .pkgmeta), Sounds (restock reminder)
├── Locales/                    AceLocale; enUS.lua is the source of truth
├── Options/
│   ├── Options-Kit.lua         Shared kit, copied unchanged
│   ├── Options.lua             Panel registration (call order is the tree order), slash commands
│   ├── Options-Feature-Switches.lua   ns.FEATURES: master-switch records shared by the panel and the mini-map menu
│   ├── Options-Message-Composer.lua   ns.DefineWhisperComposer, the editable-whisper box every panel uses
│   ├── Options-Utilities.lua, Options-Widgets.lua   Group-context rows, widths, Example lines; icon checkbox widget
│   └── <Feature>/              One folder per feature panel; Macros-for-Consumables pages build on Options-Macros-Utilities.lua
├── Tests/Run.lua               Offline tests, run on Lua 5.1: event names, Forever combat log, other-client prune, event-log noise, gold sums
└── Tools/                      Rank Watch data builders and a scroll-conflict check, with their reports; never shipped
```

## Architecture

### Event Loop

- One frame (`Features/Core.lua`) for every event, so the Diagnostics Event Log sees all of them. `ns.EVENT_NAMES` is the one list; `COMBAT_LOG_EVENT_UNFILTERED` joins only off Camelot, `PLAYER_FOCUS_CHANGED` only off Vanilla.
- Features are event modules: `ns.RegisterEventModule`, then `ns.SetModuleEvent(name, event, on, ...units)`. It asserts the event is listed. Units filter per module; past two units Core registers unfiltered and filters in Lua.
- Modules hear an event in TOC load order. Dispatch has no `pcall`: one handler's error ends that firing for the rest.
- Per-feature handler tables sit behind the modules (`ns.SetBuffDutyEventHandler`, `ns.SetRankWatchHandler`, `ns.restockerEventHandlers`, `CR.On`, the Spellbook's `EVENT_HANDLERS` of `ns:On<X>` names). Except `CR.On`, a second handler for one event replaces the first.
- Each master switch subscribes and releases its own events. Always heard: every module's `PLAYER_LOGIN`; Consumable Macros (its scan feeds the Readiness Report, the mini-map and Buff Duty); Ability Alerts' `PLAYER_LEVEL_UP`; Buff Duty's `PLAYER_REGEN_*`.
- Core's `PLAYER_LOGIN` runs first: replaced add-ons off, `InitializeDatabase`, options panels, mini-map icon. Only then do modules hear it.
- Pacing: Consumable Macros throttle on two flags (`isUpdatePending`, `isTickScheduled`); Buff Duty funnels every trigger through `ns.RequestBuffDutyRefresh` plus a backstop ticker; the Spellbook coalesces to the next frame; Currency Replenish mails one at a time.
- Outside the dispatcher, and outside the Event Log: Menu Kit's own item watcher, the Spellbook's `EventRegistry` and `hooksecurefunc` hooks, Currency Replenish's mail-window `OnShow` / `OnHide` hooks.

### Combat Lockdown

- Refused with a print: `ns:OpenOptionsPanel`, `ns:OpenKeyBindings`, the Macros Window button, the Spellbook's pickup, delete, Macro Storage move and spell pick.
- Deferred: `ns.UpdateMacros` and Spellbook syncs set pending; `PLAYER_REGEN_ENABLED` replays. Buff Duty settings queue (`ns.QueueBuffDutySettings`); a mid-fight roster or target change only dims icons; Hide in Combat is a state driver on the anchor.
- `PLAYER_REGEN_DISABLED` rewrites the Spellbook's target-rank macros one last time (`ns.RewriteRanksBeforeCombat`).
- No guard needed: Restocker, Currency Replenish (plain `UIParent` frames; merchant, bank and mailbox can't open in combat).

### Main Pipeline: Consumable Macros

- `ns.UpdateMacros(forced)` (`Macros/Engine.lua`): **Scan** (`ns.ScanBags`: bag walk, usability gates, dispatch to every definition whose `itemTypes` and `accepts` take the item) → **Rank** (`Scanner-Ranking.lua`, one `RANKING_PRIORITY` ladder for winners and ranked lists) → **Compose** (definition hooks into `ns.BuildStandardBody`, byte trims) → **Write** (`ns.WriteMacroBody`).
- Definitions register through `ns.RegisterMacroType` (`Macros/Definitions.lua` documents the protocol). Feed Pet, Poisons and Fishing Lure are custom definitions with their own state.
- Two guards against a double write: a per-type state key (`ns.BuildStateKey`, lossless over every body input, recorded only after the write landed) and the writer's body comparison.
- Macros live in the shared General tab, so which exist (`enabledMacros`, `macrosEnabled`) is account-wide while the choices are per-character.
- While Blizzard's Macro UI is open, updates only mark pending; a one-time `OnHide` hook catches up (its save-back would revert a write).
- No eating on the move: movement events set `ns.isPlayerMoving` and `ns.OnPlayerMovingChanged` rewrites only the bodies that eat or drink, from the last scan.
- Multi-use macros fall through to the next ranked item mid-combat; safe only because every item in those types shares one cooldown.
- The scan also hands Buff Duty its buff food (`ns.bestBuffFoodID`, `ns.carriedBuffFoods`); `ns.GetPlayerBuffSnapshot` and `ns.FindBestScroll` serve Buff Duty and the Readiness Report.
- Body shape: `#showtooltip`, optional conjure / `[dead]` / `[combat]` / `[nocombat]` casts, `/run GtGFire(...)`, an out-of-combat block, then `/use` lines. With nothing in bags, `/run GtGNoItem(...)` or `GtGTip(...)`.

### Caching

- `ns.GetItemData` (`Features/Item-Info.lua`): session memo over `C_Item.GetItemInfo`, never saved.
- `GET_ITEM_INFO_RECEIVED` floods at login, so it is registered only while a keyed waiter exists (`ns.RequestItemInfoEvents` / `ns.ReleaseItemInfoEvents`). Answers fan out with `ns.OnRestockerItemInfoReceived` first, which forgets the remembered miss before anything retries.
- Misses are remembered only for numeric IDs while a waiter listens; the client answers once.
- Windows warm through `ns.WarmItemCache`, which skips cached, failed and nonexistent IDs. Options panels poll instead (`Kit.WarmItems`).
- Consumable facts: a file-local, session-only cache in `Item-Cache.lua` (`CONSUMABLE_TABLES`); cold items retry on a timer up to `DATA_RETRY_MAX_ATTEMPTS`.
- The Restocker parks adds, upgrades and Staples ticks on cold items rather than write a wrong name.

### Flavors and Load Order

- TOC order: libraries, locales, `Data/` (flavor folder, then `Default-Settings.lua`), `Features/` (Core first), feature folders, `Diagnostics/` (`Report-Runner.lua` last), `Options/` (`Options-Kit.lua` first, `Options.lua` last).
- Files capture other files' `ns` fields at load, and module registration order is dispatch order, so TOC order is load-bearing throughout.
- TOC differences: Camelot's Rank Watch detection and Spellbook host files, and Mists' missing Rank Watch. Code that calls into Rank Watch tests the function exists.
- Constants for Buff Duty, Rank Watch and message languages sit on `ns.Data`; everything else directly on `ns`.

### Characters and Profiles

- AceDB can open under a placeholder character name. `UseOwnProfileWhenUnnamed` / `SaveProfileChoiceWhenUnnamed` (`Core.lua`) fix the profile, so a character's own key is `ns.GetCharacterProfileName() or ns.db.keys.char`.
- Two key shapes, never mixed: the AceDB profile name (`ns.GetCharacterProfileName`; `First Last` with a literal space on Forever) and the add-on character key (`ns.GetCharacterKey`), used by Inventory Report and Currency Replenish records.
- Group-dependent settings save `{ solo, party, raid, battleground }` and read through `ns.GetGroupContext` / `ns.IsGroupContextOn`. A battleground's raid is a Battleground.

### Messages

- Every sent line goes through `Features/Announcements.lua` (`SignOff`, whisper queue). Editable whisper defaults live in `Data.MESSAGE_LANGUAGES` per Send Messages In language, never `Locales/`; a saved text equal to the default is stored as nil so it follows a language change.

### Buff Duty

- Refresh → `BuffDuty.BuildSections` (who wants what, from `Buff-Duty-Units.lua` and the aura cache in `Buff-Duty-Auras.lua`) → `Signature` (`Buff-Duty-Layout.lua`) skips an unchanged redraw → render on pooled secure icons.
- `ns.SetBuffButtonAttributes` is the one attribute writer, shared by window icons and the Buff Key (`GtGBuffKey`). The key's next cast is `PickNext` over `Candidates` (`Buff-Duty-Key-Picker.lua`).
- Window and menus are Menu Kit; the category and Options menu (`Buff-Duty-Options-Menu.lua`) is shared with the mini-map menu.
- The window builds inside one `xpcall` and hides on error (README-Notes).

### Restocker

- Lists live on `global.restocker`; each character's choice is keyed by profile name. Rows are one-line strings on disk (`Restocker-Saved-Format.lua`), inflated at login, packed last at logout.
- Merchant: purchase orders in units, chunked buys, reagent order all-or-nothing per vendor. Bank run: a coroutine on a ping-paced OnUpdate that rescans every step, with in-flight, lock and watchdog gates.
- The window is pooled rows plus one shared kit dropdown (`ns.RestockMenu`), redrawn whole by `ns.UpdateRestockList`. List changes go through `ns.UseRestockList` / `ns.SwitchRestockList`.

### Currency Replenish

- Records every character's gold on `global.currencyReplenish`; one bank per realm and faction. `ns.GoldMath` plans the sums; the mailer sends one mail, waits for its result (or `RESULT_TIMEOUT`), then the next.
- Tab and window are `UIParent` children anchored beside Blizzard's or TSM's mail window; `CR.AtMailbox` is the mailbox test.

### Enhanced Spellbook

- Collect (`Macro-Builder.lua` builds `ns.macros`) → sync (`Macro-Sync.lua` writes each tile's WoW macro, length-guarded) → draw. Every refresh rebuilds `ns.macros`.
- Per-spell settings are keyed by `ns.SettingsKey` (the base spell ID). Macros the add-on made are tagged and owned (`Macro-Tags.lua`, `Macro-Lookup.lua`), keyed by `ns.MacroOwnerKey`.
- Every pop-up menu goes through `ns.OpenMacroMenuPanels` on Menu Kit panels.

### Rank Watch

- Detection (combat log, or Forever's own-cast handshake and group auras) → `ns.CheckRankWatchCast` against ladders joined by `ns.SPELL_GROUPS` → print and, from the cluster's leader only, whisper.
- The `RANKSENTINEL` cluster elects one whisperer across copies of Good to Go and the standalone Rank Sentinel.
- Ability Alerts While Leveling (`Rank-Watch-Level-Up.lua`) is its own module and switch.

### Mini-map and Options

- `ns.FEATURES` feeds both the General panel's switches and the menu's More Features; a record's `apply` subscribes events and ends in `ns.RefreshSettings`, which keeps menu, panel and icon in step.
- In `Options/`, `Kit` is the options kit; in menu files `Kit` is `ns.MenuKit` and the options kit is `ns.OptionsKit`.

## Files That Change Together

- **New event**: `ns.EVENT_NAMES` (flavor guard if a client lacks it); the module's subscription and switch sync; the handler; Event-Log classification if noisy; `Tests/Run.lua` checks the list.
- **New event module**: `ns.RegisterEventModule` in a file after `Core.lua` in every TOC (its position sets dispatch order); subscription wrappers named `Set*Event*` / `Set*Handler` so the test scanner sees them.
- **New saved setting**: `ns.DATABASE_DEFAULTS` or the feature's `AddDefaults` block; its options row; locale keys in every locale; `ns:ApplyProfile` if profile-scoped and applied imperatively; a Diagnostics context line.
- **New feature**: `ns.FEATURES` record and `SWITCH_*` keys; `global` default; panel with `Kit.FeatureSwitch` and `Kit.HideAllExcept`; `ns.OPTIONS_REGISTRY` key and `Kit.RegisterPanel` at the matching place in `ns.RegisterOptionsPanels`.
- **New consumable macro**: `ns.MACRO_CONFIG`; `ns.MACRO_DEFAULT_ITEM_IDS` in every flavor; `Macros/<Name>.lua` calling `ns.RegisterMacroType` in every TOC; `enabledMacros` default; a `MacroToggle` row; the Spellbook's Consumable Macros tiles; custom state reset in `ns.ResetMacroState`; Diagnostics manifest lists.
- **New body input or body-shaping setting**: `ns.BuildStandardBody` and `ns.BuildStateKey`, every trim's recursive call, the DruidMacroHelper body if it applies, `LongestBodyFor` in Message Length.
- **New ranking step**: `RANKING_PRIORITY`, `FillRecord`, `ResetBest`, and `CopyCandidateRecord` (`Scanner-Diagnostics.lua`).
- **New editable whisper**: a field in every `Data.MESSAGE_LANGUAGES` row; `Data.EDITABLE_MESSAGES`; a fill/build pair in `Announcements.lua`; a composer message; Diagnostics text-state and Message Length rows; no AceDB default.
- **New Buff Duty spec field**: `ns.SetBuffButtonAttributes` (and its clear list), `Signature`, and `SkipKey` if the key uses it. A new section or row kind also joins `Candidates`.
- **New Buff Duty category**: `Data.BUFF_DUTY_ROWS`; `row*` defaults; `RowOn` / `RowExists`; lookup entry; section builder; `Candidates`; menu `ITEM_ROWS`; an options page; locale keys; context report lines.
- **New Restock List column**: row field in `ItemToString` / `ItemFromString`; `COLUMNS`; `COLUMN_STATE` / `COLUMN_TOGGLE`; `COLUMN_SET`; locale keys.
- **New Spellbook macro option**: `SPELLBOOK_DEFAULTS`; `Macro-Settings.lua` key list; `OFFERED` predicate; `Macro-Body.lua` line; `COPIED_SETTINGS` / `KEPT_SETTINGS`; menu entry; `OPTION_SUBTEXTS`; `PER_SPELL_OPTIONS` in Diagnostics.
- **New Lua file**: every TOC that should load it; a call into it from an older file is existence-tested (a `/reload` doesn't load new TOC files).
- **New migration**: `MIGRATION (remove after YYYY-MM-DD)` at every touch point; its call at the right point in `InitializeDatabase` or its module's login; a line in Migration Chain.

## Saved Variables

- `GoodToGoDB`: the one AceDB-3.0 table, defaults from `ns.DATABASE_DEFAULTS`; `AddDefaults` stops the load if two features declare one key.
- `BagsBuffsButtonsDB`: the pre-rename table, read only by `MoveRenamedSettings` (MIGRATION).
- **Model: Per-Character.** Reset Profile clears that character's profile only; `global` and `char` survive. Rank Watch's reset listener also restores its `RESET_KEYS` on `global` (README-Notes).
- Profile: consumable choices, `scrollTypes` (README-Notes), the character half of the Ignore List, Spellbook preferences and per-spell options. Global: presentation, master switches, `enabledMacros`, Restocker lists, Inventory Report, Currency Replenish, `buffWindow`, `rankWatch`, `messageLanguage`; each global key's reason is beside it in `Default-Settings.lua`. `char`: macros the Spellbook made (README-Notes).
- Seeding: nothing reseeds on empty. `scrollTypes` defaults are built per logged-in class at load; Buff Duty fills only never-saved keys (`PopulateBuffDutyAudience`). Editable whisper texts have no default.
- Other-client characters are pruned right after `AceDB:New`, and the prune reaches the global records keyed by character (README-Notes).

### Migration Chain

At `PLAYER_LOGIN`, in `InitializeDatabase` (`Core.lua`):

1. `MoveRenamedSettings` (2026-12-03): old table into `GoodToGoDB`, raw.
2. `MigrateMessageLanguage` (2026-12-13): whispering accounts keep their client language, raw.
3. `ns.ImportLegacySettings` (2026-12-08): Connoisseur & Restocker settings, raw.
4. `KeepPoisonsMacro` (2026-12-19): existing accounts keep the Poisons macro on, raw.
5. `AceDB:New`, the prune (its `IsOlderForeverKey` branch is 2026-12-08), the unnamed-profile fix, then the stamps for steps 2 and 4.
6. `ns.MoveGroupSettingsOntoCheckboxes` (2026-12-11): group modes onto the four checkboxes.
7. `ns.MoveRestockRemindersOntoSimple` (2026-12-13): reminder modes onto Simple once.
8. `ns.RetireAutomatedAppreciation`, `ns.RetireSavedItemCache` (2026-12-08).
9. `ns.RekeyCharactersByFullName`, then `ns.MoveCharactersOntoOwnProfiles` (2026-12-08).
10. Profile callbacks wired last, so these switches fire no `ns:ApplyProfile`.

Elsewhere: load-time aliases (`Connoisseur*`, the old Buff Key button, 2026-12-03 to 12-08); module logins (Restocker 12-08, Rank Watch 12-08 and 12-15, Buff Key binding move 12-03, Spellbook trainer purge 12-13 and binding move 12-03); `ns.IsMarkedPlaced` by macro name (12-08); Currency Replenish's old mail subject (12-10). Grep the date's tag to find every piece.

## Pitfalls & Why

- **Registering `COMBAT_LOG_EVENT_UNFILTERED` on Forever**: `ADDON_ACTION_FORBIDDEN`, uncatchable. Guard with the literal `ns.FLAVOR ~= "Camelot"`, which `Tests/Run.lua` looks for in Camelot-listed files.
- **An event missing from `ns.EVENT_NAMES`**: `ns.SetModuleEvent`'s assert aborts the file mid-load.
- **Reordering `InitializeDatabase`**: raw migrations must run before `AceDB:New` copies defaults in; the group migration before any profile copy; the rekey before the profile move; callbacks last.
- **Editing the prune span in `Core.lua`**: `Tests/Run.lua` lifts the source from `local REALM_KEY_SEPARATOR` to the end of `PruneOtherClientCharacters` and runs it with only `type`, `pairs`, `ipairs`, `GetRealmName`.
- **Reading a migrated key normally after `AceDB:New`**: defaults read like saved values. Use `rawget` / `rawset`.
- **Indexing a default subtable at logout**: AceDB has stripped it. Write whole values; the Inventory Report saves from `OnDatabaseShutdown` for this reason.
- **Changing a shipped default**: everyone still on the old value moves silently. Write the old value first where they mustn't (`KeepPoisonsMacro`).
- **Keying by `ns.db.keys.char`, or mixing the two character keys**: placeholder names and Forever's space-joined names break lookups. Use the `Utilities.lua` readers.
- **Comparing a secret value on Forever**: errors. Test with `ns.IsPlain*` / `ns.IsSecretValue` and ask `ns.AreAurasSecret()` first.
- **A `|4` plural escape in a sent line, or sending with `C_ChatInfo.SendChatMessage` directly**: the line is dropped, or skips the guards and queue. Use `ns.FormatDuration` and `ns:Announce`.
- **Translating "Opt Out" or `CR.MAIL_SUBJECT`**: Rank Watch listens for the English words; alts on another client language must find the bank's mails.
- **Changing a shipped macro name (`MACRO_*`)**: a second macro appears and the old one strands on every bar.
- **A body input missing from the state key, or a state key recorded after a failed write**: the macro goes stale or never retries.
- **Setting `ranked` without `ns.MULTI_USE_MACRO_TYPES`, or the reverse**: scanner and engine disagree. Set both, only where items share one cooldown.
- **Anything new that reads the target or group in a macro**: it must join `ns.TargetSignatureChanged` / `ns.GroupSignatureChanged`.
- **Holding scan output or the aura snapshot**: both are shared buffers refilled in place; the snapshot keeps its last readable value while auras are secret.
- **A new bag-reading override** (scrolls, pet food, poisons, Buff Duty's buff food): it skips the scan's gates, so it checks the Ignore List and usability itself.
- **Changing a Buff Duty button outside `ns.SetBuffButtonAttributes`, or leaving a field out of `Signature`**: pooled buttons keep stale attributes and cast the wrong thing.
- **Casting a buff by spell ID or bare name**: Era casts nothing or Rank 1. Use `BuffDuty.CastText`. Only `type1` is set: right-click dismisses a favor.
- **Acting on both halves of a secure click**: whispers and notes fire twice. Run them on the up half only.
- **Putting a Buff Key cast back into `/target` + `/cast` macro lines**: they never went off on Forever, and why isn't known. Casts go as spell + `unit`.
- **Target icons left up past a target change**: they cast at whoever `target` now is. `ns.DropBuffDutyTargetIcons` strips them first.
- **Gating Buff Duty's tracking on `ns.IsBuffDutyOnForClass`**: the key would cast from stale auras after a close. Tracking follows `ns.IsBuffDutyTrackingForClass`.
- **Bank run: `PutItemInBag`, testing a slot by its link, trusting free-slot counts**: all lie. Place into a named empty slot (`PutCursorItem`), rescan every step. `UseContainerItem` sells at a merchant, so the run aborts on `ns.merchantIsOpen`.
- **Reading a pooled row control's item through `GetParent()`**: rows rebind. Every control carries `self.item`.
- **Writing `settings.currentList` directly**: choice and New flags go stale. Use `ns.UseRestockList`.
- **Sending mail in a loop**: the game takes one at a time, and a refusal may come only as a red error.
- **Holding an `ns.macros` entry across a refresh**: every refresh rebuilds them. Re-find by `ns.SettingsKey`.
- **Two `ns:On<Event>` methods with one name**: the later file wins. The Spellbook prefixes its handlers.
- **Moving a WoW macro by delete then create**: indexes shift. `MoveTo` creates first, re-places bar slots, then deletes.
- **Writing a macro while Blizzard's Macro UI is open** (both features): its save-back reverts the write.
- **A second `ns.SetRankWatchHandler` for one event**: it replaces the first; the Forever detection file carries the replaced work itself.
- **Changing the announced key or cluster messages**: the standalone Rank Sentinel shares them; it would double-report or break election.
- **A new `Kit.CreateMenu` without `publish = false`**: it overwrites `ns.ShowMenu` and kin, which the mini-map menu owns.
- **Editing `Options-Kit.lua` or `Menu-Kit.lua`**: CI checks them byte for byte against Common-Core; their comments are generic.
- **Loading a `Manifests-*.lua` after `Report-Runner.lua`**: Data reports build once at load; late rows get none.
