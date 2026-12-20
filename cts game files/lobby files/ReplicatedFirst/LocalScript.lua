-- Script path: game:GetService("ReplicatedFirst").LocalScript
-- Decompile time: 2.02 ms

local Players = game:GetService("Players")
game:GetService("TweenService")
TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)

local RunService = game:GetService("RunService")
game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local v1 = tick()

repeat
    task.wait()
until _G._loaded or 25 <= tick() - v1

wait(1.25)

v1 = tick()

repeat
    task.wait()
until game:IsLoaded() or 3 <= tick() - v1

game.ReplicatedStorage.onLoaded:FireServer()

local PlayerGui = LocalPlayer.PlayerGui
require(game.ReplicatedStorage:WaitForChild("Notification"))
;(PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
;(game:GetService("ReplicatedStorage")):WaitForChild("hatchparticipationcheck")

task.spawn(function() -- Line: 28; upvalues: LocalPlayer (val), RunService (val)
    LocalPlayer.PlayerGui.ChildRemoved:Connect(function(a1) -- Line: 29; upvalues: RunService (upval)
        if a1.Name == "LoadingGui" then
            game.ReplicatedStorage.onLoaded:FireServer()
            RunService:UnbindFromRenderStep("introdetail")
        end
    end)
end)