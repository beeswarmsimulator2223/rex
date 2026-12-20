-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatOpenConversationEventReceiver
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)

require(Parent.SocialCommon)

local openConversationRequestSignal = require(script.Parent.openConversationRequestSignal)

return function(a1) -- Line: 12; upvalues: React (val), openConversationRequestSignal (val); types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.navigateToChat}

    useEffect(
        function() -- Line: 13; upvalues: openConversationRequestSignal (upval), a1 (val)
            local u5 = openConversationRequestSignal:connect(a1.navigateToChat)
            return function() -- Line: 15; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v1
    )

    return nil
end