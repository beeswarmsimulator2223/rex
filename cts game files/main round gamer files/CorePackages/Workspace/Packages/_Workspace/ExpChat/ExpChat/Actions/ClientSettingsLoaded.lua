-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.ClientSettingsLoaded
-- Decompile time: 1.17 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {value = {preferredTransparency = a1.preferredTransparency or 1}}
    end
)