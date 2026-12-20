-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Analytics.EventStreamActionList
-- Decompile time: 10.26 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local LocalizationService = game:GetService("LocalizationService")
local Dash = require(Parent.Dash)
local Enums = require(Parent.SocialLuaAnalytics).Analytics.Enums
local EventTypes = Enums.EventTypes
local Contexts = Enums.Contexts
local EventNames = require(script.Parent.EventNames)
local v1 = {}
v1[EventNames.ChatLandingGroupsBtnClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingGroupsBtnClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {},
}
v1[EventNames.ChatLandingPartyQuickStartButtonClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPartyQuickStartButtonClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {
        clickLocation = Dash.identity,
        partyAttemptId = Dash.identity,
        placeId = Dash.identity,
        universeId = Dash.identity,
    },
}
v1[EventNames.ChatLandingPvUpsellRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPvUpsellRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingPvUpsellDismissed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPvUpsellDismissed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingPvUpsellContinueClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPvUpsellContinueClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingPvUpsellSucceeded] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPvUpsellSucceeded,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingPvUpsellFailed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingPvUpsellFailed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingUnfilteredThreadsFtuxRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxDismissed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingUnfilteredThreadsFtuxDismissed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxLearnMoreClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatLandingUnfilteredThreadsFtuxLearnMoreClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}
v1[EventNames.ConversationScrollToLatestBtnClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationScrollToLatestBtnClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity, messageListVersion = Dash.identity},
}
v1[EventNames.NewConversationCreated] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.NewConversationCreated,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {
        conversationId = Dash.identity,
        createConversationResult = Dash.identity,
        participantsCount = Dash.identity,
        createdReason = Dash.identity,
    },
}
v1[EventNames.ChatMessageMenuOpened] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatMessageMenuOpened,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {
        conversationId = Dash.identity,
        targetMessageSenderId = Dash.identity,
        targetMessageId = Dash.identity,
        targetMessageSentAt = Dash.identity,
        targetMessageLength = Dash.identity,
    },
}
v1[EventNames.ChatMessageMenuReplyBtnActivated] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatMessageMenuReplyBtnActivated,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {
        conversationId = Dash.identity,
        targetMessageSenderId = Dash.identity,
        targetMessageId = Dash.identity,
        targetMessageSentAt = Dash.identity,
        targetMessageLength = Dash.identity,
    },
}
v1[EventNames.ChatMessageMenuCopyBtnActivated] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ChatMessageMenuCopyBtnActivated,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {
        conversationId = Dash.identity,
        targetMessageSenderId = Dash.identity,
        targetMessageId = Dash.identity,
        targetMessageSentAt = Dash.identity,
        targetMessageLength = Dash.identity,
    },
}
v1[EventNames.ConversationPvUpsellRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationPvUpsellRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationPvUpsellLeftGroup] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationPvUpsellLeftGroup,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationPvUpsellContinueClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationPvUpsellContinueClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationPvUpsellSucceeded] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationPvUpsellSucceeded,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationPvUpsellFailed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationPvUpsellFailed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationIneligibleModalRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationIneligibleModalRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationIneligibleModalLeftGroup] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationIneligibleModalLeftGroup,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationIneligibleModalLearnMoreClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationIneligibleModalLearnMoreClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationUpgradeDialogRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationUpgradeDialogRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationUpgradeDialogActionClicked] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationUpgradeDialogActionClicked,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationUpgradeDialogDismissed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationUpgradeDialogDismissed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationLearnMoreDialogRendered] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationLearnMoreDialogRendered,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.ConversationLearnMoreDialogDismissed] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.ConversationLearnMoreDialogDismissed,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {conversationId = Dash.identity},
}
v1[EventNames.preloadSocialTabDataEvent] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.preloadSocialTabDataEvent,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
    formatRulesForAdditionalInfo = {unreadConversationCount = Dash.identity},
}
v1[EventNames.preloadSocialTabDataFailedEvent] = {
    context = Contexts.PlatformChat,
    eventType = EventTypes.preloadSocialTabDataFailedEvent,
    additionalInfo = {locale = LocalizationService.RobloxLocaleId},
}

return v1