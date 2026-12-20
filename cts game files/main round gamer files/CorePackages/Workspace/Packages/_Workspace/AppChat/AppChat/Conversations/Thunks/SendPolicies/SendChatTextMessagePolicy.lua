-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.SendPolicies.SendChatTextMessagePolicy
-- Decompile time: 2.11 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local u16 = (require(AppChat.Logger)):new(script.Name)
local MessageModel = require(AppChat.Models.MessageModel)
local SendChatMessagePolicy = require(script.Parent.SendChatMessagePolicy)
local v1 = setmetatable(
    {},
    SendChatMessagePolicy
)
v1.__index = v1

function v1.new(a1, a2, a3, a4, a5) -- Line: 13; upvalues: u16 (val), SendChatMessagePolicy (val)
    u16:info("New policy constructed for conversationId: {} messageText: {}, replyingToId: {}", a2, a3, if not a4 then nil else a4.id)

    local v1 = SendChatMessagePolicy:new(a2, a4)
    setmetatable(v1, a1)

    v1.messageText = a3
    v1.decorators = a5

    return v1
end

function v1.sendMessage(a1, a2) -- Line: 31; upvalues: u16 (val), AppChatNetworking (val)
    u16:info("sendMessage - conversationId: {} messageText: {}, replyingToId: {}", a1.conversationId, a1.messageText, if not a1.replyingToMessage then nil else a1.replyingToMessage.id)
    return AppChatNetworking.http.SendChatTextMessage(nil, a1.conversationId, a1.messageText, if not a1.replyingToMessage then nil else a1.replyingToMessage.id)
end

function v1.sendingMessagePayload(a1) -- Line: 47; upvalues: MessageModel (val)
    return {messageType = MessageModel.MessageTypes.PlainText, content = a1.messageText}
end

return v1