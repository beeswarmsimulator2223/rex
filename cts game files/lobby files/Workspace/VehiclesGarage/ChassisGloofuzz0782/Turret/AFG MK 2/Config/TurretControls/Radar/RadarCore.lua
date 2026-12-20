-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarCore
-- Decompile time: 32.84 ms

local u0 = {}
local CollectionService = game:GetService("CollectionService")
u0.STUDS_PER_M = 3.57
u0.MIN_RANGE = 500
u0.JAMMER_MULT = 15
u0.CHAFF_TAG = "Chaff"
u0.MISSILE_TAG = "ATGMShell"
u0.DRONE_TAG = "Drone"
u0.JAMMER_TAG = "jammer"
local u13 = {}
local u14 = {vehicle = {}, drone = {}, missile = {}, chaff = {}}
local u19 = {}
local u20 = {}

local function addToCache(a1, a2, a3, a4) -- Line: 23; upvalues: u13 (val), u14 (val)
    if a1 and a2 then
        u13[a1] = {part = a2, type = a3, model = a4 or a1}
        u14[a3][a1] = a2
    end
end

local function removeFromCache(a1) -- Line: 30; upvalues: u13 (val), u14 (val)
    local v1 = u13[a1]

    if v1 then
        local v2 = u14[v1.type]
        v2[a1] = nil
    end

    u13[a1] = nil
end

local u23 = {}

local function addVehicleToCache(a1) -- Line: 40; upvalues: u19 (val), u13 (val), u14 (val)
    task.defer(function() -- Line: 41; upvalues: a1 (val), u19 (upval), u13 (upval), u14 (upval)
        if a1 and a1.Parent then
            if a1:GetAttribute("Dead") then
                return
            end

            local v1 = {}
            local _next = next
            local Descendants, Descendants_2 = a1:GetDescendants()

            for k, v in _next, Descendants, Descendants_2 do
                if v.Name == "Bounding Box" and v:IsA("BasePart") then
                    table.insert(v1, v)
                end
            end

            if #v1 ~= 0 then
                if #v1 == 0 then
                    return
                end

                u19[a1] = v1

                for k4, k5 in next, v1 do
                    if k5 and k5 then
                        u13[k5] = {type = "vehicle", part = k5, model = a1 or k5}
                        u14.vehicle[k5] = k5
                    end
                end

                return
            end

            task.wait(3)

            if a1 and a1.Parent then
                if a1:GetAttribute("Dead") then
                    return
                end

                local _next_2 = next
                local Descendants_3, Descendants_4 = a1:GetDescendants()

                for k2, i in _next_2, Descendants_3, Descendants_4 do
                    if i.Name == "Bounding Box" and i:IsA("BasePart") then
                        table.insert(v1, i)
                    end
                end

                if #v1 == 0 then
                    return
                end

                u19[a1] = v1

                for k3, j in next, v1 do
                    if j and j then
                        u13[j] = {type = "vehicle", part = j, model = a1 or j}
                        u14.vehicle[j] = j
                    end
                end
            end
        end
    end)
end

local function removeVehicleFromCache(a1) -- Line: 68; upvalues: u19 (val), u13 (val), u14 (val), u23 (val)
    local v1, v2
    local v3 = u19[a1] or {}
    local _next = next
    local v4 = nil
    local v5 = a1

    for k, v in _next, v3, v4 do
        v1 = u13[v]

        if v1 then
            v2 = u14[v1.type]
            v2[v] = nil
        end

        u13[v] = nil
    end

    u19[v5] = nil
    v3 = u23[v5]

    if v3 then
        v3:Disconnect()

        u23[v5] = nil
    end
end

