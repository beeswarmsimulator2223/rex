-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.InteriorMuffle
-- Decompile time: 7.74 ms

local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10

local function lerp(a1, a2, a3) -- Line: 9
    return a1 + (a2 - a1) * a3
end

local function ensureEqualizer(a1) -- Line: 13; types: a1: userdata
    if not a1 then
        return nil
    end

    local InteriorMuffleEQ = a1:FindFirstChild("InteriorMuffleEQ")

    if not InteriorMuffleEQ or not InteriorMuffleEQ:IsA("EqualizerSoundEffect") then
        InteriorMuffleEQ = Instance.new("EqualizerSoundEffect")
        InteriorMuffleEQ.Name = "InteriorMuffleEQ"
        InteriorMuffleEQ.Parent = a1
    end

    InteriorMuffleEQ.LowGain = 0
    InteriorMuffleEQ.MidGain = 0
    InteriorMuffleEQ.HighGain = 0

    return InteriorMuffleEQ
end

local function getBaseVolume(a1) -- Line: 27; types: a1: userdata?
    if not a1 then
        return 1
    end

    local Attribute = a1:GetAttribute("InteriorMuffleBaseVolume")

    if typeof(Attribute) == "number" then
        a1.Volume = Attribute
        return Attribute
    end

    a1:SetAttribute("InteriorMuffleBaseVolume", a1.Volume)

    return a1.Volume
end

function u10.new() -- Line: 38; upvalues: u10 (val), SoundService (val), RunService (val)
    local Volume_2, Volume_4, v1
    local u3 = setmetatable(
        {},
        u10
    )
    u3._destroyed = false
    u3._inCockpit = false
    u3._exteriorGroup = SoundService:FindFirstChild("Sounds")
    u3._interiorGroup = SoundService:FindFirstChild("Interior")
    local _exteriorGroup = u3._exteriorGroup

    if _exteriorGroup then
        local InteriorMuffleEQ = _exteriorGroup:FindFirstChild("InteriorMuffleEQ")

        if not InteriorMuffleEQ or not InteriorMuffleEQ:IsA("EqualizerSoundEffect") then
            InteriorMuffleEQ = Instance.new("EqualizerSoundEffect")
            InteriorMuffleEQ.Name = "InteriorMuffleEQ"
            InteriorMuffleEQ.Parent = _exteriorGroup
        end

        InteriorMuffleEQ.LowGain = 0
        InteriorMuffleEQ.MidGain = 0
        InteriorMuffleEQ.HighGain = 0
        v1 = InteriorMuffleEQ
    else
        v1 = nil
    end

    u3._exteriorEQ = v1
    local _interiorGroup = u3._interiorGroup

    if _interiorGroup then
        local InteriorMuffleEQ_2 = _interiorGroup:FindFirstChild("InteriorMuffleEQ")

        if not InteriorMuffleEQ_2 or not InteriorMuffleEQ_2:IsA("EqualizerSoundEffect") then
            InteriorMuffleEQ_2 = Instance.new("EqualizerSoundEffect")
            InteriorMuffleEQ_2.Name = "InteriorMuffleEQ"
            InteriorMuffleEQ_2.Parent = _interiorGroup
        end

        InteriorMuffleEQ_2.LowGain = 0
        InteriorMuffleEQ_2.MidGain = 0
        InteriorMuffleEQ_2.HighGain = 0
        v1 = InteriorMuffleEQ_2
    else
        v1 = nil
    end

    u3._interiorEQ = v1
    local _exteriorGroup_2 = u3._exteriorGroup

    if _exteriorGroup_2 then
        local Attribute = _exteriorGroup_2:GetAttribute("InteriorMuffleBaseVolume")

        if typeof(Attribute) ~= "number" then
            _exteriorGroup_2:SetAttribute("InteriorMuffleBaseVolume", _exteriorGroup_2.Volume)

            Volume_2 = _exteriorGroup_2.Volume
        else
            _exteriorGroup_2.Volume = Attribute
            Volume_2 = Attribute
        end
    else
        Volume_2 = 1
    end

    u3._exteriorBaseVolume = Volume_2
    local _interiorGroup_2 = u3._interiorGroup

    if _interiorGroup_2 then
        local Attribute_2 = _interiorGroup_2:GetAttribute("InteriorMuffleBaseVolume")

        if typeof(Attribute_2) ~= "number" then
            _interiorGroup_2:SetAttribute("InteriorMuffleBaseVolume", _interiorGroup_2.Volume)

            Volume_4 = _interiorGroup_2.Volume
        else
            _interiorGroup_2.Volume = Attribute_2
            Volume_4 = Attribute_2
        end
    else
        Volume_4 = 1
    end

    u3._interiorBaseVolume = Volume_4
    u3.exteriorMuffleMidGain = -10
    u3.exteriorMuffleHighGain = -25
    u3.exteriorMuffleVolume = 0.4
    u3.interiorMuffleMidGain = -6
    u3.interiorMuffleHighGain = -18
    u3.interiorMuffleVolume = 0.6
    u3._renderConn = RunService.RenderStepped:Connect(function(a1) -- Line: 61; upvalues: u3 (val)
        if u3._destroyed then
            return
        end

        u3:_step(a1)
    end)

    return u3
end

function u10.SetCockpit(a1, a2) -- Line: 69; types: a1: table, a2: boolean
    a1._inCockpit = not not a2
end

function u10:_step(a2) -- Line: 73; types: self: table, a2: number
    local v1 = math.clamp(a2 * 6, 0, 1)
    local v2 = if not self._inCockpit then 0 else 1
    local v3 = if not self._inCockpit then v1 else 1

    if self._exteriorEQ then
        local _exteriorEQ = self._exteriorEQ
        local MidGain = self._exteriorEQ.MidGain
        _exteriorEQ.MidGain = MidGain + (self.exteriorMuffleMidGain * v2 - MidGain) * v3
        local _exteriorEQ_2 = self._exteriorEQ
        local HighGain = self._exteriorEQ.HighGain
        _exteriorEQ_2.HighGain = HighGain + (self.exteriorMuffleHighGain * v2 - HighGain) * v3
    end

    if self._exteriorGroup then
        local _exteriorBaseVolume = self._exteriorBaseVolume
        v1 = _exteriorBaseVolume
            + (self._exteriorBaseVolume * self.exteriorMuffleVolume - _exteriorBaseVolume) * v2
        local _exteriorGroup = self._exteriorGroup
        local Volume = self._exteriorGroup.Volume
        _exteriorGroup.Volume = Volume + (v1 - Volume) * v3
    end
end

function u10.Destroy(a1) -- Line: 90
    a1._destroyed = true

    if a1._renderConn then
        a1._renderConn:Disconnect()

        a1._renderConn = nil
    end

    if a1._exteriorEQ then
        a1._exteriorEQ.MidGain = 0
        a1._exteriorEQ.HighGain = 0
    end

    if a1._interiorEQ then
        a1._interiorEQ.MidGain = 0
        a1._interiorEQ.HighGain = 0
    end

    if a1._exteriorGroup then
        a1._exteriorGroup.Volume = a1._exteriorBaseVolume
    end

    if a1._interiorGroup then
        a1._interiorGroup.Volume = a1._interiorBaseVolume
    end
end

return u10