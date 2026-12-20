-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.makeDialogScreenTelemetryWrapper
-- Decompile time: 1.62 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatDialogTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val), ChatDialogTelemetryLayer (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: React (upval), ChatDialogTelemetryLayer (upval), a1 (val)
        -- types: a1_2: table
        local conversationId = if not a1_2.navigation then
            nil
        else
            a1_2.navigation.getParam("conversationId")
        return React.createElement(
            ChatDialogTelemetryLayer.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 14; upvalues: conversationId (val)
                        return {conversationId = conversationId}
                    end,
                    {conversationId}
                ),
            },
            React.createElement(a1, a1_2)
        )
    end
end