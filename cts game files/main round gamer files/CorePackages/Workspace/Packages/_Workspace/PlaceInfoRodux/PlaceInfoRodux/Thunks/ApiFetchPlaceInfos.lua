-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.Thunks.ApiFetchPlaceInfos
-- Decompile time: 2.49 ms

local PlaceInfoRodux = script:FindFirstAncestor("PlaceInfoRodux")
local Parent = PlaceInfoRodux.Parent
local Functional = require(Parent.AppCommonLib).Functional
local GetPlaceInfos = require(PlaceInfoRodux.Requests).GetPlaceInfos
local PlaceInfoModel = require(PlaceInfoRodux.Models).PlaceInfoModel
local ReceivedMultiplePlaceInfos = (require(PlaceInfoRodux.Actions)).ReceivedMultiplePlaceInfos

return function(a1, a2)
    -- Line: 10
    -- upvalues: GetPlaceInfos (val), Functional (val), PlaceInfoModel (val), ReceivedMultiplePlaceInfos (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: GetPlaceInfos (upval), a1 (val), a2 (val), Functional (upval), PlaceInfoModel (upval)
        -- upvalues: ReceivedMultiplePlaceInfos (upval)
        return ((GetPlaceInfos(a1, a2)):andThen(function(a1)
            -- Line: 12
            -- upvalues: Functional (upval), PlaceInfoModel (upval), a1_2 (val), ReceivedMultiplePlaceInfos (upval)
            local responseBody = a1.responseBody
            local v1 = Functional.Map(
                responseBody,
                function(a1) -- Line: 15; upvalues: PlaceInfoModel (upval)
                    return PlaceInfoModel.fromWeb(a1)
                end
            )

            a1_2:dispatch((ReceivedMultiplePlaceInfos(v1)))

            return v1
        end)):catch(function(a1) -- Line: 22
            warn("ApiFetchlaceInfos failed with error code " .. tostring(a1.HttpError))
        end)
    end
end