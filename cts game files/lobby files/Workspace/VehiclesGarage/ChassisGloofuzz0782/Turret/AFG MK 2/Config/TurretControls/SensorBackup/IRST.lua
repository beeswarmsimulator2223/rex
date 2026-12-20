-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.SensorBackup.IRST
-- Decompile time: 18.31 ms

local v1 = {}
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local sqrt = math.sqrt
local atan2 = math.atan2
local deg = math.deg
local abs = math.abs
local _shared = shared
local IRSTContacts = shared.IRSTContacts or {}
_shared.IRSTContacts = IRSTContacts
local u21 = {}
u21[1] = (Vector3.new(0, 0, 0))
u21[2] = (Vector3.new(1, 1, 1))
u21[3] = (Vector3.new(1, 1, -1))
u21[4] = (Vector3.new(1, -1, 1))
u21[5] = (Vector3.new(1, -1, -1))
u21[6] = (Vector3.new(-1, 1, 1))
u21[7] = (Vector3.new(-1, 1, -1))
u21[8] = (Vector3.new(-1, -1, 1))
u21[9] = (Vector3.new(-1, -1, -1))
local u32 = RaycastParams.new()
local u35 = table.create(2)
local u37 = RaycastParams.new()

local function inSector(a1, a2) -- Line: 33; upvalues: atan2 (val), deg (val), abs (val)
    local Attribute = a1:GetAttribute("HzSect")
    local Attribute_2 = a1:GetAttribute("VtSect")

    if Attribute and Attribute_2 then
        local v1 = a1.CFrame:VectorToObjectSpace(a2 - a1.Position)

        if 0 <= v1.Z then
            return false
        end

        local v2 = false

        if abs((deg((atan2(v1.X, -v1.Z))))) <= Attribute then
            v2 = abs((deg((atan2(v1.Y, -v1.Z))))) <= Attribute_2
        end

        return v2
    end

    return false
end

local function smokeBlocks(a1, a2) -- Line: 43; upvalues: CollectionService (val), u37 (val)
    local Tagged = CollectionService:GetTagged("SmokeObj")

    if #Tagged == 0 then
        return false
    end

    u37.IncludeInstances = Tagged

    return workspace:Raycast(a1, a2 - a1, u37) ~= nil
end

local function visible(a1, a2, a3, a4, a5) -- Line: 50; upvalues: u35 (val), u32 (val)
    u35[1] = a4
    u35[2] = a5
    u32.ExcludeInstances = u35
    local v1 = workspace:Raycast(a1, a2 - a1, u32)

    if not v1 then
        return true
    end

    local Instance = v1.Instance
    local v2 = true

    if Instance ~= a3 then
        v2 = a5 and Instance:IsDescendantOf(a5)
    end

    return v2
end

