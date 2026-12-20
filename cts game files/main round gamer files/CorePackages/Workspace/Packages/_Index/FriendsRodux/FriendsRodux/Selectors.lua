-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Selectors
-- Decompile time: 1.07 ms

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