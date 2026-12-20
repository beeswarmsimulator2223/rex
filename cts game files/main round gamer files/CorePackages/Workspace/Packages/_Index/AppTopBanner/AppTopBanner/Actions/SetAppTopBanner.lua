-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppTopBanner.AppTopBanner.Actions.SetAppTopBanner
-- Decompile time: 0.52 ms

return require((script:FindFirstAncestor("AppTopBanner")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5) -- Line: 7
        return {
            expanded = a1,
            appTopBannerType = a2,
            appTopBannerContentProps = a3,
            onAppTopBannerClick = a4,
            appTopBannerContentHeight = a5,
        }
    end
)