local function initVehicles(a1)
    -- Line: 81
    -- upvalues: u19 (val), u13 (val), u14 (val), u23 (val), removeVehicleFromCache (val), u20 (val)
    local AttributeChangedSignal, v1
    task.defer(function() -- Line: 82; upvalues: a1 (val), u19 (upval), u13 (upval), u14 (upval)
        task.wait(3)

        local _next = next
        local Children, Children_2 = workspace.Vehicles:GetChildren()

        for k, v in _next, Children, Children_2 do
            if v ~= a1 then
                task.defer(function() -- Line: 41; upvalues: v (val), u19 (upval), u13 (upval), u14 (upval)
                    if v and v.Parent then
                        if v:GetAttribute("Dead") then
                            return
                        end

                        local v1 = {}
                        local _next = next
                        local Descendants, Descendants_2 = v:GetDescendants()

                        for k, i in _next, Descendants, Descendants_2 do
                            if i.Name == "Bounding Box" and i:IsA("BasePart") then
                                table.insert(v1, i)
                            end
                        end

                        if #v1 ~= 0 then
                            if #v1 == 0 then
                                return
                            end

                            u19[v] = v1

                            for k5, n in next, v1 do
                                if n and n then
                                    u13[n] = {type = "vehicle", part = n, model = v or n}
                                    u14.vehicle[n] = n
                                end
                            end

                            return
                        end

                        task.wait(3)

                        if v and v.Parent then
                            if v:GetAttribute("Dead") then
                                return
                            end

                            local _next_2 = next
                            local Descendants_3, Descendants_4 = v:GetDescendants()

                            for k2, j in _next_2, Descendants_3, Descendants_4 do
                                if j.Name == "Bounding Box" and j:IsA("BasePart") then
                                    table.insert(v1, j)
                                end
                            end

                            if #v1 == 0 then
                                return
                            end

                            u19[v] = v1

                            for k3, k4 in next, v1 do
                                if k4 and k4 then
                                    u13[k4] = {type = "vehicle", part = k4, model = v or k4}
                                    u14.vehicle[k4] = k4
                                end
                            end
                        end
                    end
                end)
            end
        end
    end)

    local function watchDead(a1) -- Line: 90; upvalues: u23 (upval), removeVehicleFromCache (upval)
        if u23[a1] then
            return
        end

        u23[a1] = ((a1:GetAttributeChangedSignal("Dead")):Connect(function()
            -- Line: 92
            -- upvalues: a1 (val), removeVehicleFromCache (upval)
            if a1:GetAttribute("Dead") then
                removeVehicleFromCache(a1)
            end
        end))
    end

    local _next = next
    local Children, Children_2 = workspace.Vehicles:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v ~= a1 and not u23[v] then
            v1 = u23
            AttributeChangedSignal = v:GetAttributeChangedSignal("Dead")
            v1[v] = (AttributeChangedSignal:Connect(function()
                -- Line: 92
                -- upvalues: v (val), removeVehicleFromCache (upval)
                if v:GetAttribute("Dead") then
                    removeVehicleFromCache(v)
                end
            end))
        end
    end

    local v2 = workspace.Vehicles.ChildAdded:Connect(function(a1_2)
        -- Line: 103
        -- upvalues: a1 (val), u23 (upval), removeVehicleFromCache (upval), u19 (upval), u13 (upval), u14 (upval)
        if a1_2 == a1 then
            return
        end

        if not u23[a1_2] then
            u23[a1_2] = ((a1_2:GetAttributeChangedSignal("Dead")):Connect(function()
                -- Line: 92
                -- upvalues: a1_2 (val), removeVehicleFromCache (upval)
                if a1_2:GetAttribute("Dead") then
                    removeVehicleFromCache(a1_2)
                end
            end))
        end

        task.defer(function() -- Line: 41; upvalues: a1_2 (val), u19 (upval), u13 (upval), u14 (upval)
            if a1_2 and a1_2.Parent then
                if a1_2:GetAttribute("Dead") then
                    return
                end

                local v1 = {}
                local _next = next
                local Descendants, Descendants_2 = a1_2:GetDescendants()

                for k, v in _next, Descendants, Descendants_2 do
                    if v.Name == "Bounding Box" and v:IsA("BasePart") then
                        table.insert(v1, v)
                    end
                end

                if #v1 ~= 0 then
                    if #v1 == 0 then
                        return
                    end

                    u19[a1_2] = v1

                    for k4, k5 in next, v1 do
                        if k5 and k5 then
                            u13[k5] = {type = "vehicle", part = k5, model = a1_2 or k5}
                            u14.vehicle[k5] = k5
                        end
                    end

                    return
                end

                task.wait(3)

                if a1_2 and a1_2.Parent then
                    if a1_2:GetAttribute("Dead") then
                        return
                    end

                    local _next_2 = next
                    local Descendants_3, Descendants_4 = a1_2:GetDescendants()

                    for k2, i in _next_2, Descendants_3, Descendants_4 do
                        if i.Name == "Bounding Box" and i:IsA("BasePart") then
                            table.insert(v1, i)
                        end
                    end

                    if #v1 == 0 then
                        return
                    end

                    u19[a1_2] = v1

                    for k3, j in next, v1 do
                        if j and j then
                            u13[j] = {type = "vehicle", part = j, model = a1_2 or j}
                            u14.vehicle[j] = j
                        end
                    end
                end
            end
        end)
    end)
    local v3 = workspace.Vehicles.ChildRemoved:Connect(function(a1)
        -- Line: 108
        -- upvalues: removeVehicleFromCache (upval)
        removeVehicleFromCache(a1)
    end)

    table.insert(u20, v2)
    table.insert(u20, v3)
