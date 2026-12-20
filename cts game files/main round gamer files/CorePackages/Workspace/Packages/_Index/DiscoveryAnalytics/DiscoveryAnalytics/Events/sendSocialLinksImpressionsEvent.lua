-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendSocialLinksImpressionsEvent
-- Decompile time: 1.35 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("SocialLinksImpressionsEventHundredthsPercent", 10000)
local u33 = t.strictInterface({
    item_positions = t.string,
    social_link_urls = t.string,
    social_link_types = t.string,
    social_link_display_type = t.string,
    assignment_id = t.number,
    assignment_type = t.string,
    page = t.string,
})
local u34 = {
    eventName = "EdpSocialLinksImpressions",
    description = "Impressions for social links on EDP",
    lastUpdated = {25, 12, 10},
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}

return function(a1)
    -- Line: 40
    -- upvalues: u33 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u34 (val)
    -- types: a1: table
    local v1, v2 = u33(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("SocialLinksImpressionsEventInterface", v2)
    end

    TelemetryService:LogEvent(
        u34,
        {
            customFields = a1,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
        }
    )
end