-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ChangedParticipants
-- Decompile time: 0.69 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 6
        return {conversationId = a1, participants = a2, title = a3, lastUpdated = a4}
    end
)