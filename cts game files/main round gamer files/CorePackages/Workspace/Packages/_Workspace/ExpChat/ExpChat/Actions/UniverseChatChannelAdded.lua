-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.UniverseChatChannelAdded
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; types: a1: string, a2: number
        return {channelName = a1, tabIndex = a2}
    end
)