-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.BabadooFolder.TrackEffects
-- Decompile time: 19.44 ms

return {
    ParticleDirt = function(a1, a2, a3, a4) -- Line: 3
        local v1 = Instance.new("ParticleEmitter", a1)
        v1.Texture = "rbxassetid://173642823"
        v1.Acceleration = Vector3.new(0, -35, 0)
        v1.SpreadAngle = Vector2.new(30, 30)
        v1.Drag = 1
        v1.VelocityInheritance = 1
        v1.Speed = NumberRange.new(5, 10)
        v1.Lifetime = NumberRange.new(0.5)
        v1.Rate = 0
        local v2 = v1:Clone()
        v2.Parent = a2
        v2.EmissionDirection = Enum.NormalId.Front
        local v3 = v1:Clone()
        v3.Parent = a3
        v3.EmissionDirection = Enum.NormalId.Back
        local v4 = v1:Clone()
        v4.Parent = a4

        return v1, v2, v3, v4
    end,
    ParticleDust = function(a1) -- Line: 28
        local v1 = game.ReplicatedStorage.VehicleModuleScripts.Particles.Wheels.Dust1:Clone()
        v1.Rate = 0
        v1.Parent = a1

        return v1
    end,
    getDustProperties = function() -- Line: 35
        local v1 = {}
        local Asphalt = Enum.Material.Asphalt
        v1[Asphalt] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Basalt = Enum.Material.Basalt
        v1[Basalt] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Brick = Enum.Material.Brick
        v1[Brick] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Cobblestone = Enum.Material.Cobblestone
        v1[Cobblestone] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Concrete = Enum.Material.Concrete
        v1[Concrete] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local CorrodedMetal = Enum.Material.CorrodedMetal
        v1[CorrodedMetal] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local CrackedLava = Enum.Material.CrackedLava
        v1[CrackedLava] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local DiamondPlate = Enum.Material.DiamondPlate
        v1[DiamondPlate] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Fabric = Enum.Material.Fabric
        v1[Fabric] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 3))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Foil = Enum.Material.Foil
        v1[Foil] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Glacier = Enum.Material.Glacier
        v1[Glacier] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 7))}),
            Lifetime = NumberRange.new(2, 4),
        }
        local Glass = Enum.Material.Glass
        v1[Glass] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Granite = Enum.Material.Granite
        v1[Granite] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Grass = Enum.Material.Grass
        v1[Grass] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.5),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Ground = Enum.Material.Ground
        v1[Ground] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.5),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Ice = Enum.Material.Ice
        v1[Ice] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 7))}),
            Lifetime = NumberRange.new(2, 4),
        }
        local LeafyGrass = Enum.Material.LeafyGrass
        v1[LeafyGrass] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.5),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 6))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Limestone = Enum.Material.Limestone
        v1[Limestone] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.5),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Marble = Enum.Material.Marble
        v1[Marble] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Metal = Enum.Material.Metal
        v1[Metal] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Mud = Enum.Material.Mud
        v1[Mud] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Pavement = Enum.Material.Pavement
        v1[Pavement] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Pebble = Enum.Material.Pebble
        v1[Pebble] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Rock = Enum.Material.Rock
        v1[Rock] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.5),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 3),
        }
        local Salt = Enum.Material.Salt
        v1[Salt] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.3),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 7))}),
            Lifetime = NumberRange.new(2, 3),
        }
        local Sand = Enum.Material.Sand
        v1[Sand] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 4), (NumberSequenceKeypoint.new(1, 8))}),
            Lifetime = NumberRange.new(2, 4),
        }
        local Sandstone = Enum.Material.Sandstone
        v1[Sandstone] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 4), (NumberSequenceKeypoint.new(1, 7))}),
            Lifetime = NumberRange.new(2, 4),
        }
        local Slate = Enum.Material.Slate
        v1[Slate] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.7),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 5))}),
            Lifetime = NumberRange.new(1, 2),
        }
        local Snow = Enum.Material.Snow
        v1[Snow] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 4), (NumberSequenceKeypoint.new(1, 8))}),
            Lifetime = NumberRange.new(1, 4),
        }
        local Wood = Enum.Material.Wood
        v1[Wood] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local WoodPlanks = Enum.Material.WoodPlanks
        v1[WoodPlanks] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.9),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local SmoothPlastic = Enum.Material.SmoothPlastic
        v1[SmoothPlastic] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.8),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Plastic = Enum.Material.Plastic
        v1[Plastic] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.8),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local ForceField = Enum.Material.ForceField
        v1[ForceField] = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0.8),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5), (NumberSequenceKeypoint.new(1, 4))}),
            Lifetime = NumberRange.new(1, 1),
        }
        local Water = Enum.Material.Water
        v1[Water] = {
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 1))}),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))}),
            Lifetime = NumberRange.new(0, 0),
        }

        return v1
    end,
}