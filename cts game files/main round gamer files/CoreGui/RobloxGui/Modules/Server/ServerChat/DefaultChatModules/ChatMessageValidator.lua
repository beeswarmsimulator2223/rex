-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.ChatMessageValidator
-- Decompile time: 5.11 ms

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local u30 = nil

pcall(function() -- Line: 14; upvalues: u30 (ref)
    u30 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u30 == nil then
    u30 = {}
end

if not u30.FormatMessageToSend or not u30.LocalizeFormattedMessage then
    function u30.FormatMessageToSend(a1, a2, a3) -- Line: 17
        return a3
    end
end

local DisallowedWhiteSpace = {"\n", "\r", "\t", "\011", "\012"}

if ChatSettings.DisallowedWhiteSpace then
    DisallowedWhiteSpace = ChatSettings.DisallowedWhiteSpace
end

local function isMessageValidServer(a1) -- Line: 27; upvalues: ChatSettings (val)
    local v1 = a1:len()

    if ChatSettings.MaximumMessageLength * 6 < v1
        or utf8.len(a1) == nil
        or ChatSettings.MaximumMessageLength < (utf8.len(utf8.nfcnormalize(a1))) then
        return false
    end

    return true
end

local function CanUserChat(a1) -- Line: 47; upvalues: RunService (val), Chat (val)
    if RunService:IsStudio() then
        return true
    end

    local success, err = pcall(function() -- Line: 51; upvalues: Chat (upval), a1 (val)
        return Chat:CanUserChatAsync(a1.UserId)
    end)

    return success and err
end

return function(a1)
    -- Line: 57
    -- upvalues: RunService (val), Chat (val), u30 (ref), isMessageValidServer (val), DisallowedWhiteSpace (ref)
    -- upvalues: ChatConstants (val)
    local VeryHighPriority = ChatConstants.VeryHighPriority
    a1:RegisterProcessCommandsFunction(
        "message_validation",
        function(a1_2, a2, a3)
            -- Line: 58
            -- upvalues: a1 (val), RunService (upval), Chat (upval), u30 (upval), isMessageValidServer (upval)
            -- upvalues: DisallowedWhiteSpace (upval)
            local v1
            local Speaker = a1:GetSpeaker(a1_2)
            local Player = Speaker:GetPlayer()

            if not Speaker or not Player then
                return false
            end

            if not RunService:IsStudio() and Player.UserId < 1 then
                return true
            end

            if not RunService:IsStudio() then
                local success, err = pcall(function() -- Line: 51; upvalues: Chat (upval), Player (val)
                    return Chat:CanUserChatAsync(Player.UserId)
                end)
                v1 = success and err
            else
                v1 = true
            end

            if not v1 then
                Speaker:SendSystemMessage(u30:FormatMessageToSend("GameChat_ChatMessageValidator_SettingsError", "Your chat settings prevent you from sending messages."), a3)
                return true
            end

            if not isMessageValidServer(a2) then
                Speaker:SendSystemMessage(u30:FormatMessageToSend("GameChat_ChatMessageValidator_MaxLengthError", "Your message exceeds the maximum message length."), a3)
                return true
            end

            for k, v in pairs(DisallowedWhiteSpace) do
                if a2:find(v) then
                    Speaker:SendSystemMessage(u30:FormatMessageToSend("GameChat_ChatMessageValidator_WhitespaceError", "Your message contains whitespace that is not allowed."), a3)
                    return true
                end
            end

            return false
        end,
        VeryHighPriority
    )
end