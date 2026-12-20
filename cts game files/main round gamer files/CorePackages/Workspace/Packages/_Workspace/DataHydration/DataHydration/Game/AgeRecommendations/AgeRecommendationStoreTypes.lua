-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.AgeRecommendations.AgeRecommendationStoreTypes
-- Decompile time: 1.40 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)

local t = require(Parent.t)

return {
    ageRecommendationResponseValidator = t.interface({
        ageRecommendationDetails = t.interface({
            summary = t.interface({
                ageRecommendation = t.optional(
                    (t.interface({
                        displayName = t.optional(t.string),
                        displayNameWithHeaderShort = t.optional(t.string),
                        igrsRating = t.optional(t.string),
                        igrsRatingDisplayMessage = t.optional(t.string),
                        minimumAgeDisplay = t.optional(t.string),
                    }))
                ),
            }),
        }),
    }),
}