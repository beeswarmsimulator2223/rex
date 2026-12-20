-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ReloadedMessagesForConversations
-- Decompile time: 0.70 ms

return (require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 12; types: a1: table
        return {conversationIds = a1}
    end
))