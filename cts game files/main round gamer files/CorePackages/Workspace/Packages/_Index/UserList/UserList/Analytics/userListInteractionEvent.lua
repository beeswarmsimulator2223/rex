-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Analytics.userListInteractionEvent
-- Decompile time: 1.62 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

require(UserList.Common.Types)

return SocialLuaAnalytics.Telemetry.new({
    name = "UserListInteraction",
    description = "A user interacted with a user-list row",
    lastUpdated = {2026, 9, 14},
    backendsList = {
        {
            type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            format = function(a1, a2) -- Line: 48; types: a1: table, a2: table
                return a1
            end,
        },
    },
})