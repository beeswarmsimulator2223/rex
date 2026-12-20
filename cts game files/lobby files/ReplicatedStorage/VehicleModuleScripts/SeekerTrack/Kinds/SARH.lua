-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SeekerTrack.Kinds.SARH
-- Decompile time: 10.01 ms

local RCSRadarModule = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RCSRadarModule)
local u8 = {name = "SARH", needsRadar = true}
local u11 = {}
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
u11[1] = v1
u11[2] = v2
u11[3] = v3
u11[4] = v4
u11[5] = v5
u11[6] = v6
u11[7] = v7
u11[8] = v8
u11[9] = v9
u11[10] = v10
u11[11] = v11
u11[12] = v12
u11[13] = v13
u11[14] = v14
u11[15] = v15

local function getPoints(a1) -- Line: 27; upvalues: u11 (val)
    if a1 and a1.Parent then
        local v1
        local success, err = pcall(function() -- Line: 29; upvalues: a1 (val)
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

local function calculateRCSStrength(a1, a2) -- Line: 44; upvalues: RCSRadarModule (val)
    return RCSRadarModule.rcs(a1.CFrame, a2, (RCSRadarModule.getParamsFromPart(a1)))
end

local function calculateSARHLockStrength(a1, a2, a3, a4) -- Line: 49
    local v1 = math.max(a2, a4) ^ 1.5
    local v2 = a1 ^ 1.5

    return a3 * 630 * v2 / v1
end

function u8.calcLockStrength(a1, a2, a3, a4, a5) -- Line: 56; upvalues: RCSRadarModule (val), getPoints (val)
    local Magnitude, position, v1, v2, v3, v4

    if not a2[1] then
        a2 = {a2}
    end

    local CONFIG = a1.CONFIG
    local WorldPosition = a1.head.WorldPosition
    local LookVector = a1.head.WorldCFrame.LookVector
    local v5 = Vector3.new(0, 0, 0)
    local v6 = 0
    local v7 = 0
    local v8 = 0
    local v9 = 0
    local v10, v11 = a5, a1

    for i, v in ipairs(a2) do
        if v and v.Parent then
            v2 = RCSRadarModule.getParamsFromPart(v)
            v1 = RCSRadarModule.rcs(v.CFrame, WorldPosition, v2)
            v3 = 0

            for i2, i3 in ipairs((getPoints(v))) do
                position = i3.position
                v4 = position - WorldPosition

                if v11.inFOV(position, WorldPosition, LookVector, (v4:Dot(v4))) then
                    v4 = i3.weight * v1
                    v5 = v5 + position * v4
                    v6 = v6 + v4
                    v3 = v3 + 1
                end
            end

            if v3 > 0 then
                Magnitude = (v.Position - WorldPosition).Magnitude
                v7 = v7 + v1
                v8 = v8 + Magnitude
                v9 = v9 + 1
            end
        end
    end

    if v9 > 0 and v6 > 0 then
        v8 = v8 / v9
        local v12 = v5 / v6
        local v13 = math.max(v8, CONFIG.MIN_DISTANCE) ^ 1.5
        local v14 = v7 ^ 1.5

        return v10 * 630 * v14 / v13, v12
    end

    return 0, nil
end

function u8.collectTargets(a1, a2, a3, a4, a5) -- Line: 103; upvalues: u8 (val)
    if shared.isTracking and shared.trackedTarget and shared.trackedTarget.Parent then
        local trackedTarget = shared.trackedTarget
        local v1, v2 = u8.calcLockStrength(
            a1,
            {trackedTarget},
            a2,
            a3,
            a4
        )

        if a1.CONFIG.LOCK_THRESHOLD <= v1 and v2 then
            table.insert(
                a5,
                {
                    type = "sarh",
                    target = trackedTarget,
                    strength = v1,
                    position = v2,
                    distance = (v2 - a2).Magnitude,
                }
            )
        end
    end
end

function u8.acquisitionGate(a1) -- Line: 120
    if shared.isTracking and shared.trackedTarget then
        return true
    end

    return false
end

function u8.runtimeGate(a1) -- Line: 124
    if shared.isTracking and shared.trackedTarget then
        return true
    end

    return false
end

function u8.usesLOS() -- Line: 128
    return false
end

return u8