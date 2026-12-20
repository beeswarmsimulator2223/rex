-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendGameDwellEvent
-- Decompile time: 1.90 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local v1 = game:DefineFastInt("LuaAppSduiGameDwellThrottlingPercentage", 10000)
local u21 = {
    gameDwellStart = {
        eventName = "gameDwellStart",
        description = "Starts observed game tile dwell on opted-in SDUI collections",
        backends = {"EventIngest"},
        throttlingPercentage = v1,
        lastUpdated = {26, 11, 3},
    },
}
u21.gameDwellEnd = {
    eventName = "gameDwellEnd",
    description = "Ends observed game tile dwell on opted-in SDUI collections",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = {26, 11, 3},
}

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: TelemetryService (val), u21 (val), getPlatformTarget (val)
    -- types: a1: string, a2: table, a3: string
    TelemetryService:LogEvent(
        u21[a1],
        {
            eventContext = a3,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a2,
            legacyOverrideTargetForEventIngest = getPlatformTarget(),
        }
    )
end