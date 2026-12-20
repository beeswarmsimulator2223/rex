-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol.AttributionTelemetry
-- Decompile time: 1.26 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.LinkingProtocolTypes)

local u10 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u13 = {
    eventName = "StartAttributionDecisionPublishedCounter",
    description = "\t\tCounts delayed-AppsFlyer-start decisions published to native. Custom field\n\t\t\"trigger\" is Auth / SessionStart / ConsentChanged (ConsentChanged isolates the\n\t\tlive mid-session sell/share toggle); \"applySharingFilter\" is whether the\n\t\tpartner-postback filter was applied.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 9, 1},
}

return {
    logDecisionPublished = function(a1, a2) -- Line: 32; upvalues: TelemetryService (val), u13 (val), u10 (val); types: a2: boolean
        TelemetryService:LogCounter(
            u13,
            {standardizedFields = u10, customFields = {trigger = a1, applySharingFilter = a2}},
            1
        )
    end,
}