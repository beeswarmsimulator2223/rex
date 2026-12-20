-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar
-- Decompile time: 63.24 ms

local u0 = {}
local RadarCore = require(script.RadarCore)
local RCSRadarModule = require(script.RCSRadarModule)
local RadarDisplay = require(script.RadarDisplay)

require(script.RadarTracking)

local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local u37 = {
    front = 20,
    side = 30,
    rear = 30,
    top = 30,
    p = 4,
}

local function getRCSParams(a1) -- Line: 15; upvalues: u37 (val)
    local v1
    local v2 = nil

    if not a1:IsA("BasePart") then
        if a1:IsA("Model") then
            v2 = a1:FindFirstChild("Hitbox", true)
                or a1:FindFirstChild("Hull") and a1.Hull:FindFirstChild("Bounding Box", true)
                    or a1:FindFirstChild("Fuselage")
                        and a1.Fuselage:IsA("Folder")
                            and a1.Fuselage:FindFirstChild("Bounding Box", true)
                        or a1:FindFirstChild("Bounding Box", true)
        end
    elseif a1.Name == "Bounding Box" then
        v2 = a1
    elseif a1.Name ~= "Hitbox" then
        v1 = a1:FindFirstAncestorWhichIsA("Model")

        if v1 then
            v2 = v1:FindFirstChild("Bounding Box", true) or v1:FindFirstChild("Hitbox", true)
        end
    else
        v2 = a1
    end

    if not v2 then
        return u37
    end

    v1 = {p = 1}
    local Attribute = v2:GetAttribute("RCSFront") or u37.front
    v1.front = Attribute
    local Attribute_2 = v2:GetAttribute("RCSSide") or u37.side
    v1.side = Attribute_2
    local Attribute_3 = v2:GetAttribute("RCSRear") or u37.rear
    v1.rear = Attribute_3
    local Attribute_4 = v2:GetAttribute("RCSTop") or u37.top
    v1.top = Attribute_4

    return v1
end

local u42 = setmetatable(
    {},
    {__mode = "k"}
)

