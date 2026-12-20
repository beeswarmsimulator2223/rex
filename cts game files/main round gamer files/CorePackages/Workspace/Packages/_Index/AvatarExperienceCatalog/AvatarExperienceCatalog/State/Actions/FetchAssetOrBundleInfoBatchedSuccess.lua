-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Actions.FetchAssetOrBundleInfoBatchedSuccess
-- Decompile time: 0.50 ms

return require((script:FindFirstAncestor("AvatarExperienceCatalog")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 16; types: a1: table
        return {
            hydratedBundles = a1.hydratedBundles,
            assetsInBundle = a1.assetsInBundle,
            hydratedAssets = a1.hydratedAssets,
        }
    end
)