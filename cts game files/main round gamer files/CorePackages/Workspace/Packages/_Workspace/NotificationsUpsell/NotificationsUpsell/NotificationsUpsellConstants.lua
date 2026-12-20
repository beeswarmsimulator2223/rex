-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.NotificationsUpsellConstants
-- Decompile time: 1.09 ms

local v1 = {PushUpsellHome = "homePushUpsell", PushUpsellChat = "chatPushUpsell"}
return {
    ModalKey = v1,
    LocalStorageKeys = {
        PromptShownCount = "PushUpsellPromptShownCount",
        ChatPromptShownCount = "PushUpsellChatPromptShownCount",
        SysPromptShownTimestamp = "PushUpsellSysPromptShownTimestamp",
        EduPromptResponseTimestamp = "PushUpsellEduPromptResponseTimestamp",
        EduPromptResponse = "PushUpsellEduPromptResponse",
    },
    TranslationKeys = {
        [v1.PushUpsellHome] = {
            CancelAction = "Feature.Notifications.Action.PushUpsellNotNow",
            ConfirmAction = "Feature.Notifications.Action.PushUpsellAllow",
            Heading = "Feature.Notifications.Heading.PushUpsellGeneric",
            Body = "Feature.Notifications.Label.PushUpsellGeneric",
            SomethingWentWrong = "Feature.Call.Error.Description.Generic",
        },
        [v1.PushUpsellChat] = {
            CancelAction = "Feature.Notifications.Action.PushUpsellNotNow",
            ConfirmAction = "Feature.Notifications.Action.PushUpsellAllow",
            Heading = "Feature.Notifications.Heading.PushUpsellChat",
            Body = "Feature.Notifications.Label.PushUpsellChat",
            SomethingWentWrong = "Feature.Call.Error.Description.Generic",
        },
    },
}