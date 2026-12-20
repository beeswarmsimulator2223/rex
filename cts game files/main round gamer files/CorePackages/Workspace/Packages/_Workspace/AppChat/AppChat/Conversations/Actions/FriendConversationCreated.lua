-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.FriendConversationCreated
-- Decompile time: 0.52 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 17; types: a1: table
        return {
            newConversationId = a1.newConversationId,
            oldFriendConversationId = a1.oldFriendConversationId,
        }
    end
)