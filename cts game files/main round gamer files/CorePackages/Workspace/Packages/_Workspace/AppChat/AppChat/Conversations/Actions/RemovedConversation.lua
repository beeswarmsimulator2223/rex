-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.RemovedConversation
-- Decompile time: 0.48 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {conversationId = a1}
    end
)