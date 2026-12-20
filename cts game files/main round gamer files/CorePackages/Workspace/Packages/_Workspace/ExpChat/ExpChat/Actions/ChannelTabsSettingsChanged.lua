-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ChannelTabsSettingsChanged
-- Decompile time: 0.67 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; types: a1: string
        return {property = a1, value = a2}
    end
)