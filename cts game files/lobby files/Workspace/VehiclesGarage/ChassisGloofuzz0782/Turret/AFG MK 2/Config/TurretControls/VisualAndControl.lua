-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.VisualAndControl
-- Decompile time: 222.95 ms

local u0 = {}
local TweenService = game:GetService("TweenService")
local FCS = require(script.Parent:WaitForChild("FCS"))
local PlaneLock = require(script.Parent:WaitForChild("PlaneLock"))
local CrewWelds = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("CrewWelds"))
local MiscMounts = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("MiscMounts"))
local u41 = OverlapParams.new()
local _shared = shared
_shared.FCSAnticipate = shared.FCSAnticipate

function u0.init(a1)
    -- Line: 14
    -- upvalues: u0 (val), PlaneLock (val), TweenService (val), CrewWelds (val), FCS (val), MiscMounts (val), u41 (val)
    local u127
    local u2 = tick()
    local v1 = u0
    u0.lastAngleHz = 0
    v1.currentAngleHz = 0
    v1 = u0
    u0.lastAngleVt = 0
    v1.currentAngleVt = 0
    u0.servoTurretYaw = 0

    local function calculateFiringAngle(a1, a2) -- Line: 22
        if not shared.BulletGravity then
            return 0
        end

        return math.asin((math.clamp(a2 * (workspace.Gravity * (shared.BulletGravity / workspace.Gravity)) / a1 ^ 2, -1, 1)))
            * 0.5
    end

    u0.multval = 1
    local camera = a1.camera
    local u17 = nil

    local function updateAttachGuiPosition() -- Line: 38; upvalues: a1 (val)
        local FCS = a1.player.PlayerGui.hi.FrameCont:FindFirstChild("FCS")

        if FCS and shared.FCS then
            local RdrFrame = FCS.Centre:FindFirstChild("RdrFrame")

            if not RdrFrame then
                return
            end

            local BackGround = RdrFrame:FindFirstChild("BackGround")
            local v1 = BackGround and BackGround:FindFirstChild("Cross")
            local LineContainer = BackGround and BackGround:FindFirstChild("LineContainer")
            local Line = LineContainer and LineContainer:FindFirstChild("Line")
            local AttachCrosshair = a1.chassis.HullNode:FindFirstChild("AttachCrosshair")

            if v1 and AttachCrosshair and LineContainer and Line then
                local v2, v3 = workspace.CurrentCamera:WorldToScreenPoint(AttachCrosshair.WorldCFrame.Position)

                if v3 then
                    local v4 = (v2.X - BackGround.AbsolutePosition.X)
                        / BackGround.AbsoluteSize.X
                    local v5 = (v2.Y - BackGround.AbsolutePosition.Y)
                        / BackGround.AbsoluteSize.Y

                    if v4 >= 0 and v4 <= 1 and v5 >= 0 and v5 <= 1 then
                        v1.Position = UDim2.new(v4, 0, v5, 0)
                        v1.Visible = true
                        local v6 = BackGround.AbsolutePosition + BackGround.AbsoluteSize / 2
                        local v7 = Vector2.new(v1.AbsolutePosition.X + v1.AbsoluteSize.X / 2 - v6.X, v1.AbsolutePosition.Y + v1.AbsoluteSize.Y / 2 - v6.Y)
                        LineContainer.Rotation = math.deg((math.atan2(v7.Y, v7.X))) + 90
                        LineContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
                        Line.Size = UDim2.new(Line.Size.X.Scale, Line.Size.X.Offset, 0, v7.Magnitude)
                        LineContainer.Visible = true

                        return
                    end

                    v1.Visible = false
                    LineContainer.Visible = false

                    return
                end

                v1.Visible = false
                LineContainer.Visible = false
            end
        end
    end

    local u24 = a1.chassis.Turret[a1.chassis.TurretStr.Value]
    local TurretHinge = a1.chassis.HullNode:FindFirstChild("TurretHinge")

    if not TurretHinge then
        TurretHinge = a1.chassis.Turret.GyroPartRoll:FindFirstChild("TurretHinge")
    end

    local HingeConstraint = a1.chassis.Turret.AlignPartVt.HingeConstraint
    local AlignPartHz = a1.chassis.Turret:FindFirstChild("AlignPartHz")

    if not AlignPartHz then
        AlignPartHz = a1.hullNode
    end

    local Attribute = u24:GetAttribute("ThreeAxis")
    local v2 = false

    if u24.Config.HzLimits.Value == "0,0" then
        v2 = u24.Config.VtLimits.Value == "0,0"
    end

    local u66 = not v2
    v2 = a1.chassis.Hull:FindFirstChild(a1.chassis.HullStr.Value)
    local v3 = string.split(u24.Config.HzLimits.Value, ",")
    local v4 = tonumber(v3[1]) or 0
    local v5 = tonumber(v3[2]) or 0
    local u108 = v2

    if u108 then
        u108 = false

        if v2:GetAttribute("TD") == true then
            u108 = false

            if (math.abs(v4)) < 45 then
                u108 = (math.abs(v5)) < 45
            end
        end
    end

    local u109 = 0
    local u110 = 0
    local u111 = 0
    local u112 = 0
    local u113 = false
    local u114 = nil
    local u115 = 0
    local u116 = 0
    local u117 = nil

    if a1.crewRole ~= "driver" then
        u127 = nil
    else
        u127 = game.ReplicatedStorage:FindFirstChild("CrewMisc")

        if not u127 then
            u127 = nil
        end
    end

    local u128 = 0
    local u129 = nil
    local u136 = PlaneLock.new(a1)
    local u137 = nil
    local u138 = nil

    local function setHingeServoMode(a1, a2, a3) -- Line: 137
        if a2 then
            a1.ServoMaxTorque = a3
            a1.ActuatorType = Enum.ActuatorType.Servo

            return
        end

        a1.ServoMaxTorque = 0
        a1.ActuatorType = Enum.ActuatorType.None
    end

    local function lockAxisToBase(a1, a2, a3) -- Line: 147
        a1.ServoMaxTorque = a2
        a1.ActuatorType = Enum.ActuatorType.Servo
        a1.TargetAngle = a1.CurrentAngle
        a1.AngularSpeed = a3
    end

    local function updateStabiliserMode(a1_2, a2)
        -- Line: 153
        -- upvalues: a1 (val), u66 (val), u24 (val), TurretHinge (val), HingeConstraint (val)
        local v1, v2

        if a1.crewRole then
            local stabiliser = a1.stabiliser

            if stabiliser then
                stabiliser = false

                if a1.stabiliser.Value == true then
                    stabiliser = u66
                end
            end

            local Attribute = u24:GetAttribute("StabilisedSpeed")
            v2 = not (typeof(Attribute) ~= "number") and Attribute or 60
            local AssemblyLinearVelocity = a1.hullNode:GetAttribute("SyncVel")
                or a1.hullNode.AssemblyLinearVelocity
            local Magnitude = (Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)).Magnitude
            v1 = stabiliser

            if v1 then
                v1 = false

                if Magnitude <= v2 then
                    v1 = 0 < (shared.gunnerMult or 1)
                end
            end

            a1.stabiliserAutoDisabled = stabiliser and not v1
            a1.stabiliserActive = v1
            a1.hzDriveDead = a1_2 <= 0
            a1.vtDriveDead = a2 <= 0
            a1.alignConsHz.Enabled = false
            a1.alignConsVt.Enabled = false

            return v1
        end

        local stabiliser_2 = a1.stabiliser

        if stabiliser_2 then
            stabiliser_2 = false

            if a1.stabiliser.Value == true then
                stabiliser_2 = u66
            end
        end

        local Attribute_2 = u24:GetAttribute("StabilisedSpeed")
        v2 = not (typeof(Attribute_2) ~= "number") and Attribute_2 or 60
        local AssemblyLinearVelocity_2 = a1.hullNode:GetAttribute("SyncVel")
            or a1.hullNode.AssemblyLinearVelocity
        local Magnitude_2 = Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z).Magnitude
        v1 = (shared.gunnerMult or 1) <= 0
        local v3 = stabiliser_2

        if v3 then
            v3 = false

            if Magnitude_2 <= v2 then
                v3 = not v1
            end
        end

        local v4 = a1_2 <= 0
        v2 = a2 <= 0
        a1.stabiliserAutoDisabled = stabiliser_2 and not v3
        a1.stabiliserActive = v3
        a1.hzDriveDead = v4
        a1.vtDriveDead = v2
        v1 = a1.chassis:GetAttribute("GravityHeld") == true
        a1.alignConsHz.Enabled = v3 and not a1.hzFixed and not v4 and not v1
        a1.alignConsVt.Enabled = v3 and not a1.vtFixed and not v2 and not v1

        if not v4 then
            a1._hzAxisLocked = false

            if u66 and not a1.hzFixed then
                if v3 then
                    TurretHinge.ServoMaxTorque = 0
                    TurretHinge.ActuatorType = Enum.ActuatorType.None
                else
                    TurretHinge.ServoMaxTorque = 100000
                    TurretHinge.ActuatorType = Enum.ActuatorType.Servo
                end
            end
        elseif not a1._hzAxisLocked then
            a1._hzAxisLocked = true

            if not a1.hzFixed then
                local storeSpeedHz = a1.storeSpeedHz
                TurretHinge.ServoMaxTorque = 100000
                TurretHinge.ActuatorType = Enum.ActuatorType.Servo
                TurretHinge.TargetAngle = TurretHinge.CurrentAngle
                TurretHinge.AngularSpeed = storeSpeedHz
            end
        end

        if v2 then
            if not a1._vtAxisLocked then
                a1._vtAxisLocked = true

                if not a1.vtFixed then
                    local storeSpeedVt = a1.storeSpeedVt
                    HingeConstraint.ServoMaxTorque = 10000
                    HingeConstraint.ActuatorType = Enum.ActuatorType.Servo
                    HingeConstraint.TargetAngle = HingeConstraint.CurrentAngle
                    HingeConstraint.AngularSpeed = storeSpeedVt

                    return v3
                end
            end

            return v3
        end

        a1._vtAxisLocked = false

        if u66 and not a1.vtFixed then
            if not v3 then
                HingeConstraint.ServoMaxTorque = 10000
                HingeConstraint.ActuatorType = Enum.ActuatorType.Servo

                return v3
            end

            HingeConstraint.ServoMaxTorque = 0
            HingeConstraint.ActuatorType = Enum.ActuatorType.None
        end

        return v3
    end

    local function raiseAimWorldVertical(a1, a2, a3) -- Line: 221; types: a1: vector, a2: vector, a3: number
        local v1 = a2 - a1
        local Magnitude = v1.Magnitude

        if not (Magnitude < 0.001) then
            local v2 = math.abs(a3)

            if not (v2 < 1e-06) then
                v1 = v1 / Magnitude
                v2 = v1:Cross((Vector3.new(0, 1, 0)))

                if v2.Magnitude < 0.0001 then
                    return a2
                end

                return a1
                    + (CFrame.fromAxisAngle(v2.Unit, a3)):VectorToWorldSpace(v1) * Magnitude
            end
        end

        return a2
    end

    local function pitchWorldVertical(a1, a2) -- Line: 231; types: a1: userdata, a2: number
        local v1 = a1.LookVector:Cross((Vector3.new(0, 1, 0)))

        if not (v1.Magnitude < 0.0001) and not ((math.abs(a2)) < 1e-06) then
            return (CFrame.fromAxisAngle(v1.Unit, a2)) * a1.Rotation + a1.Position
        end

        return a1
    end

    local function buildAimGoalCFrames(a1_2, a2)
        -- Line: 237
        -- upvalues: TurretHinge (val), a1 (val), raiseAimWorldVertical (val)
        -- types: a1_2: vector, a2: number?
        local Position = shared.GunMount.Position
        local GyroHinge = TurretHinge.Parent:FindFirstChild("GyroHinge")
            or a1.hullNode:FindFirstChild("GyroHinge")
        local Attachment0 = GyroHinge and GyroHinge.Attachment0
        local WorldAxis = Attachment0 and Attachment0.WorldAxis
            or a1.hullNode.CFrame.UpVector
        local v1 = a1_2 - Position
        local v2 = v1 - v1:Dot(WorldAxis) * WorldAxis
        local v3 = raiseAimWorldVertical(Position, a1_2, a2 or shared.offsetFiringAngle or 0)

        if not (v1.Magnitude < 0.001) and not (v2.Magnitude < 0.001 * v1.Magnitude) then
            return (CFrame.lookAt(Position, Position + v2, WorldAxis)),
                (CFrame.lookAt(Position, v3, WorldAxis))
        end

        return (CFrame.new(Position, v3)), CFrame.new(Position, v3)
    end

    local function getUnlockCameraGoalCFrames()
        -- Line: 257
        -- upvalues: u116 (ref), buildAimGoalCFrames (val), a1 (val), u114 (ref)
        return buildAimGoalCFrames(a1.hullNode.CFrame:PointToWorldSpace(u114), shared.FCS and u116 or nil)
    end

    local function updateUnlockCameraLock()
        -- Line: 263
        -- upvalues: u113 (ref), camera (val), a1 (val), PlaneLock (upval), u114 (ref), u136 (val), u116 (ref)
        -- upvalues: u115 (ref), buildAimGoalCFrames (val)
        local v1, v2, v3, v4
        local v5 = _G.keybindSystem:isActionActive("unlockcamera") or shared.cLatch == true

        if not v5 then
            u113 = false
            u114 = nil

            return v5
        end

        if not u113 then
            u113 = true
            v1 = camera:ViewportPointToRay(camera.ViewportSize.X / 2, camera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2))
            v2 = v1.Origin + v1.Direction * 5000
            local Origin = v1.Origin

            if shared.GunMount then
                local Unit = v1.Direction.Unit
                Origin = v1.Origin
                    + Unit
                        * math.max((shared.GunMount.Position - v1.Origin):Dot(Unit), 0)
            end

            local segmentRay = a1.segmentRay
            local v6 = {a1.chassis, workspace.VehiclesSim}
            v3, v4 = segmentRay(Origin, v2, v6)

            if v3 and v3:HasTag("SmokeObj") and PlaneLock.isEnabled() then
                local v7
                v7, v6 = a1.segmentRay(
                    Origin,
                    v2,
                    {a1.chassis, workspace.VehiclesSim},
                    true
                )
                v4 = v6
            end

            u114 = a1.hullNode.CFrame:PointToObjectSpace((u136:apply(v4 or v2)))
            u116 = shared.FCS and u115 or 0
        end

        if u114 then
            local v8 = shared.FCS and u116 or nil
            v3, v4 = buildAimGoalCFrames(a1.hullNode.CFrame:PointToWorldSpace(u114), v8)
            v1 = v3
            v2 = v4

            if a1.crewAim then
                a1.crewAim:setGoals(v1, v2)
                return v5
            end

            if not a1.crewRole then
                a1.gyroBrickHz.BodyGyro.CFrame = v1
                a1.gyroBrickVt.BodyGyro.CFrame = v2

                return v5
            end
        end

        return v5
    end

    local function getAngleCommandDirection(a1, a2) -- Line: 308
        local v1 = (a1 - a2 + 180) % 360 - 180

        if (math.abs(v1)) < 0.05 then
            return 0
        end

        return (math.sign(v1))
    end

    local function getAngularVelocityCompensation(a1, a2) -- Line: 318
        if a1 ~= 0 then
            local v1 = math.abs(a2)

            if not (v1 < 0.001) then
                v1 = math.abs(a2)
                return not (math.sign(a2) ~= a1) and v1 or -v1
            end
        end

        return 0
    end

    u17 = (a1.runservice.Heartbeat:Connect(function(a1_2)
        -- Line: 327
        -- upvalues: a1 (val), u0 (upval), u2 (ref), TurretHinge (val), TweenService (upval), updateStabiliserMode (val)
        -- upvalues: CrewWelds (upval), camera (val), updateUnlockCameraLock (val), u136 (val), u17 (ref), FCS (upval)
        -- upvalues: u115 (ref), buildAimGoalCFrames (val), u137 (ref), u138 (ref), u116 (ref), MiscMounts (upval)
        -- upvalues: u127 (val), u128 (ref), u129 (ref), u117 (ref), AlignPartHz (val), u108 (val), u41 (upval)
        -- upvalues: updateAttachGuiPosition (val), u113 (ref), u114 (ref), Attribute (val), HingeConstraint (val)
        -- upvalues: u110 (ref), u112 (ref), u109 (ref), u111 (ref)
        local CFrame_5, Children, Children_2, Children_3, Children_4, Direction, Distance, Elev, FCS_2, Green,
            GunMount, HzHingeCtrlTbl, MiscCtrlTbl, MiscCtrlTbl_2, MiscCtrlTbl_3, Origin, Origin_2, Position, Red,
            Rotation, Rotation_2, ShellType, Unit, Unit_2, Unit_3, Value_3, Value_5, ViewportSize, VtHingeCtrlTbl,
            WorldAxis, Y, _next, _next_2, _next_3, _next_4, _next_5, _next_6, _next_7, _next_8, _shared_3,
            controllingdrone, crewRepairNotify, hzFixed, magnitude, new, otherRepairers, range, u2737, u94, v1, v2,
            v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24,
            v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, vtFixed
        local dispatch = 0

        while true do
            if dispatch < 222 then
                if dispatch < 110 then
                    if dispatch < 58 then
                        if dispatch < 28 then
                            if dispatch < 13 then
                                if dispatch < 6 then
                                    dispatch = if dispatch < 3 then
                                        if dispatch < 1 then
                                            if not a1 then 3 else 1
                                        else
                                            if dispatch < 2 then
                                                if not a1.chassis then 3 else 2
                                            else
                                                if not a1.chassis:GetAttribute("Dead") then 11 else 3
                                    else
                                        if dispatch < 4 then
                                            if not a1 then 10 else 4
                                        else
                                            if dispatch < 5 then
                                                if not a1.chassis then 10 else 5
                                            else
                                                if not a1.chassis:GetAttribute("Dead") then 10 else 6
                                elseif dispatch < 9 then
                                    if dispatch < 7 then
                                        dispatch = if not a1.hasthermals then 8 else 7
                                    elseif dispatch < 8 then
                                        a1.lighting.thermal_f(a1, true)

                                        dispatch = 8
                                    else
                                        dispatch = if not a1.hasnvd then 10 else 9
                                    end
                                elseif dispatch < 11 then
                                    if not (dispatch < 10) then
                                        game.Lighting.DepthOfField.Enabled = false
                                        return
                                    end

                                    a1.lighting.nvd_f(a1, true)

                                    dispatch = 10
                                else
                                    dispatch = if dispatch < 12 then
                                        if not a1.chassis:FindFirstChild("HullNode") then 433 else 12
                                    else
                                        if not a1.chassis.Turret:FindFirstChild(a1.chassis.TurretStr.Value) then
                                            433
                                        else
                                            13
                                end
                            elseif dispatch < 19 then
                                if dispatch < 16 then
                                    dispatch = if dispatch < 14 then
                                        if not a1.chassis.Gun:FindFirstChild(a1.chassis.GunStr.Value) then
                                            433
                                        else
                                            14
                                    else
                                        if dispatch < 15 then
                                            if shared.repairing == u0.prevRep then 30 else 15
                                        else
                                            if not shared.crewRepairNotify then 20 else 16
                                elseif dispatch < 17 then
                                    crewRepairNotify = shared.crewRepairNotify
                                    dispatch = if shared.repairing == true then 18 else 17
                                else
                                    v12 = not (dispatch < 18)
                                    dispatch = 19
                                end
                            elseif dispatch < 22 then
                                if dispatch < 20 then
                                    crewRepairNotify(v12)

                                    dispatch = 20
                                else
                                    dispatch = if dispatch < 21 then
                                        if shared.leftTrackDestroyedMult == 0 then 25 else 21
                                    else
                                        if shared.rightTrackDestroyedMult == 0 then 25 else 22
                                end
                            elseif dispatch < 26 then
                                if dispatch < 25 then
                                    shared.otherRepairing = 0
                                    _next = next
                                    otherRepairers = a1.otherRepairers
                                    v23 = nil
                                    local dispatchExit = nil

                                    for k4, k5 in _next, otherRepairers, v23 do
                                        local dispatch2 = 23

                                        while true do
                                            a1.otherRepairers[k4] = nil
                                            break
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    dispatch = 25
                                else
                                    dispatch = if shared.repairing ~= true then 27 else 26
                                end
                            elseif dispatch < 27 then
                                game.ReplicatedStorage.yoomZ:FireServer(true)

                                dispatch = 30
                            else
                                dispatch = if shared.leftTrackDestroyedMult == 0 then 30 else 28
                            end
                        elseif dispatch < 45 then
                            if dispatch < 34 then
                                if dispatch < 31 then
                                    if dispatch < 29 then
                                        dispatch = if shared.rightTrackDestroyedMult == 0 then 30 else 29
                                    elseif dispatch < 30 then
                                        game.ReplicatedStorage.yoomZ:FireServer(false)

                                        dispatch = 30
                                    else
                                        v1 = tick()
                                        dispatch = if not (u2 < v1) then 32 else 31
                                    end
                                elseif dispatch < 32 then
                                    u94 = (1 / 0)
                                    u2 = u2 + 0.5

                                    task.defer(function() -- Line: 364; upvalues: a1 (upval), u94 (ref)
                                        local Attribute, HullNode, v1
                                        shared.targetChassisRepair = nil
                                        local _next = next
                                        local Children, Children_2 = workspace.Vehicles:GetChildren()

                                        for k, v in _next, Children, Children_2 do
                                            HullNode = v:FindFirstChild("HullNode")

                                            if HullNode
                                                and (HullNode.Position - a1.hullNode.Position).Magnitude
                                                    < 42.839999999999996
                                                and not v:GetAttribute("Dead") then
                                                Attribute = HullNode:GetAttribute("Owner")
                                                v1 = not (type(Attribute) ~= "string")
                                                    and game.Players:FindFirstChild(Attribute)
                                                    or nil

                                                if not v:GetAttribute("Server")
                                                    and v1
                                                    and v1.Team == a1.player.Team
                                                    and v ~= a1.chassis
                                                    and v:GetAttribute("Repairing") then
                                                    if (HullNode.Position - a1.hullNode.Position).Magnitude
                                                        < u94 then
                                                        u94 = (HullNode.Position - a1.hullNode.Position).Magnitude
                                                    end

                                                    shared.targetChassisRepair = v
                                                end
                                            end
                                        end

                                        if not shared.onFire
                                            and not a1.notifGuiOwn:FindFirstChild("FireLabel")
                                            and not a1.notifGuiOwn:FindFirstChild("RepairLabel")
                                            and not a1.notifGuiOwn:FindFirstChild("UnRepairLabel")
                                            and not a1.notifGuiOwn:FindFirstChild("OtherRepairLabel")
                                            and not a1.notifGuiOwn:FindFirstChild("UnOtherRepairLabel") then
                                            if (a1.UserInputService:GetLastInputType())
                                                ~= Enum.UserInputType.Gamepad1 then
                                                shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to help a homie out", "OtherRepairLabel")
                                            else
                                                shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> help a homie out", "OtherRepairLabel")
                                            end
                                        end

                                        if not shared.targetChassisRepair then
                                            a1.destroyChildren("OtherRepairLabel")
                                            a1.destroyChildren("UnOtherRepairLabel")
                                            game.ReplicatedStorage.yoomY:FireServer(false)
                                        end
                                    end)

                                    dispatch = 32
                                elseif dispatch < 33 then
                                    u0.prevRep = shared.repairing
                                    u0.currentAngleHz = TurretHinge.CurrentAngle
                                    u0.currentAngleVt = a1.alignPartVt.HingeConstraint.CurrentAngle
                                    dispatch = if not a1.crewAim then 34 else 33
                                else
                                    v1 = u0
                                    v12 = u0
                                    v23, v30 = a1.crewAim:hingeAngles()
                                    v1.currentAngleHz = v23
                                    v12.currentAngleVt = v30
                                    dispatch = 37
                                end
                            elseif dispatch < 37 then
                                if dispatch < 35 then
                                    dispatch = if not a1.crewRole then 37 else 35
                                elseif dispatch < 36 then
                                    v1 = require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds).get(a1.chassis, false)
                                    dispatch = if not v1 then 37 else 36
                                else
                                    u0.currentAngleHz = (math.deg(v1.yaw))
                                        * (tonumber(v1.hzSign) or 1)
                                    u0.currentAngleVt = -math.deg(v1.pitch)
                                    dispatch = 37
                                end
                            elseif dispatch < 41 then
                                if dispatch < 38 then
                                    dispatch = if a1.crewRole then 44 else 38
                                else
                                    _next_2 = next
                                    HzHingeCtrlTbl = a1.HzHingeCtrlTbl
                                    v23 = nil
                                    local dispatchExit2 = nil

                                    for k6, n in _next_2, HzHingeCtrlTbl, v23 do
                                        local dispatch3 = 39

                                        while true do
                                            n.TargetAngle = u0.currentAngleHz
                                            break
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    dispatch = 41
                                end
                            elseif dispatch < 44 then
                                _next_3 = next
                                VtHingeCtrlTbl = a1.VtHingeCtrlTbl
                                v23 = nil
                                local dispatchExit3 = nil

                                for k7, m in _next_3, VtHingeCtrlTbl, v23 do
                                    local dispatch4 = 42

                                    while true do
                                        m.TargetAngle = -u0.currentAngleVt
                                        break
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                dispatch = 44
                            else
                                dispatch = if not ((math.abs(u0.currentAngleHz - u0.lastAngleHz))
                                    < 5) then
                                    46
                                else
                                    45
                            end
                        elseif dispatch < 51 then
                            if dispatch < 48 then
                                if dispatch < 46 then
                                    u0.diffHz = math.abs(u0.currentAngleHz - u0.lastAngleHz)
                                        + 0.2
                                    dispatch = 46
                                elseif dispatch < 47 then
                                    dispatch = if not ((math.abs(u0.currentAngleVt - u0.lastAngleVt))
                                        < 5) then
                                        48
                                    else
                                        47
                                else
                                    u0.diffVt = math.abs(u0.currentAngleVt - u0.lastAngleVt + 0.05)
                                        * 3
                                    dispatch = 48
                                end
                            elseif dispatch < 49 then
                                TweenService:Create(
                                    a1.turretSoundHz,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {PlaybackSpeed = u0.diffHz}
                                ):Play()

                                TweenService:Create(
                                    a1.turretSoundVt,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {PlaybackSpeed = u0.diffVt}
                                ):Play()

                                u0.lastAngleHz = TurretHinge.CurrentAngle
                                u0.lastAngleVt = a1.alignPartVt.HingeConstraint.CurrentAngle
                                dispatch = if shared.onFire ~= true then 50 else 49
                            elseif dispatch < 50 then
                                task.defer(function() -- Line: 426; upvalues: a1 (upval)
                                    if a1.player.PlayerGui.ownNotif:FindFirstChild("RepairLabel") then
                                        a1.player.PlayerGui.ownNotif.RepairLabel:Destroy()
                                        shared.stopRep()
                                    elseif a1.player.PlayerGui.ownNotif:FindFirstChild("UnRepairLabel") then
                                        a1.player.PlayerGui.ownNotif.UnRepairLabel:Destroy()
                                        shared.stopRep()
                                    end

                                    if a1.player.PlayerGui.ownNotif:FindFirstChild("OtherRepairLabel") then
                                        a1.player.PlayerGui.ownNotif.OtherRepairLabel:Destroy()
                                    end

                                    if a1.player.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel") then
                                        a1.player.PlayerGui.ownNotif.UnOtherRepairLabel:Destroy()
                                        game.ReplicatedStorage.yoomY:FireServer(false)
                                    end

                                    return nil
                                end)

                                dispatch = 50
                            else
                                dispatch = if a1.chassis:GetAttribute("Dead") ~= true then 58 else 51
                            end
                        elseif dispatch < 54 then
                            if dispatch < 52 then
                                dispatch = if not a1.player.PlayerGui.ownNotif:FindFirstChild("RepairLabel") then
                                    53
                                else
                                    52
                            elseif dispatch < 53 then
                                a1.player.PlayerGui.ownNotif.RepairLabel:Destroy()

                                dispatch = 57
                            else
                                dispatch = if not a1.player.PlayerGui.ownNotif:FindFirstChild("UnRepairLabel") then
                                    55
                                else
                                    54
                            end
                        elseif dispatch < 56 then
                            if dispatch < 55 then
                                a1.player.PlayerGui.ownNotif.UnRepairLabel:Destroy()

                                dispatch = 57
                            else
                                dispatch = if not a1.player.PlayerGui.ownNotif:FindFirstChild("FireLabel") then
                                    57
                                else
                                    56
                            end
                        elseif dispatch < 57 then
                            a1.player.PlayerGui.ownNotif.FireLabel:Destroy()

                            dispatch = 57
                        else
                            shared.thermals = false
                            dispatch = 58
                        end
                    elseif dispatch < 84 then
                        if dispatch < 71 then
                            if dispatch < 64 then
                                if dispatch < 61 then
                                    if dispatch < 59 then
                                        a1.mouse.TargetFilter = a1.chassis
                                        dispatch = if a1.chassis:GetAttribute("Dead") ~= true then
                                            60
                                        else
                                            59
                                    elseif dispatch < 60 then
                                        u0.multval = 0
                                        dispatch = 60
                                    else
                                        v1 = false
                                        range = nil
                                        v23 = false
                                        v30 = nil
                                        v31 = nil
                                        v32 = shared.hzMult * u0.multval * shared.gunnerMult
                                        v33 = shared.vtMult * u0.multval * shared.gunnerMult

                                        updateStabiliserMode(v32, v33)

                                        dispatch = if not a1.crewAim then 64 else 61
                                    end
                                elseif dispatch < 62 then
                                    v34 = CrewWelds.get(a1.chassis, false)
                                    dispatch = if not v34 then 63 else 62
                                elseif dispatch < 63 then
                                    CrewWelds.stepGhost(v34, a1_2)

                                    dispatch = 63
                                else
                                    a1.crewAim:step(a1_2)

                                    dispatch = 64
                                end
                            elseif dispatch < 67 then
                                if dispatch < 65 then
                                    v34 = Vector3.new(0, 10000 * v32, 0)
                                    dispatch = if a1.crewRole then 67 else 65
                                elseif dispatch < 66 then
                                    dispatch = if a1.gyroBrickHz.BodyGyro.MaxTorque == v34 then
                                        67
                                    else
                                        66
                                else
                                    a1.gyroBrickHz.BodyGyro.MaxTorque = v34
                                    dispatch = 67
                                end
                            elseif dispatch < 69 then
                                if dispatch < 68 then
                                    v34 = Vector3.new(1000 * v33, 0, 0)
                                    dispatch = if a1.crewRole then 70 else 68
                                else
                                    dispatch = if a1.gyroBrickVt.BodyGyro.MaxTorque == v34 then
                                        70
                                    else
                                        69
                                end
                            elseif dispatch < 70 then
                                a1.gyroBrickVt.BodyGyro.MaxTorque = v34
                                dispatch = 70
                            else
                                v34 = camera
                                v2 = camera.ViewportSize.X / 2
                                Y = camera.ViewportSize.Y
                                dispatch = if not shared.zoomed.Value then 72 else 71
                            end
                        elseif dispatch < 77 then
                            if dispatch < 74 then
                                if dispatch < 72 then
                                    v5 = 2
                                    dispatch = 73
                                elseif dispatch < 73 then
                                    v5 = 3
                                    dispatch = 73
                                else
                                    v34 = v34:ViewportPointToRay(v2, Y / v5)
                                    v35 = updateUnlockCameraLock()
                                    dispatch = if not shared.SelectedShell then 185 else 74
                                end
                            elseif dispatch < 75 then
                                v2 = a1.gunModelConfig.Shells:WaitForChild(shared.SelectedShell, 5)
                                Value_3 = v2:WaitForChild("BulletGravity").Value
                                v4 = v2:WaitForChild("ShellSpeed").Value * 3.57
                                Origin = v34.Origin
                                Direction = v34.Direction
                                dispatch = if not a1.range then 76 else 75
                            elseif dispatch < 76 then
                                v9 = a1.range * 3.57
                                dispatch = if v9 then 77 else 76
                            else
                                v9 = 5000
                                dispatch = 77
                            end
                        elseif dispatch < 80 then
                            if dispatch < 78 then
                                v5 = Origin + Direction * v9
                                Origin_2 = v34.Origin
                                dispatch = if not shared.GunMount then 79 else 78
                            elseif dispatch < 79 then
                                Unit_2 = v34.Direction.Unit
                                Origin_2 = v34.Origin
                                    + Unit_2
                                        * math.max((shared.GunMount.Position - v34.Origin):Dot(Unit_2), 0)
                                dispatch = 79
                            else
                                v7, v8, v9, v10, v11 = a1.segmentRay(
                                    Origin_2,
                                    v5,
                                    {a1.chassis, workspace.VehiclesSim}
                                )
                                v13 = v7
                                dispatch = if not v7 then 82 else 80
                            end
                        elseif dispatch < 82 then
                            if dispatch < 81 then
                                dispatch = if not v7:HasTag("SmokeObj") then 82 else 81
                            else
                                v14, v15, v16, v17, v18 = a1.segmentRay(
                                    Origin_2,
                                    v5,
                                    {a1.chassis, workspace.VehiclesSim},
                                    true
                                )
                                v13 = v14
                                v8 = v15
                                v9 = v16
                                v10 = v17
                                v11 = v18
                                dispatch = 82
                            end
                        elseif dispatch < 83 then
                            magnitude = v8
                            dispatch = if not magnitude then 84 else 83
                        else
                            magnitude = (shared.GunMount.Position - v8).magnitude
                            dispatch = 84
                        end
                    elseif dispatch < 97 then
                        if dispatch < 90 then
                            if dispatch < 87 then
                                if dispatch < 85 then
                                    range = magnitude
                                    controllingdrone = _G.controllingdrone
                                    dispatch = if controllingdrone then 86 else 85
                                elseif dispatch < 86 then
                                    controllingdrone = not shared.GunMount
                                    dispatch = 86
                                else
                                    v14 = u136
                                    Unit_3 = v34.Direction.Unit
                                    GunMount = shared.GunMount
                                    dispatch = if not GunMount then 88 else 87
                                end
                            elseif dispatch < 88 then
                                GunMount = shared.GunMount.Position
                                dispatch = 88
                            elseif dispatch < 89 then
                                v14:step(a1_2, Unit_3, GunMount, v13, v8, v11, controllingdrone)

                                dispatch = if a1.chassis.Turret:FindFirstChild("GyroPartHz") then
                                    91
                                else
                                    89
                            else
                                dispatch = if not u17 then 91 else 90
                            end
                        elseif dispatch < 93 then
                            if dispatch < 91 then
                                pcall(function() -- Line: 522; upvalues: a1 (upval)
                                    if a1.hasthermals then
                                        a1.lighting.thermal_f(a1, true)
                                    end

                                    if a1.hasnvd then
                                        a1.lighting.nvd_f(a1, true)
                                    end
                                end)

                                game.Lighting.DepthOfField.Enabled = false
                                u17:Disconnect()

                                return
                            elseif dispatch < 92 then
                                v11 = -a1.chassis.Turret.GyroPartHz.HingeConstraint.CurrentAngle
                                v23 = false
                                dispatch = if v35 then 132 else 92
                            else
                                dispatch = if not shared.BToggle then 95 else 93
                            end
                        else
                            dispatch = if not (dispatch < 95) then
                                if dispatch < 96 then
                                    if not v7 then 103 else 96
                                else
                                    if not shared.FCS then 103 else 97
                            else
                                if dispatch < 94 then
                                    if a1.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                                        95
                                    else
                                        94
                                else
                                    132
                        end
                    elseif dispatch < 103 then
                        if dispatch < 100 then
                            if dispatch < 98 then
                                dispatch = if not v7:HasTag("SmokeObj") then 99 else 98
                            elseif dispatch < 99 then
                                v1 = true
                                dispatch = 99
                            else
                                dispatch = if v1 then 103 else 100
                            end
                        elseif dispatch < 101 then
                            dispatch = if not a1.lastnotif then 102 else 101
                        elseif dispatch < 102 then
                            dispatch = if not (0.5 <= tick() - a1.lastnotif) then 103 else 102
                        else
                            a1.lastnotif = tick()
                            game.ReplicatedStorage.yook:FireServer(a1.chassis, v9, v10)

                            dispatch = 103
                        end
                    elseif not (dispatch < 106) then
                        dispatch = if dispatch < 108 then
                            if dispatch < 107 then
                                if not v13 then 111 else 107
                            else
                                if not (range / 3.57 <= a1.range) then 111 else 108
                        else
                            if dispatch < 109 then
                                if not shared.FCS then 111 else 109
                            else
                                if not (0 < v2.BulletGravity.Value) then 111 else 110
                    elseif dispatch < 104 then
                        dispatch = if not v1 then 105 else 104
                    elseif dispatch < 105 then
                        range = a1.range
                        v14 = v8
                        dispatch = 112
                    else
                        dispatch = if not a1.range then 111 else 106
                    end
                elseif dispatch < 169 then
                    if dispatch < 136 then
                        if dispatch < 123 then
                            if dispatch < 116 then
                                if dispatch < 113 then
                                    if dispatch < 111 then
                                        v14 = FCS.computeLead({
                                            gunPos = shared.GunMount.Position,
                                            gunVel = shared.GunMount.AssemblyLinearVelocity,
                                            hitPos = v8,
                                            hitPart = v13,
                                            shellSpeed = v4,
                                            shellGravity = Value_3,
                                            elevationAngle = math.asin(shared.GunMount.CFrame.LookVector.Y),
                                            anticipateSlew = shared.FCSAnticipate,
                                        })
                                        dispatch = 112
                                    elseif dispatch < 112 then
                                        v14 = v8
                                        dispatch = 112
                                    else
                                        _shared_3 = shared
                                        dispatch = if not shared.FCS then 115 else 113
                                    end
                                elseif dispatch < 114 then
                                    dispatch = if not a1.range then 115 else 114
                                elseif dispatch < 115 then
                                    v16 = 0
                                    dispatch = 118
                                else
                                    v17 = shared.sightVal.Value * 3.57
                                    dispatch = if shared.BulletGravity then 117 else 116
                                end
                            elseif dispatch < 119 then
                                if dispatch < 117 then
                                    v16 = 0
                                    dispatch = 118
                                elseif dispatch < 118 then
                                    v16 = math.asin((math.clamp(v17 * (workspace.Gravity * (shared.BulletGravity / workspace.Gravity)) / v4 ^ 2, -1, 1)))
                                        * 0.5
                                    dispatch = 118
                                else
                                    _shared_3.offsetFiringAngle = v16
                                    dispatch = if not shared.FCS then 125 else 119
                                end
                            elseif dispatch < 121 then
                                dispatch = if dispatch < 120 then
                                    if not v8 then 125 else 120
                                else
                                    if not v14 then 125 else 121
                            elseif dispatch < 122 then
                                Position = shared.GunMount.Position
                                v16 = v8 - Position
                                v17 = v14 - Position
                                dispatch = if not (0.001 < v16.Magnitude) then 124 else 122
                            else
                                dispatch = if not (0.001 < v17.Magnitude) then 124 else 123
                            end
                        elseif dispatch < 129 then
                            if dispatch < 126 then
                                if dispatch < 124 then
                                    u115 = (math.asin((math.clamp(v17.Unit.Y, -1, 1))))
                                        - math.asin((math.clamp(v16.Unit.Y, -1, 1)))
                                else
                                    if dispatch < 125 then end

                                    u115 = 0
                                end

                                dispatch = 126
                            elseif dispatch < 127 then
                                dispatch = if _G.controllingdrone then 132 else 127
                            elseif dispatch < 128 then
                                v14 = u136:apply(v14)
                                v15, v16 = buildAimGoalCFrames(v14)
                                dispatch = if not a1.crewAim then 129 else 128
                            else
                                a1.crewAim:setGoals(v15, v16, v32, v33)

                                dispatch = 131
                            end
                        elseif dispatch < 132 then
                            if dispatch < 130 then
                                dispatch = if a1.crewRole then 131 else 130
                            elseif dispatch < 131 then
                                a1.gyroBrickHz.BodyGyro.CFrame = v15
                                a1.gyroBrickVt.BodyGyro.CFrame = v16
                                dispatch = 131
                            else
                                v30 = v15
                                v31 = v16
                                Rotation = v15.Rotation
                                Rotation_2 = v16.Rotation
                                u137 = Rotation
                                u138 = Rotation_2
                                dispatch = 132
                            end
                        elseif dispatch < 134 then
                            dispatch = if dispatch < 133 then
                                if not v35 then 141 else 133
                            else
                                if not a1.trueHullAim then 141 else 134
                        elseif dispatch < 135 then
                            dispatch = if _G.controllingdrone then 141 else 135
                        else
                            v13 = u136:apply(v8 or v5)
                            dispatch = if not v13 then 141 else 136
                        end
                    elseif dispatch < 149 then
                        if dispatch < 142 then
                            if dispatch < 139 then
                                if dispatch < 137 then
                                    dispatch = if not shared.FCS then 138 else 137
                                elseif dispatch < 138 then
                                    v10 = u116
                                    dispatch = if v10 then 139 else 138
                                else
                                    v10 = nil
                                    dispatch = 139
                                end
                            elseif dispatch < 140 then
                                _, v15 = buildAimGoalCFrames(v13, v10)
                                dispatch = if a1.crewRole then 141 else 140
                            elseif dispatch < 141 then
                                a1.gyroBrickVt.BodyGyro.CFrame = v15
                                dispatch = 141
                            else
                                dispatch = if _G.controllingdrone then 165 else 142
                            end
                        elseif dispatch < 145 then
                            dispatch = if dispatch < 143 then
                                if not a1.crewRole then 151 else 143
                            else
                                if dispatch < 144 then
                                    if a1.crewRole ~= "driver" then 165 else 144
                                else
                                    if not v8 then 165 else 145
                        elseif dispatch < 147 then
                            if dispatch < 146 then
                                v9 = CrewWelds.get(a1.chassis, false)
                                dispatch = if not v9 then 165 else 146
                            else
                                v7 = u136:apply(v8)
                                MiscMounts.setLocalAim(a1.chassis, v7, false)
                                CrewWelds.aimMisc(v9, v7)

                                v5 = os.clock()
                                dispatch = if not u127 then 165 else 147
                            end
                        else
                            dispatch = if dispatch < 148 then
                                if not (0.05 <= v5 - u128) then 165 else 148
                            else
                                if not u129 then 150 else 149
                        end
                    elseif dispatch < 160 then
                        if dispatch < 152 then
                            if dispatch < 150 then
                                dispatch = if not (0.01 < (u129 - v7).Magnitude) then 165 else 150
                            elseif dispatch < 151 then
                                u128 = v5
                                u129 = v7

                                u127:FireServer(v7)

                                dispatch = 165
                            else
                                dispatch = if not v35 then 161 else 152
                            end
                        elseif dispatch < 153 then
                            MiscMounts.setLocalAim(a1.chassis, nil, true)

                            dispatch = if u117 then 156 else 153
                        elseif dispatch < 156 then
                            u117 = {}
                            _next_4 = next
                            MiscCtrlTbl = a1.MiscCtrlTbl
                            v16 = nil
                            local dispatchExit4 = nil

                            for k8, i5 in _next_4, MiscCtrlTbl, v16 do
                                local dispatch5 = 154

                                while true do
                                    u117[i5] = (AlignPartHz.CFrame:VectorToObjectSpace(i5.Parent.CFrame.LookVector))
                                    break
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            dispatch = 156
                        else
                            _next_5 = next
                            MiscCtrlTbl_2 = a1.MiscCtrlTbl
                            v16 = nil
                            local dispatchExit5 = nil

                            for k9, i6 in _next_5, MiscCtrlTbl_2, v16 do
                                local dispatch6 = 157

                                while true do
                                    if not (dispatch6 < 158) then
                                        new = CFrame.new
                                        i6.CFrame = new(i6.Parent.Position, i6.Parent.Position + AlignPartHz.CFrame:VectorToWorldSpace(v4))
                                        break
                                    end

                                    v4 = u117[i6]

                                    if not v4 then
                                        break
                                    else
                                        dispatch6 = 158
                                    end
                                end

                                if dispatchExit5 then
                                    break
                                end
                            end

                            dispatch = 160
                        end
                    elseif not (dispatch < 165) then
                        dispatch = if dispatch < 167 then
                            if dispatch < 166 then
                                if a1.trueHullAim then 185 else 166
                            else
                                if a1.crewRole then 185 else 167
                        else
                            if dispatch < 168 then
                                if not a1.chassis.Turret:FindFirstChild("GyroPartHz") then 185 else 168
                            else
                                if not (v32 > 0) then 170 else 169
                    elseif dispatch < 161 then
                        dispatch = 165
                    elseif dispatch < 162 then
                        u117 = nil
                        dispatch = if not v8 then 165 else 162
                    else
                        v3 = u136:apply(v8)
                        MiscMounts.setLocalAim(a1.chassis, v3, false)

                        _next_6 = next
                        MiscCtrlTbl_3 = a1.MiscCtrlTbl
                        v16 = nil
                        local dispatchExit6 = nil

                        for k10, i7 in _next_6, MiscCtrlTbl_3, v16 do
                            local dispatch7 = 163

                            while true do
                                i7.CFrame = CFrame.new(i7.Parent.Position, v3)
                                break
                            end

                            if dispatchExit6 then
                                break
                            end
                        end

                        dispatch = 165
                    end
                elseif dispatch < 195 then
                    if dispatch < 182 then
                        if dispatch < 175 then
                            if dispatch < 172 then
                                if dispatch < 170 then
                                    TurretHinge.TargetAngle = TurretHinge.Parent.GyroHinge.CurrentAngle
                                    TurretHinge.AngularSpeed = a1.storeSpeedHz * v32
                                    dispatch = 170
                                elseif dispatch < 171 then
                                    v8 = a1.gunModelConfig.Parent:FindFirstChild("Cannon", true)
                                    dispatch = if not v8 then 176 else 171
                                else
                                    dispatch = if v35 then 176 else 172
                                end
                            elseif dispatch < 173 then
                                dispatch = if u108 then 176 else 173
                            elseif dispatch < 174 then
                                u41.IncludeInstances = {a1.chassis.Hull}
                                dispatch = if not (#workspace:GetPartsInPart(v8, u41) > 0) then
                                    176
                                else
                                    174
                            else
                                v23 = true
                                dispatch = if not (0.5
                                    < (math.abs(TurretHinge.Parent.GyroHinge.CurrentAngle + (u0.servoTurretYaw or 0) - TurretHinge.CurrentAngle))) then
                                    176
                                else
                                    175
                            end
                        elseif dispatch < 178 then
                            if dispatch < 176 then
                                v11 = -45
                                dispatch = 176
                            elseif dispatch < 177 then
                                dispatch = if not (v33 > 0) then 178 else 177
                            else
                                a1.chassis.Turret.AlignPartVt.HingeConstraint.TargetAngle = v11
                                a1.chassis.Turret.AlignPartVt.HingeConstraint.AngularSpeed = a1.storeSpeedVt
                                    * v33
                                dispatch = 178
                            end
                        elseif dispatch < 180 then
                            dispatch = if dispatch < 179 then
                                if a1.chassis:GetAttribute("Dead") == true then 185 else 179
                            else
                                if not (v32 <= 0) then 181 else 180
                        else
                            if dispatch < 181 then
                                TurretHinge.Parent.GyroHinge.MotorMaxTorque = 10000
                            else
                                TurretHinge.Parent.GyroHinge.MotorMaxTorque = 0
                            end

                            dispatch = 182
                        end
                    elseif dispatch < 188 then
                        if not (dispatch < 185) then
                            dispatch = if dispatch < 186 then
                                if not a1.player.PlayerGui then 243 else 186
                            else
                                if dispatch < 187 then
                                    if not a1.player.PlayerGui:FindFirstChild("hi") then 243 else 187
                                else
                                    if not a1.player.PlayerGui.hi:FindFirstChild("FrameCont") then
                                        243
                                    else
                                        188
                        elseif dispatch < 183 then
                            dispatch = if not (v33 <= 0) then 184 else 183
                        else
                            if dispatch < 184 then
                                a1.chassis.Turret.GyroPartHz.HingeConstraint.MotorMaxTorque = 1000
                            else
                                a1.chassis.Turret.GyroPartHz.HingeConstraint.MotorMaxTorque = 0
                            end

                            dispatch = 185
                        end
                    elseif dispatch < 191 then
                        if dispatch < 189 then
                            FCS_2 = a1.player.PlayerGui.hi.FrameCont:FindFirstChild("FCS")
                            dispatch = if a1.chassis:GetAttribute("Dead") then 193 else 189
                        elseif dispatch < 190 then
                            dispatch = if not a1.hasthermals then 191 else 190
                        else
                            a1.lighting.thermal_f(a1)

                            dispatch = 191
                        end
                    elseif dispatch < 193 then
                        if dispatch < 192 then
                            dispatch = if not a1.hasnvd then 193 else 192
                        else
                            a1.lighting.nvd_f(a1)

                            dispatch = 193
                        end
                    elseif dispatch < 194 then
                        updateAttachGuiPosition()

                        dispatch = if not FCS_2 then 243 else 194
                    else
                        dispatch = if not shared.FCS then 243 else 195
                    end
                elseif dispatch < 208 then
                    if dispatch < 201 then
                        if dispatch < 198 then
                            if dispatch < 196 then
                                v34 = FCS_2:FindFirstChild("AimingStatus")
                                Distance = FCS_2:FindFirstChild("Distance")
                                ShellType = FCS_2:FindFirstChild("ShellType")
                                dispatch = if not (math.floor(range / 3.57 + 0.5) + 5
                                    < a1.range) then
                                    226
                                else
                                    196
                            else
                                dispatch = if dispatch < 197 then
                                    if not Distance then 199 else 197
                                else
                                    if v1 then 199 else 198
                            end
                        elseif dispatch < 199 then
                            FCS_2.Distance.Value.Text = (math.floor(range / 3.57 + 0.5)) .. "M"
                            dispatch = 201
                        elseif dispatch < 200 then
                            dispatch = if not v1 then 201 else 200
                        else
                            FCS_2.Distance.Value.Text = ">" .. a1.range .. "M"
                            dispatch = 201
                        end
                    elseif dispatch < 204 then
                        if dispatch < 202 then
                            hzFixed = a1.hzFixed
                            dispatch = if hzFixed then 207 else 202
                        elseif dispatch < 203 then
                            dispatch = if a1.crewAim == nil then 204 else 203
                        else
                            hzFixed = a1.crewAim:onTarget()
                            dispatch = if hzFixed then 207 else 204
                        end
                    elseif dispatch < 206 then
                        if dispatch < 205 then
                            dispatch = if (a1.gyroBrickHz.CFrame.LookVector - a1.alignPartHz.CFrame.LookVector).Magnitude
                                < 0.001 then
                                206
                            else
                                205
                        else
                            hzFixed = false
                            dispatch = 207
                        end
                    elseif dispatch < 207 then
                        hzFixed = true
                        dispatch = 207
                    else
                        vtFixed = a1.vtFixed
                        dispatch = if vtFixed then 213 else 208
                    end
                elseif dispatch < 215 then
                    if dispatch < 211 then
                        if dispatch < 209 then
                            dispatch = if a1.crewAim == nil then 210 else 209
                        elseif dispatch < 210 then
                            vtFixed = a1.crewAim:onTarget()
                            dispatch = if vtFixed then 213 else 210
                        else
                            dispatch = if (a1.gyroBrickVt.CFrame.LookVector - a1.alignPartVt.CFrame.LookVector).Magnitude
                                < 0.001 then
                                212
                            else
                                211
                        end
                    elseif dispatch < 213 then
                        vtFixed = not (dispatch < 212)
                        dispatch = 213
                    elseif dispatch < 214 then
                        v6 = hzFixed and vtFixed
                        dispatch = if not ShellType then 218 else 214
                    else
                        Value_5 = FCS_2.Targeting.Value
                        dispatch = if not v6 then 216 else 215
                    end
                elseif dispatch < 218 then
                    if dispatch < 216 then
                        v8 = "READY"
                        dispatch = 217
                    elseif dispatch < 217 then
                        v8 = "AIMING"
                        dispatch = 217
                    else
                        Value_5.Text = v8
                        dispatch = 218
                    end
                elseif dispatch < 220 then
                    if dispatch < 219 then
                        dispatch = if not v34 then 233 else 219
                    else
                        v7 = TweenService
                        Green = FCS_2.AimingStatus.Value.Green
                        v10 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                        v11 = {}
                        dispatch = if not v6 then 221 else 220
                    end
                elseif dispatch < 221 then
                    v13 = Color3.fromRGB(0, 255, 0)
                    dispatch = if v13 then 222 else 221
                else
                    v13 = Color3.fromRGB(0, 100, 0)
                    dispatch = 222
                end
            elseif dispatch < 331 then
                if dispatch < 278 then
                    if dispatch < 252 then
                        if dispatch < 235 then
                            if dispatch < 228 then
                                if dispatch < 225 then
                                    if dispatch < 223 then
                                        v11.BackgroundColor3 = v13
                                        v7:Create(Green, v10, v11):Play()

                                        v7 = TweenService
                                        Red = FCS_2.AimingStatus.Value.Red
                                        v10 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                                        v11 = {}
                                        dispatch = if not v6 then 224 else 223
                                    elseif dispatch < 224 then
                                        v13 = Color3.fromRGB(100, 0, 0)
                                        dispatch = if v13 then 225 else 224
                                    else
                                        v13 = Color3.fromRGB(255, 0, 0)
                                        dispatch = 225
                                    end
                                elseif dispatch < 226 then
                                    v11.BackgroundColor3 = v13
                                    v7:Create(Red, v10, v11):Play()

                                    dispatch = 233
                                else
                                    dispatch = if dispatch < 227 then
                                        if Distance then 228 else 227
                                    else
                                        if not v1 then 229 else 228
                                end
                            elseif dispatch < 231 then
                                if dispatch < 229 then
                                    FCS_2.Distance.Value.Text = ">" .. a1.range .. "M"
                                    dispatch = 229
                                elseif dispatch < 230 then
                                    dispatch = if not ShellType then 231 else 230
                                else
                                    FCS_2.Targeting.Value.Text = "OFFLINE"
                                    dispatch = 231
                                end
                            elseif dispatch < 233 then
                                if dispatch < 232 then
                                    dispatch = if not v34 then 233 else 232
                                else
                                    TweenService:Create(
                                        FCS_2.AimingStatus.Value.Green,
                                        TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                        {BackgroundColor3 = Color3.fromRGB(0, 100, 0)}
                                    ):Play()

                                    TweenService:Create(
                                        FCS_2.AimingStatus.Value.Red,
                                        TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                        {BackgroundColor3 = Color3.fromRGB(100, 0, 0)}
                                    ):Play()

                                    dispatch = 233
                                end
                            elseif dispatch < 234 then
                                Elev = FCS_2:FindFirstChild("Elev")
                                dispatch = if not Elev then 243 else 234
                            else
                                dispatch = if not v23 then 239 else 235
                            end
                        elseif dispatch < 245 then
                            if dispatch < 242 then
                                if dispatch < 238 then
                                    _next_7 = next
                                    Children, Children_2 = Elev.Value.Ref:GetChildren()
                                    local dispatchExit7 = nil

                                    for k11, i8 in _next_7, Children, Children_2 do
                                        local dispatch8 = 236

                                        while true do
                                            v9 = TweenService
                                            v13 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                                            v14 = {BackgroundColor3 = Color3.fromRGB(200, 0, 0)}

                                            v9:Create(i8, v13, v14):Play()
                                            break
                                        end

                                        if dispatchExit7 then
                                            break
                                        end
                                    end

                                    dispatch = 238
                                else
                                    if not (dispatch < 239) then
                                        _next_8 = next
                                        Children_3, Children_4 = Elev.Value.Ref:GetChildren()
                                        local dispatchExit8 = nil

                                        for k12, i9 in _next_8, Children_3, Children_4 do
                                            local dispatch9 = 240

                                            while true do
                                                v9 = TweenService
                                                v13 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                                                v14 = {BackgroundColor3 = i9:GetAttribute("OrigColor")}

                                                v9:Create(i9, v13, v14):Play()
                                                break
                                            end

                                            if dispatchExit8 then
                                                break
                                            end
                                        end
                                    end

                                    dispatch = 242
                                end
                            elseif dispatch < 243 then
                                Elev.Value.Ref.Position = UDim2.new(0, 0, 0.5 + u0.currentAngleVt / 180, 0)
                                dispatch = 243
                            elseif dispatch < 244 then
                                dispatch = if shared.zoomed.Value ~= true then 266 else 244
                            else
                                v23 = 0.3 * (50 / shared.fovFollow.Value) ^ 0.7
                                ViewportSize = camera.ViewportSize
                                dispatch = if not (0 < ViewportSize.Y) then 246 else 245
                            end
                        elseif dispatch < 248 then
                            if dispatch < 246 then
                                v1 = (math.tan((math.rad(camera.FieldOfView)) / 2))
                                    * math.sqrt(1 + (ViewportSize.X / ViewportSize.Y) ^ 2)
                                dispatch = if v1 then 247 else 246
                            elseif dispatch < 247 then
                                v1 = 0
                                dispatch = 247
                            else
                                dispatch = if not (v1 > 0) then 249 else 248
                            end
                        elseif dispatch < 250 then
                            if dispatch < 249 then
                                v23 = math.min(v23, (math.max(0.13 / v1 - 0.05, 0.02)) * 2)
                                dispatch = 249
                            else
                                shared.scopeBlack.Size = Vector3.new(0.26, 0.26, v23)
                                shared.scopeBlack.Transparency = 0
                                CFrame_5 = shared.GunMount.CFrame
                                v5 = -shared.offsetFiringAngle
                                dispatch = if not shared.FCS then 251 else 250
                            end
                        else
                            v6 = if dispatch < 251 then 0 else 1
                            dispatch = 252
                        end
                    elseif dispatch < 265 then
                        if dispatch < 258 then
                            if dispatch < 255 then
                                if dispatch < 253 then
                                    v4 = v5 * v6
                                    v12 = CFrame_5.LookVector:Cross((Vector3.new(0, 1, 0)))
                                    dispatch = if v12.Magnitude < 0.0001 then 254 else 253
                                elseif dispatch < 254 then
                                    dispatch = if not ((math.abs(v4)) < 1e-06) then 255 else 254
                                else
                                    v2 = CFrame_5
                                    dispatch = 256
                                end
                            elseif dispatch < 256 then
                                v2 = (CFrame.fromAxisAngle(v12.Unit, v4)) * CFrame_5.Rotation
                                    + CFrame_5.Position
                                dispatch = 256
                            elseif dispatch < 257 then
                                v2 = v2:VectorToObjectSpace(camera.CFrame.LookVector)
                                v23 = v2 * -0.1
                                dispatch = if a1.crewRole == "gunner" then 265 else 257
                            else
                                v2 = shared.scopeBlack
                                dispatch = if not shared.FCS then 259 else 258
                            end
                        elseif dispatch < 261 then
                            if dispatch < 259 then
                                v3 = (CFrame.new(shared.rootPart.Position))
                                    * CFrame.Angles(0, math.rad(shared.xAngle), 0)
                                    * CFrame.Angles(math.rad(shared.yAngle), 0, 0)
                                    * CFrame.new(shared.xShake * 0.3, shared.yShake * 0.3, -0.05)
                                dispatch = if v3 then 264 else 259
                            elseif dispatch < 260 then
                                v5 = shared.GunMount.CFrame
                                v6 = -shared.offsetFiringAngle
                                v1 = v5.LookVector:Cross((Vector3.new(0, 1, 0)))
                                dispatch = if v1.Magnitude < 0.0001 then 261 else 260
                            else
                                dispatch = if not ((math.abs(v6)) < 1e-06) then 262 else 261
                            end
                        elseif dispatch < 263 then
                            v4 = if dispatch < 262 then
                                v5
                            else
                                (CFrame.fromAxisAngle(v1.Unit, v6)) * v5.Rotation
                                    + v5.Position
                            dispatch = 263
                        elseif dispatch < 264 then
                            v3 = v4
                                * CFrame.new(shared.xShake * 0.3, shared.yShake * 0.3, -0.05)
                            dispatch = 264
                        else
                            v2.CFrame = v3
                            v2 = shared.scopeGlass
                            v2.CFrame = shared.scopeBlack.CFrame * CFrame.new(0, 0, -0.3)
                                * CFrame.new(v23.X, v23.Y, 0)
                            dispatch = 265
                        end
                    elseif dispatch < 271 then
                        if dispatch < 268 then
                            if dispatch < 266 then
                                v2 = math.clamp(2.5 - shared.baseFov / shared.fovFollow.Value, 1, 2)
                                    * 1
                                shared.scopeGlass.Size = Vector3.new(v2, v2, 0)
                                shared.scopeGlass.sg.ScopeImg.ImageTransparency = 0
                                game.Lighting.DepthOfField.Enabled = true
                                game.Lighting.DepthOfField.FocusDistance = (a1.mouse.Hit.Position - camera.CFrame.Position).Magnitude
                                game.Lighting.DepthOfField.NearIntensity = 64 / shared.fovFollow.Value
                                    / 50
                                game.Lighting.DepthOfField.FarIntensity = 64 / shared.fovFollow.Value
                                    / 50
                                dispatch = 267
                            elseif dispatch < 267 then
                                shared.scopeBlack.Transparency = 1
                                shared.scopeGlass.CFrame = a1.chassis.Gun[a1.chassis.GunStr.Value].Fixed.GunMount.CFrame
                                shared.scopeGlass.sg.ScopeImg.ImageTransparency = 1
                                game.Lighting.DepthOfField.Enabled = false
                                dispatch = 267
                            else
                                v2 = _G.keybindSystem:isActionActive("rangefind")
                                dispatch = if v2 then 270 else 268
                            end
                        elseif dispatch < 269 then
                            v2 = shared.isMobile
                            dispatch = if not v2 then 270 else 269
                        elseif dispatch < 270 then
                            v2 = a1.mouse2Down
                            dispatch = 270
                        else
                            v3 = v2
                            dispatch = if not v3 then 272 else 271
                        end
                    elseif dispatch < 274 then
                        if dispatch < 272 then
                            v3 = not a1.rangefindWasActive
                            dispatch = 272
                        elseif dispatch < 273 then
                            a1.rangefindWasActive = v2
                            dispatch = if shared.FCS then 275 else 273
                        else
                            dispatch = if not v3 then 275 else 274
                        end
                    elseif dispatch < 276 then
                        if dispatch < 275 then
                            a1.rangefindTapCharging = true
                            a1.progressHolderAnim = 0
                            a1.rangefindLatched = false
                            dispatch = 275
                        else
                            dispatch = if not shared.FCS then 277 else 276
                        end
                    elseif dispatch < 277 then
                        v3 = v2
                        dispatch = if v3 then 279 else 277
                    else
                        v3 = not shared.FCS
                        dispatch = if not v3 then 279 else 278
                    end
                elseif dispatch < 304 then
                    if dispatch < 291 then
                        if dispatch < 284 then
                            if dispatch < 281 then
                                if dispatch < 279 then
                                    v3 = a1.rangefindTapCharging
                                    dispatch = 279
                                else
                                    dispatch = if dispatch < 280 then
                                        if not v3 then 285 else 280
                                    else
                                        if not (a1.progressHolderAnim < 1) then 282 else 281
                                end
                            elseif dispatch < 282 then
                                v4 = a1
                                v4.progressHolderAnim = v4.progressHolderAnim + a1_2 / a1.RFTime
                                a1.progressHolderTransparency = math.clamp(a1.progressHolderTransparency - a1_2 * 2, 0.6, 1)
                                a1.progressDistanceAnim.Size = UDim2.new(math.clamp(a1.progressHolderAnim, 0, 1), 0, 1, 0)
                                a1.intChanged.Value = 0
                                dispatch = 286
                            elseif dispatch < 283 then
                                a1.mouse2Down = false
                                dispatch = if a1.rangefindLatched then 284 else 283
                            else
                                a1.intChanged.Value = 1
                                a1.rangefindLatched = true
                                dispatch = 284
                            end
                        elseif dispatch < 287 then
                            if dispatch < 285 then
                                a1.progressHolderTransparency = math.clamp(a1.progressHolderTransparency + a1_2 * 2, 0, 1)
                                a1.rangefindTapCharging = false
                                dispatch = 286
                            elseif dispatch < 286 then
                                a1.progressHolderAnim = 0
                                a1.progressHolderTransparency = math.clamp(a1.progressHolderTransparency + a1_2 * 2, 0, 1)
                                a1.rangefindLatched = false
                                dispatch = 286
                            else
                                a1.distanceLabel.BackgroundTransparency = math.clamp(a1.progressHolderTransparency, 0.8, 1)
                                a1.progressDistanceAnim.BackgroundTransparency = a1.progressHolderTransparency
                                dispatch = if not shared.GunMount then 288 else 287
                            end
                        elseif dispatch < 289 then
                            if dispatch < 288 then
                                v3 = shared.GunMount.Position
                                dispatch = if v3 then 289 else 288
                            else
                                v3 = a1.gyroBrickHz.Position
                                dispatch = 289
                            end
                        elseif dispatch < 290 then
                            v2 = v30
                            dispatch = if v2 then 293 else 290
                        else
                            dispatch = if not u137 then 292 else 291
                        end
                    elseif dispatch < 297 then
                        if dispatch < 294 then
                            if dispatch < 292 then
                                v2 = (CFrame.new(v3)) * u137
                                dispatch = if v2 then 293 else 292
                            elseif dispatch < 293 then
                                v2 = a1.gyroBrickHz.CFrame
                                dispatch = 293
                            else
                                v4 = v31
                                dispatch = if v4 then 297 else 294
                            end
                        elseif dispatch < 295 then
                            dispatch = if not u138 then 296 else 295
                        elseif dispatch < 296 then
                            v4 = (CFrame.new(v3)) * u138
                            dispatch = if v4 then 297 else 296
                        else
                            v4 = a1.gyroBrickVt.CFrame
                            dispatch = 297
                        end
                    elseif dispatch < 300 then
                        if dispatch < 298 then
                            v3 = true
                            dispatch = if v30 ~= nil then 301 else 298
                        elseif dispatch < 299 then
                            dispatch = if u137 ~= nil then 300 else 299
                        else
                            v3 = false
                            dispatch = 301
                        end
                    elseif not (dispatch < 302) then
                        dispatch = if dispatch < 303 then
                            if not u114 then 307 else 303
                        else
                            if not shared.FCS then 305 else 304
                    elseif dispatch < 301 then
                        v3 = true
                        dispatch = 301
                    else
                        dispatch = if not u113 then 307 else 302
                    end
                elseif dispatch < 317 then
                    if dispatch < 310 then
                        if dispatch < 307 then
                            if dispatch < 305 then
                                v31 = u116
                                dispatch = if v31 then 306 else 305
                            elseif dispatch < 306 then
                                v31 = nil
                                dispatch = 306
                            else
                                v10 = u114
                                v7, v8 = buildAimGoalCFrames(a1.hullNode.CFrame:PointToWorldSpace(v10), v31)
                                v2 = v7
                                v4 = v8
                                v3 = true
                                dispatch = 307
                            end
                        elseif dispatch < 308 then
                            v5 = 0
                            v6 = Attribute
                            dispatch = if not v6 then 309 else 308
                        elseif dispatch < 309 then
                            v6 = a1.chassis.Turret:FindFirstChild("AlignPartRoll")
                            dispatch = 309
                        else
                            dispatch = if not v6 then 313 else 310
                        end
                    elseif dispatch < 313 then
                        if dispatch < 311 then
                            v7 = v6:FindFirstChildOfClass("BodyGyro")
                            v8 = v6.CFrame.LookVector
                            dispatch = if not v7 then 313 else 311
                        elseif dispatch < 312 then
                            dispatch = if not ((math.abs(v8.Y)) < 0.99) then 313 else 312
                        else
                            v7.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), v8)
                            v7.MaxTorque = (Vector3.new(math.abs(v8.X), math.abs(v8.Y), (math.abs(v8.Z))))
                                * 10000
                            dispatch = 313
                        end
                    elseif not (dispatch < 315) then
                        dispatch = if dispatch < 316 then
                            if not v6 then 318 else 316
                        else
                            if not v6.Attachment0 then 318 else 317
                    elseif dispatch < 314 then
                        v6 = TurretHinge.Parent:FindFirstChild("GyroHinge")
                        dispatch = if v6 then 315 else 314
                    else
                        v6 = a1.hullNode:FindFirstChild("GyroHinge")
                        dispatch = 315
                    end
                elseif dispatch < 324 then
                    if dispatch < 320 then
                        if dispatch < 318 then
                            WorldAxis = v6.Attachment0.WorldAxis
                            dispatch = if WorldAxis then 319 else 318
                        elseif dispatch < 319 then
                            WorldAxis = a1.hullNode.CFrame.UpVector
                            dispatch = 319
                        else
                            v6 = a1.chassis.Turret:FindFirstChild("AlignPartHz")
                            v8 = v4.LookVector
                            v9 = HingeConstraint.Attachment1.WorldAxis
                            v10 = v9:Dot(WorldAxis)
                            v11 = v9 - WorldAxis * v10
                            dispatch = if not v3 then 342 else 320
                        end
                    elseif dispatch < 322 then
                        dispatch = if dispatch < 321 then
                            if not v6 then 342 else 321
                        else
                            if not (0.0001 < v11.Magnitude) then 342 else 322
                    elseif dispatch < 323 then
                        v9 = v11.Unit
                        v13 = WorldAxis:Cross(v9)
                        v14 = v11.Magnitude * v8:Dot(v9)
                        v9 = v11.Magnitude * v8:Dot(v13)
                        v13 = v10 * v8:Dot(WorldAxis)
                        v15 = math.sqrt(v14 * v14 + v9 * v9)
                        dispatch = if not (v15 > 1e-06) then 342 else 323
                    else
                        v16 = math.atan2(v9, v14)
                        v17 = math.acos((math.clamp(-v13 / v15, -1, 1)))
                        v18 = math.atan2(math.sin(v16 + v17), (math.cos(v16 + v17)))
                        v19 = math.atan2(math.sin(v16 - v17), (math.cos(v16 - v17)))
                        v17 = v2.LookVector - WorldAxis * v2.LookVector:Dot(WorldAxis)
                        v20 = v6.CFrame.LookVector
                            - WorldAxis * v6.CFrame.LookVector:Dot(WorldAxis)
                        dispatch = if not (0.0001 < v17.Magnitude) then 341 else 324
                    end
                elseif dispatch < 327 then
                    if dispatch < 325 then
                        dispatch = if not (0.0001 < v20.Magnitude) then 341 else 325
                    elseif dispatch < 326 then
                        v17 = v17.Unit
                        Unit = v20.Unit
                        u2737 = v8 - WorldAxis * v8:Dot(WorldAxis)

                        function v21(a1) -- Line: 880; upvalues: Unit (ref), WorldAxis (val), u2737 (val)
                            return 0
                                <= ((Unit * math.cos(a1) + (WorldAxis:Cross(Unit)) * math.sin(a1)):Dot(u2737))
                        end

                        dispatch = if 0
                            <= ((Unit * math.cos(v18) + (WorldAxis:Cross(Unit)) * math.sin(v18)):Dot(u2737)) then
                            327
                        else
                            326
                    else
                        v22 = false
                        dispatch = 328
                    end
                elseif dispatch < 329 then
                    if dispatch < 328 then
                        v22 = true
                        dispatch = 328
                    else
                        dispatch = if 0
                            <= ((Unit * math.cos(v19) + (WorldAxis:Cross(Unit)) * math.sin(v19)):Dot(u2737)) then
                            330
                        else
                            329
                    end
                else
                    v24 = not (dispatch < 330)
                    dispatch = 331
                end
            elseif dispatch < 383 then
                if dispatch < 357 then
                    if dispatch < 344 then
                        if dispatch < 337 then
                            if dispatch < 334 then
                                if dispatch < 332 then
                                    dispatch = if not v22 then 334 else 332
                                elseif dispatch < 333 then
                                    dispatch = if v24 then 334 else 333
                                else
                                    v25 = v18
                                    dispatch = 340
                                end
                            elseif dispatch < 335 then
                                dispatch = if not v24 then 337 else 335
                            elseif dispatch < 336 then
                                dispatch = if v22 then 337 else 336
                            else
                                v25 = v19
                                dispatch = 340
                            end
                        elseif dispatch < 340 then
                            if dispatch < 338 then
                                dispatch = if not ((math.abs(v18)) <= math.abs(v19)) then
                                    339
                                else
                                    338
                            else
                                v25 = if dispatch < 339 then v18 else v19
                                dispatch = 340
                            end
                        elseif dispatch < 342 then
                            if dispatch < 341 then
                                v5 = math.atan2((v17:Cross(Unit)):Dot(WorldAxis), (v17:Dot(Unit)))
                                    + v25
                                dispatch = 341
                            else
                                dispatch = 342
                            end
                        elseif dispatch < 343 then
                            v11 = HingeConstraint.Attachment1.WorldAxis
                            v10 = v4.LookVector
                            v8 = v10:Dot(v11)
                            dispatch = if not v6 then 344 else 343
                        else
                            v3 = v6.CFrame.LookVector
                            dispatch = if v3 then 345 else 344
                        end
                    elseif dispatch < 350 then
                        if dispatch < 347 then
                            if dispatch < 345 then
                                v3 = a1.alignPartVt.CFrame.LookVector
                                dispatch = 345
                            elseif dispatch < 346 then
                                v6 = v3 - v11 * v3:Dot(v11)
                                v3 = v10 - v11 * v8
                                v13 = false
                                dispatch = if not (0.001 < v6.Magnitude) then 350 else 346
                            else
                                v13 = false
                                dispatch = if not (0.001 < v3.Magnitude) then 350 else 347
                            end
                        elseif dispatch < 348 then
                            dispatch = if (v6:Dot(v3)) < 0 then 349 else 348
                        else
                            v13 = not (dispatch < 349)
                            dispatch = 350
                        end
                    elseif dispatch < 353 then
                        if dispatch < 351 then
                            dispatch = if 0.0001 < (math.abs(v8)) then 352 else 351
                        elseif dispatch < 352 then
                            dispatch = if not v13 then 359 else 352
                        else
                            v14 = 1 - v11.Y * v11.Y
                            v15 = v6
                            dispatch = if not (v15.Magnitude <= 0.001) then 354 else 353
                        end
                    elseif dispatch < 355 then
                        if dispatch < 354 then
                            v15 = v3
                            dispatch = 354
                        else
                            dispatch = if not (v14 > 1e-06) then 359 else 355
                        end
                    elseif dispatch < 356 then
                        dispatch = if not (0.001 < v15.Magnitude) then 359 else 356
                    else
                        v16 = math.sqrt(v14)
                        v17 = (Vector3.new(0, 1, 0) - v11 * v11.Y) / v16
                        v18 = v11:Cross(v17)
                        dispatch = if not ((v18:Dot(v15)) < 0) then 358 else 357
                    end
                elseif dispatch < 370 then
                    if dispatch < 363 then
                        if dispatch < 360 then
                            if dispatch < 358 then
                                v18 = -v18
                                dispatch = 358
                            elseif dispatch < 359 then
                                v19 = math.clamp(v10.Y / v16, -1, 1)
                                v4 = CFrame.lookAt(v4.Position, v4.Position + (v18 * math.sqrt((math.max(1 - v19 * v19, 0))) + v17 * v19), v4.UpVector)
                                dispatch = 359
                            else
                                dispatch = if not (v32 > 0) then 361 else 360
                            end
                        elseif dispatch < 361 then
                            a1.followPartHz.CFrame = v2 * CFrame.Angles(0, v5, 0)
                            dispatch = 361
                        elseif dispatch < 362 then
                            dispatch = if not (v33 > 0) then 366 else 362
                        else
                            v14 = a1.followPartVt
                            v16 = CFrame.Angles
                            dispatch = if newAngle ~= -45 then 364 else 363
                        end
                    elseif dispatch < 366 then
                        if dispatch < 364 then
                            v17 = 0.7853981633974483
                            dispatch = 365
                        elseif dispatch < 365 then
                            v17 = 0
                            dispatch = 365
                        else
                            v14.CFrame = v4 * v16(v17, 0, 0)
                            dispatch = 366
                        end
                    elseif dispatch < 368 then
                        if dispatch < 367 then
                            v13 = true
                            dispatch = if v30 ~= nil then 371 else 367
                        else
                            v13 = u113
                            dispatch = if not v13 then 371 else 368
                        end
                    elseif dispatch < 369 then
                        dispatch = if u114 ~= nil then 370 else 369
                    else
                        v13 = false
                        dispatch = 371
                    end
                elseif dispatch < 376 then
                    if not (dispatch < 373) then
                        dispatch = if dispatch < 374 then
                            if a1.stabiliserActive then 378 else 374
                        else
                            if dispatch < 375 then
                                if a1.hzFixed then 378 else 375
                            else
                                if a1.trueHullAim then 378 else 376
                    elseif dispatch < 371 then
                        v13 = true
                        dispatch = 371
                    else
                        dispatch = if dispatch < 372 then
                            if not v13 then 378 else 372
                        else
                            if not (v32 > 0) then 378 else 373
                    end
                elseif dispatch < 379 then
                    if dispatch < 377 then
                        dispatch = if not a1.chassis.Turret:FindFirstChild("GyroPartHz") then
                            378
                        else
                            377
                    else
                        if dispatch < 378 then
                            u0.servoTurretYaw = math.deg(v5)
                            TurretHinge.TargetAngle = TurretHinge.Parent.GyroHinge.CurrentAngle
                                + u0.servoTurretYaw
                        else
                            u0.servoTurretYaw = 0
                        end

                        dispatch = 379
                    end
                elseif dispatch < 381 then
                    dispatch = if dispatch < 380 then
                        if not a1.chassis:GetAttribute("DebugAim") then 396 else 380
                    else
                        if not (0.25 < os.clock() - (a1._dbgAimT or 0)) then 396 else 381
                elseif dispatch < 382 then
                    a1._dbgAimT = os.clock()

                    function v13(a1) -- Line: 949; types: a1: vector
                        return (math.deg((math.atan2(-a1.X, -a1.Z))))
                    end

                    v11 = a1.chassis.Turret:FindFirstChild("AlignPartRoll")
                    v10 = a1.chassis.Turret:FindFirstChild("AlignPartHz")
                    v6 = a1.hullNode.CFrame.UpVector.Y
                    v14 = print
                    v15 = string.format
                    v16 = "AIM tilt=%.1f ringHinge=%.1f ringResid=%.2f taYaw=%.2f | hzGoalAz=%.2f hzBrickAz=%.2f | flwHzAz=%.2f turretAz=%.2f | vtErr=%.2f | gunAz=%.2f camAz=%.2f"
                    v17 = math.deg((math.acos((math.clamp(v6, -1, 1)))))
                    dispatch = if not v11 then 383 else 382
                else
                    v18 = v11.HingeConstraint.CurrentAngle
                    dispatch = if v18 then 384 else 383
                end
            elseif dispatch < 409 then
                if dispatch < 396 then
                    if dispatch < 389 then
                        if dispatch < 386 then
                            if dispatch < 384 then
                                v18 = 0
                                dispatch = 384
                            elseif dispatch < 385 then
                                dispatch = if not v11 then 386 else 385
                            else
                                v19 = math.deg((math.asin((math.clamp(v11.CFrame.RightVector.Y, -1, 1)))))
                                dispatch = if v19 then 387 else 386
                            end
                        elseif dispatch < 387 then
                            v19 = 0
                            dispatch = 387
                        elseif dispatch < 388 then
                            v20 = math.deg(v5)
                            v22 = a1.gyroBrickHz.BodyGyro.CFrame.LookVector
                            v21 = math.deg((math.atan2(-v22.X, -v22.Z)))
                            v24 = a1.gyroBrickHz.CFrame.LookVector
                            v22 = math.deg((math.atan2(-v24.X, -v24.Z)))
                            v25 = a1.followPartHz.CFrame.LookVector
                            v24 = math.deg((math.atan2(-v25.X, -v25.Z)))
                            dispatch = if not v10 then 389 else 388
                        else
                            v26 = v10.CFrame.LookVector
                            v25 = math.deg((math.atan2(-v26.X, -v26.Z)))
                            dispatch = if v25 then 390 else 389
                        end
                    elseif dispatch < 392 then
                        if dispatch < 390 then
                            v25 = 0
                            dispatch = 390
                        elseif dispatch < 391 then
                            v26 = math.deg((math.acos((math.clamp(a1.alignPartVt.CFrame.LookVector:Dot(a1.followPartVt.CFrame.LookVector), -1, 1)))))
                            v28 = a1.alignPartVt.CFrame.LookVector
                            v27 = math.deg((math.atan2(-v28.X, -v28.Z)))
                            v29 = camera.CFrame.LookVector

                            v14(v15(v16, v17, v18, v19, v20, v21, v22, v24, v25, v26, v27, (math.deg((math.atan2(-v29.X, -v29.Z))))))

                            v14 = print
                            v15 = string.format
                            v17 = math.deg((math.asin((math.clamp(a1.followPartVt.CFrame.LookVector.Y, -1, 1)))))
                            v18 = math.deg((math.asin((math.clamp(a1.alignPartVt.CFrame.LookVector.Y, -1, 1)))))
                            v19 = HingeConstraint.CurrentAngle
                            v20 = HingeConstraint.LowerAngle
                            v21 = HingeConstraint.UpperAngle
                            dispatch = if not HingeConstraint.LimitsEnabled then 392 else 391
                        else
                            v22 = "L"
                            dispatch = 393
                        end
                    elseif dispatch < 394 then
                        if dispatch < 393 then
                            v22 = "-"
                            dispatch = 393
                        else
                            v14(v15("AIMV elevGoal=%.2f elevGun=%.2f vtAng=%.2f vtLim=[%.1f,%.1f]%s vtVel=%.2f vtResp=%.0f mass=%.1f offAxGoal=%.3f offAxRaw=%.3f", v17, v18, v19, v20, v21, v22, u110, u112, a1.alignPartVt.AssemblyMass, math.deg((math.asin((math.clamp(a1.followPartVt.CFrame.LookVector:Dot(HingeConstraint.Attachment1.WorldAxis), -1, 1))))), (math.deg((math.asin((math.clamp(v8, -1, 1))))))))

                            dispatch = if a1.hzDriveDead then 395 else 394
                        end
                    elseif dispatch < 395 then
                        dispatch = if not a1.vtDriveDead then 396 else 395
                    else
                        print(string.format("AIMLK hzDead=%s vtDead=%s | hzAct=%s hzT=%.2f hzC=%.2f alignHz=%s | vtAct=%s vtT=%.2f vtC=%.2f alignVt=%s", tostring(a1.hzDriveDead), tostring(a1.vtDriveDead), TurretHinge.ActuatorType.Name, TurretHinge.TargetAngle, TurretHinge.CurrentAngle, tostring(a1.alignConsHz.Enabled), HingeConstraint.ActuatorType.Name, HingeConstraint.TargetAngle, HingeConstraint.CurrentAngle, (tostring(a1.alignConsVt.Enabled))))

                        dispatch = 396
                    end
                elseif dispatch < 402 then
                    if not (dispatch < 399) then
                        dispatch = if dispatch < 400 then
                            if not shared.hzMult then 435 else 400
                        else
                            if dispatch < 401 then
                                if not shared.TurretWeight then 435 else 401
                            else
                                if not shared.GunWeight then 435 else 402
                    elseif dispatch < 397 then
                        v14 = a1.hullNode.CFrame
                        v16 = a1.hullNode:GetAttribute("SyncAngVel")
                        dispatch = if v16 then 398 else 397
                    elseif dispatch < 398 then
                        v16 = a1.hullNode.AssemblyAngularVelocity
                        dispatch = 398
                    else
                        v8 = v14:VectorToObjectSpace(v16)
                        v5 = a1.alignPartVt.CFrame:VectorToObjectSpace(a1.alignPartVt.AssemblyAngularVelocity)
                        dispatch = if not shared.HzTraverse then 435 else 399
                    end
                elseif dispatch < 405 then
                    if dispatch < 403 then
                        a1.alignConsHz.RigidityEnabled = false
                        a1.alignConsVt.RigidityEnabled = false
                        v4 = math.clamp(shared.TurretWeight * 1.25 / (shared.TurretWeight + shared.GunWeight), 0, 1)
                        v2 = (TurretHinge.TargetAngle - TurretHinge.CurrentAngle + 180) % 360 - 180
                        dispatch = if not ((math.abs(v2)) < 0.05) then 404 else 403
                    else
                        v3 = if dispatch < 404 then 0 else math.sign(v2)
                        dispatch = 405
                    end
                elseif dispatch < 407 then
                    if dispatch < 406 then
                        v14 = v8.Y
                        dispatch = if v3 == 0 then 407 else 406
                    else
                        dispatch = if not ((math.abs(v14)) < 0.001) then 408 else 407
                    end
                elseif dispatch < 408 then
                    v33 = 0
                    dispatch = 411
                else
                    v32 = math.abs(v14)
                    dispatch = if math.sign(v14) ~= v3 then 410 else 409
                end
            elseif dispatch < 422 then
                if dispatch < 415 then
                    if dispatch < 412 then
                        if dispatch < 410 then
                            v33 = v32
                            dispatch = if v33 then 411 else 410
                        elseif dispatch < 411 then
                            v33 = -v32
                            dispatch = 411
                        else
                            v3 = u0.multval * shared.gunnerMult
                            v16 = shared.HzTraverse * shared.hzMult * v4 * v3
                            dispatch = if not shared.qtune then 413 else 412
                        end
                    elseif dispatch < 413 then
                        v17 = shared.qtune.hz
                        dispatch = if v17 then 414 else 413
                    elseif dispatch < 414 then
                        v17 = 1
                        dispatch = 414
                    else
                        v30 = math.clamp(v16 * v17, 0, 999)
                        v17 = shared.VtTraverse * shared.vtMult * v4 * v3
                        dispatch = if not shared.qtune then 416 else 415
                    end
                elseif dispatch < 418 then
                    if dispatch < 416 then
                        v18 = shared.qtune.vt
                        dispatch = if v18 then 417 else 416
                    elseif dispatch < 417 then
                        v18 = 1
                        dispatch = 417
                    else
                        v16 = v17 * v18
                        dispatch = if not (0 < v5.X) then 419 else 418
                    end
                elseif dispatch < 420 then
                    if dispatch < 419 then
                        v17 = v8.X
                        dispatch = if v17 then 420 else 419
                    else
                        v17 = -v8.X
                        dispatch = 420
                    end
                elseif dispatch < 421 then
                    v14 = math.clamp(v16 + v17, 0, 999)
                    dispatch = if not (u109 < v30) then 422 else 421
                else
                    v4 = 0.2
                    dispatch = 423
                end
            elseif dispatch < 429 then
                if dispatch < 425 then
                    if dispatch < 423 then
                        v4 = 0.2
                        dispatch = 423
                    elseif dispatch < 424 then
                        dispatch = if not (u110 < v14) then 425 else 424
                    else
                        v3 = 2
                        dispatch = 426
                    end
                elseif dispatch < 427 then
                    if dispatch < 426 then
                        v3 = 1
                        dispatch = 426
                    else
                        u109 = u109 + (v30 - u109) * (1 - math.exp(-v4 * a1_2))
                        u110 = u110 + (v14 - u110) * (1 - math.exp(-v3 * a1_2))
                        dispatch = if not (u109 > 0.01) then 428 else 427
                    end
                else
                    v14 = if dispatch < 428 then 70 else 0
                    dispatch = 429
                end
            elseif not (dispatch < 432) then
                if not (dispatch < 434) then
                    if not (dispatch < 435) then
                        return
                    end

                    pcall(function() -- Line: 1027; upvalues: a1 (upval)
                        if a1.hasthermals then
                            a1.lighting.thermal_f(a1, true)
                        end

                        if a1.hasnvd then
                            a1.lighting.nvd_f(a1, true)
                        end
                    end)

                    game.Lighting.DepthOfField.Enabled = false
                    u17:Disconnect()

                    return
                end

                if dispatch < 433 then
                    u111 = u111 + (v14 - u111) * (1 - math.exp(-v4 * a1_2))
                    u112 = u112 + (v30 - u112) * (1 - math.exp(-v3 * a1_2))
                    a1.alignConsHz.MaxAngularVelocity = math.clamp(u109 + v33, 0, 999)
                    a1.alignConsVt.MaxAngularVelocity = u110
                    v17 = u111
                    a1.alignConsHz.Responsiveness = math.max(v17, 1)
                    v17 = u112
                    a1.alignConsVt.Responsiveness = math.max(v17, 1)

                    return
                else
                    dispatch = if not u17 then 435 else 434
                end
            elseif dispatch < 430 then
                dispatch = if not (u110 > 0.01) then 431 else 430
            else
                v30 = if dispatch < 431 then 70 else 0
                dispatch = 432
            end
        end
    end))

    table.insert(shared.turretConns, u17)
end

return u0