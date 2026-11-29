-- PaTiAlerts: saved settings (PaTiAlertsDB), no WoW API calls (tested in tests/logic_spec.lua).
-- Alerts themselves are never saved: after /reload the producers report their current state again.
local _, ns = ...
local Logic = {}
ns.Logic = Logic

Logic.SCHEMA = 3
Logic.SCALES = { 0.8, 0.9, 1, 1.1, 1.25, 1.5 }
Logic.SOURCES = { "PaTiAggro", "PaTiAuras", "PaTiHeal" } -- producers offered in the source filter (V1)

-- Position (point, relativePoint, x, y) is written by the PaTiShared window, not listed here.
Logic.DEFAULTS = {
    opacity = 0.75, -- panel body opacity (PaTiShared window; 0.3–1)
    theme = "default", -- "default" | "woforever" | "dracula" (PaTiShared UI.THEMES; colours only)
    locked = false,
    collapsed = false,
    scale = 1,
    language = "auto",
    autoHide = false, -- opt-in (owner 2026-11-15): hide the window while empty, locked or not (owner 2026-11-29), never in test mode
    pulseNew = true, -- a short highlight when an alert appears or gets more severe
}

-- Fills missing values, keeps every existing one (also false). Filters: [name] = false hides that source/priority.
function Logic.Migrate(db)
    if type(db) ~= "table" then db = {} end -- nil or a broken save (string, number …): start fresh
    for key, value in pairs(Logic.DEFAULTS) do
        if db[key] == nil then db[key] = value end
    end
    -- A broken scale would make SetScale fail on login: only a sane number is kept (saved values elsewhere stay).
    if type(db.scale) ~= "number" or db.scale < 0.5 or db.scale > 2 then db.scale = Logic.DEFAULTS.scale end
    -- The PaTiShared themes (Soft Fantasy since 2026-10-19); a typo or an old value falls back to the default look.
    local knownTheme = { default = true, woforever = true, dracula = true, softfantasy = true }
    if not knownTheme[db.theme] then db.theme = "default" end
    if type(db.sourceFilters) ~= "table" then db.sourceFilters = {} end
    if type(db.priorityFilters) ~= "table" then db.priorityFilters = {} end
    -- Schema 2 (2026-10-14): PaTiTank was renamed PaTiAggro; a hidden PaTiTank source stays hidden under its new name.
    if (tonumber(db.schema) or 0) < 2 and db.sourceFilters.PaTiTank ~= nil then
        if db.sourceFilters.PaTiAggro == nil then db.sourceFilters.PaTiAggro = db.sourceFilters.PaTiTank end
        db.sourceFilters.PaTiTank = nil
    end
    -- Schema 3 (2026-11-15): auto-hide was on by default and hid an empty window the moment it was locked
    -- (PT-ALERTS-014). Older saves only carry that default, so it is switched off once; the settings turn it back on.
    if (tonumber(db.schema) or 0) < 3 then db.autoHide = false end
    db.schema = Logic.SCHEMA
    return db
end

-- "Restore Defaults": settings and filters back, position kept.
function Logic.RestoreDefaults(db)
    for key, value in pairs(Logic.DEFAULTS) do db[key] = value end
    db.sourceFilters, db.priorityFilters = {}, {}
    return db
end

-- Pure: shows/hides one source or priority. A hidden entry is stored as false; showing it again must remove the
-- key (the old `shown and nil or false` always gave false, so a filter could never be ticked again).
function Logic.SetFilter(filters, key, shown)
    if shown then filters[key] = nil else filters[key] = false end
end

-- Pure: should the window be visible? Hidden by the player wins; otherwise auto-hide only when there is nothing to
-- show and test mode is off. Locked or not (owner 2026-11-29: the empty header stayed; to place it: test mode).
function Logic.ShouldShow(db, count, testMode, hiddenByPlayer)
    if hiddenByPlayer then return false end
    if db.autoHide and count == 0 and not testMode then return false end
    return true
end
