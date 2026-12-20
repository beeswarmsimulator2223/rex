-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.PregameSwitchHoldTelemetry
-- Decompile time: 1.51 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("PregameSwitchHoldTelemetryThrottleHundredthsPercent", 10000)
local u11 = {
    eventName = "pregame_switch_hold_started",
    description = "Counter for the pre-game loading screen starting to hold a deferred join's swap into the game",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
}
u11.lastUpdated = {2026, 12, 7}
local u18 = {
    eventName = "pregame_switch_hold_ended",
    description = "Counter for holds ending, by endReason (released, or screen_hidden while still blocked). Started minus ended counts holds the app closed during.",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
}
u18.lastUpdated = {2026, 12, 7}
local u25 = {
    eventName = "pregame_switch_hold_duration_ms",
    description = "Duration in ms that the pre-game loading screen held a deferred join's swap, by endReason",
    backends = {"RobloxTelemetryStat"},
    throttlingPercentage = v1,
}
u25.lastUpdated = {2026, 12, 7}

return {
    logHoldStarted = function() -- Line: 32; upvalues: TelemetryService (val), u11 (val)
        TelemetryService:LogCounter(
            u11,
            {},
            1
        )
    end,
    logHoldEnded = function(a1, a2)
        -- Line: 36
        -- upvalues: TelemetryService (val), u18 (val), u25 (val)
        -- types: a1: string, a2: number
        local v1 = {customFields = {endReason = a1}}
        TelemetryService:LogCounter(u18, v1, 1)
        TelemetryService:LogStat(u25, v1, a2)
    end,
}