-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.populateMessageWithState
-- Decompile time: 7.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local getThumbnailsForUserIds = require(AppChat.Users.getThumbnailsForUserIds)
local Conversation = require(AppChat.Models.Conversation)
local MessageModel = require(AppChat.Models.MessageModel)
local Cryo = require(Parent.Cryo)
local u28 = (require(AppChat.Logger)):new(script.Name)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 31
    -- upvalues: MessageModel (val), getThumbnailsForUserIds (val), Conversation (val), u28 (val), Cryo (val)
    local v1, v2
    local v3 = a2.senderTargetId ~= tostring(a1.LocalUserId)
    local v4 = a2.repliesTo ~= nil

    local function timeDiffExceeds(a1, a2, a3) -- Line: 37
        if a1 and a2 and a1.sent and a2.sent then
            return a3
                < math.abs((a1.sent:GetUnixTimestamp()) - (a2.sent:GetUnixTimestamp()))
        end

        return false
    end

    local function isSystemMessage(a1) -- Line: 43
        return a1 and a1.messageType == "System"
    end

    local function isModerated(a1) -- Line: 47
        return a1 and a1.moderated == true
    end

    local function isHiddenMessage(a1) -- Line: 51; upvalues: MessageModel (upval)
        return a1 and a1.visibility == MessageModel.VisibilityTypes.Hidden
    end

    local function isReplyMessage(a1) -- Line: 55
        return a1 and a1.repliesTo ~= nil
    end

    local function hasSenderChange(a1, a2) -- Line: 59
        return a1 and a2 and a1.senderTargetId ~= a2.senderTargetId
    end

    local function hasModeratedBreak(a1, a2) -- Line: 63
        return a1 and a1.moderated == true or a2 and a2.moderated == true
    end

    local v5 = (if a5 then
        if not a2 or not a5 or not a2.sent then
            false
        else
            if a5.sent then
                300 < (math.abs((a2.sent:GetUnixTimestamp()) - (a5.sent:GetUnixTimestamp())))
            else
                false
    else
        if a4.fetchedOldestMessage then
            true
        else
            if not a2 or not a5 or not a2.sent then
                false
            else
                if a5.sent then
                    300
                        < (math.abs((a2.sent:GetUnixTimestamp()) - (a5.sent:GetUnixTimestamp())))
                else
                    false)
        or not a5
            or a5 and a2 and a5.senderTargetId ~= a2.senderTargetId
                or a5 and a5.messageType == "System"
                    or a2 and a2.repliesTo ~= nil
                        or a5 and a5.visibility == MessageModel.VisibilityTypes.Hidden
                            or a5 and a5.moderated == true or a2 and a2.moderated == true
    local v6 = not a7
        or a7 and a7.messageType == "System"
            or a7 and a2 and a7.senderTargetId ~= a2.senderTargetId
                or (if not a7 or not a2 or not a7.sent then
                    false
                else
                    if a2.sent then
                        300
                            < (math.abs((a7.sent:GetUnixTimestamp()) - (a2.sent:GetUnixTimestamp())))
                    else
                        false)
                    or a7 and a7.repliesTo ~= nil
                        or a7 and a7.visibility == MessageModel.VisibilityTypes.Hidden
                            or a2 and a2.moderated == true or a7 and a7.moderated == true
    local Users = a1.Users
    local senderTargetId_2 = if not v3 then
        v4 and a2.senderTargetId
    else
        if v5 then a2.senderTargetId else v4 and a2.senderTargetId
    local v7 = {}

    if senderTargetId_2 or v6 then
        local v8
        v1 = Users[a2.senderTargetId]
        local v9 = {
            id = if senderTargetId_2 then
                a2.senderTargetId
            else
                if not v3 then nil else if not v6 then nil else a2.senderTargetId,
        }
        v9.thumbnail = if not v3 or not v6 or not v3 or not v1 then
            nil
        else
            getThumbnailsForUserIds({a2.senderTargetId})[1]

        if not senderTargetId_2 then
            v8 = nil
        else
            v8 = true

            if a4.conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION then
                v8 = v4
            end
        end

        v9.shouldShowName = v8
        v7 = v9
    elseif a2.senderType == MessageModel.SenderTypes.User and not a2.senderTargetId then
        u28:warning((("User message with no senderTargetId: %*"):format(a2.id)))
    end

    v1 = {}
    v1.placeId = a2.placeId
    local gameLink = a2.gameLink and a2.gameLink.universeId
    v1.universeId = gameLink
    v1.senderUserId = v3 and a2.senderTargetId or nil
    v1.isEarlyTesting = a2.isEarlyTesting
    local join = Cryo.Dictionary.join
    local v10 = {conversationId = a4.id, messageId = a3}
    v10.position = a5 and a5.position + 1 or 1
    v10.isIncoming = v3
    v10.isLastMessageInMessageGroup = v6
    v10.isNewSender = v5
    v10.sender = v7
    v10.isSending = a6 or false
    v10.showDateTime = v2
    v10.additionalProps = v1

    return join(a2, v10)
end