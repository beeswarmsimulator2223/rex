-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.ChatCommandsTeller
-- Decompile time: 2.45 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local u25 = nil

pcall(function() -- Line: 13; upvalues: u25 (ref)
    u25 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u25 == nil then
    u25 = {}
end

if not u25.FormatMessageToSend or not u25.LocalizeFormattedMessage then
    function u25.FormatMessageToSend(a1, a2, a3) -- Line: 17
        return a3
    end
end

return function(a1) -- Line: 20; upvalues: ChatSettings (val), u25 (ref), ChatConstants (val)
    local function ShowJoinAndLeaveCommands() -- Line: 22; upvalues: ChatSettings (upval)
        if ChatSettings.ShowJoinAndLeaveHelpText ~= nil then
            return ChatSettings.ShowJoinAndLeaveHelpText
        end

        return false
    end

    local StandardPriority = ChatConstants.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "chat_commands_inquiry",
        function(a1_2, a2, a3) -- Line: 29; upvalues: a1 (val), u25 (upval), ChatSettings (upval)
            if a2:lower() ~= "/?" and a2:lower() ~= "/help" then
                return false
            end

            local Speaker = a1:GetSpeaker(a1_2)
            Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_Desc", "These are the basic chat commands."), a3)

            if ChatSettings.AllowMeCommand then
                Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_MeCommand", "/me <text> : roleplaying command for doing actions."), a3)
            end

            Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_SwitchChannelCommand", "/c <channel> : switch channel menu tabs."), a3)

            if if ChatSettings.ShowJoinAndLeaveHelpText == nil then
                false
            else
                ChatSettings.ShowJoinAndLeaveHelpText then
                Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_JoinChannelCommand", "/join <channel> or /j <channel> : join channel."), a3)
                Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_LeaveChannelCommand", "/leave <channel> or /l <channel> : leave channel. (leaves current if none specified)"), a3)
            end

            Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_WhisperCommand", "/whisper <speaker> or /w <speaker> : open private message channel with speaker."), a3)
            Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_MuteCommand", "/mute <speaker> : mute a speaker."), a3)
            Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_UnMuteCommand", "/unmute <speaker> : unmute a speaker."), a3)

            local Player = Speaker:GetPlayer()

            if Player and Player.Team then
                Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_ChatCommandsTeller_TeamCommand", "/team <message> or /t <message> : send a team chat to players on your team."), a3)
            end

            return true
        end,
        StandardPriority
    )

    if ChatSettings.GeneralChannelName then
        local Channel = a1:GetChannel(ChatSettings.GeneralChannelName)

        if Channel then
            Channel.WelcomeMessage = u25:FormatMessageToSend("GameChat_ChatCommandsTeller_AllChannelWelcomeMessage", "Chat '/?' or '/help' for a list of chat commands.")
        end
    end
end