-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppLaunchTracker.AppLaunchTracker.DiscoveryAppLaunchEvents
-- Decompile time: 2.48 ms

local Parent = (script:FindFirstAncestor("AppLaunchTracker")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

require(script.Parent.AppLaunchTrackerTypes)

local u19 = game:DefineFastInt("DiscoveryAppLaunchMilestonesHundredthsPercent", 0)
local v1 = game:DefineFastInt("DiscoveryAppLaunchErrorHundredthsPercent", 0)
local u26 = {eventName = "DiscoveryAppLaunch_Milestones", description = "App launch rodux actions", links = ""}
u26.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u26.throttlingPercentage = u19
u26.lastUpdated = {24, 11, 4}
local u36 = {
    eventName = "DiscoveryAppLaunch_Error",
    description = "Error related to discovery app launch metric tracking",
}
u36.backends = {LoggingProtocol.TelemetryBackends.Counter}
u36.throttlingPercentage = v1
u36.lastUpdated = {24, 11, 4}

return {
    reportStatsforMilestone = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 37
        -- upvalues: u19 (val), u26 (val)
        -- types: a2: string, a3: string, a4: number, a6: number, a7: number, a8: number, a9: number, a10: number
        assert(a1, "LoggingProtocol must exist")

        if u19 > 0 then
            local v1 = {
                milestone = a2,
                milestoneSpan = ("%*-%*"):format(a3, a2),
                durationMs = a4,
                numTilesInit = a6,
                numTileRenders = a7,
                numFeedItems = a8,
                numFeedRenders = a9,
                totalSduiDurationMs = a10,
            }

            for i, j in a5 do
                v1[i] = j
            end

            a1:logRobloxTelemetryEvent(
                u26,
                {Enum.TelemetryStandardizedField.AddOsInfo},
                v1
            )
        end
    end,
    reportError = function(a1, a2) -- Line: 72; upvalues: u36 (val); types: a2: string
        a1:logRobloxTelemetryCounter(
            u36,
            1,
            {errorTag = a2}
        )
    end,
}