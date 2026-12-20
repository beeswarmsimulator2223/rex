-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendSafetyResourceBannerEvent
-- Decompile time: 1.06 ms

local TelemetryService = game:GetService("TelemetryService")
local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local SafetyResourceBannerAction = require(DiscoveryAnalytics.Constants.SafetyResourceBannerAction)
local u28 = {
    eventName = "safetyResourceBanner",
    description = "Impression or click on a search safety resource banner (e.g. SSH hotline, TVE diversion)",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("SafetyResourceBannerEventThrottlingHundredthsPercent", 10000),
}
u28.lastUpdated = {26, 10, 9}
local u46 = t.strictInterface({
    action = t.literal(SafetyResourceBannerAction.Impression, SafetyResourceBannerAction.LinkTapped, SafetyResourceBannerAction.Continue),
    moderationCategory = t.string,
    url = t.string,
    surface = t.string,
    textFilterRequestId = t.string,
})

return function(a1)
    -- Line: 43
    -- upvalues: u46 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u28 (val)
    -- types: a1: table
    local v1, v2 = u46(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("SafetyResourceBannerEventInvalidInterface", v2)
        return
    end

    TelemetryService:LogEvent(
        u28,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a1,
        }
    )
end