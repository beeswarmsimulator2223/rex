-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.TelemetryActionList
-- Decompile time: 3.49 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local SupportedTelemetryBackends = require(Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends
local EventNames = require(script.Parent.EventNames)
local FFlagSocialCarouselShareQREnabled = require(Parent.SharedFlags).FFlagSocialCarouselShareQREnabled
local FFlagSocialCarouselLogNewFriendRequestsBadge = require(SocialCarousel.Flags.FFlagSocialCarouselLogNewFriendRequestsBadge)
local v1 = {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("SocialCarouselAnalyticsThrottlingThousandths", 10000),
    },
}
v1[EventNames.UserPressed] = {
    description = "User pressed on a user tile",
    lastUpdated = {25, 4, 14},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.UserSeen] = {
    description = "User has seen an user tile",
    lastUpdated = {25, 4, 14},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.ViewAddFriends] = {
    description = "User pressed on the add friends tile",
    lastUpdated = {25, 4, 21},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
local AddFriendsTileSeen = EventNames.AddFriendsTileSeen
v1[AddFriendsTileSeen] = if not FFlagSocialCarouselLogNewFriendRequestsBadge then
    nil
else
    {
        description = "New-friend-request badge count resolved or changed on the Home Add Friends tile",
        lastUpdated = {26, 10, 29},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }
v1[EventNames.ViewAllFriends] = {
    description = "User pressed on the carousel header",
    lastUpdated = {25, 4, 21},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
v1[EventNames.StartSquadPressed] = {
    description = "User pressed on the start squad tile",
    lastUpdated = {25, 11, 11},
    backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
}
local ShareQRPressed = EventNames.ShareQRPressed
v1[ShareQRPressed] = if not FFlagSocialCarouselShareQREnabled then
    nil
else
    {
        description = "User pressed on the share QR tile",
        lastUpdated = {26, 4, 14},
        backendsList = {{type = SupportedTelemetryBackends.RobloxTelemetryCounter}},
    }

return v1