-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Analytics.SocialProofText.sendSocialProofTextClickedEvent
-- Decompile time: 0.97 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.buildSocialProofTextEventParams)

local u16 = {
    eventName = "edpSocialProofTextClicked",
    description = "The user tapped the EDP social proof text to open the full list of friends who played",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("EdpSocialProofTextClickedHundredthsPercent", 10000),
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