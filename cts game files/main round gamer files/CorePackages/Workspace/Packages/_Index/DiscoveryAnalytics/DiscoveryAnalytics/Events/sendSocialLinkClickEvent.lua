-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.sendSocialLinkClickEvent
-- Decompile time: 1.13 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError
local t = require(Parent.t)
local v1 = if not require(Parent.SharedFlags).FFlagLuaAppAddSocialLinkClickTelemetryToEdp then
    nil
else
    game:DefineFastInt("SocialLinkClickTelemetryThrottlePermyriad", 0)
local u37 = t.strictInterface({
    assignment_id = t.number,
    assignment_type = t.string,
    social_link_type = t.string,
    social_link_url = t.string,
    social_link_display_type = t.string,
})
local u38 = {
    eventName = "socialLinkClickEvent",
    description = "Event fired from the client every time a social link is clicked",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/usercommunities/social_link_click_event.proto",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u38.lastUpdated = {25, 12, 9}

return function(a1) -- Line: 32; upvalues: u37 (val), flaggedMutedError (val), TelemetryService (val), u38 (val)
    local v1, v2 = u37(a1)

    if not v1 then
        flaggedMutedError("SocialLinkClickEventInterface", v2)
    end

    TelemetryService:LogEvent(
        u38,
        {
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end