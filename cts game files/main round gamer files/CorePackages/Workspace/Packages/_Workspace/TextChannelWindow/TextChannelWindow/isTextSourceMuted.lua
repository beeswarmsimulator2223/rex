-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.isTextSourceMuted
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
local ChatMute = require(Parent.ChatMute)

return function(a1) -- Line: 8; upvalues: ChatMute (val); types: a1: userdata
    if ChatMute.isUserIdMuted((tostring(a1.UserId))) then
        return true
    end

    local PlayerByUserId = (game:GetService("Players")):GetPlayerByUserId(a1.UserId)
    local v1 = false

    if PlayerByUserId ~= nil then
        v1 = ChatMute.isUsernameMuted(PlayerByUserId.Name)
            or ChatMute.isDisplayNameMuted(PlayerByUserId.DisplayName)
    end

    return v1
end