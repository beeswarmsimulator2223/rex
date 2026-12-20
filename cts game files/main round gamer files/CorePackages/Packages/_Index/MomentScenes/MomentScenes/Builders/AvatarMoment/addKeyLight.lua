-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment.addKeyLight
-- Decompile time: 0.44 ms

return function(a1) -- Line: 5; types: a1: userdata
    local Part = Instance.new("Part")
    Part.Name = "KeyLight"
    Part.Anchored = true
    Part.Transparency = 1
    Part.CanCollide = false
    Part.Size = Vector3.new(1, 1, 1)
    Part.Position = Vector3.new(-4, 8, 6)
    Part.Parent = a1
    local PointLight = Instance.new("PointLight")
    PointLight.Brightness = 0.7
    PointLight.Range = 16
    PointLight.Color = Color3.fromRGB(255, 244, 220)
    PointLight.Parent = Part
end