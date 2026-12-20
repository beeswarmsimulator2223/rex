-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Steps
-- Decompile time: 33.18 ms

local u0 = {}
local Space = require(script.Parent.Space)
u0.__index = u0
u0.SOUND = "rbxassetid://6370685879"
u0.SKIP = 0.33
u0.GAIN = 5
u0.SURFACES = {
    hard = {
        low = 0,
        mid = 0,
        high = 0,
        pitch = 1,
        volume = 1,
    },
    grass = {
        low = 2,
        mid = -4,
        high = -14,
        pitch = 0.94,
        volume = 0.85,
    },
    wood = {
        low = 5,
        mid = 2,
        high = -5,
        pitch = 0.88,
        volume = 1,
    },
    metal = {
        low = -6,
        mid = 2,
        high = 7,
        pitch = 1.12,
        volume = 1,
    },
    sand = {
        low = -2,
        mid = -7,
        high = -16,
        pitch = 0.9,
        volume = 0.75,
    },
    snow = {
        low = 0,
        mid = -9,
        high = -20,
        pitch = 0.85,
        volume = 0.7,
    },
    carpet = {
        low = -3,
        mid = -9,
        high = -22,
        pitch = 0.9,
        volume = 0.55,
    },
}
local Material = Enum.Material
u0.MATERIALS = {
    [Material.Grass] = "grass",
    [Material.LeafyGrass] = "grass",
    [Material.Ground] = "grass",
    [Material.Mud] = "grass",
    [Material.Wood] = "wood",
    [Material.WoodPlanks] = "wood",
    [Material.Metal] = "metal",
    [Material.CorrodedMetal] = "metal",
    [Material.DiamondPlate] = "metal",
    [Material.Foil] = "metal",
    [Material.Sand] = "sand",
    [Material.Salt] = "sand",
    [Material.Snow] = "snow",
    [Material.Glacier] = "snow",
    [Material.Ice] = "snow",
    [Material.Fabric] = "carpet",
}

local function silence(a1) -- Line: 44; types: a1: userdata
    if a1:IsA("Sound") and a1.Name == "Running" then
        a1.Volume = 0
        ;(a1:GetPropertyChangedSignal("Volume")):Connect(function() -- Line: 47; upvalues: a1 (val)
            if a1.Volume ~= 0 then
                a1.Volume = 0
            end
        end)
    end
end

local function newSound(a1) -- Line: 57; upvalues: u0 (val); types: a1: userdata
    local Sound = Instance.new("Sound")
    Sound.Name = "Step"
    Sound.SoundId = u0.SOUND
    Sound.RollOffMinDistance = 6
    Sound.RollOffMaxDistance = 60
    local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
    EqualizerSoundEffect.Enabled = false
    EqualizerSoundEffect.Parent = Sound
    Sound.Parent = a1

    return Sound
end

function u0.new(a1, a2) -- Line: 71; upvalues: u0 (val), silence (val); types: a1: userdata, a2: userdata
    local Attachment, EqualizerSoundEffect, EqualizerSoundEffect_2, EqualizerSoundEffect_3, Sound, Sound_2, Sound_3,
        v1
    local v2 = {
        model = a1,
        root = a2,
        att = {},
        pool = {},
        last = {},
    }
    local v3 = setmetatable(v2, u0)

    for i, j in a2:GetChildren() do
        silence(j)
    end

    v3.conn = a2.ChildAdded:Connect(silence)

    for k, n in {"L", "R"} do
        Attachment = Instance.new("Attachment")
        Attachment.Name = "Step" .. n
        Attachment.Parent = a2
        v3.att[n] = Attachment
        v1 = {}
        Sound = Instance.new("Sound")
        Sound.Name = "Step"
        Sound.SoundId = u0.SOUND
        Sound.RollOffMinDistance = 6
        Sound.RollOffMaxDistance = 60
        EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect.Enabled = false
        EqualizerSoundEffect.Parent = Sound
        Sound.Parent = Attachment
        v1[1] = Sound
        Sound_2 = Instance.new("Sound")
        Sound_2.Name = "Step"
        Sound_2.SoundId = u0.SOUND
        Sound_2.RollOffMinDistance = 6
        Sound_2.RollOffMaxDistance = 60
        EqualizerSoundEffect_2 = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect_2.Enabled = false
        EqualizerSoundEffect_2.Parent = Sound_2
        Sound_2.Parent = Attachment
        v1[2] = Sound_2
        Sound_3 = Instance.new("Sound")
        Sound_3.Name = "Step"
        Sound_3.SoundId = u0.SOUND
        Sound_3.RollOffMinDistance = 6
        Sound_3.RollOffMaxDistance = 60
        EqualizerSoundEffect_3 = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect_3.Enabled = false
        EqualizerSoundEffect_3.Parent = Sound_3
        Sound_3.Parent = Attachment
        v1[3] = Sound_3
        v3.pool[n] = v1
    end

    v2 = RaycastParams.new()
    v2.FilterType = Enum.RaycastFilterType.Exclude
    v2.FilterDescendantsInstances = {a1}
    v2.IgnoreWater = true
    v3.params = v2

    return v3
