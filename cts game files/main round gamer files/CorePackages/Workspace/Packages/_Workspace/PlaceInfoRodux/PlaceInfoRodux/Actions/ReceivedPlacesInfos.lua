-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Actions.ReceivedPlacesInfos
-- Decompile time: 0.50 ms

return require((script:FindFirstAncestor("PlaceInfoRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {placesInfos = a1}
    end
)