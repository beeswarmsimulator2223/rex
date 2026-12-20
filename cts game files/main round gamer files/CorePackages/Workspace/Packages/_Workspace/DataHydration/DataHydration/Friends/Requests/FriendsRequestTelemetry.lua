-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.FriendsRequestTelemetry
-- Decompile time: 3.75 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local FFlagPresenceRefetchTelemetryRequestId = require(Parent.SharedFlags.FFlagPresenceRefetchTelemetryRequestId)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LoggingProtocol = require(Parent.LoggingProtocol)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local u36 = SocialLuaAnalytics.Telemetry.createEmitter({
    telemetryImpl = LoggingProtocol.default,
    defaultTelemetryConfig = {
        links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
        throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000),
    },
    getSharedInfo = function() -- Line: 25
        return {}
    end,
})
local u48 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeFindFriendsResponse",
    description = "User making a request to /FindFriends",
    lastUpdated = {2026, 6, 18},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            format = function(a1, a2) -- Line: 37; types: a1: table, a2: table
                return a1
            end,
        },
    },
})
local u60 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeGetAllOnlineFriendsResponse",
    description = "User making a request to /GetAllOnlineFriends",
    lastUpdated = {2026, 6, 18},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            format = function(a1, a2) -- Line: 51; types: a1: table, a2: table
                return a1
            end,
        },
    },
})

local function safeEmit(a1, a2) -- Line: 78; upvalues: u36 (val); types: a2: table
    pcall(function() -- Line: 79; upvalues: u36 (upval), a1 (val), a2 (val)
        u36.emit(a1, a2)
    end)
end

return {
    generateRequestId = function(a1)
        -- Line: 58
        -- upvalues: FFlagPresenceRefetchTelemetryRequestId (val), HttpService (val)
        -- types: a1: boolean?
        if FFlagPresenceRefetchTelemetryRequestId and a1 then
            return string.format("friends-sort-refetch-%s", HttpService:GenerateGUID(false))
        end

        return string.format("friends-sort-%s", HttpService:GenerateGUID(false))
    end,
    getRequestOptions = function(a1) -- Line: 66; types: a1: string?
        if a1 == nil then
            return nil
        end

        return {headers = {["friends-sort"] = a1}}
    end,
    emitFindFriendsResponse = function(a1, a2) -- Line: 84; upvalues: u48 (val), u36 (val); types: a1: string, a2: table
        local u2 = u48
        local u3 = {sortType = "FriendScore", requestId = a1}
        u3.friendIds = table.concat(a2, ",")

        pcall(function() -- Line: 79; upvalues: u36 (upval), u2 (val), u3 (val)
            u36.emit(u2, u3)
        end)
    end,
    emitGetAllOnlineFriendsResponse = function(a1, a2) -- Line: 92; upvalues: u60 (val), u36 (val); types: a1: string, a2: table
        local u2 = u60
        local u3 = {sortType = "Carousel", requestId = a1}
        u3.friendIds = table.concat(a2, ",")

        pcall(function() -- Line: 79; upvalues: u36 (upval), u2 (val), u3 (val)
            u36.emit(u2, u3)
        end)
    end,
}