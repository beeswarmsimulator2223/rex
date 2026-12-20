-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Stores.GetIsLocalUserUnder13Store.createIsLocalUserUnder13Store
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("UserLib").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 15; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(false)
    return {
        getIsLocalUserUnder13 = v1,
        setIsLocalUserUnder13 = u3,
        reset = function() -- Line: 18; upvalues: u3 (val)
            u3(false)
        end,
    }
end