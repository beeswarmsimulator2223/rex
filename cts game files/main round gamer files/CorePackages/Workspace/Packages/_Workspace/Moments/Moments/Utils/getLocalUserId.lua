-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.getLocalUserId
-- Decompile time: 0.61 ms

local Players = game:GetService("Players")
return function() -- Line: 3; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        return LocalPlayer.UserId
    end

    return nil
end