-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.TeamChat
-- Decompile time: 6.85 ms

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
    function u25.FormatMessageToSend(a1, a2, a3) -- Line: 16
        return a3
    end
end

local ErrorMessageTextColor = ChatSettings.ErrorMessageTextColor or Color3.fromRGB(245, 50, 50)
local u40 = {ChatColor = ErrorMessageTextColor}

return function(a1) -- Line: 22; upvalues: u25 (ref), ChatConstants (val), u40 (val), ChatSettings (val)
    local Players = game:GetService("Players")
    local u9 = a1:AddChannel("Team")
    u9.WelcomeMessage = u25:FormatMessageToSend("GameChat_TeamChat_WelcomeMessage", "This is a private channel between you and your team members.")
    u9.Joinable = false
    u9.Leavable = false
    u9.AutoJoin = false
    u9.Private = true
    local LowPriority = ChatConstants.LowPriority

    u9:RegisterProcessCommandsFunction(
        "replication_function",
        function(a1_2, a2, a3) -- Line: 33; upvalues: a1 (val)
            local Speaker = a1:GetSpeaker(a1_2)
            local Channel = a1:GetChannel(a3)

            if Speaker and Channel then
                local Player = Speaker:GetPlayer()

                if Player then
                    local Player_2, Speaker_2

                    for k, v in pairs(Channel:GetSpeakerList()) do
                        Speaker_2 = a1:GetSpeaker(v)

                        if Speaker_2 then
                            Player_2 = Speaker_2:GetPlayer()

                            if Player_2 and Player.Team == Player_2.Team then
                                Speaker_2:SendMessage(
                                    a2,
                                    a3,
                                    a1_2,
                                    {
                                        NameColor = Player.TeamColor.Color,
                                        ChatColor = Player.TeamColor.Color,
                                        ChannelColor = Player.TeamColor.Color,
                                    }
                                )
                            end
                        end
                    end
                end
            end

            return true
        end,
        LowPriority
    )

    local function DoTeamCommand(a1_2, a2, a3) -- Line: 70; upvalues: a1 (val), u25 (upval), u40 (upval)
        if a2 == nil then
            a2 = ""
        end

        local Speaker = a1:GetSpeaker(a1_2)

        if Speaker then
            local Player = Speaker:GetPlayer()

            if Player then
                if Player.Team == nil then
                    Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_TeamChat_CannotTeamChatIfNotInTeam", "You cannot team chat if you are not on a team!"), a3, u40)
                    return
                end

                local Channel = a1:GetChannel("Team")

                if Channel then
                    if not Speaker:IsInChannel(Channel.Name) then
                        Speaker:JoinChannel(Channel.Name)
                    end

                    if a2 and 0 < (string.len(a2)) then
                        Speaker:SayMessage(a2, Channel.Name)
                    end

                    Speaker:SetMainChannel(Channel.Name)
                end
            end
        end
    end

    local StandardPriority = ChatConstants.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "team_commands",
        function(a1, a2, a3) -- Line: 99; upvalues: DoTeamCommand (val)
            local v1 = false

            if a2 == nil then
                error("Message is nil")
            end

            if a3 == "Team" then
                return false
            end

            if string.sub(a2, 1, 6):lower() ~= "/team " and a2:lower() ~= "/team" then
                if string.sub(a2, 1, 3):lower() ~= "/t " and a2:lower() ~= "/t" then
                    if string.sub(a2, 1, 2):lower() == "% " or a2:lower() == "%" then
                        DoTeamCommand(a1, string.sub(a2, 3), a3)

                        v1 = true
                    end

                    return v1
                end

                DoTeamCommand(a1, string.sub(a2, 4), a3)

                return true
            end

            DoTeamCommand(a1, string.sub(a2, 7), a3)

            return true
        end,
        StandardPriority
    )

    local function GetDefaultChannelNameColor() -- Line: 126; upvalues: ChatSettings (upval)
        if ChatSettings.DefaultChannelNameColor then
            return ChatSettings.DefaultChannelNameColor
        end

        return Color3.fromRGB(35, 76, 142)
    end

    local function PutSpeakerInCorrectTeamChatState(a1, a2)
        -- Line: 133
        -- upvalues: u9 (val), GetDefaultChannelNameColor (val)
        if not a2.Neutral and a2.Team ~= nil then
            if not a2.Neutral and a2.Team then
                a1:UpdateChannelNameColor(u9.Name, a2.Team.TeamColor.Color)

                if not a1:IsInChannel(u9.Name) then
                    a1:JoinChannel(u9.Name)
                end
            end

            return
        end

        a1:UpdateChannelNameColor(u9.Name, (GetDefaultChannelNameColor()))

        if not a1:IsInChannel(u9.Name) then
            return
        end

        a1:LeaveChannel(u9.Name)
    end

    a1.SpeakerAdded:connect(function(a1_2) -- Line: 149; upvalues: a1 (val), PutSpeakerInCorrectTeamChatState (val)
        local Speaker = a1:GetSpeaker(a1_2)

        if Speaker then
            local Player = Speaker:GetPlayer()

            if Player then
                PutSpeakerInCorrectTeamChatState(Speaker, Player)
            end
        end
    end)

    local u44 = {}
    Players.PlayerAdded:connect(function(a1_2)
        -- Line: 160
        -- upvalues: a1 (val), PutSpeakerInCorrectTeamChatState (val), u9 (val), u25 (upval), u44 (val)
        u44[a1_2] = (a1_2.Changed:connect(function(a1_3)
            -- Line: 161
            -- upvalues: a1 (upval), a1_2 (val), PutSpeakerInCorrectTeamChatState (upval), u9 (upval), u25 (upval)
            local Speaker = a1:GetSpeaker(a1_2.Name)

            if Speaker then
                if a1_3 == "Neutral" then
                    PutSpeakerInCorrectTeamChatState(Speaker, a1_2)
                    return
                end

                if a1_3 == "Team" then
                    PutSpeakerInCorrectTeamChatState(Speaker, a1_2)

                    if Speaker:IsInChannel(u9.Name) then
                        Speaker:SendSystemMessage(u25:FormatMessageToSend("GameChat_TeamChat_NowInTeam", string.format("You are now on the '%s' team.", a1_2.Team.Name), "RBX_NAME", a1_2.Team.Name), u9.Name)
                    end
                end
            end
        end))
    end)

    Players.PlayerRemoving:connect(function(a1) -- Line: 182; upvalues: u44 (val)
        local v1 = u44[a1]

        if v1 then
            v1:Disconnect()
        end

        u44[a1] = nil
    end)
end