-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatChatWindowSlot
-- Decompile time: 1.98 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)
local FriendsChatMessageList = require(script.Parent.FriendsChatMessageList)

require(script.Parent.useConversationHeaderFadeLayout)

local useConversationMessagePool = require(script.Parent.useConversationMessagePool)

return function(a1)
    -- Line: 36
    -- upvalues: useConversationMessagePool (val), React (val), FriendsChatMessageList (val)
    -- types: a1: table
    local fadeLayout = a1.fadeLayout
    return React.createElement(
        FriendsChatMessageList,
        {
            layoutOrder = a1.layoutOrder,
            conversationId = a1.conversationId,
            scrollViewChildrenSignal = useConversationMessagePool({
                conversationId = a1.conversationId,
                shouldReadMessages = a1.hasConversationId,
                chatWindowSettings = a1.hostChatWindowSettings,
                textTransparency = a1.textTransparency,
                isSpatialUIEnabled = a1.isSpatialUIEnabled,
            }),
            contentTopPadding = fadeLayout.contentTopPadding,
            messageFadeSequence = fadeLayout.messageFadeSequence,
            onCanvasPositionChanged = fadeLayout.onMessageCanvasPositionChanged,
            onViewportAbsoluteSizeChanged = fadeLayout.onMessageViewportAbsoluteSizeChanged,
            chatWindowSettings = a1.chatWindowSettings,
            transparencyValue = a1.transparencyValue,
            textTransparency = a1.textTransparency,
            isSpatialUIEnabled = a1.isSpatialUIEnabled,
            isChannelBarVisible = a1.isChannelBarVisible,
            scrollToTopOnReset = a1.shouldOpenToOsaSystemMessage,
            onHovered = a1.onHovered,
            onUnhovered = a1.onUnhovered,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
        }
    )
end