-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DebugVisualizations.DebugVisualizationsTelemetry
-- Decompile time: 0.91 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local u15 = {
    eventName = "SlimTintModeSelected",
    throttlingPercentage = 10000,
    description = "\t\tSLIM tint mode selected by a user. Shared by the Developer Console Debug Visualizations tab\n\t\t(ui = \"DevConsole\") and the Studio Visualization Modes plugin (ui = \"VisualizationModes\").\n\t\tThe app field is \"Studio\" or \"Player\", since the Developer Console runs in both.\n\t",
    backends = {"Points", "EventIngest"},
    lastUpdated = {2026, 10, 13},
}

return {
    logSlimTintModeSelected = function(a1)
        -- Line: 23
        -- upvalues: RunService (val), RbxAnalyticsService (val), TelemetryService (val), u15 (val)
        -- types: a1: userdata
        if a1.Name == "None" then
            return
        end

        TelemetryService:LogEvent(
            u15,
            {
                customFields = {
                    ui = "DevConsole",
                    tintMode = a1.Name,
                    app = if not RunService:IsStudio() then "Player" else "Studio",
                    clientId = RbxAnalyticsService:GetClientId(),
                },
            }
        )
    end,
}