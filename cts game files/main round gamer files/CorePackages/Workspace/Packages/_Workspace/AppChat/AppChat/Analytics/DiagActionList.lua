-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Analytics.DiagActionList
-- Decompile time: 5.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EventNames = require(script.Parent.EventNames)
local Parent = AppChat.Parent
local DiagEventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.DiagEventTypes
local v1 = {}
v1[EventNames.ChatLandingGroupsBtnClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingGroupsBtnClicked", "ChatLandingGroupsBtnClicked"),
}
v1[EventNames.ChatLandingPvUpsellRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingPvUpsellRenderedCounter", "ChatLandingPvUpsellRendered"),
}
v1[EventNames.ChatLandingPvUpsellDismissed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingPvUpsellDismissedCounter", "ChatLandingPvUpsellDismissed"),
}
v1[EventNames.ChatLandingPvUpsellContinueClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingPvUpsellContinueClickedCounter", "ChatLandingPvUpsellContinueClicked"),
}
v1[EventNames.ChatLandingPvUpsellSucceeded] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingPvUpsellSucceededCounter", "ChatLandingPvUpsellSucceeded"),
}
v1[EventNames.ChatLandingPvUpsellFailed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingPvUpsellFailedCounter", "ChatLandingPvUpsellFailed"),
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingUnfilteredThreadsFtuxRenderedCounter", "ChatLandingUnfilteredThreadsFtuxRendered"),
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxDismissed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingUnfilteredThreadsFtuxDismissedCounter", "ChatLandingUnfilteredThreadsFtuxDismissed"),
}
v1[EventNames.ChatLandingUnfilteredThreadsFtuxLearnMoreClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatLandingUnfilteredThreadsFtuxLearnMoreClickedCounter", "ChatLandingUnfilteredThreadsFtuxLearnMoreClicked"),
}
v1[EventNames.ConversationPvUpsellRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationPvUpsellRenderedCounter", "ConversationPvUpsellRendered"),
}
v1[EventNames.ConversationPvUpsellLeftGroup] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationPvUpsellLeftGroupCounter", "ConversationPvUpsellLeftGroup"),
}
v1[EventNames.ConversationPvUpsellContinueClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationPvUpsellContinueClickedCounter", "ConversationPvUpsellContinueClicked"),
}
v1[EventNames.ConversationPvUpsellSucceeded] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationPvUpsellSucceededCounter", "ConversationPvUpsellSucceeded"),
}
v1[EventNames.ConversationPvUpsellFailed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationPvUpsellFailedCounter", "ConversationPvUpsellFailed"),
}
v1[EventNames.ConversationIneligibleModalRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationIneligibleModalRenderedCounter", "ConversationIneligibleModalRendered"),
}
v1[EventNames.ConversationIneligibleModalLeftGroup] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationIneligibleModalLeftGroupCounter", "ConversationIneligibleModalLeftGroup"),
}
v1[EventNames.ConversationIneligibleModalLearnMoreClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationIneligibleModalLearnMoreClickedCounter", "ConversationIneligibleModalLearnMoreClicked"),
}
v1[EventNames.ConversationUpgradeDialogRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationUpgradeDialogRenderedCounter", "ConversationUpgradeDialogRendered"),
}
v1[EventNames.ConversationUpgradeDialogActionClicked] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationUpgradeDialogActionClickedCounter", "ConversationUpgradeDialogActionClicked"),
}
v1[EventNames.ConversationUpgradeDialogDismissed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationUpgradeDialogDismissedCounter", "ConversationUpgradeDialogDismissed"),
}
v1[EventNames.ConversationLearnMoreDialogRendered] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationLearnMoreDialogRenderedCounter", "ConversationLearnMoreDialogRendered"),
}
v1[EventNames.ConversationLearnMoreDialogDismissed] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ConversationLearnMoreDialogDismissedCounter", "ConversationLearnMoreDialogDismissed"),
}
v1[EventNames.NewConversationCreated] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("NewConversationCreatedCounter", "NewConversationCreated"),
}
v1[EventNames.ChatMessageMenuOpened] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatMessageMenuOpenedCounter", "ChatMessageMenuOpened"),
}
v1[EventNames.ChatMessageMenuReplyBtnActivated] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatMessageMenuReplyBtnActivatedCounter", "ChatMessageMenuReplyBtnActivated"),
}
v1[EventNames.ChatMessageMenuCopyBtnActivated] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("ChatMessageMenuCopyBtnActivatedCounter", "ChatMessageMenuCopyBtnActivated"),
}

return v1