-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Analytics.fireFriendsSortFeRtnMessageReceived
-- Decompile time: 1.81 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local u32 = SocialLuaAnalytics.Telemetry.createEmitter({
    telemetryImpl = (require(Parent.LoggingProtocol)).default,
    defaultTelemetryConfig = {
        links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
        throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000),
    },
    getSharedInfo = function() -- Line: 27
        return {}
    end,
})
local u44 = SocialLuaAnalytics.Telemetry.new({
    name = "FriendsSortFeRtnMessage",
    description = "User received an rtn message v2",
    lastUpdated = {2026, 6, 18},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            format = function(a1, a2) -- Line: 39; types: a1: table, a2: table
                return a1
            end,
        },
    },
})

return function(a1, a2) -- Line: 46; upvalues: u32 (val), u44 (val), Players (val); types: a1: string?, a2: table?
    if a1 ~= nil and a2 then
        pcall(function() -- Line: 51; upvalues: a2 (val), u32 (upval), u44 (upval), a1 (val), Players (upval)
            local v1 = {}

            for k, v in pairs(a2) do
                table.insert(v1, (tostring(v.userId)))
            end

            local emit = u32.emit
            local v2 = {sortType = "Carousel", messageId = a1}
            v2.userId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
            v2.friendIds = table.concat(v1, ",")

            emit(u44, v2)
        end)
    end
end