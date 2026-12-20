-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatInputBarOnFocus
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local React = require(Parent.React)
local useChatPlatform = require(script.Parent.useChatPlatform)

return function() -- Line: 8; upvalues: useChatPlatform (val), React (val)
    local getTransparencyStore = useChatPlatform().getTransparencyStore
    local v1 = {getTransparencyStore}
    local v2 = {getTransparencyStore}

    return {
        onFocusGained = React.useCallback(
            function() -- Line: 14; upvalues: getTransparencyStore (val)
                getTransparencyStore(false).setTextboxFocus()
            end,
            v1
        ),
        onFocusLost = React.useCallback(
            function() -- Line: 17; upvalues: getTransparencyStore (val)
                getTransparencyStore(false).clearTextboxFocus()
            end,
            v2
        ),
    }
end