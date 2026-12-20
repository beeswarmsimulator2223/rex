-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendAXCounterV2
-- Decompile time: 9.79 ms

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local default = require(Parent.LoggingProtocol).default
local Dash = require(Parent.Dash)
local isSpatial = require(Parent.AppCommonLib).isSpatial
local FFlagAXUnifiedEventCounters = (require(Parent.AvatarExperienceFlags)).FFlagAXUnifiedEventCounters

local function getAXCounterV2Metadata(a1)
    -- Line: 18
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

return function(a1, a2, a3)
    -- Line: 38
    -- upvalues: default (val), getAXCounterV2Metadata (val), FFlagAXUnifiedEventCounters (val)
    -- types: a1: string, a2: table?, a3: number?
    default:logRobloxTelemetryCounter(
        {
            description = "Counter to track various Avatar Experience events.",
            links = "",
            eventName = "AvatarExperience_" .. a1,
            backends = {default.TelemetryBackends.Counter},
            lastUpdated = {2025, 10, 30},
        },
        FFlagAXUnifiedEventCounters and a3 or 1,
        (getAXCounterV2Metadata(a2))
    )
end