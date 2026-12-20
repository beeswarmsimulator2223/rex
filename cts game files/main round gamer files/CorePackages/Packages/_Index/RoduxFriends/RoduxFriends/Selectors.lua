-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Selectors
-- Decompile time: 0.71 ms

return function(a1) -- Line: 1
    return {
        isFriendsWith = require(script.isFriendsWith)(a1),
        getSortedByRankRecommendations = require(script.getSortedByRankRecommendations)(a1),
        selectFriendshipStatusesByUserIds = require(script.selectFriendshipStatusesByUserIds)(a1),
        getRecommendationIdsBySource = require(script.getRecommendationIdsBySource)(a1),
        selectRecommendationsForUserId = require(script.selectRecommendationsForUserId)(a1),
        getSortedByRankRecommendationIds = require(script.getSortedByRankRecommendationIds)(a1),
    }
end