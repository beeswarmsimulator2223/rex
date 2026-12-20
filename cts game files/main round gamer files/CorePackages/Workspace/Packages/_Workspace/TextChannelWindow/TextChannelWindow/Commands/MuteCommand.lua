-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Commands.MuteCommand
-- Decompile time: 1.88 ms

local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
local ChatMute = require(Parent.ChatMute)

return {
    aliases = {"/mute", "/m"},
    run = function(a1, a2) -- Line: 13; upvalues: ChatMute (val); types: a1: string, a2: string
        local v1 = ChatMute.resolveMuteTarget(string.split(a1, " ")[2], a2)

        if v1.playerInfo then
            ChatMute.mutePlayer(v1.playerInfo)
        end

        return {key = v1.key, args = v1.args}
    end,
}