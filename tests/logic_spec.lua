-- PaTiAlerts settings. Run via PaTiAdmin/tools/check.sh.
local wow = require("wow_api")

local function load()
    return wow.loadAddonFile("Logic.lua", {}).Logic
end

describe("Logic.Migrate", function()
    it("creates the defaults for a new character", function()
        local db = load().Migrate(nil)
        assert.same({ false, false, 1, "auto", false, true },
            { db.locked, db.collapsed, db.scale, db.language, db.autoHide, db.pulseNew })
        assert.same({}, db.sourceFilters)
        assert.same({}, db.priorityFilters)
        assert.equal(3, db.schema)
        assert.is_nil(db.alerts) -- alerts are never saved
    end)

    it("keeps saved values, also false, the filters and the position", function()
        local db = load().Migrate({ schema = 3, autoHide = true, pulseNew = false, locked = true, collapsed = true,
            scale = 1.25, x = 5, point = "TOPLEFT", sourceFilters = { PaTiHeal = false },
            priorityFilters = { INFO = false } })
        assert.same({ true, false, true, true, 1.25, 5, "TOPLEFT" },
            { db.autoHide, db.pulseNew, db.locked, db.collapsed, db.scale, db.x, db.point })
        assert.same({ PaTiHeal = false }, db.sourceFilters)
        assert.same({ INFO = false }, db.priorityFilters)
    end)

    it("moves a PaTiTank source filter to PaTiAggro (schema 2, the rename 2026-10-14)", function()
        local db = load().Migrate({ schema = 1, sourceFilters = { PaTiTank = false, PaTiHeal = true } })
        assert.same({ PaTiAggro = false, PaTiHeal = true }, db.sourceFilters)
        db = load().Migrate({ schema = 2, sourceFilters = { PaTiAggro = true } })
        assert.same({ PaTiAggro = true }, db.sourceFilters)
    end)

    it("switches the old auto-hide default off once (schema 3, PT-ALERTS-014) and keeps a later choice", function()
        local Logic = load()
        local db = Logic.Migrate({ schema = 2, autoHide = true, locked = true })
        assert.is_false(db.autoHide)
        assert.is_true(Logic.ShouldShow(db, 0, false, false)) -- locked and empty: the window stays
        assert.is_true(Logic.Migrate({ schema = 3, autoHide = true }).autoHide)
        assert.is_false(Logic.Migrate({ schema = 3, autoHide = false }).autoHide)
    end)

    it("keeps a new or reset window visible when it is locked and empty (PT-ALERTS-014)", function()
        local Logic = load()
        assert.is_true(Logic.ShouldShow(Logic.Migrate({ locked = true }), 0, false, false))
        local db = Logic.RestoreDefaults(Logic.Migrate({ schema = 3, autoHide = true }))
        db.locked = true
        assert.is_true(Logic.ShouldShow(db, 0, false, false))
    end)

    it("repairs broken filter tables", function()
        local db = load().Migrate({ sourceFilters = "x", priorityFilters = 3 })
        assert.same({}, db.sourceFilters)
        assert.same({}, db.priorityFilters)
    end)
end)

describe("Logic.RestoreDefaults", function()
    it("resets settings and filters, keeps the position", function()
        local db = load().RestoreDefaults({ autoHide = true, scale = 1.5, x = 7, sourceFilters = { PaTiTank = false } })
        assert.is_false(db.autoHide)
        assert.equal(1, db.scale)
        assert.equal(7, db.x)
        assert.same({}, db.sourceFilters)
    end)
end)

describe("Logic.ShouldShow", function()
    it("auto-hides only when empty, locked and not in test mode; a player's Hide always wins", function()
        local Logic = load()
        local db = { autoHide = true, locked = true }
        assert.is_false(Logic.ShouldShow(db, 0, false, false))
        assert.is_true(Logic.ShouldShow(db, 1, false, false))
        assert.is_true(Logic.ShouldShow(db, 0, true, false)) -- test mode
        assert.is_false(Logic.ShouldShow({ autoHide = true, locked = false }, 0, false, false)) -- unlocked too (2026-11-29)
        assert.is_true(Logic.ShouldShow({ autoHide = false, locked = true }, 0, false, false))
        assert.is_false(Logic.ShouldShow(db, 3, false, true))
    end)
end)

describe("Window settings (panel opacity)", function()
    it("old saves get 75 %; a saved value stays; Restore Defaults resets it; an old snapWindows is ignored", function()
        local M = load()
        local db = M.Migrate({ x = 12, y = 34 })
        assert.equal(0.75, db.opacity)
        assert.equal(12, db.x)
        db = M.Migrate({ opacity = 0.4, snapWindows = false })
        assert.equal(0.4, db.opacity)
        db = M.RestoreDefaults({ opacity = 0.4, snapWindows = false, bindings = {}, bindingRanks = {}, watch = {} })
        assert.equal(0.75, db.opacity)
    end)
end)

describe("Logic.SetFilter", function()
    it("hides with false and shows again by removing the key", function()
        local Logic, f = load(), {}
        Logic.SetFilter(f, "PaTiHeal", false)
        assert.is_false(f.PaTiHeal)
        Logic.SetFilter(f, "PaTiHeal", true)
        assert.is_nil(f.PaTiHeal)
    end)
end)
