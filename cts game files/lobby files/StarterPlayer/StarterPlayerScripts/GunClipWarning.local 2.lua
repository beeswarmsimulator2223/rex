-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["GunClipWarning.local 2"]
-- Decompile time: 3.11 ms

local err, success, v1, v2, v3
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local v4 = LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local GunClipCheck = require(ReplicatedStorage:WaitForChild("GunClipCheck"))
local v5 = (v4:WaitForChild("Notifications")):WaitForChild("Notifications")
v4 = workspace:WaitForChild("VehiclesGarage")
local v6 = Color3.fromRGB(255, 132, 110)

local function buildOf(a1) -- Line: 14
    local Gun = a1
        and a1:FindFirstChild("Gun") and a1.Gun:FindFirstChild(a1.GunStr.Value)
    local Turret = a1
        and a1:FindFirstChild("Turret") and a1.Turret:FindFirstChild(a1.TurretStr.Value)

    if Gun and Turret and Gun:FindFirstChild("Cannon", true) then
        return a1.HullStr.Value
            .. "|" .. a1.TurretStr.Value .. "|" .. a1.GunStr.Value
    end
end

local v7 = nil

while true do
    task.wait(0.5)

    v2 = v4:FindFirstChild("Chassis" .. LocalPlayer.Name)
    v3 = buildOf(v2)

    if v3 and v3 ~= v7 then
        v1 = v7 == nil
        v7 = v3

        task.wait(1)

        if not v1 and v2.Parent and buildOf(v2) == v3 then
            success, err = pcall(GunClipCheck.check, v2)

            if success and err and err.warn then
                Notification.New(
                    v5,
                    "This gun might have collision issues with your hull",
                    true,
                    {TextColor3 = v6}
                )
            end
        end
    end
end