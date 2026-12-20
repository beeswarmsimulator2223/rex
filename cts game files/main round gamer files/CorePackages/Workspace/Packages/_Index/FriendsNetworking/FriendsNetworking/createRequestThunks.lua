-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsNetworking.FriendsNetworking.createRequestThunks
-- Decompile time: 3.33 ms

require(script.Parent.networkingFriendsTypes)

local networkRequests = script.Parent.networkRequests
local createGetFriendsFromUserId = require(networkRequests.createGetFriendsFromUserId)
local createFindFriendsFromUserId = require(networkRequests.createFindFriendsFromUserId)
local createSearchFriendsByQuery = require(networkRequests.createSearchFriendsByQuery)
local createGetFriendRequestsCount = require(networkRequests.createGetFriendRequestsCount)
local createGetNewFriendRequestsCount = require(networkRequests.createGetNewFriendRequestsCount)
local createUnfriendTargetUserId = require(networkRequests.createUnfriendTargetUserId)
local createGetFriendRequests = require(networkRequests.createGetFriendRequests)
local createAcceptFriendRequestFromUserId = require(networkRequests.createAcceptFriendRequestFromUserId)
local createDeclineFriendRequestFromUserId = require(networkRequests.createDeclineFriendRequestFromUserId)
local createDeclineAllFriendRequests = require(networkRequests.createDeclineAllFriendRequests)
local createClearNewFriendRequests = require(networkRequests.createClearNewFriendRequests)
local createGetFriendsCountFromUserId = require(networkRequests.createGetFriendsCountFromUserId)
local createGetInactiveFriends = require(networkRequests.createGetInactiveFriends)
local createRequestFriendshipFromUserId = require(networkRequests.createRequestFriendshipFromUserId)
local createRequestFriendshipFromContactId = require(networkRequests.createRequestFriendshipFromContactId)
local createGetFollowingExists = require(networkRequests.createGetFollowingExists)
local createGetUserFollowers = require(networkRequests.createGetUserFollowers)
local createGetFriendRecommendationsFromUserId = require(networkRequests.createGetFriendRecommendationsFromUserId)
local createGetFriendshipStatus = require(networkRequests.createGetFriendshipStatus)
local createGetFriendshipStatuses = require(networkRequests.createGetFriendshipStatuses)
local createGetExtendedFriendshipStatus = require(networkRequests.createGetExtendedFriendshipStatus)
local createAcceptFriendRequestWithToken = require(networkRequests.createAcceptFriendRequestWithToken)
local createGetFollowersCount = require(networkRequests.createGetFollowersCount)
local createGetFollowingsCount = require(networkRequests.createGetFollowingsCount)
local createValidateFriendRequestNickname = require(networkRequests.createValidateFriendRequestNickname)
local createRemoveTC = require(networkRequests.createRemoveTC)
local createSendTCRequest = require(networkRequests.createSendTCRequest)

return function(a1)
    -- Line: 37
    -- upvalues: createGetFriendsFromUserId (val), createFindFriendsFromUserId (val), createSearchFriendsByQuery (val)
    -- upvalues: createGetFriendRequestsCount (val), createGetNewFriendRequestsCount (val)
    -- upvalues: createUnfriendTargetUserId (val), createGetFriendRequests (val)
    -- upvalues: createAcceptFriendRequestFromUserId (val), createDeclineFriendRequestFromUserId (val)
    -- upvalues: createDeclineAllFriendRequests (val), createClearNewFriendRequests (val)
    -- upvalues: createGetFriendsCountFromUserId (val), createGetInactiveFriends (val)
    -- upvalues: createRequestFriendshipFromUserId (val), createRequestFriendshipFromContactId (val)
    -- upvalues: createGetFollowingExists (val), createGetUserFollowers (val)
    -- upvalues: createGetFriendRecommendationsFromUserId (val), createGetFriendshipStatus (val)
    -- upvalues: createGetFriendshipStatuses (val), createGetExtendedFriendshipStatus (val)
    -- upvalues: createAcceptFriendRequestWithToken (val), createGetFollowersCount (val), createGetFollowingsCount (val)
    -- upvalues: createValidateFriendRequestNickname (val), createRemoveTC (val), createSendTCRequest (val)
    return {
        GetFriendsFromUserId = createGetFriendsFromUserId(a1),
        FindFriendsFromUserId = createFindFriendsFromUserId(a1),
        SearchFriendsByQuery = createSearchFriendsByQuery(a1),
        GetFriendRequestsCount = createGetFriendRequestsCount(a1),
        GetNewFriendRequestsCount = createGetNewFriendRequestsCount(a1),
        UnfriendTargetUserId = createUnfriendTargetUserId(a1),
        GetFriendRequests = createGetFriendRequests(a1),
        AcceptFriendRequestFromUserId = createAcceptFriendRequestFromUserId(a1),
        DeclineFriendRequestFromUserId = createDeclineFriendRequestFromUserId(a1),
        DeclineAllFriendRequests = createDeclineAllFriendRequests(a1),
        ClearNewFriendRequests = createClearNewFriendRequests(a1),
        GetFriendsCountFromUserId = createGetFriendsCountFromUserId(a1),
        GetInactiveFriends = createGetInactiveFriends(a1),
        RequestFriendshipFromUserId = createRequestFriendshipFromUserId(a1),
        RequestFriendshipFromContactId = createRequestFriendshipFromContactId(a1),
        GetFollowingExists = createGetFollowingExists(a1),
        GetUserFollowers = createGetUserFollowers(a1),
        GetFriendRecommendationsFromUserId = createGetFriendRecommendationsFromUserId(a1),
        GetFriendshipStatus = createGetFriendshipStatus(a1),
        GetFriendshipStatuses = createGetFriendshipStatuses(a1),
        GetExtendedFriendshipStatus = createGetExtendedFriendshipStatus(a1),
        AcceptFriendRequestWithToken = createAcceptFriendRequestWithToken(a1),
        GetFollowersCount = createGetFollowersCount(a1),
        GetFollowingsCount = createGetFollowingsCount(a1),
        ValidateFriendRequestNickname = createValidateFriendRequestNickname(a1),
        RemoveTC = createRemoveTC(a1),
        SendTCRequest = createSendTCRequest(a1),
    }
end