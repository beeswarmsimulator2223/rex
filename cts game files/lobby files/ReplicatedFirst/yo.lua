-- Script path: game:GetService("ReplicatedFirst").yo
-- Decompile time: 1.96 ms

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local PlayerGui = Players.LocalPlayer.PlayerGui
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")

task.spawn(function() -- Line: 10; upvalues: CollectionService (val), Notification (val), Notifications (val)
    repeat
        task.wait()
    until CollectionService:GetTagged("yoyochair")

    ;(CollectionService:GetTagged("yoyochair"))[1].MouseClick:Connect(function()
        -- Line: 13
        -- upvalues: Notification (upval), Notifications (upval)
        Notification.New(
            Notifications,
            "use code yoyo for something but awesome",
            false,
            {TextColor3 = Color3.fromRGB(234, 234, 234)}
        )
    end)
end)

game:GetService("RunService").Heartbeat:Connect(function() -- Line: 18
    if not workspace:FindFirstChild("epicpart") then
        return
    end

    local epicpart = workspace.epicpart
    epicpart.CFrame = (CFrame.new(workspace.epicpart.Position, workspace.CurrentCamera.CFrame.Position))
        * CFrame.Angles(0, 1.5707963267948966, 0)
end)