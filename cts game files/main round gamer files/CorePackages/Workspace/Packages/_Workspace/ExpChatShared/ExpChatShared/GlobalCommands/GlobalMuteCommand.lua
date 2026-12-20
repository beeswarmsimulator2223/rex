-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.GlobalCommands.GlobalMuteCommand
-- Decompile time: 4.65 ms

local Players = game:GetService("Players")
require(script.Parent.types)

return {
    name = script.Name,
    alias = {"/mute", "/m"},
    clientRun = function(a1, a2, a3, a4) -- Line: 8; upvalues: Players (val)
        local v1 = string.split(a3, " ")[2]
        local v2 = false

        if v1 ~= nil then
            v2 = string.sub(v1, 1, 1) == "@"
        end

        local v3 = if not v2 then v1 else string.sub(v1, 2)

        if v3 and not (#v3 < 3) then
            if a4 and a4.globalMutedUsersStore then
                if not v2 then
                    a4.globalMutedUsersStore.muteGlobalDisplayName(v3)
                    return {
                        key = "CoreScripts.TextChat.Mute.Success",
                        metadata = "Roblox.GlobalMute.Info.Success",
                        args = {RBX_NAME = v3},
                    }
                end

                local v4 = string.lower(v3)

                if Players.LocalPlayer and string.lower(Players.LocalPlayer.Name) == v4 then
                    return {
                        key = "CoreScripts.TextChat.Mute.Error.CannotMuteSelf",
                        metadata = "Roblox.GlobalMute.Error.CannotMuteSelf",
                        args = {},
                    }
                end

                a4.globalMutedUsersStore.muteGlobalUsername(v4)

                return {
                    key = "CoreScripts.TextChat.Mute.Success",
                    metadata = "Roblox.GlobalMute.Info.Success",
                    args = {RBX_NAME = "@" .. v4},
                }
            end

            return {
                key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
                metadata = "Roblox.GlobalMute.Error.ContextNotAvailable",
                args = {},
            }
        end

        return {
            key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist",
            metadata = "Roblox.GlobalMute.Error.PlayerNotFound",
            args = {RBX_NAME = v3 or ""},
        }
    end,
}