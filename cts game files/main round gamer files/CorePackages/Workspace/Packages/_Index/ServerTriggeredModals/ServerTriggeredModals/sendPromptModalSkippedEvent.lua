-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.sendPromptModalSkippedEvent
-- Decompile time: 1.39 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u14 = {
    eventName = "PromptModalSkipped",
    description = "Sent when a served prompt modal is not shown",
    links = "",
}
u14.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u14.throttlingPercentage = game:DefineFastInt("PromptModalSkippedThrottleHundredthsPercent", 10000)
u14.lastUpdated = {26, 11, 11}

return function(a1) -- Line: 28; upvalues: TelemetryService (val), u14 (val); types: a1: table
    TelemetryService:LogEvent(
        u14,
        {
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end