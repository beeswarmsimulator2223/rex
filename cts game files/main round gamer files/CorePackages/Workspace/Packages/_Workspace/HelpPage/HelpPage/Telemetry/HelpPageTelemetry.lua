-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Telemetry.HelpPageTelemetry
-- Decompile time: 1.47 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("HelpPageThrottleHundredthsPercent", 0)
local u11 = {}
u11.__index = u11

function u11.new() -- Line: 33; upvalues: u11 (val)
    return (setmetatable(
        {},
        u11
    ))
end

u11.telemetryConfigs = {
    helpPageInteraction = {
        eventConfig = {
            eventName = "ingame_menu_action",
            description = "[[Event to track help-page input, orientation, and displayed ability slots.]]",
            backends = {"EventIngest"},
            throttlingPercentage = v1,
            lastUpdated = {2026, 11, 17},
        },
        standardizedFields = {
            Enum.TelemetryStandardizedField.AddUniverseId,
            Enum.TelemetryStandardizedField.AddPlaySessionId,
            Enum.TelemetryStandardizedField.AddPlaceId,
            Enum.TelemetryStandardizedField.AddSessionInfo,
        },
    },
}

function u11.logHelpPageInteraction(a1, a2, a3)
    -- Line: 57
    -- upvalues: u11 (val), TelemetryService (val)
    -- types: a1: table, a2: string, a3: table
    TelemetryService:LogEvent(
        u11.telemetryConfigs.helpPageInteraction.eventConfig,
        {
            eventContext = a2,
            standardizedFields = u11.telemetryConfigs.helpPageInteraction.standardizedFields,
            customFields = a3,
        }
    )
end

u11.default = u11.new()

return u11