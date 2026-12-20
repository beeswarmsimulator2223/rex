-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.sduiCustomImpressionsEvent
-- Decompile time: 4.24 ms

local TelemetryService = game:GetService("TelemetryService")
local u10 = game:DefineFastInt("LuaAppItemImpressionsEventThrottlingHundredthsPercent", 10000)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: TelemetryService (val), u10 (val)
    -- types: a1: string, a2: string, a3: table
    TelemetryService:LogEvent(
        {
            eventName = a1,
            backends = {"EventIngest", "Points"},
            throttlingPercentage = u10,
            lastUpdated = {26, 3, 17},
            description = ("SDUI custom impression event: %*"):format(a1),
        },
        {
            eventContext = a2,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a3,
        }
    )
end