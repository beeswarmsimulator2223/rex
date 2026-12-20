-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Utils.respawnAvatar
-- Decompile time: 0.96 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 9; upvalues: Players (val); types: a1: function
    local v1, v2 = a1()

    if not v1 then
        return
    end

    if v2 then
        v2:Fire()
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local Character = LocalPlayer.Character

        if Character then
            local Humanoid = Character:FindFirstChild("Humanoid")

            if Humanoid and Humanoid:IsA("Humanoid") then
                Humanoid.Health = 0
            end
        end
    end
end