-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Camera
-- Decompile time: 73.92 ms

local u0 = {}
local CurrentCamera = workspace.CurrentCamera
local u3 = {}

local function crewSmoothed(a1, a2, a3) -- Line: 15; upvalues: u3 (val)
    if shared.crewRole ~= "gunner" then
        u3[a1] = nil
        return a2
    end

    if shared.crewGhostActive and os.clock() - shared.crewGhostActive < 0.5 then
        u3[a1] = nil
        return a2
    end

    local v1 = u3[a1]

    if v1 == nil then
        u3[a1] = a2
        return a2
    end

    if typeof(a2) == "Vector3" and 50 < (v1 - a2).Magnitude then
        u3[a1] = a2
        return a2
    end

    local v2 = v1 + (a2 - v1) * (1 - math.exp(-24 * a3))
    u3[a1] = v2

    return v2
end

local function crewSmoothedRot(a1, a2, a3) -- Line: 30; upvalues: u3 (val)
    local v1 = u3[a1]

    if v1 == nil then
        u3[a1] = a2
        return a2
    end

    local v2 = v1:Lerp(a2, 1 - (math.exp(-24 * a3)))
    u3[a1] = v2

    return v2
end

local function pitchWorldVertical(a1, a2) -- Line: 41
    local v1 = a1.LookVector:Cross((Vector3.new(0, 1, 0)))

    if not (v1.Magnitude < 0.0001) and not ((math.abs(a2)) < 1e-06) then
        return (CFrame.fromAxisAngle(v1.Unit, a2)) * a1.Rotation + a1.Position
    end

    return a1
end

local function placeCrewScope(a1, a2, a3) -- Line: 49; upvalues: u3 (val), CurrentCamera (val)
    local hullNode = a1.hullNode
    local GunMount = shared.GunMount

    if shared.zoomed.Value == true
        and shared.scopeBlack
        and shared.scopeGlass
        and hullNode
        and typeof(GunMount) == "Instance" then
        local v1, v2, v3
        local Rotation = hullNode:GetRenderCFrame().Rotation
        local hullrot = u3.hullrot

        if hullrot ~= nil then
            local v4 = hullrot:Lerp(Rotation, 1 - (math.exp(-24 * a3)))
            u3.hullrot = v4
            v1 = v4
        else
            u3.hullrot = Rotation
            v1 = Rotation
        end

        local v5 = CFrame.new(a2) * v1
            * ((hullNode.CFrame.Rotation:Inverse()) * GunMount.CFrame.Rotation)
        v1 = shared.offsetFiringAngle or 0
        local v6 = CFrame.new(shared.xShake * 0.3, shared.yShake * 0.3, -0.05)

        if not shared.FCS then
            v3 = -v1
            local v7 = v5.LookVector:Cross((Vector3.new(0, 1, 0)))
            v2 = (if v7.Magnitude < 0.0001 then
                v5
            else
                if not ((math.abs(v3)) < 1e-06) then
                    (CFrame.fromAxisAngle(v7.Unit, v3)) * v5.Rotation + v5.Position
                else
                    v5)
                * v6
        else
            v2 = (CFrame.new(a2)) * CFrame.Angles(0, math.rad(shared.xAngle), 0)
                * CFrame.Angles(math.rad(shared.yAngle), 0, 0)
                * v6
        end

        local v8 = -v1
        v3 = v8 * (if not shared.FCS then 1 else 0)
        v8 = v5.LookVector:Cross((Vector3.new(0, 1, 0)))
        v6 = (if v8.Magnitude < 0.0001 then v5 else if not ((math.abs(v3)) < 1e-06) then (CFrame.fromAxisAngle(v8.Unit, v3)) * v5.Rotation + v5.Position else v5):VectorToObjectSpace(CurrentCamera.CFrame.LookVector)
            * -0.1
        shared.scopeBlack.CFrame = v2
        local scopeGlass = shared.scopeGlass
        scopeGlass.CFrame = v2 * CFrame.new(0, 0, -0.3)
            * CFrame.new(v6.X, v6.Y, 0)
    end
end

