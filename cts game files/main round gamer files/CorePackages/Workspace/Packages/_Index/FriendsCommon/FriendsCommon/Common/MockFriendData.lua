-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Common.MockFriendData
-- Decompile time: 1.53 ms

return {
    localUserId = "1",
    offlineFriend = {__typename = "Friend", id = "2", hasVerifiedBadge = false, targetUserId = "1"},
    onlineFriend = {
        __typename = "Friend",
        id = "5",
        targetUserId = "1",
        sortScore = 20.4,
        presence = {
            __typename = "UserPresence",
            id = "5",
            userPresenceType = "Online",
            lastLocation = "Website",
            lastOnline = "time3",
            gameId = "",
            placeId = "",
            rootPlaceId = "",
            universeId = "",
        },
    },
    inGameFriend = {
        __typename = "Friend",
        id = "3",
        targetUserId = "1",
        sortScore = 30.3,
        presence = {
            __typename = "UserPresence",
            id = "3",
            userPresenceType = "InGame",
            lastLocation = "location",
            lastOnline = "time",
            gameId = "game-id",
            placeId = "123",
            rootPlaceId = "456",
            universeId = "789",
        },
    },
    inStudioFriend = {
        __typename = "Friend",
        id = "4",
        targetUserId = "1",
        sortScore = 10.5,
        presence = {
            __typename = "UserPresence",
            id = "4",
            userPresenceType = "InStudio",
            lastLocation = "Studio",
            lastOnline = "time2",
            gameId = "",
            placeId = "",
            rootPlaceId = "",
            universeId = "",
        },
    },
    inGameFriendNoUniverseId = {
        __typename = "Friend",
        id = "6",
        targetUserId = "1",
        sortScore = 20.3,
        presence = {
            __typename = "UserPresence",
            id = "6",
            userPresenceType = "InGame",
            lastLocation = "",
            lastOnline = "time4",
            gameId = "",
            placeId = "",
            rootPlaceId = "",
            universeId = "",
        },
    },
    inGameFriendLowerSortScore = {
        __typename = "Friend",
        id = "7",
        targetUserId = "1",
        sortScore = 30.1,
        presence = {
            __typename = "UserPresence",
            id = "3",
            userPresenceType = "InGame",
            lastLocation = "location",
            lastOnline = "time",
            gameId = "game-id",
            placeId = "123",
            rootPlaceId = "456",
            universeId = "789",
        },
    },
    convertGraphQlOnlineFriendsToPresenceApiFormat = function(a1) -- Line: 100
        local id, presence
        local v1 = {}
        local v2 = {}

        for i, j in a1 do
            id = j.id
            presence = j.presence

            table.insert(
                v1,
                {
                    userId = id,
                    userPresenceType = presence.userPresenceType,
                    lastLocation = presence.lastLocation,
                    lastOnline = presence.lastOnline,
                    gameId = presence.gameId,
                    placeId = presence.placeId,
                    rootPlaceId = presence.rootPlaceId,
                    universeId = presence.universeId,
                }
            )

            v2[id] = j.sortScore
        end

        return v1, v2
    end,
    convertGraphQlOnlineFriendsToExectedSignalFormat = function(a1) -- Line: 123
        local id, presence
        local v1 = {}

        for i, j in a1 do
            id = j.id
            presence = j.presence

            table.insert(
                v1,
                {
                    id = id,
                    sortScore = j.sortScore,
                    presence = {
                        id = id,
                        userPresenceType = presence.userPresenceType,
                        lastLocation = presence.lastLocation,
                        lastOnline = presence.lastOnline,
                        gameId = presence.gameId,
                        placeId = presence.placeId,
                        rootPlaceId = presence.rootPlaceId,
                        universeId = presence.universeId,
                    },
                }
            )
        end

        return v1
    end,
}