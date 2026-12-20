-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Sound
-- Decompile time: 165.00 ms

local RigConversion = require((game:GetService("ReplicatedStorage")):WaitForChild("RigConversion"))
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local u26 = {
    "GearWhine",
    "GearLockClunk",
    "GearDoorThump",
    "TouchdownThump",
    "TouchdownBang",
    "TouchdownRattle",
    "TyreChirp",
}
local u34 = {"ReverseRoar"}
local u36 = {"FlapMotor", "FlapStop"}

local function findSound(a1, a2) -- Line: 33
    if not a1 then
        return nil
    end

    local v1 = a1:FindFirstChild(a2, true)

    return v1 and v1:IsA("Sound") and v1 or nil
end

local u40 = {}
u40.__index = u40

function u40.baseOf(a1) -- Line: 42
    local Attribute = a1:GetAttribute("base_volume")
    local Attribute_2 = a1:GetAttribute("base_pitch")

    if type(Attribute) ~= "number" then
        a1:SetAttribute("base_volume", a1.Volume)
    end

    if type(Attribute_2) ~= "number" then
        a1:SetAttribute("base_pitch", a1.PlaybackSpeed)
    end

    return Attribute, Attribute_2
end

function u40.eqBaseOf(a1) -- Line: 56
    local Attribute = a1:GetAttribute("base_high")
    local Attribute_2 = a1:GetAttribute("base_mid")
    local Attribute_3 = a1:GetAttribute("base_low")

    if type(Attribute) ~= "number"
        or type(Attribute_2) ~= "number"
        or type(Attribute_3) ~= "number" then
        Attribute = a1.HighGain
        Attribute_2 = a1.MidGain
        Attribute_3 = a1.LowGain

        a1:SetAttribute("base_high", Attribute)
        a1:SetAttribute("base_mid", Attribute_2)
        a1:SetAttribute("base_low", Attribute_3)
    end

    return Attribute, Attribute_2, Attribute_3
end

local function ensureGroup(a1) -- Line: 94; upvalues: SoundService (val)
    local mixer = SoundService:FindFirstChild("mixer")
    local vehicles = mixer and mixer:FindFirstChild("vehicles")

    if not vehicles or not vehicles:IsA("SoundGroup") then
        vehicles = SoundService
    end

    local v1 = vehicles:FindFirstChild(a1)

    if not v1 or not v1:IsA("SoundGroup") then
        v1 = Instance.new("SoundGroup")
        v1.Name = a1
        v1.Parent = vehicles
    end

    return v1
end

