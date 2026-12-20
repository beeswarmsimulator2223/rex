-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetFavoriteAsset
-- Decompile time: 0.33 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 4
        return {id = a1, isFavorite = a2}
    end
)