end

local function initDrones() -- Line: 115; upvalues: CollectionService (val), u0 (val), u13 (val), u14 (val), u20 (val)
    local Drones, Hitbox
    local _next = next
    local Tagged, Tagged_2 = CollectionService:GetTagged(u0.DRONE_TAG)

    for k, v in _next, Tagged, Tagged_2 do
        Drones = workspace.Drones

        if v:IsDescendantOf(Drones) then
            Hitbox = v:FindFirstChild("Hitbox", true)
                or (if not v:IsA("Model") then
                    v:IsA("BasePart") and v
                else
                    v.PrimaryPart
                        or v:FindFirstChildWhichIsA("BasePart", true) or v:IsA("BasePart") and v)

            if Hitbox and v and Hitbox then
                u13[v] = {type = "drone", part = Hitbox, model = v}
                u14.drone[v] = Hitbox
            end
        end
    end

    local v1 = (CollectionService:GetInstanceAddedSignal(u0.DRONE_TAG)):Connect(function(a1)
        -- Line: 123
        -- upvalues: u13 (upval), u14 (upval)
        task.defer(function() -- Line: 124; upvalues: a1 (val), u13 (upval), u14 (upval)
            if a1 and a1.Parent then
                if not a1:IsDescendantOf(workspace.Drones) then
                    return
                end

                local Hitbox = a1:FindFirstChild("Hitbox", true)
                    or (if not a1:IsA("Model") then
                        a1:IsA("BasePart") and a1
                    else
                        a1.PrimaryPart
                            or a1:FindFirstChildWhichIsA("BasePart", true) or a1:IsA("BasePart") and a1)

                if Hitbox and a1 then
                    if not Hitbox then
                        return
                    end

                    u13[a1] = {type = "drone", part = Hitbox, model = a1}
                    u14.drone[a1] = Hitbox
                end
            end
        end)
    end)
    local v2 = (CollectionService:GetInstanceRemovedSignal(u0.DRONE_TAG)):Connect(function(a1)
        -- Line: 133
        -- upvalues: u13 (upval), u14 (upval)
        local v1 = u13[a1]

        if v1 then
            local v2 = u14[v1.type]
            v2[a1] = nil
        end

        u13[a1] = nil
    end)

    table.insert(u20, v1)
    table.insert(u20, v2)
end

local function initMissiles()
    -- Line: 140
    -- upvalues: CollectionService (val), u0 (val), u13 (val), u14 (val), u20 (val)
    local _next = next
    local Tagged, Tagged_2 = CollectionService:GetTagged(u0.MISSILE_TAG)

    for k, v in _next, Tagged, Tagged_2 do
        if v:IsA("BasePart") and v and v then
            u13[v] = {type = "missile", part = v, model = v}
            u14.missile[v] = v
        end
    end

    local v1 = (CollectionService:GetInstanceAddedSignal(u0.MISSILE_TAG)):Connect(function(a1)
        -- Line: 144
        -- upvalues: u13 (upval), u14 (upval)
        task.defer(function() -- Line: 145; upvalues: a1 (val), u13 (upval), u14 (upval)
            if a1 and a1.Parent then
                if a1:IsA("BasePart") and a1:GetAttribute("Inactive") ~= true and a1 then
                    if not a1 then
                        return
                    end

                    u13[a1] = {type = "missile", part = a1, model = a1}
                    u14.missile[a1] = a1
                end
            end
        end)
    end)
    local v2 = (CollectionService:GetInstanceRemovedSignal(u0.MISSILE_TAG)):Connect(function(a1)
        -- Line: 152
        -- upvalues: u13 (upval), u14 (upval)
        local v1 = u13[a1]

        if v1 then
            local v2 = u14[v1.type]
            v2[a1] = nil
        end

        u13[a1] = nil
    end)

    table.insert(u20, v1)
    table.insert(u20, v2)
