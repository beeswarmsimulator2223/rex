-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createEditsStore
-- Decompile time: 0.78 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 25; upvalues: createSignal (val)
    local u2, u3 = createSignal({})
    return {
        getMap = u2,
        setCommitted = function(a1, a2) -- Line: 28; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = table.clone(u2(false))
            v1[a1] = a2

            u3(v1)
        end,
        clear = function() -- Line: 34; upvalues: u3 (val)
            u3({})
        end,
    }
end