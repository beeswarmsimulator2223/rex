-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.getMockHumanoidModel
-- Decompile time: 0.52 ms

return function() -- Line: 4
    local Model = Instance.new("Model")
    Instance.new("Humanoid").Parent = Model
    local Part = Instance.new("Part")
    Part.Name = "HumanoidRootPart"
    Part.Size = Vector3.new(2, 2, 1)
    Part.Position = Vector3.new(0, 2, 0)
    Part.Transparency = 1
    Part.Parent = Model
    local Part_2 = Instance.new("Part")
    Part_2.Name = "Head"
    Part_2.Size = Vector3.new(2, 1, 1)
    Part_2.Position = Vector3.new(0, 5, 0)
    Part_2.Shape = Enum.PartType.Ball
    Part_2.Parent = Model
    local Part_3 = Instance.new("Part")
    Part_3.Name = "Torso"
    Part_3.Size = Vector3.new(2, 2, 1)
    Part_3.Position = Vector3.new(0, 3.5, 0)
    Part_3.Parent = Model
    Model.PrimaryPart = Part

    return Model
end