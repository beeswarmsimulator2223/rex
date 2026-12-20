-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.ProgressLoadingTelemetry
-- Decompile time: 2.40 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
local default = require(Parent.LoggingProtocol).default
local v1 = game:DefineFastInt("ProgressLoadingTelemetryThrottleHundredthsPercent", 10000)
local u21 = {
    eventName = "progress_loading_assets_activated",
    description = "Counter for deferred asset loading screen activations",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
}
u21.lastUpdated = {2026, 4, 8}
local u28 = {
    eventName = "progress_loading_assets_deactivated",
    description = "Counter for deferred asset loading screen deactivations",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
}
u28.lastUpdated = {2026, 4, 8}
local u35 = {
    eventName = "progress_loading_assets_duration_ms",
    description = "Duration in ms that the deferred asset loading screen was shown",
    backends = {"RobloxTelemetryStat"},
    throttlingPercentage = v1,
}
u35.lastUpdated = {2026, 4, 8}
local u42 = nil

return {
    logLoadingAssetsActivated = function() -- Line: 41; upvalues: u42 (ref), TelemetryService (val), u21 (val), default (val)
        u42 = os.clock()
        TelemetryService:LogCounter(
            u21,
            {},
            1
        )

        default:logEvent("progress_loading_assets_activated")
    end,
    logLoadingAssetsDeactivated = function() -- Line: 47; upvalues: u42 (ref), TelemetryService (val), u28 (val), u35 (val), default (val)
        assert(u42 ~= nil, "logLoadingAssetsDeactivated called without a prior logLoadingAssetsActivated")

        local v1 = math.floor(((os.clock()) - u42) * 1000)
        u42 = nil

        TelemetryService:LogCounter(
            u28,
            {},
            1
        )

        TelemetryService:LogStat(
            u35,
            {},
            v1
        )

        default:logEvent("progress_loading_assets_deactivated")
    end,
}