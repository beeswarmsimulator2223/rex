-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.DefaultTelemetryEvents
-- Decompile time: 3.36 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Cryo = require(Parent.Cryo)
local u12 = {
    Enum.TelemetryStandardizedField.AddSessionInfo,
    Enum.TelemetryStandardizedField.AddOsInfo,
}

local function defaultFormatCounter(a1, a2) -- Line: 23
    return {
        placement = a2.placement,
        entryPoint = a2.entryPoint,
        hasActiveParty = a2.currentSquadId ~= nil,
    }
end

local function namedCounterConfigurationAndFormat(a1, a2)
    -- Line: 30
    -- upvalues: SocialLuaAnalytics (val), Cryo (val)
    -- types: a1: string, a2: function
    return {
        type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.RobloxTelemetryCounter,
        overrideName = function() -- Line: 36; upvalues: a1 (val)
            return a1
        end,
        format = function(a1, a2_2) -- Line: 39; upvalues: Cryo (upval), a2 (val); types: a1: userdata, a2_2: userdata
            return Cryo.Dictionary.join(
                {
                    placement = a2_2.placement,
                    entryPoint = a2_2.entryPoint,
                    hasActiveParty = a2_2.currentSquadId ~= nil,
                },
                a2(a1, a2_2)
            )
        end,
    }
end

local function defaultFormatStat(a1, a2) -- Line: 55
    return {
        placement = a2.placement,
        entryPoint = a2.entryPoint,
        hasActiveParty = a2.currentSquadId ~= nil,
    }
end

local function defaultEventIngestFormat(a1, a2) -- Line: 78
    return a2
end

local function eventIngestWithFormatFunction(a1)
    -- Line: 81
    -- upvalues: SocialLuaAnalytics (val), u12 (val), Cryo (val)
    -- types: a1: function
    return {
        type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
        standardizedFields = u12,
        format = function(a1_2, a2) -- Line: 87; upvalues: Cryo (upval), a1 (val); types: a1_2: userdata, a2: userdata
            return Cryo.Dictionary.join(a2, a1(a1_2, a2))
        end,
    }
end

local v1 = eventIngestWithFormatFunction(function(a1, a2) -- Line: 98
    return {}
end)

return {
    namedCounterConfigurationAndFormat = namedCounterConfigurationAndFormat,
    namedCounterConfigurationNoEmittedInfo = function(a1) -- Line: 45; upvalues: namedCounterConfigurationAndFormat (val); types: a1: string
        return (namedCounterConfigurationAndFormat(
            a1,
            function(a1, a2) -- Line: 48
                return {}
            end
        ))
    end,
    namedStatConfigurationAndFormat = function(a1, a2) -- Line: 62; upvalues: SocialLuaAnalytics (val), Cryo (val); types: a1: string, a2: function
        return {
            type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.RobloxTelemetryStat,
            overrideName = function() -- Line: 68; upvalues: a1 (val)
                return a1
            end,
            format = function(a1, a2_2) -- Line: 71; upvalues: Cryo (upval), a2 (val); types: a1: userdata, a2_2: userdata
                return Cryo.Dictionary.join(
                    {
                        placement = a2_2.placement,
                        entryPoint = a2_2.entryPoint,
                        hasActiveParty = a2_2.currentSquadId ~= nil,
                    },
                    a2(a1, a2_2)
                )
            end,
        }
    end,
    eventIngestWithFormatFunction = eventIngestWithFormatFunction,
    EVENT_INGEST_NO_EMITTED_INFO = v1,
    STANDARDIZED_FIELDS = u12,
}