function u40.new(a1, a2, a3, a4) -- Line: 110; upvalues: u40 (val), RigConversion (val)
    local v1 = setmetatable(
        {},
        u40
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.aircraft = nil
    local v2 = false

    if a4 ~= nil then
        v2 = a4.remote == true
    end

    v1.remote = v2
    v1.engineStatesBuf = {}
    v1.rotorSound = nil
    v1.turbineSound = nil
    v1.exhaustSound = nil
    v1.exhaustNozzle = nil
    v1.SPEED_OF_SOUND = 343 * RigConversion.WorldStudsPerMeter()
    v1.DOPPLER_SMOOTHING = 0.15
    v1.dopplerShift = 1
    v1.lastCameraPos = nil
    v1.lastDopplerTime = tick()
    v1.lastDistance = nil

    v1:InitializeSounds()

    return v1
end

function u40:InitializeSounds() -- Line: 137; upvalues: u40 (val)
    local _ch, ch, v1, v2, v3, v4, v5, v6, v7, v8

    if not self.model then
        return
    end

    self._routed = {}
    self._origGroup = {}

    self:_groups()

    local Sounds = self.model:FindFirstChild("Sounds")

    if Sounds then
        self.rotorSound = Sounds:FindFirstChild("RotorSound")
        self.turbineSound = Sounds:FindFirstChild("TurbineSound")
        self.exhaustSound = Sounds:FindFirstChild("ExhaustSound")
    end

    local v9 = {rotor = "RotorSound", turbine = "TurbineSound", exhaust = "ExhaustSound"}
    local u473 = {}
    self._engineSets = {}
    local _pairs = pairs

    for k, v in _pairs(
        self.heliModules and self.heliModules.Engine or {}
    ) do
        if typeof(v) == "Instance" and v:IsA("BasePart") then
            v8 = {}

            for k2, i in pairs(v9) do
                if v then
                    v6 = v:FindFirstChild(i, true)
                    v5 = v6 and v6:IsA("Sound") and v6 or nil
                else
                    v5 = nil
                end

                v8[k2] = v5
            end

            if next(v8) then
                table.insert(u473, v)

                table.insert(
                    self._engineSets,
                    {part = v, partRef = v:GetAttribute("PartRef"), found = v8}
                )
            end
        end
    end

    local function ownedByEngine(a1) -- Line: 167; upvalues: u473 (val)
        for i, v in ipairs(u473) do
            if a1:IsDescendantOf(v) then
                return true
            end
        end

        return false
    end

    for k3, j in pairs(self.model.Parent:GetDescendants()) do
        if j:IsA("BasePart") and j.Name == "SoundNode" then
            for i2, k4 in ipairs(u473) do
                if j:IsDescendantOf(k4) then
                    if false then
                        if not self.rotorSound then
                            self.rotorSound = j:FindFirstChild("RotorSound")
                        end

                        if not self.turbineSound then
                            self.turbineSound = j:FindFirstChild("TurbineSound")
                        end

                        if not self.exhaustSound then
                            self.exhaustSound = j:FindFirstChild("ExhaustSound")
                        end
                    end

                    break
                end
            end

            if true then
                if not self.rotorSound then
                    self.rotorSound = j:FindFirstChild("RotorSound")
                end

                if not self.turbineSound then
                    self.turbineSound = j:FindFirstChild("TurbineSound")
                end

                if not self.exhaustSound then
                    self.exhaustSound = j:FindFirstChild("ExhaustSound")
                end
            end
        end
    end

    self._ch = {}
    self._allCh = {}
    self.replicate = {}
    self._repKey = {}

    local function newCh(a1, a2) -- Line: 189; upvalues: u40 (upval), self (val)
        a1.Looped = true
        local v1, v2 = u40.baseOf(a1)
        local v3 = {cur = 0, sound = a1, baseVolume = v1, basePitch = v2}

        table.insert(self._allCh, v3)
        table.insert(self.replicate, a1)

        self._repKey[a1] = a2

        return v3
    end

    local _ipairs = ipairs
    local v10 = {
        {"rotor", self.rotorSound},
        {"turbine", self.turbineSound},
        {"exhaust", self.exhaustSound},
    }

    for i3, n in _ipairs(v10) do
        if n[2] then
            _ch = self._ch
            v1 = n[1]
            _ch[v1] = (newCh(n[2], (tostring(n[2]))))
        end
    end

    for i4, m in ipairs(self._engineSets) do
        m.ch = {}

        for k5, i5 in pairs(m.found) do
            ch = m.ch
            v7 = tostring(i5)
            ch[k5] = (newCh(i5, v7 .. "#" .. i4))
        end

        m.found = nil
    end

    if self.exhaustSound then
        local v11
        v11, v10 = u40.baseOf(self.exhaustSound)
        self.exhaustBaseVolume = v11
        self.exhaustBasePitch = v10
    end

    if not self.remote then
        self:_initWind(Sounds)
    else
        self._isFirstPerson = false
    end

    self.exhaustNozzle = self.model.Parent:FindFirstChild("ExhaustNozzle", true)
    local BasePart = self.model.Parent:FindFirstChildWhichIsA("BasePart")
        or self.model:FindFirstChildWhichIsA("BasePart")
    self.aircraft = BasePart
    local success, err = pcall(self._initMechanical, self)

    if not success then
        warn("[PlaneHi.Sound] mechanical sounds disabled:", err)

        self._mech = nil
    end

    self._cones = {}
    self:_buildCone(self.rotorSound, nil)
    self:_buildCone(self.turbineSound, nil)

    self:_buildCone(
        self.exhaustSound,
        {angle = 180, fade = 0.6, floor = 0, axisName = "ExhaustNozzle"}
    )

    for i6, i62 in ipairs(self._engineSets) do
        for k6, i7 in pairs(i62.ch) do
            self:_buildCone(i7.sound, nil)
        end
    end

    self._preConeVolume = {}
    self._soundEQs = {}

    for i8, i82 in ipairs(self.replicate) do
        if i82 then
            v10 = i82:FindFirstChildOfClass("EqualizerSoundEffect")

            if v10 then
                v2, v3, v4 = u40.eqBaseOf(v10)
                self._soundEQs[i82] = {eq = v10, baseHigh = v2, baseMid = v3, baseLow = v4}
            end
        end
    end

    for i9, i92 in ipairs(self.replicate) do
        self:_route(i92, "ext")
    end

    for i10, i102 in ipairs(self.model.Parent:GetDescendants()) do
        if i102:IsA("Sound") and i102.Name == "TyreScreech" then
            self:_route(i102, "ext")
        end
    end

    self._cabin = if not self._isFirstPerson then 0 else 1
end

function u40:_groups() -- Line: 284; upvalues: ensureGroup (val)
    local CabinMuffle, _mech, _mech_2, _pairs, _routed, v1, v2
    local _grpExt = self._grpExt
    local _grpInt = self._grpInt

    if not _grpExt then
        _grpExt = ensureGroup("PlaneExterior")
        _grpInt = ensureGroup("PlaneCockpit")
        self._grpExt = _grpExt
        self._grpInt = _grpInt
        CabinMuffle = _grpExt:FindFirstChild("CabinMuffle")

        if not CabinMuffle or not CabinMuffle:IsA("EqualizerSoundEffect") then
            CabinMuffle = Instance.new("EqualizerSoundEffect")
            CabinMuffle.Name = "CabinMuffle"
            CabinMuffle.LowGain = 0
            CabinMuffle.MidGain = 0
            CabinMuffle.HighGain = 0
            CabinMuffle.Parent = _grpExt
        end

        self._cabinEQ = CabinMuffle
        _pairs = pairs
        _routed = self._routed or {}
        v1 = self

        for k, v in _pairs(_routed) do
            if not k.Parent then
                v1._routed[k] = nil
            else
                v2 = not (v ~= "int") and _grpInt or _grpExt
                k.SoundGroup = v2
            end
        end

        if v1._mech then
            _mech = v1._mech
            _mech_2 = v1._mech
            _mech.extGroup = _grpExt
            _mech_2.intGroup = _grpInt
        end
    elseif not _grpExt.Parent then
        _grpExt = ensureGroup("PlaneExterior")
        _grpInt = ensureGroup("PlaneCockpit")
        self._grpExt = _grpExt
        self._grpInt = _grpInt
        CabinMuffle = _grpExt:FindFirstChild("CabinMuffle")

        if not CabinMuffle or not CabinMuffle:IsA("EqualizerSoundEffect") then
            CabinMuffle = Instance.new("EqualizerSoundEffect")
            CabinMuffle.Name = "CabinMuffle"
            CabinMuffle.LowGain = 0
            CabinMuffle.MidGain = 0
            CabinMuffle.HighGain = 0
            CabinMuffle.Parent = _grpExt
        end

        self._cabinEQ = CabinMuffle
        _pairs = pairs
        _routed = self._routed or {}
        v1 = self

        for k2, i in _pairs(_routed) do
            if not k2.Parent then
                v1._routed[k2] = nil
            else
                v2 = not (i ~= "int") and _grpInt or _grpExt
                k2.SoundGroup = v2
            end
        end

        if v1._mech then
            _mech = v1._mech
            _mech_2 = v1._mech
            _mech.extGroup = _grpExt
            _mech_2.intGroup = _grpInt
        end
    elseif not _grpInt then
        _grpExt = ensureGroup("PlaneExterior")
        _grpInt = ensureGroup("PlaneCockpit")
        self._grpExt = _grpExt
        self._grpInt = _grpInt
        CabinMuffle = _grpExt:FindFirstChild("CabinMuffle")

        if not CabinMuffle or not CabinMuffle:IsA("EqualizerSoundEffect") then
            CabinMuffle = Instance.new("EqualizerSoundEffect")
            CabinMuffle.Name = "CabinMuffle"
            CabinMuffle.LowGain = 0
            CabinMuffle.MidGain = 0
            CabinMuffle.HighGain = 0
            CabinMuffle.Parent = _grpExt
        end

        self._cabinEQ = CabinMuffle
        _pairs = pairs
        _routed = self._routed or {}
        v1 = self

        for k3, j in _pairs(_routed) do
            if not k3.Parent then
                v1._routed[k3] = nil
            else
                v2 = not (j ~= "int") and _grpInt or _grpExt
                k3.SoundGroup = v2
            end
        end

        if v1._mech then
            _mech = v1._mech
            _mech_2 = v1._mech
            _mech.extGroup = _grpExt
            _mech_2.intGroup = _grpInt
        end
    elseif not _grpInt.Parent then
        _grpExt = ensureGroup("PlaneExterior")
        _grpInt = ensureGroup("PlaneCockpit")
        self._grpExt = _grpExt
        self._grpInt = _grpInt
        CabinMuffle = _grpExt:FindFirstChild("CabinMuffle")

        if not CabinMuffle or not CabinMuffle:IsA("EqualizerSoundEffect") then
            CabinMuffle = Instance.new("EqualizerSoundEffect")
            CabinMuffle.Name = "CabinMuffle"
            CabinMuffle.LowGain = 0
            CabinMuffle.MidGain = 0
            CabinMuffle.HighGain = 0
            CabinMuffle.Parent = _grpExt
        end

        self._cabinEQ = CabinMuffle
        _pairs = pairs
        _routed = self._routed or {}
        v1 = self

        for k4, k5 in _pairs(_routed) do
            if not k4.Parent then
                v1._routed[k4] = nil
            else
                v2 = not (k5 ~= "int") and _grpInt or _grpExt
                k4.SoundGroup = v2
            end
        end

        if v1._mech then
            _mech = v1._mech
            _mech_2 = v1._mech
            _mech.extGroup = _grpExt
            _mech_2.intGroup = _grpInt
        end
    end

    return _grpExt, _grpInt
end

function u40:_route(a2, a3) -- Line: 311
    if not a2 then
        return
    end

    local v1, v2 = self:_groups()

    if self._origGroup[a2] == nil and not self._routed[a2] then
        self._origGroup[a2] = a2.SoundGroup or false
    end

    self._routed[a2] = a3
    a2.SoundGroup = not (a3 ~= "int") and v2 or v1
end

function u40:_initWind(a2) -- Line: 340
    local v1
    local Wind = a2 and a2:FindFirstChild("Wind")

    if not Wind or not Wind:IsA("Sound") then
        v1 = Instance.new("Sound")
        v1.SoundId = "rbxassetid://5813077875"
        v1.Volume = 1.5
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect.LowGain = -5.3
        EqualizerSoundEffect.MidGain = -8.9
        EqualizerSoundEffect.HighGain = -7.1
        EqualizerSoundEffect.Parent = v1
    else
        v1 = Wind:Clone()
    end

    v1.Name = "PlaneWind"
    v1.Looped = true
    self.windSound = v1
    self.windBaseVolume = v1.Volume
    self.windBasePitch = v1.PlaybackSpeed
    v1.Volume = 0
    self.windEQ = v1:FindFirstChildOfClass("EqualizerSoundEffect")

    if self.windEQ then
        self.windBaseLow = self.windEQ.LowGain
        self.windBaseHigh = self.windEQ.HighGain
    end

    self._isFirstPerson = true
    self:_route(v1, "int")

    self._origGroup[v1] = nil
    local LocalPlayer = game:GetService("Players").LocalPlayer
    v1.Parent = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
        or workspace.CurrentCamera
end

function u40.SetFirstPerson(a1, a2) -- Line: 372; types: a1: table, a2: boolean
    a1._isFirstPerson = not not a2
end

function u40.UpdateAirflow(a1, a2, a3, a4, a5, a6) -- Line: 379
    local windSound = a1.windSound

    if not windSound then
        return
    end

    local config = a1.config or {}
    local v1 = math.max(a4 or 80, 1)
    local v2 = v1 * (config.WIND_SOUND_START_FRAC or 0.25)
    local v3 = math.max(a3 or 0, 0)
    local v4 = math.clamp((v3 * v3 - v2 * v2) / math.max(v1 * v1 - v2 * v2, 1), 0, 1)
    local v5 = math.clamp((v3 / v1 - 1) / 0.15, 0, 1)
    v1 = math.max(a6 or 6, 1.5)
    local v6 = (math.clamp((math.abs(a5 or 1) - v1 / 3) / (v1 - v1 / 3), 0, 1))
        * math.clamp(v3 / math.max(v2, 1), 0, 1)
    local v7 = if not a1._isFirstPerson then config.WIND_SOUND_EXTERNAL or 0.35 else 1
    v2 = math.min(a1.windBaseVolume * (v4 * (v5 * 1.2 + 1) + v6 * 0.9) * v7, 10)
    v7 = a1.windBasePitch * (v4 * 0.6 + 0.7 + v5 * 0.25 - v6 * 0.12)

    if v2 > 0.005 and not windSound.IsPlaying then
        windSound:Play()
    end

    v4 = 1 - math.exp(-4 * a2)
    windSound.Volume = windSound.Volume + (v2 - windSound.Volume) * v4
    windSound.PlaybackSpeed = windSound.PlaybackSpeed + (v7 - windSound.PlaybackSpeed) * v4

    if a1.windEQ and a1.windBaseLow then
        v7 = a1.windBaseLow + math.min(12, v6 * 12 + v5 * 4)
        v3 = a1.windBaseHigh + v5 * 6
        local windEQ = a1.windEQ
        windEQ.LowGain = windEQ.LowGain + (v7 - a1.windEQ.LowGain) * v4
        local windEQ_2 = a1.windEQ
        windEQ_2.HighGain = windEQ_2.HighGain + (v3 - a1.windEQ.HighGain) * v4
    end

    if v2 <= 0.005 and windSound.IsPlaying and windSound.Volume < 0.002 then
        windSound:Stop()
    end
end

function u40.StopAirflow(a1) -- Line: 423
    if a1.windSound then
        a1.windSound:Stop()
    end
end

function u40:CalculateDoppler() -- Line: 427
    if self.model and self.model.Parent then
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            self.dopplerShift = 1
            return
        end

        local v1 = tick()
        local v2 = v1 - self.lastDopplerTime
        local Position = CurrentCamera.CFrame.Position
        local _soundNode = self._soundNode

        if not _soundNode
            or not _soundNode.Parent
            or not _soundNode:IsDescendantOf(self.model.Parent) then
            if _soundNode or 1 < v1 - (self._soundNodeLookedAt or (-1 / 0)) then
                self._soundNodeLookedAt = v1
                self._soundNode = self.model.Parent:FindFirstChild("SoundNode", true)
            end

            _soundNode = self._soundNode
        end

        if _soundNode and _soundNode:IsA("BasePart") then
            local v3
            local v4 = _soundNode.Position - Position
            local Magnitude = v4.Magnitude
            self.lastDistance = Magnitude
            local v5 = self.listenerVel or Vector3.new(0, 0, 0)

            if self.lastCameraPos and v2 > 0.001 then
                v3 = (Position - self.lastCameraPos) / v2
                local Magnitude_2 = v3.Magnitude
                v5 = if not (self.SPEED_OF_SOUND * 0.8 < Magnitude_2) then
                    v5:Lerp(v3, (math.min(v2 / 0.12, 1)))
                else
                    Vector3.new(0, 0, 0)
            end

            self.listenerVel = v5

            if not (Magnitude > 0.01) then
                self.dopplerShift = 1
            else
                v3 = v4 / Magnitude
                local model_2 = self.model
                local AssemblyLinearVelocity = model_2
                    and model_2.Parent
                        and model_2:IsA("BasePart") and model_2.AssemblyLinearVelocity
                    or Vector3.new(0, 0, 0)
                local SPEED_OF_SOUND = self.SPEED_OF_SOUND
                local v6 = math.clamp(AssemblyLinearVelocity:Dot(v3), -0.8 * SPEED_OF_SOUND, 0.8 * SPEED_OF_SOUND)
                v3 = math.clamp((SPEED_OF_SOUND + math.clamp(v5:Dot(v3), -0.8 * SPEED_OF_SOUND, 0.8 * SPEED_OF_SOUND)) / (SPEED_OF_SOUND + v6), 0.5, 2)
                v6 = math.min(math.max(v2, 0) / 0.15, 1)
                self.dopplerShift = self.dopplerShift + (v3 - self.dopplerShift) * v6
            end

            self.lastCameraPos = Position
            self.lastDopplerTime = v1

            return
        end

        self.dopplerShift = 1
        self.lastCameraPos = Position
        self.lastDopplerTime = v1
    end
end

function u40:_updateDistanceMuffling() -- Line: 487; upvalues: RigConversion (val)
    if not self._soundEQs then
        return
    end

    local v1 = math.max((self.lastDistance or 0) / RigConversion.WorldStudsPerMeter() / 1000 - 0.2, 0)
    local v2 = math.max(v1 * -24, -60)
    local v3 = math.max(v1 * -5, -24)
    local v4 = math.min(v1 * 0.75, 2)

    for k, v in pairs(self._soundEQs) do
        v.eq.HighGain = v.baseHigh + v2
        v.eq.MidGain = v.baseMid + v3
        v.eq.LowGain = v.baseLow + v4
    end
end

function u40:_buildCone(a2, a3) -- Line: 531
    if not a2 then
        return
    end

    local function num(a1, a2_2) -- Line: 534; upvalues: a2 (val)
        local Attribute = a2:GetAttribute(a1)
        return not (type(Attribute) ~= "number") and Attribute or a2_2
    end

    local Attribute = a2:GetAttribute("ConeEnabled")
    local angle = a3 and a3.angle
    local Attribute_2 = a2:GetAttribute("ConeAngle")
    local v1 = not (type(Attribute_2) ~= "number") and Attribute_2 or angle

    if Attribute == false then
        self._cones[a2] = nil
    elseif v1 then
        local v2
        local Attribute_3 = a2:GetAttribute("ConeAxis")

        if type(Attribute_3) ~= "string" then
            Attribute_3 = a3 and a3.axisName
        end

        local v3 = nil

        if Attribute_3 then
            v3 = self.model.Parent:FindFirstChild(Attribute_3, true)
        end

        if not v3 or not v3:IsA("BasePart") then
            v3 = a2.Parent and a2.Parent:IsA("BasePart") and a2.Parent or nil
        end

        local _cones = self._cones

        if not v3 then
            v2 = nil
        else
            v2 = {part = v3}
            v2.flip = a2:GetAttribute("ConeAxisFlip") == true
            local fade = a3 and a3.fade or 0.6
            local v4 = a2:GetAttribute("ConeFade")
            v2.start = math.clamp(not (type(v4) ~= "number") and v4 or fade, 0, 1) * v1
            v2.stop = v1
            local floor = a3 and a3.floor or 0
            local Attribute_4 = a2:GetAttribute("ConeFloor")
            v2.floor = math.clamp(not (type(Attribute_4) ~= "number") and Attribute_4 or floor, 0, 1)

            if not v2 then
                v2 = nil
            end
        end

        _cones[a2] = v2
    else
        self._cones[a2] = nil
    end

    if not self._coneConns then
        self._coneConns = {}
    end

    if not self._coneConns[a2] then
        self._coneConns[a2] = (a2.AttributeChanged:Connect(function(a1)
            -- Line: 569
            -- upvalues: self (val), a2 (val), a3 (val)
            if a1:sub(1, 4) == "Cone" then
                self:_buildCone(a2, a3)
            end
        end))
    end
end

function u40:_coneVolume(a2, a3) -- Line: 576
    local _cones = a2 and self._cones and self._cones[a2]

    if _cones and _cones.part.Parent then
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return a3
        end

        local LookVector = _cones.part.CFrame.LookVector

        if _cones.flip then
            LookVector = -LookVector
        end

        local v1 = CurrentCamera.CFrame.Position - _cones.part.Position

        if v1.Magnitude < 0.01 then
            return a3
        end

        v1 = math.deg((math.acos((math.clamp(LookVector:Dot(v1.Unit), -1, 1)))))
        local v2 = math.max(_cones.stop - _cones.start, 0.001)

        return a3
            * (1 - math.clamp((v1 - _cones.start) / v2, 0, 1) * (1 - _cones.floor))
    end

    return a3
end

function u40:_pitchScale(a2) -- Line: 603
    local PROP_SOUND_PITCH_FLOOR = self.config and self.config.PROP_SOUND_PITCH_FLOOR or 0.35
    return PROP_SOUND_PITCH_FLOOR + (1 - PROP_SOUND_PITCH_FLOOR) * math.clamp(a2, 0, 1.2)
end

function u40:_driveChannel(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 615
    local v1
    local sound = a2.sound

    if not (a3 > 0.01) then
        if sound.IsPlaying then
            local raw = a2.raw or a2.basePitch
            sound.PlaybackSpeed = raw
            a2.cur = math.max(0, a2.cur - 1 * a4)
            v1 = a2.baseVolume * a2.cur
            self._preConeVolume[sound] = v1
            sound.Volume = self:_coneVolume(sound, v1)

            if a2.cur < 0.01 then
                sound:Stop()
            end
        end

        return
    end

    if not sound.IsPlaying then
        sound:Play()

        a2.cur = 0
    end

    if a5 ~= "blade" then
        sound.PlaybackSpeed = (a2.basePitch + (a3 - 0.5) * a6) * (a9 or 1)
    else
        sound.PlaybackSpeed = a2.basePitch * self:_pitchScale(a3) * (a9 or 1)
    end

    a2.raw = sound.PlaybackSpeed
    v1 = (a7 + a3 * (1 - a7)) * (a8 or 1)
    local v2 = if not (a2.cur < v1) then 1.2 else 2.5
    a2.cur = a2.cur + (v1 - a2.cur) * math.min(v2 * a4, 1)
    v2 = math.clamp(a2.baseVolume * a2.cur, 0, a2.baseVolume)
    self._preConeVolume[sound] = v2
    sound.Volume = self:_coneVolume(sound, v2)
end

function u40:_driveSet(a2, a3, a4, a5, a6, a7, a8) -- Line: 651
    local PROP_SOUND_IDLE_FRAC, v1, v2, v3
    local config = self.config or {}
    local v4 = config.ENGINE_TYPE == "prop"
    local v5 = 1
    local v6 = 1
    local v7 = 1

    if v4 and a7 then
        local v8 = math.clamp(a7, 0, 1)
        a3._load = (a3._load or v8) + (v8 - (a3._load or v8)) * math.min(4 * a6, 1)
        local _load = a3._load
        v1 = config.PROP_SOUND_EXHAUST_IDLE or 0.35
        local v9 = config.PROP_SOUND_BLADE_IDLE or 0.4
        v6 = v1 + (1 - v1) * _load
        v5 = v9 + (1 - v9) * _load
        v7 = 1 + (config.PROP_SOUND_LOAD_PITCH or 0.06) * _load
    end

    if not v4 then
        if not v4 or not a7 then
            v2, v3 = a4, a5
        else
            PROP_SOUND_IDLE_FRAC = config.PROP_SOUND_IDLE_FRAC
                or (if not config.PROP_TURBINE then
                    (config.PROP_RPM_IDLE or 700) / (config.PROP_RPM_MAX or 2700)
                else
                    0.5)
            v1 = PROP_SOUND_IDLE_FRAC + (1 - PROP_SOUND_IDLE_FRAC) * a3._load ^ 0.3333333333333333
            v2 = math.min(a4, v1)
            v3 = if config.PROP_TURBINE then a5 else math.min(a5, v1)
        end
    elseif a8 == false then
        v2 = 0
        v3 = if config.PROP_TURBINE then a5 else 0
    elseif not v4 or not a7 then
        v2, v3 = a4, a5
    else
        PROP_SOUND_IDLE_FRAC = config.PROP_SOUND_IDLE_FRAC
            or (if not config.PROP_TURBINE then
                (config.PROP_RPM_IDLE or 700) / (config.PROP_RPM_MAX or 2700)
            else
                0.5)
        v1 = PROP_SOUND_IDLE_FRAC + (1 - PROP_SOUND_IDLE_FRAC) * a3._load ^ 0.3333333333333333
        v2 = math.min(a4, v1)
        v3 = if config.PROP_TURBINE then a5 else math.min(a5, v1)
    end

    if a2.rotor then
        self:_driveChannel(a2.rotor, v2, a6, "blade", 0, 0.3, v5, v7)

        if a2.turbine then
            self:_driveChannel(a2.turbine, v3, a6, "core", 1, 0.3)
        end
    elseif a2.turbine then
        if not v4 then
            self:_driveChannel(a2.turbine, v3, a6, "core", 1, 0.3)
        else
            self:_driveChannel(a2.turbine, v2, a6, "blade", 0, 0.3, v6, v7)
        end
    end

    if a2.exhaust then
        local v10 = if not v4 then "core" else "blade"
        self:_driveChannel(a2.exhaust, v4 and not a2.rotor and v2 or v3, a6, v10, 0.8, 0.2, v6, v7)
    end
end

function u40.Update(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14) -- Line: 735
    debug.profilebegin("Plane.Sound:Update")

    local v1 = a4 > 0 and a2 / a4 or 0
    local v2 = a4 > 0 and a3 / a4 or 0
    a1._powerLoad = a12
    local _engineSets = a1._engineSets or {}

    if #_engineSets > 0 and a14 then
        local ch, live, load_2, v3, v4, v5
        local _covered = a1._covered or {}
        a1._covered = _covered

        table.clear(_covered)

        for i, v in ipairs(_engineSets) do
            v3 = nil

            for i2, i3 in ipairs(a14) do
                if i3.part == v.part then
                    v3 = i3
                    break
                end

                if v.partRef ~= nil and i3.ref == v.partRef then
                    v3 = i3
                    break
                end
            end

            if not v3 then
                a1:_driveSet(v.ch, v, 0, 0, a11, nil, false)
            else
                _covered[v3] = true
                ch = v.ch
                v4 = v3.rpm or 0
                v5 = v3.core or 0
                load_2 = v3.load
                live = v3.live

                a1:_driveSet(ch, v, v4, v5, a11, load_2, live)
            end
        end

        local _next = next
        local _ch = a1._ch or {}

        if _next(_ch) then
            local v6 = false
            local v7 = 0
            local v8 = 0
            local v9 = nil
            local v10 = false

            for i4, j in ipairs(a14) do
                if not _covered[j] then
                    v6 = true
                    v7 = math.max(v7, j.rpm or 0)
                    v8 = math.max(v8, j.core or 0)

                    if j.load then
                        v9 = math.max(v9 or 0, j.load)
                    end

                    v10 = v10 or j.live == true
                end
            end

            v1 = v7
            v2 = v8
            a12 = v9
            a13 = v10

            if not v6 then
                a13 = false
            end
        end
    end

    a1:_driveSet(
        a1._ch or {},
        a1,
        v1,
        v2,
        a11,
        a12,
        a13
    )

    a1:CalculateDoppler()
    a1:_updateDistanceMuffling()

    if not a1.remote then
        a1:_updateCabin(a11)
    end

    local _ipairs = ipairs
    local _allCh = a1._allCh or {}

    for i5, k in _ipairs(_allCh) do
        k.sound.PlaybackSpeed = k.sound.PlaybackSpeed * a1.dopplerShift
    end

    debug.profileend()
end

function u40:_updateCabin(a2) -- Line: 793
    local config = self.config or {}
    local v1 = self:_groups()
    local v2 = if not self._isFirstPerson then 0 else 1
    self._cabin = (self._cabin or v2)
        + (v2 - (self._cabin or v2)) * math.min(8 * (a2 or 0), 1)
    local _cabin = self._cabin
    local _cabinEQ = self._cabinEQ

    if _cabinEQ then
        _cabinEQ.LowGain = (config.CABIN_SOUND_LOW_DB or 2) * _cabin
        _cabinEQ.MidGain = (config.CABIN_SOUND_MID_DB or -7) * _cabin
        _cabinEQ.HighGain = (config.CABIN_SOUND_HIGH_DB or -20) * _cabin
    end

    v1.Volume = 1 - (1 - (config.CABIN_SOUND_VOLUME or 0.55)) * _cabin
end

local u61 = {0, 0, 0}
local u65 = {7, -3, -16}
local v1 = {0, -5, -14}
local u73 = {
    vol = 0.8,
    intVol = 0.45,
    minM = 5,
    maxM = 200,
    intEQ = {4, -2, -14},
    extEQ = {3, -2, -10},
}
local u82 = {
    vol = 0.45,
    intVol = 0.25,
    minM = 25,
    maxM = 3000,
    intEQ = u65,
}
u82.extEQ = {0, 3, 2}
local u87 = {
    vol = 0.5,
    intVol = 0.25,
    minM = 25,
    maxM = 3000,
    intEQ = u65,
}
u87.extEQ = {-2, 2, 2}
local u92 = {
    vol = 0.35,
    intVol = 0.2,
    minM = 15,
    maxM = 2000,
    distortion = true,
    intEQ = {5, 0, -10},
    extEQ = {0, 4, 4},
}
local u101 = {
    vol = 0.4,
    intVol = 0.2,
    minM = 15,
    maxM = 2000,
    intEQ = u65,
}
u101.extEQ = {-2, 2, 2}
local u106 = {
    minM = 5,
    maxM = 250,
    intGain = 0.75,
    intEQ = {8, -4, -22},
    extEQ = {4, -3, -14},
}
local u115 = {
    minM = 6,
    maxM = 300,
    intGain = 0.85,
    intEQ = {8, -4, -22},
    extEQ = {4, -2, -12},
}
local u124 = {
    vol = 0.7,
    intVol = 0.5,
    minM = 5,
    maxM = 200,
    intEQ = {4, -2, -12},
    extEQ = {2, -2, -8},
}
local u133 = {
    minM = 5,
    maxM = 200,
    intGain = 0.8,
    intEQ = {6, -3, -16},
    extEQ = {3, -2, -10},
}
local u142 = {
    intOnly = true,
    minM = 8,
    maxM = 500,
    intGain = 1.3,
    intEQ = u65,
}
u142.extEQ = {2, 0, -2}
local u147 = {
    intOnly = true,
    minM = 6,
    maxM = 350,
    intGain = 1.1,
    intEQ = u65,
}
local u148 = {
    intOnly = true,
    minM = 10,
    maxM = 800,
    intGain = 1.3,
    intEQ = u65,
}
local u149 = {
    intOnly = true,
    minM = 4,
    maxM = 120,
    intGain = 1.4,
    extGain = 0.35,
    intEQ = {2, 0, -6},
}
local u154 = {
    minM = 10,
    maxM = 1000,
    intGain = 0.5,
    intOnly = true,
    maxLen = 0.3,
    fade = 0.2,
    intEQ = v1,
}
local u155 = {
    minM = 10,
    maxM = 1000,
    intGain = 0.5,
    maxLen = 0.3,
    fade = 0.2,
    intEQ = v1,
}

local function approach(a1, a2, a3, a4) -- Line: 880
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

function u40:_mechGroup(a2) -- Line: 888
    local v1, v2 = self:_groups()
    return a2 and v2 or v1
end

function u40:_mechEmitter(a2, a3) -- Line: 897
    local _mech = self._mech
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "PlaneHiSoundEmitter_" .. a2
    Attachment.Position = a3
    Attachment.Parent = _mech.hull

    table.insert(_mech.emitters, Attachment)

    return Attachment
end

function u40:_mechMakeSound(a2, a3, a4, a5, a6, a7) -- Line: 910; upvalues: u65 (val), u61 (val)
    local _mech = self._mech
    local v1 = a2:Clone()

    if a7 then
        for i, v in ipairs(v1:GetChildren()) do
            v:Destroy()
        end
    end

    v1.Playing = false
    v1.Looped = not not a6
    v1.Volume = 0
    v1.PlaybackSpeed = 1

    if not a4 then
        v1.RollOffMode = Enum.RollOffMode.InverseTapered
        v1.RollOffMinDistance = (a5.minM or 6) * _mech.spm
        v1.RollOffMaxDistance = (a5.maxM or 400) * _mech.spm
    end

    local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
    local intEQ = if not a4 then
        a5.extEQ or u61
    else
        a5.intEQ or u65 or a5.extEQ or u61
    local v2 = intEQ[1]
    local v3 = intEQ[2]
    local v4 = intEQ[3]
    EqualizerSoundEffect.LowGain = v2
    EqualizerSoundEffect.MidGain = v3
    EqualizerSoundEffect.HighGain = v4
    EqualizerSoundEffect.Parent = v1
    v2 = nil

    if a5.distortion then
        v2 = Instance.new("DistortionSoundEffect")
        v2.Level = 0
        v2.Parent = v1
    end

    local intGroup = a4 and _mech.intGroup or _mech.extGroup
    v1.SoundGroup = intGroup

    if a6 then
        v4 = if not a4 then "ext" else "int"
        self._routed[v1] = v4
    end

    v1.Parent = a3

    return v1, EqualizerSoundEffect, v2
end

function u40:_mechLoop(a2, a3, a4, a5, a6, a7, a8) -- Line: 946
    local v1, v2, v3

    if not a3 then
        return nil
    end

    local _mech = self._mech
    local Volume = a7 or a3.Volume
    local v4 = {ext = {}, spec = a5, vol = a5.vol * Volume}
    local intVol = a5.intVol or a5.vol
    v4.intVol = intVol * Volume
    v4.pitch = a8 or a3.PlaybackSpeed

    for i, v in ipairs(a4) do
        v1, v2, v3 = self:_mechMakeSound(a3, v, false, a5, true, a6)
        v1.Name = "PlaneHi" .. a2

        table.insert(
            v4.ext,
            {s = v1, eq = v2, dist = v3, att = v}
        )
    end

    if not self.remote then
        local v5, v6, v7 = self:_mechMakeSound(a3, _mech.intParent, true, a5, true, a6)
        v5.Name = "PlaneHi" .. a2 .. "Interior"
        v4.int = {s = v5, eq = v6, dist = v7}
    end

    table.insert(_mech.loopList, v4)

    return v4
end

local function setLoopSound(a1, a2, a3) -- Line: 967
    if not (a2 > 0.002) then
        if a1.IsPlaying then
            a1:Stop()
        end
    elseif not a1.IsPlaying then
        a1:Play()
    end

    a1.Volume = math.min(a2, 10)
    a1.PlaybackSpeed = math.max(a3, 0.05)
end

function u40:_mechDrive(a2, a3, a4, a5, a6, a7) -- Line: 983; upvalues: u61 (val), u65 (val)
    local s_2, v1, v2, v3

    if not a2 then
        return
    end

    local _mech = self._mech
    local spec = a2.spec
    local v4 = 1 - _mech.fp
    local fp = _mech.fp
    local CurrentCamera = workspace.CurrentCamera
    local Position = CurrentCamera and CurrentCamera.CFrame.Position
    local extEQ = spec.extEQ or u61
    local v5 = a6 or 0
    local v6 = a4 * (a2.pitch or 1)
    local v7, v8, v9, v10, v11 = a2, a3, a7, a5, self

    for i, v in ipairs(a2.ext) do
        if v.s.Parent then
            v1 = v8 * v7.vol * v4

            if v1 > 0.002 and v10 then
                v1 = v1 * v10(v.att)
            end

            s_2 = v.s
            v3 = v6 * v11.dopplerShift

            if not (v1 > 0.002) then
                if s_2.IsPlaying then
                    s_2:Stop()
                end
            elseif not s_2.IsPlaying then
                s_2:Play()
            end

            s_2.Volume = math.min(v1, 10)
            s_2.PlaybackSpeed = math.max(v3, 0.05)

            if v1 > 0.002 and Position then
                v2 = math.clamp(((v.att.WorldPosition - Position).Magnitude - 400) / 3600, 0, 1)
                v.eq.MidGain = extEQ[2] - v2 * 20
                v.eq.HighGain = math.clamp(extEQ[3] + v5 - v2 * 40, -80, 10)
            end

            if v.dist then
                v.dist.Level = math.clamp(v9 or 0, 0, 1)
            end
        end
    end

    local int = v7.int

    if int and int.s.Parent then
        local s = int.s
        local v12 = v8 * v7.intVol * fp

        if not (v12 > 0.002) then
            if s.IsPlaying then
                s:Stop()
            end
        elseif not s.IsPlaying then
            s:Play()
        end

        s.Volume = math.min(v12, 10)
        s.PlaybackSpeed = math.max(v6, 0.05)
        local intEQ = spec.intEQ or u65
        int.eq.HighGain = math.clamp(intEQ[3] + v5 * 0.5, -80, 10)

        if int.dist then
            int.dist.Level = math.clamp(v9 or 0, 0, 1)
        end
    end
end

function u40:_mechShot(a2, a3, a4, a5, a6, a7) -- Line: 1020; upvalues: Debris (val), TweenService (val)
    local _mech = self._mech
    local u10 = _mech

    if u10 then
        u10 = _mech.tpl[a2]
    end

    if u10 and not (a4 <= 0.01) then
        local u15 = a4 * u10.Volume
        local u18 = a5 * u10.PlaybackSpeed

        local function fire()
            -- Line: 1026
            -- upvalues: self (val), _mech (val), a6 (val), a3 (val), u10 (val), a2 (val), u18 (ref), u15 (ref)
            -- upvalues: Debris (upval), TweenService (upval)
            local v1

            if self._mech ~= _mech then
                return
            end

            if 0.5 <= _mech.fp and a6.extOnly then
                return
            end

            if not v1 and a6.intOnly then
                return
            end

            local intParent = v1 and _mech.intParent or a3

            if intParent and intParent.Parent then
                local u31, v2 = self:_mechMakeSound(u10, intParent, v1, a6, false, false)
                u31.Name = "PlaneHi" .. a2
                local v3 = u18 * (0.96 + math.random() * 0.08)
                local v4 = u15
                local v5 = v4 * (if not v1 then a6.extGain or 1 else a6.intGain or 1)

                if not v1 then
                    v3 = v3 * self.dopplerShift
                    local CurrentCamera = workspace.CurrentCamera

                    if CurrentCamera then
                        local v6 = math.clamp(((a3.WorldPosition - CurrentCamera.CFrame.Position).Magnitude - 400) / 3600, 0, 1)
                        v2.MidGain = v2.MidGain - v6 * 20
                        v2.HighGain = math.clamp(v2.HighGain - v6 * 40, -80, 10)
                    end
                end

                u31.Volume = math.min(v5, 10)
                u31.PlaybackSpeed = math.max(v3, 0.05)

                u31.Ended:Once(function() -- Line: 1050; upvalues: u31 (val)
                    u31:Destroy()
                end)

                Debris:AddItem(u31, a6.life or 8)
                u31:Play()

                if a6.maxLen then
                    task.delay(
                        a6.maxLen,
                        function() -- Line: 1055; upvalues: u31 (val), TweenService (upval), a6 (upval)
                            if u31.Parent then
                                TweenService:Create(
                                    u31,
                                    TweenInfo.new(a6.fade or 0.25),
                                    {Volume = 0}
                                ):Play()
                            end
                        end
                    )
                end
            end
        end

        if not a7 or not (a7 > 0) then
            fire()
        else
            task.delay(a7, fire)
        end
    end
end

function u40:_templateCh(a2) -- Line: 1067
    if self._ch and self._ch[a2] then
        return self._ch[a2]
    end

    local _ipairs = ipairs
    local _engineSets = self._engineSets or {}

    for i, v in _ipairs(_engineSets) do
        if v.ch[a2] then
            return v.ch[a2]
        end
    end

    return nil
end

function u40._initMechanical(a1)
    -- Line: 1075
    -- upvalues: RigConversion (val), u26 (val), u34 (val), u36 (val), u92 (val), u101 (val), u82 (val), u87 (val)
    -- upvalues: u73 (val), u124 (val)
    local model = a1.model

    if model and model:IsA("BasePart") then
        local Engine, Parent_2, _pairs, engines_3, heliModules_2, props_3, tpl_5, tpl_6, tpl_7, v1, v2, v3, v4, v5,
            v6, v7, v8, v9
        local config = a1.config or {}
        local STUDS_PER_METER = config.STUDS_PER_METER

        if not STUDS_PER_METER then
            STUDS_PER_METER = RigConversion.WorldStudsPerMeter()
        end

        local u825 = {
            roarLevel = 0,
            betaBlade = 0,
            betaBroad = 0,
            gearMoving = false,
            gearDir = 0,
            gearStill = 0,
            whineLevel = 0,
            whineKick = 0,
            whineRelease = 4,
            flapMoving = false,
            flapStill = 0,
            flapLevel = 0,
            hull = model,
            spm = STUDS_PER_METER,
        }
        u825.fp = if not a1._isFirstPerson then 0 else 1
        u825.emitters = {}
        u825.loops = {}
        u825.loopList = {}
        u825.legs = {}
        u825.engines = {}
        u825.props = {}
        u825.tpl = {}
        u825.tdLast = {}
        a1._mech = u825
        local Wheels = model:FindFirstChild("Wheels")
        local v10 = a1

        for i, v in ipairs(u26) do
            tpl_7 = u825.tpl

            if Wheels then
                v3 = Wheels:FindFirstChild(v, true)
                v2 = v3 and v3:IsA("Sound") and v3 or nil
            else
                v2 = nil
            end

            tpl_7[v] = v2
        end

        local AeroFX = (game:GetService("ReplicatedStorage")):FindFirstChild("AeroFX")

        for i2, i3 in ipairs(u34) do
            v1 = nil
            _pairs = pairs
            heliModules_2 = v10.heliModules or {}
            Engine = heliModules_2.Engine or {}

            for k, j in _pairs(Engine) do
                if typeof(j) == "Instance" then
                    if j then
                        v5 = j:FindFirstChild(i3, true)
                        v1 = v5 and v5:IsA("Sound") and v5 or nil
                    else
                        v1 = nil
                    end

                    if v1 then
                        break
                    end
                end
            end

            tpl_6 = u825.tpl
            v3 = v1

            if not v3 then
                if AeroFX then
                    v4 = AeroFX:FindFirstChild(i3, true)
                    v3 = v4 and v4:IsA("Sound") and v4 or nil
                else
                    v3 = nil
                end
            end

            tpl_6[i3] = v3
        end

        for i4, k2 in ipairs(u36) do
            tpl_5 = u825.tpl

            if model then
                v3 = model:FindFirstChild(k2, true)
                v2 = v3 and v3:IsA("Sound") and v3 or nil
            else
                v2 = nil
            end

            if not v2 then
                Parent_2 = model.Parent

                if Parent_2 then
                    v4 = Parent_2:FindFirstChild(k2, true)
                    v2 = v4 and v4:IsA("Sound") and v4 or nil
                else
                    v2 = nil
                end

                if not v2 then
                    if AeroFX then
                        v3 = AeroFX:FindFirstChild(k2, true)
                        v2 = v3 and v3:IsA("Sound") and v3 or nil
                    else
                        v2 = nil
                    end
                end
            end

            tpl_5[k2] = v2
        end

        u825.extGroup = v10:_mechGroup(false)
        u825.intGroup = v10:_mechGroup(true)
        local LocalPlayer = game:GetService("Players").LocalPlayer
        u825.intParent = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
            or workspace.CurrentCamera
        local CFrame = model.CFrame
        local v11 = model:FindFirstChild("Wheels")

        if v11 then
            v9 = {}

            for i5, n in ipairs(v11:GetDescendants()) do
                if n:IsA("BasePart") then
                    if n.Name == "MainLeft" or n.Name == "MainRight" then
                        if not v9[n.Name] then
                            v9[n.Name] = true
                            v3 = CFrame:PointToObjectSpace(n.Position)

                            table.insert(
                                u825.legs,
                                {
                                    name = n.Name,
                                    att = v10:_mechEmitter("Gear" .. n.Name, (Vector3.new(v3.X, v3.Y * 0.5, v3.Z))),
                                }
                            )
                        end
                    elseif n.Name == "Nose" and not v9[n.Name] then
                        v9[n.Name] = true
                        v3 = CFrame:PointToObjectSpace(n.Position)

                        table.insert(
                            u825.legs,
                            {
                                name = n.Name,
                                att = v10:_mechEmitter("Gear" .. n.Name, (Vector3.new(v3.X, v3.Y * 0.5, v3.Z))),
                            }
                        )
                    end
                end
            end
        end

        v9 = Vector3.new(0, 0, 0)
        local v12 = 0

        for i6, m in ipairs(u825.legs) do
            if m.name ~= "Nose" then
                v9 = v9 + m.att.Position
                v12 = v12 + 1
            end
        end

        if v12 == 0 then
            for i7, i52 in ipairs(u825.legs) do
                v9 = v9 + i52.att.Position
                v12 = v12 + 1
            end
        end

        u825.whineEmit = v10:_mechEmitter("GearHydraulics", v12 > 0 and v9 / v12 or Vector3.new(0, 0, 0))

        local function cluster(a1, a2, a3) -- Line: 1163; upvalues: CFrame (val), STUDS_PER_METER (val)
            local v1, v2
            local v3 = {}
            local _pairs = pairs
            local v4, v5 = a3, a2

            for k, v in _pairs(
                a1 or {}
            ) do
                if typeof(v) == "Instance" and v:IsA("BasePart") and #v3 < v4 then
                    v2 = CFrame:PointToObjectSpace(v.Position)
                    v1 = false

                    for i, i2 in ipairs(v3) do
                        if (i2 - v2).Magnitude < v5 * STUDS_PER_METER then
                            v1 = true
                            break
                        end
                    end

                    if not v1 then
                        table.insert(v3, v2)
                    end
                end
            end

            return v3
        end

        local heliModules = v10.heliModules or {}
        v12 = cluster(heliModules.Engine, 1, 4)

        if #v12 == 0 then
            local Parent = v10.model.Parent
                and v10.model.Parent:FindFirstChild("SoundNode", true)
            table.insert(v12, Parent and Parent:IsA("BasePart") and CFrame:PointToObjectSpace(Parent.Position) or Vector3.new(0, 0, 0))
        end

        local v13 = (config.REVERSER_SOUND_FWD_M or 1.5) * STUDS_PER_METER

        for i8, i62 in ipairs(v12) do
            engines_3 = u825.engines
            v6 = "Reverser" .. i8
            v8 = Vector3.new(0, 0, -v13)
            v7 = i62 + v8
            engines_3[i8] = (v10:_mechEmitter(v6, v7))
        end

        for i9, i72 in ipairs((cluster(heliModules.Prop, 3, 4))) do
            props_3 = u825.props
            v6 = "Prop" .. i9
            props_3[i9] = (v10:_mechEmitter(v6, i72))
        end

        if #u825.props == 0 then
            u825.props = u825.engines
        end

        local u345 = config.REVERSE_SOUND_AFT_FLOOR or 0.4

        function u825.fwdGain(a1) -- Line: 1202; upvalues: model (val), u345 (val)
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return 1
            end

            local v1 = CurrentCamera.CFrame.Position - a1.WorldPosition

            if v1.Magnitude < 0.01 then
                return 1
            end

            local v2 = model.CFrame.LookVector:Dot(v1.Unit)

            return u345 + (1 - u345) * ((1 + v2) * 0.5) ^ 1.5
        end

        if config.ENGINE_TYPE ~= "prop" then
            v9 = v10:_templateCh("exhaust")

            if v9 then
                u825.loops.revEngine = v10:_mechLoop("ReverserEngine", v9.sound, u825.engines, u82, true, v9.baseVolume or 1, 1)
            end

            u825.loops.revBroad = v10:_mechLoop("ReverserRoar", u825.tpl.ReverseRoar, u825.engines, u87)
        else
            v12 = v10:_templateCh("rotor") or v10:_templateCh("turbine")

            if v12 then
                u825.loops.betaBlade = v10:_mechLoop("BetaBlade", v12.sound, u825.props, u92, true, v12.baseVolume, v12.basePitch)
            end

            u825.loops.betaBroad = v10:_mechLoop("BetaRoar", u825.tpl.ReverseRoar, u825.props, u101)
        end

        if #u825.legs > 0 then
            u825.loops.gearWhine = v10:_mechLoop(
                "GearWhine",
                u825.tpl.GearWhine,
                {u825.whineEmit},
                u73
            )
        end

        local Position_3 = u825.whineEmit.Position
        u825.flapEmit = v10:_mechEmitter("FlapDrive", (Vector3.new(0, Position_3.Y, Position_3.Z)))
        u825.loops.flapMotor = v10:_mechLoop(
            "FlapMotor",
            u825.tpl.FlapMotor,
            {u825.flapEmit},
            u124
        )

        task.spawn(function() -- Line: 1244; upvalues: u825 (val)
            local u0 = {}

            for k, v in pairs(u825.tpl) do
                table.insert(u0, v)
            end

            if #u0 > 0 then
                pcall(function() -- Line: 1248; upvalues: u0 (val)
                    (game:GetService("ContentProvider")):PreloadAsync(u0)
                end)
            end
        end)
    end
end

function u40.UpdateMechanical(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 1262
    local _mech = a1._mech

    if _mech and a2 and not (a2 <= 0) then
        if not _mech.hull.Parent then
            return
        end

        local v1 = math.min(a2, 0.1)
        local fp = _mech.fp
        _mech.fp = fp
            + ((if not a1._isFirstPerson then 0 else 1) - fp) * (1 - math.exp(-12 * v1))

        if a4 then
            a1:_mechReverser(_mech, v1, math.clamp(a3 or 0, 0, 1), a5 or 0)
        elseif not a4 then
            a1:_mechBeta(_mech, v1, math.clamp(a3 or 0, 0, 1), a6 or 0)
        end

        a1:_mechGear(_mech, v1, a7)
        a1:_mechFlaps(_mech, v1, a8)
    end
end

function u40:_mechFlaps(a2, a3, a4) -- Line: 1286; upvalues: u133 (val)
    if a4 == nil then
        return
    end

    if a2.flapLast == nil then
        a2.flapLast = a4
        return
    end

    local v1 = a4 - a2.flapLast
    a2.flapLast = a4

    if 1e-06 < (math.abs(v1)) then
        a2.flapStill = 0
        a2.flapMoving = true
        a2.flapDir = if not (v1 > 0) then -1 else 1
    elseif a2.flapMoving then
        a2.flapStill = a2.flapStill + a3

        if 0.1 < a2.flapStill then
            a2.flapMoving = false
            self:_mechShot("FlapStop", a2.flapEmit, 1, 1, u133)
        end
    end

    local flapMotor = a2.loops.flapMotor

    if not flapMotor then
        return
    end

    local flapLevel = a2.flapLevel
    local v2 = if not a2.flapMoving then 0 else 1
    local v3 = if not a2.flapMoving then 6 else 14
    a2.flapLevel = flapLevel + (v2 - flapLevel) * (1 - math.exp(-v3 * a3))
    local v4 = if not a2.flapMoving then 0.6 + 0.4 * a2.flapLevel else 1

    self:_mechDrive(flapMotor, a2.flapLevel, (1 - (if a2.flapDir ~= 1 then 0 else 0.06)) * v4)
end

function u40:_mechReverser(a2, a3, a4, a5) -- Line: 1315
    local config = self.config or {}
    local v1 = config.REVERSE_SOUND_N1_IDLE or 0.26
    local REVERSE_SOUND_N1_FULL = config.REVERSE_SOUND_N1_FULL
    local v2 = math.clamp((a5 - v1) / math.max((REVERSE_SOUND_N1_FULL or 0.8) - v1, 0.05), 0, 1)
    local v3 = a4 ^ 1.3 * (v2 ^ 1.2 * 0.7 + 0.3)
    local roarLevel = a2.roarLevel
    a2.roarLevel = roarLevel + (v3 - roarLevel) * (1 - math.exp(-5 * a3))

    self:_mechDrive(a2.loops.revEngine, a2.roarLevel, (self.exhaustBasePitch or 1) * (v2 * 0.4 + 0.8), a2.fwdGain, v2 * 8 + -4)
    self:_mechDrive(a2.loops.revBroad, a2.roarLevel, v2 * 0.35 + 0.55, a2.fwdGain, v2 * 6 + -3)
end

function u40:_mechBeta(a2, a3, a4, a5) -- Line: 1348
    local config = self.config or {}
    local v1 = math.clamp(a5, 0, 1.2)
    local v2 = math.clamp(a4 / 0.25, 0, 1)
    local v3 = config.PROP_SOUND_BUZZ_FROM or 0.85
    local v4 = math.clamp(((self._powerLoad or 0) - v3) / math.max(1 - v3, 0.01), 0, 1)
    v3 = v4 * v4 * (3 - v4 * 2)
    v4 = math.max(a4, v3)
    local v5 = math.max(v2 * v2 * (3 - v2 * 2), v3 * (config.PROP_SOUND_BUZZ_GAIN or 1))
    local betaBlade = a2.betaBlade
    a2.betaBlade = betaBlade + (v5 * v1 ^ 1.5 - betaBlade) * (1 - math.exp(-6 * a3))

    self:_mechDrive(a2.loops.betaBlade, a2.betaBlade, (self:_pitchScale(v1)) * (v4 * 0.06 + 1), nil, v4 * 5 + 3, v4 * 0.45 + 0.25)

    local betaBroad = a2.betaBroad
    a2.betaBroad = betaBroad + (a4 * v1 * v1 - betaBroad) * (1 - math.exp(-4 * a3))

    self:_mechDrive(a2.loops.betaBroad, a2.betaBroad, v1 * 0.45 + 0.7, nil, 2 * a4)
end

function u40:_mechGear(a2, a3, a4) -- Line: 1381; upvalues: u106 (val)
    local gearWhine = a2.loops.gearWhine

    if a4 == nil then
        return
    end

    if a2.gearLast == nil then
        a2.gearLast = a4
        a2.gearFrom = a4

        return
    end

    local v1 = a4 - a2.gearLast
    a2.gearLast = a4
    local v2 = 1e-06 < (math.abs(v1))
    local v3 = if not (v1 > 0) then if not (v1 < 0) then 0 else -1 else 1

    if v2 then
        a2.gearStill = 0

        if not a2.gearMoving then
            self:_gearStart(a2, v3, a4 - v1)

            a2.gearFrom = a4 - v1
        elseif v3 ~= a2.gearDir then
            self:_mechShot("GearLockClunk", a2.whineEmit, 0.3, 1.1, u106)

            a2.whineKick = -0.08
            a2.gearFrom = a4
        end

        a2.gearMoving = true
        a2.gearDir = v3

        if a4 >= 0.9999 or a4 <= 0.0001 then
            self:_gearEnd(a2, a4)
        end
    elseif a2.gearMoving then
        a2.gearStill = a2.gearStill + a3

        if 0.15 < a2.gearStill then
            a2.gearMoving = false
            a2.whineRelease = 5
        end
    end

    if not gearWhine then
        return
    end

    local whineKick = a2.whineKick
    a2.whineKick = whineKick + (0 - whineKick) * (1 - math.exp(-3 * a3))
    local whineLevel = a2.whineLevel
    local v4 = if not a2.gearMoving then 0 else 1
    local whineRelease = if not a2.gearMoving then a2.whineRelease else 12
    a2.whineLevel = whineLevel + (v4 - whineLevel) * (1 - math.exp(-whineRelease * a3))
    v3 = a2.gearDir < 0
    local v5 = math.clamp(math.abs(a4 - (a2.gearFrom or a4)), 0, 1) * 0.14
    v1 = v5 * (if not v3 then 0.8 else 1.2)
    v2 = if not a2.gearMoving then 0.55 + 0.45 * a2.whineLevel else 1
    v5 = 0.72 * (if not v3 then 1 else 0.95) * (1 - v1 + a2.whineKick) * v2

    self:_mechDrive(gearWhine, a2.whineLevel * (if not v3 then 0.8 else 1), v5)
end

function u40:_gearStart(a2, a3, a4) -- Line: 1426; upvalues: u115 (val), u106 (val)
    local v1
    local v2, v3, v4 = self, a3, a4

    for i, v in ipairs(a2.legs) do
        v1 = (i - 1) * 0.05
        v2:_mechShot("GearDoorThump", v.att, 0.6, 1, u115, v1)

        if not (v3 > 0) then
            if v3 < 0 and v4 >= 0.999 then
                v2:_mechShot("GearLockClunk", v.att, 0.45, 1.05, u106, v1 + 0.08)
            end
        elseif v4 <= 0.001 then
            v2:_mechShot("GearLockClunk", v.att, 0.6, 1, u106, v1 + 0.12)
        elseif v3 < 0 and v4 >= 0.999 then
            v2:_mechShot("GearLockClunk", v.att, 0.45, 1.05, u106, v1 + 0.08)
        end
    end
end

function u40:_gearEnd(a2, a3) -- Line: 1440; upvalues: u106 (val), u115 (val)
    local v1
    local v2 = a3 >= 0.5

    for i, v in ipairs(a2.legs) do
        v1 = math.random() * 0.2

        if not v2 then
            self:_mechShot("GearLockClunk", v.att, 0.9, 0.9, u106, v1)
            self:_mechShot("GearDoorThump", v.att, 1, 0.9, u115, v1 + 0.35)
        else
            self:_mechShot("GearLockClunk", v.att, 1, 0.85, u106, v1)
            self:_mechShot("GearDoorThump", v.att, 0.55, 0.95, u115, v1 + 0.45)
        end
    end

    a2.gearMoving = false
    a2.whineKick = -0.06
    a2.whineRelease = 2.5
end

function u40:OnTouchdown(a2, a3, a4, a5, a6)
    -- Line: 1484
    -- upvalues: Debris (val), u142 (val), u147 (val), u148 (val), u149 (val), u155 (val), u154 (val)
    local _mech = self._mech

    if _mech and _mech.hull.Parent then
        local v1
        local config = self.config or {}
        local v2 = math.max(tonumber(a3) or 0, 0)
        local v3 = math.clamp(tonumber(a4) or 1, 0, 3)
        local v4 = typeof(a2) == "Vector3"
        local v5 = nil
        local v6 = (1 / 0)

        if v4 then
            local Magnitude

            for i2, i3 in ipairs(_mech.legs) do
                Magnitude = (i3.att.WorldPosition - a2).Magnitude

                if Magnitude < v6 then
                    v5 = i3
                    v6 = Magnitude
                end
            end
        elseif type(a2) == "string" then
            for i, v in ipairs(_mech.legs) do
                if v.name == a2 then
                    v5 = v
                    break
                end
            end
        end

        v6 = false

        if a6 ~= nil then
            v6 = a6 ~= "paved"
        end

        local name = v5 and v5.name or "any"
        local v7 = os.clock()

        if v7 - (_mech.tdLast[name] or -1) < 0.15 then
            return
        end

        _mech.tdLast[name] = v7

        if not v4 then
            v1 = v5 and v5.att or _mech.whineEmit
        else
            v1 = Instance.new("Attachment")
            v1.Name = "PlaneHiSoundEmitter_Touchdown"
            v1.Position = _mech.hull.CFrame:PointToObjectSpace(a2)
            v1.Parent = _mech.hull

            Debris:AddItem(v1, 8)
        end

        local v8 = if not v6 then 1 else 0.75
        v7 = (math.clamp(v3 * 0.45 + 0.55, 0.4, 1.5)) * v8
        local v9 = math.clamp(v2 / 4, 0, 1)
        local v10 = 1.08 - v9 * 0.18
        v5 = v10 * (if not v6 then 1 else 0.9)

        self:_mechShot("TouchdownThump", v1, math.clamp(v2 * 0.35 + 0.35, 0.35, 1.6) * v7, v5, u142)

        v5 = math.clamp((v2 - 0.8) / 1.2, 0, 1)

        if v5 > 0 then
            self:_mechShot("GearLockClunk", v1, v5 * 0.8 * v7, 0.8 - v9 * 0.1, u147, 0.02)
        end

        v5 = (math.clamp(v2 - 2, 0, 1)) * (math.clamp((v2 - 3) / 2, 0, 1) * 0.25 + 0.75)

        if v5 > 0 then
            self:_mechShot("TouchdownBang", v1, v5 * 1.6 * v7, 0.92 - v9 * 0.1, u148)
        end

        v7 = math.clamp(v2 - 2.5, 0, 1)

        if v7 > 0 then
            self:_mechShot("TouchdownRattle", v1, v7, 1, u149, 0.07)
        end

        v7 = tonumber(a5)

        if v7 and v7 >= 12 and not v6 then
            v9 = math.clamp((v7 - 12) / 28, 0, 1)
            local v11 = v9 * 0.25 + 0.8
            local v12 = config.TOUCHDOWN_CHIRP_EXTERIOR and u155 or u154

            self:_mechShot("TyreChirp", v1, (v9 * 0.35 + 0.25) * (math.min(v2, 2) * 0.2 / 2 + 0.8), v11, v12)
        end
    end
end

function u40.OnGearImpact(a1, a2, a3, a4, a5) -- Line: 1565; upvalues: u142 (val), u148 (val), u147 (val), u149 (val)
    local _mech = a1._mech

    if _mech and _mech.hull.Parent then
        local v1
        local v2 = a5 or {}
        local v3 = v2.phase or "touchdown"

        if v3 == "touchdown" then
            a1:OnTouchdown(a2, a3, a4, v2.speedMS, v2.surface)
            return
        end

        local v4 = nil

        for i, v in ipairs(_mech.legs) do
            if v.name == a2 then
                v4 = v
                break
            end
        end

        local att = v4 and v4.att or _mech.whineEmit
        v4 = math.max(tonumber(a4) or 1, 0)
        local v5 = math.max(tonumber(v2.limitRatio) or 3, 1)
        local v6 = false

        if v2.surface ~= nil then
            v6 = v2.surface ~= "paved"
        end

        if v3 == "bump" then
            v1 = math.clamp((v4 - 1.6) / 1.6, 0, 1)
            a1:_mechShot("TouchdownThump", att, (v1 * 0.6 + 0.3) * (if not v6 then 1 else 0.75), (1.12 - v1 * 0.1) * (if not v6 then 1 else 0.9), u142)

            return
        end

        if v3 == "peak" then
            v1 = math.clamp((v4 / v5 - 0.8) / 0.4, 0, 1)

            if not (v1 > 0) then
                return
            end

            a1:_mechShot("TouchdownBang", att, v1 * 1.2, 0.9, u148)

            return
        end

        if v3 == "overload" then
            v1 = math.clamp(v4 / v5 - 1, 0, 1)
            a1:_mechShot("GearLockClunk", att, v1 * 0.4 + 0.6, 0.75, u147)
            a1:_mechShot("TouchdownBang", att, v1 * 0.8 + 0.8, 0.85, u148, 0.03)

            return
        end

        if v3 == "collapse" then
            a1:_mechShot("TouchdownBang", att, 2.2, 0.72, u148)
            a1:_mechShot("GearLockClunk", att, 1, 0.6, u147, 0.05)
            a1:_mechShot("TouchdownRattle", att, 1.3, 0.9, u149, 0.1)
        end
    end
end

function u40._cleanupMechanical(a1) -- Line: 1603
    local _mech = a1._mech

    if not _mech then
        return
    end

    a1._mech = nil

    for i, v in ipairs(_mech.loopList) do
        if v.int and v.int.s then
            v.int.s:Destroy()
        end
    end

    for i2, i3 in ipairs(_mech.emitters) do
        i3:Destroy()
    end
end

function u40.Cleanup(a1) -- Line: 1614
    local baseHigh, baseLow, baseMid, eq, eq_2, eq_3
    pcall(a1._cleanupMechanical, a1)

    local _ipairs = ipairs
    local _allCh = a1._allCh or {}

    for i, v in _ipairs(_allCh) do
        v.sound:Stop()

        v.sound.Volume = v.baseVolume
        v.sound.PlaybackSpeed = v.basePitch
    end

    local _pairs = pairs
    local _soundEQs = a1._soundEQs or {}

    for k, i2 in _pairs(_soundEQs) do
        if i2.eq and i2.eq.Parent then
            eq_2 = i2.eq
            eq_3 = i2.eq
            eq = i2.eq
            baseHigh = i2.baseHigh
            baseMid = i2.baseMid
            baseLow = i2.baseLow
            eq_2.HighGain = baseHigh
            eq_3.MidGain = baseMid
            eq.LowGain = baseLow
        end
    end

    local _pairs_2 = pairs
    local _origGroup = a1._origGroup or {}

    for k2, j in _pairs_2(_origGroup) do
        if k2.Parent then
            k2.SoundGroup = j or nil
        end
    end

    a1._origGroup = {}
    a1._routed = {}

    if not a1.remote then
        if a1._grpExt then
            a1._grpExt.Volume = 1
        end

        local _cabinEQ = a1._cabinEQ

        if _cabinEQ then
            _cabinEQ.LowGain = 0
            _cabinEQ.MidGain = 0
            _cabinEQ.HighGain = 0
        end
    end

    if a1.windSound then
        a1.windSound:Destroy()

        a1.windSound = nil
    end

    local _pairs_3 = pairs
    local _coneConns = a1._coneConns or {}

    for k3, k4 in _pairs_3(_coneConns) do
        k4:Disconnect()
    end

    a1._coneConns = nil
end

return u40