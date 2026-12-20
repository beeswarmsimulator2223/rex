-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendPlayButtonLoadingDuration
-- Decompile time: 1.16 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u24 = {
    eventName = "playButtonLoadingDuration",
    description = "Fires when a mounted Play Button leaves the Loading state.",
    backends = {"EventIngest", "Points"},
    throttlingPercentage = game:DefineFastInt("LuaAppPlayButtonLoadingDurationTelemetryThrottleHundredthsPercent", 10000),
}
u24.lastUpdated = {26, 5, 12}
local u46 = t.strictInterface({
    universeId = t.string,
    durationMs = t.number,
    endReason = t.string,
    endPlayButtonState = t.optional(t.string),
    endPlayabilityStatus = t.optional(t.string),
    pageName = t.optional(t.string),
})

return function(a1, a2)
    -- Line: 29
    -- upvalues: u46 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u24 (val)
    -- types: a2: string?
    local v1, v2 = u46(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("PlayButtonLoadingDurationInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u24,
        {
            eventContext = a2,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end