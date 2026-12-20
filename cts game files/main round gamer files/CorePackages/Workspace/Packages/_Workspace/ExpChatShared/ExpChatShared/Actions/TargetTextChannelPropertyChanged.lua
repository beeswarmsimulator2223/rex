-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.TargetTextChannelPropertyChanged
-- Decompile time: 0.59 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 15; types: a1: userdata?, a2: boolean, a3: boolean?
        return {textChannel = a1, shouldReorderTabs = a2, isUserInitiated = a3}
    end
)