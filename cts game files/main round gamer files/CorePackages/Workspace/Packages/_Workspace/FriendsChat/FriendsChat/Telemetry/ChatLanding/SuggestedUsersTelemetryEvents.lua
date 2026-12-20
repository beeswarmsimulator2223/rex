-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.SuggestedUsersTelemetryEvents
-- Decompile time: 1.40 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Telemetry = require(Parent.AppChat.Telemetry)
local DefaultTelemetryEvents = require(Parent.AppChat.DefaultTelemetryEvents)

return {
    SuggestedUsersRendered = Telemetry.new({
        name = "chatLandingSuggestedUsersRendered",
        description = "The suggested users section showed at least one real row. Once per chat landing mount, with the row count per source.",
        lastUpdated = {2026, 12, 8},
        backendsList = {
            DefaultTelemetryEvents.namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.SuggestedUsers.Rendered",
                function(a1) -- Line: 20; types: a1: table
                    return {
                        hasFriendRequests = 0 < a1.friendRequestCount,
                        hasInServerUsers = 0 < a1.inServerCount,
                    }
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 27; types: a1: table
                return {
                    friendRequestCount = a1.friendRequestCount,
                    inServerCount = a1.inServerCount,
                }
            end)),
        },
    }),
}