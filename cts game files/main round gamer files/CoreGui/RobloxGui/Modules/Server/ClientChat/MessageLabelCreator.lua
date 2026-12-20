-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.MessageLabelCreator
-- Decompile time: 6.04 ms

local v1 = {}
local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local MessageCreatorModules = ClientChatModules:WaitForChild("MessageCreatorModules")
local Util = require(MessageCreatorModules:WaitForChild("Util"))
local Parent = script.Parent

require(ClientChatModules:WaitForChild("ChatSettings"))

local ObjectPool = require(Parent:WaitForChild("ObjectPool"))
require(Parent:WaitForChild("MessageSender"))

local u40 = {}
u40.__index = u40

function mergeProps(a1, a2) -- Line: 26
    if not a1 then
        return
    end

    for k, v in pairs(a1) do
        a2[k] = v
    end
end

function ReturnToObjectPoolRecursive(self, a2) -- Line: 33
    local Children = self:GetChildren()
    local v1 = #Children

    for i = 1, v1 do
        ReturnToObjectPoolRecursive(Children[i], a2)
    end

    self.Parent = nil
    a2:ReturnInstance(self)
end

function GetMessageCreators() -- Line: 42; upvalues: MessageCreatorModules (val), Util (val)
    local v1, v2
    local v3 = {}
    local Children = MessageCreatorModules:GetChildren()
    local v4 = #Children

    for i = 1, v4 do
        if Children[i]:IsA("ModuleScript") and Children[i].Name ~= "Util" then
            v1 = require(Children[i])
            v2 = v1[Util.KEY_MESSAGE_TYPE]
            v3[v2] = v1[Util.KEY_CREATOR_FUNCTION]
        end
    end

    return v3
end

function u40:WrapIntoMessageObject(a2, a3) -- Line: 56; upvalues: Util (val)
    local v1 = a3[Util.KEY_BASE_FRAME]
    local v2 = nil

    if Util.KEY_BASE_MESSAGE then
        v2 = a3[Util.KEY_BASE_MESSAGE]
    end

    local v3 = a3[Util.KEY_UPDATE_TEXT_FUNC]
    local v4 = a3[Util.KEY_GET_HEIGHT]
    local v5 = a3[Util.KEY_FADE_IN]
    local v6 = a3[Util.KEY_FADE_OUT]
    local v7 = a3[Util.KEY_UPDATE_ANIMATION]

    return {
        ID = a2.ID,
        BaseFrame = v1,
        BaseMessage = v2,
        UpdateTextFunction = v3
            or function() -- Line: 73
                warn("NO MESSAGE RESIZE FUNCTION")
            end,
        GetHeightFunction = v4,
        FadeInFunction = v5,
        FadeOutFunction = v6,
        UpdateAnimFunction = v7,
        ObjectPool = self.ObjectPool,
        Destroyed = false,
        Destroy = function(a1) -- Line: 81
            ReturnToObjectPoolRecursive(a1.BaseFrame, a1.ObjectPool)

            a1.Destroyed = true
        end,
    }
end

function u40.CreateMessageLabel_Chat(a1, a2, a3, a4) -- Line: 89; upvalues: Chat (val)
    local v1
    a2.Channel = a3
    local u4 = nil

    pcall(function() -- Line: 92; upvalues: u4 (ref), Chat (upval), a2 (val)
        u4 = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnClientFormattingMessage, a2)
    end)

    local ExtraData = a2.ExtraData or {}
    a2.ExtraData = ExtraData

    mergeProps(u4, a2.ExtraData)

    local MessageType = a2.MessageType

    if a1.MessageCreators[MessageType] then
        v1 = a1.MessageCreators[MessageType](a2, a3, a4)

        if v1 then
            return (a1:WrapIntoMessageObject(a2, v1))
        end

        return
    end

    if not a1.DefaultCreatorType then
        error("No message creator available for message type: " .. MessageType)
        return
    end

    v1 = a1.MessageCreators[a1.DefaultCreatorType](a2, a3, a4)

    if v1 then
        return (a1:WrapIntoMessageObject(a2, v1))
    end
end

function u40.CreateMessageLabel(a1, a2, a3) -- Line: 114; upvalues: Chat (val)
    local v1
    a2.Channel = a3
    local u3 = nil

    pcall(function() -- Line: 118; upvalues: u3 (ref), Chat (upval), a2 (val)
        u3 = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnClientFormattingMessage, a2)
    end)

    local ExtraData = a2.ExtraData or {}
    a2.ExtraData = ExtraData

    mergeProps(u3, a2.ExtraData)

    local MessageType = a2.MessageType

    if a1.MessageCreators[MessageType] then
        v1 = a1.MessageCreators[MessageType](a2, a3)

        if v1 then
            return (a1:WrapIntoMessageObject(a2, v1))
        end

        return
    end

    if not a1.DefaultCreatorType then
        error("No message creator available for message type: " .. MessageType)
        return
    end

    v1 = a1.MessageCreators[a1.DefaultCreatorType](a2, a3)

    if v1 then
        return (a1:WrapIntoMessageObject(a2, v1))
    end
end

function v1.new() -- Line: 143; upvalues: u40 (val), ObjectPool (val), Util (val)
    local v1 = setmetatable(
        {},
        u40
    )
    v1.ObjectPool = ObjectPool.new(50)
    v1.MessageCreators = GetMessageCreators()
    v1.DefaultCreatorType = Util.DEFAULT_MESSAGE_CREATOR

    Util:RegisterObjectPool(v1.ObjectPool)

    return v1
end

function v1.GetStringTextBounds(a1, a2, a3, a4, a5) -- Line: 155; upvalues: Util (val)
    return Util:GetStringTextBounds(a2, a3, a4, a5)
end

return v1