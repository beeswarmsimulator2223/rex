-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.ConversationOverlayScreen
-- Decompile time: 2.24 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local EnumScreens = require(AppChat.EnumScreens)
local useNavigation = require(Parent.Navigation).useNavigation
local ConversationOverlayContainer = require(script.Parent.ConversationOverlayContainer)

return function(a1)
    -- Line: 17
    -- upvalues: useNavigation (val), React (val), EnumScreens (val), ConversationOverlayContainer (val)
    -- types: a1: table
    local u2 = useNavigation()
    return React.createElement(
        ConversationOverlayContainer,
        {
            conversationId = u2 and u2.getParam("conversationId", nil),
            dismissModal = React.useCallback(
                function() -- Line: 20; upvalues: u2 (val), EnumScreens (upval)
                    if u2 and u2.state.routeName == EnumScreens.ConversationOverlay then
                        u2.goBack(u2.state.key)
                    end
                end,
                {u2}
            ),
        }
    )
end