-- Script path: game:GetService("ReplicatedStorage").DamageSim.ImpactFXModule
-- Decompile time: 16.59 ms

local Particles = game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("Particles")
game:GetService("ReplicatedStorage")

local v1 = {}

local function createSparks(a1, a2) -- Line: 7; upvalues: Particles (val)
    local v1 = a1 / 50
    local v2 = a1 * 2 * shared.ImpactParticles.Value

    for i = 1, v2 do
        local u16 = Particles.TrailPart:Clone()
        u16.Position = a2.WorldPosition
        u16.Trail.Lifetime = v1
        u16.Attachment0.Position = Vector3.new(-a1 / 40, 0, 0)
        u16.Attachment1.Position = Vector3.new(a1 / 40, 0, 0)

        ;(game:GetService("TweenService")):Create(
            u16.Attachment0,
            TweenInfo.new(v1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Position = Vector3.new(0, 0, 0)}
        ):Play()

        ;(game:GetService("TweenService")):Create(
            u16.Attachment1,
            TweenInfo.new(v1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Position = Vector3.new(0, 0, 0)}
        ):Play()

        u16.Parent = workspace.Projectiles
        u16.AssemblyLinearVelocity = Vector3.new(math.random(-100, 100), math.random(-100, 100), (math.random(-100, 100)))

        task.delay(
            v1 * 2,
            function() -- Line: 19; upvalues: u16 (val)
                u16:Destroy()
            end
        )
    end
end

function v1.MetalFX(a1, a2, a3)
    -- Line: 25
    -- upvalues: Particles (val), createSparks (val)
    -- types: a1: userdata, a2: number, a3: string
    local v1
    local v2 = math.clamp((a2 / 7) ^ 1.4 * 0.2, 2, 20)
    local v3 = math.sqrt(a2) / 11
    local _next = next
    local Children, Children_2 = Particles.Metal:GetChildren()

    for k, v in _next, Children, Children_2 do
        v1 = v:Clone()
        v1.Parent = a1

        if v.Name == "ImpactParticle" then
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 2),
                NumberSequenceKeypoint.new(0.7, math.clamp(v2, 1, 60), 1),
                (NumberSequenceKeypoint.new(1, 0)),
            })
            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif v.Name == "Smoke" then
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 2),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif string.find(v.Name, "SparksFlipbook") then
            v1.Lifetime = NumberRange.new(v3)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 4),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif not string.find(v.Name, "SparkParticles") then
            v1:Emit(1 * shared.ImpactParticles.Value)
        else
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1:Emit((math.clamp(math.floor(a2 / 10), 0, 6)) ^ 2)
        end
    end

    createSparks(v2 * 3, a1)
end

function v1.TankFX(a1, a2, a3)
    -- Line: 63
    -- upvalues: Particles (val), createSparks (val)
    -- types: a1: userdata, a2: number, a3: string
    local v1
    local v2 = math.clamp((a2 / 7) ^ 1.4 * 0.2, 2, 20)
    local v3 = math.sqrt(a2) / 11
    local _next = next
    local Children, Children_2 = Particles.Metal:GetChildren()

    for k, v in _next, Children, Children_2 do
        v1 = v:Clone()
        v1.Parent = a1

        if v.Name == "ImpactParticle" then
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 2),
                NumberSequenceKeypoint.new(0.7, math.clamp(v2, 1, 60), 1),
                (NumberSequenceKeypoint.new(1, 0)),
            })
            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif v.Name == "Smoke" then
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 2),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif string.find(v.Name, "SparksFlipbook") then
            v1.Lifetime = NumberRange.new(v3)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 4),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif not string.find(v.Name, "SparkParticles") then
            v1:Emit(1 * shared.ImpactParticles.Value)
        else
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1:Emit((math.clamp(math.floor(a2 / 10), 0, 6)) ^ 1.5)
        end
    end

    createSparks(v2 * 3, a1)
end

