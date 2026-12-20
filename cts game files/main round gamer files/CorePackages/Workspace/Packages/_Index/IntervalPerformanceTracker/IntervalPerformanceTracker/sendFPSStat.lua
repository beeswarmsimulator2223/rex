-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IntervalPerformanceTracker.IntervalPerformanceTracker.sendFPSStat
-- Decompile time: 1.61 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local u32 = require(Parent.Analytics).Analytics.new(RbxAnalyticsService)
local Dash = require(Parent.Dash)
local default = (require(Parent.LoggingProtocol)).default
local isSpatial = (require(Parent.AppCommonLib)).isSpatial

local function getDefaultMetadata(a1)
    -- Line: 17
    -- upvalues: UserInputService (val), isSpatial (val), RunService (val), HttpService (val), Dash (val)
    -- types: a1: table
    local Platform = UserInputService:GetPlatform()

    if isSpatial() then
        Platform = "VR"
    end

    return (Dash.assign(
        {
            appVersion = RunService:GetRobloxVersion(),
            userAgent = HttpService:GetUserAgent(),
            coreScriptVersion = RunService:GetCoreScriptVersion(),
            platform = Platform,
        },
        a1
    ))
end

return function(a1) -- Line: 42; upvalues: getDefaultMetadata (val), default (val), u32 (val); types: a1: table
    local v1 = a1.excludeEventStream ~= false
    local v2 = getDefaultMetadata(a1.metaData)

    if not a1.excludeStat then
        default:logRobloxTelemetryStat(
            {
                description = "Stat to track FPS metrics.",
                links = "",
                eventName = a1.statName,
                backends = {"RobloxTelemetryStat"},
                lastUpdated = {2025, 4, 28},
            },
            a1.interval,
            v2
        )
    end

    if not v1 and a1.eventStreamName then
        u32.EventStream:sendEventDeferred(a1.eventStreamName, "robloxFPSMetrics", v2)
    end
end