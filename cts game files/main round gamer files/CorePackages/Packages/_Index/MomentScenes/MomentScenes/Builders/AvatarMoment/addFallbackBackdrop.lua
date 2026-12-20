-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment.addFallbackBackdrop
-- Decompile time: 0.69 ms

return function(a1) -- Line: 6; types: a1: userdata
    local Part = Instance.new("Part")
    Part.Name = "Floor"
    Part.Anchored = true
    Part.Size = Vector3.new(40, 1, 40)
    Part.Position = Vector3.new(0, -0.5, 0)
    Part.Color = Color3.fromRGB(40, 40, 48)
    Part.Material = Enum.Material.SmoothPlastic
    Part.Parent = a1
    local Part_2 = Instance.new("Part")
    Part_2.Name = "SkyDome"
    Part_2.Anchored = true
    Part_2.Shape = Enum.PartType.Ball
    Part_2.Size = Vector3.new(80, 80, 80)
    Part_2.Position = Vector3.new(0, 10, 0)
    Part_2.Color = Color3.fromRGB(18, 22, 40)
    Part_2.Material = Enum.Material.SmoothPlastic
    Part_2.CastShadow = false
    local SpecialMesh = Instance.new("SpecialMesh")
    SpecialMesh.MeshType = Enum.MeshType.Sphere
    SpecialMesh.Scale = Vector3.new(-1, -1, -1)
    SpecialMesh.Parent = Part_2
    Part_2.Parent = a1
end