-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.SendingMessage
-- Decompile time: 0.56 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 6
        return {conversationId = a1, message = a2}
    end
)