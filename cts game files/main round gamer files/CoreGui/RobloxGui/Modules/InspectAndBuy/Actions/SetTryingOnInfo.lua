-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetTryingOnInfo
-- Decompile time: 0.34 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 4
        return {tryingOn = a1, assetId = a2, assetTypeId = a3}
    end
)