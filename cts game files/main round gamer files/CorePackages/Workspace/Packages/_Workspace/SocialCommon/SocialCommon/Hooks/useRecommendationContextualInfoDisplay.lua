-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useRecommendationContextualInfoDisplay
-- Decompile time: 4.08 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getRecommendationContextualInfoDisplay = require(SocialCommon.Utils.getRecommendationContextualInfoDisplay)
local FFlagShowClassmatesOnPYMK = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)

return function(a1)
    -- Line: 30
    -- upvalues: useLocalization (val), FFlagShowClassmatesOnPYMK (val), getRecommendationContextualInfoDisplay (val)
    -- types: a1: table
    return getRecommendationContextualInfoDisplay({
        recommendation = a1,
        localized = useLocalization({
            singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
            frequents = "Feature.Friends.Label.Frequent",
            connectionRequests = "Feature.Friends.Label.FriendRequest",
            contacts = "Feature.Friends.Description.FromContacts",
            mutualConnections = {"Feature.Friends.Label.MutualFriendsTitle", numConnections = a1.mutualFriendsCount},
            classmates = if not FFlagShowClassmatesOnPYMK then nil else "Feature.Schools.Label.Classmates",
        }),
    })
end