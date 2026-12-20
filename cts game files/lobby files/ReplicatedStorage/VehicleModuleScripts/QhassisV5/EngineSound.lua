-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.EngineSound
-- Decompile time: 14.02 ms

local TweenService = game:GetService("TweenService")
local u5 = {}
u5.__index = u5

function u5.new() -- Line: 6; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1._active = false
    v1.engineSound = nil
    v1.whirSound = nil
    v1.whineSound = nil
    v1.trackSlow = nil
    v1.skidSound = nil
    v1.trackFast = nil
    v1.divFactor = 8
    v1.idlePitch = 0.3
    v1.whineOrigPitch = 1
    v1.whineDivFactor = 1
    v1.eq = nil
    v1.distortion = nil
    v1._prevGear = 1
    v1._engineOnConn = nil

    return v1
end

function u5.init(a1, a2) -- Line: 33; types: a1: table, a2: userdata
    local HullStr = a2:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") then
        local Hull = a2:FindFirstChild("Hull")

        if not Hull then
            warn("[EngineSound] Hull folder not found")
            return
        end

        local v1 = Hull:FindFirstChild(HullStr.Value)

        if not v1 then
            warn("[EngineSound] Hull model '" .. HullStr.Value .. "' not found")
            return
        end

        for i, j in v1:GetDescendants() do
            if j:IsA("Sound") then
                if j.Name == "Engine" then
                    a1.engineSound = j
                elseif j.Name == "Whir" then
                    a1.whirSound = j
                elseif j.Name == "Whine" then
                    a1.whineSound = j
                    a1.whineOrigPitch = j.PlaybackSpeed
                end
            end
        end

        if not a1.engineSound then
            warn("[EngineSound] No 'Engine' sound found in", v1:GetFullName())
            return
        end

        local v2 = a1.engineSound:FindFirstChild("DivFactor")

        if v2 and v2:IsA("NumberValue") then
            a1.divFactor = v2.Value
        end

        v2 = a1.engineSound:FindFirstChild("IdlePitch")

        if v2 and v2:IsA("NumberValue") then
            a1.idlePitch = v2.Value
        end

        a1.eq = a1.engineSound:FindFirstChildWhichIsA("EqualizerSoundEffect")
        a1.distortion = a1.engineSound:FindFirstChildWhichIsA("DistortionSoundEffect")

        if a1.whineSound then
            a1.whineDivFactor = a1.whineSound:GetAttribute("DivFactor") or 1
        end

        v2 = v1:FindFirstChild("HullNode") or a2:FindFirstChild("HullNode")

        if v2 then
            a1.trackSlow = v2:FindFirstChild("TrackSoundSlow")
            a1.trackFast = v2:FindFirstChild("TrackSoundFast")
            local v3 = if not (v1:GetAttribute("Wheeled") == true) then
                "rbxassetid://122588557195414"
            else
                "rbxassetid://112851268328371"
            local v4 = v2:FindFirstChild("SkidSound")

            if v4 then
                v4.SoundId = v3
            else
                v4 = Instance.new("Sound")
                v4.Name = "SkidSound"
                v4.SoundId = v3
                v4.Volume = 0
                v4.Looped = true
                v4.RollOffMinDistance = 10
                v4.RollOffMaxDistance = 500
                v4.SoundGroup = (game:GetService("SoundService")):FindFirstChild("Sounds")
                v4.Parent = v2
            end

            a1.skidSound = v4
        end

        a1:_startSounds()

        a1._active = true
        a1:_bindEngineOn(a2)

        return
    end

    warn("[EngineSound] HullStr not found or not a StringValue")
end

function u5:_setEnginePlaying(a2) -- Line: 116; types: self: table, a2: boolean
    if not a2 then
        if self._active then
            self:stop()
        end

        return
    end

    if self._active then
        return
    end

    self:_startSounds()

    self._active = true
end

function u5:_bindEngineOn(a2) -- Line: 129; types: self: table, a2: userdata
    local function wire(a1) -- Line: 130; upvalues: self (val); types: a1: userdata
        if not self._engineOnConn and a1:IsA("BoolValue") then
            self._engineOnConn = a1.Changed:Connect(function() -- Line: 132; upvalues: self (upval), a1 (val)
                self:_setEnginePlaying(a1.Value)
            end)
        end
    end

    local EngineOn = a2:FindFirstChild("EngineOn")

    if not EngineOn then
        task.spawn(function() -- Line: 142; upvalues: a2 (val), self (val)
            local EngineOn = a2:WaitForChild("EngineOn", 15)

            if EngineOn and not self._engineOnConn then
                if not EngineOn:IsA("BoolValue") then
                    return
                end

                self._engineOnConn = EngineOn.Changed:Connect(function()
                    -- Line: 132
                    -- upvalues: self (upval), EngineOn (val)
                    self:_setEnginePlaying(EngineOn.Value)
                end)
            end
        end)
        return
    end

    if self._engineOnConn or not EngineOn:IsA("BoolValue") then
        return
    end

    self._engineOnConn = EngineOn.Changed:Connect(function() -- Line: 132; upvalues: self (val), EngineOn (val)
        self:_setEnginePlaying(EngineOn.Value)
    end)
