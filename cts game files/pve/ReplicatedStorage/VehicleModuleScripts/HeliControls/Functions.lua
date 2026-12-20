-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.Functions
-- Decompile time: 41.04 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
return {
    init = function(a1) -- Line: 4; upvalues: InputPriority (val)
        local Gun = a1.chassis:FindFirstChild("Gun")
        local GunStr = a1.chassis:FindFirstChild("GunStr")
        local v1 = false

        if Gun ~= nil then
            v1 = false

            if GunStr ~= nil then
                v1 = false

                if GunStr.Value ~= "" then
                    v1 = Gun:FindFirstChild(GunStr.Value) ~= nil
                end
            end
        end

        if v1 then
            require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout).markSupported(a1.chassis, "fireMain")

            if shared.isMobile then
                a1.tbl = {}
                task.spawn(function() -- Line: 15; upvalues: a1 (val), InputPriority (upval)
                    local v1, v2
                    local MobileLayout = require(game.ReplicatedStorage.VehicleModuleScripts.MobileLayout)

                    MobileLayout.ensureContainer(a1.plr)

                    local fireMain = MobileLayout.instancesFor("fireMain")

                    if fireMain == nil then
                        fireMain = {false}
                    end

                    a1.tbl = {}
                    local v3 = nil
                    local v4 = nil

                    for i, j in fireMain, v3, v4 do
                        v1 = a1.guiCreatorMS.createFireButtons(a1.plr)
                        v2 = v1[2]

                        if v1[1] then
                            v1[1]:Destroy()
                        end

                        if j then
                            MobileLayout.applyGeometry(v2, j, i)
                        end

                        table.insert(a1.tbl, v2)
                    end

                    for k, v in next, a1.tbl do
                        v1 = v.MouseButton1Down:Connect(function()
                            -- Line: 30
                            -- upvalues: InputPriority (upval), v (val), a1 (upval)
                            if InputPriority.active() then
                                return
                            end

                            ;(game:GetService("TweenService")):Create(
                                v,
                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {
                                    BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value,
                                }
                            ):Play()

                            a1.mouseDown = true
                        end)
                        table.insert(shared.gunConns, v1)

                        v1 = v.MouseButton1Up:Connect(function() -- Line: 37; upvalues: v (val), a1 (upval)
                            (game:GetService("TweenService")):Create(
                                v,
                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                            ):Play()

                            a1.mouseDown = false
                        end)
                        table.insert(shared.gunConns, v1)

                        v1 = v.MouseLeave:Connect(function() -- Line: 43; upvalues: v (val), a1 (upval)
                            (game:GetService("TweenService")):Create(
                                v,
                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
                            ):Play()

                            a1.mouseDown = false
                        end)
                        table.insert(shared.gunConns, v1)
                    end
                end)
            end
        end

        function a1.adjustEQBasedOnDistance(a1, a2, a3, a4, a5) -- Line: 53
            if not (a1 < a2) then
                return a3, a4, a5
            end

            local v1 = a1 / a2

            return a3 * v1, a4 * v1, a5 * v1
        end

        function a1.playFireSound(a1_2) -- Line: 70; upvalues: a1 (val)
            local CannonFire, u101
            local Config = a1_2.Parent:FindFirstChild("Config")

            if not Config then
                CannonFire = script.Parent.Parent.Parent.Config.CannonFire
            else
                CannonFire = Config.CannonFire

                if not CannonFire then
                    CannonFire = script.Parent.Parent.Parent.Config.CannonFire
                end
            end

            if a1.make == 1 then
                u101 = CannonFire:Clone()
                u101.Parent = a1_2
                local PlaybackSpeed_2 = CannonFire.PlaybackSpeed
                local pitch_2 = shared.qtune and shared.qtune.pitch or 1
                u101.PlaybackSpeed = PlaybackSpeed_2 * pitch_2
                local Volume_2 = CannonFire.Volume
                local volume_2 = shared.qtune and shared.qtune.volume or 1
                u101.Volume = Volume_2 * volume_2
                local qfiresound_2 = shared.qfiresound or CannonFire.SoundId
                u101.SoundId = qfiresound_2
                u101.Playing = true
                local Debris = a1.Debris
                local v1 = (math.max(CannonFire.TimeLength, if not shared.qfiresound then 0 else 6))
                    / u101.PlaybackSpeed

                Debris:AddItem(u101, v1)
            else
                if not a1.playstep[CannonFire] then
                    a1.playstep[CannonFire] = 1
                end

                local v2 = CannonFire.Name .. tostring(a1.playstep[CannonFire])
                u101 = a1_2:FindFirstChild(v2)

                if not u101 then
                    u101 = CannonFire:Clone()
                    u101.Name = v2
                    u101.Parent = a1_2
                end

                local playstep_2 = a1.playstep
                playstep_2[CannonFire] = playstep_2[CannonFire] + 1
                local v3 = a1.playstep[CannonFire]

                if a1.make < v3 then
                    a1.playstep[CannonFire] = 1
                end

                local PlaybackSpeed = CannonFire.PlaybackSpeed
                local pitch = shared.qtune and shared.qtune.pitch or 1
                u101.PlaybackSpeed = PlaybackSpeed * pitch
                local Volume = CannonFire.Volume
                local volume = shared.qtune and shared.qtune.volume or 1
                u101.Volume = Volume * volume
                local qfiresound = shared.qfiresound or CannonFire.SoundId
                u101.SoundId = qfiresound
                u101.TimePosition = 0

                u101:Play()
            end

            if a1.playown then
                local v4 = math.abs((workspace.CurrentCamera.CFrame.Position - a1_2.CFrame.Position).Magnitude)
                    / 3.57
                    / 343

                local function playDistantSound()
                    -- Line: 118
                    -- upvalues: CannonFire (val), a1_2 (val), a1 (upval), u101 (ref)
                    debug.profilebegin("playDistantSound")

                    local DistantSound = CannonFire:FindFirstChild("DistantSound")

                    if DistantSound and a1_2.Parent then
                        if not a1.playstep[DistantSound] then
                            a1.playstep[DistantSound] = 1
                        end

                        local v1 = DistantSound.Name .. tostring(a1.playstep[DistantSound])
                        local v2 = a1_2:FindFirstChild(v1)

                        if not v2 then
                            v2 = DistantSound:Clone()
                            v2.Name = v1
                            v2.Parent = a1_2
                        end

                        local playstep_2 = a1.playstep
                        playstep_2[DistantSound] = playstep_2[DistantSound] + 1
                        local v3 = a1.playstep[DistantSound]

                        if a1.make < v3 then
                            a1.playstep[DistantSound] = 1
                        end

                        local Position = workspace.CurrentCamera.CFrame.Position
                        local Position_2 = a1_2.Position
                        local v4 = v2:GetAttribute("Min") * 3.57 or 20
                        local Magnitude = (Position - Position_2).Magnitude
                        v3 = v2:FindFirstChild("EQ")

                        if v3 then
                            local v5, v6, v7 = a1.adjustEQBasedOnDistance(Magnitude, v3:GetAttribute("MaxValsAtDistance") * 3.57, v3:GetAttribute("LowGain"), v3:GetAttribute("MidGain"), v3:GetAttribute("HighGain"))
                            v3.LowGain = v5
                            v3.MidGain = v6
                            v3.HighGain = v7
                        end

                        local Volume = DistantSound.Volume

                        if Magnitude < v4 then
                            Volume = 0
                        end

                        v2.PlaybackSpeed = u101.PlaybackSpeed
                        v2.Volume = Volume * (shared.qtune and shared.qtune.volume or 1)
                        local qfiresound = shared.qfiresound or DistantSound.SoundId
                        v2.SoundId = qfiresound
                        v2.TimePosition = 0

                        v2:Play()
                        debug.profileend()

                        return
                    end

                    debug.profileend()
                end

                if not (v4 < 0.03) then
                    task.delay(v4, playDistantSound)
                else
                    playDistantSound()
                end
            end

            return u101
        end

        a1.FreeCamShake = game.ReplicatedStorage:WaitForChild("FreeCamShake")
        a1.ShakeCalculator = require(game.StarterGui.Freecam.CameraShaker.ShakeConfig)

        function a1.gunFX(a1_2, a2, a3) -- Line: 186; upvalues: a1 (val)
            debug.profilebegin("gunFX")

            local Value = a1_2.Parent.Parent.GunCaliber.Value
            local v1 = a1.ShakeCalculator.calculateShakeGunFX(Value, a3.Position)

            a1.FreeCamShake:Fire(v1.intensity, v1.roughness, v1.fadeIn, v1.fadeOut)

            if a1_2.Name ~= "ATGM" then
                if shared.FCS or not shared.zoomed.Value then
                    v1 = math.clamp((Value / 35) ^ 1.4, 1, 20)

                    if a2[2] then
                        a2[2].Lifetime = NumberRange.new(math.clamp((Value / 35) ^ 2 * 0.1, 0.5, 5), (math.clamp((Value / 10) ^ 2 * 0.2, 2, 20)))
                        a2[2].Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Value / 357),
                            NumberSequenceKeypoint.new(0.06, (math.clamp((Value / 16) ^ 1.4, 1, 60))),
                            NumberSequenceKeypoint.new(0.12, (math.clamp((Value / 14) ^ 1.4, 1, 60))),
                            NumberSequenceKeypoint.new(0.18, (math.clamp((Value / 12) ^ 1.4, 1, 60))),
                            NumberSequenceKeypoint.new(0.3, (math.clamp((Value / 10) ^ 1.4, 1, 60))),
                            (NumberSequenceKeypoint.new(1, (math.clamp((Value / 8) ^ 1.4 * 0.2, 1, 60)))),
                        })
                        a2[2].SpreadAngle = Vector2.new(math.clamp(Value / 4, 0, 45), (math.clamp(Value / 4, 0, 45)))
                        a2[2].Drag = 1
                        a2[2].Speed = NumberRange.new(2, (math.clamp((Value / 22) ^ 2 * 2, 20, 120)))

                        a2[2]:Emit(v1 * shared.GunfireParticles.Value)
                    end

                    if a2[1] then
                        a2[1].Lifetime = NumberRange.new(0.05, 0.25)
                        a2[1].Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Value / 357),
                            NumberSequenceKeypoint.new(0.5, (math.clamp((Value / 15) ^ 1.4 * 0.1, 2, 10))),
                            (NumberSequenceKeypoint.new(1, (math.clamp((Value / 8) ^ 1.4 * 0.5, 2, 30)))),
                        })

                        a2[1]:Emit(v1 * shared.GunfireParticles.Value)
                    end

                    if a2[4] then
                        a2[4].SpreadAngle = Vector2.new(math.clamp(Value / 4, 0, 10), (math.clamp(Value / 4, 0, 60)))
                        a2[4].RotSpeed = NumberRange.new(0.05, 0.25)
                        a2[4].Rotation = NumberRange.new(-85, 85)
                        a2[4].Drag = 4
                        a2[4].Speed = NumberRange.new(2, (math.clamp((Value / 20) ^ 2 * 2, 2, 200)))
                        a2[4].Lifetime = NumberRange.new(math.clamp((Value / 90) ^ 2 * 0.1, 0.2, 20), (math.clamp((Value / 30) ^ 2 * 0.1, 0.2, 20)))
                        a2[4].Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Value * 2 / 357),
                            NumberSequenceKeypoint.new(0.1, (math.clamp((Value * 2 / 5) ^ 1.4 * 0.1, 1, 80))),
                            (NumberSequenceKeypoint.new(1, (math.clamp(Value ^ 1.4 * 0.025, 1, 80)))),
                        })

                        a2[4]:Emit(v1 * shared.GunfireParticles.Value * 2)
                    end

                    if a2[6] then
                        a2[6].Lifetime = NumberRange.new(0.25, 0.4)
                        a2[6].Squash = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Value / 100),
                            (NumberSequenceKeypoint.new(1, Value / 200)),
                        })
                        a2[6].Size = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, Value / 357),
                            NumberSequenceKeypoint.new(0.3, (math.clamp((Value / 5) ^ 1.4 * 0.5, 4, 50))),
                            (NumberSequenceKeypoint.new(1, (math.clamp((Value / 5) ^ 1.7 * 0.6, 5, 50)))),
                        })

                        a2[6]:Emit(1)
                    end

                    if a2[7] then
                        a2[7].Drag = 3
                        a2[7].Speed = NumberRange.new(5, 200)
                        a2[7].Lifetime = NumberRange.new(math.clamp((Value / 30) ^ 2 * 0.1, 0.2, 3), (math.clamp((Value / 20) ^ 2 * 0.1, 0.2, 3)))

                        a2[7]:Emit(v1 * shared.GunfireParticles.Value * 4)
                    end

                    task.delay(
                        0.4,
                        function() -- Line: 251; upvalues: a2 (val), Value (val)
                            if a2[5] then
                                a2[5].Enabled = true
                                task.wait(math.sqrt(Value) * 0.12)

                                a2[5].Enabled = false
                            end
                        end
                    )
                end
            end

            if shared.GunfireLights.Value then
                task.defer(function() -- Line: 261; upvalues: a2 (val), Value (val)
                    if a2[3] then
                        a2[3].Brightness = math.sqrt(Value) / 15
                        a2[3].Range = math.sqrt(Value) * 2.5
                        a2[3].Enabled = true

                        task.wait(math.sqrt(Value) * 0.02)

                        a2[3].Enabled = false
                    end
                end)
            end

            debug.profileend()
        end

        function a1.playReloadSound(a1_2) -- Line: 274; upvalues: a1 (val)
            debug.profilebegin("playReloadSound")

            if 0.2 <= a1.origReloadTime then
                local ReloadSound = a1_2:FindFirstChild("ReloadSound")

                if not ReloadSound then
                    local Config = a1_2.Parent:FindFirstChild("Config")

                    if not Config then
                        local ReloadSound_2 = script.Parent.Parent.Parent.Config:FindFirstChild("ReloadSound")

                        if not ReloadSound_2 then
                            debug.profileend()
                            return
                        end

                        ReloadSound = ReloadSound_2:Clone()
                    else
                        ReloadSound = Config.ReloadSound:Clone()
                    end

                    ReloadSound.Parent = a1_2
                else
                    ReloadSound.TimePosition = 0
                end

                ReloadSound.Playing = true
                ReloadSound.PlaybackSpeed = ReloadSound.TimeLength / a1.ReloadTime
                    * shared.loaderMult
            end

            debug.profileend()
        end

        v1 = a1.mouse.Button1Down:Connect(function() -- Line: 301; upvalues: a1 (val)
            if shared.mouseEn and shared.overMap == false then
                a1.mouseDown = true
            end
        end)

        table.insert(shared.gunConns, v1)

        v1 = a1.mouse.Button1Up:Connect(function() -- Line: 306; upvalues: a1 (val)
            if shared.mouseEn then
                a1.mouseDown = false
            end
        end)
        table.insert(shared.gunConns, v1)

        v1 = a1.UserInputService.InputBegan:Connect(function(a1_2, a2)
            -- Line: 311
            -- upvalues: InputPriority (upval), a1 (val)
            if not a2 and a1_2.KeyCode == Enum.KeyCode.ButtonR2 then
                if not shared.padBuildOwnsTrigger then
                    if not InputPriority.active() then
                        a1.mouseDown = true
                    end
                elseif not shared.padBuildOwnsTrigger() and not InputPriority.active() then
                    a1.mouseDown = true
                end
            end
        end)
        table.insert(shared.gunConns, v1)

        v1 = a1.UserInputService.InputEnded:Connect(function(a1_2, a2) -- Line: 318; upvalues: a1 (val)
            if a1_2.KeyCode == Enum.KeyCode.ButtonR2 then
                a1.mouseDown = false
            end
        end)
        table.insert(shared.gunConns, v1)
    end,
}