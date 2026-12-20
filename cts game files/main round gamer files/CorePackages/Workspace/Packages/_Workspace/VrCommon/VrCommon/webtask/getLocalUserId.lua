-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.getLocalUserId
-- Decompile time: 0.59 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 5; upvalues: Players (val); types: a1: userdata?
    local LocalPlayer = (a1 or Players).LocalPlayer

    if LocalPlayer and 0 < LocalPlayer.UserId then
        return LocalPlayer.UserId
    end

    return nil
end