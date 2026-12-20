-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useChatInputBarOnDictationActiveChanged
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("ExpChatIntegration")).Parent
local React = require(Parent.React)
local useChatPlatform = require(script.Parent.useChatPlatform)

return function() -- Line: 11; upvalues: useChatPlatform (val), React (val)
    local getTransparencyStore = useChatPlatform().getTransparencyStore
    return React.useCallback(
        function(a1) -- Line: 15; upvalues: getTransparencyStore (val); types: a1: boolean
            local v1 = getTransparencyStore(false)

            if a1 then
                v1.setDictationActive()
                return
            end

            v1.clearDictationActive()
        end,
        {getTransparencyStore}
    )
end