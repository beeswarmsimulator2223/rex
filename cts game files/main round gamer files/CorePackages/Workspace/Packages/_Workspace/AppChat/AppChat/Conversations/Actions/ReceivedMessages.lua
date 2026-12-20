-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ReceivedMessages
-- Decompile time: 0.74 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 6
        return {
            conversationId = a1,
            messages = a2,
            shouldMarkConversationUnread = a3,
            exclusiveStartMessageId = a4,
        }
    end
)