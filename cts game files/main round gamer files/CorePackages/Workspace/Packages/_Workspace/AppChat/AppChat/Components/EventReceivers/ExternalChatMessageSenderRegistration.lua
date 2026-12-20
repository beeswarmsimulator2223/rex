-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.ExternalChatMessageSenderRegistration
-- Decompile time: 1.55 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local GetExternalChatMessageSenderStore = require(AppChat.Stores.GetExternalChatMessageSenderStore)
local useExternalChatMessageSender = require(AppChat.Hooks.useExternalChatMessageSender)

return function(a1)
    -- Line: 13
    -- upvalues: useExternalChatMessageSender (val), GetExternalChatMessageSenderStore (val), React (val)
    -- types: a1: table
    local u7 = useExternalChatMessageSender(a1.isInExperience == true)
    local u9 = GetExternalChatMessageSenderStore()
    local v1 = {u7, u9}

    React.useEffect(
        function() -- Line: 17; upvalues: u9 (val), u7 (val)
            u9.setSender(u7)
        end,
        v1
    )

    v1 = {u9}
    React.useEffect(
        function() -- Line: 21; upvalues: u9 (val)
            return u9.clearSender
        end,
        v1
    )

    return nil
end