-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.Lightning
-- Decompile time: 11.47 ms

function CreateLightning() -- Line: 1
    local GetPosition, Position_2, magnitude, magnitude_2, v1, v2, v3, v4, v5, v6

    repeat
        wait()
    until #game.Players:GetPlayers() > 0

    math.randomseed(tick())

    local Model = Instance.new("Model")
    Model.Name = "Lightning"
    local Lightning = game.ReplicatedStorage.WeatherResources.Parts.Lightning
    local v7 = script.LightningScript:clone()
    v7.Disabled = false
    v7.Parent = Model

    function GetPosition() -- Line: 15; upvalues: GetPosition (val)
        local v1 = game.Players:GetPlayers()[math.random(1, #game.Players:GetPlayers())]

        if workspace:FindFirstChild("VehiclesGarage") then
            return workspace.VehiclesGarage:FindFirstChildWhichIsA("Actor").HullNode.Position
        end

        if workspace:FindFirstChild("Vehicles") then
            return (workspace.Vehicles:GetChildren())[math.random(1, #workspace.Vehicles:GetChildren())].Position
        end

        GetPosition()
    end

    local v8 = GetPosition()

    repeat
    until (math.random(-1, 1)) ~= 0

    repeat
    until (math.random(-1, 1)) ~= 0

    if math.random(0, 10) ~= 5 then
        v4 = 200
        v5 = 200
    else
        v4 = 0
        v5 = 0
    end

    v5 = Vector3.new(v8.x + v2 * math.random(v4, 2000), v8.y + 600, v8.z + v3 * (math.random(v5, 2000)))
    local y_2 = 800
    v4 = true
    v3 = 0

    while y_2 > 0 do
        if not v4 or not (v3 < 40) then
            break
        end

        v3 = v3 + 1
        v2 = v5
            + Vector3.new(math.random(-20, 20), math.random(-40, -5), (math.random(-20, 20)))
        v8 = game.Workspace:FindPartsInRegion3(Region3.new(v5 - Vector3.new(10, 40, 10), v5 + Vector3.new(10, -5, 10)), nil, 100)

        if v8 and #v8 > 0 then
            Position_2 = v2

            for i, v in ipairs(v8) do
                if v and Position_2.y < v.Position.y then
                    Position_2 = v.Position
                end
            end

            v2 = Position_2
        end

        magnitude = (v5 - v2).magnitude
        v6, v1 = game.Workspace:FindPartOnRay((Ray.new(v5, v2 - v5)))

        if v6 ~= nil and v1 ~= nil then
            v4 = false
            v8 = Instance.new("Explosion")
            v8.BlastRadius = 0
            v8.BlastPressure = 0
            v8.ExplosionType = Enum.ExplosionType.NoCraters
            v8.Position = v1
            v8.Parent = Model
        end

        if v1 ~= nil then
            v2 = v1
        end

        y_2 = v2.y
        v1 = Lightning:Clone()
        magnitude_2 = (v5 - v2).magnitude
        v1.Size = Vector3.new(3, magnitude_2, 3)
        v1.CFrame = (CFrame.new(v5, v2)) * CFrame.Angles(1.5707963267948966, 0, 0)
            * CFrame.new(0, -magnitude_2 / 2, 0)
        v1.Parent = Model
        v5 = v2
    end

    Model.Parent = game.Workspace
end

return CreateLightning