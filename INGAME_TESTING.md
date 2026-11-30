# Ingame Testing – PaTiAlerts

World of Warcraft: Forever
Interface: 16001

Diese Datei dokumentiert ausschließlich Tests im echten WoW-Client.

Automatisierte Tests, CI und Code Review zählen NICHT als Ingame-Verifikation.
Regeln und Eintragen von Ergebnissen: [PaTiAdmin/docs/TESTING.md](https://github.com/patpaskoch/PaTiAdmin/blob/main/docs/TESTING.md#in-game-test-files).

Die Meldungen der Producer (PaTiAggro, PaTiAuras, PaTiHeal) werden in deren eigener INGAME_TESTING.md geführt
(Abschnitt „Integration“ unten verweist darauf) — ein Test hat genau eine Quelle.

## Legende

- [ ] offen / noch nicht bestätigt
- [x] vom Owner im echten Client bestätigt
- ❌ FAIL = im echten Client fehlgeschlagen
- 🔧 FIX IMPLEMENTED = Codefix vorhanden, Retest noch offen
- ✅ VERIFIED = erfolgreich im echten Client bestätigt
- MANUAL RETEST REQUIRED = erneuter Test notwendig

## Installation / Laden

- [x] PT-ALERTS-001 Fresh Install aus dem Release-ZIP: genau ein Ordner `PaTiAlerts/`, Addon lädt allein
  - ✅ VERIFIED 2026-11-15
  - Owner: auf der Ingame-Testseite als „Geht“ abgehakt.
- [x] PT-ALERTS-002 PaTiAlerts erscheint in der AddOn-Liste mit Beschreibung
  - ✅ VERIFIED 2026-11-15
  - Owner: auf der Ingame-Testseite als „Geht“ abgehakt.
- [x] PT-ALERTS-003 Icon (Glocke) in der AddOn-Liste korrekt, keine weiße oder fehlende Textur
  - ✅ VERIFIED 2026-10-02
  - Owner: die Icons erscheinen im Spiel in der AddOn-Liste korrekt.
- [x] PT-ALERTS-004 Login ohne Lua-Fehler
  - ✅ VERIFIED 2026-11-08
  - Owner: /patitest 2× grün in-game (vor und nach /reload, 42 ok, 0 Fehler; 7 PaTi-Addons installiert)
- [x] PT-ALERTS-005 `/reload` ohne Lua-Fehler
  - ✅ VERIFIED 2026-11-08
  - Owner: /patitest 2× grün in-game (vor und nach /reload, 42 ok, 0 Fehler; 7 PaTi-Addons installiert)

## Fenster

- [x] PT-ALERTS-010 `/pal` bzw. `/palerts` blendet das Fenster ein und aus; `/pal show`, `/pal hide`
  - ✅ VERIFIED 2026-11-15
  - Owner: auf der Ingame-Testseite als „Geht“ abgehakt.
- [x] PT-ALERTS-011 Test Mode `/pal test` zeigt Beispielmeldungen
  - ✅ VERIFIED 2026-09-30
- [x] PT-ALERTS-012 Fenster am Header verschieben (entsperrt)
  - ✅ VERIFIED 2026-11-15
  - Owner: auf der Ingame-Testseite als „Geht“ abgehakt.
- [x] PT-ALERTS-013 Position bleibt nach `/reload`
  - ✅ VERIFIED 2026-11-08
  - Owner: /patitest 2× grün in-game (vor und nach /reload, 42 ok, 0 Fehler; 7 PaTi-Addons installiert)
- [ ] PT-ALERTS-014 Lock/Unlock (••• und `/pal lock` / `unlock`): gesperrt nicht verschiebbar
  - ❌ FAIL 2026-11-15
  - Owner: Beim Sperren verschwindet das Fenster; das soll nicht sein. Ursache: Auto-Hide war standardmäßig an.
  - 🔧 FIX IMPLEMENTED 2026-11-15: Auto-Hide standardmäßig aus, alte Einstellungen einmalig umgestellt (Schema 3)
  - MANUAL RETEST REQUIRED
- [x] PT-ALERTS-015 Größe (Scale) wirkt
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- ~~PT-ALERTS-016 Collapse/Expand über •••, Zustand bleibt nach `/reload`~~
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
  - RETIRED 2026-11-29 – Owner: Einklappen/Ausklappen nicht mehr im •••-Menü, nur über den Pfeil oben rechts (seit 2026-11-25); geprüft durch PT-SUITE-170
- [x] PT-ALERTS-017 Einstellungen öffnen (`/pal settings` und •••) und speichern
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-018 Auto-Hide in den Einstellungen eingeschaltet: gesperrt und leer → Fenster verschwindet; entsperrt
  oder im Test Mode bleibt es (seit 2026-11-15 standardmäßig aus)
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-022 Nach dem Update ohne Meldungen sperren (••• und `/pal lock`): Fenster bleibt sichtbar; in den
  Einstellungen ist „Automatisch ausblenden, wenn leer“ aus
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-093 Keine offenen Meldungen (nicht automatisch ausgeblendet): nur die Kopfzeile „PaTiAlerts“, kein Text
  „Nichts braucht gerade deine Aufmerksamkeit.“
  - Owner 2026-10-14: Text überflüssig → entfernt
  - 🔧 FIX IMPLEMENTED 2026-10-14
  - MANUAL RETEST REQUIRED
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-019 Panel-Deckkraft 30–100 %: nur der Hintergrund ändert sich
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-020 Keine Einrast-Einstellung mehr, Fenster frei verschiebbar
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-021 `/pal reset` setzt die Position zurück
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.

## Prioritäten

- [ ] PT-ALERTS-030 CRITICAL rot
- [ ] PT-ALERTS-031 WARNING gelb
- [ ] PT-ALERTS-032 INFO blau
- [ ] PT-ALERTS-033 Dringendste Meldung oben
- [x] PT-ALERTS-034 Neue (oder schwerer gewordene) Meldung: kurzer einmaliger Pulse
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-035 Kein permanentes Blinken
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.
- [x] PT-ALERTS-036 Einstellung „kurz hervorheben“ aus → kein Pulse
  - ✅ VERIFIED 2026-11-21
  - Owner: auf der Testseite mit „Geht“ bestätigt.

## Filter

- [ ] PT-ALERTS-040 Quelle PaTiAggro (früher PaTiTank) an/aus; eine früher ausgeschaltete Quelle PaTiTank bleibt als PaTiAggro aus
- [ ] PT-ALERTS-041 Quelle PaTiAuras an/aus
- [ ] PT-ALERTS-042 Quelle PaTiHeal an/aus
- [ ] PT-ALERTS-043 Prioritäten kritisch / Warnungen / Hinweise einzeln an/aus
- [ ] PT-ALERTS-044 Abgeschaltete Quelle: das Producer-Addon selbst arbeitet unverändert weiter
- [ ] PT-ALERTS-045 Eine ausgeschaltete Quelle oder Priorität wieder anhaken: die Meldungen erscheinen wieder (Fix 2026-11-08, Retest nötig)

## SavedVariables

- [ ] PT-ALERTS-050 Einstellungen bleiben nach `/reload`
- [x] PT-ALERTS-051 Einstellungen bleiben nach Relog
  - ✅ VERIFIED 2026-11-10
  - Owner: 5 Spielsitzungen mit wiederholtem Einloggen, keine Auffälligkeiten
- [ ] PT-ALERTS-052 „Standard wiederherstellen“ setzt die Einstellungen zurück

## Sprachen

- [ ] PT-ALERTS-060 deDE: alle Texte deutsch
- [ ] PT-ALERTS-061 Sprache enUS in den Einstellungen: nach `/reload` englisch
- [ ] PT-ALERTS-062 zhCN/zhTW/koKR: Englisch als Rückfall, keine Schlüsselnamen oder Kästchen
- [ ] PT-ALERTS-063 Keine abgeschnittenen wichtigen Texte (deDE), lange Gegnernamen

## Integration (Tests in den Producer-Dateien)

- PaTiAggro (früher PaTiTank): LOST, DANGER, gleiche Nummer, Alert verschwindet, ohne PaTiAlerts → PT-TANK-090 bis PT-TANK-094
- PaTiAuras: fehlender/auslaufender Selbst-Buff → PT-AURAS-064; Waffenbuff fehlt, ACTIVE entfernt, nie bei UNKNOWN →
  PT-AURAS-057 (❌ FAIL 2026-09-30: Warnung bleibt bei aktivem Felsbeißer, Ursache upstream in PaTiAuras);
  fehlende beobachtete Gruppenbuffs → PT-AURAS-112 bis PT-AURAS-116; Procs nie → PT-AURAS-072;
  ohne PaTiAlerts → PT-AURAS-110
- PaTiHeal: bannbarer Debuff, nach dem Bannen weg → PT-HEAL-094; ohne PaTiAlerts → PT-HEAL-100

## Combat / Sicherheit

- [ ] PT-ALERTS-080 Kein Lua-Fehler im Kampf, auch bei vielen Meldungen
- [ ] PT-ALERTS-081 Keine `ADDON_ACTION_BLOCKED` / `ADDON_ACTION_FORBIDDEN`
- [ ] PT-ALERTS-082 `taint.log` (`/console taintLog 1`) ohne PaTiAlerts-Eintrag

## Combined

- [ ] PT-ALERTS-090 Zusammen mit allen PaTi-Addons geladen: kein Lua-Fehler
- [x] PT-ALERTS-091 Keine Slash-Command-Kollision: `/pal` und `/palerts` antworten nur PaTiAlerts
  - ✅ VERIFIED 2026-11-08
  - Owner: /patitest 2× grün in-game (vor und nach /reload, 42 ok, 0 Fehler; 7 PaTi-Addons installiert)
- [ ] PT-ALERTS-092 Eigene Einstellungen speichern nur PaTiAlerts-Werte; Fenster erscheint in PaTiSuite

## Anklickbare Zeilen (2026-10-14)

- [ ] PT-ALERTS-094 Außerhalb des Kampfes: Zeile „Blitzschlagschild · Fehlt“ (PaTiAuras) anklicken → genau dieser Zauber
  wird auf dich gewirkt; Tooltip „Klick: … zaubern“; Maus-Hover hebt die Zeile hervor
  - MANUAL RETEST REQUIRED
- [ ] PT-ALERTS-095 Gruppenbuff fehlt (z. B. Seelenstärke · Fehlt bei 1) anklicken → Buff auf den Spieler, den PaTiAuras
  gewählt hat (Tooltip „auf <Name>“); kein Zielwechsel
  - MANUAL RETEST REQUIRED
- [ ] PT-ALERTS-096 Im Kampf: kein Klick wirkt etwas, kein Lua-Fehler, kein „Aktion blockiert“; nach dem Kampf sind die
  Zeilen wieder anklickbar
  - MANUAL RETEST REQUIRED
- [ ] PT-ALERTS-097 Fenster verschieben, Größe ändern, einklappen: Klickflächen liegen danach wieder genau über den
  Zeilen; eingeklappt oder Test-Modus: nichts anklickbar; Aggro- und Bann-Zeilen sind nie anklickbar
  - MANUAL RETEST REQUIRED
- [ ] PT-ALERTS-098 Fenster im Kampf verschieben und automatisch aus-/einblenden geht weiterhin ohne Fehler
  - MANUAL RETEST REQUIRED

## Fenster bleibt stehen (2026-11-20)

- [ ] PT-ALERTS-099 Kampf mit wechselnden Meldungen (Aggro verloren/zurück, Buff fehlt): die Kopfzeile bleibt genau an
  ihrem Platz, das Fenster wächst und schrumpft nur nach unten; `/pal test` ein- und ausschalten ebenso
- [ ] PT-ALERTS-100 Fenster verschieben, `/reload`: es steht wieder genau dort; beim ersten Einloggen nach dem Update
  springt es nicht weg; kein Lua-Fehler
- ~~PT-ALERTS-101 Einstellungen → Verhalten (Owner 2026-11-29: Hinweis abgeschnitten): unter „Automatisch ausblenden, wenn leer“ steht ganz lesbar „Wirkt nur, wenn „Fenster sperren“ an ist (nicht im Testmodus).“; auch auf Englisch~~
  - RETIRED 2026-11-29 – Hinweistext gleich wieder geändert (Auto-Ausblenden auch entsperrt); geprüft durch PT-ALERTS-102
- [ ] PT-ALERTS-102 „Automatisch ausblenden, wenn leer“ an, „Fenster sperren“ AUS, nichts zu melden: das Fenster ist ganz weg (auch keine leere Kopfzeile); sobald etwas kommt, erscheint es; Testmodus an: das leere Fenster ist zum Verschieben da
