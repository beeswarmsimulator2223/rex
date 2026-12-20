-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.MarkChannelUnreadForSystemMessage
-- Decompile time: 0.67 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 11; types: a1: string, a2: string, a3: string?
        return {text = a1, channelNameOverride = a2, metadata = a3}
    end
)