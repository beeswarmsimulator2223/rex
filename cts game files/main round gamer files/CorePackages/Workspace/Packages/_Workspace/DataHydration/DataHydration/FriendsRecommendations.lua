-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations
-- Decompile time: 0.48 ms

require(script.FriendsRecommendationsStoreTypes)
require(script.SduiFriendRecommendationTypes)
require(script.createSduiFriendRecommendationsStore)

return {
    FriendsRecommendationsStore = require(script.FriendsRecommendationsStore),
    Enums = require(script.Enums),
    FriendRecommendations = require(script.SduiFriendRecommendations),
}