-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.MessageModel
-- Decompile time: 16.63 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DateTime = require(Parent.Time).DateTime
local GenerateStringId = require(Parent.AppCommonLib).GenerateStringId
local SharedFlags = require(Parent.SharedFlags)
local Logger = require(script.Parent.Logger)
local GetFFlagEnableSocialCards = SharedFlags.GetFFlagEnableSocialCards
local FFlagAppChatEnableAutotranslation = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local u32 = {
    SenderTypes = {User = "user", System = "system", UnknownType = "unknown_type"},
    MessageTypes = {PlainText = "PlainText", Link = "Link", System = "System"},
    LinkTypes = {Game = "Game"},
    ModerationTypes = {
        TrustedComms = "trusted_comms",
        Moderated = "moderated",
        Invalid = "invalid",
        UnknownType = "unknown_type",
    },
    VisibilityTypes = {Visible = "visible", Hidden = "hidden", Invalid = "invalid"},
}

function u32.new(a1) -- Line: 43; upvalues: u32 (val)
    u32.__index = u32
    local v1 = a1 or {}

    setmetatable(v1, u32)

    return v1
end

function u32.newSendingId() -- Line: 54; upvalues: GenerateStringId (val)
    return "sending-message-" .. GenerateStringId()
end

function u32.newSending(a1) -- Line: 58; upvalues: u32 (val), Players (val)
    assert(a1, "props argument is missing")
    assert(a1.id, "props.id argument is missing")
    assert(a1.messageType, "props.messageType argument is missing")
    assert(a1.order, "props.order argument is missing")
    assert(a1.conversationId, "props.conversationId argument is missing")
    assert(a1.sent, "props.sent argument is missing")

    local v1 = u32.new(a1)
    v1.senderTargetId = tostring(Players.LocalPlayer.UserId)
    v1.senderType = u32.SenderTypes.User
    v1.moderated = false
    v1.failed = false
    v1.stableKey = v1.id

    return v1
end

function u32.fromChannelsApi(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: u32 (val), DateTime (val), GetFFlagEnableSocialCards (val), FFlagAppChatEnableAutotranslation (val)
    if not u32.DoRequiredFieldsPresentFromChannelsApi(a1) then
        return nil
    end

    local v1 = u32.new()
    v1.id = a1.id
    v1.read = true
    v1.sent = DateTime.fromIsoDate(a1.created_at)
    v1.conversationId = tostring(a2)
    v1.previousMessageId = a3
    v1.filteredForReceivers = false
    v1.content = a1.content
    v1.previewContent = a1.preview_content

    if a1.type == u32.SenderTypes.User then
        v1:serializeForUserMessage(a1)
    elseif a1.type == u32.SenderTypes.System then
        v1:serializeForSystemMessage(a1)
    end

    v1.cards = if not GetFFlagEnableSocialCards() then nil else a1.cards

    if GetFFlagEnableSocialCards() then
        v1.senderTargetId = tostring(a1.sender_user_id)
    end

    v1.stableKey = v1.id
    v1.isBadgeable = a1.is_badgeable
    v1.isPreviewable = a1.is_previewable

    if FFlagAppChatEnableAutotranslation then
        v1.contentToDisplay = a1.content_to_display
    end

    return v1
end

function u32:serializeForUserMessage(a2) -- Line: 118; upvalues: u32 (val), Logger (val)
    self.senderTargetId = tostring(a2.sender_user_id)
    self.senderType = u32.SenderTypes.User
    self.moderationType = a2.moderation_type
    self.repliesTo = u32.fromChannelsApi(a2.replies_to, nil, nil, true)

    if not a2.visibility then
        self.visibility = u32.VisibilityTypes.Invalid
        Logger:debug("Message visibility type is invalid for message id: " .. self.id)
    elseif a2.visibility == u32.VisibilityTypes.Visible then
        self.visibility = a2.visibility
    elseif a2.visibility ~= u32.VisibilityTypes.Hidden then
        self.visibility = u32.VisibilityTypes.Invalid
        Logger:debug("Message visibility type is invalid for message id: " .. self.id)
    else
        self.visibility = a2.visibility
    end

    self.messageType = u32.MessageTypes.PlainText
end

function u32:serializeForSystemMessage(a2) -- Line: 136; upvalues: u32 (val)
    self.senderType = u32.SenderTypes.System
    self.messageType = u32.MessageTypes.System
end

function u32.DoRequiredFieldsPresentFromChannelsApi(a1) -- Line: 142; upvalues: u32 (val)
    if not a1 then
        return false
    end

    if a1.type == u32.SenderTypes.User then
        return a1.id and a1.sender_user_id and a1.created_at
    end

    if a1.type == u32.SenderTypes.System then
        return a1.id and a1.created_at
    end

    return false
end

function u32.parseContentFromChannelsApi(a1, a2) -- Line: 156; upvalues: u32 (val)
    a1.messageType = u32.MessageTypes.PlainText
    a1.content = a2.content
end

function u32.fromSentChannelsApi(a1, a2, a3) -- Line: 162; upvalues: u32 (val), DateTime (val), Logger (val)
    if not u32.DoRequiredFieldsPresentForSentFromChannelsApi(a1) then
        return nil
    end

    local v1 = u32.new()
    v1.id = a1.messages[1].id
    v1.senderTargetId = tostring(a1.messages[1].sender_user_id)
    v1.senderType = u32.SenderTypes.User
    v1.read = true
    v1.sent = DateTime.fromIsoDate(a1.messages[1].created_at)
    v1.conversationId = tostring(a2)
    v1.previousMessageId = ""
    v1.moderationType = a1.messages[1].moderation_type
    v1.stableKey = a3 or v1.id
    v1.isBadgeable = a1.messages[1].is_badgeable
    v1.isPreviewable = a1.messages[1].is_previewable
    v1.filteredForReceivers = false
    v1.messageType = u32.MessageTypes.PlainText
    v1.content = a1.messages[1].content
    v1.repliesTo = u32.fromChannelsApi(a1.messages[1].replies_to, nil, nil, true)

    if not a1.visibility then
        v1.visibility = u32.VisibilityTypes.Visible
        Logger:debug("Message visibility type is invalid for message id: " .. v1.id)

        return v1
    end

    if a1.visibility ~= u32.VisibilityTypes.Visible
        and a1.visibility ~= u32.VisibilityTypes.Hidden then
        v1.visibility = u32.VisibilityTypes.Visible
        Logger:debug("Message visibility type is invalid for message id: " .. v1.id)

        return v1
    end

    v1.visibility = a1.visibility

    return v1
end

function u32.DoRequiredFieldsPresentForSentFromChannelsApi(a1) -- Line: 200
    local messages = a1

    if messages then
        messages = a1.messages

        if messages then
            messages = false

            if #a1.messages > 0 then
                messages = a1.messages[1].id and a1.messages[1].created_at
            end
        end
    end

    return messages
end

return u32