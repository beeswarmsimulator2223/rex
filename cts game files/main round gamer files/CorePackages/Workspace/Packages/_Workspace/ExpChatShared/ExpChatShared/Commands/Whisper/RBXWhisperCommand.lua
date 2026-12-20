-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.Whisper.RBXWhisperCommand
-- Decompile time: 4.94 ms

local TextChatService = game:GetService("TextChatService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local Dictionary = require(Parent.llama).Dictionary
local u26 = require(ExpChatShared.Logger):new("ExpChat/Command/Whisper")
local Actions = ExpChatShared.Actions
local ChatInputBarActivatedWhisperMode = require(Actions.ChatInputBarActivatedWhisperMode)
local Commands = script:FindFirstAncestor("Commands")
local getAutocompletePlayersFromString = require(Commands.getAutocompletePlayersFromString)
local getNameFromWhisper = require(Commands.Whisper.getNameFromWhisper)

require(Commands.types)

return {
    name = script.Name,
    alias = {"/whisper", "/w"},
    clientRun = function(a1, a2, a3)
        -- Line: 21
        -- upvalues: getNameFromWhisper (val), Dictionary (val), getAutocompletePlayersFromString (val), u26 (val)
        -- upvalues: TextChatService (val), RobloxReplicatedStorage (val), ChatInputBarActivatedWhisperMode (val)
        -- types: a2: number, a3: string
        local v1 = getNameFromWhisper(a3, a1:getState().AutoCastCommands[script.Name])

        if v1 then
            local Players = a1:getState().Players
            local join = Dictionary.join
            local v2 = {byUserId = Dictionary.removeKey(Players.byUserId, (tostring(a2)))}
            local v3 = getAutocompletePlayersFromString(join(Players, v2), v1)

            if #v3 == 0 then
                u26:debug("Autocomplete: No matches!")

                v2 = Players.byUserId[tostring(a2)]

                if not v2 then
                    return {
                        key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
                        metadata = "Roblox.Whisper.Error.TargetDoesNotExist",
                        args = {RBX_NAME = v1 or ""},
                    }
                end

                if v1 ~= v2.displayName and v1 ~= "@" .. v2.username then
                    return {
                        key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
                        metadata = "Roblox.Whisper.Error.TargetDoesNotExist",
                        args = {RBX_NAME = v1 or ""},
                    }
                end

                return {
                    key = "InGame.UnknownNamespace.GameChat_PrivateMessaging_CannotWhisperToSelf",
                    metadata = "Roblox.Whisper.Error.CannotWhisperToSelf",
                }
            end

            if #v3 ~= 1 then
                u26:debug("Autocomplete: Too many matches!")
                return {
                    key = "CoreScripts.TextChat.Whisper.Error.CannotChat",
                    metadata = "Roblox.Whisper.Error.TooManyMatches",
                }
            else
                v2 = v3[1]
                local v4 = tonumber(v2.userId)

                if v4 then
                    local v5 = TextChatService:FindFirstChild(string.format("RBXWhisper:%d_%d", a2 < v4 and a2 or v4, v4 < a2 and a2 or v4), true)

                    if v5 then
                        a1:dispatch((ChatInputBarActivatedWhisperMode(nil, v5)))
                        return {
                            key = "CoreScripts.TextChat.Notification.WhisperChat.Created",
                            metadata = "Roblox.Whisper.Info.Success",
                            args = {RBX_NAME = v1},
                        }
                    end

                    local ExperienceChat = RobloxReplicatedStorage:FindFirstChild("ExperienceChat")

                    if not ExperienceChat then
                        u26:error("Could not create whisper channel because RobloxReplicatedStorage.ExperienceChat is missing.")
                        return {key = "", metadata = "Roblox.Whisper.Error.Unknown"}
                    end

                    local WhisperChat = ExperienceChat:FindFirstChild("WhisperChat")

                    if WhisperChat and WhisperChat:IsA("RemoteFunction") then
                        v5 = WhisperChat:InvokeServer(v2.userId)

                        if not v5 then
                            u26:error("Could not create whisper channel for some reason.")
                            return {
                                key = "CoreScripts.TextChat.Whisper.Error.CannotChat",
                                metadata = "Roblox.Whisper.Error.Unknown",
                            }
                        end

                        a1:dispatch((ChatInputBarActivatedWhisperMode(nil, v5)))

                        return {
                            key = "CoreScripts.TextChat.Notification.WhisperChat.Created",
                            metadata = "Roblox.Whisper.Info.Success",
                            args = {RBX_NAME = v1},
                        }
                    end

                    u26:error("Could not create whisper channel because WhisperChat RemoteFunction is missing.")

                    return {key = "", metadata = "Roblox.Whisper.Error.Unknown"}
                end
            end
        end

        return {key = "", metadata = "Roblox.Whisper.Error.Unknown"}
    end,
}