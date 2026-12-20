-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.FriendsConnector
-- Decompile time: 13.21 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local Parent = GraphQLServer.Parent
local UrlBuilder = require(GraphQLServer.Parent.UrlBuilder).UrlBuilder
local UrlBase = require(GraphQLServer.Parent.UrlBuilder).UrlBase

require(GraphQLServer.Parent.LuauPolyfill)

local Promise = require(GraphQLServer.Parent.Promise)
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError

require(GraphQLServer.graphql.generatedTypes)

local Fetch = require(GraphQLServer.Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local reportPromiseLoadingTimeWrapper = SocialLuaAnalytics.Analytics.Timing.reportPromiseLoadingTimeWrapper
local createDiagMetricString = SocialLuaAnalytics.Analytics.Formatters.createDiagMetricString
local Diag = SocialLuaAnalytics.Analytics.DefaultAnalyticsService.Diag
local getPlatformSuffix = SocialLuaAnalytics.Analytics.FireEvent.getPlatformSuffix
local PlatformSpecificity = SocialLuaAnalytics.Analytics.Enums.PlatformSpecificity
local HttpService = game:GetService("HttpService")
local LoggingProtocol = require(Parent.LoggingProtocol)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local u75 = UrlBuilder.new({
    path = "users/{userId}/friends/find",
    base = UrlBase.FRIENDS,
    query = {
        {name = "limit", value = "{limit}", optional = false},
        {name = "userSort", value = "{userSort}", optional = true},
        {name = "cursor", value = "{cursor}", optional = true},
    },
})
local u81 = UrlBuilder.new({
    path = "users/{userId}/friends/online",
    base = UrlBase.FRIENDS,
    query = {{name = "userSort", value = "{userSort}", optional = true}},
})

local function v1() -- Line: 98; upvalues: HttpService (val)
    return string.format("friends-sort-%s", HttpService:GenerateGUID(false))
end

local u95 = SocialLuaAnalytics.Telemetry.createEmitter({
    telemetryImpl = LoggingProtocol.default,
    defaultTelemetryConfig = {
        links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
        throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000),
    },
    getSharedInfo = function() -- Line: 108
        return {}
    end,
})
local u107 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeFindFriendsResponse",
    description = "User making a request to /FindFriends",
    lastUpdated = {2026, 3, 18},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            format = function(a1, a2) -- Line: 120; types: a1: table, a2: table
                return a1
            end,
        },
    },
})
local u119 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeGetAllOnlineFriendsResponse",
    description = "User making a request to /GetAllOnlineFriends",
    lastUpdated = {2026, 3, 18},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            format = function(a1, a2) -- Line: 134; types: a1: table, a2: table
                return a1
            end,
        },
    },
})

local function v2(a1, a2, a3, a4) -- Line: 141; upvalues: u95 (val)
    u95.emit(
        a3,
        {requestId = a1, friendIds = table.concat(a2, ","), sortType = a4}
    )
end

local function fireLoadingEvent(a1, a2, a3)
    -- Line: 261
    -- upvalues: createDiagMetricString (val), getPlatformSuffix (val), PlatformSpecificity (val), Diag (val)
    Diag:reportStats((createDiagMetricString(a1, a2)) .. (getPlatformSuffix(PlatformSpecificity.BucketsOnly)), a3)
end

local v3 = {}
local v4 = {fireEvent = fireLoadingEvent}
v3.getAllFriendsByUserId = reportPromiseLoadingTimeWrapper(
    function(a1, a2)
        -- Line: 150
        -- upvalues: fetch (val), Promise (val), u75 (val), HttpService (val), Response (val), GraphQLError (val)
        -- upvalues: u107 (val), u95 (val)
        -- types: a1: table
        local u3 = if not a2 then fetch else a2
        return Promise.new(function(a1_2, a2)
            -- Line: 153
            -- upvalues: u75 (upval), a1 (val), HttpService (upval), u3 (val), Response (upval), GraphQLError (upval)
            -- upvalues: u107 (upval), u95 (upval)
            local v1 = u75({
                userId = a1.userId,
                limit = a1.pageLimit or 50,
                cursor = a1.pageCursor,
                userSort = a1.sort,
            })
            local v2 = string.format("friends-sort-%s", HttpService:GenerateGUID(false))
            local v3 = (u3(
                v1,
                {method = "GET", headers = {["friends-sort"] = v2}}
            )):catch(function(a1) -- Line: 163; upvalues: Response (upval)
                local v1 = Response.error()
                v1.statusText = a1.message

                return v1
            end):expect()

            if not v3.ok then
                a2(
                    GraphQLError.new(
                        v3.statusText,
                        nil,
                        nil,
                        nil,
                        nil,
                        {extensions = {status = v3.status, statusText = v3.statusText}}
                    )
                )
                return
            end

            local v4 = v3:json():catch(function() -- Line: 182
                return nil
            end):expect()

            if not v4 then
                a2(GraphQLError.new("Failed to decode HTTP response as JSON for friends API"))
                return
            end

            a1_2(v4)

            if v2 == nil then
                return
            end

            local v5 = {}

            for k, v in pairs(v4.PageItems) do
                table.insert(v5, v.id)
            end

            local v6 = u107
            local v7 = {sortType = "FriendScore", requestId = v2, friendIds = table.concat(v5, ",")}

            u95.emit(v6, v7)
        end)
    end,
    function(a1) -- Line: 269
        local v1 = {fetch = "friends_find"}
        local pageCursor = a1.pageCursor and a1.pageCursor ~= ""
        v1.nextPage = pageCursor

        return v1
    end,
    v4
)
v4 = {fireEvent = fireLoadingEvent}
v3.getOnlineFriendsByUserId = reportPromiseLoadingTimeWrapper(
    function(a1, a2)
        -- Line: 206
        -- upvalues: fetch (val), Promise (val), u81 (val), HttpService (val), Response (val), GraphQLError (val)
        -- upvalues: u119 (val), u95 (val)
        -- types: a1: table
        local u3 = if not a2 then fetch else a2
        return Promise.new(function(a1_2, a2)
            -- Line: 209
            -- upvalues: u81 (upval), a1 (val), HttpService (upval), u3 (val), Response (upval), GraphQLError (upval)
            -- upvalues: u119 (upval), u95 (upval)
            local v1 = u81({userId = a1.userId, userSort = a1.sort})
            local v2 = string.format("friends-sort-%s", HttpService:GenerateGUID(false))
            local v3 = (u3(
                v1,
                {method = "GET", headers = {["friends-sort"] = v2}}
            )):catch(function(a1) -- Line: 217; upvalues: Response (upval)
                local v1 = Response.error()
                v1.statusText = a1.message

                return v1
            end):expect()

            if not v3.ok then
                a2(
                    GraphQLError.new(
                        v3.statusText,
                        nil,
                        nil,
                        nil,
                        nil,
                        {extensions = {status = v3.status, statusText = v3.statusText}}
                    )
                )
                return
            end

            local v4 = v3:json():catch(function() -- Line: 236
                return nil
            end):expect()

            if not v4 then
                a2(GraphQLError.new("Failed to decode HTTP response as JSON for friends API"))
                return
            end

            local data = v4.data or {}
            a1_2(data)

            if v2 == nil then
                return
            end

            local v5 = {}

            for i, j in data do
                table.insert(v5, j.id)
            end

            local v6 = u119
            local v7 = {sortType = "Carousel", requestId = v2, friendIds = table.concat(v5, ",")}

            u95.emit(v6, v7)
        end)
    end,
    function(a1) -- Line: 277
        return {fetch = "friends_online"}
    end,
    v4
)

return v3