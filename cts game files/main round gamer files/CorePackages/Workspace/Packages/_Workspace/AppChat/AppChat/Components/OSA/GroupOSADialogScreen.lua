-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.OSA.GroupOSADialogScreen
-- Decompile time: 2.39 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local API = require(Parent.AppChatNetworking).rodux.GetConversationDetails.API
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local EnumScreens = require(AppChat.EnumScreens)
local GroupOSADialog = require(script.Parent.GroupOSADialog)

return function()
    -- Line: 15
    -- upvalues: useNavigation (val), useDispatch (val), React (val), API (val), EnumScreens (val)
    -- upvalues: RemovedConversation (val), GroupOSADialog (val)
    local u1 = useNavigation()
    local u3 = useDispatch()
    local u7 = u1.getParam("conversationId", nil)

    return React.createElement(
        GroupOSADialog,
        {
            conversationId = u7,
            onClose = React.useCallback(
                function() -- Line: 22; upvalues: u1 (val)
                    if u1.isFocused() then
                        u1.goBack()
                    end
                end,
                {u1}
            ),
            onJoin = React.useCallback(
                function() -- Line: 28; upvalues: u7 (val), u3 (val), API (upval), u1 (val), EnumScreens (upval)
                    if u7 then
                        u3(API(u7))
                    end

                    u1.navigate(
                        EnumScreens.ChatConversation,
                        {isNavigatedFromGroupOSAJoin = true, conversationId = u7}
                    )
                end,
                {u1, u7, u3}
            ),
            onDecline = React.useCallback(
                function() -- Line: 39; upvalues: u7 (val), u3 (val), RemovedConversation (upval), u1 (val)
                    if u7 then
                        u3(RemovedConversation(u7))
                    end

                    if u1.isFocused() then
                        u1.goBack()
                    end
                end,
                {u1, u3, u7}
            ),
            impressionId = u1.getParam("impressionId", nil),
            modalVariant = u1.getParam("modalVariant", nil),
        }
    )
end