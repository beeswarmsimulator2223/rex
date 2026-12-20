-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GenericShareLinkAssetCard.GenericShareLinkTelemetryEvents
-- Decompile time: 4.23 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Telemetry = require(AppChat.Telemetry.Telemetry)
local namedCounterConfigurationAndFormat = require(AppChat.Telemetry.DefaultTelemetryEvents).namedCounterConfigurationAndFormat

return {
    Rendered = Telemetry.new({
        name = "genericShareLinkCardRendered",
        description = "A v2 share link that chat has no dedicated card for rendered as the generic card.",
        lastUpdated = {2026, 10, 22},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ShareLink.GenericCard.Rendered",
                function(a1) -- Line: 15; types: a1: table
                    return {linkType = a1.linkType, status = a1.status}
                end
            ),
        },
    }),
    Tapped = Telemetry.new({
        name = "genericShareLinkCardTapped",
        description = "The user tapped a generic share link card to open the link.",
        lastUpdated = {2026, 10, 22},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ShareLink.GenericCard.Tapped",
                function(a1) -- Line: 31; types: a1: table
                    return {linkType = a1.linkType}
                end
            ),
        },
    }),
}