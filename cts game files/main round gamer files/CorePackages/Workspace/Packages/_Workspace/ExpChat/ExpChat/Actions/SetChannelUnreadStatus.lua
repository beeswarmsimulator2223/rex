-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.SetChannelUnreadStatus
-- Decompile time: 1.02 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; types: a1: string, a2: boolean
        return {channelName = a1, hasUnreadMessages = a2}
    end
)