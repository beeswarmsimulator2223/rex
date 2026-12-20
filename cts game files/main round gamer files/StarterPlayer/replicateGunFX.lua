-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.replicateGunFX
-- Decompile time: 81.19 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatorGunFX = game.ReplicatedStorage:WaitForChild("ReplicatorGunFX", 5)

game:GetService("PhysicsService")
game:GetService("RunService")

local FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
local ShakeConfig = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

function adjustEQBasedOnDistance(a1, a2, a3, a4, a5) -- Line: 10
    if not (a1 < a2) then
        return a3, a4, a5
    end

    local v1 = a1 / a2

    return a3 * v1, a4 * v1, a5 * v1
end

local u40 = setmetatable(
    {},
    {__mode = "k"}
)

local function pooledSound(a1, a2) -- Line: 30; upvalues: u40 (val)
    local v1 = u40[a1] or 1
    u40[a1] = v1 % 4 + 1
    local v2 = a1.Name .. v1
    v1 = a2:FindFirstChild(v2)

    if not v1 then
        if not a2.Parent then
            return nil
        end

        v1 = a1:Clone()
        v1.Name = v2
        v1.Parent = a2
    end

    return v1
end

ReplicatorGunFX.OnClientEvent:Connect(function(...)
    -- Line: 44
    -- upvalues: ShakeConfig (val), u40 (val), FreeCamShake (val)
    local v1 = {...}
    local u2 = v1[1]
    local Value_2 = u2[5].Parent.Parent.GunCaliber.Value
    local u13 = ShakeConfig.calculateShakeGunFX(Value_2, u2[1].Position)

    if u2[1] then
        local CannonFire, u100, u78
        local v2 = math.abs((workspace.CurrentCamera.CFrame.Position - u2[1].Position).Magnitude)
            / 3.57
            / 343

        if not u2[1].Parent:GetAttribute("Ammo") then
            CannonFire = u2[2].Config.CannonFire
        else
            CannonFire = u2[1].Parent.Config.CannonFire

            if not CannonFire then
                CannonFire = u2[2].Config.CannonFire
            end
        end

        local u53 = math.abs((workspace.CurrentCamera.CFrame.Position - u2[1].CFrame.Position).Magnitude)
            / 3.57
        local u54 = u53 / 343
        local v3 = u2[1]
        local v4 = u40[CannonFire] or 1
        u40[CannonFire] = v4 % 4 + 1
        local v5 = CannonFire.Name .. v4
        v4 = v3:FindFirstChild(v5)

        if v4 then
            u78 = v4
        elseif v3.Parent then
            v4 = CannonFire:Clone()
            v4.Name = v5
            v4.Parent = v3
            u78 = v4
        else
            u78 = nil
        end

        if not u78 then
            return
        end

        local u85 = tonumber(u2[7]) or 1
        u78.PlaybackSpeed = CannonFire.PlaybackSpeed * u85
        local u93 = tonumber(u2[8]) or 1
        u78.Volume = CannonFire.Volume * u93

        if type(u2[9]) ~= "string" then
            u100 = nil
        else
            u100 = u2[9]

            if not u100 then
                u100 = nil
            end
        end

        local SoundId = u100 or CannonFire.SoundId
        u78.SoundId = SoundId

        local function playDistantSound()
            -- Line: 67
            -- upvalues: CannonFire (val), u2 (val), u40 (upval), u85 (val), u93 (val), u100 (val)
            local v1
            local DistantSound = CannonFire:FindFirstChild("DistantSound")

            if not DistantSound then
                return
            end

            local v2 = u2[1]
            local v3 = u40[DistantSound] or 1
            u40[DistantSound] = v3 % 4 + 1
            local v4 = DistantSound.Name .. v3
            v3 = v2:FindFirstChild(v4)

            if v3 then
                v1 = v3
            elseif v2.Parent then
                v3 = DistantSound:Clone()
                v3.Name = v4
                v3.Parent = v2
                v1 = v3
            else
                v1 = nil
            end

            if not v1 then
                return
            end

            local Position = workspace.CurrentCamera.CFrame.Position
            local Position_2 = u2[1].Position
            v4 = v1:GetAttribute("Min") * 3.57 or 20
            local Magnitude = (Position - Position_2).Magnitude
            v3 = v1:FindFirstChild("EQ")

            if v3 then
                local v5, v6, v7 = adjustEQBasedOnDistance(Magnitude, v3:GetAttribute("MaxValsAtDistance") * 3.57, v3:GetAttribute("LowGain"), v3:GetAttribute("MidGain"), v3:GetAttribute("HighGain"))
                v3.LowGain = v5
                v3.MidGain = v6
                v3.HighGain = v7
            end

            local Volume = DistantSound.Volume

            if Magnitude < v4 then
                Volume = 0
            end

            v1.PlaybackSpeed = CannonFire.PlaybackSpeed * u85
            v1.Volume = Volume * u93
            v1.SoundId = u100 or DistantSound.SoundId
            v1.TimePosition = 0

            v1:Play()
        end

        task.spawn(function() -- Line: 100; upvalues: u54 (val), playDistantSound (val)
            if u54 < 0.03 then
                playDistantSound()
                return
            end

            task.delay(u54, playDistantSound)
        end)

        task.spawn(function()
            -- Line: 108
            -- upvalues: u54 (val), u78 (val), CannonFire (val), FreeCamShake (upval), u13 (val), u53 (val)
            if not (u54 < 0.03) then
                if u78:FindFirstChild("EQ") then
                    u78.EQ.MidGain = -u53 ^ 2 / 12000
                    u78.EQ.HighGain = -u53 ^ 2 / 4000
                end

                if u78:FindFirstChild("Reverb") then
                    u78.Reverb.WetLevel = u53 ^ 2 / 100000
                end

                task.delay(
                    u54,
                    function() -- Line: 129; upvalues: u78 (upval), FreeCamShake (upval), u13 (upval)
                        u78.TimePosition = 0
                        u78:Play()
                        FreeCamShake:Fire(u13.intensity, u13.roughness, u13.fadeIn, u13.fadeOut)
                    end
                )

                return
            end

            if u78:FindFirstChild("EQ") then
                u78.EQ.MidGain = CannonFire.EQ.MidGain
                u78.EQ.HighGain = CannonFire.EQ.HighGain
            end

            if u78:FindFirstChild("Reverb") then
                u78.Reverb.WetLevel = CannonFire.Reverb.WetLevel
            end

            u78.TimePosition = 0
            u78:Play()
            FreeCamShake:Fire(u13.intensity, u13.roughness, u13.fadeIn, u13.fadeOut)
        end)

        local Vehicles = workspace:FindFirstChild("Vehicles")
        local Parent = u2[1]

        while Parent do
            if Parent.Parent == Vehicles then
                break
            end

            Parent = Parent.Parent
        end

        if Parent and Parent:GetAttribute("CrewRig") then
            local v6 = require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
            local v7 = v6.get(Parent, false)
            local RecoilLength = u2[5].Parent.Parent:FindFirstChild("RecoilLength")

            if v7 and RecoilLength then
                v6.recoil(v7, u2[1], RecoilLength.Value, Value_2)
            end
        end

        if u2[3] ~= "ATGM" then
            local Value = u2[5].Parent.Parent.GunCaliber.Value
            local MuzzleSmoke = u2[1].Attachment:FindFirstChild("MuzzleSmoke")
            local MuzzleFire = u2[1].Attachment:FindFirstChild("MuzzleFire")
            local MuzzleSparks = u2[1].Attachment:FindFirstChild("MuzzleSparks")
            local AfterSmoke = u2[1].Attachment:FindFirstChild("AfterSmoke")
            local MuzzleFlash = u2[1].Attachment:FindFirstChild("MuzzleFlash")
            local BarrelSparks = u2[1].Attachment:FindFirstChild("BarrelSparks")
            local v8 = math.clamp((Value / 35) ^ 1.4, 1, 20)

            if MuzzleSmoke then
                MuzzleSmoke.Lifetime = NumberRange.new(math.clamp((Value / 35) ^ 2 * 0.1, 0.2, 5), (math.clamp((Value / 10) ^ 2 * 0.2, 2, 20)))
                MuzzleSmoke.Drag = 1
                MuzzleSmoke.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Value / 357),
                    NumberSequenceKeypoint.new(0.06, (math.clamp((Value / 16) ^ 1.4, 1, 60))),
                    NumberSequenceKeypoint.new(0.12, (math.clamp((Value / 14) ^ 1.4, 1, 60))),
                    NumberSequenceKeypoint.new(0.18, (math.clamp((Value / 12) ^ 1.4, 1, 60))),
                    NumberSequenceKeypoint.new(0.3, (math.clamp((Value / 10) ^ 1.4, 1, 60))),
                    (NumberSequenceKeypoint.new(1, (math.clamp((Value / 8) ^ 1.4 * 0.2, 1, 60)))),
                })
                MuzzleSmoke.SpreadAngle = Vector2.new(math.clamp(Value / 4, 0, 45), (math.clamp(Value / 4, 0, 45)))
                MuzzleSmoke.Speed = NumberRange.new(2, (math.clamp((Value / 22) ^ 2 * 2, 2, 120)))

                u2[1].Attachment.MuzzleSmoke:Emit(v8 * shared.GunfireParticles.Value)
            end

            if MuzzleFire then
                MuzzleFire.Lifetime = NumberRange.new(0.05, 0.25)
                MuzzleFire.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Value / 357),
                    NumberSequenceKeypoint.new(0.5, (math.clamp((Value / 15) ^ 1.4 * 0.1, 2, 10))),
                    (NumberSequenceKeypoint.new(1, (math.clamp((Value / 8) ^ 1.4 * 0.5, 2, 30)))),
                })

                u2[1].Attachment.MuzzleFire:Emit(v8 * shared.GunfireParticles.Value)
            end

            if MuzzleSparks then
                MuzzleSparks.SpreadAngle = Vector2.new(math.clamp(Value / 4, 0, 10), (math.clamp(Value / 4, 0, 60)))
                MuzzleSparks.RotSpeed = NumberRange.new(0.05, 0.25)
                MuzzleSparks.Rotation = NumberRange.new(-85, 85)
                MuzzleSparks.Drag = 4
                MuzzleSparks.Speed = NumberRange.new(2, (math.clamp((Value / 20) ^ 2 * 2, 2, 200)))
                MuzzleSparks.Lifetime = NumberRange.new(math.clamp((Value / 90) ^ 2 * 0.1, 0.2, 20), (math.clamp((Value / 30) ^ 2 * 0.1, 0.2, 20)))
                MuzzleSparks.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Value * 2 / 357),
                    NumberSequenceKeypoint.new(0.1, (math.clamp((Value * 2 / 5) ^ 1.4 * 0.1, 1, 80))),
                    (NumberSequenceKeypoint.new(1, (math.clamp(Value ^ 1.4 * 0.025, 1, 80)))),
                })

                u2[1].Attachment.MuzzleSparks:Emit(v8 * shared.GunfireParticles.Value * 2)
            end

            if MuzzleFlash then
                MuzzleFlash.Lifetime = NumberRange.new(0.05, 0.25)
                MuzzleFlash.Squash = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Value / 100),
                    (NumberSequenceKeypoint.new(1, Value / 600)),
                })
                MuzzleFlash.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, Value / 357),
                    NumberSequenceKeypoint.new(0.3, (math.clamp((Value / 5) ^ 1.4 * 0.5, 4, 50))),
                    (NumberSequenceKeypoint.new(1, (math.clamp((Value / 5) ^ 1.7 * 0.6, 5, 50)))),
                })

                u2[1].Attachment.MuzzleFlash:Emit(1)
            end

            if BarrelSparks then
                BarrelSparks.Drag = 3
                BarrelSparks.Speed = NumberRange.new(5, 200)
                BarrelSparks.Lifetime = NumberRange.new(math.clamp((Value / 30) ^ 2 * 0.1, 0.2, 3), (math.clamp((Value / 20) ^ 2 * 0.1, 0.2, 3)))

                u2[1].Attachment.BarrelSparks:Emit(v8 * shared.GunfireParticles.Value * 4)
            end

            task.delay(
                0.4,
                function() -- Line: 217; upvalues: AfterSmoke (val), Value (val)
                    if AfterSmoke then
                        AfterSmoke.Enabled = true
                        local Attribute = AfterSmoke:GetAttribute("TimeLength")

                        if not Attribute then
                            task.wait(math.sqrt(Value) * 0.12)
                        else
                            task.wait(Attribute)
                        end

                        AfterSmoke.Enabled = false
                    end
                end
            )

            task.defer(function() -- Line: 229; upvalues: u2 (val), Value (val)
                local MuzzleLight = u2[1].Attachment:FindFirstChild("MuzzleLight")

                if MuzzleLight then
                    MuzzleLight.Brightness = math.sqrt(Value) / 15
                    MuzzleLight.Range = math.sqrt(Value) * 2.5
                    MuzzleLight.Enabled = shared.GunfireLights.Value

                    task.wait(math.sqrt(Value) * 0.02)

                    MuzzleLight.Enabled = false
                end
            end)
        end

        if u2[4] then
            local TweenService, v9
            local _next = next
            local Children, Children_2 = u2[4]:GetChildren()

            for k, v in _next, Children, Children_2 do
                if v:IsA("ParticleEmitter") then
                    v:Emit(5)
                end

                if v:IsA("PointLight") and shared.GunfireLights.Value then
                    v.Brightness = 2
                    TweenService = game:GetService("TweenService")
                    v9 = TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)

                    TweenService:Create(
                        v,
                        v9,
                        {Brightness = 0}
                    ):Play()
                end
            end
        end
    end
end)