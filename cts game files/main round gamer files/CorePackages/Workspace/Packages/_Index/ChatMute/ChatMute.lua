-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute
-- Decompile time: 1.52 ms

local GetMutedUsersStore = require(script.GetMutedUsersStore)

local function store() -- Line: 3; upvalues: GetMutedUsersStore (val)
    return GetMutedUsersStore(false)
end

return {
    mutePlayer = function(a1) -- Line: 16; upvalues: GetMutedUsersStore (val); types: a1: table
        if a1.userId then
            GetMutedUsersStore(false).muteGlobalUserId(a1.userId)
        end

        if a1.username then
            GetMutedUsersStore(false).muteGlobalUsername(a1.username)
        end

        if a1.displayName then
            GetMutedUsersStore(false).muteGlobalDisplayName(a1.displayName)
        end
    end,
    unmutePlayer = function(a1) -- Line: 28; upvalues: GetMutedUsersStore (val); types: a1: table
        if a1.userId then
            GetMutedUsersStore(false).unmuteGlobalUserId(a1.userId)
        end

        if a1.username then
            GetMutedUsersStore(false).unmuteGlobalUsername(a1.username)
        end

        if a1.displayName then
            GetMutedUsersStore(false).unmuteGlobalDisplayName(a1.displayName)
        end
    end,
    isUserIdMuted = function(a1) -- Line: 41; upvalues: GetMutedUsersStore (val)
        return GetMutedUsersStore(false).isUserIdMuted(a1)
    end,
    isUsernameMuted = function(a1) -- Line: 44; upvalues: GetMutedUsersStore (val); types: a1: string
        return GetMutedUsersStore(false).isUsernameMuted(a1)
    end,
    isDisplayNameMuted = function(a1) -- Line: 47; upvalues: GetMutedUsersStore (val); types: a1: string
        return GetMutedUsersStore(false).isDisplayNameMuted(a1)
    end,
    getMutedUserIds = function() -- Line: 52; upvalues: GetMutedUsersStore (val)
        return GetMutedUsersStore(false).getMutedUserIds
    end,
    getMutedUsernames = function() -- Line: 55; upvalues: GetMutedUsersStore (val)
        return GetMutedUsersStore(false).getMutedUsernames
    end,
    getMutedDisplayNames = function() -- Line: 58; upvalues: GetMutedUsersStore (val)
        return GetMutedUsersStore(false).getMutedDisplayNames
    end,
    resolveMuteTarget = require(script.resolveMuteTarget),
    resolveUnmuteTarget = require(script.resolveUnmuteTarget),
    getPlayersFromService = require(script.getPlayersFromService),
    ["jest.config"] = script["jest.config"],
}