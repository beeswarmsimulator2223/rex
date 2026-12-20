-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStoreAgeSignalsManager.AppStoreAgeSignalsManager.Telemetry.AppAgeSignalsTelemetryConfigs
-- Decompile time: 1.42 ms

local TelemetryService = game:GetService("TelemetryService")
local u10 = game:DefineFastFlag("EnableAppAgeSignalsErrorTelemetry", false)
local u11 = {
    ErrorCounter = {
        eventName = "AppAgeSignalsErrorCounter",
        description = "Error counter for app age signals collection flow",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 3, 4},
    },
    ErrorEvent = {
        eventName = "AppAgeSignalsError",
        throttlingPercentage = 10000,
        description = "Error event for app age signals collection flow",
        backends = {"EventIngest"},
        lastUpdated = {2026, 3, 4},
    },
}

return {
    reportError = function(a1) -- Line: 28; upvalues: u10 (val), TelemetryService (val), u11 (val); types: a1: table
        if not u10 then
            return
        end

        TelemetryService:LogCounter(
            u11.ErrorCounter,
            {customFields = {error = a1.error, signalSource = a1.signalSource}},
            1
        )

        TelemetryService:LogEvent(
            u11.ErrorEvent,
            {
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = {error = a1.error, signalSource = a1.signalSource},
            }
        )
    end,
}