end

function u5:_startSounds() -- Line: 149
    if self.engineSound then
        self.engineSound.PlaybackSpeed = self.idlePitch
        self.engineSound:Play()
    end

    if self.whirSound then
        self.whirSound.PlaybackSpeed = self.idlePitch * 1.2
        self.whirSound:Play()
    end

    if self.whineSound then
        self.whineSound:Play()
    end

    if self.trackSlow then
        self.trackSlow:Play()
    end

    if self.trackFast then
        self.trackFast:Play()
    end

    if self.skidSound then
        self.skidSound:Play()
    end
end

function u5:stop() -- Line: 172
    if self.engineSound then
        self.engineSound.Playing = false
    end

    if self.whirSound then
        self.whirSound.Playing = false
    end

    if self.whineSound then
        self.whineSound.Playing = false
    end

    if self.trackSlow then
        self.trackSlow.Playing = false
    end

    if self.trackFast then
        self.trackFast.Playing = false
    end

    if self.skidSound then
        self.skidSound.Playing = false
        self.skidSound.Volume = 0
    end

    self._active = false
end

function u5.step(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 195
    -- upvalues: TweenService (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: number, a9: number?
    -- types: a10: number?
    if a1._active and a1.engineSound then
        local v1 = a9 or 0
        local v2 = a10 or 1
        local v3 = os.clock()
        local v4 = v3 - (a1._lastStepClock or v3)
        a1._lastStepClock = v3
        v3 = math.clamp((a2 - a7) / (a8 - a7), 0, 1)
        local v5 = false

        if (math.abs(a5)) < 0.01 then
            v5 = (math.abs(a6)) < 0.01
        end

        local v6 = v5 ~= a1._prevIsIdle
        local v7 = a1.idlePitch + v3 / a1.divFactor
        local v8 = 1 - math.exp(-v4 / (if not v5 then 0.1 else 0.8))
        local engineSound = a1.engineSound
        engineSound.PlaybackSpeed = engineSound.PlaybackSpeed
            + (v7 - a1.engineSound.PlaybackSpeed) * v8

        if a1.whirSound then
            a1.whirSound.PlaybackSpeed = v7 * 1.2
        end

        if a1.whineSound then
            a1.whineSound.PlaybackSpeed = a1.whineOrigPitch + v3 / a1.whineDivFactor
        end

        if a3 ~= a1._prevGear then
            a1._prevGear = a3

            if a1.whineSound then
                local v9 = a1.whineSound:FindFirstChildWhichIsA("FlangeSoundEffect")

                if v9 then
                    v9.Depth = 0.6
                    TweenService:Create(
                        v9,
                        TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out),
                        {Depth = 0}
                    ):Play()
                end
            end
        end

        if a1.eq and v6 then
            if not v5 then
                TweenService:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear),
                    {HighGain = 2, LowGain = 5, MidGain = 0}
                ):Play()
            else
                TweenService:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear),
                    {HighGain = -5, LowGain = -3, MidGain = -2}
                ):Play()
            end
        end

        if a1.distortion then
            v7 = if not v5 then math.clamp(v3 * 0.6, 0, 0.6) else 0
            local distortion = a1.distortion
            distortion.Level = distortion.Level + (v7 - a1.distortion.Level) * v8
        end

        if v6 then
            local engineSound_2 = a1.engineSound
            TweenService:Create(
                engineSound_2,
                TweenInfo.new(0.6, Enum.EasingStyle.Linear),
                {RollOffMinDistance = if not v5 then 250 else 30}
            ):Play()
        end

        if a1.trackSlow or a1.trackFast then
            v8 = math.abs(a4)
            v6 = math.clamp(v2, 0, 1)

            if a1.trackSlow then
                a1.trackSlow.PlaybackSpeed = v8 ^ 0.5 / 3
                a1.trackSlow.Volume = math.clamp(1.2 - v8 ^ 3 / 3000, 0, 1.2) * 2 * v6
            end

            if a1.trackFast then
                a1.trackFast.PlaybackSpeed = v8 ^ 0.5 / 6
                a1.trackFast.Volume = math.clamp(v8 ^ 3 / 3000, 0, 1.2) * 3 * v6
            end
        end

        if a1.skidSound then
            v3 = 0
            local v10 = 1

            if v1 > 0.15 then
                local v11 = math.abs(a4)

                if v11 > 2 then
                    v11 = math.sqrt((math.clamp((v1 - 0.15) / 0.6, 0, 1)))
                    local v12 = math.clamp(math.abs(a4) / 120, 0, 1)
                    v3 = (v11 * 0.5 + 0.3) * 0.5
                    v10 = v11 * 0.4 + 0.3 + v12 * 0.3
                end
            end

            local skidSound = a1.skidSound
            skidSound.Volume = skidSound.Volume
                + (v3 - a1.skidSound.Volume) * (1 - math.exp(-v4 / 0.07))
            a1.skidSound.PlaybackSpeed = v10
        end

        a1._prevIsIdle = v5
    end
end

return u5