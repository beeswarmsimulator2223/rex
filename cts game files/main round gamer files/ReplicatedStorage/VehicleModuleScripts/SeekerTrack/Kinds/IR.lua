-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.SeekerTrack.Kinds.IR
-- Decompile time: 91.35 ms

local CollectionService = game:GetService("CollectionService")
local u5 = {name = "IR", needsRadar = false}
local u8 = {}
local v1 = {offset = Vector3.new(0, 0, 0), tempMult = 5}
local v2 = {offset = Vector3.new(1, 0, 0), tempMult = 0.5}
local v3 = {offset = Vector3.new(-1, 0, 0), tempMult = 0.5}
local v4 = {offset = Vector3.new(0, 1, 0), tempMult = 0.5}
local v5 = {offset = Vector3.new(0, -1, 0), tempMult = 0.5}
local v6 = {offset = Vector3.new(0, 0, 1), tempMult = 0.5}
local v7 = {offset = Vector3.new(0, 0, -1), tempMult = 0.5}
local v8 = {offset = Vector3.new(1, 1, 1), tempMult = 0.25}
local v9 = {offset = Vector3.new(1, 1, -1), tempMult = 0.25}
local v10 = {offset = Vector3.new(-1, 1, 1), tempMult = 0.25}
local v11 = {offset = Vector3.new(-1, 1, -1), tempMult = 0.25}
local v12 = {offset = Vector3.new(1, -1, 1), tempMult = 0.25}
local v13 = {offset = Vector3.new(1, -1, -1), tempMult = 0.25}
local v14 = {offset = Vector3.new(-1, -1, 1), tempMult = 0.25}
local v15 = {offset = Vector3.new(-1, -1, -1), tempMult = 0.25}
u8[1] = v1
u8[2] = v2
u8[3] = v3
u8[4] = v4
u8[5] = v5
u8[6] = v6
u8[7] = v7
u8[8] = v8
u8[9] = v9
u8[10] = v10
u8[11] = v11
u8[12] = v12
u8[13] = v13
u8[14] = v14
u8[15] = v15

