-- Script path: game:GetService("ReplicatedFirst").zWeatherClient
-- Decompile time: 8.12 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local zWeather = ReplicatedStorage:WaitForChild("zWeather", 15)
local u24 = zWeather:WaitForChild("ClientResources")
local LocalPlayer = Players.LocalPlayer
_G.rainthread = nil
_G.currentrainobj = nil

zWeather.OnClientEvent:Connect(function(a1, ...) -- Line: 13; upvalues: u24 (val), RunService (val), LocalPlayer (val)
    local v1 = {...}

    if a1 == "runweather" then
        local v2 = v1[1][1]
        local v3 = v1[1][2]
        local v4 = v1[1][3]

        if v3 == "Rain" then
            if _G.rainthread then
                _G.rainthread:Disconnect()

                _G.rainthread = nil
            end

            if _G.currentrainobj then
                _G.currentrainobj:Destroy()

                _G.currentrainobj = nil
            end

            local u32 = Instance.new("Attachment", workspace.Terrain)
            u32.Name = "RainAttach"
            local u41 = u24:WaitForChild("Rain"):Clone()
            u41.Parent = u32

            if v4 == "Heavy" then
                u41.Speed = NumberRange.new(45, 50)
                u41.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.967),
                    NumberSequenceKeypoint.new(0.457, 0.514, 0.158),
                    (NumberSequenceKeypoint.new(1, 0.59)),
                })
                u41.Rate = 1000
                u41.Acceleration = Vector3.new(0, -350, 0)
            elseif v4 == "Light" then
                u41.Speed = NumberRange.new(40, 50)
                u41.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.462, 0.798, 0.158),
                    (NumberSequenceKeypoint.new(1, 0.514)),
                })
                u41.Rate = 100
                u41.Acceleration = Vector3.new(0, -100, 0)
            end

            _G.currentrainobj = u32
            local CurrentCamera = workspace.CurrentCamera
            local u92 = nil
            local __G = _G
            __G.rainthread = RunService.RenderStepped:Connect(function()
                -- Line: 61
                -- upvalues: u92 (ref), LocalPlayer (upval), CurrentCamera (val), u41 (val), u32 (val)
                u92 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
                local v1 = Vector3.new()

                if u92 and u92.PrimaryPart then
                    local VelocityAtPosition = u92.PrimaryPart:GetVelocityAtPosition(u92.PrimaryPart.Position)
                    v1 = Vector3.new(VelocityAtPosition.X * 2, 0, VelocityAtPosition.Z * 2)
                end

                local Unit = CurrentCamera.CFrame.UpVector.Unit
                local Unit_2 = CurrentCamera.CFrame.LookVector.Unit
                u41.Acceleration = Vector3.new(workspace.GlobalWind.X / 3, u41.Acceleration.Y, workspace.GlobalWind.Z / 3)
                    + v1
                u32.Position = CurrentCamera.CFrame.Position + Vector3.new(0, 10, 0)
                    + Unit_2 * 8
            end)

            return
        end

        if _G.rainthread then
            _G.rainthread:Disconnect()

            _G.rainthread = nil
        end

        if _G.currentrainobj then
            _G.currentrainobj:Destroy()

            _G.currentrainobj = nil
        end
    end
end)