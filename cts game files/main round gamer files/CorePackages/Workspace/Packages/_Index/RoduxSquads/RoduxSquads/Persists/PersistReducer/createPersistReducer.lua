-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Persists.PersistReducer.createPersistReducer
-- Decompile time: 2.34 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local Parent = RoduxSquads.Parent
local Rodux = require(Parent.Rodux)
local createInternalPersistManager = require(RoduxSquads.Persists.PersistManager).createInternalPersistManager
local createPersistManager = require(RoduxSquads.Persists.PersistManager).createPersistManager
local createPause = require(RoduxSquads.Persists.Actions).createPause
local createPersistAndUpdateState = (require(RoduxSquads.Persists.Actions)).createPersistAndUpdateState
local u29 = {isPaused = false}

return function(a1, a2)
    -- Line: 13
    -- upvalues: createPause (val), createPersistAndUpdateState (val), createInternalPersistManager (val)
    -- upvalues: createPersistManager (val), u29 (val), Rodux (val)
    local u2 = false
    local v1 = createPause(a1)
    local u8 = createPersistAndUpdateState(a1)
    local u11 = createInternalPersistManager(a1)
    local v2 = createPersistManager(a1, u11)
    local isPaused = u29.isPaused
    local u26 = nil

    if u11 then
        u11.bindToStorage(function(a1) -- Line: 27; upvalues: u26 (ref)
            u26 = a1
        end)

        u26 = u11.get()
    end

    local createReducer = Rodux.createReducer
    local v3 = {}

    v3[u8.name] = function(a1, a2) -- Line: 55; upvalues: isPaused (ref)
        isPaused = false
        return {isPaused = isPaused}
    end

    v3[v1.name] = function(a1, a2) -- Line: 59; upvalues: isPaused (ref)
        isPaused = true
        return {isPaused = isPaused}
    end

    local v4 = createReducer(u29, v3)

    return function(a1, a2_2)
        -- Line: 33
        -- upvalues: u11 (val), u2 (ref), u26 (ref), u8 (val), isPaused (ref), a2 (val)
        if u11 and not u2 then
            a1 = u26 or a1
        end

        u2 = true
        local v1 = a1

        if u8.name == a2_2.type then
            return u26
        end

        if not isPaused then
            v1 = a2(a1, a2_2)

            if u11 and v1 ~= a1 then
                u11.update(v1)
            end
        end

        return v1
    end, v4, v2
end