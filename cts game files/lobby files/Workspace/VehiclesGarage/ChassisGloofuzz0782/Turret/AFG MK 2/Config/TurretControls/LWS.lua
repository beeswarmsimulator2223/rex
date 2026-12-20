-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.LWS
-- Decompile time: 12.69 ms

local v1 = {}
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Smoke = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("Smoke"))

require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("Inputs"))

local LocalPlayer = Players.LocalPlayer

local function raySphereIntersection(a1, a2, a3, a4) -- Line: 14
    local v1 = a1 - a3
    local v2 = a2:Dot(a2)
    local v3 = 2 * v1:Dot(a2)
    local v4 = (v1:Dot(v1)) - a4 ^ 2
    v1 = v3 ^ 2 - 4 * v2 * v4

    if v1 < 0 then
        return nil
    end

    v4 = (-v3 - math.sqrt(v1)) / (2 * v2)

    if v4 >= 0 then
        return a1 + v4 * a2
    end

    return nil
end

local CollectionService = game:GetService("CollectionService")

game:GetService("TweenService")

local function hasLineOfSight(a1, a2, a3) -- Line: 38
    local Unit = (a2 - a1).Unit
    local Magnitude = (a2 - a1).Magnitude
    local v1 = RaycastParams.new()
    v1.ExcludeInstances = {a3}
    v1.IgnoreWater = true
    local v2 = workspace:Raycast(a1, Unit * Magnitude, v1)
    local Instance = v2 and v2.Instance
    local Position = v2 and v2.Position or a1 + Unit * Magnitude

    if Instance and Instance:HasTag("SmokeObj") then
        return false
    end

    if Instance and (Position - a1).Magnitude < Magnitude then
        return false
    end

    return true
end

local u49 = nil
local u50 = nil
local u51 = nil
local u52 = 0

local function getRotationDifference(a1, a2) -- Line: 63
    local Unit = (a2.Position - workspace.CurrentCamera.CFrame.Position).Unit
    local v1 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(Unit)

    return (math.atan2(v1.X, v1.Z))
end

local function updateFrameRotation(a1, a2) -- Line: 72
    local Unit = (a2.Position - workspace.CurrentCamera.CFrame.Position).Unit
    local v1 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(Unit)

    return (math.atan2(v1.X, v1.Z))
end

local function snapTo30Degrees(a1) -- Line: 76
    local v1 = a1 % 360

    if v1 < 0 then
        v1 = v1 + 360
    end

    return math.floor((v1 + 15) / 30) * 30 % 360
end

