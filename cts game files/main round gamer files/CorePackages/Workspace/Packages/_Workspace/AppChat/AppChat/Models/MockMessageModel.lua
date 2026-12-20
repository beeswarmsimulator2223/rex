-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.MockMessageModel
-- Decompile time: 4.15 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local DateTime = require(Parent.Time).DateTime
local GenerateStringId = require(Parent.AppCommonLib).GenerateStringId
local MessageModel = require(script.Parent.MessageModel)
local v1 = {
    mock = function(a1) -- Line: 11; upvalues: MessageModel (val), GenerateStringId (val), DateTime (val)
        local v1 = MessageModel.new()
        v1.id = GenerateStringId()
        v1.senderTargetId = GenerateStringId()
        v1.conversationId = GenerateStringId()
        v1.senderType = MessageModel.SenderTypes.User
        v1.content = "MESSAGE CONTENT"
        v1.messageType = MessageModel.MessageTypes.PlainText
        v1.read = false
        v1.sent = DateTime.now()
        v1.previousMessageId = nil
        v1.filteredForReceivers = false

        if a1 ~= nil then
            for k, v in pairs(a1) do
                v1[k] = v
            end
        end

        return v1
    end,
}
local v2 = {__index = MessageModel}

setmetatable(v1, v2)

return v1