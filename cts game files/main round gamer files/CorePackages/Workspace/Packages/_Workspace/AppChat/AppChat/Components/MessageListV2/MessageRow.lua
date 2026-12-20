-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.MessageRow
-- Decompile time: 4.79 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ChatMessage = require(AppChat.Components.ChatConversation.ChatMessage)
local CustomMessageEntryContainer = require(AppChat.Components.ChatConversation.CustomMessageEntryContainer)
local EnumMessageTypes = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local MessageListContext = require(script.Parent.MessageListContext)
local MessageModel = require(AppChat.Models.MessageModel)
local SystemMessage = require(AppChat.Components.ChatConversation.SystemMessage)
local SystemMessageContainer = require(AppChat.Components.ChatConversation.SystemMessageContainer)
local GetFFlagEnableSocialCards = (require(Parent.SharedFlags)).GetFFlagEnableSocialCards

local function isValidMessageAndSenderType(a1, a2)
    -- Line: 22
    -- upvalues: MessageModel (val), EnumMessageTypes (val)
    -- types: a1: string?, a2: string?
    if a2 == MessageModel.SenderTypes.System then
        return a1 == EnumMessageTypes.System
    end

    if a2 ~= MessageModel.SenderTypes.User then
        if a1 == EnumMessageTypes.Custom then
            return true
        end

        return false
    end

    local v1 = true

    if a1 ~= EnumMessageTypes.PlainText then
        v1 = a1 == EnumMessageTypes.Link
    end

    return v1
end

return function(a1)
    -- Line: 35
    -- upvalues: React (val), MessageListContext (val), MessageModel (val), EnumMessageTypes (val), SystemMessage (val)
    -- upvalues: CustomMessageEntryContainer (val), SystemMessageContainer (val), GetFFlagEnableSocialCards (val)
    -- upvalues: Cryo (val), ChatMessage (val)
    -- types: a1: table
    local v1
    local v2 = React.useContext(MessageListContext)

    assert(v2 ~= nil, "MessageRow must be rendered inside a MessageListContext provider")

    local item = a1.item
    local messageType = item.messageType
    local senderType = item.senderType

    if senderType == MessageModel.SenderTypes.System then
        v1 = messageType == EnumMessageTypes.System
    elseif senderType ~= MessageModel.SenderTypes.User then
        v1 = not (messageType ~= EnumMessageTypes.Custom)
    else
        v1 = true

        if messageType ~= EnumMessageTypes.PlainText then
            v1 = messageType == EnumMessageTypes.Link
        end
    end

    if not v1 then
        return React.createElement(
            SystemMessage,
            {Text = v2.invalidMessageTypeText}
        )
    end

    v1 = if not v2.isDebugEnabled then
        nil
    else
        React.createElement(
            "StringValue",
            {Value = tostring(item.messageId)}
        )

    if item.messageType == EnumMessageTypes.Custom then
        return React.createElement(
            CustomMessageEntryContainer,
            {
                openViewProfile = v2.openViewProfile,
                customEntryType = item.customEntryType,
                conversationId = v2.conversationId,
            }
        )
    end

    if item.messageType == EnumMessageTypes.System then
        return React.createElement(
            SystemMessageContainer,
            {
                cards = if not GetFFlagEnableSocialCards() then nil else item.cards,
                text = item.content,
                parentWidth = v2.width,
                sent = item.sent,
                showDateTime = item.showDateTime,
                messageId = item.messageId,
                senderTargetId = if not GetFFlagEnableSocialCards() then nil else item.senderTargetId,
                conversationId = v2.conversationId,
                debugElement = v1,
            }
        )
    end

    return React.createElement(
        ChatMessage,
        {
            additionalProps = Cryo.Dictionary.join(
                item.additionalProps or {},
                {
                    onDetailsOpened = if item.additionalProps == nil then nil else v2.onDetailsOpened,
                    openGameDetailsPage = v2.openGameDetailsPage,
                    openMomentsDeepLink = v2.openMomentsDeepLink,
                    shareLink = item.shareLink,
                }
            ),
            content = item.content,
            debugElement = v1,
            failed = item.failed,
            filteredForReceivers = item.filteredForReceivers,
            isIncoming = item.isIncoming,
            isNewSender = item.isNewSender,
            isSending = item.isSending,
            isUnfiltered = item.moderationType == MessageModel.ModerationTypes.TrustedComms,
            isLastMessageInMessageGroup = item.isLastMessageInMessageGroup,
            isLastIncomingChatMessage = item.messageId == v2.lastIncomingChatMessageId,
            messageDefaultNoticeText = v2.messageDefaultNoticeText,
            conversationId = v2.conversationId,
            messageId = item.messageId,
            messageModeratedNoticeText = v2.messageModeratedNoticeText,
            messageHiddenNoticeText = v2.messageHiddenNoticeText,
            messageType = item.messageType,
            moderated = item.moderated,
            openViewProfile = v2.openViewProfile,
            parentWidth = v2.width,
            readingMessagesIsEnabled = true,
            senderUserId = item.senderTargetId,
            sent = item.sent,
            showDateTime = item.showDateTime,
            showDisplayName = item.showDisplayName,
            shouldShowName = item.sender.shouldShowName,
            thumbnail = item.sender.thumbnail,
            wideMode = v2.wideMode,
            unknownUserText = v2.unknownUserText,
            viewProfileOnAvatarPressed = v2.viewProfileOnAvatarPressed,
            closeKeyboard = v2.closeKeyboard,
            inputBoxRef = v2.inputBoxRef,
            repliesTo = item.repliesTo,
            visibility = item.visibility,
        }
    )
end