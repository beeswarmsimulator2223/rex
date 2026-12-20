-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.CountDown
-- Decompile time: 0.37 ms

local RunService = game:GetService("RunService")
local LocalPlayer = game.Players.LocalPlayer
shared.countDown = 0

RunService.Heartbeat:Connect(function(a1) -- Line: 6
    if 0 < shared.countDown then
        shared.countDown = shared.countDown - a1
    end
end)