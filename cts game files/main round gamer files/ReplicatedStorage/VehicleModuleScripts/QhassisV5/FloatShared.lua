-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.FloatShared
-- Decompile time: 6.96 ms

local u0 = {
    PARTICLE_TEXTURE = "rbxassetid://11561441334",
    WATER_SOUND_ID = "rbxassetid://107448284605243",
    SOUND_FADE_TIME = 0.5,
}

function u0.makeEmitter(a1, a2) -- Line: 7; upvalues: u0 (val); types: a1: userdata?, a2: string?
    if not a1 then
        return nil
    end

    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Name = a2 or "FloatSpray"
    ParticleEmitter.Texture = u0.PARTICLE_TEXTURE
    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.Lifetime = NumberRange.new(0.4, 0.9)
    ParticleEmitter.Speed = NumberRange.new(8, 18)
    ParticleEmitter.SpreadAngle = Vector2.new(20, 20)
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-60, 60)
    ParticleEmitter.FlipbookFramerate = NumberRange.new(13, 18)
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    ParticleEmitter.WindAffectsDrag = true
    ParticleEmitter.FlipbookStartRandom = true
    ParticleEmitter.ZOffset = 0.3
    ParticleEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5), (NumberSequenceKeypoint.new(1, 4.5))})
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.4),
        NumberSequenceKeypoint.new(0.7, 0.6),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    ParticleEmitter.LightEmission = 0.3
    ParticleEmitter.LightInfluence = 0.6
    ParticleEmitter.EmissionDirection = Enum.NormalId.Back
    ParticleEmitter.VelocityInheritance = 0.5
    ParticleEmitter.Acceleration = Vector3.new(0, -8, 0)
    ParticleEmitter.Parent = a1

    return ParticleEmitter
end

function u0.makeWaterSound(a1, a2) -- Line: 43; upvalues: u0 (val); types: a1: userdata, a2: string?
    local Sound = Instance.new("Sound")
    Sound.Name = a2 or "FloatWater"
    Sound.SoundId = u0.WATER_SOUND_ID
    Sound.Volume = 0
    Sound.Looped = true
    Sound.PlaybackSpeed = 1
    Sound.RollOffMinDistance = 20
    Sound.RollOffMaxDistance = 250
    Sound.SoundGroup = (game:GetService("SoundService")):FindFirstChild("Sounds")
    Sound.Parent = a1

    Sound:Play()

    return Sound
end

u0.EMITTER_ACTIVITY_THRESHOLD = 0.05
u0.SPRAY_SUBMERGE = 0

function u0.createSprayRig(a1, a2) -- Line: 67; upvalues: u0 (val); types: a1: userdata, a2: string?
    local Attachment = Instance.new("Attachment")
    Attachment.Name = (a2 or "FloatSpray") .. "_Att"
    Attachment.Parent = a1

    return {attachment = Attachment, emitter = u0.makeEmitter(Attachment, a2)}
end

function u0.idleSprayRig(a1) -- Line: 75; types: a1: table?
    if a1 and a1.emitter then
        a1.emitter.Rate = 0
    end
end

function u0.destroySprayRig(a1) -- Line: 82; types: a1: table?
    if not a1 then
        return
    end

    if a1.emitter then
        a1.emitter:Destroy()
    end

    if a1.attachment then
        a1.attachment:Destroy()
    end
end

function u0.updateSprayRig(a1, a2, a3, a4, a5, a6)
    -- Line: 92
    -- upvalues: u0 (val)
    -- types: a1: table, a2: vector, a3: number, a4: vector, a5: number
    local v1 = Vector3.new(a4.X, 0, a4.Z)
    local Unit = if not (v1.Magnitude < 0.001) then v1.Unit else Vector3.new(0, 0, -1)
    local v2 = Vector3.new(a2.X, a3 - u0.SPRAY_SUBMERGE, a2.Z)
    a1.attachment.WorldCFrame = CFrame.lookAt(v2, v2 + Unit, (Vector3.new(0, 1, 0)))

    u0.updateEmitter(a1.emitter, a5, a6)
end

function u0.detectWater(a1, a2) -- Line: 116; types: a1: userdata, a2: userdata
    local v1 = a1.Position + Vector3.new(0, 10, 0)
    local v2 = workspace:Raycast(v1, Vector3.new(0, -10, 0), a2)
    local v3 = false

    if v2 ~= nil then
        v3 = v2.Material == Enum.Material.Water
    end

    return v3, v2
end

function u0.updateEmitter(a1, a2, a3) -- Line: 125; upvalues: u0 (val); types: a1: userdata?, a2: number
    if not a1 then
        return
    end

    if a2 < u0.EMITTER_ACTIVITY_THRESHOLD then
        a1.Enabled = false
        return
    end

    a1.Enabled = true
    a1.Rate = math.clamp(a2 * 70, 5, 90)
    a1.EmissionDirection = a3
end

function u0.disableEmitter(a1) -- Line: 140; types: a1: userdata?
    if a1 then
        a1.Enabled = false
    end
end

function u0.updateWaterSound(a1, a2, a3, a4)
    -- Line: 146
    -- upvalues: u0 (val)
    -- types: a1: userdata?, a2: boolean, a3: number, a4: number
    if not a1 then
        return
    end

    local v1 = if not a2 then 0 else a3 * 0.3 + 0.1
    local v2 = if not a2 then 0.8 else a3 * 0.5 + 0.8
    local v3 = 1 - math.exp(-a4 / u0.SOUND_FADE_TIME)
    a1.Volume = a1.Volume + (v1 - a1.Volume) * v3
    a1.PlaybackSpeed = a1.PlaybackSpeed + (v2 - a1.PlaybackSpeed) * v3
end

return u0