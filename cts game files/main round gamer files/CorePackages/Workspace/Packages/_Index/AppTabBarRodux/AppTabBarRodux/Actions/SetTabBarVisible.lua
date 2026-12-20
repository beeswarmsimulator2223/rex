-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTabBarRodux.AppTabBarRodux.Actions.SetTabBarVisible
-- Decompile time: 0.49 ms

return require((script:FindFirstAncestor("AppTabBarRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {isVisible = a1}
    end
)