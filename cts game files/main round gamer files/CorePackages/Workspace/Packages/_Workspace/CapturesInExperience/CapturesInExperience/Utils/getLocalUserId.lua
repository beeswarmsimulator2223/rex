-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getLocalUserId
-- Decompile time: 0.55 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 3; upvalues: Players (val)
    local LocalPlayer = (a1 or Players).LocalPlayer

    if LocalPlayer then
        return (tostring(LocalPlayer.UserId))
    end

    return nil
end