-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.App.AppLevelTelemetryEvents
-- Decompile time: 2.43 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Telemetry = require(Parent.AppChat.Telemetry)
local DefaultTelemetryEvents = require(Parent.AppChat.DefaultTelemetryEvents)

return {
    AppChatVisible = Telemetry.new({
        name = "appChatVisible",
        description = "",
        lastUpdated = {2026, 10, 7},
        backendsList = {
            DefaultTelemetryEvents.namedCounterConfigurationAndFormat(
                "AppChat.Navigation.Visible",
                function(a1) -- Line: 31; types: a1: table
                    return {
                        isChatEnabled = a1.isChatEnabled,
                        isChatLoading = a1.isChatLoading,
                        isInConversation = a1.isInConversation,
                    }
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 39; types: a1: table
                return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
            end)),
        },
    }),
    AppChatClosed = Telemetry.new({
        name = "appChatClosed",
        description = "",
        lastUpdated = {2026, 7, 7},
        backendsList = {
            DefaultTelemetryEvents.namedCounterConfigurationAndFormat(
                "AppChat.Navigation.Closed",
                function(a1) -- Line: 54; types: a1: table
                    return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 61; types: a1: table
                return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
            end)),
        },
    }),
}