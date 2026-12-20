-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialStopwatch.SocialStopwatch.initializeStopwatch
-- Decompile time: 5.70 ms

local SocialStopwatch = script:FindFirstAncestor("SocialStopwatch")
local Parent = SocialStopwatch.Parent
local HttpService = game:GetService("HttpService")
local Timers = require(Parent.SocialLuaAnalytics).Analytics.Timing.Timers

require(SocialStopwatch.Events)

local EventModes = require(SocialStopwatch.EventModes)
local EventRegister = require(SocialStopwatch.EventRegister)
local LoggingProtocol = require(Parent.LoggingProtocol)
local StopwatchTelemetryConfig = require(SocialStopwatch.StopwatchTelemetryConfig)

require(script.Parent.Types)

return function()
    -- Line: 21
    -- upvalues: Timers (val), LoggingProtocol (val), EventRegister (val), StopwatchTelemetryConfig (val)
    -- upvalues: EventModes (val), HttpService (val)
    local u0 = {}
    local u2 = Timers()
    local default = LoggingProtocol.default

    local function v1(a1) -- Line: 26; upvalues: EventRegister (upval)
        local v1 = EventRegister[a1]

        if not v1 then
            error("Event not registered: " .. a1)
        end

        return v1
    end

    local function v2(a1)
        -- Line: 34
        -- upvalues: EventRegister (upval), u0 (ref), default (val), StopwatchTelemetryConfig (upval)
        -- upvalues: EventModes (upval), u2 (val)
        -- types: a1: string
        return function(a1_2)
            -- Line: 35
            -- upvalues: EventRegister (upval), u0 (upval), default (upval), StopwatchTelemetryConfig (upval), a1 (val)
            -- upvalues: EventModes (upval), u2 (upval)
            local v1 = EventRegister[a1_2]

            if not v1 then
                error("Event not registered: " .. a1_2)
            end

            local v2 = u0[a1_2]

            if not v2 then
                default:logRobloxTelemetryEvent(
                    StopwatchTelemetryConfig,
                    {Enum.TelemetryStandardizedField.AddOsInfo},
                    {count = 1, eventName = ("FailedOn%*%*"):format(a1, a1_2)}
                )

                if v1.mode == EventModes.Strict then
                    error((("Cannot %* an event that has not been started: %*"):format(a1, a1_2)))
                end
            end

            if v2 and u2.getStartTimestamp(v2) then
                return {
                    startTime = u2.getStartTimestamp(v2),
                    id = v2,
                    timeElapsed = u2.getTime(v2),
                }
            end

            return nil
        end
    end

    local u7 = "Get"
    local u9 = "Stop"

    local function u10(a1)
        -- Line: 35
        -- upvalues: EventRegister (upval), u0 (ref), default (val), StopwatchTelemetryConfig (upval), u9 (val)
        -- upvalues: EventModes (upval), u2 (val)
        local v1 = EventRegister[a1]

        if not v1 then
            error("Event not registered: " .. a1)
        end

        local v2 = u0[a1]

        if not v2 then
            default:logRobloxTelemetryEvent(
                StopwatchTelemetryConfig,
                {Enum.TelemetryStandardizedField.AddOsInfo},
                {count = 1, eventName = ("FailedOn%*%*"):format(u9, a1)}
            )

            if v1.mode == EventModes.Strict then
                error((("Cannot %* an event that has not been started: %*"):format(u9, a1)))
            end
        end

        if v2 and u2.getStartTimestamp(v2) then
            return {
                startTime = u2.getStartTimestamp(v2),
                id = v2,
                timeElapsed = u2.getTime(v2),
            }
        end

        return nil
    end

    return {
        start = function(a1, a2)
            -- Line: 65
            -- upvalues: EventRegister (upval), u2 (val), HttpService (upval), u0 (ref), default (val)
            -- upvalues: StopwatchTelemetryConfig (upval), EventModes (upval)
            -- types: a2: userdata?
            local v1 = EventRegister[a1]

            if not v1 then
                error("Event not registered: " .. a1)
            end

            local v2 = u2.start(HttpService:GenerateGUID(false), a2)

            if u0[a1] then
                default:logRobloxTelemetryEvent(
                    StopwatchTelemetryConfig,
                    {Enum.TelemetryStandardizedField.AddOsInfo},
                    {count = 1, eventName = ("FailedOnStart%*"):format(a1)}
                )

                if v1.mode == EventModes.Strict then
                    error("Cannot start event twice: " .. a1)
                end
            end

            u0[a1] = v2

            return {startTime = u2.getStartTimestamp(v2), id = v2}
        end,
        get = function(a1)
            -- Line: 35
            -- upvalues: EventRegister (upval), u0 (ref), default (val), StopwatchTelemetryConfig (upval), u7 (val)
            -- upvalues: EventModes (upval), u2 (val)
            local v1 = EventRegister[a1]

            if not v1 then
                error("Event not registered: " .. a1)
            end

            local v2 = u0[a1]

            if not v2 then
                default:logRobloxTelemetryEvent(
                    StopwatchTelemetryConfig,
                    {Enum.TelemetryStandardizedField.AddOsInfo},
                    {count = 1, eventName = ("FailedOn%*%*"):format(u7, a1)}
                )

                if v1.mode == EventModes.Strict then
                    error((("Cannot %* an event that has not been started: %*"):format(u7, a1)))
                end
            end

            if v2 and u2.getStartTimestamp(v2) then
                return {
                    startTime = u2.getStartTimestamp(v2),
                    id = v2,
                    timeElapsed = u2.getTime(v2),
                }
            end

            return nil
        end,
        stop = function(a1) -- Line: 90; upvalues: u10 (val), u0 (ref)
            local v1 = u10(a1)
            u0[a1] = nil

            return v1
        end,
        _unsafeClearEventLog = function() -- Line: 95; upvalues: u0 (ref)
            u0 = {}
        end,
    }
end