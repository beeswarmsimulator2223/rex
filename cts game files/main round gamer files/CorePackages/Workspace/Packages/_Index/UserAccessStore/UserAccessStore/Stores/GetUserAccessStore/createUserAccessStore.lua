-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAccessStore.UserAccessStore.Stores.GetUserAccessStore.createUserAccessStore
-- Decompile time: 2.29 ms

local Parent = script:FindFirstAncestor("UserAccessStore").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 22; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(nil)
    return {
        getUserAccessRestrictionDetail = v1,
        setUserAccessRestrictionDetail = u3,
        reset = function() -- Line: 26; upvalues: u3 (val)
            u3(nil)
        end,
    }
end