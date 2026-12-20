-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker.Kinds.ARH
-- Decompile time: 15.46 ms

local RCSRadarModule = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RCSRadarModule)
local v1 = {name = "ARH", skipLOS = true, honoursFlares = false, smokeBlocks = false}
local u13 = {}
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
u13[1] = v2
u13[2] = v3
u13[3] = v4
u13[4] = v5
u13[5] = v6
u13[6] = v7
u13[7] = v8
u13[8] = v9
u13[9] = v10
u13[10] = v11
u13[11] = v12
u13[12] = v13
u13[13] = v14
u13[14] = v15
u13[15] = v16

local function getPoints(a1) -- Line: 31; upvalues: u13 (val)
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
        local v3 = table.create(#u13)

        for i, v in ipairs(u13) do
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

local function calculateRCSStrength(a1, a2) -- Line: 48; upvalues: RCSRadarModule (val)
    return RCSRadarModule.rcs(a1.CFrame, a2, (RCSRadarModule.getParamsFromPart(a1)))
end

local function calculateARHLockStrength(a1, a2, a3, a4) -- Line: 53
    local v1 = math.max(a2, a4) ^ 1.5
    local v2 = a1 ^ 1.5

    return a3 * 630 * v2 / v1
end

local function calcLock(a1, a2, a3, a4, a5, a6, a7) -- Line: 60; upvalues: RCSRadarModule (val), getPoints (val)
    local Magnitude, position, v1, v2, v3, v4

    if not a1[1] then
        a1 = {a1}
    end

    local v5 = Vector3.new(0, 0, 0)
    local v6 = 0
    local v7 = 0
    local v8 = 0
    local v9 = 0
    local v10, v11, v12, v13, v14, v15 = a6, a5, a2, a3, a4, a7

    for i, v in ipairs(a1) do
        if v and v.Parent then
            v2 = RCSRadarModule.getParamsFromPart(v)
            v1 = RCSRadarModule.rcs(v.CFrame, v12, v2)
            v3 = 0

            for i2, i3 in ipairs((getPoints(v))) do
                position = i3.position

                if v15(position, v12, v13, v14) then
                    v4 = i3.weight * v1
                    v5 = v5 + position * v4
                    v6 = v6 + v4
                    v3 = v3 + 1
                end
            end

            if v3 > 0 then
                Magnitude = (v.Position - v12).Magnitude
                v7 = v7 + v1
                v8 = v8 + Magnitude
                v9 = v9 + 1
            end
        end
    end

    if v9 > 0 and v6 > 0 then
        v8 = v8 / v9
        local v16 = v5 / v6
        v2 = math.max(v8, v10.MIN_DISTANCE) ^ 1.5
        v1 = v7 ^ 1.5

        return v11 * 630 * v1 / v2, v16
    end

    return 0, nil
end

function v1.collectTargets(a1, a2, a3, a4, a5, a6) -- Line: 102; upvalues: calcLock (val)
    local PrimaryPart, PrimaryPart_2, v1, v2, v3
    local v4 = getmetatable(a1)
    local CONFIG = v4.CONFIG
    local inFOV = v4.inFOV

    for k, v in pairs(workspace.Vehicles:GetChildren()) do
        if v ~= a1.chassis then
            v1 = v4.getArmourParts(v)
            PrimaryPart_2 = v.PrimaryPart

            if PrimaryPart_2 and PrimaryPart_2:IsA("BasePart") and PrimaryPart_2.Parent then
                v2, v3 = calcLock(v1, a2, a3, a4, a5, CONFIG, inFOV)

                if CONFIG.LOCK_THRESHOLD <= v2 and v3 then
                    table.insert(
                        a6,
                        {
                            type = "vehicle",
                            target = PrimaryPart_2,
                            strength = v2,
                            position = v3,
                            distance = (v3 - a2).Magnitude,
                        }
                    )
                end
            end
        end
    end

    local v5, v6, v7, v8, v9, v10 = a1, a2, a3, a4, a5, a6

    for k2, i in pairs(workspace.Drones:GetChildren()) do
        if i ~= v5.chassis then
            v1 = v4.getHitboxes(i)
            PrimaryPart = i.PrimaryPart or v1[1]

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent then
                v2, v3 = calcLock(v1, v6, v7, v8, v9, CONFIG, inFOV)

                if CONFIG.LOCK_THRESHOLD <= v2 and v3 then
                    table.insert(
                        v10,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v2,
                            position = v3,
                            distance = (v3 - v6).Magnitude,
                        }
                    )
                end
            end
        end
    end
end

return v1