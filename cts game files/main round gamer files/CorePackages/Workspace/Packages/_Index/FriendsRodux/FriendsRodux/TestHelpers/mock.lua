-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.TestHelpers.mock
-- Decompile time: 7.79 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local Rodux = require(Parent.Rodux)
local v1 = Rodux.makeActionCreator(
    "GET_FRIENDS_SUCCEEDED_ACTION",
    function(a1, a2, a3) -- Line: 8
        return {responseBody = {data = a2}, namedIds = {users = a1}, queryArgs = {userSort = a3}}
    end
)
local v2 = Rodux.makeActionCreator(
    "GET_FRIENDS_COUNT_SUCCEEDED_ACTION",
    function(a1, a2) -- Line: 20
        return {responseBody = {count = a2}, namedIds = {users = a1}}
    end
)
local v3 = Rodux.makeActionCreator(
    "GET_REQUEST_COUNT",
    function(a1) -- Line: 29
        return {responseBody = {count = a1}}
    end
)
local v4 = Rodux.makeActionCreator(
    "GET_NEW_FRIEND_REQUEST_COUNT",
    function(a1) -- Line: 38
        return {responseBody = {count = a1}}
    end
)
local v5 = Rodux.makeActionCreator(
    "GET_NEW_FRIEND_REQUEST_COUNT",
    function(a1) -- Line: 47
        return {responseBody = {status = a1}}
    end
)
local v6 = Rodux.makeActionCreator(
    "UNFRIEND_TARGET_USER_ID",
    function(a1) -- Line: 56
        return {
            namedIds = {users = a1.targetUserId},
            additionalData = {currentUserId = a1.currentUserId},
        }
    end
)
local v7 = Rodux.makeActionCreator(
    "ACCEPT_REQUEST_FROM_USER_ID",
    function(a1) -- Line: 66
        return {ids = a1.ids, additionalData = {currentUserId = a1.currentUserId}}
    end
)
local v8 = Rodux.makeActionCreator(
    "REQUEST_FRIENDSHIP_FROM_USER_ID",
    function(a1) -- Line: 75
        return {
            namedIds = {users = a1.users},
            additionalData = {currentUserId = a1.currentUserId},
        }
    end
)
local v9 = Rodux.makeActionCreator(
    "REQUEST_FRIENDSHIP_FROM_CONTACT_ID",
    function(a1) -- Line: 85
        return {
            namedIds = {contacts = a1.contacts},
            additionalData = {currentUserId = a1.currentUserId},
        }
    end
)
local v10 = Rodux.makeActionCreator(
    "DECLINE_REQUEST_FROM_USER_ID",
    function(a1) -- Line: 96
        return {ids = a1.ids}
    end
)
local v11 = Rodux.makeActionCreator(
    "GET_FRIEND_REQUESTS",
    function(a1) -- Line: 104
        return {
            responseBody = a1 and a1.data
                or {
                    nextPageCursor = "637699238608300000-46587081730_1_986dd841c63787446d580a8055b3fa73",
                    data = {
                        {
                            description = "me dan robux :) gracias",
                            created = "2021-01-19T02:01:21.997Z",
                            isBanned = false,
                            id = 123,
                            name = "TestUser_1",
                            displayName = "TestUser_1",
                            isUnseen = true,
                            friendRequest = {
                                sentAt = "2021-10-22T23:20:18.163Z",
                                senderId = 123,
                                contactName = "Name",
                                senderNickname = "nickname",
                            },
                        },
                        {
                            description = "me dan robux :) gracias",
                            created = "2021-01-19T02:01:21.997Z",
                            isBanned = false,
                            id = 456,
                            name = "TestUser_2",
                            displayName = "TestUser_2",
                            isUnseen = false,
                            friendRequest = {
                                sentAt = "2021-10-22T23:20:18.163Z",
                                senderId = 456,
                                sourceUniverseId = 2092410051,
                                originSourceType = "qrCode",
                            },
                            mutualFriendsList = {123, 345},
                        },
                    },
                },
            additionalData = {currentUserId = a1 and a1.currentUserId or nil},
        }
    end
)
local v12 = Rodux.makeActionCreator(
    "DECLINE_ALL_FRIEND_REQUESTS",
    function(a1) -- Line: 154
        return {ids = a1.ids}
    end
)
local v13 = Rodux.makeActionCreator(
    "GET_FRIEND_RECOMMENDATIONS_FROM_USER_ID",
    function(a1, a2) -- Line: 163
        return {
            responseBody = {
                data = a2
                    or {
                        {
                            rank = 2,
                            description = "string",
                            created = "2022-02-25T21:22:29.217Z",
                            isBanned = true,
                            externalAppDisplayName = "string",
                            id = 89,
                            name = "red",
                            displayName = "coolDisplayName",
                            mutualFriendsList = {"1", "2"},
                        },
                        {
                            rank = 4,
                            description = "string",
                            created = "2022-02-25T21:22:29.217Z",
                            isBanned = true,
                            externalAppDisplayName = "string",
                            id = 19,
                            name = "reputation",
                            contextType = "MutualFriends",
                            displayName = "anotherCoolName",
                            mutualFriendsList = {},
                        },
                        {
                            rank = 3,
                            description = "string",
                            created = "2022-02-25T21:22:29.217Z",
                            isBanned = true,
                            externalAppDisplayName = "string",
                            id = 25,
                            name = "reputation",
                            contextType = "MutualFriends",
                            displayName = "anotherCoolName",
                            mutualFriendsList = {},
                            friendRequest = {sentAt = "2021-10-22T23:20:18.163Z", senderId = 123},
                        },
                        {
                            rank = 1,
                            description = "string",
                            created = "2022-02-25T21:22:29.217Z",
                            isBanned = true,
                            externalAppDisplayName = "string",
                            id = 0,
                            contactId = "contactId",
                            name = "reputation",
                            contextType = "Contacts",
                            displayName = "Contact Name",
                            mutualFriendsList = {},
                            thumbnailEntities = {avatarImageUrl = "avatarImageUrl", headshotImageUrl = "headshotImageUrl"},
                        },
                    },
            },
            namedIds = {users = a1 or 678},
        }
    end
)
local v14 = Rodux.makeActionCreator(
    "GET_FRIENDSHIP_STATUS",
    function(a1) -- Line: 238
        return {responseBody = {data = {{id = 123, status = "NotFriends"}, {id = 355, status = "Friends"}}}}
    end
)
local v15 = Rodux.makeActionCreator(
    "GET_FRIENDSHIP_STATUSES",
    function(a1) -- Line: 256
        return {responseBody = {data = {{id = 123, status = "NotFriends"}, {id = 355, status = "Friends"}}}}
    end
)
local v16 = Rodux.makeActionCreator(
    "GET_EXTENDED_FRIENDSHIP_STATUS",
    function(a1, a2) -- Line: 276
        return {responseBody = a2, ids = {a1}}
    end
)
local v17 = Rodux.makeActionCreator(
    "BLOCK_USER_BY_ID",
    function(a1, a2) -- Line: 285
        return {
            responseBody = a2,
            namedIds = {users = a1.userId},
            additionalData = {currentUserId = a1.currentUserId},
        }
    end
)

