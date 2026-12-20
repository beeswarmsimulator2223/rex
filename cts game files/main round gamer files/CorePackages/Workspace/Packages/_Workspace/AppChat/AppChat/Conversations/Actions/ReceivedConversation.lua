-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ReceivedConversation
-- Decompile time: 0.52 ms

return require((script:FindFirstAncestor("AppChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {conversation = a1}
    end
)