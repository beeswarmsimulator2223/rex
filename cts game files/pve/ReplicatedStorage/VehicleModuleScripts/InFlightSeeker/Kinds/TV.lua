-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker.Kinds.TV
-- Decompile time: 15.90 ms

local TrajectoryShared = require(game.ReplicatedStorage.VehicleModuleScripts.TrajectoryShared)
local v1 = {name = "TV", skipLOS = false, honoursFlares = false, smokeBlocks = true}
local u11 = {}
local v2 = {offset = Vector3.new(0, 0, 0), weight = 5}
local v3 = {offset = Vector3.new(1, 0, 0), weight = 0.5}
local v4 = {offset = Vector3.new(-1, 0, 0), weight = 0.5}
local v5 = {offset = Vector3.new(0, 1, 0), weight = 0.5}
local v6 = {offset = Vector3.new(0, -1, 0), weight = 0.5}
local v7 = {offset = Vector3.new(0, 0, 1), weight = 0.5}
local v8 = {offset = Vector3.new(0, 0, -1), weight = 0.5}
local v9 = {offset = Vector3.new(1, 1, 1), weight = 0.25}
local v10 = {offset = Vector3.new(1, 1, -1), weight = 0.25}
local v11 = {offset = Vector3.new(-1, 1, 1), weight = 0.25}
local v12 = {offset = Vector3.new(-1, 1, -1), weight = 0.25}
local v13 = {offset = Vector3.new(1, -1, 1), weight = 0.25}
local v14 = {offset = Vector3.new(1, -1, -1), weight = 0.25}
local v15 = {offset = Vector3.new(-1, -1, 1), weight = 0.25}
local v16 = {offset = Vector3.new(-1, -1, -1), weight = 0.25}
u11[1] = v2
u11[2] = v3
u11[3] = v4
u11[4] = v5
u11[5] = v6
u11[6] = v7
u11[7] = v8
u11[8] = v9
u11[9] = v10
u11[10] = v11
u11[11] = v12
u11[12] = v13
u11[13] = v14
u11[14] = v15
u11[15] = v16

local function getPoints(a1) -- Line: 31; upvalues: u11 (val)
    if a1 and a1.Parent then
        local v1
        local success, err = pcall(function() -- Line: 33; upvalues: a1 (val)
            return a1.Size
        end)

        if not success then
            return {}
        end

        local CFrame = a1.CFrame
        local v2 = err * 0.5
        local v3 = table.create(#u11)

        for i, v in ipairs(u11) do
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

local function calcLock(a1, a2, a3, a4, a5, a6, a7) -- Line: 48; upvalues: getPoints (val)
    local position, v1, v2, v3, v4, v5

    if not a2[1] then
        a2 = {a2}
    end

    local v6 = Vector3.new(0, 0, 0)
    local v7 = 0
    local v8 = 0
    local v9, v10, v11, v12, v13 = a1, a3, a4, a5, a7

    for i, v in ipairs(a2) do
        if v and v.Parent then
            v1 = getPoints(v)
            v3 = v9:prepareLOSParams((v:FindFirstAncestorWhichIsA("Model")))
            v2 = 5
            v4 = false

            for i2, i3 in ipairs(v1) do
                position = i3.position

                if v13(position, v10, v11, v12) then
                    if not (v2 > 0) then
                        v5 = v4
                    else
                        v2 = v2 - 1
                        v4 = (v9:visibleWithParams(position, v10, v3))
                    end

                    if v5 then
                        v6 = v6 + position * i3.weight
                        v7 = v7 + i3.weight
                        v8 = v8 + i3.weight
                    end
                end
            end
        end
    end

    if v7 > 0 then
        return v8, v6 / v7
    end

    return 0, nil
end

function v1.collectTargets(a1, a2, a3, a4, a5, a6) -- Line: 90; upvalues: calcLock (val), TrajectoryShared (val)
    local PrimaryPart, PrimaryPart_2, v1, v2, v3, v4
    local v5 = getmetatable(a1)
    local CONFIG = v5.CONFIG
    local inFOV = v5.inFOV

    for k, v in pairs(workspace.Vehicles:GetChildren()) do
        if v ~= a1.chassis then
            v1 = v5.getArmourParts(v)
            PrimaryPart_2 = v.PrimaryPart

            if PrimaryPart_2
                and PrimaryPart_2:IsA("BasePart")
                and PrimaryPart_2.Parent
                and #v1 > 0 then
                v2, v3 = calcLock(a1, v1, a2, a3, a4, CONFIG, inFOV)
                v4 = v2
                    * TrajectoryShared.calculateTVLockQualityIntegrated(a1.shell, v, a2, a3)

                if CONFIG.LOCK_THRESHOLD <= v4 and v3 then
                    table.insert(
                        a6,
                        {
                            type = "vehicle",
                            target = PrimaryPart_2,
                            strength = v4,
                            position = v3,
                            distance = (v3 - a2).Magnitude,
                        }
                    )
                end
            end
        end
    end

    local v6, v7, v8, v9, v10 = a1, a2, a3, a4, a6

    for k2, i in pairs(workspace.Drones:GetChildren()) do
        if i ~= v6.chassis then
            v1 = v5.getHitboxes(i)
            PrimaryPart = i.PrimaryPart or v1[1]

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent and #v1 > 0 then
                v2, v3 = calcLock(v6, v1, v7, v8, v9, CONFIG, inFOV)
                v4 = v2
                    * TrajectoryShared.calculateTVLockQualityIntegrated(v6.shell, i, v7, v8)

                if CONFIG.LOCK_THRESHOLD <= v4 and v3 then
                    table.insert(
                        v10,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v4,
                            position = v3,
                            distance = (v3 - v7).Magnitude,
                        }
                    )
                end
            end
        end
    end
end

return v1