return {
    mockGetFriendsFromUserId = "GET_FRIENDS_SUCCEEDED_ACTION",
    mockGetFriendsFromUserIdAction = v1,
    mockGetFriendsCountFromUserId = "GET_FRIENDS_COUNT_SUCCEEDED_ACTION",
    mockGetFriendsCountFromUserIdAction = v2,
    mockRequestCount = "GET_REQUEST_COUNT",
    mockRequestCountAction = v3,
    mockGetNewRequestsCount = "GET_NEW_FRIEND_REQUEST_COUNT",
    mockNewFriendRequestsCountAction = v4,
    mockClearNewFriendRequests = "CLEAR_NEW_FRIEND_REQUEST_COUNT",
    mockClearNewFriendRequestsAction = v5,
    mockUnfriendTargetUserId = "UNFRIEND_TARGET_USER_ID",
    mockUnfriendTargetUserIdAction = v6,
    mockAcceptFriendRequestFromUserId = "ACCEPT_REQUEST_FROM_USER_ID",
    mockAcceptFriendRequestFromUserIdAction = v7,
    mockRequestFriendshipFromUserId = "REQUEST_FRIENDSHIP_FROM_USER_ID",
    mockRequestFriendshipFromUserIdAction = v8,
    mockRequestFriendshipFromContactId = "REQUEST_FRIENDSHIP_FROM_CONTACT_ID",
    mockRequestFriendshipFromContactIdAction = v9,
    mockDeclineFriendRequestFromUserId = "DECLINE_REQUEST_FROM_USER_ID",
    mockDeclineFriendRequestFromUserIdAction = v10,
    mockGetFriendRequests = "GET_FRIEND_REQUESTS",
    mockGetFriendRequestsAction = v11,
    mockDeclineAllFriendRequests = "DECLINE_ALL_FRIEND_REQUESTS",
    mockDeclineAllFriendRequestsAction = v12,
    mockGetFriendRecommendationsFromUserId = "GET_FRIEND_RECOMMENDATIONS_FROM_USER_ID",
    mockGetFriendRecommendationsFromUserIdAction = v13,
    mockGetFriendshipStatus = "GET_FRIENDSHIP_STATUS",
    mockGetFriendshipStatusAction = v14,
    mockGetFriendshipStatuses = "GET_FRIENDSHIP_STATUSES",
    mockGetFriendshipStatusesAction = v15,
    mockGetUserExtendedFriendshipStatus = "GET_EXTENDED_FRIENDSHIP_STATUS",
    mockGetUserExtendedFriendshipStatusAction = v16,
    mockGetFollowingExists = "GET_FOLLOWING_EXISTS",
    mockGetFollowingExistsAction = Rodux.makeActionCreator(
        "GET_FOLLOWING_EXISTS",
        function(a1, a2) -- Line: 294
            return {
                responseBody = {
                    followings = {
                        {userId = 123, isFollowing = true, isFollowed = true},
                        {userId = 355, isFollowing = false, isFollowed = true},
                    },
                },
            }
        end
    ),
    mockBlockUserById = "BLOCK_USER_BY_ID",
    mockBlockUserByIdAction = v17,
    friendsNetworkingMock = {
        GetFriendshipStatus = {Succeeded = {name = "GET_FRIENDSHIP_STATUS"}},
        GetFriendshipStatuses = {Succeeded = {name = "GET_FRIENDSHIP_STATUSES"}},
        GetFriendsFromUserId = {Succeeded = {name = "GET_FRIENDS_SUCCEEDED_ACTION"}},
        GetFriendsCountFromUserId = {Succeeded = {name = "GET_FRIENDS_COUNT_SUCCEEDED_ACTION"}},
        UnfriendTargetUserId = {Succeeded = {name = "UNFRIEND_TARGET_USER_ID"}},
        GetFriendRequestsCount = {Succeeded = {name = "GET_REQUEST_COUNT"}},
        GetNewFriendRequestsCount = {Succeeded = {name = "GET_NEW_FRIEND_REQUEST_COUNT"}},
        ClearNewFriendRequests = {Succeeded = {name = "CLEAR_NEW_FRIEND_REQUEST_COUNT"}},
        AcceptFriendRequestFromUserId = {Succeeded = {name = "ACCEPT_REQUEST_FROM_USER_ID"}},
        DeclineFriendRequestFromUserId = {Succeeded = {name = "DECLINE_REQUEST_FROM_USER_ID"}},
        GetFriendRequests = {Succeeded = {name = "GET_FRIEND_REQUESTS"}},
        DeclineAllFriendRequests = {Succeeded = {name = "DECLINE_ALL_FRIEND_REQUESTS"}},
        GetFriendRecommendationsFromUserId = {Succeeded = {name = "GET_FRIEND_RECOMMENDATIONS_FROM_USER_ID"}},
        RequestFriendshipFromUserId = {Succeeded = {name = "REQUEST_FRIENDSHIP_FROM_USER_ID"}},
        RequestFriendshipFromContactId = {Succeeded = {name = "REQUEST_FRIENDSHIP_FROM_CONTACT_ID"}},
        GetExtendedFriendshipStatus = {Succeeded = {name = "GET_EXTENDED_FRIENDSHIP_STATUS"}},
        GetFollowingExists = {Succeeded = {name = "GET_FOLLOWING_EXISTS"}},
    },
    networkingBlockingMock = {BlockUserById = {Succeeded = {name = "BLOCK_USER_BY_ID"}}},
    userBlockingNetworkingMock = {BlockUserById = {Succeeded = {name = "BLOCK_USER_BY_ID"}}},
}