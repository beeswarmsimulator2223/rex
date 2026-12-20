-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer.Telemetry.SwitchServerTelemetry
-- Decompile time: 2.54 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("SwitchServerTelemetryThrottleHundrethsPercent", 10000)
local u11 = {
    SwitchServerButtonActions = {
        eventName = "coreui_switch_server_button_actions",
        description = "Event fired every time the User engages with the People tab switch server button",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/4906123766/Switch+Server+Tech+Spec",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {7, 15, 26},
    },
}
u11.SwitchServerConfirmationActions = {
    eventName = "coreui_switch_server_confirmation_actions",
    description = "Event fired every time the User engages with the switch server confirmation screen",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/4906123766/Switch+Server+Tech+Spec",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {7, 15, 26},
}
local v2 = {}
v2.__index = v2

function v2.sendSwitchServerButtonActions(a1)
    -- Line: 48
    -- upvalues: TelemetryService (val), u11 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.SwitchServerButtonActions,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddPlaceId,
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddPlaySessionId,
                Enum.TelemetryStandardizedField.AddSessionInfo,
            },
            customFields = a1,
        }
    )
end

function v2.sendSwitchServerConfirmationActions(a1)
    -- Line: 60
    -- upvalues: TelemetryService (val), u11 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u11.SwitchServerConfirmationActions,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddPlaceId,
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddPlaySessionId,
                Enum.TelemetryStandardizedField.AddSessionInfo,
            },
            customFields = a1,
        }
    )
end

return v2