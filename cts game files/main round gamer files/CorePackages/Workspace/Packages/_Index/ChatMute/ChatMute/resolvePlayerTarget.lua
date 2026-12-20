-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute.resolvePlayerTarget
-- Decompile time: 1.35 ms

local getPlayersFromService = require(script.Parent.getPlayersFromService)
return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: getPlayersFromService (val)
    -- types: a1: string?, a2: string, a3: string
    if a1 and a1 ~= "" then
        local v1 = getPlayersFromService(a1)

        if #v1 == 0 then
            return {key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist", args = {RBX_NAME = a1}}
        end

        if #v1 > 1 then
            return {key = "CoreScripts.TextChat.Mute.Error.MultipleMatches", args = {}}
        end

        local v2 = v1[1]

        if v2.userId == a2 then
            return {key = "CoreScripts.TextChat.Mute.Error.CannotMuteSelf", args = {}}
        end

        local displayName = if string.sub(string.lower(a1), 1, 1) ~= "@" then
            v2.displayName
        else
            "@" .. v2.username

        return {key = a3, args = {RBX_NAME = displayName}, playerInfo = v2}
    end

    return {key = "CoreScripts.TextChat.Mute.Error.TargetDoesNotExist", args = {RBX_NAME = ""}}
end