-- Script path: game:GetService("Chat").ChatModules.PrivateMessaging
-- Decompile time: 20.22 ms

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatModules = Chat:WaitForChild("ChatModules")
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u34 = require(ChatModules.Utility.DisplayNameHelpers)
local u39 = nil

pcall(function() -- Line: 10; upvalues: u39 (ref)
    u39 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u39 == nil then
    u39 = {}
end

if not u39.FormatMessageToSend or not u39.LocalizeFormattedMessage then
    function u39.FormatMessageToSend(a1, a2, a3) -- Line: 13
        return a3
    end
end

local ErrorMessageTextColor = ChatSettings.ErrorMessageTextColor or Color3.fromRGB(245, 50, 50)
local u55 = {ChatColor = ErrorMessageTextColor}

local function GetWhisperChannelPrefix() -- Line: 19; upvalues: ChatConstants (val)
    if ChatConstants.WhisperChannelPrefix then
        return ChatConstants.WhisperChannelPrefix
    end

    return "To "
end

local function GetWhisperChannelId(a1) -- Line: 26; upvalues: ChatConstants (val)
    return (if not ChatConstants.WhisperChannelPrefix then
        "To "
    else
        ChatConstants.WhisperChannelPrefix)
        .. a1
end

return function(a1)
    -- Line: 30
    -- upvalues: RunService (val), Chat (val), ChatSettings (val), u34 (val), u39 (ref), u55 (val), ChatConstants (val)
    local function CanCommunicate(a1, a2) -- Line: 32; upvalues: RunService (upval), Chat (upval)
        if RunService:IsStudio() then
            return true
        end

        local Player = a1:GetPlayer()
        local Player_2 = a2:GetPlayer()

        if Player and Player_2 then
            local success, err = pcall(function() -- Line: 39; upvalues: Chat (upval), Player (val), Player_2 (val)
                return Chat:CanUsersChatAsync(Player.UserId, Player_2.UserId)
            end)
            return success and err
        end

        return false
    end

    local function DoWhisperCommand(a1_2, a2, a3)
        -- Line: 47
        -- upvalues: a1 (val), ChatSettings (upval), u34 (upval), u39 (upval), u55 (upval), ChatConstants (upval)
        -- upvalues: CanCommunicate (val)
        local v1, v2, v3, v4
        local Speaker = a1:GetSpeaker(a1_2)
        local v5 = a2
        local v6 = nil

        if string.sub(a2, 1, 1) ~= "\"" then
            v1 = string.match(a2, "^[^%s]+")

            if v1 then
                v6 = string.sub(a2, (string.len(v1)) + 2)
            end
        else
            v1 = string.find(a2, "\"", 2)

            if v1 then
                v5 = string.sub(a2, 2, v1 - 1)
                v6 = string.sub(a2, v1 + 2)
            end
        end

        if not ChatSettings.PlayerDisplayNamesEnabled or not ChatSettings.WhisperByDisplayNameEnabled then
            v3, v4 = u34.getUserNameFromChattedName(v5, a1_2, nil)
        else
            v3, v4 = u34.getUserNameFromChattedName(v5, a1_2, Speaker:GetNameForDisplay())
        end

        local Speaker_2 = a1:GetSpeaker(v3)

        if v4 == u34.CommandErrorCodes.ChattingToSelf then
            Speaker:SendSystemMessage(u39:FormatMessageToSend("GameChat_PrivateMessaging_CannotWhisperToSelf", "You cannot whisper to yourself."), a3, u55)
            return
        end

        if v2 == u34.CommandErrorCodes.NoMatches then
            Speaker:SendSystemMessage(u39:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v5))), "RBX_NAME", (tostring(v1))), a3, u55)
            return
        end

        if v2 == u34.CommandErrorCodes.MultipleMatches then
            v4 = u34.getUsersWithDisplayNameString(v5, a1_2)
            Speaker:SendSystemMessage(u39:FormatMessageToSend("InGame.Chat.Response.DisplayNameMultipleMatches", "Warning: The following users have this display name: "), a3, u55)
            Speaker:SendSystemMessage(v4, a3, u55)

            return
        end

        if Speaker_2 then
            local Channel = a1:GetChannel((if not ChatConstants.WhisperChannelPrefix then "To " else ChatConstants.WhisperChannelPrefix) .. v1)

            if Channel then
                if not CanCommunicate(Speaker, Speaker_2) then
                    Speaker:SendSystemMessage(u39:FormatMessageToSend("GameChat_PrivateMessaging_CannotChat", "You are not able to chat with this player."), a3, u55)
                    return
                end

                if not Speaker:IsInChannel(Channel.Name) then
                    Speaker:JoinChannel(Channel.Name)
                end

                if v6 and 0 < (string.len(v6)) then
                    Speaker:SayMessage(v6, Channel.Name)
                end

                Speaker:SetMainChannel(Channel.Name)

                return
            end

            Speaker:SendSystemMessage(u39:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v5))), "RBX_NAME", (tostring(v1))), a3, u55)
        end
    end

    local function PrivateMessageReplicationFunction(a1_2, a2, a3)
        -- Line: 138
        -- upvalues: a1 (val), ChatConstants (upval)
        local Speaker = a1:GetSpeaker(a1_2)
        local ExtraData = Speaker.ExtraData

        Speaker:SendMessage(a2, a3, a1_2, ExtraData)

        local v1 = a1:GetSpeaker((string.sub(a3, 4)))
        local v2 = (if not ChatConstants.WhisperChannelPrefix then
            "To "
        else
            ChatConstants.WhisperChannelPrefix)
            .. a1_2

        if v1 then
            if not v1:IsInChannel(v2) then
                v1:JoinChannel(v2)
            end

            v1:SendMessage(a2, v2, a1_2, ExtraData)
        end

        return true
    end

    local function PrivateMessageAddTypeFunction(a1, a2, a3) -- Line: 156; upvalues: ChatConstants (upval)
        if ChatConstants.MessageTypeWhisper then
            a2.MessageType = ChatConstants.MessageTypeWhisper
        end
    end

    local StandardPriority = ChatConstants.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "whisper_commands",
        function(a1, a2, a3) -- Line: 122; upvalues: DoWhisperCommand (val)
            local v1 = false

            if string.sub(a2, 1, 3):lower() == "/w " then
                DoWhisperCommand(a1, string.sub(a2, 4), a3)
                return true
            end

            if string.sub(a2, 1, 9):lower() == "/whisper " then
                DoWhisperCommand(a1, string.sub(a2, 10), a3)

                v1 = true
            end

            return v1
        end,
        StandardPriority
    )

    local function GetWhisperChanneNameColor() -- Line: 164; upvalues: ChatSettings (upval)
        if ChatSettings.WhisperChannelNameColor then
            return ChatSettings.WhisperChannelNameColor
        end

        return Color3.fromRGB(102, 14, 102)
    end

    a1.SpeakerAdded:connect(function(a1_2)
        -- Line: 171
        -- upvalues: a1 (val), ChatSettings (upval), ChatConstants (upval), u39 (upval)
        -- upvalues: PrivateMessageReplicationFunction (val), PrivateMessageAddTypeFunction (val)
        local Speaker = a1:GetSpeaker(a1_2)
        local v1 = if not ChatSettings.PlayerDisplayNamesEnabled or not Speaker:GetPlayer() then
            a1_2
        else
            (Speaker:GetNameForDisplay()) .. "(@" .. a1_2 .. ")"
        local v2 = (if not ChatConstants.WhisperChannelPrefix then
            "To "
        else
            ChatConstants.WhisperChannelPrefix)
            .. a1_2

        if a1:GetChannel(v2) then
            a1:RemoveChannel(v2)
        end

        local v3 = a1:AddChannel(v2)
        v3.Joinable = false
        v3.Leavable = true
        v3.AutoJoin = false
        v3.Private = true
        v3.WelcomeMessage = u39:FormatMessageToSend("GameChat_PrivateMessaging_NowChattingWith", "You are now privately chatting with " .. v1 .. ".", "RBX_NAME", (tostring(v1)))
        local WhisperChannelNameColor = if not ChatSettings.WhisperChannelNameColor then
            Color3.fromRGB(102, 14, 102)
        else
            ChatSettings.WhisperChannelNameColor
        v3.ChannelNameColor = WhisperChannelNameColor

        v3:RegisterProcessCommandsFunction("replication_function", PrivateMessageReplicationFunction, ChatConstants.LowPriority)
        v3:RegisterFilterMessageFunction("message_type_function", PrivateMessageAddTypeFunction)
    end)

    a1.SpeakerRemoved:connect(function(a1_2) -- Line: 203; upvalues: ChatConstants (upval), a1 (val)
        local v1 = (if not ChatConstants.WhisperChannelPrefix then
            "To "
        else
            ChatConstants.WhisperChannelPrefix)
            .. a1_2

        if a1:GetChannel(v1) then
            a1:RemoveChannel(v1)
        end
    end)
end