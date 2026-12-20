-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetGlobalMutedUsersStore
-- Decompile time: 2.27 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)

if not require(ExpChat.Flags.FFlagExpChatUseChatMuteStore) then
    return Signals.createComputed((require(script.createGlobalMutedUsersStore)))
end

local ChatMute = require(Parent.ChatMute)

return Signals.createComputed(function() -- Line: 11; upvalues: ChatMute (val)
    return {
        getMutedGlobalUsernames = ChatMute.getMutedUsernames(),
        getMutedGlobalDisplayNames = ChatMute.getMutedDisplayNames(),
        getMutedGlobalUserIds = ChatMute.getMutedUserIds(),
        muteGlobalUsername = function(a1) -- Line: 16; upvalues: ChatMute (upval); types: a1: string
            ChatMute.mutePlayer({username = a1})
        end,
        unmuteGlobalUsername = function(a1) -- Line: 19; upvalues: ChatMute (upval); types: a1: string
            ChatMute.unmutePlayer({username = a1})
        end,
        muteGlobalDisplayName = function(a1) -- Line: 22; upvalues: ChatMute (upval); types: a1: string
            ChatMute.mutePlayer({displayName = a1})
        end,
        unmuteGlobalDisplayName = function(a1) -- Line: 25; upvalues: ChatMute (upval); types: a1: string
            ChatMute.unmutePlayer({displayName = a1})
        end,
        isUsernameMuted = ChatMute.isUsernameMuted,
        isDisplayNameMuted = ChatMute.isDisplayNameMuted,
        muteGlobalUserId = function(a1) -- Line: 30; upvalues: ChatMute (upval)
            ChatMute.mutePlayer({userId = tostring(a1)})
        end,
        unmuteGlobalUserId = function(a1) -- Line: 33; upvalues: ChatMute (upval)
            ChatMute.unmutePlayer({userId = tostring(a1)})
        end,
        isUserIdMuted = ChatMute.isUserIdMuted,
    }
end)