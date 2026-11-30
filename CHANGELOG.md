# Changelog

Format: `## [Unreleased]` / `## [x.y.z] - YYYY-MM-DD` with Added, Changed, Fixed, Removed, Known Issues.
### Changed
- "Hide automatically when empty" works whether the window is locked or not (owner 2026-11-29: the empty header bar
  stayed while unlocked). To move the empty window, turn on test mode.

## [Unreleased] — 0.1.0
### Fixed
- The window no longer jumps in combat (owner 2026-11-20, PaTiShared): it grew up and down from its centre as alerts
  came and went; now its top edge stays put and only the bottom moves.
### Added
- Locking or unlocking the window (••• menu, slash command or settings) now answers with a chat line,
  e.g. "Window locked." (PaTiShared, owner 2026-11-07).
- Theme **Soft Fantasy** (PaTiShared, owner wish 2026-10-19): calm slate blue, grey and violet with a muted
  lavender accent — the fourth choice in the settings and in PaTiSuite.
- Clickable rows (owner 2026-10-14): a PaTiAuras alert for a missing buff, weapon imbue, tracking or group buff can be
  clicked out of combat — one click casts exactly that spell (on you, or for a group buff on the member PaTiAuras
  chose). In combat the rows are not clickable. API: optional `cast = { spell, unit }` field (units player, party1-4).
  `/pal debug` shows how many click buttons are armed.
- Themes (owner wish 2026-10-03): Settings → Window → Theme — Default (the PaTi look as before), WoForever (warm brown, gold/bronze) or Dracula (dark, purple/pink/cyan accents). Colours only; layout, secure buttons and behaviour are unchanged. Saved per character in this addon (`theme`, unknown values → Default); Restore Defaults returns to Default. PaTiSuite can switch all PaTi windows at once.
- Window settings (PaTiShared): panel opacity 30–100 % (default 75 %, the header stays opaque). The window registers
  itself for the optional PaTiSuite control panel, which shows/hides it with this addon's own rules. (Snapping to
  other PaTi windows was tried and removed again: it did not work in the client.)
- Window "What needs my attention right now?": one line per open problem, sorted critical → warning → note, stable
  order within a priority; a short one-time highlight for new or escalated alerts; auto-hide when empty (locked only).
- Local API `PaTiAlertsAPI` version 1: `Sync(source, list)`, `Upsert(alert)`, `Remove(source, id)`,
  `ClearSource(source)`. Producer data is validated (secrecy first); invalid alerts are dropped without an error.
- Settings: sources (PaTiTank, PaTiAuras, PaTiHeal), priorities, highlight, auto-hide, language, scale, lock.
  `PaTiAlertsDB` saves settings only — alerts are never saved; producers report them again after `/reload`.
- Test mode with one alert of each priority; `/pal`, `/palerts` with show, hide, test, lock, unlock, reset, settings,
  debug, version. English texts, German translation. MIT license.
- Icon (golden alarm bell, PaTiSuite style): `Media/icon.tga` for the AddOns list, platform images in `assets/`.
- PaTiAuras now also reports watched group buffs that a living, online member lacks: one warning per buff
  ("Missing" solo, "Missing on N" in a group). No change in PaTiAlerts itself.
### Changed
- With no open alert only the header bar stays (owner 2026-10-14): the "Nothing needs your attention." line is gone.
- PaTiTank was renamed **PaTiAggro** (2026-10-14): the source filter and the test alerts use the new name; a source
  you had switched off as PaTiTank stays off as PaTiAggro (settings schema 2).
- The window can also be moved in combat (it has no secure buttons; PaTiShared `SetCombatMovable`, hardening 2026-10-02). A broken saved position falls back to the default instead of breaking the login.
### Fixed
- Locking an empty window no longer makes it disappear (owner 2026-11-15, PT-ALERTS-014): auto-hide when empty is
  now off by default. Existing settings are switched off once (settings schema 3); turn it on again in the settings.
- Source and priority filters can be ticked again after being switched off (the checkbox always stored "hidden").
- Hardening: a broken SavedVariables save (not a table, a broken schema or scale) no longer breaks the login; only the broken value is replaced, every valid setting (also `false`) stays, and the migration is idempotent (tests/robustness_spec.lua).
- Settings: the first section title showed the key "GENERAL" (no text for it); now "General" / "Allgemein" (FOLLOW_UPS F30).
### Known Issues
- Owner-confirmed 2026-09-30: `/pal test`. The weapon imbue warning stays while Rockbiter is active — cause upstream
  in PaTiAuras (active imbue read as missing), no PaTiAlerts workaround. Details: `INGAME_TESTING.md`.
