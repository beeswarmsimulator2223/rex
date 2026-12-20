-- Script path: game:GetService("Chat").ChatModules.MuteSpeaker
-- Decompile time: 12.78 ms

local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatModules = Chat:WaitForChild("ChatModules")
local u19 = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))
local u30 = require(ChatModules.Utility.DisplayNameHelpers)
local u35 = nil

pcall(function() -- Line: 9; upvalues: u35 (ref)
    u35 = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if u35 == nil then
    u35 = {}
end

if not u35.FormatMessageToSend or not u35.LocalizeFormattedMessage then
    function u35.FormatMessageToSend(a1, a2, a3) -- Line: 12
        return a3
    end
end

local ErrorMessageTextColor = ChatSettings.ErrorMessageTextColor or Color3.fromRGB(245, 50, 50)
local u51 = {ChatColor = ErrorMessageTextColor}

return function(a1) -- Line: 18; upvalues: ChatSettings (val), u30 (val), u35 (ref), u51 (val), u19 (val)
    local function GetSpeakerNameFromMessage(a1) -- Line: 20
        local v1
        local v2 = a1

        if string.sub(a1, 1, 1) == "\"" then
            v1 = string.find(a1, "\"", 2)

            if v1 then
                return (string.sub(a1, 2, v1 - 1))
            end

            return v2
        end

        v1 = string.match(a1, "^[^%s]+")

        if v1 then
            v2 = v1
        end

        return v2
    end

    local function DoMuteCommand(a1_2, a2, a3)
        -- Line: 36
        -- upvalues: a1 (val), ChatSettings (upval), u30 (upval), u35 (upval), u51 (upval)
        local v1
        local v2 = a2

        if string.sub(a2, 1, 1) ~= "\"" then
            v1 = string.match(a2, "^[^%s]+")

            if v1 then
                v2 = v1
            end
        else
            v1 = string.find(a2, "\"", 2)

            if v1 then
                v2 = string.sub(a2, 2, v1 - 1)
            end
        end

        local Speaker = a1:GetSpeaker(a1_2)

        if Speaker then
            local v3, v4, v5, v6

            if not ChatSettings.PlayerDisplayNamesEnabled then
                v5, v6 = u30.getUserNameFromChattedName(v2, a1_2, nil)
            else
                v5, v6 = u30.getUserNameFromChattedName(v2, a1_2, Speaker:GetNameForDisplay())
            end

            local Speaker_2 = a1:GetSpeaker(v5)

            if v6 == u30.CommandErrorCodes.ChattingToSelf then
                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_DoMuteCommand_CannotMuteSelf", "You cannot mute yourself."), a3, u51)
                return
            end

            if v4 == u30.CommandErrorCodes.NoMatches then
                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v2))), "RBX_NAME", (tostring(v3))), a3, u51)
                return
            end

            if v4 == u30.CommandErrorCodes.MultipleMatches then
                v6 = u30.getUsersWithDisplayNameString(v2, a1_2)
                Speaker:SendSystemMessage(u35:FormatMessageToSend("InGame.Chat.Response.DisplayNameMultipleMatches", "Warning: The following users have this display name: "), a3, u51)
                Speaker:SendSystemMessage(v6, a3, u51)

                return
            end

            if Speaker_2 then
                Speaker:AddMutedSpeaker(Speaker_2.Name)

                v6 = v3

                if ChatSettings.PlayerDisplayNamesEnabled then
                    v6 = Speaker_2:GetNameForDisplay()
                end

                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_ChatMain_SpeakerHasBeenMuted", string.format("Speaker '%s' has been muted.", v6), "RBX_NAME", v6), a3)
            end
        end
    end

    local function DoUnmuteCommand(a1_2, a2, a3)
        -- Line: 86
        -- upvalues: a1 (val), ChatSettings (upval), u30 (upval), u35 (upval), u51 (upval)
        local v1
        local v2 = a2

        if string.sub(a2, 1, 1) ~= "\"" then
            v1 = string.match(a2, "^[^%s]+")

            if v1 then
                v2 = v1
            end
        else
            v1 = string.find(a2, "\"", 2)

            if v1 then
                v2 = string.sub(a2, 2, v1 - 1)
            end
        end

        local Speaker = a1:GetSpeaker(a1_2)

        if Speaker then
            local v3, v4, v5, v6

            if not ChatSettings.PlayerDisplayNamesEnabled then
                v5, v6 = u30.getUserNameFromChattedName(v2, a1_2, nil)
            else
                v5, v6 = u30.getUserNameFromChattedName(v2, a1_2, Speaker:GetNameForDisplay())
            end

            local Speaker_2 = a1:GetSpeaker(v5)

            if v6 == u30.CommandErrorCodes.ChattingToSelf then
                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_DoMuteCommand_CannotMuteSelf", "You cannot mute yourself."), a3, u51)
                return
            end

            if v4 == u30.CommandErrorCodes.NoMatches then
                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(v3))), "RBX_NAME", (tostring(v3))), a3, u51)
                return
            end

            if v4 == u30.CommandErrorCodes.MultipleMatches then
                v6 = u30.getUsersWithDisplayNameString(v2, a1_2)
                Speaker:SendSystemMessage(u35:FormatMessageToSend("InGame.Chat.Response.DisplayNameMultipleMatches", "Warning: The following users have this display name: "), a3, u51)
                Speaker:SendSystemMessage(v6, a3, u51)

                return
            end

            if Speaker_2 then
                Speaker:RemoveMutedSpeaker(Speaker_2.Name)

                v6 = v3

                if ChatSettings.PlayerDisplayNamesEnabled then
                    v6 = Speaker_2:GetNameForDisplay()
                end

                Speaker:SendSystemMessage(u35:FormatMessageToSend("GameChat_ChatMain_SpeakerHasBeenUnMuted", string.format("Speaker '%s' has been unmuted.", v6), "RBX_NAME", v6), a3)
            end
        end
    end

    local StandardPriority = u19.StandardPriority

    a1:RegisterProcessCommandsFunction(
        "mute_commands",
        function(a1, a2, a3) -- Line: 139; upvalues: DoMuteCommand (val), DoUnmuteCommand (val)
            local v1 = false

            if string.sub(a2, 1, 6):lower() == "/mute " then
                DoMuteCommand(a1, string.sub(a2, 7), a3)
                return true
            end

            if string.sub(a2, 1, 8):lower() == "/unmute " then
                DoUnmuteCommand(a1, string.sub(a2, 9), a3)

                v1 = true
            end

            return v1
        end,
        StandardPriority
    )
end