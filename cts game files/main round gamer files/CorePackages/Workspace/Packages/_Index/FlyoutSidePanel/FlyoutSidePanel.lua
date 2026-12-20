-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel
-- Decompile time: 1.47 ms

local Parent = script.Parent
local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent
local SharedFlags = require(Parent.SharedFlags)
local FFlagSendLogOutClickTelemetry = SharedFlags.FFlagSendLogOutClickTelemetry
local FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled
local FFlagRenameMessagesToInboxIxpEnabled = SharedFlags.FFlagRenameMessagesToInboxIxpEnabled
local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore

return {
    Components = {
        FlyoutSidePanelComponent = createLazyComponent(function() -- Line: 12
            return require(script.Components.FlyoutSidePanelComponent)
        end),
        FlyoutProfileCard = createLazyComponent(function() -- Line: 15
            return require(script.Components.FlyoutProfileCard)
        end),
        FlyoutLeftHeader = require(script.Components.FlyoutLeftHeader),
        FlyoutHamburgerButton = require(script.Components.FlyoutHamburgerButton),
    },
    Utils = {
        shouldShowLeftHeader = require(script.Utils.shouldShowLeftHeader),
        sendMoreLegacyAndFlyoutItemClickEvent = if not FFlagSendLogOutClickTelemetry then
            nil
        else
            require(script.Analytics.FlyoutAnalytics).sendMoreLegacyAndFlyoutItemClickEvent,
        logCTAChangeMorePageFlyoutButtonTextExposure = if not FFlagCTAChangeMorePageFlyoutButtonTextIxpEnabled then
            nil
        else
            require(script.Utils.logCTAChangeMorePageFlyoutButtonTextExposure),
        logRenameMessagesToInboxExposure = if not FFlagRenameMessagesToInboxIxpEnabled then
            nil
        else
            require(script.Utils.logRenameMessagesToInboxExposure),
    },
    Hooks = {
        useOpenFlyoutSidePanel = require(script.Hooks.useOpenFlyoutSidePanel),
        useFriendRequestsBadgeCount = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
            nil
        else
            require(script.Hooks.useFriendRequestsBadgeCount),
    },
    FlyoutScrollAwayControl = require(script.FlyoutScrollAwayControl),
    ["jest.config"] = script["jest.config"],
}