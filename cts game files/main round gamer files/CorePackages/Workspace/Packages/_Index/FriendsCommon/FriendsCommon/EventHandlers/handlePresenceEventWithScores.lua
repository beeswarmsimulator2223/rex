-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.EventHandlers.handlePresenceEventWithScores
-- Decompile time: 4.67 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local queries = (require(Parent.ApolloLocalState)).queries
local ApolloFriends = require(Parent.ApolloFriends)
local ApolloPresence = require(Parent.ApolloPresence)

require(Parent.GraphQLServer)

local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LoggingProtocol = require(Parent.LoggingProtocol)

local function rtnPresenceToGraphQLPresence(a1) -- Line: 37; upvalues: ApolloPresence (val); types: a1: table
    local v1 = {
        __typename = "UserPresence",
        id = tostring(a1.userId),
        userPresenceType = ApolloPresence.Formatters.formatNumberToPresenceType(a1.userPresenceType),
        lastLocation = a1.lastLocation,
        lastOnline = a1.lastOnline or "",
        gameId = a1.gameId or "",
    }
    local v2 = a1.placeId and tostring(a1.placeId) or ""
    v1.placeId = v2
    v2 = a1.rootPlaceId and tostring(a1.rootPlaceId) or ""
    v1.rootPlaceId = v2
    v2 = a1.universeId and tostring(a1.universeId) or ""
    v1.universeId = v2

    return v1
end

local function toUserIdToFriendMap(a1) -- Line: 51
    local v1 = {}

    for i, j in a1 do
        v1[j.id] = (table.clone(j))
    end

    return v1
end

local function userIdFriendMapToList(a1) -- Line: 60
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, j)
    end

    return v1
end

local u40 = SocialLuaAnalytics.Telemetry.createEmitter({
    telemetryImpl = LoggingProtocol.default,
    defaultTelemetryConfig = {
        links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
        throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000),
    },
    getSharedInfo = function() -- Line: 82
        return {}
    end,
})
local u51 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeRtnMessage",
    description = "User received an rtn message v2",
    lastUpdated = {2026, 3, 18},
    backendsList = {
        {
            type = "EventIngest",
            format = function(a1, a2) -- Line: 94; types: a1: table, a2: table
                return a1
            end,
        },
    },
})

return function(a1)
    -- Line: 101
    -- upvalues: ApolloFriends (val), queries (val), toUserIdToFriendMap (val), rtnPresenceToGraphQLPresence (val)
    -- upvalues: u40 (val), u51 (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = {userId = a1.localUserId, sort = ApolloFriends.Enums.Sort.FriendshipScore}
    local v5 = a1.apolloClient:readQuery({query = queries.onlineFriendsByUserId, variables = v4})
    local v6 = if not v5 then
        {}
    else
        if not v5.onlineFriendsByUserId then {} else toUserIdToFriendMap(v5.onlineFriendsByUserId)
    local v7 = {}

    for k, v in pairs(a1.updatedPresences) do
        v1 = tostring(v.userId)
        v2 = a1.updatedSortScores[v1]

        table.insert(v7, v1)

        if v.userPresenceType == 0 then
            v6[v1] = nil
        elseif v6[v1] == nil then
            v6[v1] = {
                __typename = "Friend",
                id = tostring(v.userId),
                targetUserId = a1.localUserId,
                presence = rtnPresenceToGraphQLPresence(v),
                sortScore = v2,
            }
        else
            v3 = v6[v1]
            v3.presence = rtnPresenceToGraphQLPresence(v)
            v3.sortScore = v2
        end
    end

    local v8 = {}

    for i, j in v6 do
        table.insert(v8, j)
    end

    a1.apolloClient:writeQuery({
        query = queries.onlineFriendsByUserId,
        variables = v4,
        data = {onlineFriendsByUserId = v8},
    })

    if a1.rtnMessageId ~= nil then
        u40.emit(
            u51,
            {
                sortType = "Carousel",
                messageId = a1.rtnMessageId,
                userId = tonumber(a1.localUserId),
                friendIds = table.concat(v7, ","),
            }
        )
    end
end