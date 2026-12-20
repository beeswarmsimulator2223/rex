-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetAppLoadedStore.createAppLoadedStore
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

return function() -- Line: 13; upvalues: createSessionScopedSignal (val)
    local v1, u3 = createSessionScopedSignal(false)
    return {
        getAppLoaded = v1,
        setAppLoaded = function(a1) -- Line: 16; upvalues: u3 (val); types: a1: boolean
            u3(a1)
        end,
    }
end