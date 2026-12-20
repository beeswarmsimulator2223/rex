-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceClickout.InExperienceClickout.ClickoutTelemetry
-- Decompile time: 1.84 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u10 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddOsInfo,
}
local u14 = {
    eventName = "InExperienceClickoutToggled",
    description = "        This is fired when the in-experience clickout webview is opened or closed.\n\t\thttps://github.rbx.com/Roblox/proto-schemas/pull/9488\n    ",
    backends = {"EventIngest", "Points"},
}
u14.throttlingPercentage = game:DefineFastInt("InExperienceClickoutToggledTelemetryThrottleHundredthsPercent", 0)
u14.lastUpdated = {26, 1, 28}
local u28 = {
    eventName = "InExperienceClickoutToggledCounter",
    description = "\t\tCounter for InExperienceClickoutToggled events.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 28},
}

return {
    logWebviewToggled = function(a1, a2, a3)
        -- Line: 42
        -- upvalues: TelemetryService (val), u14 (val), u5 (val), u28 (val), u10 (val)
        -- types: a1: boolean, a2: string, a3: string
        TelemetryService:LogEvent(
            u14,
            {
                standardizedFields = u5,
                customFields = {is_opened = tostring(a1), flow_id = a2, target_url = a3},
            }
        )

        TelemetryService:LogCounter(
            u28,
            {standardizedFields = u10, customFields = {is_opened = tostring(a1)}},
            1
        )
    end,
}