end

local function isLiveCM(a1) -- Line: 159
    return a1:IsDescendantOf(workspace) and not a1:IsDescendantOf(workspace.VehiclesSim)
end

local function initChaff() -- Line: 163; upvalues: CollectionService (val), u0 (val), u13 (val), u14 (val), u20 (val)
    local VehiclesSim, _workspace, v1
    local _next = next
    local Tagged, Tagged_2 = CollectionService:GetTagged(u0.CHAFF_TAG)

    for k, v in _next, Tagged, Tagged_2 do
        if v:IsA("BasePart") then
            _workspace = workspace
            v1 = v:IsDescendantOf(_workspace)

            if v1 then
                VehiclesSim = workspace.VehiclesSim
                v1 = not v:IsDescendantOf(VehiclesSim)
            end

            if v1 and v and v then
                u13[v] = {type = "chaff", part = v, model = v}
                u14.chaff[v] = v
            end
        end
    end

    local v2 = (CollectionService:GetInstanceAddedSignal(u0.CHAFF_TAG)):Connect(function(a1)
        -- Line: 167
        -- upvalues: u13 (upval), u14 (upval)
        task.defer(function() -- Line: 168; upvalues: a1 (val), u13 (upval), u14 (upval)
            if a1 and a1.Parent then
                if a1:IsA("BasePart") then
                    if a1:IsDescendantOf(workspace)
                        and not a1:IsDescendantOf(workspace.VehiclesSim)
                        and a1 then
                        if not a1 then
                            return
                        end

                        u13[a1] = {type = "chaff", part = a1, model = a1}
                        u14.chaff[a1] = a1
                    end
                end
            end
        end)
    end)
    local v3 = (CollectionService:GetInstanceRemovedSignal(u0.CHAFF_TAG)):Connect(function(a1)
        -- Line: 173
        -- upvalues: u13 (upval), u14 (upval)
        local v1 = u13[a1]

        if v1 then
            local v2 = u14[v1.type]
            v2[a1] = nil
        end

        u13[a1] = nil
    end)

    table.insert(u20, v2)
    table.insert(u20, v3)
end

local u31 = nil

function u0.init(a1)
    -- Line: 182
    -- upvalues: u31 (ref), u13 (val), u14 (val), u19 (val), u20 (val), u23 (val), initVehicles (val), initDrones (val)
    -- upvalues: initMissiles (val), initChaff (val)
    u31 = a1
    table.clear(u13)

    for k, v in next, u14 do
        table.clear(v)
    end

    table.clear(u19)

    for k2, i in next, u20 do
        i:Disconnect()
    end

    table.clear(u20)

    for k3, j in next, u23 do
        j:Disconnect()

        u23[k3] = nil
    end

    initVehicles(a1)
    initDrones()
    initMissiles()
    initChaff()
end

function u0.getCache() -- Line: 199; upvalues: u13 (val)
    return u13
end

function u0.getByType() -- Line: 203; upvalues: u14 (val)
    return u14
end

function u0.getVehicleModels() -- Line: 207; upvalues: u19 (val)
    return u19
end

function u0.destroy() -- Line: 211; upvalues: u20 (val), u23 (val), u13 (val), u19 (val), u14 (val)
    for k, v in next, u20 do
        v:Disconnect()
    end

    table.clear(u20)

    for k2, i in next, u23 do
        i:Disconnect()

        u23[k2] = nil
    end

    table.clear(u13)
    table.clear(u19)

    for k3, j in next, u14 do
        table.clear(j)
    end
end

function u0.h(a1) -- Line: 223
    return 0 < a1.Magnitude and Vector3.new(a1.X, 0, a1.Z).Unit
        or Vector3.new(0, 0, 1)
end

function u0.getYawVectors(a1) -- Line: 227
    local v1
    _, v1 = a1.CFrame:ToOrientation()
    local v2 = CFrame.Angles(0, v1, 0)

    return v2.RightVector, v2.LookVector
