-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.UniverseChatChannelSelected
-- Decompile time: 0.52 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 13; types: a1: string, a2: boolean?
        return {channelName = a1, isUserInitiated = a2}
    end
)