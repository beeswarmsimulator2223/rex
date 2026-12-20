-- Script path: game:GetService("Chat").ChatModules.ChatCommandsTeller
-- Decompile time: 3.30 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local u15 = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local u26 = nil

pcall(function() -- Line: 7; upvalues: u26 (ref)
    u26 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u26 == nil then
    u26 = {}
end

if not u26.FormatMessageToSend or not u26.LocalizeFormattedMessage then
    function u26.FormatMessageToSend(a1, a2, a3) -- Line: 11
        return a3
    end
end

return function(a1) -- Line: 14; upvalues: u15 (val), u26 (ref), ChatConstants (val)
    local function ShowJoinAndLeaveCommands() -- Line: 16; upvalues: u15 (upval)
        if u15.ShowJoinAndLeaveHelpText ~= nil then
            return u15.ShowJoinAndLeaveHelpText
        end

        return false
    end

    local StandardPriority = ChatConstants.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "chat_commands_inquiry",
        function(a1_2, a2, a3) -- Line: 23; upvalues: a1 (val), u26 (upval), u15 (upval)
            if a2:lower() ~= "/?" and a2:lower() ~= "/help" then
                return false
            end

            local Speaker = a1:GetSpeaker(a1_2)
            Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_Desc", "These are the basic chat commands."), a3)

            if u15.AllowMeCommand then
                Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_MeCommand", "/me <text> : roleplaying command for doing actions."), a3)
            end

            Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_SwitchChannelCommand", "/c <channel> : switch channel menu tabs."), a3)

            if if u15.ShowJoinAndLeaveHelpText == nil then false else u15.ShowJoinAndLeaveHelpText then
                Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_JoinChannelCommand", "/join <channel> or /j <channel> : join channel."), a3)
                Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_LeaveChannelCommand", "/leave <channel> or /l <channel> : leave channel. (leaves current if none specified)"), a3)
            end

            Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_WhisperCommand", "/whisper <speaker> or /w <speaker> : open private message channel with speaker."), a3)
            Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_MuteCommand", "/mute <speaker> : mute a speaker."), a3)
            Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_UnMuteCommand", "/unmute <speaker> : unmute a speaker."), a3)

            local Player = Speaker:GetPlayer()

            if Player and Player.Team then
                Speaker:SendSystemMessage(u26:FormatMessageToSend("GameChat_ChatCommandsTeller_TeamCommand", "/team <message> or /t <message> : send a team chat to players on your team."), a3)
            end

            return true
        end,
        StandardPriority
    )

    if u15.GeneralChannelName then
        local Channel = a1:GetChannel(u15.GeneralChannelName)

        if Channel then
            Channel.WelcomeMessage = u26:FormatMessageToSend("GameChat_ChatCommandsTeller_AllChannelWelcomeMessage", "Chat '/?' or '/help' for a list of chat commands.")
        end
    end
end