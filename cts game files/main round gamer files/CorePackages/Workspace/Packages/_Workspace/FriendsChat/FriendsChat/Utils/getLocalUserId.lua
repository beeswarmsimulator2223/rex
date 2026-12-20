-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Utils.getLocalUserId
-- Decompile time: 0.49 ms

local Players = game:GetService("Players")
return function() -- Line: 14; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return nil
    end

    return LocalPlayer.UserId
end