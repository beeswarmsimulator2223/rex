-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.useContextualInfo
-- Decompile time: 1.82 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = dependencies.React
local useLocalization = require(Parent_2.Localization).Hooks.useLocalization
local getRecommendationContextualInfoDisplay = require(Parent_2.SocialCommon).Utils.getRecommendationContextualInfoDisplay
local FFlagShowClassmatesOnPYMK = require(Parent_2.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = require(Parent_2.SharedFlags).FFlagProfilePlatformSeededPymk

require(Parent_2.UserList)

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), FFlagShowClassmatesOnPYMK (val), FFlagProfilePlatformSeededPymk (val)
    -- upvalues: React (val), getRecommendationContextualInfoDisplay (val)
    -- types: a1: table
    local v1 = {
        singularMutualConnection = "Feature.Friends.Label.OneMutual",
        frequents = "Feature.Friends.Label.Frequent",
        connectionRequests = "Feature.Friends.Label.Request",
        contacts = "Feature.Friends.Description.FromContacts",
        mutualConnections = {
            "Feature.Friends.Label.MultipleMutuals",
            numConnections = a1.recommendation.mutualFriendsCount,
        },
    }
    v1.classmates = if not FFlagShowClassmatesOnPYMK then nil else "Feature.Schools.Label.Classmates"
    v1.friendOfSeed = if not FFlagProfilePlatformSeededPymk or not a1.seedUserDisplayName then
        nil
    else
        {"Feature.Friends.Label.FriendOfUser", displayName = a1.seedUserDisplayName}
    local u25 = useLocalization(v1)

    return React.useMemo(
        function() -- Line: 47; upvalues: a1 (val), getRecommendationContextualInfoDisplay (upval), u25 (val)
            return getRecommendationContextualInfoDisplay({
                recommendation = {
                    contextType = a1.recommendation.contextType,
                    mutualFriendsList = a1.recommendation.mutualFriendsList,
                    mutualFriendsCount = a1.recommendation.mutualFriendsCount,
                    hasIncomingFriendRequest = a1.hasIncomingFriendRequest,
                },
                localized = u25,
            })
        end,
        {
            u25,
            a1.recommendation.contextType,
            a1.recommendation.mutualFriendsList,
            a1.recommendation.mutualFriendsCount,
            a1.hasIncomingFriendRequest,
        }
    )
end