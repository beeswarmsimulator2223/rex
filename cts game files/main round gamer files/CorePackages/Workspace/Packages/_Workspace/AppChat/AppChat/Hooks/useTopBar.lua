-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useTopBar
-- Decompile time: 1.45 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)

return function(a1) -- Line: 14; upvalues: GetTopBarStore (val), React (val); types: a1: string
    local u3 = GetTopBarStore(false)
    local v1 = {a1}
    local v2 = {a1}

    return {
        setScreenTopBar = React.useCallback(
            function(a1_2) -- Line: 17; upvalues: u3 (val), a1 (val)
                u3.setScreenTopBar(a1, a1_2)
            end,
            v1
        ),
        clearScreenTopBar = React.useCallback(
            function() -- Line: 21; upvalues: u3 (val), a1 (val)
                u3.clearScreenTopBar(a1)
            end,
            v2
        ),
    }
end