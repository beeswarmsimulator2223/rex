-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Analytics.sendCoachmarkImpression
-- Decompile time: 1.03 ms

local TelemetryService = game:GetService("TelemetryService")
local u11 = {
    eventName = "coachmarkImpression",
    description = "Sent when a coachmark is shown",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CoachmarkImpressionThrottleHundredthsPercent", 10000),
}
u11.lastUpdated = {26, 6, 16}
local u18 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}

return function(a1, a2)
    -- Line: 19
    -- upvalues: TelemetryService (val), u11 (val), u18 (val)
    -- types: a1: string, a2: boolean
    TelemetryService:LogEvent(
        u11,
        {
            standardizedFields = u18,
            customFields = {collectionServiceAnchorTag = a1, hasMedia = a2},
        }
    )
end