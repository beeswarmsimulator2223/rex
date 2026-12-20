-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendOpenLeavingRobloxModalEvent
-- Decompile time: 1.16 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("OpenLeavingRobloxModalThrottleHundrethsPercent", 0)
local u30 = t.strictInterface({
    assignment_id = t.number,
    assignment_type = t.string,
    social_link_type = t.string,
    social_link_display_type = t.string,
})
local u31 = {
    eventName = "openLeavingRobloxModal",
    description = "Event fired when a prompt is opened to confirm that the user wants to leave roblox",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u31.lastUpdated = {25, 12, 9}

return function(a1)
    -- Line: 27
    -- upvalues: u30 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u31 (val)
    local v1, v2 = u30(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("OpenLeavingRobloxModalInterface", v2)
    end

    TelemetryService:LogEvent(
        u31,
        {
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end