-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.Telemetry.DiscoveryEventErrorLogger
-- Decompile time: 2.10 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local Cryo = require(Parent.Cryo)
local u19 = game:DefineFastFlag("UpdateDiscoveryEventErrorDetailsLogging", false)
local u26 = {
    eventName = "DiscoveryEventErrorLogger_ErrorDetails",
    description = "Error messages related to discovery events",
    links = "https://roblox.atlassian.net/browse/CLIGROW-2890",
    lastUpdated = {25, 10, 14},
    backends = {"Points", if not u19 then nil else "EventIngest"},
    throttlingPercentage = game:DefineFastInt("DiscoveryEventErrorDetailsHundredthsPercent", 0),
}
local u40 = {
    eventName = "DiscoveryEventErrorLogger_ErrorCounter",
    description = "Counter related to discovery event errors",
    links = "https://roblox.atlassian.net/browse/CLIGROW-2890",
    lastUpdated = {25, 10, 14},
    backends = {"RobloxTelemetryCounter"},
}

return {
    reportError = function(a1, a2, a3)
        -- Line: 33
        -- upvalues: TelemetryService (val), u40 (val), u26 (val), u19 (val), Cryo (val)
        -- types: a1: string, a2: string, a3: table?
        if not _G.__TESTEZ_RUNNING_TEST__ then
            warn((("[DiscoveryEventErrorLogger]\nError Type: %*\nError Message: %*"):format(a1, a2)))
        end

        TelemetryService:LogCounter(
            u40,
            {customFields = {errorType = a1}},
            1
        )

        TelemetryService:LogEvent(
            u26,
            {
                standardizedFields = if not u19 then nil else {Enum.TelemetryStandardizedField.AddSessionInfo},
                customFields = Cryo.Dictionary.join(
                    a3 or {},
                    {errorType = a1, errorMessage = a2}
                ),
            }
        )
    end,
}