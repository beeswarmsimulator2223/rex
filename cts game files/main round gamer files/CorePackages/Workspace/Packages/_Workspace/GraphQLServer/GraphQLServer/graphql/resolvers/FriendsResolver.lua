-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.FriendsResolver
-- Decompile time: 4.45 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError

require(GraphQLServer.graphql.generatedTypes)
require(Parent.LuauPolyfill)

local FriendsConnector = require(GraphQLServer.graphql.connectors.FriendsConnector)
local getAllFriendsByUserId = FriendsConnector.getAllFriendsByUserId
local getOnlineFriendsByUserId = FriendsConnector.getOnlineFriendsByUserId

local function convertToStringWithDefault(a1) -- Line: 20
    if a1 then
        return (tostring(a1))
    end

    return ""
end

return {
    UserPresence = {
        id = function(a1) -- Line: 26
            return a1.id
        end,
        userPresenceType = function(a1) -- Line: 29
            return a1.userPresence.UserPresenceType
        end,
        gameId = function(a1) -- Line: 32
            local gameInstanceId = a1.userPresence.gameInstanceId

            if gameInstanceId then
                return (tostring(gameInstanceId))
            end

            return ""
        end,
        placeId = function(a1) -- Line: 35
            local placeId = a1.userPresence.placeId

            if placeId then
                return (tostring(placeId))
            end

            return ""
        end,
        rootPlaceId = function(a1) -- Line: 38
            local rootPlaceId = a1.userPresence.rootPlaceId

            if rootPlaceId then
                return (tostring(rootPlaceId))
            end

            return ""
        end,
        universeId = function(a1) -- Line: 41
            local universeId = a1.userPresence.universeId

            if universeId then
                return (tostring(universeId))
            end

            return ""
        end,
        lastLocation = function(a1) -- Line: 44
            return a1.userPresence.lastLocation
        end,
        lastOnline = function(a1) -- Line: 47
            return a1.userPresence.lastOnline
        end,
    },
    Friend = {
        targetUserId = function(a1, a2, a3, a4) -- Line: 52
            return a4.variableValues.userId
        end,
        displayName = function() -- Line: 55; upvalues: GraphQLError (val)
            return GraphQLError.new("The displayName field is being deprecated, please use UserProfile to retrieve names")
        end,
        presence = function(a1) -- Line: 60
            return a1
        end,
        hasVerifiedBadge = function(a1) -- Line: 63
            return false
        end,
        sortScore = function(a1) -- Line: 66
            return a1.sortScore or 0
        end,
    },
    AllFriendsPage = {
        targetUserId = function(a1, a2, a3, a4) -- Line: 71
            return a4.variableValues.userId
        end,
        curCursor = function(a1, a2, a3, a4) -- Line: 74
            return a4.variableValues.pageCursor or ""
        end,
        nextCursor = function(a1) -- Line: 77
            return a1.NextCursor or ""
        end,
        prevCursor = function(a1) -- Line: 80
            return a1.PreviousCursor or ""
        end,
        friends = function(a1) -- Line: 83
            return a1.PageItems or {}
        end,
    },
    Query = {
        allFriendsByUserId = function(a1, a2, a3) -- Line: 88; upvalues: getAllFriendsByUserId (val)
            return getAllFriendsByUserId(a2, a3.fetchImpl)
        end,
        onlineFriendsByUserId = function(a1, a2, a3) -- Line: 91; upvalues: getOnlineFriendsByUserId (val)
            return getOnlineFriendsByUserId(a2, a3.fetchImpl)
        end,
    },
}