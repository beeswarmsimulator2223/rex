-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendAXStat
-- Decompile time: 6.52 ms

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Dash = require(Parent.Dash)
local default = (require(Parent.LoggingProtocol)).default
local AnalyticsService = require(script.Parent.AnalyticsService)
local isSpatial = (require(Parent.AppCommonLib)).isSpatial

local function getAXStatMetadata(a1)
    -- Line: 16
    -- upvalues: UserInputService (val), isSpatial (val), RunService (val), HttpService (val), Dash (val)
    -- types: a1: table?
    local Platform = UserInputService:GetPlatform()

    if isSpatial() then
        Platform = "VR"
    end

    local v1 = {
        AppVersion = RunService:GetRobloxVersion(),
        UserAgent = HttpService:GetUserAgent(),
        CoreScriptVersion = RunService:GetCoreScriptVersion(),
        Platform = Platform,
    }

    if a1 and next(a1) ~= nil then
        v1 = Dash.assign(
            {},
            v1,
            a1
        )
    end

    return v1
end

return function(a1)
    -- Line: 46
    -- upvalues: getAXStatMetadata (val), default (val), AnalyticsService (val)
    -- types: a1: table
    if not a1.excludeStat then
        default:logRobloxTelemetryStat(
            {
                description = "Stat to track Avatar Experience latency.",
                links = "",
                eventName = a1.statName,
                backends = {"RobloxTelemetryStat"},
                lastUpdated = {2024, 11, 19},
            },
            a1.deltaMs,
            (getAXStatMetadata(a1.metaData))
        )
    end

    if not a1.excludeTelemetry then
        local v1 = {deltaMs = a1.deltaMs, metricName = a1.statName}

        if a1.metaData then
            v1.coldStart = a1.metaData.ColdStart
            v1.category = a1.metaData.Category
            v1.subcategory = a1.metaData.Subcategory
            v1.page = a1.metaData.Page
            v1.opaquePage = a1.metaData.OpaquePage
        end

        local v2 = getAXStatMetadata()
        v1.appVersion = v2.AppVersion
        v1.userAgent = v2.UserAgent
        v1.coreScriptVersion = v2.CoreScriptVersion
        v1.platform = v2.Platform

        AnalyticsService.EventStream:sendEventDeferred(a1.statName, if not a1.customEventStreamSchemaName then "marketplacePerformanceMetric" else a1.customEventStreamSchemaName, v1)
    end
end