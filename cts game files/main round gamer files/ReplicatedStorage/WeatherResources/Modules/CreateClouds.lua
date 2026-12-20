-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.CreateClouds
-- Decompile time: 0.67 ms

function CreateClouds() -- Line: 1
    local Model = Instance.new("Model")
    Model.Name = "SmallClouds"
    Model.Parent = game.Workspace
    local Part = Instance.new("Part")
    Part.Name = "Cloud"
    Part.Size = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612)
    Part.Position = Vector3.new(0, -100, 0)
    Part.Anchored = true
    Part.Parent = Model
end

return CreateClouds