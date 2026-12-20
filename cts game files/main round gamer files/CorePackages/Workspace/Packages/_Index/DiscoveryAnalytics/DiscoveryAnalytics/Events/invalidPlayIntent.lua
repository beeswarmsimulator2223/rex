-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.invalidPlayIntent
-- Decompile time: 1.72 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local u28 = {
    eventName = "invalidPlayIntent",
    description = "Fires when the user clicks on a Play Button that is in an invalid state to play (i.e. Loading)",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("LuaAppInvalidPlayIntentThrottlingHundredthsPercent", 10000),
}
u28.lastUpdated = {26, 3, 18}
local u49 = t.strictInterface({
    universeId = t.string,
    playButtonState = t.string,
    playabilityStatus = t.optional(t.string),
    pageName = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then nil else t.optional(t.string),
})

return function(a1, a2)
    -- Line: 30
    -- upvalues: u49 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u28 (val)
    -- upvalues: FFlagLuaAppPlayButtonLoadingDurationTelemetry (val)
    -- types: a1: string
    local v1, v2 = u49(a2)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("InvalidPlayIntentInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u28,
        {
            eventContext = a1,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = if not FFlagLuaAppPlayButtonLoadingDurationTelemetry then
                {
                    universeId = a2.universeId,
                    playButtonState = a2.playButtonState,
                    playabilityStatus = a2.playabilityStatus,
                }
            else
                a2,
        }
    )
end