local function addSources(a1, a2, a3) -- Line: 60
    local v1, v2 = a3, a1

    for i, j in a2:GetChildren() do
        if j ~= v1 and j:IsA("Model") and not j:GetAttribute("Dead") then
            for k, n in j:GetDescendants() do
                if n:IsA("BasePart") and n:GetAttribute("Temp") then
                    v2[#v2 + 1] = {part = n, vehicle = j}
                end
            end
        end
    end
end

local function gatherHeatSources(a1) -- Line: 71; upvalues: addSources (val), CollectionService (val)
    local v1 = {}
    addSources(v1, workspace.Vehicles, a1)
    addSources(v1, workspace.Drones, a1)

    for i, j in CollectionService:GetTagged("heatsource") do
        if j:IsA("BasePart") and not j:IsDescendantOf(a1) then
            v1[#v1 + 1] = {part = j, vehicle = j:FindFirstAncestorWhichIsA("Model")}
        end
    end

    return v1
end

local function strengthSort(a1, a2) -- Line: 83
    return a2.strength < a1.strength
end

function v1.init(a1, a2)
    -- Line: 85
    -- upvalues: RunService (val), gatherHeatSources (val), inSector (val), CollectionService (val), u37 (val)
    -- upvalues: u21 (val), u35 (val), u32 (val), sqrt (val), strengthSort (val)
    local u2 = 0
    local u3 = 0
    local u4 = {}
    local u5 = {}
    shared.IRSTContacts[a2] = u5
    local IRST_Track = script:FindFirstChild("IRST_Track")
    local u13 = {}

    local function getTrack(a1) -- Line: 94; upvalues: u13 (val), IRST_Track (val)
        local v1 = u13[a1]

        if not v1 and IRST_Track then
            local v2 = IRST_Track:Clone()
            v2.Name = "IRST_Track_" .. a1
            local v3 = nil

            for i, j in v2:GetDescendants() do
                if j:IsA("BillboardGui") then
                    v3 = j
                    break
                end
            end

            v1 = {att = v2, bb = v3}
            u13[a1] = v1

            return v1
        end

        return v1
    end

    local function hideFrom(a1) -- Line: 108; upvalues: u13 (val)
        local v1
        local v2 = #u13

        for i = a1, v2 do
            v1 = u13[i]

            if v1.bb then
                v1.bb.Enabled = false
            end

            v1.att.Parent = nil
        end
    end

    local function clearAll() -- Line: 116; upvalues: u5 (val), u13 (val)
        local v1
        table.clear(u5)

        local v2 = #u13

        for i = 1, v2 do
            v1 = u13[i]

            if v1.bb then
                v1.bb.Enabled = false
            end

            v1.att.Parent = nil
        end
    end

    local v1 = RunService.Heartbeat:Connect(function()
        -- Line: 121
        -- upvalues: a1 (val), a2 (val), u5 (val), u13 (val), u2 (ref), u3 (ref), u4 (ref), gatherHeatSources (upval)
        -- upvalues: inSector (upval), CollectionService (upval), u37 (upval), u21 (upval), u35 (upval), u32 (upval)
        -- upvalues: sqrt (upval), strengthSort (upval), getTrack (val)
        local v1, v2

        if a1 and not a1:GetAttribute("Dead") and a2 and a2.Parent then
            v1 = a2:GetAttribute("Health") or 0

            if not (v1 <= 0) then
                local CFrame, Instance, Position_2, part, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15,
                    v16, vehicle
                v1 = tick()

                if v1 - u2 < 0.05 then
                    return
                end

                u2 = v1

                if 0.5 <= v1 - u3 then
                    u3 = v1
                    u4 = gatherHeatSources(a1)
                end

                local Position = a2.Position
                local v17 = a2:GetAttribute("Sensitivity") or 1
                local v18 = a2:GetAttribute("Range") or 5000
                v2 = v18 * v18
                v18 = v17 * 21241 / 90

                table.clear(u5)

                local v19 = nil
                local v20 = nil

                for i, j in u4, v19, v20 do
                    part = j.part

                    if part.Parent then
                        v16 = part:GetAttribute("Temp") or 0

                        if not (v16 - 15 < 3) then
                            Position_2 = part.Position
                            v4 = Position_2 - Position
                            v5 = v4:Dot(v4)

                            if not (v2 < v5) and not (v5 < 1) and inSector(a2, Position_2) then
                                v5 = CollectionService:GetTagged("SmokeObj")

                                if #v5 ~= 0 then
                                    u37.IncludeInstances = v5
                                    v6 = workspace:Raycast(Position, Position_2 - Position, u37) ~= nil
                                else
                                    v6 = false
                                end

                                if not v6 then
                                    CFrame = part.CFrame
                                    v3 = part.Size * 0.5
                                    v6 = v18 * v16
                                    v7 = 0
                                    v8 = Vector3.new(0, 0, 0)
                                    v9 = nil
                                    v10 = nil

                                    for k, n in u21, v9, v10 do
                                        v12 = CFrame:PointToWorldSpace(n * v3)
                                        v13 = v12 - Position
                                        v14 = v13:Dot(v13)

                                        if v14 <= v2 then
                                            vehicle = j.vehicle
                                            u35[1] = a1
                                            u35[2] = vehicle
                                            u32.ExcludeInstances = u35
                                            v13 = workspace:Raycast(Position, v12 - Position, u32)

                                            if v13 then
                                                Instance = v13.Instance
                                                v15 = true

                                                if Instance ~= part then
                                                    v15 = vehicle and Instance:IsDescendantOf(vehicle)
                                                end
                                            else
                                                v15 = true
                                            end

                                            if v15 then
                                                v15 = v6 / v14
                                                v7 = v7 + v15
                                                v8 = v8 + v12 * v15
                                            end
                                        end
                                    end

                                    if v7 >= 0.01 then
                                        v6 = v8 / v7
                                        v4 = v6 - Position
                                        v9 = #u5 + 1
                                        v10 = {part = part, position = v6}
                                        v11 = v4:Dot(v4)
                                        v10.distance = sqrt(v11)
                                        v10.strength = v7
                                        v10.temp = v16
                                        u5[v9] = v10

                                        if #u5 >= 8 then
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                table.sort(u5, strengthSort)

                for m, i5 in u5 do
                    v2 = getTrack(m)

                    if v2 and i5.part.Parent then
                        v2.att.Parent = i5.part
                        v2.att.WorldPosition = i5.position

                        if v2.bb then
                            v2.bb.Enabled = true
                        end
                    end
                end

                local v21 = #u5 + 1
                v19 = #u13

                for i6 = v21, v19 do
                    v18 = u13[i6]

                    if v18.bb then
                        v18.bb.Enabled = false
                    end

                    v18.att.Parent = nil
                end

                return
            end
        end

        table.clear(u5)

        v1 = #u13

        for i7 = 1, v1 do
            v2 = u13[i7]

            if v2.bb then
                v2.bb.Enabled = false
            end

            v2.att.Parent = nil
        end
    end)

    table.insert(shared.turretConns, v1)
end

return v1