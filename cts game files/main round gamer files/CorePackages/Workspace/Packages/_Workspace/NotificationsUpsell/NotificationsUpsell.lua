-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell
-- Decompile time: 1.30 ms

local FFlagChatPushUpsellPromptsEnabled = (require(script.Parent.SharedFlags)).FFlagChatPushUpsellPromptsEnabled
return {
    ["jest.config"] = script["jest.config"],
    setupNotificationsUpsell = require(script.setupNotificationsUpsell),
    setupPushNotificationsUpsell = require(script.setupPushNotificationsUpsell),
    NotificationsUpsellConstants = require(script.NotificationsUpsellConstants),
    ModalEventConstants = require(script.Analytics.ModalEventConstants),
    PushUpsellEventConfig = require(script.Analytics.RobloxTelemetryConfigs.PushUpsellEventName),
    requestPushNotificationPermission = require(script.requestPushNotificationPermission),
    NativePushNotificationPermissionPrompt = require(script.NativePushNotificationPermissionPrompt),
    ChatPushUpsellLegacyPrompt = if not FFlagChatPushUpsellPromptsEnabled then nil else require(script.ChatPushUpsellLegacyPrompt),
    PushPermissionClientAttributes = require(script.PushPermissionClientAttributes.buildPushPermissionClientAttributes),
    usePushPermissionClientAttributes = require(script.PushPermissionClientAttributes.usePushPermissionClientAttributes),
}