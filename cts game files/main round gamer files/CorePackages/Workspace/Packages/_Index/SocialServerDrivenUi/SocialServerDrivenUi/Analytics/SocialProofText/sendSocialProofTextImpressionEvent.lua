-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Analytics.SocialProofText.sendSocialProofTextImpressionEvent
-- Decompile time: 1.06 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.buildSocialProofTextEventParams)

local u16 = {
    eventName = "edpSocialProofTextImpression",
    description = "The EDP social proof text (friends who played, with an avatar stack) was shown",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("EdpSocialProofTextImpressionHundredthsPercent", 10000),
}
u16.lastUpdated = {26, 11, 4}

return function(a1) -- Line: 17; upvalues: TelemetryService (val), u16 (val)
    TelemetryService:LogEvent(
        u16,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end