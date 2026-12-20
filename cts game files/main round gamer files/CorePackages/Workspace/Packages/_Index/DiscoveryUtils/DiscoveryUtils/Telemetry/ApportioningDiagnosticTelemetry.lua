-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.Telemetry.ApportioningDiagnosticTelemetry
-- Decompile time: 1.74 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local Cryo = require(Parent.Cryo)
local u14 = {
    eventName = "NxmApportioningDiagnostic",
    description = "Diagnostic events for the NxM apportioning dry-run",
    lastUpdated = {26, 7, 7},
    backends = {"EventIngest", "Points"},
}
u14.throttlingPercentage = game:DefineFastInt("LuaAppNxMApportioningDiagnosticThrottleHundredthsPercent", 0)
local u28 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}

return {
    log = function(a1, a2)
        -- Line: 33
        -- upvalues: Cryo (val), TelemetryService (val), u14 (val), u28 (val)
        -- types: a1: string, a2: table?
        TelemetryService:LogEvent(
            u14,
            {
                standardizedFields = u28,
                customFields = Cryo.Dictionary.join(
                    a2 or {},
                    {eventKind = a1}
                ),
            }
        )
    end,
}