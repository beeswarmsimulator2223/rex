-- Script path: game:GetService("ReplicatedFirst").zWeatherClient
-- Decompile time: 10.84 ms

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

            local function inWorld() -- Line: 35
                return shared.orbitCam == false
            end

            u41.Enabled = shared.orbitCam == false
            u41.Parent = u32
            local u50 = 0.3333333333333333

            if v4 == "Heavy" then
                u50 = 0.6666666666666666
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
            local u103 = nil
            local __G = _G
            __G.rainthread = RunService.RenderStepped:Connect(function()
                -- Line: 69
                -- upvalues: u41 (val), u103 (ref), LocalPlayer (upval), CurrentCamera (val), u50 (ref), u32 (val)
                local v1 = shared.orbitCam == false

                if u41.Enabled ~= v1 then
                    u41.Enabled = v1

                    if not v1 then
                        u41:Clear()
                    end
                end

                if not v1 then
                    return
                end

                u103 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
                v1 = Vector3.new()

                if u103 and u103.PrimaryPart then
                    local VelocityAtPosition = u103.PrimaryPart:GetVelocityAtPosition(u103.PrimaryPart.Position)
                    v1 = Vector3.new(VelocityAtPosition.X * 2, 0, VelocityAtPosition.Z * 2)
                end

                local Unit = CurrentCamera.CFrame.UpVector.Unit
                local Unit_2 = CurrentCamera.CFrame.LookVector.Unit
                u41.Acceleration = Vector3.new(workspace.GlobalWind.X * u50, u41.Acceleration.Y, workspace.GlobalWind.Z * u50)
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