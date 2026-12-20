-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.DroneRep
-- Decompile time: 2.14 ms

local FriendlyMarker, v1
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

;(ReplicatedStorage:WaitForChild("Drone2")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 11
    -- upvalues: TweenService (val)
    local success, err = pcall(function() -- Line: 12; upvalues: TweenService (upval), a1 (val), a2 (val), a3 (val)
        TweenService:Create(
            a1,
            TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
            {PlaybackSpeed = a2, Volume = a3}
        ):Play()
    end)

    if not success then
        warn(err)
    end
end)

local Tagged = CollectionService:GetTagged("spinatt")

local function refreshSpinning() -- Line: 23; upvalues: Tagged (ref), CollectionService (val)
    Tagged = CollectionService:GetTagged("spinatt")
end

;(CollectionService:GetInstanceAddedSignal("spinatt")):Connect(refreshSpinning)
;(CollectionService:GetInstanceRemovedSignal("spinatt")):Connect(refreshSpinning)

task.spawn(function() -- Line: 29; upvalues: Tagged (ref)
    while task.wait() do
        if #Tagged > 0 then
            pcall(function() -- Line: 32; upvalues: Tagged (upval)
                for k, v in pairs(Tagged) do
                    v.CFrame = v.CFrame * CFrame.fromOrientation(0.3, 0, 0)
                end
            end)
        end
    end
end)

while task.wait(1) do
    for k, v in pairs(workspace.Drones:GetChildren()) do
        if v:IsA("Model") and v.PrimaryPart and v.PrimaryPart:FindFirstChild("FriendlyMarker") then
            v1 = Players:FindFirstChild((v.Name:sub(6, (v.Name:len()))))
            FriendlyMarker = v.PrimaryPart.FriendlyMarker

            if not v1 or v1 == LocalPlayer then
                if v1 and v1 == LocalPlayer and _G.controllingdrone ~= nil then
                    FriendlyMarker.Enabled = not _G.controllingdrone
                    FriendlyMarker.Frame.Frame.BackgroundColor3 = Color3.fromRGB(132, 255, 110)
                    FriendlyMarker.Frame.Frame.UIStroke.Color = Color3.fromRGB(85, 131, 69)
                    FriendlyMarker.Frame.Size = UDim2.new(0.8, 0, 0.8, 0)
                end
            elseif v1.Team ~= LocalPlayer.Team then
                FriendlyMarker.Enabled = false
            else
                FriendlyMarker.Enabled = true
            end
        end
    end
end