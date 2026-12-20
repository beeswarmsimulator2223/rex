-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux
-- Decompile time: 1.31 ms

local GameDetails = require(script.GameDetails)
local GamesByPlaceId = require(script.GamesByPlaceId)
local GetGameNameAndDescription = require(script.GetGameNameAndDescription)
local FetchGamePlayabilityAndProductInfo = require(script.FetchGamePlayabilityAndProductInfo)
local FetchUserSettingsAndOptions = require(script.FetchUserSettingsAndOptions)

return {
    AgeRecommendations = require(script.AgeRecommendations),
    ExperienceDetails = require(script.ExperienceDetails),
    FetchGamePlayabilityAndProductInfo = FetchGamePlayabilityAndProductInfo,
    FetchUserSettingsAndOptions = FetchUserSettingsAndOptions,
    GameDetails = GameDetails,
    GamesByPlaceId = GamesByPlaceId,
    GetGameNameAndDescription = GetGameNameAndDescription,
    ["jest.config"] = script["jest.config"],
}