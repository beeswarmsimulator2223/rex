-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.TextChatChannelSelected
-- Decompile time: 0.54 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a1: string, a2: boolean
        return {channelName = a1, shouldReorderTabs = a2}
    end
)