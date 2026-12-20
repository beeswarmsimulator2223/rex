-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Events.RobuxTransferFlowTelemetry
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("CurrencyTransfers")).Parent
return {
    RobuxTransferFlowEvent = {
        eventName = "RobuxTransferFlow",
        description = "Robux transfer funnel; correlate via transfer_request_id and transfer_client_session_id.",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
        throttlingPercentage = game:DefineFastInt("RobuxTransferFlowEventIngestThrottleHundredthsPercent", 0),
        lastUpdated = {2026, 4, 2},
    },
}