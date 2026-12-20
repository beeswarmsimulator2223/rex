-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.Lightning
-- Decompile time: 3.74 ms

function CreateLightning() -- Line: 1
    local Position_3, magnitude, magnitude_2, v1, v2, v3, v4, v5, v6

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
    local Position = workspace.CurrentCamera.CFrame.Position

    repeat
    until (math.random(-1, 1)) ~= 0

    repeat
    until (math.random(-1, 1)) ~= 0

    if math.random(0, 10) ~= 5 then
        v3 = 200
        v4 = 200
    else
        v3 = 0
        v4 = 0
    end

    v4 = Vector3.new(Position.x + v1 * math.random(v3, 2000), Position.y + 600, Position.z + v2 * (math.random(v4, 2000)))
    local y_2 = 800
    v3 = true
    v2 = 0

    while y_2 > 0 do
        if not v3 or not (v2 < 40) then
            break
        end

        v2 = v2 + 1
        v1 = v4
            + Vector3.new(math.random(-20, 20), math.random(-40, -5), (math.random(-20, 20)))
        v7 = game.Workspace:FindPartsInRegion3(Region3.new(v4 - Vector3.new(10, 40, 10), v4 + Vector3.new(10, -5, 10)), nil, 100)

        if v7 and #v7 > 0 then
            Position_3 = v1

            for i, v in ipairs(v7) do
                if v and Position_3.y < v.Position.y then
                    Position_3 = v.Position
                end
            end

            v1 = Position_3
        end

        magnitude = (v4 - v1).magnitude
        v5, v6 = game.Workspace:FindPartOnRay((Ray.new(v4, v1 - v4)))

        if v5 ~= nil and v6 ~= nil then
            v3 = false
            v7 = Instance.new("Explosion")
            v7.BlastRadius = 0
            v7.BlastPressure = 0
            v7.ExplosionType = Enum.ExplosionType.NoCraters
            v7.Position = v6
            v7.Parent = Model
        end

        if v6 ~= nil then
            v1 = v6
        end

        y_2 = v1.y
        v6 = Lightning:Clone()
        magnitude_2 = (v4 - v1).magnitude
        v6.Size = Vector3.new(3, magnitude_2, 3)
        v6.CFrame = (CFrame.new(v4, v1)) * CFrame.Angles(1.5707963267948966, 0, 0)
            * CFrame.new(0, -magnitude_2 / 2, 0)
        v6.Parent = Model
        v4 = v1
    end

    Model.Parent = game.Workspace
end

return CreateLightning