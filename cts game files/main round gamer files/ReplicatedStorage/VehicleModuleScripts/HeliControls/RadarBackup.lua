-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.RadarBackup
-- Decompile time: 161.05 ms

local u0 = {}
game:GetService("RunService")

local TweenService = game:GetService("TweenService")
game:GetService("UserInputService")

function u0.init(a1, a2) -- Line: 7; upvalues: u0 (val), TweenService (val)
    u0.searchMS = require(game.ReplicatedStorage.VehicleModuleScripts.src)
    u0.range = a2:GetAttribute("Range") * 3570
    local RCSRadarModule = require(game.ReplicatedStorage.VehicleModuleScripts.TurretControls.Radar.RCSRadarModule)
    local u23 = {
        front = 20,
        side = 30,
        rear = 30,
        top = 30,
        p = 4,
    }
    u0._clickCandidate = nil
    shared.RCSOn = true

    function u0.debug(a1, a2, a3) -- Line: 18
    end

    local function getCFAndPos(a1) -- Line: 22
        if not a1 then
            return
        end

        if a1:IsA("BasePart") then
            return a1.CFrame, a1.Position
        end

        if not a1:IsA("Model") then
            return
        end

        local HullNode = a1:FindFirstChild("HullNode")
            or a1.PrimaryPart or a1:FindFirstChildWhichIsA("BasePart", true)

        return HullNode and HullNode.CFrame, HullNode and HullNode.Position
    end

    local function getRCSParams(a1) -- Line: 31; upvalues: u23 (val)
        local v1

        if not a1 then
            return u23
        end

        local v2 = nil

        if not a1:IsA("BasePart") then
            if a1:IsA("Model") then
                local Hitbox = a1:FindFirstChild("Hitbox", true)

                if not Hitbox then
                    local Hull = a1:FindFirstChild("Hull")

                    if Hull then
                        v2 = Hull:FindFirstChild("Bounding Box", true)
                    end

                    if not v2 then
                        local Fuselage = a1:FindFirstChild("Fuselage")

                        if Fuselage and Fuselage:IsA("Folder") then
                            v2 = Fuselage:FindFirstChild("Bounding Box", true)
                        end
                    end

                    if not v2 then
                        v2 = a1:FindFirstChild("Bounding Box", true)
                    end
                else
                    v2 = Hitbox
                end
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
            return u23
        end

        v1 = {p = 1}
        local Attribute = v2:GetAttribute("RCSFront") or u23.front
        v1.front = Attribute
        local Attribute_2 = v2:GetAttribute("RCSSide") or u23.side
        v1.side = Attribute_2
        local Attribute_3 = v2:GetAttribute("RCSRear") or u23.rear
        v1.rear = Attribute_3
        local Attribute_4 = v2:GetAttribute("RCSTop") or u23.top
        v1.top = Attribute_4

        return v1
    end

    local function calculateCombinedRCS(a1, a2) -- Line: 78; upvalues: getRCSParams (val), RCSRadarModule (val)
        local v1

        if not a1 then
            return 0
        end

        if a1:IsA("BasePart") then
            return RCSRadarModule.rcs(a1.CFrame, a2, (getRCSParams(a1)))
        end

        if not a1:IsA("Model") then
            return 0
        end

        local v2 = 0
        local Hull = a1:FindFirstChild("Hull")

        if Hull then
            local v3 = Hull:FindFirstChild("Bounding Box", true)

            if v3 and v3:IsA("BasePart") then
                v2 = v2 + RCSRadarModule.rcs(v3.CFrame, a2, (getRCSParams(v3)))
            end
        end

        local Turret = a1:FindFirstChild("Turret")

        if Turret then
            for i, v in ipairs(Turret:GetDescendants()) do
                if v.Name == "Turret" and v:IsA("Model") and v:FindFirstChild("Bounding Box") then
                    v1 = v:FindFirstChild("Bounding Box")

                    if not v1:IsA("BasePart") then
                        break
                    end

                    v2 = v2 + RCSRadarModule.rcs(v1.CFrame, a2, (getRCSParams(v1)))
                    break
                end
            end
        end

        local Fuselage = a1:FindFirstChild("Fuselage")

        if Fuselage and Fuselage:IsA("Folder") then
            for i2, i3 in ipairs(Fuselage:GetDescendants()) do
                if i3.Name == "Bounding Box" and i3:IsA("BasePart") then
                    v1 = getRCSParams(i3)
                    v2 = v2 + RCSRadarModule.rcs(i3.CFrame, a2, v1)
                end
            end
        end

        return v2
    end

    local function canLockTarget(a1)
        -- Line: 126
        -- upvalues: getCFAndPos (val), a2 (val), calculateCombinedRCS (val), RCSRadarModule (val), u0 (upval)
        local v1
        local v2, v3 = getCFAndPos(a1)

        if not v2 then
            return false
        end

        v2 = ((math.max(a2:GetAttribute("Health"), 0)) / a2:GetAttribute("TotalHealth")) ^ 2
        local v4 = calculateCombinedRCS(a1, a2.Position)
        local v5 = shared.RCSOn and RCSRadarModule.rangeScale(v4, 10, 1, 0.0001) or 1
        v4 = u0.range * v2 * v5
        local Magnitude = (v3 - a2.Position).Magnitude
        local v6 = a2:GetAttribute("HzAngle") or 360
        _, v1 = (CFrame.new(a2.Position, a2.Position + a2.CFrame.LookVector)):ToObjectSpace((CFrame.new(a2.Position, v3))):ToOrientation()
        local v7 = math.deg(v1)

        u0.debug(v7, v4, v5)

        local v8 = false

        if Magnitude <= v4 then
            v8 = (math.abs(v7)) <= v6 / 2
        end

        return v8
    end

    local VehicleModuleScripts = game.ReplicatedStorage.VehicleModuleScripts
    u0.getCFAndPos = getCFAndPos
    u0.canLockTarget = canLockTarget
    u0.getRCSParams = getRCSParams
    u0.calculateCombinedRCS = calculateCombinedRCS
    u0.RCS = RCSRadarModule
    u0.RCS_PARAMS = u23
    local v1 = u0
    local v2 = u0
    u0.REF_SIGMA = 10
    v1.ALPHA = 1
    v2.MIN_SCALE = 0.0001

    if a2:GetAttribute("Search") == true then
        task.defer(function() -- Line: 155; upvalues: a2 (val), VehicleModuleScripts (val), u0 (upval), a1 (val)
            task.wait(2)

            local v1 = a2:GetAttribute("RadarType") or "PPI"
            local v2 = if v1 == "PPI" then
                require(VehicleModuleScripts.src.PPI.PPI)
            else
                if v1 ~= "BScope" then
                    require(VehicleModuleScripts.src.PPI.PPI)
                else
                    require(VehicleModuleScripts.src.B_Scope.B_Scope)
            u0.radarmodule = v2
            a1.currentRadar = v2.new(a2, a1, u0)

            a1.currentRadar:initialize()

            table.insert(
                shared.turretConns,
                {
                    Disconnect = function() -- Line: 176; upvalues: a1 (upval)
                        if a1.currentRadar then
                            a1.currentRadar:destroy()

                            a1.currentRadar = nil
                        end
                    end,
                }
            )
        end)
    end

    if a2:GetAttribute("Track") == true then
        local checkValid
        local u61 = true
        local u62 = false
        local u63 = nil
        local u64 = false
        local u65 = nil
        local u66 = nil
        local u67 = nil
        local u72 = a1.guiCreatorMS.createTrackBtn(a1.frameBox)
        shared.trackedTarget = nil
        shared.isTracking = false
        local u77 = false
        local u78 = false

        local function destroyTrackGuis(a1, a2_2, a3, a4)
            -- Line: 198
            -- upvalues: u78 (ref), u62 (ref), u77 (ref), a2 (val)
            if a3 then
                a3:Disconnect()
            end

            if not u78 then
                u62 = false
                shared.isTracking = false
                shared.trackedTarget = nil
                u77 = false
            end

            if a1 then
                a1:Destroy()
            end

            if a2_2 then
                a2_2:Destroy()
            end

            local _next = next
            local Children, Children_2 = workspace.Vehicles:GetChildren()

            for k, v in _next, Children, Children_2 do
                if v:FindFirstChild("HullNode") and v.HullNode:FindFirstChild("TrAttach") then
                    v.HullNode.TrAttach:Destroy()
                end
            end

            local _next_2 = next
            local Children_3, Children_4 = workspace.Drones:GetChildren()

            for k2, i in _next_2, Children_3, Children_4 do
                if i:FindFirstChild("TrAttach", true) then
                    i:FindFirstChild("TrAttach", true):Destroy()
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

        local u80 = 0

        function checkValid()
            -- Line: 231
            -- upvalues: u80 (ref), u61 (ref), a2 (val), a1 (val), checkValid (val), u0 (upval), canLockTarget (val)
            -- upvalues: u62 (ref), u77 (ref), u63 (ref), u64 (ref), u78 (ref), destroyTrackGuis (val), u65 (ref)
            -- upvalues: u66 (ref), u67 (ref), TweenService (upval), u72 (val)
            u80 = 0

            if shared.jammereffect and 0.2 < shared.jammereffect then
                return false
            end

            if u61 and 0 < (a2:GetAttribute("Health")) then
                local Hitbox, HullNode, Position, Position_4, hasLineOfSight, v1, v2, v3, v4, v5
                a1._startTrack = checkValid
                local v6 = u0.range / 30
                local v7 = nil
                local v8 = nil
                local u253 = {}
                local CurrentCamera = workspace.CurrentCamera

                local function checkTankProximity(a1_2, a2) -- Line: 244; upvalues: a1 (upval), u253 (val)
                    local v1

                    for k, v in pairs(workspace.Vehicles:GetChildren()) do
                        if v ~= a1.chassis then
                            v1 = a1.findPerpendicularPoint(a1_2, a2, v.HullNode.Position)

                            if (v.HullNode.Position - v1).Magnitude <= 17.849999999999998
                                and not table.find(u253, v) then
                                table.insert(u253, v)
                            end
                        end
                    end

                    for k2, i in pairs(workspace.Drones:GetChildren()) do
                        v1 = a1.findPerpendicularPoint(a1_2, a2, i.PrimaryPart.Position)

                        if (i.PrimaryPart.Position - v1).Magnitude <= 71.39999999999999
                            and not table.find(u253, i) then
                            table.insert(u253, i)
                        end
                    end
                end

                local v9 = RaycastParams.new()

                for i = 1, 30 do
                    v1 = CurrentCamera:ViewportPointToRay(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
                    Position = v7 or CurrentCamera.CFrame.Position
                    v2 = v1.Direction * v6
                    v9.ExcludeInstances = {
                        a1.chassis,
                        workspace.VehiclesSim,
                        (unpack((a1.cs:GetTagged("SmokeObj")))),
                    }
                    v1 = workspace:Raycast(Position, v2, v9)
                    v8 = v1 and v1.Instance
                    v3 = v1 and v1.Position or Position + v2

                    checkTankProximity(v7 or a2.Position, v3)

                    if v8 then
                        break
                    end

                    v7 = v3
                end

                local function handleTargetChassis(a1_2, a2_2)
                    -- Line: 274
                    -- upvalues: a1 (upval), a2 (upval), canLockTarget (upval), u62 (upval), u77 (upval), u63 (upval)
                    -- upvalues: u64 (upval), u78 (upval), destroyTrackGuis (upval), u65 (upval), u66 (upval)
                    -- upvalues: u67 (upval), u0 (upval), u80 (upval)
                    local TopPoint = a1_2:FindFirstChild("TopPoint", true)

                    if not TopPoint then
                        if not a1_2:IsA("Model") then
                            TopPoint = a1_2
                        else
                            TopPoint = a1_2.PrimaryPart

                            if not TopPoint then
                                TopPoint = a1_2
                            end
                        end
                    end

                    local HullNode = a1_2:FindFirstChild("HullNode")

                    if not HullNode then
                        if not a1_2:IsA("Model") then
                            HullNode = a1_2
                        else
                            HullNode = a1_2.PrimaryPart

                            if not HullNode then
                                HullNode = a1_2
                            end
                        end
                    end

                    local v1 = nil
                    local v2 = nil

                    if not a2_2 then
                        local _select = select
                        local segmentRay = a1.segmentRay
                        local Position = a2.Position
                        local Position_2 = TopPoint.Position
                        local v3 = {}
                        local Vehicles = workspace.Vehicles
                        local VehiclesSim = workspace.VehiclesSim
                        local Tagged = a1.cs:GetTagged("SmokeObj")
                        local v4 = unpack(Tagged)
                        v3[1] = Vehicles
                        v3[2] = VehiclesSim
                        v3[3] = v4
                        v3[4] = workspace.Drones
                        v1 = _select(1, segmentRay(Position, Position_2, v3, true))
                        local _select_2 = select
                        local segmentRay_2 = a1.segmentRay
                        local Position_3 = a2.Position
                        local Position_4 = HullNode.Position
                        v3 = {}
                        local Vehicles_2 = workspace.Vehicles
                        local VehiclesSim_2 = workspace.VehiclesSim
                        local Tagged_2 = a1.cs:GetTagged("SmokeObj")
                        v4 = unpack(Tagged_2)
                        v3[1] = Vehicles_2
                        v3[2] = VehiclesSim_2
                        v3[3] = v4
                        v3[4] = workspace.Drones
                        v2 = _select_2(1, segmentRay_2(Position_3, Position_4, v3, true))
                    end

                    if a2_2 or not v1 or not v2 then
                        if a2_2 or canLockTarget(a1_2) then
                            u62 = true
                            shared.isTracking = true
                            u77 = a2_2 or false

                            if u63 ~= a1_2 and u64 == true then
                                u78 = true
                                destroyTrackGuis(u65, u66, u67, 1)

                                u78 = false
                            end

                            u64 = true
                            u63 = a1_2

                            if u0.radarmodule then
                                u0.radarmodule.lockedTarget = a1_2
                            end

                            shared.trackedTarget = HullNode or TopPoint
                        end
                    end

                    if a1.radarthread then
                        task.cancel(a1.radarthread)

                        a1.radarthread = nil
                    end

                    a1.radarthread = task.spawn(function()
                        -- Line: 311
                        -- upvalues: a1_2 (val), u62 (upval), u80 (upval), u63 (upval), a1 (upval), u77 (upval)
                        -- upvalues: destroyTrackGuis (upval), u65 (upval), u66 (upval), u67 (upval), a2 (upval)
                        -- upvalues: TopPoint (val), HullNode (val), canLockTarget (upval), u0 (upval)
                        local Position, Position_2, Position_3, Position_4, Tagged, Tagged_2, Vehicles, VehiclesSim,
                            VehiclesSim_2, Vehicles_2, _select, _select_2, _shared, segmentRay, segmentRay_2, v1, v2,
                            v3, v4, v5, v6, v7

                        while u62 do
                            if not (u80 <= 2) or u63 ~= a1_2 then
                                break
                            end

                            if a1.chassis
                                and a1.chassis:IsDescendantOf(workspace)
                                and a1_2
                                and a1_2:IsDescendantOf(workspace) then
                                if not shared.isTracking then
                                    u62 = false
                                    shared.trackedTarget = nil
                                    u77 = false

                                    destroyTrackGuis(u65, u66, u67, "external_stop")

                                    return
                                end

                                v1 = nil
                                v3 = nil

                                if not u77 then
                                    _select = select
                                    segmentRay = a1.segmentRay
                                    Position = a2.Position
                                    Position_2 = TopPoint.Position
                                    v7 = {}
                                    Vehicles = workspace.Vehicles
                                    VehiclesSim = workspace.VehiclesSim
                                    Tagged = a1.cs:GetTagged("SmokeObj")
                                    v2 = unpack(Tagged)
                                    v7[1] = Vehicles
                                    v7[2] = VehiclesSim
                                    v7[3] = v2
                                    v7[4] = workspace.Drones
                                    v1 = _select(1, segmentRay(Position, Position_2, v7, true))
                                    _select_2 = select
                                    segmentRay_2 = a1.segmentRay
                                    Position_3 = a2.Position
                                    Position_4 = HullNode.Position
                                    v7 = {}
                                    Vehicles_2 = workspace.Vehicles
                                    VehiclesSim_2 = workspace.VehiclesSim
                                    Tagged_2 = a1.cs:GetTagged("SmokeObj")
                                    v2 = unpack(Tagged_2)
                                    v7[1] = Vehicles_2
                                    v7[2] = VehiclesSim_2
                                    v7[3] = v2
                                    v7[4] = workspace.Drones
                                    v3 = _select_2(1, segmentRay_2(Position_3, Position_4, v7, true))
                                end

                                if u77 then
                                    if u77 and a1.chassis:GetAttribute("Dead") == true then
                                        u62 = false
                                        shared.isTracking = false
                                        shared.trackedTarget = nil
                                        u77 = false

                                        destroyTrackGuis(u65, u66, u67, "datalink_dead")

                                        return
                                    end

                                    u80 = 0
                                    u63 = a1_2

                                    if not u65 or not u65.Parent then
                                        v4, v5, v6 = u0.searchMS.createTrackGui(a1_2, a2, a1.chassis, u0)
                                        u65 = v4
                                        u66 = v5
                                        u67 = v6
                                    end

                                    _shared = shared
                                    _shared.trackedTarget = HullNode or TopPoint
                                    shared.isTracking = true

                                    task.wait(0.3)
                                    continue
                                end

                                if v1 and v3 then
                                    u80 = u80 + 1

                                    if not (u80 > 2) then
                                        task.wait(0.3)
                                        continue
                                    end

                                    u62 = false
                                    shared.isTracking = false
                                    shared.trackedTarget = nil
                                    u77 = false

                                    destroyTrackGuis(u65, u66, u67, 3)

                                    return
                                end

                                if canLockTarget(a1_2) and a1.chassis:GetAttribute("Dead") ~= true then
                                    if u77 and a1.chassis:GetAttribute("Dead") == true then
                                        u62 = false
                                        shared.isTracking = false
                                        shared.trackedTarget = nil
                                        u77 = false

                                        destroyTrackGuis(u65, u66, u67, "datalink_dead")

                                        return
                                    end

                                    u80 = 0
                                    u63 = a1_2

                                    if not u65 or not u65.Parent then
                                        v4, v5, v6 = u0.searchMS.createTrackGui(a1_2, a2, a1.chassis, u0)
                                        u65 = v4
                                        u66 = v5
                                        u67 = v6
                                    end

                                    _shared = shared
                                    _shared.trackedTarget = HullNode or TopPoint
                                    shared.isTracking = true

                                    task.wait(0.3)
                                    continue
                                end

                                u80 = u80 + 1

                                if not (u80 > 2) then
                                    task.wait(0.3)
                                    continue
                                end

                                u62 = false
                                shared.isTracking = false
                                shared.trackedTarget = nil
                                u77 = false

                                destroyTrackGuis(u65, u66, u67, 3)

                                return
                            end

                            u62 = false
                            shared.isTracking = false
                            shared.trackedTarget = nil
                            u77 = false

                            destroyTrackGuis(u65, u66, u67, 2)

                            return
                        end
                    end)
                end

                if not u0._clickCandidate then
                    if v8 then
                        if not v8:IsDescendantOf(workspace.Vehicles)
                            and not v8:IsDescendantOf(workspace.Drones) then
                            if not u253[1] then
                                destroyTrackGuis(u65, u66, u67, 4)

                                u61 = false
                                TweenService:Create(
                                    u72.LoadingBar,
                                    TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                                    {Size = UDim2.new(1, 0, 1, 0)}
                                ):Play()

                                task.delay(
                                    0.5,
                                    function() -- Line: 415; upvalues: TweenService (upval), u72 (upval), u61 (upval)
                                        TweenService:Create(
                                            u72.LoadingBar,
                                            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                            {BackgroundTransparency = 1}
                                        ):Play()

                                        task.wait(0.2)

                                        u72.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                                        u72.LoadingBar.BackgroundTransparency = 0.7
                                        u61 = true
                                    end
                                )

                                return
                            end

                            v4 = u253[1]

                            if v4:IsDescendantOf(workspace.Drones) then
                                v5 = v4:IsA("Model") and v4 or v4:FindFirstAncestorOfClass("Model")
                                Hitbox = v5 and v5:FindFirstChild("Hitbox", true)

                                if Hitbox
                                    and Hitbox:IsA("BasePart")
                                    and canLockTarget(Hitbox)
                                    and a1.hasLineOfSight(CurrentCamera.CFrame.Position, Hitbox) then
                                    handleTargetChassis(Hitbox, false)
                                    return
                                end

                                return
                            end

                            if not canLockTarget(v4) then
                                return
                            end

                            hasLineOfSight = a1.hasLineOfSight
                            Position_4 = CurrentCamera.CFrame.Position
                            HullNode = v4:FindFirstChild("HullNode") and v4.HullNode
                                or v4.PrimaryPart

                            if not hasLineOfSight(Position_4, HullNode)
                                and not a1.hasLineOfSight(CurrentCamera.CFrame.Position, v4:FindFirstChild("TopPoint", true)) then
                                return
                            end

                            handleTargetChassis(v4, false)

                            return
                        end

                        if not v8:IsDescendantOf(workspace.Drones) then
                            v4 = workspace.Vehicles:FindFirstChild("Chassis" .. (v8:GetAttribute("Owner")))

                            if v4 and canLockTarget(v4) then
                                handleTargetChassis(v4, false)
                                return
                            end

                            return
                        end

                        v7 = v8:FindFirstAncestorOfClass("Model")
                        v6 = v7 and v7:FindFirstChild("Hitbox", true)

                        if v6 and v6:IsA("BasePart") and canLockTarget(v6) then
                            handleTargetChassis(v6, false)
                            return
                        end

                        return
                    end

                    if u253[1] then
                        v4 = u253[1]

                        if v4:IsDescendantOf(workspace.Drones) then
                            v5 = v4:IsA("Model") and v4 or v4:FindFirstAncestorOfClass("Model")
                            Hitbox = v5 and v5:FindFirstChild("Hitbox", true)

                            if Hitbox
                                and Hitbox:IsA("BasePart")
                                and canLockTarget(Hitbox)
                                and a1.hasLineOfSight(CurrentCamera.CFrame.Position, Hitbox) then
                                handleTargetChassis(Hitbox, false)
                                return
                            end

                            return
                        end

                        if not canLockTarget(v4) then
                            return
                        end

                        hasLineOfSight = a1.hasLineOfSight
                        Position_4 = CurrentCamera.CFrame.Position
                        HullNode = v4:FindFirstChild("HullNode") and v4.HullNode or v4.PrimaryPart

                        if not hasLineOfSight(Position_4, HullNode)
                            and not a1.hasLineOfSight(CurrentCamera.CFrame.Position, v4:FindFirstChild("TopPoint", true)) then
                            return
                        end

                        handleTargetChassis(v4, false)

                        return
                    end

                    destroyTrackGuis(u65, u66, u67, 4)

                    u61 = false
                    TweenService:Create(
                        u72.LoadingBar,
                        TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()

                    task.delay(
                        0.5,
                        function() -- Line: 415; upvalues: TweenService (upval), u72 (upval), u61 (upval)
                            TweenService:Create(
                                u72.LoadingBar,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                {BackgroundTransparency = 1}
                            ):Play()

                            task.wait(0.2)

                            u72.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                            u72.LoadingBar.BackgroundTransparency = 0.7
                            u61 = true
                        end
                    )

                    return
                end

                local _clickCandidate = u0._clickCandidate
                v3 = u0._clickCandidateIsDatalink or false
                u0._clickCandidate = nil

                if not v3 and not canLockTarget(_clickCandidate) then
                    if not v8 then
                        if u253[1] then
                            v4 = u253[1]

                            if v4:IsDescendantOf(workspace.Drones) then
                                v5 = v4:IsA("Model") and v4 or v4:FindFirstAncestorOfClass("Model")
                                Hitbox = v5 and v5:FindFirstChild("Hitbox", true)

                                if Hitbox
                                    and Hitbox:IsA("BasePart")
                                    and canLockTarget(Hitbox)
                                    and a1.hasLineOfSight(CurrentCamera.CFrame.Position, Hitbox) then
                                    handleTargetChassis(Hitbox, false)
                                    return
                                end

                                return
                            end

                            if not canLockTarget(v4) then
                                return
                            end

                            hasLineOfSight = a1.hasLineOfSight
                            Position_4 = CurrentCamera.CFrame.Position
                            HullNode = v4:FindFirstChild("HullNode") and v4.HullNode
                                or v4.PrimaryPart

                            if not hasLineOfSight(Position_4, HullNode)
                                and not a1.hasLineOfSight(CurrentCamera.CFrame.Position, v4:FindFirstChild("TopPoint", true)) then
                                return
                            end

                            handleTargetChassis(v4, false)

                            return
                        end

                        destroyTrackGuis(u65, u66, u67, 4)

                        u61 = false
                        TweenService:Create(
                            u72.LoadingBar,
                            TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                            {Size = UDim2.new(1, 0, 1, 0)}
                        ):Play()

                        task.delay(
                            0.5,
                            function() -- Line: 415; upvalues: TweenService (upval), u72 (upval), u61 (upval)
                                TweenService:Create(
                                    u72.LoadingBar,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                    {BackgroundTransparency = 1}
                                ):Play()

                                task.wait(0.2)

                                u72.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                                u72.LoadingBar.BackgroundTransparency = 0.7
                                u61 = true
                            end
                        )

                        return
                    end

                    if not v8:IsDescendantOf(workspace.Vehicles)
                        and not v8:IsDescendantOf(workspace.Drones) then
                        if not u253[1] then
                            destroyTrackGuis(u65, u66, u67, 4)

                            u61 = false
                            TweenService:Create(
                                u72.LoadingBar,
                                TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                                {Size = UDim2.new(1, 0, 1, 0)}
                            ):Play()

                            task.delay(
                                0.5,
                                function() -- Line: 415; upvalues: TweenService (upval), u72 (upval), u61 (upval)
                                    TweenService:Create(
                                        u72.LoadingBar,
                                        TweenInfo.new(0.2, Enum.EasingStyle.Linear),
                                        {BackgroundTransparency = 1}
                                    ):Play()

                                    task.wait(0.2)

                                    u72.LoadingBar.Size = UDim2.new(1, 0, 0, 0)
                                    u72.LoadingBar.BackgroundTransparency = 0.7
                                    u61 = true
                                end
                            )

                            return
                        end

                        v4 = u253[1]

                        if v4:IsDescendantOf(workspace.Drones) then
                            v5 = v4:IsA("Model") and v4 or v4:FindFirstAncestorOfClass("Model")
                            Hitbox = v5 and v5:FindFirstChild("Hitbox", true)

                            if Hitbox
                                and Hitbox:IsA("BasePart")
                                and canLockTarget(Hitbox)
                                and a1.hasLineOfSight(CurrentCamera.CFrame.Position, Hitbox) then
                                handleTargetChassis(Hitbox, false)
                                return
                            end

                            return
                        end

                        if not canLockTarget(v4) then
                            return
                        end

                        hasLineOfSight = a1.hasLineOfSight
                        Position_4 = CurrentCamera.CFrame.Position
                        HullNode = v4:FindFirstChild("HullNode") and v4.HullNode or v4.PrimaryPart

                        if not hasLineOfSight(Position_4, HullNode)
                            and not a1.hasLineOfSight(CurrentCamera.CFrame.Position, v4:FindFirstChild("TopPoint", true)) then
                            return
                        end

                        handleTargetChassis(v4, false)

                        return
                    end

                    if not v8:IsDescendantOf(workspace.Drones) then
                        v4 = workspace.Vehicles:FindFirstChild("Chassis" .. (v8:GetAttribute("Owner")))

                        if v4 and canLockTarget(v4) then
                            handleTargetChassis(v4, false)
                            return
                        end

                        return
                    end

                    v7 = v8:FindFirstAncestorOfClass("Model")
                    v6 = v7 and v7:FindFirstChild("Hitbox", true)

                    if v6 and v6:IsA("BasePart") and canLockTarget(v6) then
                        handleTargetChassis(v6, false)
                        return
                    end

                    return
                end

                handleTargetChassis(_clickCandidate, v3)

                return
            end

            destroyTrackGuis(u65, u66, u67, 5)
        end

        a1._startTrack = checkValid
        local v3 = u72.MouseButton1Down:Connect(function() -- Line: 430; upvalues: checkValid (val)
            checkValid()
        end)

        table.insert(shared.turretConns, v3)

        local __G = _G

        function __G.radarlock() -- Line: 435; upvalues: checkValid (val)
            checkValid()
        end
    end
end

function u0.switchRadarType(a1, a2, a3) -- Line: 441; upvalues: u0 (val)
    local v1

    if a1.currentRadar then
        a1.currentRadar:destroy()

        a1.currentRadar = nil
    end

    local VehicleModuleScripts = game.ReplicatedStorage.VehicleModuleScripts

    if a3 == "PPI" then
        v1 = require(VehicleModuleScripts.src.PPI.PPI)
        u0.radarmodule = v1
        a1.currentRadar = v1.new(a2, a1, u0)

        a1.currentRadar:initialize()

        return
    end

    if a3 == "B_Scope" then
        v1 = require(VehicleModuleScripts.src.B_Scope.B_Scope)
        u0.radarmodule = v1
        a1.currentRadar = v1.new(a2, a1, u0)

        a1.currentRadar:initialize()

        return
    end

    if a3 ~= "3D" then
        warn("Unknown radar type: " .. tostring(a3))
        return
    end

    v1 = require(game.ReplicatedStorage.RadarModules.ThreeDRadar)
    u0.radarmodule = v1
    a1.currentRadar = v1.new(a2, a1, u0)

    a1.currentRadar:initialize()
end

return u0