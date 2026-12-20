-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.TelemetryActionList
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
require(Parent.SocialLuaAnalytics)

return {
    defaults = {
        links = "",
        throttlingThousandths = game:DefineFastInt("EditProfileAnalyticsThrottlingThousandths", 1000),
    },
}