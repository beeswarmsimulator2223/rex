-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.rowCopy
-- Decompile time: 3.73 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Foundation = require(Parent.Foundation)
local getModeratedMaskText = require(Parent.AppChat.getModeratedMaskText)
local getReplyLabelDescriptor = require(Parent.AppChat.getReplyLabelDescriptor)
local NameInfo = require(script.Parent.NameInfo)

require(script.Parent.classifyMessage)
require(script.Parent.Parent.Parent.Utils.useLocalize)

local IconName = Foundation.Enums.IconName
local FFlagEnableExperienceInviteCard = require(Parent.SharedFlags).FFlagEnableExperienceInviteCard

return {
    MODERATED_ICON = IconName.TriangleExclamation,
    HIDDEN_ICON = IconName.LockClosed,
    REPLY_ICON = IconName.ArrowCurlToLeft,
    systemIcon = function(a1) -- Line: 29; upvalues: FFlagEnableExperienceInviteCard (val), IconName (val)
        if FFlagEnableExperienceInviteCard and a1 == "experienceInvite" then
            return IconName.Controller
        end

        if a1 == "party" then
            return IconName.TwoPeopleSpeechBubble
        end

        return IconName.CircleI
    end,
    moderatedNoticeText = function(a1) -- Line: 36
        if a1 then
            return (a1("Feature.Chat.Message.MessageContentModerated"))
        end

        return ""
    end,
    hiddenNoticeText = function(a1, a2) -- Line: 40; types: a1: string?
        if a2 then
            return (a2({"Feature.Chat.Message.CannotBeDisplayedThirdPerson", displayName = a1}))
        end

        return ""
    end,
    maskedBody = function(a1) -- Line: 81; upvalues: getModeratedMaskText (val); types: a1: table
        return getModeratedMaskText(a1.messageId or a1.body)
    end,
    replyLabelText = function(a1) -- Line: 57; upvalues: NameInfo (val), getReplyLabelDescriptor (val); types: a1: table
        local localUserId = a1.localUserId
        local namesByUserId = a1.namesByUserId
        local v1 = false

        if localUserId ~= nil then
            v1 = a1.senderUserId == localUserId
        end

        local v2 = false

        if localUserId ~= nil then
            v2 = a1.repliedToUserId == localUserId
        end

        if NameInfo.isNameLoading(namesByUserId[a1.senderUserId]) and not v1 then
            return nil
        end

        if NameInfo.isNameLoading(namesByUserId[a1.repliedToUserId]) and not v2 then
            return nil
        end

        local v3 = namesByUserId[a1.senderUserId]
        local v4 = namesByUserId[a1.repliedToUserId]
        local v5 = {senderIsLocalUser = v1}
        v5.senderRepliedToSelf = a1.senderUserId == a1.repliedToUserId
        v5.senderRepliedToLocalUser = v2
        v5.isGroup = a1.isGroup
        v5.senderName = if not v3 then "" else if not v3.name then "" else v3.name
        v5.repliedToName = if not v4 then "" else if not v4.name then "" else v4.name
        local v6 = getReplyLabelDescriptor(v5)

        if a1.localize then
            return (a1.localize(v6))
        end

        return ""
    end,
}