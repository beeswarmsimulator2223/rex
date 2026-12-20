-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Utils.getLocalUserId
-- Decompile time: 0.59 ms

local Players = game:GetService("Players")
return function() -- Line: 3; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return nil
    end

    return LocalPlayer.UserId
end