function u0.updateCamera(a1, a2, a3)
    -- Line: 70
    -- upvalues: u0 (val), crewSmoothed (val), CurrentCamera (val), placeCrewScope (val)
    local CFrame_2, u362, v1, v2, v3

    if a1.vrService:GetUserCFrameEnabled(Enum.UserCFrame.Head) then
        a1.player:Kick("VR is not supported in this game. (S-110)")
        return
    end

    if not _G.controllingdrone then
        if u0.lzf then
            shared.zoomFollow.Value = u0.lzf
            u0.lzf = nil
        end
    elseif shared.FCS2 then
        if not u0.lzf then
            u0.lzf = shared.zoomFollow.Value
        end

        shared.zoomFollow.Value = 0
    elseif u0.lzf then
        shared.zoomFollow.Value = u0.lzf
        u0.lzf = nil
    end

    local drone = _G.drone and _G.controllingdrone
    local Attribute = a1.hullModel2:GetAttribute("Plane")
    local _shared = shared
    _shared.isPlane = not not Attribute
    local u59 = math.clamp(shared.zoomFollow.Value, 0, 4) / 4
    local u68 = math.clamp(4 - shared.zoomFollow.Value, 0, 4) / 4
    local v4 = shared.CameraHeight or 0

    if drone then
        v4 = 0
    end

    local u85 = (if not Attribute then 0 else 10) + v4 * u59

    if shared.snapCameraAngles then
        shared.snapCameraAngles = nil
        a1.xV.Value = shared.xAngle
        a1.xY.Value = shared.yAngle
    elseif not (shared.CameraSmoothing <= 0.1) then
        v4 = a2 * 5 / math.clamp(shared.CameraSmoothing, 0.1, 10000)
        local xV = a1.xV
        xV.Value = xV.Value + (shared.xAngle - a1.xV.Value) * v4
        local v5 = shared.yAngle - a1.xY.Value

        if not Attribute then
            local xY = a1.xY
            xY.Value = xY.Value + v5 * v4
        else
            v5 = (v5 + 180) % 360 - 180
            a1.xY.Value = (a1.xY.Value + v5 * v4 + 180) % 360 - 180
        end
    else
        a1.xV.Value = shared.xAngle
        a1.xY.Value = shared.yAngle
    end

    if not u0.origTopPoint then
        u0.origTopPoint = a1.topPoint
    end

    local PrimaryPart = drone and _G.drone.PrimaryPart or u0.origTopPoint
    a1.topPoint = PrimaryPart
    local Pivot = drone and _G.drone:GetPivot() or shared.rootPart.CFrame
    local RenderCFrame = drone and _G.drone.PrimaryPart:GetRenderCFrame()
        or shared.rootPart:GetRenderCFrame()
    shared.zAngle = crewSmoothed("roll", RenderCFrame.RightVector.Y, a2)

    if not Attribute then
        v1 = u0
        u0.camRoll = nil
        v1.camRollGoal = nil
    else
        local RightVector = RenderCFrame.RightVector
        local UpVector = RenderCFrame.UpVector
        v2 = math.sqrt(RightVector.Y * RightVector.Y + UpVector.Y * UpVector.Y)
        local camRollGoal = u0.camRollGoal

        if v2 > 0.05 then
            camRollGoal = math.atan2(RightVector.Y, UpVector.Y)
        end

        if camRollGoal then
            v2 = u0.camRollGoal or camRollGoal
            v1 = (camRollGoal - v2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
            u0.camRollGoal = v2 + v1
            local Value_4 = shared.camRollSetting and shared.camRollSetting.Value or 10

            if not (Value_4 <= 0) then
                local v6 = math.clamp(Value_4 / 10, 0, 1) * -0.39 + 0.45
                local camRoll_2 = u0.camRoll or u0.camRollGoal
                u0.camRoll = camRoll_2
                    + (u0.camRollGoal - camRoll_2)
                        * math.clamp(a2 / math.max(v6, 0.001), 0, 1)
            else
                u0.camRoll = 0
            end
        end
    end

    if drone or not a1.chassis:GetAttribute("TurretPopped") then
        if not a1.chassis:GetAttribute("Dead") then
            u0.deadTopOffset = a1.hullNode.CFrame:ToObjectSpace((a1.topPoint:GetRenderCFrame()))
        end

        CFrame_2 = a1.topPoint.CFrame
        u362 = a1.topPoint:GetRenderCFrame()
    else
        v2 = u0
        local deadTopOffset = u0.deadTopOffset
            or a1.hullNode.CFrame:ToObjectSpace((a1.topPoint:GetRenderCFrame()))
        v2.deadTopOffset = deadTopOffset
        local v7 = a1.hullNode.CFrame * u0.deadTopOffset
        CFrame_2 = v7
        u362 = v7
    end

    a1.yVal.Value = u362.Position.Y
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    v2 = CurrentCamera
    local PrimaryPart_2 = drone and _G.drone.PrimaryPart or a1.chassis.PrimaryPart
    v2.CameraSubject = PrimaryPart_2
    v2 = CurrentCamera
    local Value_5 = shared.fovFollow.Value
    v2.FieldOfView = Value_5
        * (1
            + (math.abs(shared.recoilZoom.Value))
                * (if not drone then if not shared.FCS2 then 0.05 else 0.2 else 0.02))

    if shared.zoomed.Value and not shared.BToggle and not drone then
        local TurretStr = a1.chassis:FindFirstChild("TurretStr")
        local Turret = TurretStr
            and a1.chassis:FindFirstChild("Turret")
                and a1.chassis.Turret:FindFirstChild(TurretStr.Value)
        v2 = Turret and Turret:GetAttribute("SightZoom")

        if v2 then
            v3 = shared.baseFov or 48
            local Y_6 = shared.isMobile and math.max(16, v2.Y) or v2.Y
            CurrentCamera.FieldOfView = math.clamp(CurrentCamera.FieldOfView, v3 / Y_6, v3)
        end
    end

    local qonsoleshowing = _G.qonsoleshowing
        or _G.settingsshowing or _G.minimapshowing or shared.lAltPressed
    a1.UserInputService.MouseBehavior = shared.mapDragging
        and Enum.MouseBehavior.LockCurrentPosition
        or qonsoleshowing and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    a1.UserInputService.MouseIconEnabled = qonsoleshowing
    local Position = drone and _G.drone.PrimaryPart:GetRenderCFrame().Position
        or a1.hullNode:GetRenderCFrame().Position
    v3 = crewSmoothed("follow", Vector3.new(Position.X * u59 + u362.Position.X * u68, u362.Position.Y, Position.Z * u59 + u362.Position.Z * u68), a2)

    if v3.X - v3.X == 0 and v3.Y - v3.Y == 0 and v3.Z - v3.Z == 0 then
        local camRoll, v8, v9, v10
        u0.springmod.target = v3
        u0.springmod.zeta = 1

        if not Attribute then
            u0.springmod.omega = 8
        else
            local Magnitude = a1.hullNode.AssemblyLinearVelocity.Magnitude
            local v11 = a1.hullNode.CFrame:VectorToObjectSpace(CurrentCamera.CFrame.LookVector)
            local v12 = math.max(math.abs(v11.Y) * 10, (math.abs(v11.X)) * 10)
            u0.springmod.omega = 1 + Magnitude / 100 + v12 * 100
        end

        u0.springmod:update(a2)

        local wasindrone = not ((u0.springmod.pos - u0.springmod.target).Magnitude < 1000)
            or _G.wasindrone

        if wasindrone then
            if _G.wasindrone then
                _G.wasindrone = false
            end

            u0.springmod.pos = v3
        end

        u0.springY.target = Vector3.new(0, v3.Y, 0)
        u0.springY.zeta = 1
        local v13 = if not drone then 8 else 16
        u0.springY.omega = v13

        u0.springY:update(a2)

        if wasindrone or not ((math.abs(u0.springY.pos.Y - v3.Y)) < 1000) then
            u0.springY.pos = Vector3.new(0, v3.Y, 0)
        end

        if not drone and _G.yfactor and _G.yfactor.Value then end

        u0.cfcam = (CFrame.new(v3.X, v3.Y + (u0.springY.pos.Y - v3.Y) * u59, v3.Z))
            * CFrame.new((u0.springmod.pos.X - v3.X) * u59 / 16, 0, (u0.springmod.pos.Z - v3.Z) * u59 / 16)
        local u856 = shared.recoilZoom.Value / 200 * shared.randomRot

        if not Attribute then
            camRoll = shared.zAngle
        else
            camRoll = u0.camRoll

            if not camRoll then
                camRoll = 0
            end
        end

        if shared.zoomed.Value or shared.FCS2 then
            local Position_4, v14

            if shared.FCS2 then
                v14 = CFrame.new(0, if not shared.FCS2 then 2 else 0, 0)
                Position_4 = CFrame_2:ToWorldSpace(v14).Position or Pivot.Position
            elseif not shared.BToggle then
                Position_4 = Pivot.Position
            else
                v14 = CFrame.new(0, if not shared.FCS2 then 2 else 0, 0)
                Position_4 = CFrame_2:ToWorldSpace(v14).Position or Pivot.Position
            end

            v9 = crewSmoothed("zoom", Position_4, a2)
            local parallaxLookTarget_2 = shared.parallaxLookTarget

            if parallaxLookTarget_2 then
                shared.parallaxLookTarget = nil
                shared.parallaxLockExpire = nil
                shared.parallaxLockLastSet = nil
                shared.parallaxAnchorHullPos = nil
                shared.parallaxLockAccMouse = nil
                shared.parallaxLockFromRenderedCam = nil
                local v15 = parallaxLookTarget_2 - v9

                if 0.01 < v15.Magnitude then
                    local Unit_3 = v15.Unit
                    v14 = math.deg((math.asin((math.clamp(Unit_3.Y, -1, 1)))))
                    shared.yAngle = math.clamp(v14, -80, 80)

                    if (math.abs(v14)) < 70 then
                        local _shared_14 = shared
                        _shared_14.xAngle = math.deg((math.atan2(-Unit_3.X, -Unit_3.Z)))
                    end
                end
            end

            u0.startCFrame = (CFrame.new(v9))
                * CFrame.Angles(0, math.rad(shared.xAngle), 0)
                * CFrame.Angles(math.rad(shared.yAngle), 0, 0)
                * CFrame.Angles(0, 0, u856 * 5 + camRoll)
            CurrentCamera.CFrame = u0.startCFrame
                * CFrame.new(shared.xShake / 3, shared.yShake / 3, shared.zoomFollow.Value + shared.recoilZoom.Value)

            if shared.crewRole == "gunner" then
                placeCrewScope(a1, v9, a2)
            end

            v8 = a2
        else
            local function u877()
                -- Line: 258
                -- upvalues: u0 (upval), u85 (val), a1 (val), u362 (ref), CFrame_2 (ref), u856 (val), camRoll (val)
                -- upvalues: Attribute (val), u59 (val), u68 (val), CurrentCamera (upval)
                if shared.zoomFollow.Value == 0 then
                    u0.startCFrame = (CFrame.new(u362.Position))
                        * CFrame.Angles(0, math.rad(a1.xV.Value), 0)
                        * CFrame.Angles(math.rad(a1.xY.Value - 8.9 + shared.adj), 0, 0)
                        * CFrame.Angles(0, 0, u856 + camRoll)
                    CurrentCamera.CFrame = u0.startCFrame
                        * CFrame.new(shared.xShake, shared.yShake, 0)

                    return
                end

                u0.startCFrame = (CFrame.new(u0.cfcam.Position + Vector3.new(0, u85, 0)))
                    * CFrame.Angles(0, math.rad(a1.xV.Value), 0)
                    * CFrame.Angles(math.rad(a1.xY.Value - 8.9), 0, 0)
                local v1 = u0.startCFrame
                    * CFrame.new(shared.xShake, a1.yVal.Value - u362.Position.Y + shared.yShake, shared.zoomFollow.Value + shared.recoilZoom.Value)
                local v2 = u0.handleCameraCollision(CFrame_2.Position, v1.Position)
                local v3 = u856
                    + camRoll
                        * (if not Attribute then
                            shared.camRollSetting.Value / 10 * u59 + u68
                        else
                            1)
                CurrentCamera.CFrame = (CFrame.new(v2)) * (v1 - v1.Position)
                    * CFrame.Angles(0, 0, v3)
            end

            u877()

            local parallaxLookTarget = shared.parallaxLookTarget

            if not parallaxLookTarget then
                v8 = a2
            else
                local Unit, Unit_2, _shared_10, _shared_11, _shared_12, _shared_13, _shared_7, _shared_8, _shared_9,
                    v16, v17, v18, v19, v20, v21, xAngle_2, yAngle_2
                local parallaxLockLastSet = shared.parallaxLockLastSet
                v13 = parallaxLookTarget

                if shared.parallaxAnchorHullPos then
                    v13 = parallaxLookTarget
                        + (a1.hullNode:GetRenderCFrame().Position - shared.parallaxAnchorHullPos)
                end

                local parallaxLockAccMouse = shared.parallaxLockAccMouse or {x = 0, y = 0}

                if parallaxLockLastSet then
                    parallaxLockAccMouse = {
                        x = parallaxLockAccMouse.x + (shared.xAngle - parallaxLockLastSet.x),
                        y = parallaxLockAccMouse.y + (shared.yAngle - parallaxLockLastSet.y),
                    }
                end

                local xAngle = shared.xAngle
                local yAngle = shared.yAngle
                local Value = a1.xV.Value
                local Value_2 = a1.xY.Value

                if parallaxLockLastSet then
                    v16 = Value - (xAngle - parallaxLockAccMouse.x)
                    v10 = Value_2 - (yAngle - parallaxLockAccMouse.y)
                elseif not shared.parallaxLockFromRenderedCam then
                    v16 = Value - xAngle
                    v10 = Value_2 - yAngle
                else
                    parallaxLockAccMouse = {x = xAngle - Value, y = yAngle - Value_2}
                    v16 = 0
                    v10 = 0
                end

                local function releaseParallaxLock()
                    -- Line: 327
                    -- upvalues: xAngle (val), yAngle (val), a1 (val), Value (val), Value_2 (val), u877 (val)
                    shared.parallaxLookTarget = nil
                    shared.parallaxLockExpire = nil
                    shared.parallaxLockLastSet = nil
                    shared.parallaxAnchorHullPos = nil
                    shared.parallaxLockAccMouse = nil
                    shared.parallaxLockFromRenderedCam = nil
                    local _shared = shared
                    local _shared_2 = shared
                    _shared.xAngle = xAngle
                    _shared_2.yAngle = yAngle
                    a1.xV.Value = Value
                    a1.xY.Value = Value_2

                    u877()
                end

                if not shared.parallaxLockExpire then
                    shared.xAngle = shared.xAngle - parallaxLockAccMouse.x
                    shared.yAngle = shared.yAngle - parallaxLockAccMouse.y
                    a1.xV.Value = shared.xAngle
                    a1.xY.Value = shared.yAngle

                    u877()

                    v18 = math.atan((math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * 0.3333333333333333)
                    v17 = Vector3.new(0, math.sin(v18), -(math.cos(v18)))
                    v18 = v13 - CurrentCamera.CFrame.Position

                    if not (v18.Magnitude < 0.01) then
                        Unit = v18.Unit
                        v19 = CurrentCamera.CFrame:VectorToWorldSpace(v17)

                        if 10
                            < (math.abs((math.deg((math.asin((math.clamp(Unit.Y, -1, 1)))) - (math.asin((math.clamp(v19.Y, -1, 1)))))))) then
                            shared.parallaxLookTarget = nil
                            shared.parallaxLockExpire = nil
                            shared.parallaxLockLastSet = nil
                            shared.parallaxAnchorHullPos = nil
                            shared.parallaxLockAccMouse = nil
                            shared.parallaxLockFromRenderedCam = nil
                            _shared_12 = shared
                            _shared_13 = shared
                            _shared_12.xAngle = xAngle
                            _shared_13.yAngle = yAngle
                            a1.xV.Value = Value
                            a1.xY.Value = Value_2

                            u877()

                            v8 = a2
                        elseif not (Unit.X * Unit.X + Unit.Z * Unit.Z < 0.117) then
                            v8 = a2

                            for i = 1, 6 do
                                v19 = v13 - CurrentCamera.CFrame.Position

                                if v19.Magnitude < 0.01 then
                                    break
                                end

                                Unit_2 = v19.Unit
                                v19 = CurrentCamera.CFrame:VectorToWorldSpace(v17)
                                v20 = (math.asin((math.clamp(Unit_2.Y, -1, 1))))
                                    - math.asin((math.clamp(v19.Y, -1, 1)))
                                v21 = (math.atan2(-Unit_2.X, -Unit_2.Z))
                                    - math.atan2(-v19.X, -v19.Z)

                                if v21 > 3.141592653589793 then
                                    v21 = v21 - 6.283185307179586
                                end

                                if v21 < -3.141592653589793 then
                                    v21 = v21 + 6.283185307179586
                                end

                                if (math.abs(v20)) < 1e-05 and (math.abs(v21)) < 1e-05 then
                                    break
                                end

                                _shared_9 = shared
                                _shared_9.yAngle = math.clamp(shared.yAngle + math.deg(v20), -80, 80)
                                shared.xAngle = shared.xAngle + math.deg(v21)
                                a1.xV.Value = shared.xAngle
                                a1.xY.Value = shared.yAngle

                                u877()
                            end

                            xAngle_2 = shared.xAngle
                            yAngle_2 = shared.yAngle
                            shared.xAngle = xAngle_2 + parallaxLockAccMouse.x
                            _shared_10 = shared
                            _shared_10.yAngle = math.clamp(yAngle_2 + parallaxLockAccMouse.y, -80, 80)
                            a1.xV.Value = xAngle_2 + v16
                            a1.xY.Value = math.clamp(yAngle_2 + v10, -80, 80)

                            u877()

                            shared.parallaxLockAccMouse = parallaxLockAccMouse
                            _shared_11 = shared
                            _shared_11.parallaxLockLastSet = {x = shared.xAngle, y = shared.yAngle}
                        else
                            shared.parallaxLookTarget = nil
                            shared.parallaxLockExpire = nil
                            shared.parallaxLockLastSet = nil
                            shared.parallaxAnchorHullPos = nil
                            shared.parallaxLockAccMouse = nil
                            shared.parallaxLockFromRenderedCam = nil
                            _shared_12 = shared
                            _shared_13 = shared
                            _shared_12.xAngle = xAngle
                            _shared_13.yAngle = yAngle
                            a1.xV.Value = Value
                            a1.xY.Value = Value_2

                            u877()

                            v8 = a2
                        end
                    else
                        shared.parallaxLookTarget = nil
                        shared.parallaxLockExpire = nil
                        shared.parallaxLockLastSet = nil
                        shared.parallaxAnchorHullPos = nil
                        shared.parallaxLockAccMouse = nil
                        shared.parallaxLockFromRenderedCam = nil
                        _shared_7 = shared
                        _shared_8 = shared
                        _shared_7.xAngle = xAngle
                        _shared_8.yAngle = yAngle
                        a1.xV.Value = Value
                        a1.xY.Value = Value_2

                        u877()

                        v8 = a2
                    end
                else
                    v17 = tick()

                    if not (shared.parallaxLockExpire < v17) then
                        shared.xAngle = shared.xAngle - parallaxLockAccMouse.x
                        shared.yAngle = shared.yAngle - parallaxLockAccMouse.y
                        a1.xV.Value = shared.xAngle
                        a1.xY.Value = shared.yAngle

                        u877()

                        v18 = math.atan((math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * 0.3333333333333333)
                        v17 = Vector3.new(0, math.sin(v18), -(math.cos(v18)))
                        v18 = v13 - CurrentCamera.CFrame.Position

                        if not (v18.Magnitude < 0.01) then
                            Unit = v18.Unit
                            v19 = CurrentCamera.CFrame:VectorToWorldSpace(v17)

                            if 10
                                < (math.abs((math.deg((math.asin((math.clamp(Unit.Y, -1, 1)))) - (math.asin((math.clamp(v19.Y, -1, 1)))))))) then
                                shared.parallaxLookTarget = nil
                                shared.parallaxLockExpire = nil
                                shared.parallaxLockLastSet = nil
                                shared.parallaxAnchorHullPos = nil
                                shared.parallaxLockAccMouse = nil
                                shared.parallaxLockFromRenderedCam = nil
                                _shared_12 = shared
                                _shared_13 = shared
                                _shared_12.xAngle = xAngle
                                _shared_13.yAngle = yAngle
                                a1.xV.Value = Value
                                a1.xY.Value = Value_2

                                u877()

                                v8 = a2
                            elseif not (Unit.X * Unit.X + Unit.Z * Unit.Z < 0.117) then
                                v8 = a2

                                for j = 1, 6 do
                                    v19 = v13 - CurrentCamera.CFrame.Position

                                    if v19.Magnitude < 0.01 then
                                        break
                                    end

                                    Unit_2 = v19.Unit
                                    v19 = CurrentCamera.CFrame:VectorToWorldSpace(v17)
                                    v20 = (math.asin((math.clamp(Unit_2.Y, -1, 1))))
                                        - math.asin((math.clamp(v19.Y, -1, 1)))
                                    v21 = (math.atan2(-Unit_2.X, -Unit_2.Z))
                                        - math.atan2(-v19.X, -v19.Z)

                                    if v21 > 3.141592653589793 then
                                        v21 = v21 - 6.283185307179586
                                    end

                                    if v21 < -3.141592653589793 then
                                        v21 = v21 + 6.283185307179586
                                    end

                                    if (math.abs(v20)) < 1e-05 and (math.abs(v21)) < 1e-05 then
                                        break
                                    end

                                    _shared_9 = shared
                                    _shared_9.yAngle = math.clamp(shared.yAngle + math.deg(v20), -80, 80)
                                    shared.xAngle = shared.xAngle + math.deg(v21)
                                    a1.xV.Value = shared.xAngle
                                    a1.xY.Value = shared.yAngle

                                    u877()
                                end

                                xAngle_2 = shared.xAngle
                                yAngle_2 = shared.yAngle
                                shared.xAngle = xAngle_2 + parallaxLockAccMouse.x
                                _shared_10 = shared
                                _shared_10.yAngle = math.clamp(yAngle_2 + parallaxLockAccMouse.y, -80, 80)
                                a1.xV.Value = xAngle_2 + v16
                                a1.xY.Value = math.clamp(yAngle_2 + v10, -80, 80)

                                u877()

                                shared.parallaxLockAccMouse = parallaxLockAccMouse
                                _shared_11 = shared
                                _shared_11.parallaxLockLastSet = {x = shared.xAngle, y = shared.yAngle}
                            else
                                shared.parallaxLookTarget = nil
                                shared.parallaxLockExpire = nil
                                shared.parallaxLockLastSet = nil
                                shared.parallaxAnchorHullPos = nil
                                shared.parallaxLockAccMouse = nil
                                shared.parallaxLockFromRenderedCam = nil
                                _shared_12 = shared
                                _shared_13 = shared
                                _shared_12.xAngle = xAngle
                                _shared_13.yAngle = yAngle
                                a1.xV.Value = Value
                                a1.xY.Value = Value_2

                                u877()

                                v8 = a2
                            end
                        else
                            shared.parallaxLookTarget = nil
                            shared.parallaxLockExpire = nil
                            shared.parallaxLockLastSet = nil
                            shared.parallaxAnchorHullPos = nil
                            shared.parallaxLockAccMouse = nil
                            shared.parallaxLockFromRenderedCam = nil
                            _shared_7 = shared
                            _shared_8 = shared
                            _shared_7.xAngle = xAngle
                            _shared_8.yAngle = yAngle
                            a1.xV.Value = Value
                            a1.xY.Value = Value_2

                            u877()

                            v8 = a2
                        end
                    else
                        shared.parallaxLookTarget = nil
                        shared.parallaxLockExpire = nil
                        shared.parallaxLockLastSet = nil
                        shared.parallaxAnchorHullPos = nil
                        shared.parallaxLockAccMouse = nil
                        shared.parallaxLockFromRenderedCam = nil
                        local _shared_5 = shared
                        local _shared_6 = shared
                        _shared_5.xAngle = xAngle
                        _shared_6.yAngle = yAngle
                        a1.xV.Value = Value
                        a1.xY.Value = Value_2

                        u877()

                        v8 = a2
                    end
                end
            end
        end

        if shared.oPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(0, 0, -5) * v8
        end

        if shared.kPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(-5, 0, 0) * v8
        end

        if shared.lPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(0, 0, 5) * v8
        end

        if shared.iPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(0, -5, 0) * v8
        end

        if shared.semicolonPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(5, 0, 0) * v8
        end

        if shared.pPressed then
            v9 = u0
            v9.fixedCameraOffset = v9.fixedCameraOffset + Vector3.new(0, 5, 0) * v8
        end

        u0.fixedCameraOffset = Vector3.new(math.clamp(u0.fixedCameraOffset.X, -20, 20), math.clamp(u0.fixedCameraOffset.Y, if not shared.FCS2 then -5 else -20, 20), (math.clamp(u0.fixedCameraOffset.Z, -20, 20)))

        if not shared.FCS2 then
            if not shared.FCS2 and _G.drone then
                for k, v in pairs(_G.drone:GetDescendants()) do
                    if v:IsA("BasePart") then
                        if v:GetAttribute("OrigTransp") then
                            v.Transparency = v:GetAttribute("OrigTransp")
                        end
                    elseif v:IsA("Texture") and v:GetAttribute("OrigTransp") then
                        v.Transparency = v:GetAttribute("OrigTransp")
                    end
                end
            end
        elseif _G.drone then
            pcall(function() -- Line: 457; upvalues: a1 (val)
                a1.player.PlayerGui.ScreenGui.DistanceLabelBtn.Visible = false
            end)

            for k4, n in pairs(_G.drone:GetDescendants()) do
                if n:IsA("BasePart") then
                    if not n:GetAttribute("OrigTransp") then
                        v10 = n.Transparency
                        n:SetAttribute("OrigTransp", v10)

                        n.Transparency = 1
                    elseif n:GetAttribute("OrigTransp") then
                        n.Transparency = 1
                    end
                elseif not n:IsA("Texture") then
                    if n:GetAttribute("OrigTransp") then
                        n.Transparency = 1
                    end
                elseif not n:GetAttribute("OrigTransp") then
                    v10 = n.Transparency
                    n:SetAttribute("OrigTransp", v10)

                    n.Transparency = 1
                elseif n:GetAttribute("OrigTransp") then
                    n.Transparency = 1
                end
            end
        elseif not shared.FCS2 and _G.drone then
            for k2, k3 in pairs(_G.drone:GetDescendants()) do
                if k3:IsA("BasePart") then
                    if k3:GetAttribute("OrigTransp") then
                        k3.Transparency = k3:GetAttribute("OrigTransp")
                    end
                elseif k3:IsA("Texture") and k3:GetAttribute("OrigTransp") then
                    k3.Transparency = k3:GetAttribute("OrigTransp")
                end
            end
        end

        if shared.cToggle then
            CurrentCamera.CFrame = a1.hullNode.CFrame
                * CFrame.new(u0.fixedCameraOffset * 2)
                * CFrame.Angles(0, math.rad(a1.xV.Value), 0)
                * CFrame.Angles(math.rad(a1.xY.Value - 8.9), 0, 0)
        end
    end
end

function u0.lookForward(a1) -- Line: 485
    if a1 and a1.hullNode then
        local LookVector = a1.hullNode.CFrame.LookVector
        local _shared = shared
        _shared.xAngle = math.deg((math.atan2(-LookVector.X, -LookVector.Z)))
        shared.yAngle = 0

        if a1.xV then
            a1.xV.Value = shared.xAngle
        end

        if a1.xY then
            a1.xY.Value = shared.yAngle
        end
    end
end

function u0.init(a1) -- Line: 500; upvalues: u0 (val)
    u0.springm = require(game.ReplicatedStorage.SpringModule)
    u0.springmod = u0.springm.new(a1.topPoint.Position, a1.topPoint.Position)
    u0.springY = u0.springm.new(a1.topPoint.Position, a1.topPoint.Position)
    local v1 = u0
    u0.fixedCameraOffset = Vector3.new(4, 0, 4)
    v1.origTopPoint = nil
    local v2 = u0
    v1 = u0
    local v3 = u0
    local TweenService = game:GetService("TweenService")
    v2.tweening = false
    v1.tweening2 = false
    v3.ts = TweenService
    a1.xV.Value = shared.xAngle
    a1.xY.Value = shared.yAngle
    local _shared = shared

    function _shared.lookForwardCam() -- Line: 511; upvalues: u0 (upval), a1 (val)
        u0.lookForward(a1)
    end

    local lookForwardCam = shared.lookForwardCam

    a1.chassis.Destroying:Once(function() -- Line: 517; upvalues: lookForwardCam (val), u0 (upval)
        if shared.lookForwardCam == lookForwardCam then
            shared.lookForwardCam = nil
        end

        for k, v in pairs(u0) do
            if type(v) == "function" then
                u0[k] = nil
            end
        end
    end)

    shared.parallaxLookTarget = nil
    shared.parallaxLockExpire = nil
    shared.parallaxLockLastSet = nil
    shared.parallaxAnchorHullPos = nil
    shared.parallaxLockAccMouse = nil
    shared.parallaxLockFromRenderedCam = nil
    local u68 = RaycastParams.new()

    function u0.handleCameraCollision(a1_2, a2) -- Line: 538; upvalues: a1 (val), u68 (val)
        local v1 = a2 - a1_2
        local Magnitude = v1.Magnitude
        local Unit = v1.Unit
        u68.ExcludeInstances = {
            workspace.VehiclesSim,
            a1.chassis,
            _G.drone,
            a1.player.Character,
        }
        local v2 = workspace:Raycast(a1_2, v1, u68)
        local Instance = v2 and v2.Instance
        local Position = v2 and v2.Position or a1_2 + v1

        if v2 then
            local Normal = v2.Normal
        end

        if Instance and Instance.CanCollide then
            return a1_2 + Unit * ((Position - a1_2).Magnitude - 0.5)
        end

        return a2
    end

    shared.runserviceXD:BindToRenderStep(
        "cam",
        Enum.RenderPriority.Camera.Value + 3,
        function(a1_2) -- Line: 561; upvalues: a1 (val), u0 (upval)
            if a1.chassis and a1.chassis:FindFirstChild("HullNode") then
                if a1.player
                    and a1.player.PlayerGui:FindFirstChild("Warnings")
                    and a1.player.PlayerGui.Warnings:FindFirstChild("LOS") then
                    local v1 = false
                    local LOS = a1.player.PlayerGui.Warnings.LOS

                    for k, v in pairs(workspace.Projectiles:GetChildren()) do
                        if v:HasTag("own")
                            and v:GetAttribute("HasLoS") == false
                            and not v:GetAttribute("Inactive") then
                            v1 = true
                            break
                        end
                    end

                    if not v1 then
                        if not u0.tweening then
                            u0.tweening = true
                            u0.ts:Create(
                                LOS,
                                TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                                {TextTransparency = 1, TextStrokeTransparency = 1}
                            ):Play()

                            task.spawn(function() -- Line: 605; upvalues: u0 (upval)
                                task.wait(0.35)

                                u0.tweening = false
                            end)
                        end
                    elseif not u0.tweening then
                        u0.tweening = true
                        u0.ts:Create(
                            LOS,
                            TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                            {TextTransparency = 0.15, TextStrokeTransparency = 0.8}
                        ):Play()

                        task.spawn(function() -- Line: 595; upvalues: u0 (upval)
                            task.wait(0.35)

                            u0.tweening = false
                        end)
                    end
                end

                if a1.player
                    and a1.player.PlayerGui:FindFirstChild("Warnings")
                    and a1.player.PlayerGui.Warnings:FindFirstChild("IRCM") then
                    local IRCMInterfereing = _G.IRCMInterfereing
                    local IRCM = a1.player.PlayerGui.Warnings.IRCM

                    if not IRCMInterfereing then
                        if not u0.tweening2 then
                            u0.tweening2 = true
                            u0.ts:Create(
                                IRCM,
                                TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                                {TextTransparency = 1, TextStrokeTransparency = 1}
                            ):Play()

                            task.spawn(function() -- Line: 632; upvalues: u0 (upval)
                                task.wait(0.35)

                                u0.tweening2 = false
                            end)
                        end
                    elseif not u0.tweening2 then
                        u0.tweening2 = true
                        u0.ts:Create(
                            IRCM,
                            TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                            {TextTransparency = 0.15, TextStrokeTransparency = 0.8}
                        ):Play()

                        task.spawn(function() -- Line: 622; upvalues: u0 (upval)
                            task.wait(0.35)

                            u0.tweening2 = false
                        end)
                    end
                end

                u0.updateCamera(a1, a1_2)

                return
            end

            if a1.player
                and a1.player.PlayerGui:FindFirstChild("Warnings")
                and a1.player.PlayerGui.Warnings:FindFirstChild("LOS") then
                u0.ts:Create(
                    a1.player.PlayerGui.Warnings.LOS,
                    TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {TextTransparency = 1, TextStrokeTransparency = 1}
                ):Play()
            end

            if a1.player
                and a1.player.PlayerGui:FindFirstChild("Warnings")
                and a1.player.PlayerGui.Warnings:FindFirstChild("IRCM") then
                u0.ts:Create(
                    a1.player.PlayerGui.Warnings.IRCM,
                    TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    {TextTransparency = 1, TextStrokeTransparency = 1}
                ):Play()
            end

            shared.RemoveTankFunc()
            shared.runserviceXD:UnbindFromRenderStep("cam")
        end
    )
end

return u0