-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GamesByPlaceId.ApiFetchGamesDataByPlaceIds
-- Decompile time: 3.08 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local DataHydration = require(Parent.DataHydration)
local Functional = require(Parent.AppCommonLib).Functional
local GamesMultigetPlaceDetails = require(GameDetailRodux.GamesByPlaceId.GamesMultigetPlaceDetails)
local PlaceInfoModel = require(Parent.PlaceInfoRodux).Models.PlaceInfoModel
local ReceivedPlacesInfos = require(Parent.PlaceInfoRodux).Actions.ReceivedPlacesInfos
local ConvertUniverseIdToString = (require(Parent.SharedFlags)).ConvertUniverseIdToString

return function(a1, a2)
    -- Line: 12
    -- upvalues: GamesMultigetPlaceDetails (val), Functional (val), PlaceInfoModel (val)
    -- upvalues: ConvertUniverseIdToString (val), ReceivedPlacesInfos (val), DataHydration (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: a2 (val), GamesMultigetPlaceDetails (upval), a1 (val), Functional (upval), PlaceInfoModel (upval)
        -- upvalues: ConvertUniverseIdToString (upval), ReceivedPlacesInfos (upval), DataHydration (upval)
        if a2 and #a2 ~= 0 then
            return (GamesMultigetPlaceDetails(a1, a2)):andThen(function(a1)
                -- Line: 18
                -- upvalues: Functional (upval), PlaceInfoModel (upval), ConvertUniverseIdToString (upval), a1_2 (val)
                -- upvalues: ReceivedPlacesInfos (upval), DataHydration (upval)
                local responseBody = a1.responseBody
                local u2 = {}
                local v1 = Functional.Map(
                    responseBody,
                    function(a1)
                        -- Line: 22
                        -- upvalues: PlaceInfoModel (upval), ConvertUniverseIdToString (upval), u2 (val)
                        local v1 = PlaceInfoModel.fromWeb(a1)
                        table.insert(u2, (ConvertUniverseIdToString(v1.universeId)))

                        return v1
                    end
                )

                a1_2:dispatch((ReceivedPlacesInfos(v1)))

                if #u2 > 0 then
                    DataHydration.Game.getGameIconStore(false).getAndFetchGameIcons(u2)
                end

                return v1
            end)
        end
    end
end