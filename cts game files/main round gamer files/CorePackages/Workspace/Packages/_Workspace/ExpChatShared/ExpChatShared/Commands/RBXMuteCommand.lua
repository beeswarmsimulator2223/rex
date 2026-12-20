-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.RBXMuteCommand
-- Decompile time: 4.35 ms

local getPlayersFromString = require(script.Parent.getPlayersFromString)
local Parent = script:FindFirstAncestor("ExpChatShared").Parent
local FFlagExpChatUseChatMuteStore = (require(Parent.SharedFlags)).FFlagExpChatUseChatMuteStore
local ChatMute = require(Parent.ChatMute)
local u18 = {
    ["CoreScripts.TextChat.Mute.Error.TargetDoesNotExist"] = "Roblox.Mute.Error.PlayerNotFound",
    ["CoreScripts.TextChat.Mute.Error.MultipleMatches"] = "Roblox.Mute.Error.MultipleMatches",
    ["CoreScripts.TextChat.Mute.Error.CannotMuteSelf"] = "Roblox.Mute.Error.CannotMuteSelf",
    ["CoreScripts.TextChat.Mute.Success"] = "Roblox.Mute.Info.Success",
}

require(script.Parent.types)

return {
    name = script.Name,
    alias = {"/mute", "/m"},
    clientRun = function(a1, a2, a3, a4)
        -- Line: 20
        -- upvalues: FFlagExpChatUseChatMuteStore (val), ChatMute (val), u18 (val), getPlayersFromString (val)
        if FFlagExpChatUseChatMuteStore then
            local v1 = ChatMute.resolveMuteTarget(string.split(a3, " ")[2], (tostring(a2)))

            if v1.playerInfo then
                ChatMute.mutePlayer(v1.playerInfo)
            end

            return {key = v1.key, args = v1.args, metadata = u18[v1.key]}
        end

        local v2 = string.split(a3, " ")[2]

        if not v2 then
            return {
                key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
                metadata = "Roblox.Mute.Error.PlayerNotFound",
                args = {RBX_NAME = ""},
            }
        end

        local v3 = getPlayersFromString(a1:getState().Players, v2)

        if #v3 == 0 then
            return {
                key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
                metadata = "Roblox.Mute.Error.PlayerNotFound",
                args = {RBX_NAME = v2},
            }
        end

        if #v3 > 1 then
            return {
                key = "CoreScripts.TextChat.Mute.Error.MultipleMatches",
                metadata = "Roblox.Mute.Error.MultipleMatches",
                args = {},
            }
        end

        local v4 = v3[1]

        if v4.userId == tostring(a2) then
            return {
                key = "CoreScripts.TextChat.Mute.Error.CannotMuteSelf",
                metadata = "Roblox.Mute.Error.CannotMuteSelf",
                args = {},
            }
        end

        if a4 and a4.messagesStore then
            a4.messagesStore.muteUser(v4.userId)
            return {
                key = "CoreScripts.TextChat.Mute.Success",
                metadata = "Roblox.Mute.Info.Success",
                args = {RBX_NAME = v4.nameToDisplay},
            }
        end

        return {
            key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
            metadata = "Roblox.Mute.Error.ContextNotAvailable",
            args = {},
        }
    end,
}