local function getPoints(a1) -- Line: 27; upvalues: u8 (val)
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
        local v3 = table.create(#u8)

        for i, v in ipairs(u8) do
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

local function calculateLockStrength(a1, a2, a3, a4, a5) -- Line: 46
    local v1 = a1 / a4
    local v2 = math.max(a2, a5)

    return a3 * 21241 * v1 / (v2 * v2)
end

function u5.calcLockStrength(a1, a2, a3, a4, a5) -- Line: 52; upvalues: getPoints (val)
    local BASE_TEMP, MIN_DISTANCE, position, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

    if not a2[1] then
        a2 = {a2}
    end

    local CONFIG = a1.CONFIG
    local WorldPosition = a1.head.WorldPosition
    local v11 = Vector3.new(0, 0, 0)
    local v12 = 0
    local v13 = {}
    local v14, v15, v16 = a1, a4, a5

    for i, v in ipairs(a2) do
        if v and v.Parent then
            v1 = getPoints(v)
            v2 = v:FindFirstAncestorWhichIsA("Model")
            v3 = v:GetAttribute("Temp") or 90
            v4 = v3 - CONFIG.AMBIENT_TEMP

            if not (v4 < CONFIG.MIN_DETECT_DIFF) then
                v4 = 0

                for i2, i3 in ipairs(v1) do
                    position = i3.position
                    v5 = v3 * i3.tempMult
                    v6 = position - WorldPosition
                    v7 = v6:Dot(v6)

                    if v14.inFOV(position, WorldPosition, v14.head.WorldCFrame.LookVector, v7)
                        and v14.visible(position, WorldPosition, v, v2, v15) then
                        v8 = math.sqrt(v7)
                        BASE_TEMP = CONFIG.BASE_TEMP
                        MIN_DISTANCE = CONFIG.MIN_DISTANCE
                        v9 = v5 / BASE_TEMP
                        v10 = math.max(v8, MIN_DISTANCE)
                        v8 = v16 * 21241 * v9 / (v10 * v10)
                        v11 = v11 + position * v8
                        v12 = v12 + v8
                        v4 = v4 + v8
                    end
                end

                if v4 > 0 then
                    table.insert(v13, v4)
                end
            end
        end
    end

    if v12 > 0 and #v13 > 0 then
        local v17 = v11 / v12
        local v18 = 0

        for i4, j in ipairs(v13) do
            v18 = v18 + j
        end

        return v18 / #v13, v17
    end

    return 0, nil
end

function u5.calcHeatSourceStrength(a1, a2, a3, a4) -- Line: 108
    local CONFIG = a4.CONFIG
    local Magnitude = (a1.Position - a2).Magnitude
    local Attribute = a1:GetAttribute("Temp")
    local BASE_TEMP = CONFIG.BASE_TEMP
    local MIN_DISTANCE = CONFIG.MIN_DISTANCE
    local v1 = (Attribute or 900) / BASE_TEMP
    local v2 = math.max(Magnitude, MIN_DISTANCE)

    return a3 * 21241 * v1 / (v2 * v2)
end

function u5.collectTargets(a1, a2, a3, a4, a5) -- Line: 116; upvalues: u5 (val), CollectionService (val)
    local Fuselage, Hull, Parent, Position, PrimaryPart, PrimaryPart_2, Turret, VehiclesSim, _workspace, v1, v2, v3,
        v4
    local v5, v6, v7, v8, v9 = a1, a2, a3, a4, a5

    for i, v in ipairs(a1.vehicleCache) do
        if v and v.Parent and v ~= v5.ownChassis then
            v1 = {}
            Hull = v:FindFirstChild("Hull")

            if Hull then
                v3 = Hull:FindFirstChild("Bounding Box", true)

                if v3 then
                    table.insert(v1, v3)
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

            if PrimaryPart_2 and PrimaryPart_2:IsA("BasePart") and PrimaryPart_2.Parent then
                v3, v4 = u5.calcLockStrength(v5, v1, v6, v7, v8)

                if v5.CONFIG.LOCK_THRESHOLD <= v3 and v4 then
                    table.insert(
                        v9,
                        {
                            type = "vehicle",
                            target = PrimaryPart_2,
                            strength = v3,
                            position = v4,
                            distance = (v4 - v6).Magnitude,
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

            if PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.Parent then
                v3, v4 = u5.calcLockStrength(v5, v1, v6, v7, v8)

                if v5.CONFIG.LOCK_THRESHOLD <= v3 and v4 then
                    table.insert(
                        v9,
                        {
                            type = "drone",
                            target = PrimaryPart,
                            strength = v3,
                            position = v4,
                            distance = (v4 - v6).Magnitude,
                        }
                    )
                end
            end
        end
    end

    for i7, m in ipairs(CollectionService:GetTagged("heatsource")) do
        if m
            and m.Parent
            and m:IsA("BasePart")
            and (m:FindFirstAncestorWhichIsA("Model")) ~= v5.ownChassis then
            _workspace = workspace

            if m:IsDescendantOf(_workspace) then
                VehiclesSim = workspace.VehiclesSim

                if not m:IsDescendantOf(VehiclesSim) then
                    Parent = m

                    while Parent do
                        if not Parent.Parent or Parent.Parent == workspace.Vehicles then
                            break
                        end

                        Parent = Parent.Parent
                    end

                    if not Parent
                        or Parent.Parent ~= workspace.Vehicles
                        or not Parent:GetAttribute("Dead") then
                        Position = m.Position
                        v2 = Position - v6
                        v3 = v2:Dot(v2)

                        if v5.inFOV(Position, v6, v5.head.WorldCFrame.LookVector, v3)
                            and v5.visible(Position, v6, m, nil, v7) then
                            v2 = u5.calcHeatSourceStrength(m, v6, v8, v5)

                            if v5.CONFIG.LOCK_THRESHOLD <= v2 then
                                table.insert(
                                    v9,
                                    {
                                        type = "heat_source",
                                        target = m,
                                        strength = v2,
                                        position = Position,
                                        distance = math.sqrt(v3),
                                    }
                                )
                            end
                        end
                    end
                end
            end
        end
    end
end

function u5.acquisitionGate(a1) -- Line: 219
    return true
end

function u5.runtimeGate(a1) -- Line: 221
    return true
end

function u5.usesLOS() -- Line: 223
    return true
end

return u5