-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExpChatIntegration.ExpChatIntegration.useInterpolatedClientSettings
-- Decompile time: 1.07 ms

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.ChatPlatformContext)

local useChatPlatform = require(script.Parent.useChatPlatform)

return function(a1) -- Line: 12; upvalues: useChatPlatform (val), SignalsReact (val), React (val)
    local v1 = SignalsReact.useSignalState((useChatPlatform()).getInterpolators)
    local getBackgroundColor = v1.getBackgroundColor
    local getBackgroundTransparency = v1.getBackgroundTransparency
    local v2, u20 = React.useState({
        BackgroundColor3 = getBackgroundColor(a1),
        BackgroundTransparency = getBackgroundTransparency(a1),
    })
    local v3 = {a1, getBackgroundColor, getBackgroundTransparency}

    React.useEffect(
        function()
            -- Line: 23
            -- upvalues: u20 (val), getBackgroundColor (val), a1 (val), getBackgroundTransparency (val)
            u20({
                BackgroundColor3 = getBackgroundColor(a1),
                BackgroundTransparency = getBackgroundTransparency(a1),
            })
        end,
        v3
    )

    return v2
end