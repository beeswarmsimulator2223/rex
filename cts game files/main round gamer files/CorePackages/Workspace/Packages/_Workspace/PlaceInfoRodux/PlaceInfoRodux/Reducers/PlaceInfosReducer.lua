-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Reducers.PlaceInfosReducer
-- Decompile time: 1.87 ms

local PlaceInfoRodux = script:FindFirstAncestor("PlaceInfoRodux")
local Parent = PlaceInfoRodux.Parent
local ReceivedMultiplePlaceInfos = require(PlaceInfoRodux.Actions).ReceivedMultiplePlaceInfos
local Immutable = (require(Parent.AppCommonLib)).Immutable

return function(a1, a2) -- Line: 9; upvalues: ReceivedMultiplePlaceInfos (val), Immutable (val)
    local v1 = a1 or {}
    local v2 = v1

    if a2.type == ReceivedMultiplePlaceInfos.name then
        v1 = {}

        for i, v in ipairs(a2.placeInfos) do
            v1[v.placeId] = v
        end

        v2 = Immutable.JoinDictionaries(v2, v1)
    end

    return v2
end