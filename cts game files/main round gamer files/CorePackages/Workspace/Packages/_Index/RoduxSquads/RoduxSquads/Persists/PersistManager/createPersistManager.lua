-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Persists.PersistManager.createPersistManager
-- Decompile time: 0.76 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
require(RoduxSquads.Persists.PersistManager.createInternalPersistManager)

local createPause = require(RoduxSquads.Persists.Actions).createPause
local createPersistAndUpdateState = require(RoduxSquads.Persists.Actions).createPersistAndUpdateState

return function(a1, a2) -- Line: 15; upvalues: createPersistAndUpdateState (val), createPause (val)
    if not a2 then
        return nil
    end

    return {
        reset = function() -- Line: 21; upvalues: a2 (val)
            a2.update(nil)
        end,
        persistAndUpdateState = function(a1_2) -- Line: 25; upvalues: createPersistAndUpdateState (upval), a1 (val)
            local v1 = createPersistAndUpdateState(a1)

            if v1 then
                a1_2(v1())
            end
        end,
        pause = function(a1_2) -- Line: 32; upvalues: createPause (upval), a1 (val)
            local v1 = createPause(a1)

            if v1 then
                a1_2(v1())
            end
        end,
    }
end