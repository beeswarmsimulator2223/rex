-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.swag
-- Decompile time: 1.31 ms

local Players = game:GetService("Players")
local Q = game:GetService("ReplicatedStorage"):WaitForChild("Q")
local u19 = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

Q.OnClientEvent:Connect(function(a1, a2) -- Line: 9; upvalues: u19 (val), LocalPlayer (val)
    if a1 == 1 then
        local v1 = Instance.new("BlurEffect", game.Lighting)
        v1.Size = 25

        u19:Create(
            v1,
            TweenInfo.new(10, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
            {Size = 0}
        ):Play()

        task.wait(10)
        v1:Destroy()

        return
    end

    if a1 == 2 then
        shared.currentammo = 0
        return
    end

    if a1 == 3 then
        local GameGui = LocalPlayer.PlayerGui:FindFirstChild("GameGui")
            or LocalPlayer.PlayerGui:FindFirstChild("Garage") or nil
        a2.Parent = GameGui

        if a2.Parent == nil then
            a2:Destroy()
        end

        a2.LocalScript.Disabled = false
    end
end)