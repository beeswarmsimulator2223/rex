-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.mutePlayer
-- Decompile time: 3.96 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local ChatMute = require(Parent.ChatMute)
local ExpChatShared = require(Parent.ExpChatShared)
local RBXMuteCommand = require(Parent.ExpChatShared).Commands.RBXMuteCommand
local Constants = require(ChatLineReporting.Common.Constants)
local FFlagExpChatUseChatMuteStore = (require(Parent.SharedFlags)).FFlagExpChatUseChatMuteStore
local u30 = game:DefineFastFlag("ExpChatMuteByUserIdBeforeUsernameCheck", false)

function mutePlayer(a1, a2, a3)
    -- Line: 23
    -- upvalues: FFlagExpChatUseChatMuteStore (val), u30 (val), Constants (val), ChatMute (val), ExpChatShared (val)
    -- upvalues: RBXMuteCommand (val)
    local v1

    if not FFlagExpChatUseChatMuteStore then
        local context = ExpChatShared.context
        local v2 = nil

        if a3 then
            if not tonumber(a1.userId) then
                return v2
            end

            if not context.globalMutedUsersStore then
                return {
                    key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
                    metadata = "Roblox.GlobalMute.Error.ContextNotAvailable",
                    args = {RBX_NAME = a1.displayName},
                }
            end

            context.globalMutedUsersStore.muteGlobalUserId(a1.userId)

            return {
                metadata = "Roblox.GlobalMute.Info.Success",
                key = Constants.SuccessfulMuteKey,
                args = {RBX_NAME = a1.displayName},
            }
        end

        if a1.username == "" then
            return {
                metadata = "Roblox.Mute.Error.PlayerNotFound",
                key = Constants.ErrorDoesNotExistKey,
                args = {RBX_NAME = a1.displayName},
            }
        end

        if (tonumber(a1.userId)) == a2.UserId then
            return {
                metadata = "Roblox.Mute.Error.CannotMuteSelf",
                key = Constants.ErrorSelfMuteKey,
                args = {RBX_NAME = a1.displayName},
            }
        end

        if tonumber(a1.userId) then
            if not context.store then
                return v2
            end

            if context and context.messagesStore then
                context.messagesStore.muteUser(a1.userId)
                return v2
            end

            return {
                key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
                metadata = "Roblox.Mute.Error.ContextNotAvailable",
                args = {RBX_NAME = a1.displayName},
            }
        end

        return RBXMuteCommand.clientRun(context.store, a2.UserId, "/mute " .. a1.displayName, context)
    end

    if a1.username ~= "" then
        if (tonumber(a1.userId)) == a2.UserId then
            return {
                metadata = "Roblox.Mute.Error.CannotMuteSelf",
                key = Constants.ErrorSelfMuteKey,
                args = {RBX_NAME = a1.displayName},
            }
        end

        if tonumber(a1.userId) then
            ChatMute.mutePlayer({userId = a1.userId})
            return {
                key = Constants.SuccessfulMuteKey,
                args = {RBX_NAME = a1.displayName},
                metadata = if not a3 then "Roblox.Mute.Info.Success" else "Roblox.GlobalMute.Info.Success",
            }
        end

        v1 = ChatMute.resolveMuteTarget(a1.displayName, (tostring(a2.UserId)))

        if v1.playerInfo then
            ChatMute.mutePlayer(v1.playerInfo)
        end

        return {
            key = v1.key,
            args = v1.args,
            metadata = if not v1.playerInfo then "Roblox.Mute.Error.Unknown" else "Roblox.Mute.Info.Success",
        }
    end

    if u30 and tonumber(a1.userId) then
        if (tonumber(a1.userId)) == a2.UserId then
            return {
                metadata = "Roblox.Mute.Error.CannotMuteSelf",
                key = Constants.ErrorSelfMuteKey,
                args = {RBX_NAME = a1.displayName},
            }
        end

        if tonumber(a1.userId) then
            ChatMute.mutePlayer({userId = a1.userId})
            return {
                key = Constants.SuccessfulMuteKey,
                args = {RBX_NAME = a1.displayName},
                metadata = if not a3 then "Roblox.Mute.Info.Success" else "Roblox.GlobalMute.Info.Success",
            }
        end

        v1 = ChatMute.resolveMuteTarget(a1.displayName, (tostring(a2.UserId)))

        if v1.playerInfo then
            ChatMute.mutePlayer(v1.playerInfo)
        end

        return {
            key = v1.key,
            args = v1.args,
            metadata = if not v1.playerInfo then "Roblox.Mute.Error.Unknown" else "Roblox.Mute.Info.Success",
        }
    end

    return {
        metadata = "Roblox.Mute.Error.PlayerNotFound",
        key = Constants.ErrorDoesNotExistKey,
        args = {RBX_NAME = a1.displayName},
    }
end

return mutePlayer