-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Actions.ReceivedMultiplePlaceInfos
-- Decompile time: 0.54 ms

return require((script:FindFirstAncestor("PlaceInfoRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {placeInfos = a1}
    end
)