local function buildRcsBoxEntry(a1) -- Line: 46
    local v1 = {}
    local Hull = a1:FindFirstChild("Hull")

    if Hull then
        local v2 = Hull:FindFirstChild("Bounding Box", true)

        if v2 and v2:IsA("BasePart") then
            v1.hullBB = v2
        end
    end

    if not v1.hullBB then
        local Hitbox = a1:FindFirstChild("Hitbox", true)

        if Hitbox and Hitbox:IsA("BasePart") then
            v1.hitboxBB = Hitbox
        end
    end

    local Turret = a1:FindFirstChild("Turret")

    if Turret then
        local v3
        local _next = next
        local Descendants, Descendants_2 = Turret:GetDescendants()

        for k, v in _next, Descendants, Descendants_2 do
            if v.Name == "Turret" and v:IsA("Model") then
                v3 = v:FindFirstChild("Bounding Box")

                if v3 and v3:IsA("BasePart") then
                    v1.turretBB = v3
                    break
                end
            end
        end
    end

    local Fuselage = a1:FindFirstChild("Fuselage")

    if Fuselage and Fuselage:IsA("Folder") then
        local v4 = {}
        local _next_2 = next
        local Descendants_3, Descendants_4 = Fuselage:GetDescendants()

        for k2, i in _next_2, Descendants_3, Descendants_4 do
            if i.Name == "Bounding Box" and i:IsA("BasePart") then
                v4[#v4 + 1] = i
            end
        end

        if #v4 > 0 then
            v1.fuselageBBs = v4
        end
    end

    return v1
end

local function getRcsBoxEntry(a1) -- Line: 88; upvalues: u42 (val), buildRcsBoxEntry (val)
    local v1 = u42[a1]

    if not v1 then
        u42[a1] = (buildRcsBoxEntry(a1))
    end

    return v1
end

local function calculateCombinedRCS(a1, a2)
    -- Line: 97
    -- upvalues: RCSRadarModule (val), getRCSParams (val), u42 (val), buildRcsBoxEntry (val)
    if not a1 then
        return 0
    end

    if a1:IsA("BasePart") then
        return RCSRadarModule.rcs(a1.CFrame, a2, (getRCSParams(a1)))
    end

    if not a1:IsA("Model") then
        return 0
    end

    local v1 = u42[a1]

    if not v1 then
        u42[a1] = (buildRcsBoxEntry(a1))
    end

    local v2 = 0
    local hullBB = v1.hullBB

    if hullBB and hullBB.Parent then
        v2 = v2 + RCSRadarModule.rcs(hullBB.CFrame, a2, (getRCSParams(hullBB)))
    end

    local hitboxBB = v1.hitboxBB

    if hitboxBB and hitboxBB.Parent then
        v2 = v2 + RCSRadarModule.rcs(hitboxBB.CFrame, a2, (getRCSParams(hitboxBB)))
    end

    local turretBB = v1.turretBB

    if turretBB and turretBB.Parent then
        v2 = v2 + RCSRadarModule.rcs(turretBB.CFrame, a2, (getRCSParams(turretBB)))
    end

    local fuselageBBs = v1.fuselageBBs

    if fuselageBBs then
        for k, v in next, fuselageBBs do
            if v.Parent then
                v2 = v2 + RCSRadarModule.rcs(v.CFrame, a2, (getRCSParams(v)))
            end
        end
    end

    return v2
end

local u46 = {}

local function canLockTarget(a1, a2)
    -- Line: 130
    -- upvalues: RadarCore (val), u46 (ref), calculateCombinedRCS (val), RCSRadarModule (val)
    local Position, v1, v2, v3, v4, v5

    if not a2 or not RadarCore.radarOperational(a1, u46) then
        return false
    end

    if a2:IsA("BasePart") then
        Position = a2.Position
        v1 = (math.max(a1:GetAttribute("Health"), 0)) / a1:GetAttribute("TotalHealth")
        v3 = RCSRadarModule.rangeScale(calculateCombinedRCS(a2, a1.Position), 10, 1, 0.0001)
        v2 = (a1:GetAttribute("Range") or 4) * 3570 * v1 ^ 2 * v3
        v3 = a1.CFrame:VectorToObjectSpace(Position - a1.Position)

        if 0 <= v3.Z then
            return false
        end

        v1 = math.deg((math.atan2(math.abs(v3.X), -v3.Z)))
        v4 = math.deg((math.atan2(math.abs(v3.Y), -v3.Z)))
        v5 = false

        if (Position - a1.Position).Magnitude <= v2 then
            v5 = false

            if v1 <= (a1:GetAttribute("HzAngle") or 360) / 2 then
                v5 = v4 <= (a1:GetAttribute("VtAngle") or 90) / 2
            end
        end

        return v5
    end

    if not a2:IsA("Model") then
        return false
    end

    local HullNode = a2:FindFirstChild("HullNode")
        or a2.PrimaryPart or a2:FindFirstChildWhichIsA("BasePart", true)

    if not HullNode then
        return false
    end

    Position = HullNode.Position
    v1 = (math.max(a1:GetAttribute("Health"), 0)) / a1:GetAttribute("TotalHealth")
    v3 = RCSRadarModule.rangeScale(calculateCombinedRCS(a2, a1.Position), 10, 1, 0.0001)
    v2 = (a1:GetAttribute("Range") or 4) * 3570 * v1 ^ 2 * v3
    v3 = a1.CFrame:VectorToObjectSpace(Position - a1.Position)

    if 0 <= v3.Z then
        return false
    end

    v1 = math.deg((math.atan2(math.abs(v3.X), -v3.Z)))
    v4 = math.deg((math.atan2(math.abs(v3.Y), -v3.Z)))
    v5 = false

    if (Position - a1.Position).Magnitude <= v2 then
        v5 = false

        if v1 <= (a1:GetAttribute("HzAngle") or 360) / 2 then
            v5 = v4 <= (a1:GetAttribute("VtAngle") or 90) / 2
        end
    end

    return v5
end

function u0.init(a1, a2)
    -- Line: 156
    -- upvalues: RadarCore (val), u46 (ref), u0 (val), canLockTarget (val), calculateCombinedRCS (val)
    -- upvalues: getRCSParams (val), RCSRadarModule (val), CollectionService (val), RadarDisplay (val)
    -- upvalues: UserInputService (val), GuiService (val), TweenService (val)
    RadarCore.init(a1.chassis)
    a1.chassis.Destroying:Once(RadarCore.destroy)

    u46 = RadarCore.getRadarFolders(a1.chassis)

    local function radarOperational() -- Line: 161; upvalues: RadarCore (upval), a2 (val), u46 (upval)
        return RadarCore.radarOperational(a2, u46)
    end

    local HingeConstraint = a2:FindFirstChildOfClass("HingeConstraint")

    if HingeConstraint then
        if #u46 > 0 or not RadarCore.radarOperational(a2, u46) then
            RadarCore.parkHinge(HingeConstraint, a2:GetAttribute("RestTargetAngle"), HingeConstraint.AngularVelocity)
        end
    end

    u0._cache = RadarCore.getCache()
    u0._byType = RadarCore.getByType()
    shared.RCSOn = true

    function u0.canLockTarget(a1) -- Line: 174; upvalues: canLockTarget (upval), a2 (val)
        return (canLockTarget(a2, a1))
    end

    u0.calculateCombinedRCS = calculateCombinedRCS
    u0.getRCSParams = getRCSParams
    u0.RCS = RCSRadarModule
    u0._clickCandidate = nil
    u0._clickCandidateIsDatalink = nil

    if a2:GetAttribute("Search") == true then
        task.defer(function() -- Line: 182; upvalues: a1 (val), a2 (val), u0 (upval), RadarCore (upval)
            task.wait(2)

            if a1.chassis and a1.chassis.Parent and a2.Parent then
                local BScope = not ((a2:GetAttribute("RadarType") or "PPI") ~= "BScope")
                    and require(script.Displays.BScope)
                    or require(script.Displays.PPI)
                a1.currentRadar = BScope.new(a2, a1, u0)

                a1.currentRadar:initialize()

                local function tearDown() -- Line: 195; upvalues: a1 (upval), RadarCore (upval)
                    if a1.currentRadar then
                        a1.currentRadar:destroy()

                        a1.currentRadar = nil
                    end

                    RadarCore.destroy()
                end

                a1.chassis.Destroying:Once(tearDown)

                table.insert(
                    shared.turretConns,
                    {Disconnect = tearDown}
                )
            end
        end)
    end

    if a2:GetAttribute("Track") == true then
        local u78 = true
        local u79 = false
        local u80 = nil
        local u81 = false
        local u82 = nil
        local u83 = nil
        local u84 = nil
        local u85 = nil
        local u90 = a1.guiCreatorMS.createTrackBtn(a1.frameBox)

        a1.guiCreatorMS.createCycleTargetBtn(a1.frameBox)

        shared.trackedTarget = nil
        shared.isTracking = false
        local u99 = nil

        local function publishTarget(a1) -- Line: 219; upvalues: u99 (ref), a2 (val)
            if a1 == u99 then
                return
            end

            u99 = a1
            local RadarTrackTarget = game.ReplicatedStorage:FindFirstChild("RadarTrackTarget")

            if RadarTrackTarget then
                RadarTrackTarget:FireServer(a2, a1)
            end
        end

        local function destroyTrackGuis(a1, a2_2, a3, a4) -- Line: 226; upvalues: u79 (ref), u99 (ref), a2 (val)
            local HullNode, TrAttach

            if a3 then
                a3:Disconnect()
            end

            u79 = false
            shared.isTracking = false
            shared.trackedTarget = nil

            if u99 ~= nil then
                u99 = nil
                local RadarTrackTarget = game.ReplicatedStorage:FindFirstChild("RadarTrackTarget")

                if RadarTrackTarget then
                    RadarTrackTarget:FireServer(a2, nil)
                end
            end

            if a1 and a1.Parent then
                a1:Destroy()
            end

            if a2_2 and a2_2.Parent then
                a2_2:Destroy()
            end

            if a4 and a4.Parent then
                a4:Destroy()
            end

            local _next = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k, v in _next, Children, Children_2 do
                HullNode = v:FindFirstChild("HullNode")

                if HullNode and HullNode:FindFirstChild("TrAttach") then
                    HullNode.TrAttach:Destroy()
                end
            end

            local _next_2 = next
            local Children_3, Children_4 = workspace.Drones:GetChildren()

            for k2, i in _next_2, Children_3, Children_4 do
                TrAttach = i:FindFirstChild("TrAttach", true)

                if TrAttach then
                    TrAttach:Destroy()
                end
            end

            if a2:FindFirstChild("TrackGyro") then
                local _next_3 = next
                local Children_5, Children_6 = a2:GetChildren()

                for k3, j in _next_3, Children_5, Children_6 do
                    if j:IsA("HingeConstraint") then
                        j.ActuatorType = Enum.ActuatorType.Servo
                    end
                end
            end
        end

        local function handleTargetChassis(a1_2, a2_2)
            -- Line: 250
            -- upvalues: CollectionService (upval), RadarCore (upval), a1 (val), a2 (val), canLockTarget (upval)
            -- upvalues: u80 (ref), u81 (ref), destroyTrackGuis (val), u82 (ref), u83 (ref), u84 (ref), u85 (ref)
            -- upvalues: u79 (ref), u99 (ref), RadarDisplay (upval), u0 (upval), u46 (upval)
            local Hitbox, TopPoint, v1, v2, v3
            local u12 = a1_2:IsA("BasePart")

            if u12 then
                u12 = CollectionService:HasTag(a1_2, RadarCore.MISSILE_TAG)
            end

            local v4 = not u12 and CollectionService:HasTag(a1_2, RadarCore.DRONE_TAG)
            local u30 = a1_2:IsA("BasePart")

            if u30 then
                u30 = a1_2.Name == "Chaff"
            end

            if u12 then
                Hitbox = a1_2

                if not Hitbox then
                    if u30 then
                        Hitbox = a1_2

                        if not Hitbox then
                            if not v4 then
                                Hitbox = a1_2:FindFirstChild("HullNode")

                                if not Hitbox then
                                    if not a1_2:IsA("Model") then
                                        Hitbox = a1_2
                                    else
                                        Hitbox = a1_2.PrimaryPart

                                        if not Hitbox then
                                            Hitbox = a1_2
                                        end
                                    end
                                end
                            else
                                Hitbox = a1_2:FindFirstChild("Hitbox", true)

                                if not Hitbox then
                                    if not a1_2:IsA("Model") then
                                        Hitbox = a1_2

                                        if not Hitbox then
                                            Hitbox = a1_2:FindFirstChild("HullNode")

                                            if not Hitbox then
                                                if not a1_2:IsA("Model") then
                                                    Hitbox = a1_2
                                                else
                                                    Hitbox = a1_2.PrimaryPart

                                                    if not Hitbox then
                                                        Hitbox = a1_2
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        Hitbox = a1_2.PrimaryPart

                                        if not Hitbox then
                                            Hitbox = a1_2

                                            if not Hitbox then
                                                Hitbox = a1_2:FindFirstChild("HullNode")

                                                if not Hitbox then
                                                    if not a1_2:IsA("Model") then
                                                        Hitbox = a1_2
                                                    else
                                                        Hitbox = a1_2.PrimaryPart

                                                        if not Hitbox then
                                                            Hitbox = a1_2
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    elseif not v4 then
                        Hitbox = a1_2:FindFirstChild("HullNode")

                        if not Hitbox then
                            if not a1_2:IsA("Model") then
                                Hitbox = a1_2
                            else
                                Hitbox = a1_2.PrimaryPart

                                if not Hitbox then
                                    Hitbox = a1_2
                                end
                            end
                        end
                    else
                        Hitbox = a1_2:FindFirstChild("Hitbox", true)

                        if not Hitbox then
                            if not a1_2:IsA("Model") then
                                Hitbox = a1_2

                                if not Hitbox then
                                    Hitbox = a1_2:FindFirstChild("HullNode")

                                    if not Hitbox then
                                        if not a1_2:IsA("Model") then
                                            Hitbox = a1_2
                                        else
                                            Hitbox = a1_2.PrimaryPart

                                            if not Hitbox then
                                                Hitbox = a1_2
                                            end
                                        end
                                    end
                                end
                            else
                                Hitbox = a1_2.PrimaryPart

                                if not Hitbox then
                                    Hitbox = a1_2

                                    if not Hitbox then
                                        Hitbox = a1_2:FindFirstChild("HullNode")

                                        if not Hitbox then
                                            if not a1_2:IsA("Model") then
                                                Hitbox = a1_2
                                            else
                                                Hitbox = a1_2.PrimaryPart

                                                if not Hitbox then
                                                    Hitbox = a1_2
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            elseif u30 then
                Hitbox = a1_2

                if not Hitbox then
                    if not v4 then
                        Hitbox = a1_2:FindFirstChild("HullNode")

                        if not Hitbox then
                            if not a1_2:IsA("Model") then
                                Hitbox = a1_2
                            else
                                Hitbox = a1_2.PrimaryPart

                                if not Hitbox then
                                    Hitbox = a1_2
                                end
                            end
                        end
                    else
                        Hitbox = a1_2:FindFirstChild("Hitbox", true)

                        if not Hitbox then
                            if not a1_2:IsA("Model") then
                                Hitbox = a1_2

                                if not Hitbox then
                                    Hitbox = a1_2:FindFirstChild("HullNode")

                                    if not Hitbox then
                                        if not a1_2:IsA("Model") then
                                            Hitbox = a1_2
                                        else
                                            Hitbox = a1_2.PrimaryPart

                                            if not Hitbox then
                                                Hitbox = a1_2
                                            end
                                        end
                                    end
                                end
                            else
                                Hitbox = a1_2.PrimaryPart

                                if not Hitbox then
                                    Hitbox = a1_2

                                    if not Hitbox then
                                        Hitbox = a1_2:FindFirstChild("HullNode")

                                        if not Hitbox then
                                            if not a1_2:IsA("Model") then
                                                Hitbox = a1_2
                                            else
                                                Hitbox = a1_2.PrimaryPart

                                                if not Hitbox then
                                                    Hitbox = a1_2
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            elseif not v4 then
                Hitbox = a1_2:FindFirstChild("HullNode")

                if not Hitbox then
                    if not a1_2:IsA("Model") then
                        Hitbox = a1_2
                    else
                        Hitbox = a1_2.PrimaryPart

                        if not Hitbox then
                            Hitbox = a1_2
                        end
                    end
                end
            else
                Hitbox = a1_2:FindFirstChild("Hitbox", true)

                if not Hitbox then
                    if not a1_2:IsA("Model") then
                        Hitbox = a1_2

                        if not Hitbox then
                            Hitbox = a1_2:FindFirstChild("HullNode")

                            if not Hitbox then
                                if not a1_2:IsA("Model") then
                                    Hitbox = a1_2
                                else
                                    Hitbox = a1_2.PrimaryPart

                                    if not Hitbox then
                                        Hitbox = a1_2
                                    end
                                end
                            end
                        end
                    else
                        Hitbox = a1_2.PrimaryPart

                        if not Hitbox then
                            Hitbox = a1_2

                            if not Hitbox then
                                Hitbox = a1_2:FindFirstChild("HullNode")

                                if not Hitbox then
                                    if not a1_2:IsA("Model") then
                                        Hitbox = a1_2
                                    else
                                        Hitbox = a1_2.PrimaryPart

                                        if not Hitbox then
                                            Hitbox = a1_2
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end

            if u12 then
                TopPoint = a1_2

                if not TopPoint then
                    if not u30 then
                        TopPoint = a1_2:FindFirstChild("TopPoint", true)

                        if not TopPoint then
                            TopPoint = Hitbox
                        end
                    else
                        TopPoint = a1_2

                        if not TopPoint then
                            TopPoint = a1_2:FindFirstChild("TopPoint", true)

                            if not TopPoint then
                                TopPoint = Hitbox
                            end
                        end
                    end
                end
            elseif not u30 then
                TopPoint = a1_2:FindFirstChild("TopPoint", true)

                if not TopPoint then
                    TopPoint = Hitbox
                end
            else
                TopPoint = a1_2

                if not TopPoint then
                    TopPoint = a1_2:FindFirstChild("TopPoint", true)

                    if not TopPoint then
                        TopPoint = Hitbox
                    end
                end
            end

            local v5 = nil
            local v6 = nil

            if not a2_2 and not u12 and not v4 and not u30 then
                v3 = TopPoint.Position + Vector3.new(0, 1.5, 0)
                v1 = Hitbox.Position + Vector3.new(0, 1.5, 0)
                v2 = {}
                local Vehicles = workspace.Vehicles
                local VehiclesSim = workspace.VehiclesSim
                local Tagged = a1.cs:GetTagged("SmokeObj")
                local v7 = unpack(Tagged)
                v2[1] = Vehicles
                v2[2] = VehiclesSim
                v2[3] = v7
                v2[4] = workspace.Drones
                v5 = select(1, a1.segmentRay(a2.Position, v3, v2, true))
                v6 = select(1, a1.segmentRay(a2.Position, v1, v2, true))
            end

            if not a2_2 and not u12 and not v4 and not u30 and v5 and v6 then
                return
            end

            if not a2_2
                and not u12
                and not v4
                and not u30
                and not canLockTarget(a2, Hitbox) then
                return
            end

            if a1.currentRadar then
                for k, v in next, a1.currentRadar.lockLines do
                    v:Destroy()
                end

                table.clear(a1.currentRadar.lockLines)
                table.clear(a1.currentRadar.lockedTargets)

                a1.currentRadar.isLocked = false
                a1.currentRadar.lockedModel = nil
                a1.currentRadar.lockedPart = nil
            end

            if u80 ~= a1_2 and u81 then
                destroyTrackGuis(u82, u83, u84, u85)
            end

            u81 = true
            u80 = a1_2
            u79 = true
            shared.isTracking = true
            shared.trackedTarget = Hitbox

            if Hitbox ~= u99 then
                u99 = Hitbox
                local RadarTrackTarget = game.ReplicatedStorage:FindFirstChild("RadarTrackTarget")

                if RadarTrackTarget then
                    RadarTrackTarget:FireServer(a2, Hitbox)
                end
            end

            if not u82 or not u82.Parent then
                local v8
                v3, v1, v2, v8 = RadarDisplay.createTrackGui(a1_2, a2, a1.chassis, u0)
                u82 = v3
                u83 = v1
                u84 = v2
                u85 = v8
            end

            if a1.currentRadar then
                a1.currentRadar._suppressStartTrack = true
                a1.currentRadar:handleBlipClick(a1_2, Hitbox)

                a1.currentRadar._suppressStartTrack = false
            end

            if a1.radarthread then
                task.cancel(a1.radarthread)

                a1.radarthread = nil
            end

            a1.radarthread = task.spawn(function()
                -- Line: 311
                -- upvalues: a2 (upval), u79 (upval), u80 (upval), a1_2 (val), a1 (upval), destroyTrackGuis (upval)
                -- upvalues: u82 (upval), u83 (upval), u84 (upval), u85 (upval), RadarCore (upval), u46 (upval)
                -- upvalues: a2_2 (val), u12 (val), u30 (val), TopPoint (val), Hitbox (val), canLockTarget (upval)
                -- upvalues: RadarDisplay (upval), u0 (upval)
                local Tagged, Vehicles, VehiclesSim, v1, v2, v3, v4, v5, v6, v7
                local v8 = 0
                local v9 = math.max(2, (math.ceil(((a2:GetAttribute("CoastTime")) or 1.5) / 0.3)))

                while u79 do
                    if not (v8 <= v9) or u80 ~= a1_2 then
                        break
                    end

                    if a1.chassis
                        and a1.chassis:IsDescendantOf(workspace)
                        and a1_2
                        and a1_2:IsDescendantOf(workspace) then
                        if not shared.isTracking or not RadarCore.radarOperational(a2, u46) then
                            destroyTrackGuis(u82, u83, u84, u85)
                            return
                        end

                        v2 = nil
                        v3 = nil

                        if not a2_2 and not u12 and not u30 then
                            v1 = {}
                            Vehicles = workspace.Vehicles
                            VehiclesSim = workspace.VehiclesSim
                            Tagged = a1.cs:GetTagged("SmokeObj")
                            v5 = unpack(Tagged)
                            v1[1] = Vehicles
                            v1[2] = VehiclesSim
                            v1[3] = v5
                            v1[4] = workspace.Drones
                            v2 = select(1, a1.segmentRay(a2.Position, TopPoint.Position, v1, true))
                            v3 = select(1, a1.segmentRay(a2.Position, Hitbox.Position, v1, true))
                        end

                        if not a2_2
                            and not u12
                            and not u30
                            and (v2 and v3
                                or not canLockTarget(a2, Hitbox) or a1.chassis:GetAttribute("Dead")) then
                            v8 = v8 + 1

                            if not (v9 < v8) then
                                task.wait(0.3)
                                continue
                            end

                            destroyTrackGuis(u82, u83, u84, u85)

                            return
                        end

                        if a1.chassis:GetAttribute("Dead") then
                            destroyTrackGuis(u82, u83, u84, u85)
                            return
                        end

                        v8 = 0

                        if not u82 or not u82.Parent then
                            v4, v5, v6, v7 = RadarDisplay.createTrackGui(a1_2, a2, a1.chassis, u0)
                            u82 = v4
                            u83 = v5
                            u84 = v6
                            u85 = v7
                        end

                        shared.trackedTarget = Hitbox
                        shared.isTracking = true

                        task.wait(0.3)
                        continue
                    end

                    destroyTrackGuis(u82, u83, u84, u85)

                    return
                end
            end)
        end

        local function hasLOS(a1_2, a2) -- Line: 357; upvalues: a1 (val)
            local v1 = a2 - a1_2
            local v2 = RaycastParams.new()
            v2.ExcludeInstances = {
                a1.chassis,
                workspace.VehiclesSim,
                workspace.Drones,
                workspace.Vehicles,
                (unpack((a1.cs:GetTagged("SmokeObj")))),
            }
            v2.IgnoreWater = true
            local v3 = workspace:Raycast(a1_2, v1, v2)
            local Instance = v3 and v3.Instance

            return not Instance or v1.Magnitude <= (Instance.Position - a1_2).Magnitude
        end

        local function checkValid()
            -- Line: 369
            -- upvalues: destroyTrackGuis (val), u82 (ref), u83 (ref), u84 (ref), u85 (ref), u78 (ref), a2 (val)
            -- upvalues: RadarCore (upval), u46 (upval), u0 (upval), CollectionService (upval), canLockTarget (upval)
            -- upvalues: handleTargetChassis (val), UserInputService (upval), GuiService (upval), hasLOS (val)
            -- upvalues: TweenService (upval), u90 (val)
            if 0.6 <= (shared.jammereffect or 0) then
                task.delay(
                    0.1,
                    function()
                        -- Line: 372
                        -- upvalues: destroyTrackGuis (upval), u82 (upval), u83 (upval), u84 (upval), u85 (upval)
                        destroyTrackGuis(u82, u83, u84, u85)
                    end
                )
            end

            if u78
                and not ((a2:GetAttribute("Health")) <= 0)
                and RadarCore.radarOperational(a2, u46) then
                local CurrentCamera, scanBucket, u58, u61, u62, u63

                if not u0._clickCandidate then
                    CurrentCamera = workspace.CurrentCamera
                    u58 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                    u61 = CurrentCamera.ViewportSize.Y / 6
                    u62 = nil
                    u63 = (1 / 0)

                    function scanBucket(a1, a2_2, a3)
                        -- Line: 396
                        -- upvalues: u0 (upval), canLockTarget (upval), a2 (upval), hasLOS (upval), CurrentCamera (val)
                        -- upvalues: u58 (val), u61 (val), u63 (ref), u62 (ref)
                        local Magnitude, v1, v2, v3
                        local _next = next
                        local v4 = nil
                        local v5, v6 = a3, a2_2

                        for k, v in _next, a1, v4 do
                            if v and v.Parent then
                                v2 = v

                                if v5 then
                                    v2 = u0._cache[k] and u0._cache[k].model or k
                                end

                                if not v6 then
                                    if hasLOS(a2.Position, v.Position) then
                                        v3, v1 = CurrentCamera:WorldToViewportPoint(v.Position)

                                        if v1 then
                                            Magnitude = Vector2.new(v3.X - u58.X, v3.Y - u58.Y).Magnitude

                                            if Magnitude < u61 and Magnitude < u63 then
                                                u63 = Magnitude
                                                u62 = v2
                                            end
                                        end
                                    end
                                elseif canLockTarget(a2, v2) and hasLOS(a2.Position, v.Position) then
                                    v3, v1 = CurrentCamera:WorldToViewportPoint(v.Position)

                                    if v1 then
                                        Magnitude = Vector2.new(v3.X - u58.X, v3.Y - u58.Y).Magnitude

                                        if Magnitude < u61 and Magnitude < u63 then
                                            u63 = Magnitude
                                            u62 = v2
                                        end
                                    end
                                end
                            end
                        end
                    end

                    scanBucket(u0._byType.vehicle, true, true)
                    scanBucket(u0._byType.drone, true, false)
                    scanBucket(u0._byType.missile, false, false)
                    scanBucket(u0._byType.chaff, false, false)

                    if u62 then
                        handleTargetChassis(u62, false)
                        return
                    end

                    destroyTrackGuis(u82, u83, u84, u85)

                    u78 = false
                    TweenService:Create(
                        u90.LoadingBar,
                        TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()

                    task.delay(
                        0.5,
                        function() -- Line: 428; upvalues: TweenService (upval), u90 (upval), u78 (upval)
                            TweenService:Create(
                                u90.LoadingBar,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                {BackgroundTransparency = 1}
                            ):Play()

                            task.wait(0.2)

                            u90.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                            u90.LoadingBar.BackgroundTransparency = 0.7
                            u78 = true
                        end
                    )

                    return
                end

                local _clickCandidate = u0._clickCandidate
                local v1 = u0._clickCandidateIsDatalink or false
                u0._clickCandidate = nil
                u0._clickCandidateIsDatalink = nil

                if not v1
                    and not CollectionService:HasTag(_clickCandidate, RadarCore.MISSILE_TAG)
                    and not canLockTarget(a2, _clickCandidate) then
                    CurrentCamera = workspace.CurrentCamera
                    u58 = (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
                    u61 = CurrentCamera.ViewportSize.Y / 6
                    u62 = nil
                    u63 = (1 / 0)

                    function scanBucket(a1, a2_2, a3)
                        -- Line: 396
                        -- upvalues: u0 (upval), canLockTarget (upval), a2 (upval), hasLOS (upval), CurrentCamera (val)
                        -- upvalues: u58 (val), u61 (val), u63 (ref), u62 (ref)
                        local Magnitude, v1, v2, v3
                        local _next = next
                        local v4 = nil
                        local v5, v6 = a3, a2_2

                        for k, v in _next, a1, v4 do
                            if v and v.Parent then
                                v2 = v

                                if v5 then
                                    v2 = u0._cache[k] and u0._cache[k].model or k
                                end

                                if not v6 then
                                    if hasLOS(a2.Position, v.Position) then
                                        v3, v1 = CurrentCamera:WorldToViewportPoint(v.Position)

                                        if v1 then
                                            Magnitude = Vector2.new(v3.X - u58.X, v3.Y - u58.Y).Magnitude

                                            if Magnitude < u61 and Magnitude < u63 then
                                                u63 = Magnitude
                                                u62 = v2
                                            end
                                        end
                                    end
                                elseif canLockTarget(a2, v2) and hasLOS(a2.Position, v.Position) then
                                    v3, v1 = CurrentCamera:WorldToViewportPoint(v.Position)

                                    if v1 then
                                        Magnitude = Vector2.new(v3.X - u58.X, v3.Y - u58.Y).Magnitude

                                        if Magnitude < u61 and Magnitude < u63 then
                                            u63 = Magnitude
                                            u62 = v2
                                        end
                                    end
                                end
                            end
                        end
                    end

                    scanBucket(u0._byType.vehicle, true, true)
                    scanBucket(u0._byType.drone, true, false)
                    scanBucket(u0._byType.missile, false, false)
                    scanBucket(u0._byType.chaff, false, false)

                    if u62 then
                        handleTargetChassis(u62, false)
                        return
                    end

                    destroyTrackGuis(u82, u83, u84, u85)

                    u78 = false
                    TweenService:Create(
                        u90.LoadingBar,
                        TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()

                    task.delay(
                        0.5,
                        function() -- Line: 428; upvalues: TweenService (upval), u90 (upval), u78 (upval)
                            TweenService:Create(
                                u90.LoadingBar,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                {BackgroundTransparency = 1}
                            ):Play()

                            task.wait(0.2)

                            u90.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                            u90.LoadingBar.BackgroundTransparency = 0.7
                            u78 = true
                        end
                    )

                    return
                end

                handleTargetChassis(_clickCandidate, v1)

                return
            end

            destroyTrackGuis(u82, u83, u84, u85)
        end

        a1._startTrack = checkValid
        _G.radarlock = checkValid
        local u106 = nil

        local function cycleLock()
            -- Line: 441
            -- upvalues: u78 (ref), a2 (val), RadarCore (upval), u46 (upval), a1 (val), canLockTarget (upval), u80 (ref)
            -- upvalues: u106 (ref), handleTargetChassis (val)
            if u78
                and not ((a2:GetAttribute("Health")) <= 0)
                and RadarCore.radarOperational(a2, u46) then
                local PrimaryPart, v1, v2
                local CurrentCamera = workspace.CurrentCamera
                local currentRadar = a1.currentRadar and a1.currentRadar.blips

                if not currentRadar then
                    return
                end

                local v3 = {}
                local v4 = {}
                local _next = next
                local v5 = nil

                for k, v in _next, currentRadar, v5 do
                    if not v4[k] and k and k.Parent then
                        if not k:IsA("Model") then
                            if canLockTarget(a2, k) then
                                PrimaryPart = k:IsA("Model") and k.PrimaryPart
                                    or k:IsA("BasePart") and k

                                if PrimaryPart then
                                    v1, v2 = CurrentCamera:WorldToViewportPoint(PrimaryPart.Position)

                                    if v2
                                        and not (v1.X < 0)
                                        and not (CurrentCamera.ViewportSize.X < v1.X)
                                        and not (v1.Y < 0)
                                        and not (CurrentCamera.ViewportSize.Y < v1.Y) then
                                        v4[k] = true
                                        table.insert(
                                            v3,
                                            {model = k, x = v1.X}
                                        )
                                    end
                                end
                            end
                        elseif not k:GetAttribute("Dead") and canLockTarget(a2, k) then
                            PrimaryPart = k:IsA("Model") and k.PrimaryPart
                                or k:IsA("BasePart") and k

                            if PrimaryPart then
                                v1, v2 = CurrentCamera:WorldToViewportPoint(PrimaryPart.Position)

                                if v2
                                    and not (v1.X < 0)
                                    and not (CurrentCamera.ViewportSize.X < v1.X)
                                    and not (v1.Y < 0)
                                    and not (CurrentCamera.ViewportSize.Y < v1.Y) then
                                    v4[k] = true
                                    table.insert(
                                        v3,
                                        {model = k, x = v1.X}
                                    )
                                end
                            end
                        end
                    end
                end

                if #v3 == 0 then
                    return
                end

                table.sort(
                    v3,
                    function(a1, a2) -- Line: 469
                        return a1.x < a2.x
                    end
                )

                local x = nil

                if u80 then
                    for i, i2 in ipairs(v3) do
                        if i2.model == u80 then
                            x = i2.x
                            break
                        end
                    end
                end

                local v6 = x or u106
                local v7 = nil

                if v6 then
                    for i3, j in ipairs(v3) do
                        if v6 < j.x then
                            v7 = j
                            break
                        end
                    end
                end

                v7 = v7 or v3[1]
                u106 = v7.x

                handleTargetChassis(v7.model, false)
            end
        end

        _G.cycleradarlock = cycleLock

        if a1.chassis then
            a1.chassis.Destroying:Once(function() -- Line: 494; upvalues: checkValid (val), cycleLock (val), a1 (val)
                if _G.radarlock == checkValid then
                    _G.radarlock = nil
                end

                if _G.cycleradarlock == cycleLock then
                    _G.cycleradarlock = nil
                end

                a1._startTrack = nil
            end)
        end
    end

    local u123 = a2:GetAttribute("Search") == true
    local u130 = a2:GetAttribute("Track") == true

    if u123 or u130 then
        local chassis = a1.chassis

        if chassis then
            task.spawn(function()
                -- Line: 508
                -- upvalues: a2 (val), chassis (val), u130 (val), u123 (val), RadarCore (upval), u46 (upval)
                local v1
                local RadarActive = game.ReplicatedStorage:WaitForChild("RadarActive", 10)

                if not RadarActive then
                    return
                end

                local v2 = nil

                while a2.Parent do
                    if not chassis.Parent then
                        break
                    end

                    v1 = false

                    if 0 < (a2:GetAttribute("Health") or 0) then
                        if not u130 then
                            if u123 and RadarCore.radarOperational(a2, u46) then
                                v1 = true
                            end
                        elseif shared.isTracking == true
                            or u123 and RadarCore.radarOperational(a2, u46) then
                            v1 = true
                        end
                    end

                    if v1 ~= v2 then
                        v2 = v1
                        RadarActive:FireServer(a2, v1)
                    end

                    task.wait(0.25)
                end

                if v2 and a2.Parent then
                    RadarActive:FireServer(a2, false)
                end
            end)
        end
    end
end

function u0.switchRadarType(a1, a2, a3) -- Line: 536; upvalues: u0 (val)
    if a1.currentRadar then
        a1.currentRadar:destroy()

        a1.currentRadar = nil
    end

    local BScope = not (a3 ~= "BScope") and require(script.Displays.BScope)
        or require(script.Displays.PPI)
    a1.currentRadar = BScope.new(a2, a1, u0)

    a1.currentRadar:initialize()
end

return u0