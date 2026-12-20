-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SeekerTrack.Kinds.TV
-- Decompile time: 13.72 ms

local TrajectoryShared = require(game.ReplicatedStorage.VehicleModuleScripts.TrajectoryShared)
local u6 = {name = "TV", needsRadar = false}
local u9 = {}
local v1 = {offset = Vector3.new(0, 0, 0), weight = 5}
local v2 = {offset = Vector3.new(1, 0, 0), weight = 0.5}
local v3 = {offset = Vector3.new(-1, 0, 0), weight = 0.5}
local v4 = {offset = Vector3.new(0, 1, 0), weight = 0.5}
local v5 = {offset = Vector3.new(0, -1, 0), weight = 0.5}
local v6 = {offset = Vector3.new(0, 0, 1), weight = 0.5}
local v7 = {offset = Vector3.new(0, 0, -1), weight = 0.5}
local v8 = {offset = Vector3.new(1, 1, 1), weight = 0.25}
local v9 = {offset = Vector3.new(1, 1, -1), weight = 0.25}
local v10 = {offset = Vector3.new(-1, 1, 1), weight = 0.25}
local v11 = {offset = Vector3.new(-1, 1, -1), weight = 0.25}
local v12 = {offset = Vector3.new(1, -1, 1), weight = 0.25}
local v13 = {offset = Vector3.new(1, -1, -1), weight = 0.25}
local v14 = {offset = Vector3.new(-1, -1, 1), weight = 0.25}
local v15 = {offset = Vector3.new(-1, -1, -1), weight = 0.25}
u9[1] = v1
u9[2] = v2
u9[3] = v3
u9[4] = v4
u9[5] = v5
u9[6] = v6
u9[7] = v7
u9[8] = v8
u9[9] = v9
u9[10] = v10
u9[11] = v11
u9[12] = v12
u9[13] = v13
u9[14] = v14
u9[15] = v15

local function getPoints(a1) -- Line: 25; upvalues: u9 (val)
    if a1 and a1.Parent then
        local v1
        local success, err = pcall(function() -- Line: 27; upvalues: a1 (val)
            return a1.Size
        end)

        if not success then
            return {}
        end

        local CFrame = a1.CFrame
        local v2 = err * 0.5
        local v3 = table.create(#u9)

        for i, v in ipairs(u9) do
            v1 = {
                position = CFrame:PointToWorldSpace(v.offset * v2),
                weight = v.weight,
            }
            v3[i] = v1
        end

        return v3
    end

    return {}
end

function u6.calcLockStrength(a1, a2, a3, a4, a5) -- Line: 42; upvalues: getPoints (val)
    local position, v1, v2, v3

    if not a2[1] then
        a2 = {a2}
    end

    local WorldPosition = a1.head.WorldPosition
    local LookVector = a1.head.WorldCFrame.LookVector
    local v4 = Vector3.new(0, 0, 0)
    local v5 = 0
    local v6 = 0
    local v7, v8 = a1, a4

    for i, v in ipairs(a2) do
        if v and v.Parent then
            v1 = getPoints(v)
            v2 = v:FindFirstAncestorWhichIsA("Model")

            for i2, i3 in ipairs(v1) do
                position = i3.position
                v3 = position - WorldPosition

                if v7.inFOV(position, WorldPosition, LookVector, (v3:Dot(v3)))
                    and v7.visible(position, WorldPosition, v, v2, v8) then
                    v4 = v4 + position * i3.weight
                    v5 = v5 + i3.weight
                    v6 = v6 + i3.weight
                end
            end
        end
    end

    if v5 > 0 then
        return v6, v4 / v5
    end

    return 0, nil
end

function u6.collectTargets(a1, a2, a3, a4, a5) -- Line: 76; upvalues: u6 (val), TrajectoryShared (val)
    local Fuselage, Hull, PrimaryPart, PrimaryPart_2, Turret, v1, v2, v3, v4
    local v5, v6, v7, v8, v9 = a1, a2, a3, a4, a5

    for i, v in ipairs(a1.vehicleCache) do
        if v and v.Parent and v ~= v5.ownChassis then
            v1 = {}
            Hull = v:FindFirstChild("Hull")

            if Hull then
                v2 = Hull:FindFirstChild("Bounding Box", true)

                if v2 then
                    table.insert(v1, v2)
                end
            end

            Turret = v:FindFirstChild("Turret")

            if Turret then
                for i2, i3 in ipairs(Turret:GetDescendants()) do
                    if i3.Name == "Turret" and i3:IsA("Model") and i3:FindFirstChild("Bounding Box") then
                        table.insert(v1, (i3:FindFirstChild("Bounding Box")))
                        break
                    end
                end
            end

            Fuselage = v:FindFirstChild("Fuselage")

            if Fuselage and Fuselage:IsA("Folder") then
                for i4, j in ipairs(Fuselage:GetDescendants()) do
                    if j.Name == "Bounding Box" and j:IsA("BasePart") then
                        table.insert(v1, j)
                    end
                end
            end

            PrimaryPart_2 = v.PrimaryPart

            if PrimaryPart_2
                and PrimaryPart_2:IsA("BasePart")
                and PrimaryPart_2.Parent
                and #v1 > 0 then
                v2, v3 = u6.calcLockStrength(v5, v1, v6, v7, v8)
                v4 = v2
                    * TrajectoryShared.calculateTVLockQualityIntegrated(v5.shell, v, v6, v5.head.WorldCFrame.LookVector)

                if v5.CONFIG.LOCK_THRESHOLD <= v4 and v3 then
                    table.insert(
                        v9,
                        {
                            type = "vehicle",
                            target = PrimaryPart_2,
                            strength = v4,
                            position = v3,
                            distance = (v3 - v6).Magnitude,
                        }
                    )
                end
            end
        end
    end

    for i5, k in ipairs(v5.droneCache) do
        if k and k.Parent and k ~= v5.ownChassis then
            v1 = {}

            for i6, n in ipairs(k:GetDescendants()) do
                if n:IsA("BasePart") and n.Name == "Hitbox" then
                    table.insert(v1, n)
                end
            end

            PrimaryPart = k.PrimaryPart or v1[1]

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent and #v1 > 0 then
                v2, v3 = u6.calcLockStrength(v5, v1, v6, v7, v8)
                v4 = v2
                    * TrajectoryShared.calculateTVLockQualityIntegrated(v5.shell, k, v6, v5.head.WorldCFrame.LookVector)

                if v5.CONFIG.LOCK_THRESHOLD <= v4 and v3 then
                    table.insert(
                        v9,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v4,
                            position = v3,
                            distance = (v3 - v6).Magnitude,
                        }
                    )
                end
            end
        end
    end
end

function u6.acquisitionGate(a1) -- Line: 150
    return true
end

function u6.runtimeGate(a1) -- Line: 151
    return true
end

function u6.usesLOS() -- Line: 152
    return true
end

return u6