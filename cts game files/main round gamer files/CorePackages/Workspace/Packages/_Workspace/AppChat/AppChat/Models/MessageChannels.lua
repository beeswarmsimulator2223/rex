-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.MessageChannels
-- Decompile time: 3.18 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.AppChatNetworking)

local MessageModel = require(script.Parent.MessageModel)
local DateTime = (require(Parent.Time)).DateTime

return {
    responseUser = function(a1) -- Line: 13; upvalues: MessageModel (val), DateTime (val); types: a1: table
        local v1 = {
            id = if not a1.id then "message-id" else a1.id,
            type = MessageModel.SenderTypes.User,
            sender_user_id = if not a1.sender_user_id then 1 else a1.sender_user_id,
        }
        local sent = if not a1.sent then
            DateTime.fromIsoDate("2021-01-01T00:00:00Z")
        else
            a1.sent
        v1.sent = sent
        v1.content = if not a1.content then "message-content" else a1.content
        local created_at = if not a1.created_at then
            DateTime.fromIsoDate("2021-01-01T00:00:00Z")
        else
            a1.created_at
        v1.created_at = created_at
        v1.moderation_type = if not a1.moderation_type then "trusted_comms" else a1.moderation_type
        v1.is_previewable = if a1.is_previewable == nil then false else a1.is_previewable
        v1.is_badgeable = if a1.is_badgeable == nil then false else a1.is_badgeable

        return v1
    end,
    responseSystem = function(a1) -- Line: 40; types: a1: table
        return {
            type = "system",
            id = if not a1.id then "message-id" else a1.id,
            sent = if not a1.sent then "2021-01-01T00:00:00Z" else a1.sent,
            content = if not a1.content then "message-content" else a1.content,
            created_at = if not a1.created_at then "2021-01-01T00:00:00Z" else a1.created_at,
        }
    end,
}