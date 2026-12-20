-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModalImpressions.ServerTriggeredModalImpressions.sendModalImpressionEvent
-- Decompile time: 1.11 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("ServerTriggeredModalImpressions")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u14 = {eventName = "ModalImpression", description = "Sent when a modal is shown", links = ""}
u14.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u14.throttlingPercentage = game:DefineFastInt("ModalImpressionThrottleHundrethsPercent", 10000)
u14.lastUpdated = {25, 9, 9}

return function(a1, a2) -- Line: 19; upvalues: TelemetryService (val), u14 (val); types: a1: string, a2: string
    TelemetryService:LogEvent(
        u14,
        {
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = {modalId = a1, modalType = a2},
        }
    )
end