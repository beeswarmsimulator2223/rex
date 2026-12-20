-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.InFlightSeeker.Kinds.IR
-- Decompile time: 13.93 ms

local CollectionService = game:GetService("CollectionService")
local v1 = {name = "IR", skipLOS = false, honoursFlares = true, smokeBlocks = true}
local u10 = {}
local v2 = {offset = Vector3.new(0, 0, 0), tempMult = 5}
local v3 = {offset = Vector3.new(1, 0, 0), tempMult = 0.5}
local v4 = {offset = Vector3.new(-1, 0, 0), tempMult = 0.5}
local v5 = {offset = Vector3.new(0, 1, 0), tempMult = 0.5}
local v6 = {offset = Vector3.new(0, -1, 0), tempMult = 0.5}
local v7 = {offset = Vector3.new(0, 0, 1), tempMult = 0.5}
local v8 = {offset = Vector3.new(0, 0, -1), tempMult = 0.5}
local v9 = {offset = Vector3.new(1, 1, 1), tempMult = 0.25}
local v10 = {offset = Vector3.new(1, 1, -1), tempMult = 0.25}
local v11 = {offset = Vector3.new(-1, 1, 1), tempMult = 0.25}
local v12 = {offset = Vector3.new(-1, 1, -1), tempMult = 0.25}
local v13 = {offset = Vector3.new(1, -1, 1), tempMult = 0.25}
local v14 = {offset = Vector3.new(1, -1, -1), tempMult = 0.25}
local v15 = {offset = Vector3.new(-1, -1, 1), tempMult = 0.25}
local v16 = {offset = Vector3.new(-1, -1, -1), tempMult = 0.25}
u10[1] = v2
u10[2] = v3
u10[3] = v4
u10[4] = v5
u10[5] = v6
u10[6] = v7
u10[7] = v8
u10[8] = v9
u10[9] = v10
u10[10] = v11
u10[11] = v12
u10[12] = v13
u10[13] = v14
u10[14] = v15
u10[15] = v16

