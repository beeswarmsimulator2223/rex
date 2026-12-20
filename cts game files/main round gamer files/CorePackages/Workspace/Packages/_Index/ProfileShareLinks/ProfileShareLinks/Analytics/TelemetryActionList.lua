-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Analytics.TelemetryActionList
-- Decompile time: 0.87 ms

local Parent = script:FindFirstAncestor("ProfileShareLinks").Parent
local Dash = require(Parent.Dash)
local SupportedTelemetryBackends = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.SupportedTelemetryBackends
local EventNames = require(script.Parent.EventNames)
local identity = Dash.identity
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("ProfileShareLinksAnalyticsThrottlingThousandths", 1000),
    },
}
v1[EventNames.ProfileShareLinkActivated] = {
    description = "Profile share link button activated",
    lastUpdated = {24, 6, 11},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            dynamicCustomFields = {context = identity, shareType = identity},
        },
    },
}

return v1