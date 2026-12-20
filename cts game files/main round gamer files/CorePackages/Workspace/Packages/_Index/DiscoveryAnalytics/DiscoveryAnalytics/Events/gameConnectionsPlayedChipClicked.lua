-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameConnectionsPlayedChipClicked
-- Decompile time: 1.23 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u23 = game:DefineFastInt("GameConnectionsPlayedChipClickedThrottleHundredthsPercent", 10000)
local u30 = t.strictInterface({
    universeId = t.string,
    placeId = t.string,
    uid = t.string,
    totalConnections = t.number,
})

return function(a1, a2)
    -- Line: 18
    -- upvalues: u30 (val), DiscoveryEventErrorLogger (val), u23 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u30(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameConnectionsPlayedChipClickedInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "gameConnectionsPlayedChipClicked",
            description = "User has clicked the connections played chip to open the user list",
            backends = {"EventIngest"},
            throttlingPercentage = u23,
            lastUpdated = {26, 2, 10},
        },
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end