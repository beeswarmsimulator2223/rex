-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Persists.Actions.createPause
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("RoduxSquads")).Parent
local Rodux = require(Parent.Rodux)

return function(a1) -- Line: 5; upvalues: Rodux (val)
    local storage = a1.storage
    assert(storage ~= nil, "Persist storage is required")

    return Rodux.makeActionCreator(
        (storage.memStorageKey or "") .. "Pause",
        function() -- Line: 10
            return {}
        end
    )
end