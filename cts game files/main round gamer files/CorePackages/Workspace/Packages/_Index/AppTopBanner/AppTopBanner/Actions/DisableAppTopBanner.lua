-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTopBanner.AppTopBanner.Actions.DisableAppTopBanner
-- Decompile time: 0.47 ms

return require((script:FindFirstAncestor("AppTopBanner")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {isDisabled = a1}
    end
)