function v1.init(a1, a2)
    -- Line: 90
    -- upvalues: Smoke (val), ReplicatedStorage (val), LocalPlayer (val), raySphereIntersection (val)
    -- upvalues: hasLineOfSight (val), u51 (ref), RunService (val), CollectionService (val), u49 (ref), u52 (ref)
    -- upvalues: u50 (ref)
    Smoke.initSmoke(a1)

    local v1 = ReplicatedStorage.yook.OnClientEvent:Connect(function(a1_2, a2_2, a3)
        -- Line: 96
        -- upvalues: a1 (val), LocalPlayer (upval), a2 (val), raySphereIntersection (upval), hasLineOfSight (upval)
        -- upvalues: u51 (upval), RunService (upval), CollectionService (upval), u49 (upval), u52 (upval), u50 (upval)
        if a1 and a1_2 then
            local LWS = LocalPlayer.PlayerGui.Warnings.LWS
            local v1 = (a2:GetAttribute("Radius"))
                * ((math.max(a2:GetAttribute("Health"), 0)) / a2:GetAttribute("TotalHealth")) ^ 2

            if raySphereIntersection(a2_2, a3, a2.Position, (math.min(a2:GetAttribute("Radius"), v1 * 3.57)))
                and hasLineOfSight(a2.Position, a2_2, a1) then
                if u51 then
                    u51:Disconnect()

                    u51 = nil
                end

                LWS.Visible = false
                local u101 = if LocalPlayer.PlayerGui.Warnings:FindFirstChild("LWS_SOUND") then
                    LocalPlayer.PlayerGui.Warnings:FindFirstChild("LWS_SOUND")
                else
                    if not a1:FindFirstChild("LWS_SOUND", true) then
                        (game:GetService("ReplicatedStorage")):WaitForChild("LWS_SOUND"):Clone()
                    else
                        a1:FindFirstChild("LWS_SOUND", true):Clone()

                if shared.lws_vol then
                    u101.Volume = shared.lws_vol
                end

                u101.Parent = LocalPlayer.PlayerGui.Warnings
                u51 = RunService.Heartbeat:Connect(function()
                    -- Line: 127
                    -- upvalues: CollectionService (upval), a1 (upval), LocalPlayer (upval), u49 (upval), u52 (upval)
                    -- upvalues: LWS (val), u50 (upval), u101 (ref), u51 (upval), a1_2 (val)
                    if CollectionService:GetTagged("lepdetail") then
                        local v1

                        for k, v in pairs(CollectionService:GetTagged("lepdetail")) do
                            if v:IsDescendantOf(a1) then
                                v1 = LocalPlayer.PlayerGui.Warnings.lws.Visible
                                    and Color3.fromRGB(255, 0, 0)
                                    or Color3.fromRGB(100, 0, 0)
                                v.BackgroundColor3 = v1
                                v1 = if not LocalPlayer.PlayerGui.Warnings.lws.Visible then
                                    0.5
                                else
                                    0
                                v.BackgroundTransparency = v1
                            end
                        end
                    end

                    if not u49 or 0.35 < tick() - u49 then
                        u52 = u52 + 1
                        u49 = tick()
                        LocalPlayer.PlayerGui.Warnings.lws.Visible = not LocalPlayer.PlayerGui.Warnings.lws.Visible
                        LWS.Visible = LocalPlayer.PlayerGui.Warnings.lws.Visible
                    end

                    if u52 < 7 then
                        if not u50 then
                            u50 = tick()
                            u101.SoundGroup = game.SoundService.Unaffected

                            u101:Play()
                        else
                            local v2 = tick() - u50
                            local Attribute = u101:GetAttribute("DelayPerPlay") or u101.TimeLength

                            if Attribute < v2 then
                                u50 = tick()
                                u101.SoundGroup = game.SoundService.Unaffected

                                u101:Play()
                            end
                        end
                    end

                    if u52 >= 7 then
                        if u51 then
                            u51:Disconnect()

                            u51 = nil
                        end

                        u52 = 0
                        LWS.Visible = false

                        u101:Stop()

                        LocalPlayer.PlayerGui.Warnings.lws.Visible = false
                        u50 = nil
                    end

                    if a1 and a1.PrimaryPart and a1_2 and a1_2.PrimaryPart then
                        local v3
                        local Position = a1.PrimaryPart.Position
                        local Position_2 = a1_2.PrimaryPart.Position
                        local v4 = Vector3.new(Position_2.X - Position.X, 0, Position_2.Z - Position.Z)
                        local new = CFrame.new
                        _, v3 = new(Position, Position + (0.05 < v4.Magnitude and v4 or Vector3.new(0, 0, -1))):ToOrientation()
                        local v5 = ((math.deg(-v3)) + shared.xAngle) % 360

                        if v5 < 0 then
                            v5 = v5 + 360
                        end

                        LWS.Rotation = math.floor((v5 + 15) / 30) * 30 % 360

                        return
                    end

                    if u51 then
                        u51:Disconnect()

                        u51 = nil
                    end

                    u52 = 0
                    LWS.Visible = false

                    u101:Stop()

                    LocalPlayer.PlayerGui.Warnings.lws.Visible = false
                    u50 = nil
                end)
            end
        end
    end)
    table.insert(shared.turretConns, v1)
end

return v1