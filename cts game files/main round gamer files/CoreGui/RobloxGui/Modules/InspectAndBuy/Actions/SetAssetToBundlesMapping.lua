-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetAssetToBundlesMapping
-- Decompile time: 0.36 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 4
        return {assetId = a1, bundleIds = a2}
    end
)