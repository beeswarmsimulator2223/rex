-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["JoinFailedNotify.local 2"]
-- Decompile time: 1.83 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = Players.LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (v1:WaitForChild("Notifications")):WaitForChild("Notifications")
local u35 = Color3.fromRGB(255, 156, 131)

;(ReplicatedStorage:WaitForChild("JoinFailed")).OnClientEvent:Connect(function(a1)
    -- Line: 12
    -- upvalues: Notification (val), Notifications (val), u35 (val)
    Notification.New(
        Notifications,
        a1 or "Could not join that server. Please try again.",
        true,
        {TextColor3 = u35}
    )
end)