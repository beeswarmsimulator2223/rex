-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.PrivateMessaging
-- Decompile time: 9.88 ms

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatModules = Chat:WaitForChild("ChatModules")
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local DisplayNameHelpers = require(ChatModules.Utility.DisplayNameHelpers)
local u43 = nil

pcall(function() -- Line: 17; upvalues: u43 (ref)
    u43 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u43 == nil then
    u43 = {}
end

if not u43.FormatMessageToSend or not u43.LocalizeFormattedMessage then
    function u43.FormatMessageToSend(a1, a2, a3) -- Line: 20
        return a3
    end
end

local ErrorMessageTextColor = ChatSettings.ErrorMessageTextColor or Color3.fromRGB(245, 50, 50)
local u58 = {ChatColor = ErrorMessageTextColor}
local u65 = false
local success_2, err = pcall(function() -- Line: 27
    return UserSettings():IsUserFeatureEnabled("UserUseNewDirectChatAPI")
end)

if success_2 then
    u65 = err
end

local function GetWhisperChannelPrefix() -- Line: 35; upvalues: ChatConstants (val)
    if ChatConstants.WhisperChannelPrefix then
        return ChatConstants.WhisperChannelPrefix
    end

    return "To "
end

local function GetWhisperChannelId(a1) -- Line: 42; upvalues: ChatConstants (val)
    return (if not ChatConstants.WhisperChannelPrefix then
        "To "
    else
        ChatConstants.WhisperChannelPrefix)
        .. a1
end

return function(a1)
    -- Line: 46
    -- upvalues: RunService (val), u65 (ref), TextChatService (val), Chat (val), ChatSettings (val)
    -- upvalues: DisplayNameHelpers (val), u43 (ref), u58 (val), ChatConstants (val)
    local function CanCommunicate(a1, a2)
        -- Line: 48
        -- upvalues: RunService (upval), u65 (upval), TextChatService (upval), Chat (upval)
        if RunService:IsStudio() then
            return true
        end

        local Player = a1:GetPlayer()
        local Player_2 = a2:GetPlayer()

        if Player and Player_2 then
            if u65 then
                local success, err = pcall(function()
                    -- Line: 56
                    -- upvalues: TextChatService (upval), Player (val), Player_2 (val)
                    return TextChatService:CanUsersDirectChatAsync(
                        Player.UserId,
                        {Player_2.UserId}
                    )
                end)
                return success and #err > 0
            end

            local success_2, err_2 = pcall(function()
                -- Line: 61
                -- upvalues: Chat (upval), Player (val), Player_2 (val)
                return Chat:CanUsersChatAsync(Player.UserId, Player_2.UserId)
            end)

            return success_2 and err_2
        end

        return false
    end

    local function DoWhisperCommand(a1_2, a2, a3)
        -- Line: 70
        -- upvalues: a1 (val), ChatSettings (upval), DisplayNameHelpers (upval), u43 (upval), u58 (upval)
        -- upvalues: ChatConstants (upval), CanCommunicate (val)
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
            v3, v4 = DisplayNameHelpers.getUserNameFromChattedName(v5, a1_2, nil)
        else
            v3, v4 = DisplayNameHelpers.getUserNameFromChattedName(v5, a1_2, Speaker:GetNameForDisplay())
        end

        local Speaker_2 = a1:GetSpeaker(v3)

        if v4 == DisplayNameHelpers.CommandErrorCodes.ChattingToSelf then
            Speaker:SendSystemMessage(u43:FormatMessageToSend("GameChat_PrivateMessaging_CannotWhisperToSelf", "You cannot whisper to yourself."), a3, u58)
            return
        end

        if v2 == DisplayNameHelpers.CommandErrorCodes.NoMatches then
            Speaker:SendSystemMessage(u43:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v5))), "RBX_NAME", (tostring(v1))), a3, u58)
            return
        end

        if v2 == DisplayNameHelpers.CommandErrorCodes.MultipleMatches then
            v4 = DisplayNameHelpers.getUsersWithDisplayNameString(v5, a1_2)
            Speaker:SendSystemMessage(u43:FormatMessageToSend("InGame.Chat.Response.DisplayNameMultipleMatches", "Warning: The following users have this display name: "), a3, u58)
            Speaker:SendSystemMessage(v4, a3, u58)

            return
        end

        if Speaker_2 then
            local Channel = a1:GetChannel((if not ChatConstants.WhisperChannelPrefix then "To " else ChatConstants.WhisperChannelPrefix) .. v1)

            if Channel then
                if not CanCommunicate(Speaker, Speaker_2) then
                    Speaker:SendSystemMessage(u43:FormatMessageToSend("GameChat_PrivateMessaging_CannotChat", "You are not able to chat with this player."), a3, u58)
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

            Speaker:SendSystemMessage(u43:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v5))), "RBX_NAME", (tostring(v1))), a3, u58)
        end
    end

    local function PrivateMessageReplicationFunction(a1_2, a2, a3)
        -- Line: 163
        -- upvalues: a1 (val), ChatConstants (upval)
        local Speaker = a1:GetSpeaker(a1_2)
        local ExtraData = Speaker.ExtraData

        Speaker:SendMessage(a2, a3, a1_2, ExtraData)

        local Speaker_2 = a1:GetSpeaker((string.sub(a3, 4)))
        local v1 = (if not ChatConstants.WhisperChannelPrefix then
            "To "
        else
            ChatConstants.WhisperChannelPrefix)
            .. a1_2

        if Speaker_2 then
            if not Speaker_2:IsInChannel(v1) then
                Speaker_2:JoinChannel(v1)
            end

            Speaker_2:SendMessage(a2, v1, a1_2, ExtraData)
        end

        return true
    end

    local function PrivateMessageAddTypeFunction(a1, a2, a3) -- Line: 181; upvalues: ChatConstants (upval)
        if ChatConstants.MessageTypeWhisper then
            a2.MessageType = ChatConstants.MessageTypeWhisper
        end
    end

    local StandardPriority = ChatConstants.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "whisper_commands",
        function(a1, a2, a3) -- Line: 147; upvalues: DoWhisperCommand (val)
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

    local function GetWhisperChanneNameColor() -- Line: 189; upvalues: ChatSettings (upval)
        if ChatSettings.WhisperChannelNameColor then
            return ChatSettings.WhisperChannelNameColor
        end

        return Color3.fromRGB(102, 14, 102)
    end

    a1.SpeakerAdded:connect(function(a1_2)
        -- Line: 196
        -- upvalues: a1 (val), ChatSettings (upval), ChatConstants (upval), u43 (upval)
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
        v3.WelcomeMessage = u43:FormatMessageToSend("GameChat_PrivateMessaging_NowChattingWith", "You are now privately chatting with " .. v1 .. ".", "RBX_NAME", (tostring(v1)))
        local WhisperChannelNameColor = if not ChatSettings.WhisperChannelNameColor then
            Color3.fromRGB(102, 14, 102)
        else
            ChatSettings.WhisperChannelNameColor
        v3.ChannelNameColor = WhisperChannelNameColor

        v3:RegisterProcessCommandsFunction("replication_function", PrivateMessageReplicationFunction, ChatConstants.LowPriority)
        v3:RegisterFilterMessageFunction("message_type_function", PrivateMessageAddTypeFunction)
    end)

    a1.SpeakerRemoved:connect(function(a1_2) -- Line: 228; upvalues: ChatConstants (upval), a1 (val)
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