function v1.TankFXHE(a1, a2, a3)
    -- Line: 101
    -- upvalues: Particles (val), createSparks (val)
    -- types: a1: userdata, a2: number, a3: string
    local v1
    local v2 = math.clamp((a2 / 7) ^ 1.4 * 0.2, 2, 20)
    local v3 = math.sqrt(a2) / 11
    local _next = next
    local Children, Children_2 = Particles.HETank:GetChildren()

    for k, v in _next, Children, Children_2 do
        v1 = v:Clone()
        v1.Parent = a1

        if v.Name == "ImpactParticle" then
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 2),
                NumberSequenceKeypoint.new(0.7, math.clamp(v2, 1, 60), 1),
                (NumberSequenceKeypoint.new(1, 0)),
            })
            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif v.Name == "Smoke" then
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 2),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif string.find(v.Name, "SparksFlipbook") then
            v1.Lifetime = NumberRange.new(v3)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 4),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit(1 * shared.ImpactParticles.Value)
        elseif string.find(v.Name, "SparkParticles") then
            v1.Lifetime = NumberRange.new(v3 * 2)
            v1:Emit((math.clamp(math.floor(a2 / 10), 0, 6)) ^ 2)
        elseif not string.find(v.Name, "HESparks") then
            v1:Emit(1 * shared.ImpactParticles.Value)
        else
            v1.Lifetime = NumberRange.new(v3)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 4),
                (NumberSequenceKeypoint.new(1, v2 * 7)),
            })

            v1:Emit((math.clamp(math.floor(a2), 0, 10)))
        end
    end

    createSparks(v2 * 3, a1)
end

function v1.DirtFX(a1, a2, a3)
    -- Line: 146
    -- upvalues: Particles (val), createSparks (val)
    -- types: a1: userdata, a2: number, a3: string
    local v1
    local v2 = 1

    if a3 == "HE" or a3 == "HESH" then
        v2 = math.clamp((a2 / 5) ^ 1.4 * 0.2, 0.2, 20) / 1.5
    elseif a3 == "AP" or a3 == "APHE" or a3 == "APDS" or a3 == "APFSDS" then
        v2 = math.clamp((a2 / 5) ^ 1.4 * 0.2, 0.2, 20) / 2
    elseif a3 == "ATGM" or a3 == "HEAT" then
        v2 = math.clamp((a2 / 5) ^ 1.4 * 0.2, 0.2, 20) / 1.5
    end

    local _next = next
    local Children, Children_2 = Particles.Dirt:GetChildren()

    for k, v in _next, Children, Children_2 do
        v1 = v:Clone()
        v1.Parent = a1

        if v.Name == "Dirt" then
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0, 0),
                NumberSequenceKeypoint.new(0.0103, v2 * 3.37, 0.562),
                NumberSequenceKeypoint.new(0.0264, v2 * 5.25, 0.32),
                NumberSequenceKeypoint.new(0.0608, v2 * 7.31, 0.409),
                NumberSequenceKeypoint.new(0.11, v2 * 8.81, 0.572),
                NumberSequenceKeypoint.new(0.179, v2 * 9.69, 0.313),
                (NumberSequenceKeypoint.new(1, 10, 0)),
            })
            v1.Lifetime = NumberRange.new(v2 * 0.75, v2 * 12)
        elseif v.Name == "DirtParticles" then
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0, 0),
                NumberSequenceKeypoint.new(0.0563, v2 * 2.12, 0.875),
                NumberSequenceKeypoint.new(0.215, v2 * 3.81, 1.44),
                (NumberSequenceKeypoint.new(1, 5.44, 0)),
            })
            v1.Lifetime = NumberRange.new(v2 * 0.75, v2 * 12)
        elseif string.find(v.Name, "HESparks") then
            v1.TimeScale = 2
            v1.Lifetime = NumberRange.new(v2 * 0.05, v2 * 0.12)
            v1.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2 * 2),
                (NumberSequenceKeypoint.new(1, v2 * 2)),
            })

            v1:Emit((math.clamp(math.floor(a2), 0, 10)))
        end

        if v.Name ~= "ImpactParticle" then
            v1:Emit((math.clamp(math.floor((a2 / 20) ^ 1.4 * 0.5), 1, 20)) * shared.ImpactParticles.Value)
        else
            v1:Emit(1 * shared.ImpactParticles.Value)
        end
    end

    createSparks(v2 * 6, a1)
end

return v1