local function getPoints(a1) -- Line: 32; upvalues: u10 (val)
    if a1 and a1.Parent then
        local v1
        local success, err = pcall(function() -- Line: 34; upvalues: a1 (val)
            return a1.Size
        end)

        if not success then
            return {}
        end

        local CFrame = a1.CFrame
        local v2 = err * 0.5
        local v3 = table.create(#u10)

        for i, v in ipairs(u10) do
            v1 = {
                position = CFrame:PointToWorldSpace(v.offset * v2),
                tempMult = v.tempMult,
            }
            v3[i] = v1
        end

        return v3
    end

    return {}
end

local function calculateLockStrength(a1, a2, a3, a4, a5) -- Line: 49
    local v1 = a1 / a4
    local v2 = math.max(a2, a5)

    return a3 * 21241 * v1 / (v2 * v2)
end

local function calcLock(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 55; upvalues: getPoints (val)
    local BASE_TEMP, MIN_DISTANCE, Magnitude, position, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

    if not a2[1] then
        a2 = {a2}
    end

    local v12 = Vector3.new(0, 0, 0)
    local v13 = 0
    local v14 = {}
    local v15, v16, v17, v18, v19, v20, v21 = a7, a1, a3, a4, a5, a6, a8

    for i, v in ipairs(a2) do
        if v and v.Parent then
            v1 = getPoints(v)
            v2 = v:FindFirstAncestorWhichIsA("Model")
            v3 = v:GetAttribute("Temp") or 90
            v4 = v3 - v15.AMBIENT_TEMP

            if not (v4 < v15.MIN_DETECT_DIFF) then
                v4 = v16:prepareLOSParams(v2)
                v2 = 5
                v5 = false
                v6 = 0

                for i2, i3 in ipairs(v1) do
                    position = i3.position
                    v7 = v3 * i3.tempMult

                    if v21(position, v17, v18, v19) then
                        if not (v2 > 0) then
                            v8 = v5
                        else
                            v2 = v2 - 1
                            v5 = (v16:visibleWithParams(position, v17, v4))
                        end

                        if v8 then
                            Magnitude = (position - v17).Magnitude
                            BASE_TEMP = v15.BASE_TEMP
                            MIN_DISTANCE = v15.MIN_DISTANCE
                            v10 = v7 / BASE_TEMP
                            v11 = math.max(Magnitude, MIN_DISTANCE)
                            v9 = v20 * 21241 * v10 / (v11 * v11)
                            v12 = v12 + position * v9
                            v13 = v13 + v9
                            v6 = v6 + v9
                        end
                    end
                end

                if v6 > 0 then
                    table.insert(v14, v6)
                end
            end
        end
    end

    if v13 > 0 and #v14 > 0 then
        local v22 = v12 / v13
        local v23 = 0

        for i4, j in ipairs(v14) do
            v23 = v23 + j
        end

        v23 = v23 / #v14

        return v23, v22
    end

    return 0, nil
end

function v1.collectTargets(a1, a2, a3, a4, a5, a6) -- Line: 118; upvalues: CollectionService (val), calcLock (val)
    local Attribute, BASE_TEMP, MIN_DISTANCE, Magnitude, Parent, Position, PrimaryPart, PrimaryPart_2, VehiclesSim,
        _workspace, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = getmetatable(a1)
    local CONFIG = v13.CONFIG
    local inFOV = v13.inFOV

    for k, v in pairs(CollectionService:GetTagged("heatsource")) do
        v3 = v

        if v3 then
            v3 = v:IsA("BasePart")

            if v3 then
                _workspace = workspace
                v3 = v:IsDescendantOf(_workspace)

                if v3 then
                    VehiclesSim = workspace.VehiclesSim
                    v3 = not v:IsDescendantOf(VehiclesSim)
                end
            end
        end

        if v3 then
            Parent = v

            while Parent do
                if not Parent.Parent or Parent.Parent == workspace.Vehicles then
                    break
                end

                Parent = Parent.Parent
            end

            if Parent and Parent.Parent == workspace.Vehicles and Parent:GetAttribute("Dead") then
                v3 = false
            end
        end

        if v3 and v ~= v1.chassis then
            Position = v.Position

            if inFOV(Position, v2, v7, v10) then
                v4 = v:FindFirstAncestorWhichIsA("Model")

                if v1:visible(Position, v2, v, v4) then
                    Magnitude = (Position - v2).Magnitude
                    Attribute = v:GetAttribute("Temp")
                    BASE_TEMP = CONFIG.BASE_TEMP
                    MIN_DISTANCE = CONFIG.MIN_DISTANCE
                    v8 = (Attribute or 900) / BASE_TEMP
                    v9 = math.max(Magnitude, MIN_DISTANCE)
                    v6 = v11 * 21241 * v8 / (v9 * v9)

                    if CONFIG.LOCK_THRESHOLD <= v6 then
                        table.insert(
                            v12,
                            {
                                type = "heat_source",
                                target = v,
                                strength = v6,
                                position = Position,
                                distance = Magnitude,
                            }
                        )
                    end
                end
            end
        end
    end

    for k2, i in pairs(workspace.Vehicles:GetChildren()) do
        if i ~= v1.chassis then
            v3 = v13.getArmourParts(i)
            PrimaryPart_2 = i.PrimaryPart

            if PrimaryPart_2 and PrimaryPart_2:IsA("BasePart") and PrimaryPart_2.Parent then
                v4, v5 = calcLock(v1, v3, v2, v7, v10, v11, CONFIG, inFOV)

                if CONFIG.LOCK_THRESHOLD <= v4 and v5 then
                    table.insert(
                        v12,
                        {
                            type = "vehicle",
                            target = PrimaryPart_2,
                            strength = v4,
                            position = v5,
                            distance = (v5 - v2).Magnitude,
                        }
                    )
                end
            end
        end
    end

    for k3, j in pairs(workspace.Drones:GetChildren()) do
        if j ~= v1.chassis then
            v3 = v13.getHitboxes(j)
            PrimaryPart = j.PrimaryPart or v3[1]

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent then
                v4, v5 = calcLock(v1, v3, v2, v7, v10, v11, CONFIG, inFOV)

                if CONFIG.LOCK_THRESHOLD <= v4 and v5 then
                    table.insert(
                        v12,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v4,
                            position = v5,
                            distance = (v5 - v2).Magnitude,
                        }
                    )
                end
            end
        end
    end
end

return v1