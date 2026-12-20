-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Reducers.UniversePlaceInfos
-- Decompile time: 2.63 ms

local PlaceInfoRodux = script:FindFirstAncestor("PlaceInfoRodux")
local Parent = PlaceInfoRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local ReceivedPlacesInfos = require(PlaceInfoRodux.Actions).ReceivedPlacesInfos
local ConvertUniverseIdToString = (require(Parent.SharedFlags)).ConvertUniverseIdToString

return function(a1, a2)
    -- Line: 9
    -- upvalues: ReceivedPlacesInfos (val), ConvertUniverseIdToString (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == ReceivedPlacesInfos.name then
        for k, v in pairs(a2.placesInfos) do
            v1 = Immutable.Set(v1, ConvertUniverseIdToString(v.universeId), v)
        end
    end

    return v1
end