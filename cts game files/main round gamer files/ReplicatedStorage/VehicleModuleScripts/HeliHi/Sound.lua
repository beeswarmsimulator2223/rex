-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Sound
-- Decompile time: 42.52 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.aircraft = nil
    v1.rotorSound = nil
    v1.transmissionSound = nil
    v1.turbineSound = nil
    v1.bladeVortexSound = nil
    v1.tailRotorSound = nil
    v1.exhaustSound = nil
    v1.exhaustNozzle = nil
    v1.turbineCurrentVolume = 0
    v1.tailRotorCurrentVolume = 0
    v1.soundReplicationEvent = (game:GetService("ReplicatedStorage")):FindFirstChild("SoundReplication")
    v1.lastReplicateTime = 0
    v1.replicateInterval = 0.1
    v1.SPEED_OF_SOUND = 1224.51
    v1.DOPPLER_SMOOTHING = 0.15
    v1.dopplerShift = 1
    v1.lastCameraPos = nil
    v1.lastDopplerTime = tick()
    v1.lastDistance = nil
    v1.lastsend = tick()

    v1:InitializeSounds()

    return v1
end

function u0:InitializeSounds() -- Line: 41
    local EqualizerSoundEffect, _soundEQs, v1

    if not self.model then
        return
    end

    local Sounds = self.model:FindFirstChild("Sounds")

    if Sounds then
        self.rotorSound = Sounds:FindFirstChild("RotorSound")
        self.transmissionSound = Sounds:FindFirstChild("TransmissionSound")
        self.turbineSound = Sounds:FindFirstChild("TurbineSound")
        self.bladeVortexSound = Sounds:FindFirstChild("BladeVortexSound")
        self.tailRotorSound = Sounds:FindFirstChild("TailRotorSound")
        self.exhaustSound = Sounds:FindFirstChild("ExhaustSound")
        self.windSound = Sounds:FindFirstChild("Wind")
    end

    local v2 = self

    for k, v in pairs(self.model.Parent:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "SoundNode" then
            if not v2.rotorSound then
                v2.rotorSound = v:FindFirstChild("RotorSound")
            end

            if not v2.transmissionSound then
                v2.transmissionSound = v:FindFirstChild("TransmissionSound")
            end

            if not v2.turbineSound then
                v2.turbineSound = v:FindFirstChild("TurbineSound")
            end

            if not v2.bladeVortexSound then
                v2.bladeVortexSound = v:FindFirstChild("BladeVortexSound")
            end

            if not v2.tailRotorSound then
                v2.tailRotorSound = v:FindFirstChild("TailRotorSound")
            end

            if not v2.exhaustSound then
                v2.exhaustSound = v:FindFirstChild("ExhaustSound")
            end
        end
    end

    v2.replicate = {
        v2.rotorSound,
        v2.transmissionSound,
        v2.turbineSound,
        v2.tailRotorSound,
        v2.exhaustSound,
    }

    if v2.rotorSound then
        v2.rotorSound.Looped = true
        v2.rotorBaseVolume = v2.rotorSound.Volume
        v2.rotorBasePitch = v2.rotorSound.PlaybackSpeed
    end

    if v2.transmissionSound then
        v2.transmissionSound.Looped = true
        v2.transmissionBaseVolume = v2.transmissionSound.Volume
        v2.transmissionBasePitch = v2.transmissionSound.PlaybackSpeed
    end

    if v2.turbineSound then
        v2.turbineSound.Looped = true
        v2.turbineBaseVolume = v2.turbineSound.Volume
        v2.turbineBasePitch = v2.turbineSound.PlaybackSpeed
    end

    if v2.tailRotorSound then
        v2.tailRotorSound.Looped = true
        v2.tailRotorBaseVolume = v2.tailRotorSound.Volume
        v2.tailRotorBasePitch = v2.tailRotorSound.PlaybackSpeed
    end

    if v2.bladeVortexSound then
        v2.bladeVortexSound.Looped = true
        v2.bviBaseVolume = v2.bladeVortexSound.Volume * 2.5
        v2.bviBasePitch = v2.bladeVortexSound.PlaybackSpeed
    end

    if v2.exhaustSound then
        v2.exhaustSound.Looped = true
        v2.exhaustBaseVolume = v2.exhaustSound.Volume
        v2.exhaustBasePitch = v2.exhaustSound.PlaybackSpeed
    end

    if v2.windSound then
        v2.windSound.Looped = true
        v2.windBaseVolume = v2.windSound.Volume
        v2.windBasePitch = v2.windSound.PlaybackSpeed
        v2.windEQ = v2.windSound:FindFirstChildOfClass("EqualizerSoundEffect")

        if v2.windEQ then
            v2.windBaseLowGain = v2.windEQ.LowGain
        end

        v2._smoothedGLoad = 0
        v2._prevLocalVelY = nil
        local LocalPlayer = game:GetService("Players").LocalPlayer
        local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            v2.windSound.Parent = PlayerGui
        end
    end

    v2.exhaustNozzle = v2.model.Parent:FindFirstChild("ExhaustNozzle", true)
    local BasePart = v2.model.Parent:FindFirstChildWhichIsA("BasePart")
        or v2.model:FindFirstChildWhichIsA("BasePart")
    v2.aircraft = BasePart
    v2._soundEQs = {}

    for i, i2 in ipairs({
        v2.rotorSound,
        v2.transmissionSound,
        v2.turbineSound,
        v2.bladeVortexSound,
        v2.tailRotorSound,
        v2.exhaustSound,
    }) do
        if i2 then
            EqualizerSoundEffect = i2:FindFirstChildOfClass("EqualizerSoundEffect")

            if EqualizerSoundEffect then
                _soundEQs = v2._soundEQs
                v1 = {
                    eq = EqualizerSoundEffect,
                    baseHigh = EqualizerSoundEffect.HighGain,
                    baseMid = EqualizerSoundEffect.MidGain,
                    baseLow = EqualizerSoundEffect.LowGain,
                }
                _soundEQs[i2] = v1
            end
        end
    end
end

function u0.SetFirstPerson(a1, a2) -- Line: 159; types: a1: table, a2: boolean
    a1._isFirstPerson = not not a2
end

function u0:CalculateDoppler() -- Line: 163
    if self.model and self.model.Parent then
        local v1
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            self.dopplerShift = 1
            return
        end

        local v2 = tick()
        local v3 = v2 - self.lastDopplerTime
        local Position = CurrentCamera.CFrame.Position

        if self.lastCameraPos and v3 > 0 then
            v1 = (Position - self.lastCameraPos) / v3
        end

        v1 = self.model.Parent:FindFirstChild("SoundNode", true)

        if v1 and v1:IsA("BasePart") then
            local Position_2 = v1.Position
            local AssemblyLinearVelocity = v1.AssemblyLinearVelocity
            local Magnitude = (Position_2 - Position).Magnitude

            if not (Magnitude > 0.01) then
                self.dopplerShift = 1
            else
                local v4 = 0

                if self.lastDistance and v3 > 0 then
                    v4 = (self.lastDistance - Magnitude) / v3
                end

                self.lastDistance = Magnitude
                self.dopplerShift = self.dopplerShift
                    + ((math.clamp((self.SPEED_OF_SOUND + v4) / self.SPEED_OF_SOUND, 0.6, 1.5))
                        - self.dopplerShift)
                        * self.DOPPLER_SMOOTHING
            end

            self.lastCameraPos = Position
            self.lastDopplerTime = v2

            return
        end

        self.dopplerShift = 1
        self.lastCameraPos = Position
        self.lastDopplerTime = v2
    end
end

function u0:_updateDistanceMuffling() -- Line: 213
    if not self._soundEQs then
        return
    end

    local v1 = math.clamp(((self.lastDistance or 0) - 400) / 3600, 0, 1)

    for k, v in pairs(self._soundEQs) do
        v.eq.HighGain = v.baseHigh + v1 * -80
        v.eq.MidGain = v.baseMid + v1 * -50
        v.eq.LowGain = v.baseLow + v1 * 2
    end
end

function u0:_calculateBVIIntensity(a2, a3, a4, a5) -- Line: 233
    local STUDS_PER_METER = self.config.STUDS_PER_METER
    local v1 = a2 / STUDS_PER_METER
    local v2 = a3 / STUDS_PER_METER * 1.94384

    if v1 >= -0.1 then
        return 0
    end

    if not (a5 < 0.4) and not (a4 < 0.02) then
        local v3 = math.abs(v1)

        if v3 < 0.5 then
            v1 = v3 / 0.5

            if v2 <= 5 then
                return v1 * 0.4
            end

            if v2 <= 20 then
                v3 = 0.4 + (v2 - 5) / 15 * 0.6
                return v1 * v3
            end

            if v2 <= 60 then
                return v1 * 1
            end

            if not (v2 <= 110) then
                return 0
            end

            v3 = 1 - (v2 - 60) / 50

            return v1 * v3
        end

        if v3 <= 5 then
            if v2 <= 5 then
                return 0.4
            end

            if v2 <= 20 then
                v3 = 0.4 + (v2 - 5) / 15 * 0.6
                return v1 * v3
            end

            if v2 <= 60 then
                return v1 * 1
            end

            if not (v2 <= 110) then
                return 0
            end

            v3 = 1 - (v2 - 60) / 50

            return v1 * v3
        end

        if not (v3 <= 12) then
            return 0
        end

        v1 = 1 - (v3 - 5) / 7

        if v2 <= 5 then
            return v1 * 0.4
        end

        if v2 <= 20 then
            v3 = 0.4 + (v2 - 5) / 15 * 0.6
            return v1 * v3
        end

        if v2 <= 60 then
            return v1 * 1
        end

        if not (v2 <= 110) then
            return 0
        end

        v3 = 1 - (v2 - 60) / 50

        return v1 * v3
    end

    return 0
end

function u0:_getBVIDirectionalVolume(a2) -- Line: 273; types: self: table, a2: number
    if not self.aircraft then
        return a2
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return a2
    end

    local v1 = CurrentCamera.CFrame.Position - self.aircraft.Position

    if v1.Magnitude < 0.1 then
        return a2
    end

    local v2 = v1.Magnitude / self.config.STUDS_PER_METER
    local v3 = if not (v2 < 15) then
        if not (v2 <= 150) then if not (v2 <= 600) then 0 else 1 - (v2 - 150) / 450 else 1
    else
        v2 / 15
    local v4 = self.aircraft.CFrame:VectorToObjectSpace(v1.Unit)
    v1 = -v4.Z
    local X = v4.X
    v4 = math.deg((math.asin((math.clamp(math.abs(v4.Y), 0, 1)))))
    local v5 = if not (v4 < 35) then if not (v4 <= 70) then 0.2 else 1 - (v4 - 35) / 35 * 0.8 else 1
    v1 = (math.clamp((v1 + 1) / 2, 0, 1)) * 0.6 + 0.4

    return a2 * v3 * v5 * v1
end

function u0:_getExhaustConeVolume(a2) -- Line: 320; types: self: table, a2: number
    if not self.exhaustNozzle then
        return a2
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return a2
    end

    local LookVector = self.exhaustNozzle.CFrame.LookVector
    local v1 = CurrentCamera.CFrame.Position - self.exhaustNozzle.Position

    if v1.Magnitude < 0.01 then
        return a2
    end

    return a2
        * (1
            - math.clamp((math.deg((math.acos((math.clamp(LookVector:Dot(v1.Unit), -1, 1))))) - 108) / 72, 0, 1))
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 345
    local v1, v2
    tick()

    local v3 = a2 / a1.config.ROTOR_MAX_RPM
    local v4 = a3 / a4

    if a1.rotorSound then
        if v3 > 0.01 and not a1.rotorSound.IsPlaying then
            a1.rotorSound:Play()
        end

        v1 = (v3 - 0.5) * 0.6
        v2 = a5 * 0.1 * v3
        a1.rotorSound.PlaybackSpeed = a1.rotorBasePitch + v1 + v2
        v2 = v3 * 0.8
        v1 = a5 * 0.8 * v3
        a1.rotorSound.Volume = math.clamp(a1.rotorBaseVolume * (v2 + v1), 0, a1.rotorBaseVolume)

        if v3 < 0.01 and a1.rotorSound.IsPlaying then
            a1.rotorSound:Stop()
        end
    end

    if a1.transmissionSound then
        if v3 > 0.01 and not a1.transmissionSound.IsPlaying then
            a1.transmissionSound:Play()
        end

        v1 = (v3 - 0.5) * 0.5
        a1.transmissionSound.PlaybackSpeed = a1.transmissionBasePitch + v1
        v1 = v3 * 0.8
        a1.transmissionSound.Volume = math.clamp(a1.transmissionBaseVolume * v1, 0, a1.transmissionBaseVolume)

        if v3 < 0.01 and a1.transmissionSound.IsPlaying then
            a1.transmissionSound:Stop()
        end
    end

    if a1.tailRotorSound then
        if v3 > 0.01 then
            if not a1.tailRotorSound.IsPlaying then
                a1.tailRotorSound:Play()

                a1.tailRotorCurrentVolume = 0
            end

            v1 = (v3 * 4.5 - 2.25) * 0.1
            v2 = math.abs(a9) * 1.5
            a1.tailRotorSound.PlaybackSpeed = a1.tailRotorBasePitch + v1 + v2
            a1.tailRotorCurrentVolume = a1.tailRotorCurrentVolume
                + (v3 * 0.1 + (math.abs(a9)) * 0.5 - a1.tailRotorCurrentVolume) * 0.8
                    * a11
            a1.tailRotorSound.Volume = math.clamp(a1.tailRotorBaseVolume * a1.tailRotorCurrentVolume, 0, a1.tailRotorBaseVolume)
        elseif a1.tailRotorSound.IsPlaying then
            a1.tailRotorCurrentVolume = math.max(0, a1.tailRotorCurrentVolume - 1 * a11)
            a1.tailRotorSound.Volume = a1.tailRotorBaseVolume * a1.tailRotorCurrentVolume

            if a1.tailRotorCurrentVolume < 0.01 then
                a1.tailRotorSound:Stop()
            end
        end
    end

    if a1.turbineSound then
        if v4 > 0.01 then
            if not a1.turbineSound.IsPlaying then
                a1.turbineSound:Play()

                a1.turbineCurrentVolume = 0
            end

            v1 = (v4 - 0.5) * 1
            a1.turbineSound.PlaybackSpeed = a1.turbineBasePitch + v1
            a1.turbineCurrentVolume = a1.turbineCurrentVolume
                + (0.3 + v4 * 0.7 - a1.turbineCurrentVolume) * 0.8 * a11
            a1.turbineSound.Volume = math.clamp(a1.turbineBaseVolume * a1.turbineCurrentVolume, 0, a1.turbineBaseVolume)
        elseif a1.turbineSound.IsPlaying then
            a1.turbineCurrentVolume = math.max(0, a1.turbineCurrentVolume - 1 * a11)
            a1.turbineSound.Volume = a1.turbineBaseVolume * a1.turbineCurrentVolume

            if a1.turbineCurrentVolume < 0.01 then
                a1.turbineSound:Stop()
            end
        end
    end

    if a1.exhaustSound then
        if v4 > 0.01 then
            if not a1.exhaustSound.IsPlaying then
                a1.exhaustSound:Play()

                a1.exhaustCurrentVolume = 0
            end

            v1 = (v4 - 0.5) * 0.8
            a1.exhaustSound.PlaybackSpeed = a1.exhaustBasePitch + v1
            v1 = 0.2 + v4 * 0.8
            a1.exhaustCurrentVolume = (a1.exhaustCurrentVolume or 0)
                + (v1 - (a1.exhaustCurrentVolume or 0)) * 0.8 * a11
            v1 = math.clamp(a1.exhaustBaseVolume * a1.exhaustCurrentVolume, 0, a1.exhaustBaseVolume)
            a1.exhaustSound.Volume = a1:_getExhaustConeVolume(v1)
        elseif a1.exhaustSound.IsPlaying then
            a1.exhaustCurrentVolume = math.max(0, (a1.exhaustCurrentVolume or 0) - 1 * a11)
            v1 = a1.exhaustBaseVolume * a1.exhaustCurrentVolume
            a1.exhaustSound.Volume = a1:_getExhaustConeVolume(v1)

            if a1.exhaustCurrentVolume < 0.01 then
                a1.exhaustSound:Stop()
            end
        end
    end

    v4 = a6 / a1.config.STUDS_PER_METER
    local Magnitude = a8.Magnitude
    v4 = a1:_calculateBVIIntensity(a6, a7, a5, v3)

    if a1.bladeVortexSound then
        if v4 > 0 then
            if not a1.bladeVortexSound.IsPlaying then
                a1.bladeVortexSound:Play()
            end

            v3 = a1.bviBasePitch * (1 - (1 - v4) * 0.05)
            a1.bladeVortexSound.PlaybackSpeed = math.clamp(a1.bladeVortexSound.PlaybackSpeed + (v3 - a1.bladeVortexSound.PlaybackSpeed) * 2 * a11, a1.bviBasePitch * 0.95, a1.bviBasePitch * 1.05)
            v3 = a1:_getBVIDirectionalVolume(a1.bviBaseVolume * v4)
            a1.bladeVortexSound.Volume = a1.bladeVortexSound.Volume
                + (v3 - a1.bladeVortexSound.Volume) * 2 * a11
        elseif a1.bladeVortexSound.IsPlaying then
            a1.bladeVortexSound.Volume = math.max(0, a1.bladeVortexSound.Volume - a1.bviBaseVolume * 1.5 * a11)

            if a1.bladeVortexSound.Volume < 0.001 then
                a1.bladeVortexSound:Stop()

                a1.bladeVortexSound.Volume = 0
            end
        end
    end

    if a1.windSound then
        v4 = a1.config.STUDS_PER_METER or 3.57
        local METERS_PER_SECOND_TO_KNOTS = a1.config.METERS_PER_SECOND_TO_KNOTS
        local speed = if not a1.config.DRAG_CURVE then
            a1.config.VNE_KTS or 120
        else
            if not (#a1.config.DRAG_CURVE > 0) then
                a1.config.VNE_KTS or 120
            else
                a1.config.DRAG_CURVE[#a1.config.DRAG_CURVE].speed
        v1 = math.clamp((a7 / v4 * (METERS_PER_SECOND_TO_KNOTS or 1.94384) - 25) / math.max(speed - 25, 1), 0, 1)
        local v5 = if not a1._isFirstPerson then 0 else 1

        if v1 > 0.01 and v5 > 0 and not a1.windSound.IsPlaying then
            a1.windSound:Play()
        end

        v2 = a1.windBaseVolume * v1 * v5
        local v6 = a1.windBasePitch * (v1 * 0.6 + 0.7)
        local v7 = 1 - math.exp(-4 * a11)
        a1.windSound.Volume = a1.windSound.Volume + (v2 - a1.windSound.Volume) * v7
        a1.windSound.PlaybackSpeed = a1.windSound.PlaybackSpeed
            + (v6 - a1.windSound.PlaybackSpeed) * v7

        if a1.windEQ and a1.windBaseLowGain then
            local GRAVITY = a1.config.GRAVITY or workspace.Gravity
            v2 = GRAVITY / v4
            v6 = 0

            if a1._prevLocalVelY and a11 > 0 then
                v6 = (a10.Y - a1._prevLocalVelY) / a11 / v4 / v2
            end

            a1._prevLocalVelY = a10.Y
            a1._smoothedGLoad = a1._smoothedGLoad + (v6 - a1._smoothedGLoad) * 0.15
            v6 = a1.windBaseLowGain
                + (math.min((math.max(0, (math.abs(a1._smoothedGLoad)) - 1)) * 4, 12))
            a1.windEQ.LowGain = a1.windEQ.LowGain + (v6 - a1.windEQ.LowGain) * v7
        end

        if v1 < 0.01 then
            if a1.windSound.IsPlaying and a1.windSound.Volume < 0.001 then
                a1.windSound:Stop()
            end
        elseif v5 == 0 and a1.windSound.IsPlaying and a1.windSound.Volume < 0.001 then
            a1.windSound:Stop()
        end
    end

    a1:CalculateDoppler()
    a1:_updateDistanceMuffling()

    v2 = tick()
    local lastsend = a1.lastsend or tick()
    v1 = v2 - lastsend

    if v1 >= 1 then
        local v8, v9
        a1.lastsend = tick()
        v1 = {}

        for k, v in pairs(a1.replicate) do
            if v ~= a1.exhaustSound or not v then
                v8 = tostring(v)
                v1[v8] = {
                    PlaybackSpeed = v.PlaybackSpeed,
                    Volume = v.Volume,
                    Playing = v.Playing,
                }
            else
                v8 = math.clamp(a1.exhaustBaseVolume * (a1.exhaustCurrentVolume or 0), 0, a1.exhaustBaseVolume)
                v9 = tostring(v)
                v1[v9] = {PlaybackSpeed = v.PlaybackSpeed, Volume = v8, Playing = v.Playing}
            end
        end

        a1.soundReplicationEvent:FireServer(a1.replicate, v1)
    end

    if a1.rotorSound then
        a1.rotorSound.PlaybackSpeed = a1.rotorSound.PlaybackSpeed * a1.dopplerShift
        a1.rotorSound.Volume = a1.rotorSound.Volume * a1.dopplerShift
    end

    if a1.transmissionSound then
        a1.transmissionSound.PlaybackSpeed = a1.transmissionSound.PlaybackSpeed * a1.dopplerShift
        a1.transmissionSound.Volume = a1.transmissionSound.Volume * a1.dopplerShift
    end

    if a1.tailRotorSound then
        a1.tailRotorSound.PlaybackSpeed = a1.tailRotorSound.PlaybackSpeed * a1.dopplerShift
        a1.tailRotorSound.Volume = a1.tailRotorSound.Volume * a1.dopplerShift
    end

    if a1.turbineSound then
        a1.turbineSound.PlaybackSpeed = a1.turbineSound.PlaybackSpeed * a1.dopplerShift
        a1.turbineSound.Volume = a1.turbineSound.Volume * a1.dopplerShift
    end

    if a1.exhaustSound then
        a1.exhaustSound.PlaybackSpeed = a1.exhaustSound.PlaybackSpeed * a1.dopplerShift
        a1.exhaustSound.Volume = a1.exhaustSound.Volume * a1.dopplerShift
    end

    if a1.bladeVortexSound then
        a1.bladeVortexSound.Volume = a1.bladeVortexSound.Volume * a1.dopplerShift
    end
end

function u0.Cleanup(a1) -- Line: 612
    if a1.rotorSound then
        a1.rotorSound:Stop()
    end

    if a1.transmissionSound then
        a1.transmissionSound:Stop()
    end

    if a1.turbineSound then
        a1.turbineSound:Stop()
    end

    if a1.bladeVortexSound then
        a1.bladeVortexSound:Stop()
    end

    if a1.tailRotorSound then
        a1.tailRotorSound:Stop()
    end

    if a1.exhaustSound then
        a1.exhaustSound:Stop()
    end
end

return u0