end

function u0.plant(a1, a2, a3, a4, a5)
    -- Line: 98
    -- upvalues: Space (val), u0 (val)
    -- types: a1: table, a2: string, a3: vector, a4: number, a5: number
    local v1 = os.clock()

    if v1 - (a1.last[a2] or 0) < 0.12 then
        return
    end

    a1.last[a2] = v1
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and 90 < (CurrentCamera.CFrame.Position - a3).Magnitude then
        return
    end

    v1 = Space.cast(a3, Vector3.new(0, -a5, 0), a1.params)

    if not v1 then
        return
    end

    local hard = u0.SURFACES[u0.MATERIALS[v1.Material] or "hard"]
        or u0.SURFACES.hard
    local v2 = a1.att[a2]
    local v3 = a1.pool[a2]

    if v2 and v2.Parent and v3 then
        local v4
        v2.WorldPosition = v1.Position
        local v5 = nil
        local v6 = v3
        local v7 = nil
        local v8 = nil

        for i, j in v6, v7, v8 do
            if j.Parent and not j.IsPlaying then
                v5 = j
                break
            end
        end

        if not v5 then
            local Sound
            v7 = nil
            v8 = nil
            v4 = a4

            for k, n in v3, v7, v8 do
                if not n.Parent then
                    Sound = Instance.new("Sound")
                    Sound.Name = "Step"
                    Sound.SoundId = u0.SOUND
                    Sound.RollOffMinDistance = 6
                    Sound.RollOffMaxDistance = 60
                    v1 = Instance.new("EqualizerSoundEffect")
                    v1.Enabled = false
                    v1.Parent = Sound
                    Sound.Parent = v2
                    v3[k] = Sound
                    n = v3[k]
                end

                if not v5 or v5.TimePosition < n.TimePosition then
                    v5 = n
                end
            end
        end

        if v5.SoundId ~= u0.SOUND then
            v5.SoundId = u0.SOUND
        end

        v5.Volume = math.min((math.clamp((v4 - 3) / 15, 0, 1) * 0.35 + 0.35) * hard.volume * u0.GAIN, 10)
        v5.PlaybackSpeed = hard.pitch * (1 + (math.random() * 2 - 1) * 0.08)
        v3 = v5:FindFirstChildOfClass("EqualizerSoundEffect")

        if v3 then
            v6 = true

            if hard.low == 0 then
                v6 = true

                if hard.mid == 0 then
                    v6 = hard.high ~= 0
                end
            end

            v3.Enabled = v6
            local low = hard.low
            local mid = hard.mid
            local high = hard.high
            v3.LowGain = low
            v3.MidGain = mid
            v3.HighGain = high
        end

        v5.TimePosition = u0.SKIP
        v5:Play()
    end
end

function u0.destroy(a1) -- Line: 152
    if a1.conn then
        a1.conn:Disconnect()
    end

    for i, j in a1.att do
        j:Destroy()
    end
end

return u0