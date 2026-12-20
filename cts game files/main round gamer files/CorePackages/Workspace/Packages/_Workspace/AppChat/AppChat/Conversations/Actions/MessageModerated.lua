-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.MessageModerated
-- Decompile time: 0.70 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {conversationId = a1, messageId = a2}
    end
)