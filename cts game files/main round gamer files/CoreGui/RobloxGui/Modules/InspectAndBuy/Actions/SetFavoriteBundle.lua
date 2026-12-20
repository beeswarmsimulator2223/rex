-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetFavoriteBundle
-- Decompile time: 0.45 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 4
        return {id = a1, isFavorite = a2}
    end
)