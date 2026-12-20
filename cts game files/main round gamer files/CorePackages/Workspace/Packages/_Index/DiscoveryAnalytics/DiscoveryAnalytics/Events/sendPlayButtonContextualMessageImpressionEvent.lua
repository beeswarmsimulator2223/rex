-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendPlayButtonContextualMessageImpressionEvent
-- Decompile time: 1.03 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("PlayButtonContextualMessageImpressionHundredthsPercent", 10000)
local u31 = t.strictInterface({
    universeId = t.string,
    playabilityStatus = t.optional(t.string),
    contextualMessage = t.string,
})
local u32 = {
    eventName = "playButtonContextualMessageImpression",
    description = "Impressions for play button contextual message",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u32.lastUpdated = {26, 5, 6}

return function(a1, a2)
    -- Line: 23
    -- upvalues: u31 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u32 (val)
    -- types: a2: string?
    local v1, v2 = u31(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("PlayButtonContextualMessageImpressionInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u32,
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