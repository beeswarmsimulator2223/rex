-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Experiments.AuthEntryIxpGate
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local LoggingProtocol = require(Parent.LoggingProtocol)
local TelemetryConfigs = require(Parent.AuthAnalytics).TelemetryConfigs
local waitForBrowserTrackerIxp = require(script.Parent.waitForBrowserTrackerIxp)
local u29 = game:DefineFastInt("WaitForBtidIxpBeforeAuthEntryTimeoutMs", 3000)
local u35 = game:DefineFastInt("AuthEntryIxpUnheldWaitWindowMs", 10000)

return {
    wait = function(a1, a2) -- Line: 49; upvalues: Promise (val), waitForBrowserTrackerIxp (val), u29 (val)
        local u3 = os.clock()
        local u5 = a2 == nil
        local u6 = 0

        if a2 then
            local function recordConcurrentGate() -- Line: 57; upvalues: u5 (ref), u6 (ref), u3 (val)
                u5 = true
                u6 = (os.clock() - u3) * 1000
            end

            a2:andThen(recordConcurrentGate, recordConcurrentGate)
        end

        return (Promise.new(function(a1_2)
            -- Line: 64
            -- upvalues: u5 (ref), u6 (ref), u3 (val), waitForBrowserTrackerIxp (upval), a1 (val), u29 (upval)
            local function settle(a1) -- Line: 65; upvalues: a1_2 (val), u5 (upval), u6 (upval); types: a1: table
                a1_2({
                    ready = a1.ready,
                    outcome = a1.outcome,
                    initialStatus = a1.initialStatus,
                    elapsedMs = a1.elapsedMs,
                    heldMs = if not u5 then 0 else math.max(0, (math.floor(a1.elapsedMs - u6))),
                })
            end

            local success, err = pcall(waitForBrowserTrackerIxp, a1, u29 / 1000)

            if not success then
                settle({
                    ready = false,
                    outcome = "waitFailed",
                    initialStatus = "Unknown",
                    elapsedMs = math.floor(((os.clock()) - u3) * 1000),
                })
                return
            end

            err:andThen(
                settle,
                function() -- Line: 78; upvalues: settle (val), u3 (upval)
                    settle({
                        ready = false,
                        outcome = "waitFailed",
                        initialStatus = "Unknown",
                        elapsedMs = math.floor(((os.clock()) - u3) * 1000),
                    })
                end
            )
        end))
    end,
    logNavigation = function(a1, a2, a3)
        -- Line: 99
        -- upvalues: LoggingProtocol (val), TelemetryConfigs (val)
        -- types: a2: string, a3: table?
        pcall(function()
            -- Line: 102
            -- upvalues: LoggingProtocol (upval), TelemetryConfigs (upval), a2 (val), a1 (val), a3 (val)
            local default = LoggingProtocol.default
            default:logRobloxTelemetryCounter(
                TelemetryConfigs.AuthEntryIxpStatusConfig,
                1,
                {
                    surface = a2,
                    status = a1:GetBrowserTrackerLayerLoadingStatus().Name,
                    waited = tostring(a3 ~= nil),
                }
            )

            if a3 then
                default:logRobloxTelemetryStat(
                    TelemetryConfigs.AuthEntryIxpWaitStatConfig,
                    a3.heldMs,
                    {mode = "held", surface = a2, outcome = a3.outcome}
                )

                default:logRobloxTelemetryStat(
                    TelemetryConfigs.AuthEntryIxpWaitStatConfig,
                    a3.elapsedMs,
                    {mode = "heldElapsed", surface = a2, outcome = a3.outcome}
                )
            end
        end)
    end,
    measureUnheldWait = function(a1, a2)
        -- Line: 130
        -- upvalues: waitForBrowserTrackerIxp (val), u35 (val), LoggingProtocol (val), TelemetryConfigs (val)
        -- types: a2: string
        pcall(function()
            -- Line: 132
            -- upvalues: waitForBrowserTrackerIxp (upval), a1 (val), u35 (upval), LoggingProtocol (upval)
            -- upvalues: TelemetryConfigs (upval), a2 (val)
            (waitForBrowserTrackerIxp(a1, u35 / 1000)):andThen(function(a1)
                -- Line: 133
                -- upvalues: LoggingProtocol (upval), TelemetryConfigs (upval), a2 (upval)
                LoggingProtocol.default:logRobloxTelemetryStat(
                    TelemetryConfigs.AuthEntryIxpWaitStatConfig,
                    a1.elapsedMs,
                    {mode = "unheld", surface = a2, outcome = a1.outcome}
                )
            end)
        end)
    end,
}