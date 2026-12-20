-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingFriends.NetworkingFriends.createRequestThunks
-- Decompile time: 3.24 ms

require(script.Parent.networkingFriendsTypes)

local networkRequests = script.Parent.networkRequests
local createGetFriendsFromUserId = require(networkRequests.createGetFriendsFromUserId)
local createFindFriendsFromUserId = require(networkRequests.createFindFriendsFromUserId)
local createSearchFriendsByQuery = require(networkRequests.createSearchFriendsByQuery)
local createGetFriendRequestsCount = require(networkRequests.createGetFriendRequestsCount)
local createUnfriendTargetUserId = require(networkRequests.createUnfriendTargetUserId)
local createGetFriendRequests = require(networkRequests.createGetFriendRequests)
local createAcceptFriendRequestFromUserId = require(networkRequests.createAcceptFriendRequestFromUserId)
local createDeclineFriendRequestFromUserId = require(networkRequests.createDeclineFriendRequestFromUserId)
local createDeclineAllFriendRequests = require(networkRequests.createDeclineAllFriendRequests)
local createGetFriendsCountFromUserId = require(networkRequests.createGetFriendsCountFromUserId)
local createGetInactiveFriends = require(networkRequests.createGetInactiveFriends)
local createRequestFriendshipFromUserId = require(networkRequests.createRequestFriendshipFromUserId)
local createRequestFriendshipFromContactId = require(networkRequests.createRequestFriendshipFromContactId)
local createGetFollowingExists = require(networkRequests.createGetFollowingExists)
local createGetUserFollowers = require(networkRequests.createGetUserFollowers)
local createGetFriendRecommendationsFromUserId = require(networkRequests.createGetFriendRecommendationsFromUserId)
local createGetFriendshipStatus = require(networkRequests.createGetFriendshipStatus)
local createGetExtendedFriendshipStatus = require(networkRequests.createGetExtendedFriendshipStatus)
local createAcceptFriendRequestWithToken = require(networkRequests.createAcceptFriendRequestWithToken)
local createGetFollowersCount = require(networkRequests.createGetFollowersCount)
local createGetFollowingsCount = require(networkRequests.createGetFollowingsCount)
local createValidateFriendRequestNickname = require(networkRequests.createValidateFriendRequestNickname)

return function(a1)
    -- Line: 32
    -- upvalues: createGetFriendsFromUserId (val), createFindFriendsFromUserId (val), createSearchFriendsByQuery (val)
    -- upvalues: createGetFriendRequestsCount (val), createUnfriendTargetUserId (val), createGetFriendRequests (val)
    -- upvalues: createAcceptFriendRequestFromUserId (val), createDeclineFriendRequestFromUserId (val)
    -- upvalues: createDeclineAllFriendRequests (val), createGetFriendsCountFromUserId (val)
    -- upvalues: createGetInactiveFriends (val), createRequestFriendshipFromUserId (val)
    -- upvalues: createRequestFriendshipFromContactId (val), createGetFollowingExists (val)
    -- upvalues: createGetUserFollowers (val), createGetFriendRecommendationsFromUserId (val)
    -- upvalues: createGetFriendshipStatus (val), createGetExtendedFriendshipStatus (val)
    -- upvalues: createAcceptFriendRequestWithToken (val), createGetFollowersCount (val), createGetFollowingsCount (val)
    -- upvalues: createValidateFriendRequestNickname (val)
    return {
        GetFriendsFromUserId = createGetFriendsFromUserId(a1),
        FindFriendsFromUserId = createFindFriendsFromUserId(a1),
        SearchFriendsByQuery = createSearchFriendsByQuery(a1),
        GetFriendRequestsCount = createGetFriendRequestsCount(a1),
        UnfriendTargetUserId = createUnfriendTargetUserId(a1),
        GetFriendRequests = createGetFriendRequests(a1),
        AcceptFriendRequestFromUserId = createAcceptFriendRequestFromUserId(a1),
        DeclineFriendRequestFromUserId = createDeclineFriendRequestFromUserId(a1),
        DeclineAllFriendRequests = createDeclineAllFriendRequests(a1),
        GetFriendsCountFromUserId = createGetFriendsCountFromUserId(a1),
        GetInactiveFriends = createGetInactiveFriends(a1),
        RequestFriendshipFromUserId = createRequestFriendshipFromUserId(a1),
        RequestFriendshipFromContactId = createRequestFriendshipFromContactId(a1),
        GetFollowingExists = createGetFollowingExists(a1),
        GetUserFollowers = createGetUserFollowers(a1),
        GetFriendRecommendationsFromUserId = createGetFriendRecommendationsFromUserId(a1),
        GetFriendshipStatus = createGetFriendshipStatus(a1),
        GetExtendedFriendshipStatus = createGetExtendedFriendshipStatus(a1),
        AcceptFriendRequestWithToken = createAcceptFriendRequestWithToken(a1),
        GetFollowersCount = createGetFollowersCount(a1),
        GetFollowingsCount = createGetFollowingsCount(a1),
        ValidateFriendRequestNickname = createValidateFriendRequestNickname(a1),
    }
end