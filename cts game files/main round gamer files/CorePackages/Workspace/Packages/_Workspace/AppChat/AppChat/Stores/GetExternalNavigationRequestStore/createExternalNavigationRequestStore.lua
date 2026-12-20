-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetExternalNavigationRequestStore.createExternalNavigationRequestStore
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local u13 = {requestId = 0, completedRequestId = 0}

return function() -- Line: 28; upvalues: createSessionScopedSignal (val), u13 (val)
    local u2, u3 = createSessionScopedSignal(u13)
    return {
        getRequest = u2,
        navigateIntoChat = function(a1, a2) -- Line: 31; upvalues: u2 (val), u3 (val); types: a1: string?
            local v1 = u2(false)
            u3({
                screen = if a1 == nil then v1.screen else a1,
                params = if a2 == nil then v1.params else a2,
                requestId = v1.requestId + 1,
                completedRequestId = v1.completedRequestId,
            })
        end,
        completeExternalNavigation = function(a1) -- Line: 42; upvalues: u2 (val), u3 (val); types: a1: number
            local v1 = u2(false)
            u3({
                screen = v1.screen,
                params = v1.params,
                requestId = v1.requestId,
                completedRequestId = a1,
            })
        end,
        reset = function() -- Line: 52; upvalues: u3 (val), u13 (upval)
            u3(u13)
        end,
    }
end