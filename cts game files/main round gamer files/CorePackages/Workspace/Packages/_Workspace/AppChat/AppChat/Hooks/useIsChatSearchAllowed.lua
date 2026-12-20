-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsChatSearchAllowed
-- Decompile time: 0.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local useAppPolicy = require(AppChat.Hooks.useAppPolicy)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)

return function() -- Line: 10; upvalues: useAppPolicy (val), useIsChatEnabled (val)
    local v1 = useAppPolicy(function(a1) -- Line: 11
        return a1.getChatHeaderSearch()
    end)
    local v2 = useIsChatEnabled()

    return v1 and v2 or false
end