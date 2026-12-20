-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Sensor.IRST
-- Decompile time: 34.06 ms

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

local function inSector(a1, a2) -- Line: 34; upvalues: atan2 (val), deg (val), abs (val)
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

local function smokeBlocks(a1, a2) -- Line: 44; upvalues: CollectionService (val), u37 (val)
    local Tagged = CollectionService:GetTagged("SmokeObj")

    if #Tagged == 0 then
        return false
    end

    u37.IncludeInstances = Tagged

    return workspace:Raycast(a1, a2 - a1, u37) ~= nil
end

local function visible(a1, a2, a3, a4, a5) -- Line: 51; upvalues: u35 (val), u32 (val)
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

local u45 = {"heatsource", "IRTarget"}
local u48 = {}

local function findOwnerModel(a1) -- Line: 64
    local Parent
    local v1 = a1

    while v1 do
        if v1 == workspace then
            break
        end

        Parent = v1.Parent

        if Parent ~= workspace.Vehicles
            and Parent ~= workspace.Drones
            and Parent ~= workspace.Projectiles then
            v1 = Parent
            continue
        end

        return v1
    end

    return nil
end

local function addHeatSource(a1) -- Line: 76; upvalues: u48 (val), findOwnerModel (val)
    if not u48[a1] and a1:IsA("BasePart") then
        local v1 = findOwnerModel(a1)

        if not v1 then
            return
        end

        u48[a1] = {part = a1, vehicle = v1}
    end
end

local function removeHeatSource(a1) -- Line: 83; upvalues: u45 (val), CollectionService (val), u48 (val)
    for i, j in u45 do
        if CollectionService:HasTag(a1, j) then
            return
        end
    end

    u48[a1] = nil
end

local u52 = {}
local u53 = false

local function armHeatWatch()
    -- Line: 93
    -- upvalues: u53 (ref), u45 (val), CollectionService (val), addHeatSource (val), u52 (val), removeHeatSource (val)
    if u53 then
        return
    end

    u53 = true
    local v1 = nil
    local v2 = nil

    for i, j in u45, v1, v2 do
        for k, n in CollectionService:GetTagged(j) do
            addHeatSource(n)
        end

        table.insert(u52, ((CollectionService:GetInstanceAddedSignal(j)):Connect(addHeatSource)))
        table.insert(u52, ((CollectionService:GetInstanceRemovedSignal(j)):Connect(removeHeatSource)))
    end
end

local function disarmHeatWatch() -- Line: 103; upvalues: u52 (val), u48 (val), u53 (ref)
    for i, v in ipairs(u52) do
        v:Disconnect()
    end

    table.clear(u52)
    table.clear(u48)

    u53 = false
end

