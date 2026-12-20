-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Common.getCurrentUserId
-- Decompile time: 0.48 ms

local Players = game:GetService("Players")
return function() -- Line: 7; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return nil
    end

    return (tostring(LocalPlayer.UserId))
end