end

function u0.getYawDeg(a1) -- Line: 233
    local v1
    _, v1 = a1:ToOrientation()

    return (math.deg(v1) + 360) % 360
end

function u0.az(a1) -- Line: 238
    local v1 = Vector3.new(a1.X, 0, a1.Z)

    if v1.Magnitude == 0 then
        return 0
    end

    return (math.deg((math.atan2(v1.X, v1.Z))) + 360) % 360
end

function u0.angdiff(a1, a2) -- Line: 244
    local v1 = (a1 - a2) % 360
    return (math.abs(v1 > 180 and v1 - 360 or v1))
end

function u0.getAntennaCF(a1, a2, a3) -- Line: 249
    return a1 and a1:IsA("BasePart") and a1.CFrame
        or a2.turretModelReal
            and a2.turretModelReal.PrimaryPart and a2.turretModelReal.PrimaryPart.CFrame
            or a3.CFrame
end

function u0.setupHinge(a1, a2, a3, a4, a5) -- Line: 256
    if not a1 then
        return
    end

    if not (a2 < 360) then
        a1.ActuatorType = Enum.ActuatorType.Motor
        a1.LimitsEnabled = false
        a1.AngularVelocity = a4

        return
    end

    a1.ActuatorType = Enum.ActuatorType.Servo
    a1.LimitsEnabled = true
    a1.LowerAngle = -a3
    a1.UpperAngle = a3
    a1.ServoMaxTorque = a1.MotorMaxTorque
    a1.AngularSpeed = math.max(a5, 0.1)
    a1.TargetAngle = -a3
end

function u0.updateServoSweep(a1, a2, a3, a4) -- Line: 273
    if not a1 or not ((math.abs(a1.CurrentAngle - a1.TargetAngle)) < 1) then
        return a3, a4
    end

    if a3 then
        a1.TargetAngle = a2
        return false, true
    end

    a1.TargetAngle = -a2

    return true, false
end

function u0.getRadarFolders(a1) -- Line: 287
    local v1 = {}

    if not a1 then
        return v1
    end

    local _next = next
    local Descendants, Descendants_2 = a1:GetDescendants()

    for k, v in _next, Descendants, Descendants_2 do
        if v:IsA("Folder") and v.Name == "Deploy" and v:GetAttribute("DeployRadar") ~= nil then
            table.insert(v1, v)
        end
    end

    return v1
end

function u0.radarDeployed(a1) -- Line: 298
    if not a1 then
        return true
    end

    for k, v in next, a1 do
        if v:GetAttribute("FullyStowed") ~= true then
            return false
        end
    end

    return true
end

function u0.radarOperational(a1, a2) -- Line: 308; upvalues: u31 (ref), u0 (val)
    if u31 and u31:GetAttribute("BatteryOut") == true then
        return false
    end

    if a2 and #a2 > 0 then
        return u0.radarDeployed(a2)
    end

    return not (a1 and a1:GetAttribute("RadarOn") == false)
end

function u0.parkHinge(a1, a2, a3) -- Line: 319
    if not a1 then
        return
    end

    local v1 = a2 or 0
    local v2 = math.max(math.abs(a3 or 0), 0.1)

    if a1.ActuatorType == Enum.ActuatorType.Motor then
        local v3 = if not ((a3 or 0) < 0) then 1 else -1

        if 180 < (v1 - a1.CurrentAngle) * v3 % 360 then
            v3 = a3 or v2

            if a1.AngularVelocity ~= v3 then
                a1.AngularVelocity = v3
            end

            return
        end
    end

    if a1.ActuatorType ~= Enum.ActuatorType.Servo then
        a1.ActuatorType = Enum.ActuatorType.Servo
    end

    if a1.LimitsEnabled ~= false then
        a1.LimitsEnabled = false
    end

    if a1.AngularResponsiveness ~= 45 then
        a1.AngularResponsiveness = 45
    end

    if a1.ServoMaxTorque ~= 10000 then
        a1.ServoMaxTorque = 10000
    end

    if a1.AngularSpeed ~= v2 then
        a1.AngularSpeed = v2
    end

    if a1.TargetAngle ~= v1 then
        a1.TargetAngle = v1
    end
end

return u0