local function gatherHeatSources(a1) -- Line: 112; upvalues: u48 (val)
    local VehiclesSim, _workspace, vehicle
    local v1 = {}

    for i, j in u48 do
        vehicle = j.vehicle

        if i.Parent
            and vehicle.Parent
            and vehicle ~= a1
            and not vehicle:GetAttribute("Dead") then
            _workspace = workspace

            if i:IsDescendantOf(_workspace) then
                VehiclesSim = workspace.VehiclesSim

                if not i:IsDescendantOf(VehiclesSim) then
                    v1[#v1 + 1] = j
                end
            end
        end
    end

    return v1
end

local function strengthSort(a1, a2) -- Line: 128
    return a2.strength < a1.strength
end

function v1.init(a1, a2)
    -- Line: 130
    -- upvalues: armHeatWatch (val), RunService (val), gatherHeatSources (val), u21 (val), inSector (val)
    -- upvalues: CollectionService (val), u37 (val), u35 (val), u32 (val), sqrt (val), strengthSort (val), u48 (val)
    -- upvalues: atan2 (val), deg (val), u52 (val), u53 (ref)
    armHeatWatch()

    local u4 = 0
    local u5 = 0
    local u6 = {}
    local u7 = {}
    local u8 = nil
    local u9 = nil
    local u10 = nil
    local u11 = Vector3.new(0, 0, 0)
    local u12 = false
    shared.IRSTContacts[a2] = u7
    local IRST_Track = script:FindFirstChild("IRST_Track")
    local u20 = {}

    local function isDead(a1) -- Line: 145
        if not a1 then
            return true
        end

        return not pcall(function() -- Line: 147; upvalues: a1 (val)
            return a1.Parent
        end)
    end

    local function makeTrack(a1) -- Line: 151; upvalues: IRST_Track (val)
        if not IRST_Track then
            return nil
        end

        local v1 = IRST_Track:Clone()
        v1.Name = "IRST_Track_" .. a1
        local v2 = nil

        for i, j in v1:GetDescendants() do
            if j:IsA("BillboardGui") then
                v2 = j
                break
            end
        end

        return {att = v1, bb = v2}
    end

    local function getTrack(a1) -- Line: 162; upvalues: u20 (val), makeTrack (val)
        local v1 = u20[a1]

        if v1 then
            local att = v1.att

            if not (if att then
                not pcall(function() -- Line: 147; upvalues: att (val)
                    return att.Parent
                end)
            else
                true) then
                return v1
            end
        end

        v1 = makeTrack(a1)
        u20[a1] = v1

        return v1
    end

    local function hideFrom(a1) -- Line: 170; upvalues: u20 (val)
        local v1 = #u20

        for i = a1, v1 do
            local u9 = u20[i]

            if u9 then
                local att = u9.att

                if not (if att then
                    not pcall(function() -- Line: 147; upvalues: att (val)
                        return att.Parent
                    end)
                else
                    true) then
                    if u9.bb then
                        u9.bb.Enabled = false
                    end

                    pcall(function() -- Line: 175; upvalues: u9 (val)
                        u9.att.Parent = nil
                    end)
                end
            end
        end
    end

    local function clearAll() -- Line: 180; upvalues: u7 (val), u9 (ref), u12 (ref), hideFrom (val)
        table.clear(u7)

        u9 = nil
        u12 = false

        hideFrom(1)
    end

    local v1 = RunService.Heartbeat:Connect(function()
        -- Line: 187
        -- upvalues: a1 (val), a2 (val), u7 (val), u9 (ref), u12 (ref), hideFrom (val), u4 (ref), u5 (ref), u6 (ref)
        -- upvalues: gatherHeatSources (upval), u21 (upval), inSector (upval), CollectionService (upval), u37 (upval)
        -- upvalues: u35 (upval), u32 (upval), sqrt (upval), strengthSort (upval), u8 (ref), u20 (val), makeTrack (val)
        -- upvalues: u10 (ref), u11 (ref)
        if a1
            and not a1:GetAttribute("Dead")
            and a1:GetAttribute("BatteryOut") ~= true
            and a2
            and a2.Parent then
            local v1 = a2:GetAttribute("Health") or 0

            if not (v1 <= 0) then
                local CFrame, Instance, Position_2, Tagged, part, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                    v14, vehicle
                v1 = tick()

                if v1 - u4 < 0.05 then
                    return
                end

                u4 = v1

                if 0.5 <= v1 - u5 then
                    u5 = v1
                    u6 = gatherHeatSources(a1)
                end

                local Position = a2.Position
                local v15 = (a2:GetAttribute("Sensitivity") or 2500) * 3.57
                local v16 = v15 * v15
                v15 = #u21

                table.clear(u7)

                local v17 = nil
                local v18 = nil

                for i, j in u6, v17, v18 do
                    part = j.part

                    if part.Parent then
                        v2 = part:GetAttribute("Temp") or 90
                        v3 = v2 - 15

                        if not (v3 < 3) then
                            Position_2 = part.Position

                            if inSector(a2, Position_2) then
                                Tagged = CollectionService:GetTagged("SmokeObj")

                                if #Tagged ~= 0 then
                                    u37.IncludeInstances = Tagged
                                    v5 = workspace:Raycast(Position, Position_2 - Position, u37) ~= nil
                                else
                                    v5 = false
                                end

                                if not v5 then
                                    v4 = v3 / 75
                                    v4 = v16 * (v4 * v4) / v15
                                    CFrame = part.CFrame
                                    v5 = part.Size * 0.5
                                    v6 = 0
                                    v7 = Vector3.new(0, 0, 0)
                                    v8 = nil
                                    v9 = nil

                                    for k, n in u21, v8, v9 do
                                        v11 = CFrame:PointToWorldSpace(n * v5)
                                        v12 = v11 - Position
                                        v13 = v12:Dot(v12)

                                        if v13 > 0 then
                                            vehicle = j.vehicle
                                            u35[1] = a1
                                            u35[2] = vehicle
                                            u32.ExcludeInstances = u35
                                            v12 = workspace:Raycast(Position, v11 - Position, u32)

                                            if v12 then
                                                Instance = v12.Instance
                                                v14 = true

                                                if Instance ~= part then
                                                    v14 = vehicle and Instance:IsDescendantOf(vehicle)
                                                end
                                            else
                                                v14 = true
                                            end

                                            if v14 then
                                                v14 = v4 / v13
                                                v6 = v6 + v14
                                                v7 = v7 + v11 * v14
                                            end
                                        end
                                    end

                                    if v6 >= 1 then
                                        v5 = v7 / v6
                                        v4 = v5 - Position
                                        v8 = #u7 + 1
                                        v9 = {part = part, position = v5}
                                        v10 = v4:Dot(v4)
                                        v9.distance = sqrt(v10)
                                        v9.strength = v6
                                        v9.temp = v2
                                        u7[v8] = v9

                                        if #u7 >= 8 then
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                table.sort(u7, strengthSort)

                if not u8 then
                    hideFrom(1)
                    return
                end

                local u175 = nil

                for m, i5 in u7 do
                    if i5.part == u8 then
                        u175 = i5
                        break
                    end
                end

                v15 = u7[1]

                if v15 and v15.part ~= u8 then
                    if not u175 then
                        u8 = v15.part
                        u175 = v15
                        u12 = true
                    else
                        local strength = v15.strength

                        if u175.strength < strength then
                            u8 = v15.part
                            u175 = v15
                            u12 = true
                        end
                    end
                end

                if not u175 then
                    if not u8.Parent then
                        u8 = nil
                        u9 = nil
                        shared.IRSTLockedTarget = nil

                        hideFrom(1)
                    else
                        if not u9 then
                            u9 = v1
                            u10 = u8.Position
                            u11 = u8.AssemblyLinearVelocity
                        end

                        if 1 < v1 - u9 then
                            u8 = nil
                            u9 = nil
                            shared.IRSTLockedTarget = nil

                            hideFrom(1)
                        end
                    end
                elseif u8.Parent then
                    if u9 then
                        u9 = nil
                        u12 = true
                    end

                    shared.IRSTLockedTarget = u8
                    local u198 = u20[1]

                    if not u198 then
                        u198 = makeTrack(1)
                        u20[1] = u198
                    else
                        local att = u198.att

                        if if att then
                            not pcall(function() -- Line: 147; upvalues: att (val)
                                return att.Parent
                            end)
                        else
                            true then
                            u198 = makeTrack(1)
                            u20[1] = u198
                        end
                    end

                    if u198
                        and u8.Parent
                        and pcall(function() -- Line: 287; upvalues: u198 (val), u8 (upval), u175 (ref)
                            u198.att.Parent = u8
                            u198.att.WorldPosition = u175.position
                        end)
                        and u198.bb then
                        u198.bb.Enabled = true
                    end

                    hideFrom(2)
                elseif not u8.Parent then
                    u8 = nil
                    u9 = nil
                    shared.IRSTLockedTarget = nil

                    hideFrom(1)
                else
                    if not u9 then
                        u9 = v1
                        u10 = u8.Position
                        u11 = u8.AssemblyLinearVelocity
                    end

                    if 1 < v1 - u9 then
                        u8 = nil
                        u9 = nil
                        shared.IRSTLockedTarget = nil

                        hideFrom(1)
                    end
                end

                return
            end
        end

        table.clear(u7)

        u9 = nil
        u12 = false

        hideFrom(1)
    end)
    local __G = _G

    function __G.irsttrack() -- Line: 317; upvalues: u8 (ref), u48 (upval), u7 (val)
        local v1, v2, v3, v4

        if u8 then
            u8 = nil
            shared.IRSTLockedTarget = nil

            return
        end

        warn("[IRST] === lock attempt ===")

        local v5 = 0

        for i in u48 do
            v5 = v5 + 1
        end

        warn("[IRST] cache:", v5, "contacts:", #u7)

        local v6 = nil
        local v7 = nil

        for j, k in u48, v6, v7 do
            warn("  cached part:", j:GetFullName(), "vehicle:", k.vehicle and k.vehicle.Name or "nil")
        end

        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera.ViewportSize
        v6 = ViewportSize.X * 0.5
        local Y = ViewportSize.Y
        v7 = Y / (if not shared.zoomed then 3 else if not shared.zoomed.Value then 3 else 2)
        local v8 = (1 / 0)
        local part = nil

        for n, m in u7 do
            v1, v2 = CurrentCamera:WorldToViewportPoint(m.position)
            v3 = v1.X - v6
            v4 = v1.Y - v7
            v1 = v3 * v3 + v4 * v4

            warn("  contact:", m.part:GetFullName(), "onScreen:", v2, "screenDist:", math.floor((math.sqrt(v1))), "strength:", m.strength)

            if v2 and v1 < 22500 and v1 < v8 then
                v8 = v1
                part = m.part
            end
        end

        warn("[IRST] locked on:", part and part:GetFullName() or "NOTHING")

        u8 = part
        shared.IRSTLockedTarget = part
    end

    local u34 = nil
    local u35_2 = nil
    local u36 = false
    local v2 = RunService.RenderStepped:Connect(function(a1)
        -- Line: 355
        -- upvalues: u8 (ref), u34 (ref), u35_2 (ref), u36 (ref), u9 (ref), u10 (ref), u11 (ref), u20 (val), u12 (ref)
        -- upvalues: atan2 (upval), deg (upval), sqrt (upval)
        if u8 and u8.Parent then
            local Position

            if not u9 then
                Position = u8.Position
            else
                Position = u10 + u11 * (tick() - u9)
                local u15 = u20[1]

                if u15 then
                    local att = u15.att

                    if not (if att then
                            not pcall(function() -- Line: 147; upvalues: att (val)
                                return att.Parent
                            end)
                        else
                            true)
                        and pcall(function() -- Line: 367; upvalues: u15 (val), Position (ref)
                            u15.att.Parent = workspace.Terrain
                            u15.att.WorldPosition = Position
                        end)
                        and u15.bb then
                        u15.bb.Enabled = true
                    end
                end
            end

            if u12 then
                u12 = false
                u36 = true
                u34 = nil
                u35_2 = nil
            end

            local v1 = Position - workspace.CurrentCamera.CFrame.Position

            if v1.Magnitude < 1 then
                return
            end

            local v2 = -v1.X
            local v3 = -v1.Z
            local v4 = atan2(v2, v3)
            local v5 = deg(v4)
            local Y = v1.Y
            local v6 = v1.X * v1.X + v1.Z * v1.Z
            local v7 = sqrt(v6)
            v2 = atan2(Y, v7)
            v4 = deg(v2)

            if not u34 then
                u36 = true
            end

            if u36 then
                v1 = 1 - math.exp(-4 * a1)
                v2 = (v5 - shared.xAngle + 540) % 360 - 180
                v3 = v4 - shared.yAngle
                local _shared = shared
                _shared.xAngle = _shared.xAngle + v2 * v1
                local _shared_2 = shared
                _shared_2.yAngle = _shared_2.yAngle + v3 * v1

                if (math.abs(v2)) < 0.5 and (math.abs(v3)) < 0.5 then
                    u36 = false
                end
            elseif u34 then
                v2 = (v5 - u34 + 540) % 360 - 180
                local _shared_3 = shared
                _shared_3.xAngle = _shared_3.xAngle + v2
                local _shared_4 = shared
                _shared_4.yAngle = _shared_4.yAngle + (v4 - u35_2)
            end

            u34 = v5
            u35_2 = v4

            return
        end

        u34 = nil
        u35_2 = nil
        u36 = false
    end)

    table.insert(shared.turretConns, v1)
    table.insert(shared.turretConns, v2)

    a1.Destroying:Once(function() -- Line: 416; upvalues: u52 (upval), u48 (upval), u53 (upval), a2 (val)
        for i, v in ipairs(u52) do
            v:Disconnect()
        end

        table.clear(u52)
        table.clear(u48)

        u53 = false
        shared.IRSTContacts[a2] = nil
    end)
end

return v1