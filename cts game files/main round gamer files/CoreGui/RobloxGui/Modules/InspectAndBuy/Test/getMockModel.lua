-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Test.getMockModel
-- Decompile time: 0.69 ms

return function() -- Line: 4
    local Model = Instance.new("Model")
    local Part = Instance.new("Part")
    Part.Name = "HumanoidRootPart"
    Part.Parent = Model
    local Humanoid = Instance.new("Humanoid")
    Humanoid.Name = "Humanoid"
    Humanoid.Parent = Model
    local HumanoidDescription = Instance.new("HumanoidDescription")
    HumanoidDescription.Name = "HumanoidDescription"
    HumanoidDescription.Parent = Humanoid

    return Model
end