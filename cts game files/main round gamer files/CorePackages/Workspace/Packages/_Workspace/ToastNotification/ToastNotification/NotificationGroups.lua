-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.NotificationGroups
-- Decompile time: 1.93 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local type = require(Parent_2.type)
local FFlagAppChatEnableReactions = (require(Parent.SharedFlags)).FFlagAppChatEnableReactions
local FFlagEnablePartyInvitePromptToast = require(Parent.SharedFlags).FFlagEnablePartyInvitePromptToast
local NotificationTypeEnum = type.NotificationTypeEnum
local v1 = {
    ChatMessageGroup = {NotificationTypeEnum.ChatNewMessage, NotificationTypeEnum.SquadInvitation},
    ChatLandingNotificationsGroup = {
        NotificationTypeEnum.ChatNewMessage,
        NotificationTypeEnum.SquadInvitation,
        NotificationTypeEnum.SquadStartPartyPrompt,
        NotificationTypeEnum.SquadNudgeInvite,
    },
    SquadNudgeInviteGroup = {NotificationTypeEnum.SquadNudgeInvite},
    SquadStartPartyPromptGroup = {NotificationTypeEnum.SquadStartPartyPrompt},
    SquadPartyInvitePromptGroup = {NotificationTypeEnum.SquadPartyInvitePrompt},
}

if FFlagAppChatEnableReactions then
    table.insert(v1.ChatMessageGroup, NotificationTypeEnum.ChatMessageReaction)
    table.insert(v1.ChatLandingNotificationsGroup, NotificationTypeEnum.ChatMessageReaction)
end

if FFlagEnablePartyInvitePromptToast then
    table.insert(v1.ChatLandingNotificationsGroup, NotificationTypeEnum.SquadPartyInvitePrompt)
end

return v1