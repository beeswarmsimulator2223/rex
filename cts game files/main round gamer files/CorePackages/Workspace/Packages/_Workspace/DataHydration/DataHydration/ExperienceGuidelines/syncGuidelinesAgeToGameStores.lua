-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.syncGuidelinesAgeToGameStores
-- Decompile time: 1.87 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local getGameInfoStore = require(DataHydration.Game.GameInfo.getGameInfoStore)
local getAgeRecommendationStore = require(DataHydration.Game.AgeRecommendations.getAgeRecommendationStore)
local FFlagLuaAppDataHydrationUpdateItem = require(Parent.SharedFlags).FFlagLuaAppDataHydrationUpdateItem

require(script.Parent.ExperienceGuidelinesStoreTypes)

return {
    syncGuidelinesAgeToGameStores = function(a1, a2)
        -- Line: 11
        -- upvalues: FFlagLuaAppDataHydrationUpdateItem (val), getGameInfoStore (val), getAgeRecommendationStore (val)
        -- types: a1: number
        local ageRecommendationDetails = a2.ageRecommendationDetails
        local ageRecommendationSummary = ageRecommendationDetails
            and ageRecommendationDetails.ageRecommendationSummary
        local ageRecommendation = ageRecommendationSummary and ageRecommendationSummary.ageRecommendation

        if not ageRecommendation then
            return
        end

        local v1 = tostring(a1)

        if FFlagLuaAppDataHydrationUpdateItem then
            (getGameInfoStore(false)).updateGameInfo(
                v1,
                {
                    gameMinimumAge = ageRecommendation.minimumAge,
                    gameAgeDisplayName = ageRecommendation.displayName,
                    contentMaturity = ageRecommendation.contentMaturity,
                }
            )
        end

        local updateAgeRecommendations = (getAgeRecommendationStore(false)).updateAgeRecommendations
        local v2 = {}
        v2[v1] = {
            displayName = ageRecommendation.displayName,
            displayNameWithHeaderShort = ageRecommendation.displayNameWithHeaderShort,
            igrsRating = ageRecommendation.igrsRating,
            igrsRatingDisplayMessage = ageRecommendation.igrsRatingDisplayMessage,
        }

        updateAgeRecommendations(v2)
    end,
}