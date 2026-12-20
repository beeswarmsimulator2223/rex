-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Persists.PersistManager.createInternalPersistManager
-- Decompile time: 0.88 ms

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
require(RoduxSquads.Persists.PersistStorage.PersistStorage)

return function(a1) -- Line: 11
    local storage = a1.storage

    if not storage then
        return nil
    end

    return {
        update = function(a1) -- Line: 18; upvalues: storage (val)
            return storage:setItem(a1)
        end,
        get = function() -- Line: 22; upvalues: storage (val)
            return storage:getItem()
        end,
        bindToStorage = function(a1) -- Line: 26; upvalues: storage (val)
            return storage:bindAndFire(a1)
        end,
    }
end