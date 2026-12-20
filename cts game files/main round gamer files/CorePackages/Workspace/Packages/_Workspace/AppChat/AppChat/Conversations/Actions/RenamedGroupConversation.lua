-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.RenamedGroupConversation
-- Decompile time: 0.66 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 6
        return {conversationId = a1, title = a2, isDefaultTitle = a3, lastUpdated = a4}
    end
)