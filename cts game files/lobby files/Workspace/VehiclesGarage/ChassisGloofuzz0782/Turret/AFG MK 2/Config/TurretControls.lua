-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls
-- Decompile time: 485.02 ms

local Camera, CollectionService, GunMount, HullNode, Inputs, Interior, Model, Model_2, Model_3, Part, Size, Sounds,
    TweenService, Value_6, Value_7, Value_8, Weld, WeldConstraint, captureBinoParallax, createAndDestroyPart,
    getAdjustedDistanceEyeball, gunweight_3, heyo, keyPressUpdate, makeFireLabel, map, repairFuncs, scopeBlack,
    scopeGlass, turretweight_2, u1236, u1392, u1452, u1454, u1852, u1966, u2512, u3199, u3625, u3641, u4096, u4165,
    u4219, u4228, u4239, u4249, u4295, u4318, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
    v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37
local dispatch = 0

while true do
    if dispatch < 91 then
        if dispatch < 38 then
            if dispatch < 19 then
                if dispatch < 9 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                u4096 = {}
                                shared.sightReady = false
                                u4096.PS = game:GetService("PhysicsService")
                                u4096.gs = game:GetService("GuiService")

                                game:GetService("RunService")

                                u4096.UserInputService = game:GetService("UserInputService")
                                u4096.UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens
                                u4096.chassis = script.Parent.Parent.Parent.Parent
                                u4096.player = game.Players.LocalPlayer
                                u4096.mouse = u4096.player:GetMouse()
                                u4096.gyroBrickHz = (u4096.chassis:WaitForChild("Turret")):WaitForChild("GyroPartHz")
                                u4096.gyroBrickVt = (u4096.chassis:WaitForChild("Turret")):WaitForChild("GyroPartVt")
                                u4096.alignPartHz = (u4096.chassis:WaitForChild("Turret")):WaitForChild("AlignPartHz")
                                u4096.alignPartVt = (u4096.chassis:WaitForChild("Turret")):WaitForChild("AlignPartVt")
                                u4096.topPoint = nil
                                u4096.guiCreatorMS = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
                                u4096.viewportHud = require(game.ReplicatedStorage.VehicleModuleScripts:WaitForChild("ViewportHud"))
                                u4096.frameBox = game.Players.LocalPlayer.PlayerGui.SSG.FrameBox
                                u4096.hullNode = u4096.chassis.HullNode

                                u4096.chassis.Destroying:Once(function() -- Line: 25; upvalues: u4096 (val)
                                    u4096.crew = nil

                                    if u4096.lighting then
                                        u4096.lighting.thermalsenabled = false
                                        u4096.lighting.disarmSpawnWatch()
                                    end

                                    for k, v in pairs(u4096) do
                                        if typeof(v) == "Instance"
                                            and v ~= u4096.player
                                            and v ~= u4096.chassis then
                                            u4096[k] = nil
                                        end
                                    end
                                end)

                                u4096.debris = game:GetService("Debris")
                                u4096.vrService = game:GetService("VRService")
                                u4096.hzLimitX = tonumber((string.split(u4096.chassis.Turret[u4096.chassis.TurretStr.Value].Config.HzLimits.Value, ","))[2])
                                v10 = false
                                dispatch = if u4096.chassis.Hull[u4096.chassis.HullStr.Value]:GetAttribute("HullAim")
                                    ~= true then
                                    5
                                else
                                    1
                            else
                                v10 = false
                                dispatch = if u4096.chassis.Hull[u4096.chassis.HullStr.Value]:GetAttribute("TD")
                                    ~= true then
                                    5
                                else
                                    2
                            end
                        elseif dispatch < 3 then
                            dispatch = if u4096.hzLimitX < 70 then 4 else 3
                        else
                            v10 = false
                            dispatch = 5
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
                            v10 = true
                            dispatch = 5
                        else
                            u4096.trueHullAim = v10
                            require(script:WaitForChild("Globals"))(u4096)

                            function u4096.bailOut() -- Line: 49; upvalues: u4096 (val)
                                if u4096.chassis and u4096.chassis:GetAttribute("Dead") ~= true then
                                    if shared.fkeyhb then
                                        shared.fkeyhb:Disconnect()
                                    end

                                    if shared.fkeyhb2 then
                                        shared.fkeyhb2:Disconnect()
                                    end

                                    if shared.jkeyhb then
                                        shared.jkeyhb:Disconnect()
                                    end

                                    game.ReplicatedStorage.Bail:FireServer(u4096.crewAttr)
                                end
                            end

                            TweenService = game:GetService("TweenService")
                            u4096.lighting = require(script:WaitForChild("Lighting"))

                            u4096.lighting.init(u4096)

                            Inputs = require(game.ReplicatedStorage.VehicleModuleScripts.Inputs)
                            dispatch = if not (((u4096.chassis:WaitForChild("Turret")):WaitForChild(u4096.chassis.TurretStr.Value)):WaitForChild("Turret")):FindFirstChild("TopPoint") then
                                7
                            else
                                6
                        end
                    elseif dispatch < 7 then
                        u4096.topPoint = ((u4096.chassis:WaitForChild("Turret")):WaitForChild(u4096.chassis.TurretStr.Value)):WaitForChild("Turret").TopPoint
                        dispatch = 8
                    elseif dispatch < 8 then
                        u4096.topPoint = ((u4096.chassis:WaitForChild("Hull")):WaitForChild(u4096.chassis.HullStr.Value)):WaitForChild("Hull").TopPoint
                        dispatch = 8
                    else
                        function Weld(a1, a2) -- Line: 88
                            local WeldConstraint = Instance.new("WeldConstraint")
                            WeldConstraint.Part0 = a1
                            WeldConstraint.Part1 = a2
                            WeldConstraint.Parent = a1

                            return WeldConstraint
                        end

                        Model = u4096.chassis.Turret:FindFirstChildWhichIsA("Model")
                        Model_2 = u4096.chassis.Hull:FindFirstChildWhichIsA("Model")
                        Model_3 = u4096.chassis.Gun:FindFirstChildWhichIsA("Model")
                        u4096.turretModelReal = Model
                        u4096.hullModelReal = Model_2
                        u4096.gunModelReal = Model_3
                        dispatch = if workspace:GetAttribute("UseQhassisV5") == true then 10 else 9
                    end
                elseif dispatch < 14 then
                    if dispatch < 11 then
                        u4165 = not (dispatch < 10)
                        dispatch = 11
                    elseif dispatch < 12 then
                        heyo = u4096.chassis.HullNode:FindFirstChild("heyo")
                        dispatch = if heyo then 14 else 12
                    elseif dispatch < 13 then
                        heyo = u4096.chassis.Turret.GyroPartRoll:FindFirstChild("heyo")
                        dispatch = if heyo then 14 else 13
                    else
                        heyo = warn("no heyo...")
                        dispatch = 14
                    end
                elseif dispatch < 16 then
                    if dispatch < 15 then
                        dispatch = if not u4165 then 22 else 15
                    else
                        Value_6 = u4096.turretModelReal.Config.TurretWeight.Value
                        Value_7 = u4096.gunModelReal.Config.GunWeight.Value
                        v36 = Value_6 * 100
                        Value_8 = u4096.hullModelReal.Config.HzPos.Value
                        Part = Instance.new("Part")
                        Part.Name = "TurretGunBallast"
                        Part.CollisionGroup = "1IGNORED"
                        Part.Transparency = 1
                        Part.CanCollide = false
                        Part.CanQuery = false
                        Part.CanTouch = false
                        v1 = u4096.chassis.Turret:FindFirstChild("Bounding Box", true)
                        dispatch = if not v1 then 17 else 16
                    end
                elseif dispatch < 17 then
                    Size = v1.Size
                    dispatch = if Size then 18 else 17
                elseif dispatch < 18 then
                    Size = Vector3.new(6, 6, 6)
                    dispatch = 18
                else
                    Part.Size = Size
                    v2 = math.max(v36 / (Part.Size.X * Part.Size.Y * Part.Size.Z), 0.0001)
                    Part.CustomPhysicalProperties = PhysicalProperties.new(v2, 0, 0)
                    Part.CFrame = u4096.chassis.HullNode.CFrame * CFrame.new(Value_8)
                    Part.Parent = u4096.chassis.Turret
                    HullNode = u4096.chassis.HullNode
                    v2 = Instance.new("WeldConstraint")
                    v2.Part0 = Part
                    v2.Part1 = HullNode
                    v2.Parent = Part
                    u4096.turretweight = Part
                    u4096.gunweight = Part
                    u4096.gunMountPart = u4096.gunModelReal:FindFirstChild("GunMount", true)
                    u4096.gunBrickPart = u4096.gunModelReal:FindFirstChild("GunBrick", true)
                    dispatch = if not u4096.gunMountPart then 21 else 19
                end
            elseif dispatch < 28 then
                if dispatch < 23 then
                    if dispatch < 21 then
                        if dispatch < 20 then
                            dispatch = if not u4096.gunBrickPart then 21 else 20
                        else
                            v1 = Instance.new("Attachment")
                            v1.Name = "GunWeightForce"
                            v1.Parent = u4096.chassis.HullNode
                            u4096.gunWeightMass = Value_7 * 100
                            u4096.gunWeightFullForce = u4096.gunWeightMass * workspace.Gravity
                            v37 = Instance.new("VectorForce")
                            v37.Name = "GunWeightForce"
                            v37.Attachment0 = v1
                            v37.RelativeTo = Enum.ActuatorRelativeTo.World
                            v37.ApplyAtCenterOfMass = false
                            v37.Force = Vector3.new(0, -u4096.gunWeightFullForce, 0)
                            v37.Parent = u4096.chassis.HullNode
                            u4096.gunWeightAttach = v1
                            u4096.gunWeightForce = v37
                            dispatch = 29
                        end
                    elseif dispatch < 22 then
                        warn("[TurretControls] gun-weight force skipped: missing GunMount/GunBrick")

                        dispatch = 29
                    else
                        u4096.turretweight = Instance.new("Part")
                        u4096.turretweight.CFrame = heyo.WorldCFrame
                        u4096.turretweight.Name = "alignturretweight"
                        u4096.turretweight.CollisionGroup = "1IGNORED"
                        u4096.turretweight.CustomPhysicalProperties = PhysicalProperties.new(math.clamp(u4096.turretModelReal.Config.TurretWeight.Value * 100 / 125, 0.0001, (1 / 0)), 0, 0)
                        dispatch = if not (script.Parent.TurretWeight.Value <= 0.01) then 24 else 23
                    end
                elseif dispatch < 25 then
                    if dispatch < 24 then
                        u4096.turretweight.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
                    else
                        u4096.turretweight.Size = Vector3.new(5, 5, 5)
                    end

                    dispatch = 25
                elseif dispatch < 26 then
                    u4096.turretweight.Transparency = 1
                    u4096.gunweight = Instance.new("Part")
                    u4096.gunweight.CollisionGroup = "1IGNORED"
                    u4096.gunweight.Transparency = 1
                    dispatch = if not (u4096.gunModelReal.Config.GunWeight.Value < 0.05) then
                        27
                    else
                        26
                else
                    if dispatch < 27 then
                        u4096.gunweight.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
                    else
                        u4096.gunweight.Size = Vector3.new(3, 3, 3)
                    end

                    dispatch = 28
                end
            elseif dispatch < 33 then
                if dispatch < 30 then
                    if dispatch < 29 then
                        u4096.gunweight.CustomPhysicalProperties = PhysicalProperties.new(math.max(u4096.gunModelReal.Config.GunWeight.Value * 100 / 27, 0.01), 0, 0)
                        u4096.gunweight.Name = "aligngunweight"
                        u4096.gunweight.CFrame = u4096.turretweight.CFrame
                            * CFrame.new(0, -(u4096.turretModelReal.Config.VtPos.Value.Z + u4096.turretModelReal.Config.GunPos.Value.Z + u4096.gunModelReal.Fixed.GunMount.Attachment.Position.Z / 3), 0)
                        gunweight_3 = u4096.gunweight
                        turretweight_2 = u4096.turretweight
                        WeldConstraint = Instance.new("WeldConstraint")
                        WeldConstraint.Part0 = gunweight_3
                        WeldConstraint.Part1 = turretweight_2
                        WeldConstraint.Parent = gunweight_3
                        u4096.gunweight.Parent = u4096.chassis.Turret
                        u4096.attac = Instance.new("Attachment", u4096.chassis.HullNode)
                        u4096.attachmentT = Instance.new("Attachment", u4096.turretweight)
                        u4096.attac.Name = "XDAttach"
                        u4096.attac.Orientation = Vector3.new(0, 0, 90)
                        u4096.attachmentT.Orientation = Vector3.new(90, 0, 0)
                        u4096.attac.Position = heyo.Position
                            + Vector3.new(0, u4096.turretModelReal.Config.VtPos.Value.Y - u4096.turretModelReal.Config.GunPos.Value.Y)
                        u4096.hingeC = Instance.new("HingeConstraint", u4096.chassis.HullNode)
                        u4096.hingeC.Name = "HingeC"
                        u4096.hingeC.Attachment0 = u4096.attac
                        u4096.hingeC.Attachment1 = u4096.attachmentT
                        u4096.hingeC.ActuatorType = Enum.ActuatorType.Servo
                        u4096.hingeC.ServoMaxTorque = 10000
                        u4096.hingeC.AngularSpeed = 10
                        u4096.hingeC.AngularResponsiveness = 200
                        u4096.vecf = Instance.new("VectorForce", u4096.turretweight)
                        u4096.vecf.Attachment0 = u4096.attachmentT
                        u4096.vecf.Enabled = false
                        u4096.turretweight.Parent = u4096.chassis.Turret
                        dispatch = 29
                    else
                        function map(a1, a2, a3, a4, a5, a6) -- Line: 225
                            local v1 = (a1 - a2) / (a3 - a2) * (a5 - a4) + a4

                            if not a6 then
                                return v1
                            end

                            if a4 < a5 then
                                return (math.max(math.min(v1, a5), a4))
                            end

                            return (math.max(math.min(v1, a4), a5))
                        end

                        u4096.crewAttr = {}
                        Camera = workspace.Camera
                        u4096.camera = Camera
                        u4096.smokeMS = require(game.ReplicatedStorage.VehicleModuleScripts.Smoke)
                        u4096.flareMS = require(game.ReplicatedStorage.VehicleModuleScripts.Flare)
                        u4096.smokeTbl = u4096.smokeMS.initSmoke(u4096.chassis)
                        u4096.countermeasureTbl = u4096.flareMS.initCountermeasures(u4096.chassis)
                        u4096.xV = Instance.new("NumberValue")
                        u4096.xY = Instance.new("NumberValue")

                        require(script:WaitForChild("CoreCall"))(u4096)

                        u4096.mouse2Down = false
                        u4096.mouse1Down = false
                        u4096.moduleTable = require(game.ReplicatedStorage:WaitForChild("module_tbl"))
                        u4096.crewTable = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
                        u4096._rModuleHandler = game.ReplicatedStorage:WaitForChild("ModuleHandler", 5)
                        u4096._rAmmoExp = game.ReplicatedStorage:WaitForChild("ReplicatorAmmoExplosion", 5)
                        u4096._rRepCrew = game.ReplicatedStorage:WaitForChild("ReplaceCrew", 5)
                        u4096._rFiredot = game.ReplicatedStorage:WaitForChild("FireDoT", 5)
                        u4096._rFireHandler = game.ReplicatedStorage:WaitForChild("XDFire", 5)
                        u4096.tweenValue = Instance.new("NumberValue")
                        u4096.tweenValue.Value = 0
                        u4219 = {}
                        u4228 = {}
                        u4239 = {}
                        u4249 = {}
                        u4096.beamTrax = {}
                        shared.AmmoKO = false
                        shared.onFire = false
                        u4096.gui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
                        u4096.gui.IgnoreGuiInset = true
                        u4096.gui.ScreenInsets = Enum.ScreenInsets.None
                        u4096.gui.Name = "ViewPort"
                        u4096.gui.DisplayOrder = 1

                        u4096.gui:AddTag("dronehide")

                        u4096.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                        v2 = Instance.new("Frame", u4096.gui)
                        v2.ZIndex = 0
                        v2.Size = UDim2.new(0.35, 0, 0.35, 0)
                        v2.SizeConstraint = Enum.SizeConstraint.RelativeYY
                        v2.BackgroundColor3 = Color3.fromRGB()
                        v2.BackgroundTransparency = 0.7
                        v2.AnchorPoint = Vector2.new(0, 1)
                        v2.Position = UDim2.new(0, 0, 1, 0)
                        v3 = Instance.new("UICorner", v2)
                        v3.CornerRadius = UDim.new(1, 0)
                        shared.ui2 = v2
                        shared.ui3 = shared.ui2:Clone()
                        shared.ui3.Parent = shared.ui2.Parent
                        shared.ui3.BackgroundTransparency = 1
                        shared.ui3.ZIndex = 2

                        u4096.guiCreatorMS.setBarAnchor(v2)

                        v3 = Instance.new("UIPadding", u4096.gui)
                        v3.PaddingBottom = UDim.new(0, 10)
                        v3.PaddingLeft = UDim.new(0, 10)
                        v3.PaddingRight = UDim.new(0, 10)
                        v3.PaddingTop = UDim.new(0, 10)
                        u4096.binocFrame = u4096.chassis.Turret:FindFirstChildWhichIsA("Model").Config.Binocs:Clone()
                        u4096.binocFrame.Parent = u4096.player.PlayerGui:WaitForChild("Other")
                        dispatch = if not shared.isMobile then 31 else 30
                    end
                elseif dispatch < 31 then
                    u4096.binocFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
                    u4096.binocFrame.Size = UDim2.new(1, 20, 1, 20)
                    dispatch = 31
                elseif dispatch < 32 then
                    u4295 = 0
                    v7 = heyo.Parent.TurretHinge
                    u4096.storeSpeedHz = heyo.Parent.TurretHinge.AngularSpeed
                    u4096.storeSpeedVt = u4096.chassis.Turret.AlignPartVt.HingeConstraint.AngularSpeed
                    u4096.runservice = game:GetService("RunService")
                    shared.runserviceXD = u4096.runservice
                    v6 = script.Parent.Stabiliser.Value
                    u4096.stabiliser = script.Parent.Stabiliser
                    v5 = u4096.chassis:WaitForChild("Turret")
                    v4 = v5.GyroPartHz
                    v3 = v5.GyroPartVt
                    v8 = nil
                    v9 = nil
                    u4096.hullModelConfig = nil
                    u4096.gunModelConfig = nil
                    dispatch = if not workspace:FindFirstChild("VehiclesGarage") then 33 else 32
                else
                    dispatch = if not _G.testing then 36 else 33
                end
            elseif dispatch < 35 then
                if dispatch < 34 then
                    u4096.gunModelConfig = (u4096.chassis.Gun:WaitForChild(u4096.chassis.GunStr.Value)):WaitForChild("Config")
                    u4096.hullModelConfig = (u4096.chassis.Hull:WaitForChild(u4096.chassis.HullStr.Value)):WaitForChild("Config")
                    dispatch = if not (u4096.chassis.Hull:WaitForChild(u4096.chassis.HullStr.Value)):GetAttribute("TD") then
                        35
                    else
                        34
                else
                    v8 = script.Parent.HzTraverse.Value
                        * (math.clamp(u4096.hullModelConfig.HullWeight.Value / 3 / (2 * u4096.gunModelConfig.GunWeight.Value), 0, 1))
                            ^ 2
                    v9 = script.Parent.VtTraverse.Value
                        * (math.clamp(u4096.hullModelConfig.HullWeight.Value / 3 / (2 * u4096.gunModelConfig.GunWeight.Value), 0, 1))
                            ^ 2
                    dispatch = 36
                end
            elseif dispatch < 36 then
                v8 = script.Parent.HzTraverse.Value
                    * (math.clamp(3 * script.Parent.TurretWeight.Value / (10 * u4096.gunModelConfig.GunWeight.Value), 0, 1))
                        ^ 2
                v9 = script.Parent.VtTraverse.Value
                    * (math.clamp(3 * script.Parent.TurretWeight.Value / (10 * u4096.gunModelConfig.GunWeight.Value), 0, 1))
                        ^ 2
                dispatch = 36
            elseif dispatch < 37 then
                u4096.followPartHz = Instance.new("Part", v5)
                u4096.followPartHz.Name = "FollowPartHz"
                u4096.followPartHz.CollisionGroup = "1IGNORED"
                u4096.followPartHz.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
                u4096.followPartHz.Size = Vector3.new(1, 1, 1)
                u4096.followPartHz.Transparency = 1
                u4096.followPartHz.Massless = true
                u4096.followPartHz.Anchored = true
                u4096.followPartHz.CFrame = v4.CFrame

                ;(u4096.followPartHz:GetPropertyChangedSignal("Anchored")):Connect(function()
                    -- Line: 364
                    -- upvalues: u4096 (val)
                    if not u4096.followPartHz.Anchored then
                        u4096.followPartHz.Anchored = true
                    end
                end)

                u4096.followPartHzAttach = Instance.new("Attachment", u4096.followPartHz)
                u4096.alignConsHz = Instance.new("AlignOrientation", u4096.alignPartHz)
                u4096.alignConsHz.MaxAngularVelocity = v8
                u4096.alignConsHz.PrimaryAxisOnly = true
                u4096.alignConsHz.Enabled = v6
                u4096.alignConsHz.AlignType = Enum.AlignType.PrimaryAxisParallel
                u4096.alignConsHz.Attachment0 = Instance.new("Attachment", u4096.alignPartHz)
                u4096.alignConsHz.Attachment1 = u4096.followPartHzAttach

                function visualiseRay(a1, a2) -- Line: 381; types: a1: userdata, a2: number
                    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
                    ConeHandleAdornment.Adornee = workspace.Terrain
                    ConeHandleAdornment.CFrame = a1
                    ConeHandleAdornment.Height = a2
                    ConeHandleAdornment.Color3 = Color3.new()
                    ConeHandleAdornment.Radius = 0.5
                    ConeHandleAdornment.Transparency = 0.5
                    ConeHandleAdornment.Parent = workspace.Projectiles

                    return ConeHandleAdornment
                end

                u4096.followPartVt = Instance.new("Part", v5)
                u4096.followPartVt.Name = "FollowPartVt"
                u4096.followPartVt.CollisionGroup = "1IGNORED"
                u4096.followPartVt.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
                u4096.followPartVt.Size = Vector3.new(1, 1, 1)
                u4096.followPartVt.Transparency = 1
                u4096.followPartVt.Massless = true
                u4096.followPartVt.Anchored = true
                u4096.followPartVt.CFrame = v3.CFrame

                ;(u4096.followPartVt:GetPropertyChangedSignal("Anchored")):Connect(function()
                    -- Line: 403
                    -- upvalues: u4096 (val)
                    if not u4096.followPartVt.Anchored then
                        u4096.followPartVt.Anchored = true
                    end
                end)

                u4096.alignConsVt = Instance.new("AlignOrientation", u4096.alignPartVt)
                u4096.alignConsVt.Enabled = v6
                dispatch = if not shared.crewRole then 38 else 37
            else
                u4096.alignConsHz.Enabled = false
                u4096.alignConsVt.Enabled = false
                dispatch = 38
            end
        elseif dispatch < 57 then
            if dispatch < 47 then
                if dispatch < 42 then
                    if dispatch < 40 then
                        if dispatch < 39 then
                            u4096.alignConsVt.MaxAngularVelocity = v9
                            u4096.alignConsVt.PrimaryAxisOnly = true
                            u4096.alignConsVt.AlignType = Enum.AlignType.PrimaryAxisParallel
                            u4096.attachment00 = Instance.new("Attachment", u4096.alignPartVt)
                            u4096.attachment11 = Instance.new("Attachment", u4096.followPartVt)
                            u4096.alignConsVt.Attachment0 = u4096.attachment00
                            u4096.alignConsVt.Attachment1 = u4096.attachment11
                            u4096.attachment00.Name = "attachment00"
                            u4096.attachment11.Name = "attachment11"
                            u4096.attachment00.Orientation = Vector3.new(90, 90, 0)
                            u4096.attachment11.Orientation = Vector3.new(90, 90, 0)
                            u4096.alignConsHz.MaxTorque = 10000
                            u4096.alignConsVt.MaxTorque = 1000
                            u4096.alignConsHz.Responsiveness = 70
                            u4096.alignConsVt.Responsiveness = 70

                            function v9(a1) -- Line: 433
                                local v1, v2 = string.match(a1, "([^,]+),([^,]+)")
                                local v3 = false

                                if v1 ~= nil then
                                    v3 = (tonumber(v1)) == tonumber(v2)
                                end

                                return v3
                            end

                            v11 = u4096.trueHullAim
                            dispatch = if v11 then 43 else 39
                        else
                            v13, v14 = string.match(u4096.turretModelReal.Config.HzLimits.Value, "([^,]+),([^,]+)")
                            v11 = false
                            dispatch = if v13 == nil then 43 else 40
                        end
                    elseif dispatch < 41 then
                        dispatch = if (tonumber(v13)) == tonumber(v14) then 42 else 41
                    else
                        v11 = false
                        dispatch = 43
                    end
                elseif dispatch < 44 then
                    if dispatch < 43 then
                        v11 = true
                        dispatch = 43
                    else
                        u4096.hzFixed = v11
                        v13, v14 = string.match(u4096.turretModelReal.Config.VtLimits.Value, "([^,]+),([^,]+)")
                        v11 = false
                        dispatch = if v13 == nil then 47 else 44
                    end
                elseif dispatch < 45 then
                    dispatch = if (tonumber(v13)) == tonumber(v14) then 46 else 45
                else
                    v11 = not (dispatch < 46)
                    dispatch = 47
                end
            elseif dispatch < 52 then
                if dispatch < 49 then
                    if dispatch < 48 then
                        u4096.vtFixed = v11
                        dispatch = if not u4096.hzFixed then 49 else 48
                    else
                        u4096.alignConsHz.Enabled = false
                        dispatch = 49
                    end
                elseif dispatch < 50 then
                    dispatch = if not u4096.vtFixed then 51 else 50
                elseif dispatch < 51 then
                    u4096.alignConsVt.Enabled = false
                    dispatch = 51
                else
                    CollectionService = game:GetService("CollectionService")
                    u4096.cs = CollectionService
                    u4318 = CollectionService:GetTagged("SmokeObj")
                    v6 = (CollectionService:GetInstanceAddedSignal("SmokeObj")):Connect(function(a1)
                        -- Line: 452
                        -- upvalues: u4318 (val)
                        table.insert(u4318, a1)
                    end)
                    v5 = (CollectionService:GetInstanceRemovedSignal("SmokeObj")):Connect(function(a1)
                        -- Line: 455
                        -- upvalues: u4318 (val)
                        local v1 = table.find(u4318, a1)

                        if v1 then
                            local v2 = #u4318
                            u4318[v1] = u4318[v2]
                            u4318[v2] = nil
                        end
                    end)
                    dispatch = if not shared.turretConns then 53 else 52
                end
            elseif dispatch < 54 then
                if dispatch < 53 then
                    table.insert(shared.turretConns, v6)
                    table.insert(shared.turretConns, v5)

                    dispatch = 53
                else
                    u1236 = RaycastParams.new()

                    function u4096.segmentRay(a1, a2, a3, a4) -- Line: 469; upvalues: u4318 (val), u1236 (val)
                        if a3 and a4 then
                            for i, v in ipairs(u4318) do
                                table.insert(a3, v)
                            end
                        end

                        u1236.ExcludeInstances = a3 or {}
                        local v1 = a2 - a1
                        local v2 = workspace:Raycast(a1, v1, u1236)

                        if v2 then
                            return v2.Instance, v2.Position, a1, v1, v2.Normal
                        end

                        return nil, a2, a1, v1, nil
                    end

                    u4096.MiscCtrlTbl = {}
                    u4096.HzHingeCtrlTbl = {}
                    u4096.VtHingeCtrlTbl = {}

                    function v5(a1, a2) -- Line: 491; upvalues: TweenService (val)
                        local u6 = Instance.new("Part", workspace.Projectiles)
                        u6.Anchored = true
                        u6.CollisionGroup = "1IGNORED"
                        u6.Size = Vector3.new(0.10000000149011612, 0.10000000149011612, 0.10000000149011612)
                        u6.Color = a2
                        u6.Position = a1

                        TweenService:Create(
                            u6,
                            TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Transparency = 1}
                        ):Play()

                        task.delay(
                            0.05,
                            function() -- Line: 503; upvalues: u6 (val)
                                u6:Destroy()
                            end
                        )
                    end

                    u4096.range = (tonumber((u4096.turretModelReal:GetAttribute("Range"))))
                    u4096.rayLength = 50

                    u4096.guiCreatorMS.createFCSGui(u4096.frameBox, u4096.range)

                    u4096.hasthermals = false
                    u4096.hasnvd = false
                    u4096.thermals = u4096.turretModelReal:GetAttribute("Thermals")
                    dispatch = if not u4096.thermals then 57 else 54
                end
            elseif dispatch < 55 then
                dispatch = if not (1 <= u4096.thermals) then 57 else 55
            elseif dispatch < 56 then
                dispatch = if not (u4096.thermals <= 3) then 57 else 56
            else
                u4096.hasthermals = true
                u4096.guiCreatorMS.createThermalsGui(u4096.frameBox)

                dispatch = 57
            end
        elseif dispatch < 66 then
            if dispatch < 61 then
                if dispatch < 59 then
                    if dispatch < 58 then
                        shared.canusedrone = false
                        dispatch = if u4096.turretModelReal:GetAttribute("Drone") then 59 else 58
                    else
                        dispatch = if not u4096.hullModelReal:GetAttribute("Drone") then 60 else 59
                    end
                elseif dispatch < 60 then
                    shared.canusedrone = true
                    shared.dronevertical = nil
                    shared.dronethrottle = nil
                    shared.dronesteer = nil
                    _G.drone = nil
                    _G.controllingdrone = false
                    _G.droneexpended = false
                    _G.dronehideinitial = {}

                    u4096.guiCreatorMS.createDroneGui(u4096.frameBox, u4096.chassis)

                    task.spawn(function()
                        -- Line: 539
                        -- upvalues: u4096 (val), CollectionService (val), TweenService (val)
                        local err, success
                        local u50 = _G.resupcooldown or 30
                        local chassis = u4096.chassis
                        local frameBox = u4096.frameBox
                        local THEME = game.ReplicatedStorage:WaitForChild("THEME")
                        local u54 = UDim2.new(1, 0, 0, 0)
                        local u55 = 0
                        local u56 = os.clock()
                        local u57 = nil
                        local u58 = (-1 / 0)

                        local function onOwnedCap() -- Line: 552; upvalues: chassis (val), u4096 (upval)
                            local CapPoints = workspace:FindFirstChild("CapPoints")
                            local PrimaryPart = chassis.PrimaryPart
                            local player = u4096.player

                            if CapPoints and PrimaryPart and player and player.Team then
                                local Attribute, v1
                                local v2 = (player.Team.Name:gsub(" ", "")) .. "Tix"

                                for i, v in ipairs(CapPoints:GetChildren()) do
                                    v1 = v:FindFirstChild("CapCircle")

                                    if v1 and v1:IsA("BasePart") then
                                        Attribute = v:GetAttribute(v2)

                                        if Attribute
                                            and Attribute >= 36
                                            and (PrimaryPart.Position - v1.Position).Magnitude
                                                <= v1.Size.X / 2 then
                                            return true
                                        end
                                    end
                                end

                                return false
                            end

                            return false
                        end

                        local function onResupplyPad()
                            -- Line: 576
                            -- upvalues: chassis (val), CollectionService (upval)
                            local _workspace
                            local PrimaryPart = chassis.PrimaryPart

                            if not PrimaryPart then
                                return false
                            end

                            if chassis:GetAttribute("OnResupplyPad") ~= nil then
                                return true
                            end

                            for i, v in ipairs(CollectionService:GetTagged("resup_point")) do
                                if v:IsA("BasePart") then
                                    _workspace = workspace

                                    if v:IsDescendantOf(_workspace)
                                        and (PrimaryPart.Position - v.Position).Magnitude
                                            <= v.Size.Z / 2 then
                                        return true
                                    end
                                end
                            end

                            return false
                        end

                        while chassis do
                            if not chassis.Parent then
                                break
                            end

                            task.wait(0.1)

                            if not chassis.Parent then
                                break
                            end

                            success, err = pcall(function()
                                -- Line: 599
                                -- upvalues: frameBox (val), u57 (ref), TweenService (upval), u56 (ref)
                                -- upvalues: onOwnedCap (val), onResupplyPad (val), u58 (ref), chassis (val), u55 (ref)
                                -- upvalues: u50 (val), THEME (val), u54 (val)
                                local v1
                                local v2 = frameBox and shared.barTile(frameBox, "Drone")
                                local LoadingBar = v2 and v2:FindFirstChild("LoadingBar")
                                local img = v2 and v2:FindFirstChild("img")
                                v2 = not not _G.droneexpended

                                if v2 ~= u57 then
                                    u57 = v2

                                    if img then
                                        v1 = TweenService
                                        local v3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                        local v4 = {}
                                        local v5 = v2 and Color3.fromRGB(90, 90, 90)
                                            or Color3.fromRGB(255, 255, 255)
                                        v4.ImageColor3 = v5

                                        v1:Create(img, v3, v4):Play()
                                    end
                                end

                                local v6 = os.clock()
                                v1 = v6 - u56
                                u56 = v6

                                if onOwnedCap() or onResupplyPad() then
                                    u58 = v6
                                end

                                local v7 = v6 - u58 <= 3

                                if v2 and not chassis:GetAttribute("Dead") and v7 then
                                    u55 = math.min(u55 + v1, u50)

                                    if LoadingBar then
                                        LoadingBar.BackgroundColor3 = THEME.Value
                                        LoadingBar.BackgroundTransparency = 0.5
                                        LoadingBar.Size = UDim2.new(1, 0, u55 / u50, 0)
                                    end

                                    if u50 <= u55 then
                                        _G.droneexpended = false
                                        u55 = 0

                                        if LoadingBar then
                                            LoadingBar.Size = u54
                                            return
                                        end
                                    end

                                    return
                                end

                                if not v2 then
                                    u55 = 0

                                    if LoadingBar and LoadingBar.Size ~= u54 then
                                        LoadingBar.Size = u54
                                    end
                                end
                            end)

                            if not success then
                                warn("drone replenish tick failed:", err)
                            end
                        end
                    end)

                    dispatch = 60
                else
                    u4096.nightvision = u4096.turretModelReal:GetAttribute("NightVision")
                    dispatch = if not u4096.nightvision then 65 else 61
                end
            elseif dispatch < 63 then
                dispatch = if dispatch < 62 then
                    if not (1 <= u4096.nightvision) then 64 else 62
                else
                    if not (u4096.nightvision <= 3) then 64 else 63
            elseif dispatch < 64 then
                u4096.hasnvd = true
                u4096.guiCreatorMS.createNightVisionGui(u4096.frameBox)

                dispatch = 65
            elseif dispatch < 65 then
                warn("NIGHT VISION GEN OUT OF RANGE")

                dispatch = 65
            else
                v5 = u4096.turretModelReal:GetAttribute("ThirdPersonNVD")
                v12 = u4096.hasnvd
                dispatch = if not v12 then 69 else 66
            end
        elseif dispatch < 81 then
            if dispatch < 68 then
                if dispatch < 67 then
                    dispatch = if v5 ~= false then 68 else 67
                else
                    v12 = false
                    dispatch = 69
                end
            elseif dispatch < 69 then
                v12 = true
                dispatch = 69
            elseif dispatch < 80 then
                u4096.thirdpersonnvd = v12
                u4096.hasdeployradar = false
                v5 = false
                local dispatchExit = nil

                for i2, i3 in ipairs(u4096.chassis:GetDescendants()) do
                    local dispatch2 = 70

                    while true do
                        if dispatch2 < 74 then
                            if dispatch2 < 72 then
                                dispatch2 = if dispatch2 < 71 then
                                    if not i3:IsA("Folder") then 74 else 71
                                else
                                    if i3.Name ~= "Deploy" then 74 else 72
                            else
                                if not (dispatch2 < 73) then
                                    u4096.hasdeployradar = true
                                    v5 = true
                                    break
                                end

                                dispatch2 = if i3:GetAttribute("DeployRadar") == nil then 74 else 73
                            end
                        elseif dispatch2 < 76 then
                            if dispatch2 < 75 then
                                if not i3:IsA("BasePart") then
                                    break
                                else
                                    dispatch2 = 75
                                end
                            elseif i3.Name ~= "Radar" then
                                break
                            else
                                dispatch2 = 76
                            end
                        elseif dispatch2 < 77 then
                            dispatch2 = if i3:GetAttribute("Search") then 78 else 77
                        else
                            if not (dispatch2 < 78) then
                                v5 = true
                                break
                            end

                            if not i3:GetAttribute("Track") then
                                break
                            else
                                dispatch2 = 78
                            end
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = 80
            else
                dispatch = if not v5 then 82 else 81
            end
        elseif dispatch < 88 then
            if dispatch < 82 then
                u4096.guiCreatorMS.createDeployRadarGui(u4096.frameBox, u4096.chassis)

                dispatch = 82
            else
                u1392 = nil
                local dispatchExit2 = nil

                for i4, j in ipairs(u4096.chassis:GetDescendants()) do
                    local dispatch3 = 83

                    while true do
                        if not (dispatch3 < 85) then
                            if not (dispatch3 < 86) then
                                u1392 = j
                                dispatchExit2 = 88
                                break
                            end

                            if j:GetAttribute("DeployThing") == nil then
                                break
                            else
                                dispatch3 = 86
                            end
                        elseif dispatch3 < 84 then
                            if not j:IsA("Folder") then
                                break
                            else
                                dispatch3 = 84
                            end
                        elseif j.Name ~= "Deploy" then
                            break
                        else
                            dispatch3 = 85
                        end
                    end

                    if dispatchExit2 then
                        break
                    end
                end

                if not dispatchExit2 then end

                dispatch = 88
            end
        elseif dispatch < 89 then
            dispatch = if not u1392 then 95 else 89
        elseif dispatch < 90 then
            u4096.guiCreatorMS.createDeployThingGui(u4096.frameBox, u4096.chassis)

            v5 = u4096.chassis:FindFirstChild("HullNode")
            v4 = u4096.chassis.Turret:FindFirstChild("GyroPartRoll")
            dispatch = if not v5 then 91 else 90
        else
            u1452 = v5:FindFirstChild("TurretHinge")
            dispatch = if u1452 then 93 else 91
        end
    elseif dispatch < 242 then
        if dispatch < 182 then
            if dispatch < 172 then
                if dispatch < 95 then
                    if dispatch < 93 then
                        if dispatch < 92 then
                            u1452 = v4
                            dispatch = if not u1452 then 93 else 92
                        else
                            u1452 = v4:FindFirstChild("TurretHinge")
                            dispatch = 93
                        end
                    elseif dispatch < 94 then
                        dispatch = if not u1452 then 95 else 94
                    else
                        u1454 = {
                            LimitsEnabled = u1452.LimitsEnabled,
                            LowerAngle = u1452.LowerAngle,
                            UpperAngle = u1452.UpperAngle,
                        }

                        function v4() -- Line: 704; upvalues: u1392 (ref), u1452 (val), u1454 (val)
                            local Attribute = u1392:GetAttribute("HzTraverseDeployed")

                            if u1392:GetAttribute("DeployThing") == true
                                and typeof(Attribute) == "Vector2" then
                                u1452.LimitsEnabled = true
                                u1452.UpperAngle = math.max(Attribute.X, Attribute.Y)
                                u1452.LowerAngle = math.min(Attribute.X, Attribute.Y)

                                return
                            end

                            u1452.UpperAngle = u1454.UpperAngle
                            u1452.LowerAngle = u1454.LowerAngle
                            u1452.LimitsEnabled = u1454.LimitsEnabled
                        end

                        v4()
                        table.insert(shared.turretConns, ((u1392:GetAttributeChangedSignal("DeployThing")):Connect(v4)))

                        dispatch = 95
                    end
                elseif dispatch < 169 then
                    if dispatch < 166 then
                        v12 = {}
                        shared.repairSpecialName = {}
                        u4096.secondaryMslTbl = {}

                        function u4096.findPerpendicularPoint(a1, a2, a3) -- Line: 727
                            local v1 = a2 - a1
                            local v2 = a3 - a1
                            local Unit = v1.Unit

                            return a1 + Unit * math.clamp(v2:Dot(Unit), 0, v1.Magnitude)
                        end

                        function u4096.hasLineOfSight(a1, a2) -- Line: 738
                            local Unit = (a2.Position - a1).Unit
                            local Magnitude = (a2.Position - a1).Magnitude
                            local v1 = RaycastParams.new()
                            v1.ExcludeInstances = {workspace.Vehicles, workspace.Drones}
                            v1.IgnoreWater = true
                            local v2 = workspace:Raycast(a1, Unit * Magnitude, v1)
                            local Instance_2 = v2 and v2.Instance
                            local Position = v2 and v2.Position or a1 + Unit * Magnitude

                            if Instance_2 and (Position - a1).Magnitude < Magnitude then
                                return false
                            end

                            return true
                        end

                        game:GetService("ReplicatedStorage")

                        u4096.haslws = false
                        u4096.hasbattery = false

                        u4096.guiCreatorMS.createTeamPing(u4096.frameBox)

                        v14 = next
                        v15, v16 = u4096.chassis:GetDescendants()
                        local dispatchExit3 = nil

                        for k, k2 in v14, v15, v16 do
                            local dispatch4 = 96

                            while true do
                                if dispatch4 < 130 then
                                    if dispatch4 < 113 then
                                        if dispatch4 < 104 then
                                            if dispatch4 < 100 then
                                                if dispatch4 < 98 then
                                                    if dispatch4 < 97 then
                                                        dispatch4 = if not k2:IsA("Beam") then 98 else 97
                                                    else
                                                        table.insert(u4096.beamTrax, k2)

                                                        dispatch4 = 104
                                                    end
                                                elseif dispatch4 < 99 then
                                                    dispatch4 = if k2.Name ~= "MiscAll" then 100 else 99
                                                else
                                                    table.insert(u4096.MiscCtrlTbl, k2)

                                                    dispatch4 = 104
                                                end
                                            elseif dispatch4 < 102 then
                                                if dispatch4 < 101 then
                                                    dispatch4 = if k2.Name ~= "VtSight" then 102 else 101
                                                else
                                                    table.insert(u4096.VtHingeCtrlTbl, k2)

                                                    dispatch4 = 104
                                                end
                                            elseif dispatch4 < 103 then
                                                dispatch4 = if k2.Name ~= "HzSight" then 104 else 103
                                            else
                                                table.insert(u4096.HzHingeCtrlTbl, k2)

                                                dispatch4 = 104
                                            end
                                        elseif not (dispatch4 < 108) then
                                            dispatch4 = if dispatch4 < 110 then
                                                if dispatch4 < 109 then
                                                    if k2.Name == "APS" then 115 else 109
                                                else
                                                    if k2.Name == "APS Radar" then 115 else 110
                                            else
                                                if dispatch4 < 111 then
                                                    if k2.Name == "LWS" then 115 else 111
                                                else
                                                    if dispatch4 < 112 then
                                                        if k2.Name == "MAW" then 115 else 112
                                                    else
                                                        if k2.Name == "IRCM" then 115 else 113
                                        elseif not (dispatch4 < 106) then
                                            dispatch4 = if dispatch4 < 107 then
                                                if not k2:IsA("BasePart") then 116 else 107
                                            else
                                                if k2.Name == "Radar" then 115 else 108
                                        elseif dispatch4 < 105 then
                                            dispatch4 = if k2.Name ~= "Seeker" then 106 else 105
                                        else
                                            require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("IRModule")).initializeSeeker(k2)

                                            dispatch4 = 106
                                        end
                                    elseif dispatch4 < 121 then
                                        if dispatch4 < 117 then
                                            if dispatch4 < 115 then
                                                dispatch4 = if dispatch4 < 114 then
                                                    if k2.Name == "Secondary" then 115 else 114
                                                else
                                                    if k2.Name ~= "Jammer" then 116 else 115
                                            elseif dispatch4 < 116 then
                                                v19 = (k2.Name:gsub(" ", ""))
                                                    .. (k2:GetAttribute("PartRef")) .. "Repairing"
                                                shared[v19] = false

                                                table.insert(shared.repairSpecialName, v19)

                                                dispatch4 = 116
                                            else
                                                dispatch4 = if not k2:IsA("Model") then 119 else 117
                                            end
                                        elseif not (dispatch4 < 119) then
                                            dispatch4 = if dispatch4 < 120 then
                                                if not k2:IsA("BasePart") then 122 else 120
                                            else
                                                if k2.Name ~= "MAW" then 122 else 121
                                        elseif dispatch4 < 118 then
                                            dispatch4 = if k2.Name ~= "APS" then 119 else 118
                                        else
                                            table.insert(v12, k2)

                                            dispatch4 = 119
                                        end
                                    elseif dispatch4 < 125 then
                                        if not (dispatch4 < 123) then
                                            dispatch4 = if dispatch4 < 124 then
                                                if k2.Name ~= "Sensor" then 126 else 124
                                            else
                                                if k2:GetAttribute("_rwrInitDone") then 126 else 125
                                        elseif dispatch4 < 122 then
                                            maw = require(script:WaitForChild("MAW"))
                                            maw.init(u4096.chassis)

                                            v19 = "MAW" .. k2:GetAttribute("PartRef")
                                            shared[v19] = false

                                            table.insert(shared.repairSpecialName, v19)

                                            dispatch4 = 122
                                        else
                                            dispatch4 = if not k2:IsA("BasePart") then 126 else 123
                                        end
                                    elseif dispatch4 < 127 then
                                        if dispatch4 < 126 then
                                            k2:SetAttribute("_rwrInitDone", true)
                                            require(script:WaitForChild("Sensor")).init(u4096.chassis, k2)

                                            v19 = "Sensor" .. k2:GetAttribute("PartRef")
                                            shared[v19] = false

                                            table.insert(shared.repairSpecialName, v19)

                                            dispatch4 = 126
                                        else
                                            dispatch4 = if not k2:IsA("BasePart") then 129 else 127
                                        end
                                    elseif dispatch4 < 128 then
                                        dispatch4 = if k2.Name ~= "LWS" then 129 else 128
                                    elseif dispatch4 < 129 then
                                        u4096.haslws = true
                                        lws = require(script:WaitForChild("LWS"))

                                        lws.init(u4096.chassis, k2)

                                        v19 = "LWS" .. k2:GetAttribute("PartRef")
                                        shared[v19] = false

                                        table.insert(shared.repairSpecialName, v19)

                                        dispatch4 = 129
                                    else
                                        dispatch4 = if not k2:IsA("BasePart") then 133 else 130
                                    end
                                elseif dispatch4 < 147 then
                                    if dispatch4 < 138 then
                                        if dispatch4 < 134 then
                                            if dispatch4 < 132 then
                                                dispatch4 = if dispatch4 < 131 then
                                                    if k2.Name ~= "Battery" then 133 else 131
                                                else
                                                    if u4096.hasbattery then 133 else 132
                                            elseif dispatch4 < 133 then
                                                u4096.hasbattery = true
                                                require(script:WaitForChild("Battery")).init(u4096, k2)

                                                dispatch4 = 133
                                            else
                                                dispatch4 = if not k2:IsA("BasePart") then 136 else 134
                                            end
                                        elseif not (dispatch4 < 136) then
                                            dispatch4 = if dispatch4 < 137 then
                                                if k2.Name ~= "Radar" then 140 else 137
                                            else
                                                if not k2:GetAttribute("Health") then 140 else 138
                                        elseif dispatch4 < 135 then
                                            dispatch4 = if k2.Name ~= "Missile" then 136 else 135
                                        else
                                            table.insert(u4096.secondaryMslTbl, k2)

                                            dispatch4 = 136
                                        end
                                    elseif dispatch4 < 142 then
                                        if not (dispatch4 < 140) then
                                            dispatch4 = if dispatch4 < 141 then
                                                if k2.Name ~= "Radio" then 143 else 141
                                            else
                                                if not k2:GetAttribute("Health") then 143 else 142
                                        elseif dispatch4 < 139 then
                                            dispatch4 = if shared.crewRole == "driver" then 140 else 139
                                        else
                                            require(script:WaitForChild("Radar")).init(u4096, k2)

                                            dispatch4 = 140
                                        end
                                    elseif dispatch4 < 144 then
                                        if dispatch4 < 143 then
                                            u4096.guiCreatorMS.createScoutingGui(u4096.frameBox)

                                            dispatch4 = 143
                                        else
                                            dispatch4 = if k2:IsA("BasePart") then 147 else 144
                                        end
                                    elseif dispatch4 < 145 then
                                        dispatch4 = if k2:IsA("Part") then 147 else 145
                                    elseif dispatch4 < 146 then
                                        dispatch4 = if k2:IsA("UnionOperation") then 147 else 146
                                    elseif not k2:IsA("MeshPart") then
                                        break
                                    else
                                        dispatch4 = 147
                                    end
                                elseif dispatch4 < 156 then
                                    if dispatch4 < 151 then
                                        if dispatch4 < 149 then
                                            dispatch4 = if dispatch4 < 148 then
                                                if not k2:GetAttribute("TotalHealth") then 151 else 148
                                            else
                                                if k2.Name ~= "Cannon" then 150 else 149
                                        else
                                            if not (dispatch4 < 150) then
                                                table.insert(u4239, k2)
                                                table.insert(u4249, k2.Transparency)
                                                table.insert(shared.moduleParts, k2)
                                            end

                                            dispatch4 = 161
                                        end
                                    elseif dispatch4 < 153 then
                                        if dispatch4 < 152 then
                                            dispatch4 = if k2.Transparency == 1 then 161 else 152
                                        else
                                            v21 = u4096.chassis.Hull
                                            dispatch4 = if not k2:IsDescendantOf(v21) then 155 else 153
                                        end
                                    elseif dispatch4 < 154 then
                                        table.insert(shared.hullParts, k2)

                                        dispatch4 = if k2.Transparency ~= 0 then 159 else 154
                                    elseif dispatch4 < 155 then
                                        table.insert(shared.hullPartsnont, k2)

                                        dispatch4 = 159
                                    else
                                        v21 = u4096.chassis.Turret
                                        dispatch4 = if not k2:IsDescendantOf(v21) then 157 else 156
                                    end
                                elseif dispatch4 < 160 then
                                    if dispatch4 < 158 then
                                        if dispatch4 < 157 then
                                            table.insert(shared.turretParts, k2)

                                            dispatch4 = 159
                                        else
                                            v21 = u4096.chassis.Gun
                                            dispatch4 = if not k2:IsDescendantOf(v21) then 159 else 158
                                        end
                                    elseif dispatch4 < 159 then
                                        table.insert(shared.gunParts, k2)

                                        dispatch4 = 159
                                    else
                                        dispatch4 = if k2.Transparency == 1 then 161 else 160
                                    end
                                elseif dispatch4 < 162 then
                                    if dispatch4 < 161 then
                                        table.insert(u4219, k2)
                                        table.insert(u4228, k2.Material)

                                        dispatch4 = 161
                                    else
                                        dispatch4 = if k2.Name == "Breech" then 164 else 162
                                    end
                                elseif not (dispatch4 < 163) then
                                    if not (dispatch4 < 164) then
                                        table.insert(shared.gunParts, k2)
                                        break
                                    end

                                    if k2.Transparency ~= 0 then
                                        break
                                    else
                                        dispatch4 = 164
                                    end
                                elseif k2.Name ~= "Cannon" then
                                    break
                                else
                                    dispatch4 = 163
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 166
                    else
                        function v11(a1) -- Line: 884; upvalues: u4096 (val)
                            if a1:IsA("BasePart")
                                and a1.Name == "Sensor"
                                and not a1:GetAttribute("_rwrInitDone") then
                                a1:SetAttribute("_rwrInitDone", true)
                                require(script:WaitForChild("Sensor")).init(u4096.chassis, a1)

                                local v1 = "Sensor" .. a1:GetAttribute("PartRef")
                                shared[v1] = false

                                table.insert(shared.repairSpecialName, v1)
                            end
                        end

                        v14 = u4096.chassis.DescendantAdded:Connect(v11)

                        table.insert(shared.turretConns, v14)

                        local dispatchExit4 = nil

                        for i5, n in ipairs(u4096.chassis:GetDescendants()) do
                            local dispatch5 = 167

                            while true do
                                v11(n)
                                break
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 169
                    end
                elseif dispatch < 170 then
                    dispatch = if not (#v12 > 0) then 171 else 170
                elseif dispatch < 171 then
                    u4096.guiCreatorMS.InitAPSRing(v12, u4096.chassis)

                    dispatch = 171
                else
                    Camera.CameraSubject = u4096.hullNode
                    shared.rootPart = u4096.topPoint
                    Camera.CameraType = Enum.CameraType.Scriptable
                    u4096.hullModel2 = u4096.chassis.Hull[u4096.chassis.HullStr.Value]
                    u4096.turretModel2 = u4096.chassis.Turret[u4096.chassis.TurretStr.Value]
                    u4096.gunModel2 = u4096.chassis.Gun[u4096.chassis.GunStr.Value]
                    u4096.wheeled = false
                    dispatch = if u4096.hullModel2:GetAttribute("Wheeled") ~= true then 173 else 172
                end
            elseif dispatch < 177 then
                if dispatch < 174 then
                    if dispatch < 173 then
                        u4096.wheeled = true
                        dispatch = 173
                    else
                        u3625 = {}
                        u3641 = {[Enum.KeyCode.J] = true}
                        u4096.distanceLabel = Instance.new("TextButton")
                        u4096.distanceLabel.Active = shared.isMobile
                        u4096.distanceLabel.ZIndex = 2
                        u4096.distanceLabel.Name = "DistanceLabelBtn"
                        u4096.distanceLabel.Size = UDim2.new(0.06, 0, 0.02, 0)
                        u4096.distanceLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
                        u4096.distanceLabel.Position = UDim2.new(0.5, 0, -0.1, 0)
                        u4096.distanceLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                        u4096.distanceLabel.Selectable = false
                        u4096.distanceLabel.TextScaled = true
                        u4096.distanceLabel.TextXAlignment = Enum.TextXAlignment.Left
                        dispatch = if (u4096.UserInputService:GetLastInputType())
                            ~= Enum.UserInputType.Gamepad1 then
                            175
                        else
                            174
                    end
                elseif dispatch < 175 then
                    u4096.distanceLabel.Text = (_G.getKeybind("rangefind")) .. " to range"
                    dispatch = 178
                elseif dispatch < 176 then
                    dispatch = if not shared.isMobile then 177 else 176
                else
                    u4096.distanceLabel.Text = "Tap to range"
                    dispatch = 178
                end
            elseif dispatch < 179 then
                if dispatch < 178 then
                    u4096.distanceLabel.Text = (_G.getKeybind("rangefind")) .. " to range"
                    dispatch = 178
                else
                    u4096.distanceLabel.RichText = true
                    u4096.distanceLabel.BorderSizePixel = 0
                    u4096.distanceLabel.BackgroundTransparency = 1
                    u4096.distanceLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                    u4096.distanceLabel.TextStrokeTransparency = 0.8
                    u4096.distanceLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                    u4096.distanceLabel.Font = Enum.Font.Jura
                    dispatch = if not shared.isMobile then 180 else 179
                end
            elseif dispatch < 180 then
                v15 = Instance.new("UITextSizeConstraint")
                v15.MinTextSize = 13
                v15.MaxTextSize = 20
                v15.Parent = u4096.distanceLabel
                v15 = Instance.new("UISizeConstraint")
                v15.MinSize = Vector2.new(82, 15)
                v15.Parent = u4096.distanceLabel
                dispatch = 180
            elseif dispatch < 181 then
                u4096.distanceLabel.Parent = shared.ui
                v15 = u4096.distanceLabel:Clone()
                dispatch = if not shared.isMobile then 182 else 181
            else
                v16 = 0.6
                dispatch = 183
            end
        elseif dispatch < 193 then
            if dispatch < 186 then
                if dispatch < 184 then
                    if dispatch < 183 then
                        v16 = 1
                        dispatch = 183
                    else
                        v15.BackgroundTransparency = v16
                        dispatch = if not shared.isMobile then 185 else 184
                    end
                else
                    if dispatch < 185 then
                        v15.Text = "Tap to zero"
                    else
                        v15.Text = (_G.getKeybind("rangereset")) .. " to zero"
                        v15:SetAttribute("kbAction", "rangereset")
                        v15:SetAttribute("kbSuffix", " to zero")
                    end

                    dispatch = 186
                end
            elseif dispatch < 188 then
                if dispatch < 187 then
                    v15.Size = UDim2.new(1, 0, 1, 0)
                    dispatch = if not shared.isMobile then 188 else 187
                else
                    v16 = UDim2.new(0.5, 0, -1.25, 0)
                    dispatch = if v16 then 189 else 188
                end
            elseif dispatch < 189 then
                v16 = UDim2.new(0.5, 0, 2.75, 0)
                dispatch = 189
            elseif dispatch < 190 then
                v15.Position = v16
                v15.Parent = u4096.distanceLabel
                v15 = Instance.new("UICorner", u4096.distanceLabel)
                v15.CornerRadius = UDim.new(0.2, 0)
                u4096.progressDistanceAnim = Instance.new("Frame", u4096.distanceLabel)
                u4096.progressDistanceAnim.Size = UDim2.new(0, 0, 1, 0)
                u4096.progressDistanceAnim.Position = UDim2.new(0, 0, 0, 0)
                u4096.progressDistanceAnim.BorderSizePixel = 0
                u4096.progressDistanceAnim.BackgroundTransparency = 0.3
                u4096.progressDistanceAnim.BackgroundColor3 = Color3.new(0.588235, 1, 0)
                v15 = Instance.new("UICorner", u4096.progressDistanceAnim)
                v15.CornerRadius = UDim.new(0.2, 0)
                v15 = u4096.distanceLabel.MouseButton1Down:Connect(function() -- Line: 987; upvalues: u4096 (val)
                    if not shared.isMobile then
                        return
                    end

                    u4096.mouse2Down = true
                end)

                table.insert(shared.gunConns, v15)

                v15 = u4096.distanceLabel.DistanceLabelBtn.MouseButton1Down:Connect(function() -- Line: 995
                    if not shared.isMobile then
                        return
                    end

                    local sightVal = shared.sightVal
                    sightVal.Value = if not shared.zoomed.Value then
                        shared.sightVal.Value
                    else
                        0
                end)
                table.insert(shared.gunConns, v15)

                u4096.notifGuiOwn = Instance.new("ScreenGui", u4096.player.PlayerGui)
                u4096.notifGuiOwn.Name = "ownNotif"
                u4096.frameNotif = Instance.new("ImageLabel", u4096.notifGuiOwn)
                u4096.frameNotif.Name = "FrameNotif"
                u4096.modulesAttr = {}
                dispatch = if not _G.clickconn then 194 else 190
            else
                local dispatchExit5 = nil

                for k3, m in pairs(_G.clickconn) do
                    local dispatch6 = 191

                    while true do
                        m:Disconnect()
                        break
                    end

                    if dispatchExit5 then
                        break
                    end
                end

                dispatch = 193
            end
        elseif dispatch < 237 then
            if dispatch < 231 then
                if dispatch < 194 then
                    _G.clickconn = nil
                    dispatch = 194
                else
                    _G.cratebtns = {}
                    _G.placementbtns = {}
                    u1852 = {}
                    v16 = u4096.chassis.DescendantAdded:Connect(function(a1)
                        -- Line: 1023
                        -- upvalues: u1852 (val), u4096 (val)
                        if u1852[a1] then
                            return
                        end

                        if a1:GetAttribute("resources") and 0 < (a1:GetAttribute("resources")) then
                            if a1.Name ~= "AmmoCrate" and a1.Name ~= "HealthCrate" then
                                if a1.Name == "StructureCrate" and not u4096.structureBarBuilt then
                                    u1852[a1] = true
                                    u4096.structureBarBuilt = true

                                    u4096.guiCreatorMS.structures(a1, u4096)
                                end

                                return
                            end

                            u1852[a1] = true
                            u4096.guiCreatorMS.crate(a1, u4096)
                        end
                    end)

                    table.insert(shared.gunConns, v16)

                    v17 = next
                    v18, v19 = u4096.chassis:GetDescendants()
                    local dispatchExit6 = nil

                    for k4, i52 in v17, v18, v19 do
                        local dispatch7 = 195

                        while true do
                            if dispatch7 < 212 then
                                if dispatch7 < 203 then
                                    if dispatch7 < 199 then
                                        dispatch7 = if dispatch7 < 197 then
                                            if dispatch7 < 196 then
                                                if not i52:IsA("BasePart") then 214 else 196
                                            else
                                                if not i52:GetAttribute("Health") then 214 else 197
                                        else
                                            if dispatch7 < 198 then
                                                if not table.find(u4096.moduleTable, i52.Name) then
                                                    201
                                                else
                                                    198
                                            else
                                                if i52.CollisionGroup == "1IGNORED" then 201 else 199
                                    elseif dispatch7 < 201 then
                                        if dispatch7 < 200 then
                                            dispatch7 = if i52.CanQuery ~= true then 201 else 200
                                        else
                                            table.insert(u4096.modulesAttr, i52)

                                            dispatch7 = 203
                                        end
                                    elseif dispatch7 < 202 then
                                        dispatch7 = if not table.find(u4096.crewTable, i52.Name) then
                                            203
                                        else
                                            202
                                    else
                                        table.insert(u4096.crewAttr, i52)

                                        dispatch7 = 203
                                    end
                                elseif dispatch7 < 207 then
                                    dispatch7 = if dispatch7 < 205 then
                                        if dispatch7 < 204 then
                                            if not u4096.wheeled then 211 else 204
                                        else
                                            if string.find(i52.Name, "Left Wheel") then 209 else 205
                                    else
                                        if dispatch7 < 206 then
                                            if string.find(i52.Name, "Right Wheel") then 209 else 206
                                        else
                                            if string.find(i52.Name, "LeftWheel") then 209 else 207
                                elseif dispatch7 < 209 then
                                    dispatch7 = if dispatch7 < 208 then
                                        if string.find(i52.Name, "RightWheel") then 209 else 208
                                    else
                                        if i52:GetAttribute("SteerType") == nil then 211 else 209
                                elseif dispatch7 < 210 then
                                    dispatch7 = if table.find(u4096.modulesAttr, i52) then
                                        211
                                    else
                                        210
                                elseif dispatch7 < 211 then
                                    table.insert(u4096.modulesAttr, i52)

                                    dispatch7 = 211
                                else
                                    dispatch7 = if i52.Name ~= "Ammunition" then 214 else 212
                                end
                            elseif dispatch7 < 221 then
                                if dispatch7 < 216 then
                                    if not (dispatch7 < 214) then
                                        dispatch7 = if dispatch7 < 215 then
                                            if i52.Name ~= "AmmoCrate" then 218 else 215
                                        else
                                            if not i52:GetAttribute("resources") then 218 else 216
                                    elseif dispatch7 < 213 then
                                        dispatch7 = if table.find(u4096.modulesAttr, i52) then
                                            214
                                        else
                                            213
                                    else
                                        table.insert(u4096.modulesAttr, i52)

                                        dispatch7 = 214
                                    end
                                elseif dispatch7 < 218 then
                                    if dispatch7 < 217 then
                                        dispatch7 = if not (0 < (i52:GetAttribute("resources"))) then 218 else 217
                                    else
                                        u4096.guiCreatorMS.crate(i52, u4096)

                                        dispatch7 = 218
                                    end
                                else
                                    dispatch7 = if dispatch7 < 219 then
                                        if i52.Name ~= "HealthCrate" then 222 else 219
                                    else
                                        if dispatch7 < 220 then
                                            if not i52:GetAttribute("resources") then 222 else 220
                                        else
                                            if not (0 < (i52:GetAttribute("resources"))) then 222 else 221
                                end
                            elseif dispatch7 < 225 then
                                if dispatch7 < 223 then
                                    if dispatch7 < 222 then
                                        u4096.guiCreatorMS.crate(i52, u4096)

                                        dispatch7 = 222
                                    else
                                        dispatch7 = if i52.Name ~= "StructureCrate" then 226 else 223
                                    end
                                else
                                    dispatch7 = if dispatch7 < 224 then
                                        if not i52:GetAttribute("resources") then 226 else 224
                                    else
                                        if not (0 < (i52:GetAttribute("resources"))) then 226 else 225
                                end
                            elseif dispatch7 < 227 then
                                if dispatch7 < 226 then
                                    u4096.structureBarBuilt = true
                                    u4096.guiCreatorMS.structures(i52, u4096)

                                    dispatch7 = 226
                                elseif i52.Name ~= "AssignedTo" then
                                    break
                                else
                                    dispatch7 = 227
                                end
                            elseif not (dispatch7 < 228) then
                                if not (dispatch7 < 229) then
                                    v22 = (i52.Value:GetAttributeChangedSignal("Health")):Connect(function()
                                        -- Line: 1079
                                        -- upvalues: i52 (val)
                                        if (i52.Value:GetAttribute("Health")) <= 0 then
                                            local Parent = i52.Parent.Attachment0.Parent
                                            local Parent_3 = i52.Parent.Attachment1.Parent
                                            local WeldConstraint = Instance.new("WeldConstraint")
                                            WeldConstraint.Part0 = Parent
                                            WeldConstraint.Part1 = Parent_3
                                            WeldConstraint.Parent = Parent
                                        end
                                    end)
                                    table.insert(shared.turretConns, v22)
                                    break
                                end

                                if not i52.Parent:IsA("HingeConstraint") then
                                    break
                                else
                                    dispatch7 = 229
                                end
                            elseif not i52.Value then
                                break
                            else
                                dispatch7 = 228
                            end
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    dispatch = 231
                end
            elseif dispatch < 235 then
                u3199 = {}
                v18 = next
                v19 = u4096.modulesAttr
                v20 = nil
                local dispatchExit7 = nil

                for k5, i6 in v18, v19, v20 do
                    local dispatch8 = 232

                    while true do
                        if not (dispatch8 < 233) then
                            table.insert(u3199, i6)
                            break
                        end

                        if not string.find(i6.Name, "Radiator") then
                            break
                        else
                            dispatch8 = 233
                        end
                    end

                    if dispatchExit7 then
                        break
                    end
                end

                dispatch = 235
            elseif dispatch < 236 then
                task.delay(
                    1,
                    function() -- Line: 1096; upvalues: Inputs (val), u4096 (val), Camera (val)
                        Inputs.turretInput(u4096.chassis, Camera, u4096.gui, u4096.binocFrame, u4096.topPoint)

                        shared.topPoint = u4096.topPoint
                        shared.binocFrame = u4096.binocFrame

                        return nil
                    end
                )

                u4096.yVal = Instance.new("NumberValue")
                cfcam = CFrame.new(0, 0, 0)
                u4096.lastFramesDt = 0
                u4096.lastPhysicsDt = 0
                v18 = u4096.chassis.Turret:FindFirstChildWhichIsA("Model").PrimaryPart

                function v18(a1, a2) -- Line: 1116; upvalues: u4096 (val)
                    local v1 = a2 - a1
                    local Magnitude = v1.Magnitude
                    local Unit = v1.Unit
                    local v2 = {
                        workspace.VehiclesSim,
                        u4096.chassis,
                        _G.drone,
                        u4096.player.Character,
                    }
                    local v3 = RaycastParams.new()
                    v3.ExcludeInstances = v2
                    v2 = workspace:Raycast(a1, v1, v3)
                    local Instance_2 = v2 and v2.Instance
                    local Position = v2 and v2.Position or a1 + v1

                    if v2 then
                        local Normal = v2.Normal
                    end

                    if Instance_2 and Instance_2.CanCollide then
                        return a1 + Unit * ((Position - a1).Magnitude - 0.5)
                    end

                    return a2
                end

                v19 = shared
                v19.rpd = game.ReplicatedStorage.ReplicateDmgInd.OnClientEvent:Connect(function(a1, a2, a3)
                    -- Line: 1140
                    -- upvalues: u4096 (val), TweenService (val)
                    if u4096.chassis and u4096.chassis:GetAttribute("Dead") ~= true then
                        local new_3, u201, u203, u204, v1, v2, v3, v4, v5
                        local v6 = (a3 - u4096.hullNode.Position).Magnitude / 3.57
                        local v7 = 0

                        if not (a2 < 80) then
                            u201 = game.ReplicatedStorage.LargeHit:Clone()
                            u203 = game.ReplicatedStorage.Dist:Clone()
                            local new_2 = UDim2.new
                            v1 = math.clamp(v6 * 0.00027, 0.02, 0.27)
                            u203.Size = new_2(0.01, 0, v1, 0)
                            u201.Parent = u4096.gui
                            u203.Parent = u4096.gui
                            u204 = 2.5
                        else
                            u201 = game.ReplicatedStorage.SmallHit:Clone()
                            u203 = game.ReplicatedStorage.Dist:Clone()
                            local new = UDim2.new
                            v1 = math.clamp(v6 * 0.00027, 0.02, 0.27)
                            u203.Size = new(0.006, 0, v1, 0)
                            u201.Parent = u4096.gui
                            u203.Parent = u4096.gui
                            u204 = 1.5
                        end

                        game.Players:SetAttribute("CombatState", 16)

                        u201.Name = "Marker"
                        u203.Name = "DistMarker"

                        if not a1 then
                            u201.ImageColor3 = Color3.new(0.313725, 0.313725, 0.313725)
                            u203.ImageColor3 = Color3.new(0.313725, 0.313725, 0.313725)
                        else
                            u201.ImageColor3 = Color3.new(1, 0.352941, 0.352941)
                            u203.ImageColor3 = Color3.new(1, 0.352941, 0.352941)
                        end

                        _, v5 = CFrame.new(u4096.hullNode.Position, a3):ToOrientation()
                        task.defer(function()
                            -- Line: 1178
                            -- upvalues: u204 (ref), u201 (ref), u203 (ref), TweenService (upval)
                            task.wait(u204 - 0.5)

                            if u201 and u203 then
                                TweenService:Create(
                                    u201,
                                    TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {ImageTransparency = 1}
                                ):Play()

                                TweenService:Create(
                                    u203,
                                    TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {ImageTransparency = 1}
                                ):Play()
                            end

                            task.wait(0.5)

                            if u201 and u203 then
                                u201:Destroy()
                                u203:Destroy()
                            end

                            return nil
                        end)

                        local Y = u4096.hullNode.Orientation.Y
                        local Value = u4096.xV.Value
                        local runservice = u4096.runservice

                        while u4096.xV do
                            v4 = (math.deg(-v5)) + u4096.xV.Value
                            u201.Rotation = v4
                            u203.Rotation = v4
                            new_3 = UDim2.new
                            v2 = u4096.gui.AbsoluteSize.Y
                                * (math.sin((math.rad(v4))) * 0.348)
                            v3 = 0.5 - math.cos((math.rad(v4))) * 0.348
                            u203.Position = new_3(0.5, v2, v3, 0)
                            v7 = v7 + 0.2 * runservice.Heartbeat:Wait()

                            runservice.Heartbeat:Wait()

                            if u4096.chassis and u4096.chassis:FindFirstChild("HullNode") == true then
                                continue
                            end

                            if u204 <= v7 then
                                break
                            end
                        end
                    end
                end)
                u4096.otherRepairers = {}
                v18 = game.ReplicatedStorage.yoomY.OnClientEvent:Connect(function(a1, a2)
                    -- Line: 1225
                    -- upvalues: u4096 (val)
                    if not u4096.otherRepairers[a1] and a2 then
                        u4096.otherRepairers[a1] = a2
                        local _shared = shared
                        _shared.otherRepairing = _shared.otherRepairing + a2

                        return
                    end

                    if u4096.otherRepairers[a1] and not a2 then
                        local _shared_2 = shared
                        _shared_2.otherRepairing = math.max(shared.otherRepairing - u4096.otherRepairers[a1], 0)
                        u4096.otherRepairers[a1] = nil
                    end
                end)

                table.insert(shared.turretConns, v18)

                function v18(a1, a2, a3) -- Line: 1238; upvalues: u4096 (val), TweenService (val)
                    task.defer(function()
                        -- Line: 1239
                        -- upvalues: u4096 (upval), a2 (val), a3 (val), a1 (val), TweenService (upval)
                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                            if workspace:GetAttribute("allowrepairs") == false and not a2:find("Tire") then
                                return false
                            end

                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(a3)
                            local RunService = game:GetService("RunService")
                            local u33 = 0
                            local u34 = nil

                            if not table.find(shared.currentlyrepairing, a1) then
                                table.insert(shared.currentlyrepairing, a1)
                            end

                            u34 = (RunService.Heartbeat:Connect(function(a1_2)
                                -- Line: 1254
                                -- upvalues: a1 (upval), u34 (ref), a2 (upval), u22 (val), u4096 (upval), u33 (ref)
                                -- upvalues: u25 (val), u26 (val), u27 (val), TweenService (upval), u24 (val), u23 (val)
                                if (a1:GetAttribute("Health")) == a1:GetAttribute("TotalHealth") then
                                    u34:Disconnect()

                                    shared[a2] = false
                                    u22:Destroy()

                                    if table.find(shared.currentlyrepairing, a1) then
                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, a1))
                                    end

                                    return
                                end

                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                    or u4096.hullNode.AssemblyLinearVelocity

                                if Attribute_2.Magnitude < 1 then
                                    local v1 = 0.4
                                        + (math.clamp(a1:GetAttribute("Health"), 0, 9999))
                                            / a1:GetAttribute("TotalHealth")
                                    local counterCrew = shared.counterCrew or shared.totalCrew
                                    local v2 = v1 * ((counterCrew + shared.otherRepairing + 1) * 2)
                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                    if shared.crewRole == "gunner" and not shared.crewAssist then
                                        v2 = v2 / 1.25
                                    end

                                    u33 = u33 + a1_2 * v2
                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                    u27((60 - u33) / v2)

                                    if u33 >= 60 then
                                        local v3, v4
                                        u34:Disconnect()

                                        task.delay(
                                            0.5,
                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                u22:Destroy()
                                            end
                                        )

                                        if table.find(shared.currentlyrepairing, a1) then
                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, a1))
                                        end

                                        u4096._rModuleHandler:FireServer(a1, "Fix", #shared.currentlyrepairing)

                                        shared[a2] = false
                                        TweenService:Create(
                                            u22,
                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                            {ImageTransparency = 1}
                                        ):Play()

                                        TweenService:Create(
                                            u24,
                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                        ):Play()

                                        TweenService:Create(
                                            u23,
                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                        ):Play()

                                        local _next = next
                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                        for k, v in _next, Descendants, Descendants_2 do
                                            if v:IsA("ImageLabel") then
                                                v4 = TweenService
                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                v4:Create(
                                                    v,
                                                    v3,
                                                    {ImageTransparency = 1}
                                                ):Play()
                                            end
                                        end
                                    end
                                end
                            end))
                            table.insert(shared.repairConns, u34)
                        end
                    end)
                end

                u4096.crew = require(game.ReplicatedStorage.VehicleModuleScripts.Crew).init(u4096)
                u4096.crewTbl = u4096.crew.crewTbl
                u4096.sharedKeyMap = u4096.crew.sharedKeyMap
                u4096.iconMap = u4096.crew.iconMap
                u4096.replacedState = u4096.crew.replacedState
                u4096.replacingInProgress = u4096.crew.replacingInProgress
                u4096.wasReplaced = u4096.crew.wasReplaced

                function u4096.repCrew(a1, a2, a3, a4, a5) -- Line: 1341; upvalues: u4096 (val)
                    u4096.crew:tryReplace(a2, a4, a5)
                end

                function repairFuncs(a1) -- Line: 1345; upvalues: u4096 (val), TweenService (val)
                    if (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                        shared.repairing = true
                        task.defer(function() -- Line: 1348; upvalues: a1 (val), u4096 (upval), TweenService (upval)
                            if a1.Name == "Engine"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.EngineRepairing == false then
                                shared.EngineRepairing = true
                                local u16 = a1
                                local defer = task.defer
                                local u18 = "EngineRepairing"
                                local u19 = "rbxassetid://9452693245"

                                defer(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u18 (val), u19 (val), u16 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u18:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u19)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u16) then
                                            table.insert(shared.currentlyrepairing, u16)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u16 (upval), u34 (ref), u18 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u16:GetAttribute("Health")) == u16:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u18] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u16) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u16))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u16:GetAttribute("Health"), 0, 9999))
                                                        / u16:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u16) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u16))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u16, "Fix", #shared.currentlyrepairing)

                                                    shared[u18] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "MAW"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u40 = "MAW" .. a1:GetAttribute("PartRef")

                                if shared[u40] == nil then
                                    shared[u40] = false
                                end

                                if shared[u40] == false then
                                    shared[u40] = true
                                    local u50 = a1
                                    local defer_2 = task.defer
                                    local u52 = "rbxassetid://104624511199712"

                                    defer_2(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u40 (val), u52 (val), u50 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u40:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u52)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u50) then
                                                table.insert(shared.currentlyrepairing, u50)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u50 (upval), u34 (ref), u40 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u50:GetAttribute("Health")) == u50:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u40] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u50) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u50))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u50:GetAttribute("Health"), 0, 9999))
                                                            / u50:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u50) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u50))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u50, "Fix", #shared.currentlyrepairing)

                                                        shared[u40] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "LWS"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u73 = "LWS" .. a1:GetAttribute("PartRef")

                                if shared[u73] == nil then
                                    shared[u73] = false
                                end

                                if shared[u73] == false then
                                    shared[u73] = true
                                    local u83 = a1
                                    local defer_3 = task.defer
                                    local u85 = "rbxassetid://86222070861803"

                                    defer_3(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u73 (val), u85 (val), u83 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u73:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u85)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u83) then
                                                table.insert(shared.currentlyrepairing, u83)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u83 (upval), u34 (ref), u73 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u83:GetAttribute("Health")) == u83:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u73] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u83) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u83))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u83:GetAttribute("Health"), 0, 9999))
                                                            / u83:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u83) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u83))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u83, "Fix", #shared.currentlyrepairing)

                                                        shared[u73] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "Transmission"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.TransmissionRepairing == false then
                                shared.TransmissionRepairing = true
                                local u104 = a1
                                local defer_4 = task.defer
                                local u106 = "TransmissionRepairing"
                                local u107 = "rbxassetid://9452693110"

                                defer_4(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u106 (val), u107 (val), u104 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u106:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u107)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u104) then
                                            table.insert(shared.currentlyrepairing, u104)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u104 (upval), u34 (ref), u106 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u104:GetAttribute("Health")) == u104:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u106] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u104) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u104))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u104:GetAttribute("Health"), 0, 9999))
                                                        / u104:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u104) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u104))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u104, "Fix", #shared.currentlyrepairing)

                                                    shared[u106] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Radio"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.RadioRepairing == false then
                                shared.RadioRepairing = true
                                local u126 = a1
                                local defer_5 = task.defer
                                local u128 = "RadioRepairing"
                                local u129 = "rbxassetid://9454349129"

                                defer_5(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u128 (val), u129 (val), u126 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u128:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u129)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u126) then
                                            table.insert(shared.currentlyrepairing, u126)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u126 (upval), u34 (ref), u128 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u126:GetAttribute("Health")) == u126:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u128] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u126) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u126))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u126:GetAttribute("Health"), 0, 9999))
                                                        / u126:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u126) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u126))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u126, "Fix", #shared.currentlyrepairing)

                                                    shared[u128] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Battery"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.BatteryRepairing == false then
                                shared.BatteryRepairing = true
                                local u148 = a1
                                local defer_6 = task.defer
                                local u150 = "BatteryRepairing"
                                local u151 = "rbxassetid://133724541826228"

                                defer_6(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u150 (val), u151 (val), u148 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u150:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u151)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u148) then
                                            table.insert(shared.currentlyrepairing, u148)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u148 (upval), u34 (ref), u150 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u148:GetAttribute("Health")) == u148:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u150] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u148) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u148))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u148:GetAttribute("Health"), 0, 9999))
                                                        / u148:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u148) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u148))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u148, "Fix", #shared.currentlyrepairing)

                                                    shared[u150] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Horizontal Drive"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.HzRepairing == false then
                                shared.HzRepairing = true
                                local u170 = a1
                                local defer_7 = task.defer
                                local u172 = "HzRepairing"
                                local u173 = "rbxassetid://9454348724"

                                defer_7(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u172 (val), u173 (val), u170 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u172:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u173)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u170) then
                                            table.insert(shared.currentlyrepairing, u170)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u170 (upval), u34 (ref), u172 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u170:GetAttribute("Health")) == u170:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u172] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u170) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u170))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u170:GetAttribute("Health"), 0, 9999))
                                                        / u170:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u170) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u170))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u170, "Fix", #shared.currentlyrepairing)

                                                    shared[u172] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Vertical Drive"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.VtRepairing == false then
                                shared.VtRepairing = true
                                local u192 = a1
                                local defer_8 = task.defer
                                local u194 = "VtRepairing"
                                local u195 = "rbxassetid://9454348331"

                                defer_8(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u194 (val), u195 (val), u192 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u194:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u195)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u192) then
                                            table.insert(shared.currentlyrepairing, u192)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u192 (upval), u34 (ref), u194 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u192:GetAttribute("Health")) == u192:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u194] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u192) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u192))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u192:GetAttribute("Health"), 0, 9999))
                                                        / u192:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u192) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u192))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u192, "Fix", #shared.currentlyrepairing)

                                                    shared[u194] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Cannon"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.CannonRepairing == false then
                                shared.CannonRepairing = true
                                local u214 = a1
                                local defer_9 = task.defer
                                local u216 = "CannonRepairing"
                                local u217 = "rbxassetid://6666277861"

                                defer_9(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u216 (val), u217 (val), u214 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u216:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u217)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u214) then
                                            table.insert(shared.currentlyrepairing, u214)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u214 (upval), u34 (ref), u216 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u214:GetAttribute("Health")) == u214:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u216] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u214) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u214))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u214:GetAttribute("Health"), 0, 9999))
                                                        / u214:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u214) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u214))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u214, "Fix", #shared.currentlyrepairing)

                                                    shared[u216] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Breech"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth")
                                and shared.BreechRepairing == false then
                                shared.BreechRepairing = true
                                local u236 = a1
                                local defer_10 = task.defer
                                local u238 = "BreechRepairing"
                                local u239 = "rbxassetid://6667163069"

                                defer_10(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u238 (val), u239 (val), u236 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u238:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u239)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u236) then
                                            table.insert(shared.currentlyrepairing, u236)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u236 (upval), u34 (ref), u238 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u236:GetAttribute("Health")) == u236:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u238] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u236) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u236))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u236:GetAttribute("Health"), 0, 9999))
                                                        / u236:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u236) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u236))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u236, "Fix", #shared.currentlyrepairing)

                                                    shared[u238] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if string.find(a1.Name, "Wheel")
                                and (a1:GetAttribute("Health")) <= 0
                                and shared.TireRepairing == false then
                                shared.TireRepairing = true
                                local u257 = a1
                                local defer_11 = task.defer
                                local u259 = "TireRepairing"
                                local u260 = "rbxassetid://7830567361"

                                defer_11(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u259 (val), u260 (val), u257 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u259:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u260)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u257) then
                                            table.insert(shared.currentlyrepairing, u257)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u257 (upval), u34 (ref), u259 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u257:GetAttribute("Health")) == u257:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u259] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u257) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u257))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u257:GetAttribute("Health"), 0, 9999))
                                                        / u257:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u257) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u257))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u257, "Fix", #shared.currentlyrepairing)

                                                    shared[u259] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "Ammunition"
                                and (a1:GetAttribute("Health")) <= 0
                                and shared.AmmoRackRepairing == false then
                                shared.AmmoRackRepairing = true
                                local u275 = a1
                                local defer_12 = task.defer
                                local u277 = "AmmoRackRepairing"
                                local u278 = "rbxassetid://76247478027630"

                                defer_12(function()
                                    -- Line: 1239
                                    -- upvalues: u4096 (upval), u277 (val), u278 (val), u275 (val), TweenService (upval)
                                    if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                        if workspace:GetAttribute("allowrepairs") == false
                                            and not u277:find("Tire") then
                                            return false
                                        end

                                        local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u278)
                                        local RunService = game:GetService("RunService")
                                        local u33 = 0
                                        local u34 = nil

                                        if not table.find(shared.currentlyrepairing, u275) then
                                            table.insert(shared.currentlyrepairing, u275)
                                        end

                                        u34 = (RunService.Heartbeat:Connect(function(a1)
                                            -- Line: 1254
                                            -- upvalues: u275 (upval), u34 (ref), u277 (upval), u22 (val), u4096 (upval)
                                            -- upvalues: u33 (ref), u25 (val), u26 (val), u27 (val)
                                            -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                            if (u275:GetAttribute("Health")) == u275:GetAttribute("TotalHealth") then
                                                u34:Disconnect()

                                                shared[u277] = false
                                                u22:Destroy()

                                                if table.find(shared.currentlyrepairing, u275) then
                                                    table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u275))
                                                end

                                                return
                                            end

                                            local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                or u4096.hullNode.AssemblyLinearVelocity

                                            if Attribute_2.Magnitude < 1 then
                                                local v1 = 0.4
                                                    + (math.clamp(u275:GetAttribute("Health"), 0, 9999))
                                                        / u275:GetAttribute("TotalHealth")
                                                local counterCrew = shared.counterCrew
                                                    or shared.totalCrew
                                                local v2 = v1
                                                    * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                    * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                if shared.crewRole == "gunner"
                                                    and not shared.crewAssist then
                                                    v2 = v2 / 1.25
                                                end

                                                u33 = u33 + a1 * v2
                                                u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                u27((60 - u33) / v2)

                                                if u33 >= 60 then
                                                    local v3, v4
                                                    u34:Disconnect()

                                                    task.delay(
                                                        0.5,
                                                        function() -- Line: 1286; upvalues: u22 (upval)
                                                            u22:Destroy()
                                                        end
                                                    )

                                                    if table.find(shared.currentlyrepairing, u275) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u275))
                                                    end

                                                    u4096._rModuleHandler:FireServer(u275, "Fix", #shared.currentlyrepairing)

                                                    shared[u277] = false
                                                    TweenService:Create(
                                                        u22,
                                                        TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageTransparency = 1}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u24,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    TweenService:Create(
                                                        u23,
                                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                        {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                    ):Play()

                                                    local _next = next
                                                    local Descendants, Descendants_2 = u22:GetDescendants()

                                                    for k, v in _next, Descendants, Descendants_2 do
                                                        if v:IsA("ImageLabel") then
                                                            v4 = TweenService
                                                            v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                            v4:Create(
                                                                v,
                                                                v3,
                                                                {ImageTransparency = 1}
                                                            ):Play()
                                                        end
                                                    end
                                                end
                                            end
                                        end))
                                        table.insert(shared.repairConns, u34)
                                    end
                                end)
                            end

                            if a1.Name == "APS"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u300 = "APS" .. (a1:GetAttribute("PartRef")) .. "Repairing"

                                if shared[u300] == false then
                                    shared[u300] = true
                                    local u305 = a1
                                    local defer_13 = task.defer
                                    local u307 = "rbxassetid://13921908171"

                                    defer_13(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u300 (val), u307 (val), u305 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u300:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u307)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u305) then
                                                table.insert(shared.currentlyrepairing, u305)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u305 (upval), u34 (ref), u300 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u305:GetAttribute("Health"))
                                                    == u305:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u300] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u305) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u305))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u305:GetAttribute("Health"), 0, 9999))
                                                            / u305:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u305) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u305))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u305, "Fix", #shared.currentlyrepairing)

                                                        shared[u300] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "APS Radar"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u329 = "APSRadar" .. (a1:GetAttribute("PartRef")) .. "Repairing"

                                if shared[u329] == false then
                                    shared[u329] = true
                                    local u334 = a1
                                    local defer_14 = task.defer
                                    local u336 = "rbxassetid://13877276723"

                                    defer_14(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u329 (val), u336 (val), u334 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u329:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u336)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u334) then
                                                table.insert(shared.currentlyrepairing, u334)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u334 (upval), u34 (ref), u329 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u334:GetAttribute("Health"))
                                                    == u334:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u329] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u334) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u334))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u334:GetAttribute("Health"), 0, 9999))
                                                            / u334:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u334) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u334))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u334, "Fix", #shared.currentlyrepairing)

                                                        shared[u329] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "IRCM"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u358 = "IRCM" .. (a1:GetAttribute("PartRef")) .. "Repairing"

                                if shared[u358] == false then
                                    shared[u358] = true
                                    local u363 = a1
                                    local defer_15 = task.defer
                                    local u365 = "rbxassetid://124782752053213"

                                    defer_15(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u358 (val), u365 (val), u363 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u358:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u365)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u363) then
                                                table.insert(shared.currentlyrepairing, u363)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u363 (upval), u34 (ref), u358 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u363:GetAttribute("Health"))
                                                    == u363:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u358] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u363) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u363))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u363:GetAttribute("Health"), 0, 9999))
                                                            / u363:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u363) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u363))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u363, "Fix", #shared.currentlyrepairing)

                                                        shared[u358] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "Secondary"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u387 = "Secondary" .. (a1:GetAttribute("PartRef")) .. "Repairing"

                                if shared[u387] == false then
                                    shared[u387] = true
                                    local u392 = a1
                                    local defer_16 = task.defer
                                    local u394 = "rbxassetid://14211632428"

                                    defer_16(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u387 (val), u394 (val), u392 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u387:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u394)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u392) then
                                                table.insert(shared.currentlyrepairing, u392)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u392 (upval), u34 (ref), u387 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u392:GetAttribute("Health"))
                                                    == u392:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u387] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u392) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u392))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u392:GetAttribute("Health"), 0, 9999))
                                                            / u392:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u392) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u392))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u392, "Fix", #shared.currentlyrepairing)

                                                        shared[u387] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "Radar"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u416 = "Radar" .. (a1:GetAttribute("PartRef")) .. "Repairing"

                                if shared[u416] == false then
                                    shared[u416] = true
                                    local u444 = "rbxassetid://13898605461"

                                    if a1:GetAttribute("Search") ~= true then
                                        if a1:GetAttribute("Search") == true then
                                            u444 = "rbxassetid://13898605461"
                                        elseif a1:GetAttribute("Track") == true then
                                            u444 = "rbxassetid://13898605303"
                                        end
                                    elseif a1:GetAttribute("Track") == true then
                                        u444 = "rbxassetid://13898626686"
                                    elseif a1:GetAttribute("Search") == true then
                                        u444 = "rbxassetid://13898605461"
                                    elseif a1:GetAttribute("Track") == true then
                                        u444 = "rbxassetid://13898605303"
                                    end

                                    local u445 = a1
                                    task.defer(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u416 (val), u444 (val), u445 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u416:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u444)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u445) then
                                                table.insert(shared.currentlyrepairing, u445)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u445 (upval), u34 (ref), u416 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u445:GetAttribute("Health"))
                                                    == u445:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u416] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u445) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u445))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u445:GetAttribute("Health"), 0, 9999))
                                                            / u445:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u445) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u445))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u445, "Fix", #shared.currentlyrepairing)

                                                        shared[u416] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end

                            if a1.Name == "Jammer"
                                and (a1:GetAttribute("Health")) ~= a1:GetAttribute("TotalHealth") then
                                local u473 = ("Jammer%*Repairing"):format((a1:GetAttribute("PartRef")))

                                if shared[u473] == false then
                                    shared[u473] = true
                                    local u478 = a1
                                    local defer_18 = task.defer
                                    local u480 = "rbxassetid://110892357157256"

                                    defer_18(function()
                                        -- Line: 1239
                                        -- upvalues: u4096 (upval), u473 (val), u480 (val), u478 (val)
                                        -- upvalues: TweenService (upval)
                                        if u4096.chassis and not u4096.chassis:GetAttribute("Dead") then
                                            if workspace:GetAttribute("allowrepairs") == false
                                                and not u473:find("Tire") then
                                                return false
                                            end

                                            local u22, u23, u24, u25, u26, u27 = shared.makeRepairGui(u480)
                                            local RunService = game:GetService("RunService")
                                            local u33 = 0
                                            local u34 = nil

                                            if not table.find(shared.currentlyrepairing, u478) then
                                                table.insert(shared.currentlyrepairing, u478)
                                            end

                                            u34 = (RunService.Heartbeat:Connect(function(a1)
                                                -- Line: 1254
                                                -- upvalues: u478 (upval), u34 (ref), u473 (upval), u22 (val)
                                                -- upvalues: u4096 (upval), u33 (ref), u25 (val), u26 (val), u27 (val)
                                                -- upvalues: TweenService (upval), u24 (val), u23 (val)
                                                if (u478:GetAttribute("Health"))
                                                    == u478:GetAttribute("TotalHealth") then
                                                    u34:Disconnect()

                                                    shared[u473] = false
                                                    u22:Destroy()

                                                    if table.find(shared.currentlyrepairing, u478) then
                                                        table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u478))
                                                    end

                                                    return
                                                end

                                                local Attribute_2 = u4096.hullNode:GetAttribute("SyncVel")
                                                    or u4096.hullNode.AssemblyLinearVelocity

                                                if Attribute_2.Magnitude < 1 then
                                                    local v1 = 0.4
                                                        + (math.clamp(u478:GetAttribute("Health"), 0, 9999))
                                                            / u478:GetAttribute("TotalHealth")
                                                    local counterCrew = shared.counterCrew
                                                        or shared.totalCrew
                                                    local v2 = v1
                                                        * ((counterCrew + shared.otherRepairing + 1) * 2)
                                                        * (u4096.hullModel2:GetAttribute("RepairMult") or 1)

                                                    if shared.crewRole == "gunner"
                                                        and not shared.crewAssist then
                                                        v2 = v2 / 1.25
                                                    end

                                                    u33 = u33 + a1 * v2
                                                    u25.Rotation = math.clamp(u33 * 6, 0, 180)
                                                    u26.Rotation = math.clamp(u33 * 6, 180, 360)

                                                    u27((60 - u33) / v2)

                                                    if u33 >= 60 then
                                                        local v3, v4
                                                        u34:Disconnect()

                                                        task.delay(
                                                            0.5,
                                                            function() -- Line: 1286; upvalues: u22 (upval)
                                                                u22:Destroy()
                                                            end
                                                        )

                                                        if table.find(shared.currentlyrepairing, u478) then
                                                            table.remove(shared.currentlyrepairing, table.find(shared.currentlyrepairing, u478))
                                                        end

                                                        u4096._rModuleHandler:FireServer(u478, "Fix", #shared.currentlyrepairing)

                                                        shared[u473] = false
                                                        TweenService:Create(
                                                            u22,
                                                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageTransparency = 1}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u24,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        TweenService:Create(
                                                            u23,
                                                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                                                        ):Play()

                                                        local _next = next
                                                        local Descendants, Descendants_2 = u22:GetDescendants()

                                                        for k, v in _next, Descendants, Descendants_2 do
                                                            if v:IsA("ImageLabel") then
                                                                v4 = TweenService
                                                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                                                v4:Create(
                                                                    v,
                                                                    v3,
                                                                    {ImageTransparency = 1}
                                                                ):Play()
                                                            end
                                                        end
                                                    end
                                                end
                                            end))
                                            table.insert(shared.repairConns, u34)
                                        end
                                    end)
                                end
                            end
                        end)
                    end
                end

                v20 = shared

                function v20.repairFunc() -- Line: 1492; upvalues: repairFuncs (val)
                    if shared.crewRole ~= "driver" then
                        local _next = next
                        local repairMods = shared.repairMods

                        for k, v in _next, repairMods do
                            repairFuncs(v)
                        end

                        return
                    end

                    shared.repairing = true
                    shared.crewAssisting = true
                    local CrewEvent = game.ReplicatedStorage:FindFirstChild("CrewEvent")

                    if CrewEvent then
                        CrewEvent:FireServer("assist", true)
                    end
                end

                u4096.repairfuncs = repairFuncs
                u1966 = 0

                Inputs.holdToRepair(u4096.modulesAttr, u4096.chassis)

                function v21(a1, a2, a3) -- Line: 1512; upvalues: u4096 (val), u1966 (ref), TweenService (val)
                    local _shared = shared
                    _shared.jkeyhb = u4096.runservice.Heartbeat:Connect(function(a1_2)
                        -- Line: 1513
                        -- upvalues: u1966 (upval), a2 (val), TweenService (upval), a1 (val), a3 (val), u4096 (upval)
                        u1966 = u1966 + a1_2
                        a2.Size = UDim2.new(u1966 / 3, 0, 1, 0)

                        if u1966 >= 3 then
                            if shared.jkeyhb then
                                shared.jkeyhb:Disconnect()
                            end

                            TweenService:Create(
                                a1,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                a2,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                a3,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TextTransparency = 1}
                            ):Play()

                            u4096.bailOut()

                            task.defer(function() -- Line: 1537; upvalues: a1 (upval)
                                wait(0.2)
                                a1:Destroy()

                                return nil
                            end)
                        end
                    end)

                    if shared.turretConns then
                        table.insert(shared.turretConns, shared.jkeyhb)
                    end
                end

                v22 = game.ReplicatedStorage.Resupply.OnClientEvent:Connect(function(a1, a2, a3)
                    -- Line: 1547
                    -- upvalues: TweenService (val), u4096 (val)
                    if a1 == 1 then
                        TweenService:Create(
                            shared.ui3.ammoTextLbl.Frame,
                            TweenInfo.new(a2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = UDim2.new(1, 0, 1, 0)}
                        ):Play()
                    elseif a1 ~= 2 then
                        if a1 == 3 then
                            TweenService:Create(
                                shared.ui3.ammoTextLbl.Frame,
                                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(0, 0, 1, 0)}
                            ):Play()
                        end
                    elseif a3 then
                        local _shared_2 = shared
                        _shared_2.currentammo = math.min(shared.currentammo + (a3 or 0), shared.ammobrought)
                        shared.ui3.ammoTextLbl.Text = "Ammo: "
                            .. shared.currentammo .. "/" .. shared.ammobrought

                        TweenService:Create(
                            shared.ui3.ammoTextLbl.Frame,
                            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {Size = UDim2.new(0, 0, 1, 0)}
                        ):Play()

                        wait(0.3)

                        TweenService:Create(
                            shared.ui3.ammoTextLbl.Frame,
                            TweenInfo.new(math.clamp(a2 - 0.3, 0, 99999), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = UDim2.new(1, 0, 1, 0)}
                        ):Play()
                    elseif a1 == 3 then
                        TweenService:Create(
                            shared.ui3.ammoTextLbl.Frame,
                            TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                            {Size = UDim2.new(0, 0, 1, 0)}
                        ):Play()
                    end

                    if shared.barTile(u4096.frameBox, "Smoke") then
                        if a1 == 4 then
                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "Smoke")).LoadingBar,
                                TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(1, 0, a2 / 10, 0)}
                            ):Play()
                        elseif a1 == 5 then
                            local _pairs, countermeasureframes
                            local Qty = (shared.barTile(u4096.frameBox, "Smoke")).Qty
                            Qty.Text = #u4096.smokeTbl .. "/" .. #u4096.smokeTbl .. " "

                            for k, v in pairs(u4096.smokeTbl) do
                                for k2, i in pairs(v) do
                                    if i:GetAttribute("Countermeasure") then
                                        _pairs = pairs
                                        countermeasureframes = _G.countermeasureframes or {}

                                        for k3, j in _pairs(countermeasureframes) do
                                            if (j:GetAttribute("group")) == tostring(k) then
                                                j.BackgroundColor3 = Color3.fromRGB(90, 119, 189)
                                                j.BackgroundTransparency = 0.1
                                            end
                                        end
                                    end
                                end
                            end

                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "Smoke")).LoadingBar,
                                TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(1, 0, 0, 0)}
                            ):Play()
                        elseif a1 == 6 then
                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "Smoke")).LoadingBar,
                                TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(1, 0, 0, 0)}
                            ):Play()
                        end
                    end

                    if u4096.chassis:GetAttribute("MaxAPS") then
                        local v1 = (u4096.chassis:GetAttribute("MaxAPS"))
                            - (u4096.chassis:GetAttribute("MinAPS") or 0)
                        local TotalAPSFrameTurret = u4096.gui:FindFirstChild("TotalAPSFrameTurret")
                        local TotalAPSFrameHull = u4096.gui:FindFirstChild("TotalAPSFrameHull")

                        if a1 == 7 then
                            if TotalAPSFrameTurret then
                                TotalAPSFrameTurret.ResupAPSRing.Right.ImageLabel.UIGradient.Rotation = math.clamp(a2 / 10 * v1, 0, 180)
                                TotalAPSFrameTurret.ResupAPSRing.Left.ImageLabel.UIGradient.Rotation = math.clamp(a2 / 10 * v1, 180, 360)
                            end

                            if TotalAPSFrameHull then
                                TotalAPSFrameHull.ResupAPSRing.Right.ImageLabel.UIGradient.Rotation = math.clamp(a2 / 10 * v1, 0, 180)
                                TotalAPSFrameHull.ResupAPSRing.Left.ImageLabel.UIGradient.Rotation = math.clamp(a2 / 10 * v1, 180, 360)
                            end
                        elseif a1 == 8 or a1 == 6 then
                            if TotalAPSFrameTurret then
                                TotalAPSFrameTurret.ResupAPSRing.Right.ImageLabel.UIGradient.Rotation = 0
                                TotalAPSFrameTurret.ResupAPSRing.Left.ImageLabel.UIGradient.Rotation = 180
                            end

                            if TotalAPSFrameHull then
                                TotalAPSFrameHull.ResupAPSRing.Right.ImageLabel.UIGradient.Rotation = 0
                                TotalAPSFrameHull.ResupAPSRing.Left.ImageLabel.UIGradient.Rotation = 180
                            end
                        end
                    end

                    if shared.barTile(u4096.frameBox, "RKT") then
                        if a1 == 10 then
                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "RKT")).LoadingBar,
                                TweenInfo.new(a2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Size = UDim2.new(1, 0, 1, 0)}
                            ):Play()
                        elseif a1 == 11 then
                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "RKT")).LoadingBar,
                                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(1, 0, 0, 0)}
                            ):Play()

                            wait(0.3)

                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "RKT")).LoadingBar,
                                TweenInfo.new(math.clamp(a2 - 0.3, 0, 99999), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Size = UDim2.new(1, 0, 1, 0)}
                            ):Play()
                        elseif a1 == 12 then
                            TweenService:Create(
                                (shared.barTile(u4096.frameBox, "RKT")).LoadingBar,
                                TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                                {Size = UDim2.new(1, 0, 0, 0)}
                            ):Play()
                        end
                    end

                    return nil
                end)

                table.insert(shared.turretConns, v22)

                v23 = shared
                v24 = shared
                v25, v26 = Inputs.zoomedDo(u4096.chassis, u4096.binocFrame, u4096.topPoint)
                v23.storeZoom = v25
                v24.storeFoV = v26
                dispatch = if shared.zoomed.Value == false then 237 else 236
            else
                dispatch = if not shared.BToggle then 238 else 237
            end
        elseif dispatch < 239 then
            if dispatch < 238 then
                Inputs.zoomTransp(u4096.chassis, 0)
            else
                Inputs.zoomTransp(u4096.chassis, 1, u4219, u4239, u4096.crewAttr, u4228, u4249)
            end

            dispatch = 239
        elseif dispatch < 240 then
            Inputs.toggleShift(u4096.chassis, u4096.binocFrame, u4096.topPoint, u4219, u4239, u4096.crewAttr, u4228, u4249)

            function keyPressUpdate()
                -- Line: 1712
                -- upvalues: u3625 (val), u4096 (val), u1966 (ref), TweenService (val)
                if not u3625[Enum.KeyCode.J] then
                    u1966 = 0

                    if shared.jkeyhb then
                        shared.jkeyhb:Disconnect()

                        if u4096.player.PlayerGui.ownNotif:FindFirstChild("jframe") then
                            TweenService:Create(
                                u4096.player.PlayerGui.ownNotif:FindFirstChild("jframe"),
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u4096.player.PlayerGui.ownNotif:FindFirstChild("jframe").Frame,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u4096.player.PlayerGui.ownNotif:FindFirstChild("jframe").TextLabel,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TextTransparency = 1}
                            ):Play()

                            task.defer(function() -- Line: 1767; upvalues: u4096 (upval)
                                wait(0.2)
                                u4096.player.PlayerGui.ownNotif:FindFirstChild("jframe"):Destroy()

                                return nil
                            end)
                        end
                    end

                    return
                end

                local u11 = Instance.new("Frame", u4096.player.PlayerGui.ownNotif)
                local v1 = Instance.new("UICorner", u11)
                v1.CornerRadius = UDim.new(0.1, 0)
                u11.Name = "jframe"
                u11.Size = UDim2.new(0.2, 0, 0.05, 0)
                u11.AnchorPoint = Vector2.new(0.5, 0.5)
                u11.Position = UDim2.new(0.5, 0, 0.5, 0)
                u11.BackgroundTransparency = 0.5
                u11.BorderSizePixel = 0
                u11.BackgroundColor3 = Color3.new(0, 0, 0)
                local u47 = Instance.new("Frame", u11)
                u47.Size = UDim2.new(0, 0, 1, 0)
                u47.BackgroundTransparency = 0.5
                u47.BorderSizePixel = 0
                u47.BackgroundColor3 = Color3.new(1, 0.290196, 0.290196)
                v1:Clone().Parent = u47
                local u67 = Instance.new("TextLabel", u11)
                u67.Size = UDim2.new(1, 0, 1, 0)
                u67.BackgroundTransparency = 1
                u67.TextColor3 = Color3.new(1, 1, 1)
                u67.BorderSizePixel = 0
                u67.TextScaled = true
                u67.Font = Enum.Font.Gotham
                u67.Text = "Hold J to bail out"
                u67.ZIndex = 3
                u1966 = 0

                if shared.jkeyhb == nil then
                    local _shared = shared
                    _shared.jkeyhb = u4096.runservice.Heartbeat:Connect(function(a1)
                        -- Line: 1513
                        -- upvalues: u1966 (upval), u47 (val), TweenService (upval), u11 (val), u67 (val), u4096 (upval)
                        u1966 = u1966 + a1
                        u47.Size = UDim2.new(u1966 / 3, 0, 1, 0)

                        if u1966 >= 3 then
                            if shared.jkeyhb then
                                shared.jkeyhb:Disconnect()
                            end

                            TweenService:Create(
                                u11,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u47,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u67,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TextTransparency = 1}
                            ):Play()

                            u4096.bailOut()

                            task.defer(function() -- Line: 1537; upvalues: u11 (upval)
                                wait(0.2)
                                u11:Destroy()

                                return nil
                            end)
                        end
                    end)

                    if not shared.turretConns then
                        return
                    end

                    table.insert(shared.turretConns, shared.jkeyhb)

                    return
                end

                if shared.jkeyhb.Connected == false then
                    local _shared_4 = shared
                    _shared_4.jkeyhb = u4096.runservice.Heartbeat:Connect(function(a1)
                        -- Line: 1513
                        -- upvalues: u1966 (upval), u47 (val), TweenService (upval), u11 (val), u67 (val), u4096 (upval)
                        u1966 = u1966 + a1
                        u47.Size = UDim2.new(u1966 / 3, 0, 1, 0)

                        if u1966 >= 3 then
                            if shared.jkeyhb then
                                shared.jkeyhb:Disconnect()
                            end

                            TweenService:Create(
                                u11,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u47,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            TweenService:Create(
                                u67,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TextTransparency = 1}
                            ):Play()

                            u4096.bailOut()

                            task.defer(function() -- Line: 1537; upvalues: u11 (upval)
                                wait(0.2)
                                u11:Destroy()

                                return nil
                            end)
                        end
                    end)

                    if shared.turretConns then
                        table.insert(shared.turretConns, shared.jkeyhb)
                    end
                end
            end

            function captureBinoParallax(a1) -- Line: 1777; upvalues: u4096 (val), Camera (val), Inputs (val)
                if not _G.controllingdrone
                    and not shared.FCS2
                    and u4096.chassis
                    and u4096.chassis.Parent then
                    local v1
                    local v2 = Camera.ViewportSize.Y
                        / (if a1 and not shared.zoomed.Value then 3 else 2)
                    local v3 = Camera:ViewportPointToRay(Camera.ViewportSize.X / 2, v2, 0)
                    v2 = Inputs.aimStartAtTurret(u4096.chassis, v3.Origin, v3.Direction)
                    local v4 = {u4096.chassis, workspace:FindFirstChild("VehiclesSim")}

                    if u4096.player.Character then
                        table.insert(v4, u4096.player.Character)
                    end

                    _, v1 = u4096.segmentRay(v2, v3.Origin + v3.Direction * 5000, v4, true)

                    if not v1 then
                        return
                    end

                    shared.parallaxLookTarget = v1
                    shared.parallaxLockLastSet = nil
                    shared.parallaxLockAccMouse = nil
                    shared.parallaxLockFromRenderedCam = nil

                    if a1 then
                        shared.parallaxAnchorHullPos = nil
                        shared.parallaxLockExpire = nil

                        return
                    end

                    local HullNode = u4096.chassis:FindFirstChild("HullNode")
                    local _shared = shared
                    _shared.parallaxAnchorHullPos = HullNode and HullNode:GetRenderCFrame().Position
                        or nil
                    shared.parallaxLockExpire = tick() + 0.25
                end
            end

            v24 = shared.BinoChange.Changed:Connect(function(a1)
                -- Line: 1814
                -- upvalues: captureBinoParallax (val), u4096 (val), TweenService (val)
                captureBinoParallax(a1 == true)

                if a1 ~= true then
                    shared.zoomed.Value = false
                    shared.rootPart = u4096.topPoint
                    shared.zoom = shared.storeZoom
                    shared.fov = shared.baseFov
                    u4096.UserInputService.MouseDeltaSensitivity = 1 * shared.ThirdPersonSens

                    TweenService:Create(
                        u4096.binocFrame,
                        TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageTransparency = 1}
                    ):Play()

                    TweenService:Create(
                        shared.zoomFollow,
                        TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Value = shared.storeZoom}
                    ):Play()

                    TweenService:Create(
                        shared.fovFollow,
                        TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Value = 48}
                    ):Play()

                    return
                end

                if not shared.zoomed.Value then
                    shared.storeZoom = shared.zoom
                end

                shared.rootPart = u4096.topPoint
                shared.zoomed.Value = true
                shared.zoom = 0
                shared.fov = 6.1
                u4096.UserInputService.MouseDeltaSensitivity = 0.5 * shared.FirstPersonSens
                u4096.binocFrame.Size = UDim2.new(1, 20, 1, 20)
                u4096.binocFrame.ZIndex = 0

                TweenService:Create(
                    u4096.binocFrame,
                    TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 0}
                ):Play()

                TweenService:Create(
                    shared.zoomFollow,
                    TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = 0}
                ):Play()

                TweenService:Create(
                    shared.fovFollow,
                    TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = 6.1}
                ):Play()
            end)

            table.insert(shared.turretConns, v24)
            Inputs.holdXRay(u4219, u4239, u4096.crewAttr, u4228, u4249)

            function v24(a1, a2) -- Line: 1870; upvalues: u3641 (val), u3625 (val), keyPressUpdate (val), u4096 (val)
                if u3641[a1.KeyCode] and not a2 then
                    u3625[a1.KeyCode] = true
                    keyPressUpdate()
                end

                if not a2 and a1.KeyCode == Enum.KeyCode.ButtonL3 then
                    u4096.mouse2Down = true
                end
            end

            function v25(a1, a2) -- Line: 1880; upvalues: u3625 (val), keyPressUpdate (val)
                if u3625[a1.KeyCode] and not a2 then
                    u3625[a1.KeyCode] = false
                    keyPressUpdate()
                end
            end

            v26 = shared
            v26.mb2d = u4096.mouse.Button2Down:Connect(function() -- Line: 1887; upvalues: u4096 (val)
                u4096.mouse2Down = true
            end)
            dispatch = if not shared.turretConns then 241 else 240
        elseif dispatch < 241 then
            table.insert(shared.turretConns, shared.mb2d)

            dispatch = 241
        else
            v26 = shared
            v26.mb1u = u4096.mouse.Button1Down:Connect(function() -- Line: 1892; upvalues: u4096 (val)
                u4096.mouse1Down = true
            end)
            dispatch = if not shared.turretConns then 243 else 242
        end
    elseif dispatch < 280 then
        if dispatch < 251 then
            if dispatch < 246 then
                if dispatch < 244 then
                    if dispatch < 243 then
                        table.insert(shared.turretConns, shared.mb1u)

                        dispatch = 243
                    else
                        v26 = shared
                        v26.mb1u = u4096.mouse.Button1Up:Connect(function() -- Line: 1897; upvalues: u4096 (val)
                            u4096.mouse1Down = false
                        end)
                        dispatch = if not shared.turretConns then 245 else 244
                    end
                elseif dispatch < 245 then
                    table.insert(shared.turretConns, shared.mb1u)

                    dispatch = 245
                else
                    shared.scopeGlass = Instance.new("Part", u4096.chassis.Turret)
                    shared.scopeGlass.Anchored = true
                    shared.scopeGlass.CollisionGroup = "1IGNORED"
                    shared.scopeGlass.Size = Vector3.new(1, 1, 0)
                    shared.scopeGlass.Transparency = 1
                    u4096.surfaceGui = Instance.new("SurfaceGui", shared.scopeGlass)
                    u4096.surfaceGui.LightInfluence = 0
                    u4096.surfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
                    u4096.surfaceGui.CanvasSize = Vector2.new(1024, 1024)
                    u4096.surfaceGui.Face = "Back"
                    u4096.surfaceGui.Name = "sg"
                    u4096.scopeImg = Instance.new("ImageLabel", u4096.surfaceGui)
                    u4096.scopeImg.Name = "ScopeImg"
                    u4096.scopeImg.BackgroundTransparency = 1
                    u4096.scopeImg.ImageColor3 = Color3.fromRGB(0, 0, 0)
                    u4096.scopeImg.Image = "rbxassetid://16972236562"
                    u4096.scopeImg.Size = UDim2.new(1, 0, 1, 0)
                    u4096.RFTime = 2
                    v26 = u4096.turretModelReal:GetAttribute("RangefinderType")
                    dispatch = if v26 then 247 else 246
                end
            elseif dispatch < 248 then
                if dispatch < 247 then
                    v26 = 0
                    dispatch = 247
                else
                    u4096.RFType = v26
                    dispatch = if not u4096.RFType then 252 else 248
                end
            elseif dispatch < 249 then
                dispatch = if u4096.RFType ~= 0 then 250 else 249
            elseif dispatch < 250 then
                u4096.RFTime = 2
                dispatch = 252
            else
                dispatch = if u4096.RFType ~= 2 then 252 else 251
            end
        elseif dispatch < 268 then
            if dispatch < 257 then
                if dispatch < 252 then
                    u4096.RFTime = 0.4
                    dispatch = 252
                else
                    function getAdjustedDistanceEyeball(a1) -- Line: 1933
                        if a1 < 100 then
                            return math.floor(a1 / 10 + 0.5) * 10
                        end

                        if a1 < 300 then
                            return math.floor(a1 / 25 + 0.5) * 25
                        end

                        if a1 < 700 then
                            return math.floor(a1 / 50 + 0.5) * 50
                        end

                        if a1 < 1600 then
                            return math.floor(a1 / 100 + 0.5) * 100
                        end

                        return math.floor(a1 / 200 + 0.5) * 200
                    end

                    function v27(a1) -- Line: 1952
                        if a1 < 100 then
                            return math.floor(a1 / 5 + 0.5) * 5
                        end

                        if a1 < 1000 then
                            return math.floor(a1 / 10 + 0.5) * 10
                        end

                        return math.floor(a1 / 20 + 0.5) * 20
                    end

                    u4096.progressHolderAnim = 0
                    u4096.progressHolderTransparency = 0.6
                    u4096.intChanged = (Instance.new("IntValue"))
                    u4096.lastnotif = nil
                    v28 = shared
                    v28.intc = (u4096.intChanged:GetPropertyChangedSignal("Value")):Connect(function()
                        -- Line: 1969
                        -- upvalues: u4096 (val), Camera (val), getAdjustedDistanceEyeball (val)
                        if u4096.intChanged.Value == 1 then
                            local Instance_2, Position_2, v1, v2
                            u4096.intChanged.Value = 0
                            local v3 = {workspace.VehiclesSim, u4096.chassis}
                            local v4 = nil
                            local v5 = RaycastParams.new()
                            v5.ExcludeInstances = v3

                            for i = 1, 30 do
                                v3 = Camera:ViewportPointToRay(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / (if not shared.zoomed.Value then 3 else 2), 0)
                                v1 = Ray.new(v4 or Camera.CFrame.Position, v3.Direction * 595)
                                v3 = workspace:Raycast(v1.Origin, v1.Direction, v5)
                                Instance_2 = v3 and v3.Instance
                                Position_2 = v3 and v3.Position or v1.Origin + v1.Direction

                                if Instance_2 and Instance_2:HasTag("SmokeObj") then
                                    u4096.distanceLabel.Text = ">5000m"
                                    return
                                end

                                if not Instance_2 then
                                    v4 = Position_2
                                    u4096.distanceLabel.Text = ">5000m"
                                else
                                    v3 = (Position_2 - u4096.alignPartVt.Position).Magnitude / 3.57

                                    if u4096.RFType == 2 then
                                        u4096.distanceLabel.Text = (math.floor(v3 + 0.5)) .. "m"
                                        shared.sightVal.Value = v3

                                        if not u4096.lastnotif or 0.5 <= tick() - u4096.lastnotif then
                                            u4096.lastnotif = tick()
                                            game.ReplicatedStorage.yook:FireServer(u4096.chassis, v1.Origin, v1.Direction)
                                        end
                                    else
                                        if u4096.RFType ~= 1 then
                                            v2 = getAdjustedDistanceEyeball(v3)
                                        else
                                            v2 = if v3 < 100 then
                                                math.floor(v3 / 5 + 0.5) * 5
                                            else
                                                if not (v3 < 1000) then
                                                    math.floor(v3 / 20 + 0.5) * 20
                                                else
                                                    math.floor(v3 / 10 + 0.5) * 10
                                            shared.sightVal.Value = v2
                                        end

                                        u4096.distanceLabel.Text = v2 .. "m"
                                    end
                                end
                            end
                        end
                    end)
                    u4096.viewPort = Instance.new("ViewportFrame", u4096.gui)
                    u4096.viewPort.Size = UDim2.new(0.35, 0, 0.35, 0)
                    u4096.viewPort.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    u4096.viewPort.AnchorPoint = Vector2.new(0, 1)
                    u4096.viewPort.Position = UDim2.new(0, 0, 1, 0)
                    u4096.viewPort.BackgroundColor3 = Color3.new(0, 0, 0)
                    u4096.viewPort.BorderColor3 = Color3.new(0.6, 0.5, 0.4)
                    u4096.viewPort.BorderSizePixel = 0
                    u4096.viewPort.BackgroundTransparency = 1
                    v28 = Instance.new("UICorner", u4096.viewPort)
                    v28.CornerRadius = UDim.new(1, 0)
                    u4096.gui2 = u4096.gui:Clone()
                    u4096.gui2.Parent = game.Players.LocalPlayer.PlayerGui
                    u4096.gui2.Name = "ViewPort2"
                    u4096.gui2.ScreenInsets = Enum.ScreenInsets.None
                    u4096.gui2.DisplayOrder = 0
                    v29 = next
                    v30, v31 = u4096.gui:GetChildren()
                    local dispatchExit8 = nil

                    for k6, i7 in v29, v30, v31 do
                        local dispatch9 = 253

                        while true do
                            if dispatch9 < 254 then
                                dispatch9 = if i7.Name == "Marker" then 255 else 254
                            else
                                if not (dispatch9 < 255) then
                                    i7:Destroy()
                                    break
                                end

                                if i7.Name ~= "DistMarker" then
                                    break
                                else
                                    dispatch9 = 255
                                end
                            end
                        end

                        if dispatchExit8 then
                            break
                        end
                    end

                    dispatch = 257
                end
            elseif dispatch < 262 then
                v29 = next
                v30, v31 = u4096.gui2:GetChildren()
                local dispatchExit9 = nil

                for k7, i8 in v29, v30, v31 do
                    local dispatch10 = 258

                    while true do
                        if dispatch10 < 259 then
                            dispatch10 = if i8.Name == "Marker" then 260 else 259
                        else
                            if not (dispatch10 < 260) then
                                i8:Destroy()
                                break
                            end

                            if i8.Name ~= "DistMarker" then
                                break
                            else
                                dispatch10 = 260
                            end
                        end
                    end

                    if dispatchExit9 then
                        break
                    end
                end

                dispatch = 262
            elseif dispatch < 267 then
                v28 = Instance.new("ImageLabel", u4096.gui)
                v28.Size = UDim2.new(0.35, 0, 0.35, 0)
                v28.SizeConstraint = Enum.SizeConstraint.RelativeYY
                v28.Image = "rbxassetid://14572052739"
                v28.ImageColor3 = Color3.new(0, 0, 0)
                v28.BackgroundTransparency = 1
                v28.ImageTransparency = 0
                v28.AnchorPoint = Vector2.new(0, 1)
                v28.ZIndex = -10
                v28.Position = UDim2.new(0, 0, 1, 0)
                v28.Visible = false
                v29 = {v2, shared.ui3, u4096.viewPort, v28}
                local dispatchExit10 = nil

                for i9, i92 in ipairs(u4096.gui2:GetChildren()) do
                    local dispatch11 = 263

                    while true do
                        if dispatch11 < 264 then
                            dispatch11 = if i92:IsA("Frame") then 265 else 264
                        else
                            if not (dispatch11 < 265) then
                                table.insert(v29, i92)
                                break
                            end

                            if not i92:IsA("ViewportFrame") then
                                break
                            else
                                dispatch11 = 265
                            end
                        end
                    end

                    if dispatchExit10 then
                        break
                    end
                end

                dispatch = 267
            else
                u4096.viewportHud.attach(v29)
                u4096.viewportHud.bindVehicle(u4096)
                u4096.guiCreatorMS.setBarAnchor(u4096.viewportHud.anchor() or v2)

                u4096.track = {}
                u4096.trackView = {}
                dispatch = if u4096.hullModel2:GetAttribute("Plane") == true then 272 else 268
            end
        elseif dispatch < 273 then
            if dispatch < 272 then
                v29 = next
                v30, v31 = u4096.chassis:WaitForChild("WheelsFolder"):GetDescendants()
                local dispatchExit11 = nil

                for k8, i10 in v29, v30, v31 do
                    local dispatch12 = 269

                    while true do
                        if not (dispatch12 < 270) then
                            table.insert(u4096.track, i10)
                            table.insert(u4096.trackView, (i10:Clone()))

                            i10.CollisionGroup = "1IGNORED"
                            break
                        end

                        if not string.find(i10.Name, "Track") then
                            break
                        else
                            dispatch12 = 270
                        end
                    end

                    if dispatchExit11 then
                        break
                    end
                end

                if not dispatchExit11 then end

                dispatch = 272
            else
                dispatch = if u4096.hullModel2:GetAttribute("Wheeled") ~= true then 286 else 273
            end
        elseif dispatch < 274 then
            v28 = u4096.chassis.Hull[u4096.chassis.HullStr.Value]:FindFirstChild("Wheels")
            dispatch = if not v28 then 279 else 274
        elseif dispatch < 279 then
            v29 = next
            v30, v31 = v28:GetDescendants()
            local dispatchExit12 = nil

            for k9, i11 in v29, v30, v31 do
                local dispatch13 = 275

                while true do
                    if not (dispatch13 < 276) then
                        if not (dispatch13 < 277) then
                            table.insert(u4096.track, i11)
                            table.insert(u4096.trackView, (i11:Clone()))

                            i11.CollisionGroup = "1IGNORED"
                            break
                        end

                        if not i11:IsA("MeshPart") then
                            break
                        else
                            dispatch13 = 277
                        end
                    elseif not string.find(i11.Name, "Wheel") then
                        break
                    else
                        dispatch13 = 276
                    end
                end

                if dispatchExit12 then
                    break
                end
            end

            if not dispatchExit12 then end

            dispatch = 279
        else
            v28 = u4096.chassis:FindFirstChild("WheelsFolder")
            dispatch = if not v28 then 286 else 280
        end
    elseif dispatch < 294 then
        if dispatch < 289 then
            if dispatch < 287 then
                if dispatch < 286 then
                    local dispatchExit13 = nil

                    for i12, i122 in ipairs(v28:GetDescendants()) do
                        local dispatch14 = 281

                        while true do
                            if not (dispatch14 < 283) then
                                if not (dispatch14 < 284) then
                                    table.insert(u4096.track, i122)
                                    table.insert(u4096.trackView, (i122:Clone()))

                                    i122.CollisionGroup = "1IGNORED"
                                    break
                                end

                                if table.find(u4096.track, i122) then
                                    break
                                else
                                    dispatch14 = 284
                                end
                            elseif dispatch14 < 282 then
                                if not i122:IsA("BasePart") then
                                    break
                                else
                                    dispatch14 = 282
                                end
                            elseif i122:GetAttribute("SteerType") == nil then
                                break
                            else
                                dispatch14 = 283
                            end
                        end

                        if dispatchExit13 then
                            break
                        end
                    end

                    if not dispatchExit13 then end

                    dispatch = 286
                else
                    u2512 = {}
                    u2512[1] = shared.hullParts
                    u2512[2] = shared.hullPartsnont
                    u2512[3] = shared.turretParts
                    u2512[4] = shared.moduleParts
                    u2512[5] = shared.gunParts
                    scopeGlass = shared.scopeGlass
                    scopeBlack = shared.scopeBlack
                    GunMount = shared.GunMount

                    u4096.chassis.Destroying:Once(function()
                        -- Line: 2119
                        -- upvalues: u4096 (val), u4219 (val), u4239 (val), u4228 (val), u4249 (val), u3199 (val)
                        -- upvalues: u4318 (val), u2512 (val), scopeGlass (val), scopeBlack (val), GunMount (val)
                        for i, v in ipairs({
                            u4096.modulesAttr,
                            u4096.crewAttr,
                            u4096.track,
                            u4096.trackView,
                            u4096.beamTrax,
                            u4096.secondaryMslTbl,
                            u4096.MiscCtrlTbl,
                            u4096.HzHingeCtrlTbl,
                            u4096.VtHingeCtrlTbl,
                            u4096.smokeTbl,
                            u4096.countermeasureTbl,
                            u4219,
                            u4239,
                            u4228,
                            u4249,
                            u3199,
                            u4318,
                        }) do
                            if type(v) == "table" then
                                table.clear(v)
                            end
                        end

                        for i2, i3 in ipairs(u2512) do
                            table.clear(i3)
                        end

                        if shared.scopeGlass == scopeGlass then
                            shared.scopeGlass = nil
                        end

                        if shared.scopeBlack == scopeBlack then
                            shared.scopeBlack = nil
                        end

                        if shared.GunMount == GunMount then
                            shared.GunMount = nil
                        end

                        if type(shared.mobileSupported) == "table"
                            and shared.mobileSupported.chassis == u4096.chassis then
                            shared.mobileSupported = nil
                        end

                        u4096.fireTw = nil
                        task.defer(function() -- Line: 2146; upvalues: u4096 (upval)
                            if typeof(shared.topPoint) == "Instance"
                                and not shared.topPoint:IsDescendantOf(workspace) then
                                shared.topPoint = nil
                            end

                            if typeof(shared.rootPart) == "Instance"
                                and not shared.rootPart:IsDescendantOf(workspace) then
                                shared.rootPart = nil
                            end

                            u4096.chassis = nil
                        end)
                    end)

                    function v32() -- Line: 2159
                        if shared.repairInputConns then
                            local _next = next
                            local repairInputConns = shared.repairInputConns

                            for k, v in _next, repairInputConns do
                                v:Disconnect()
                            end
                        end
                    end

                    function u4096.destroyChildren(a1) -- Line: 2167; upvalues: u4096 (val)
                        if u4096.notifGuiOwn:FindFirstChild(a1) then
                            u4096.notifGuiOwn[a1]:Destroy()
                        end
                    end

                    function makeFireLabel() -- Line: 2173; upvalues: u4096 (val)
                        if not u4096.player.PlayerGui.ownNotif:FindFirstChild("FireLabel") then
                            if (u4096.UserInputService:GetLastInputType())
                                == Enum.UserInputType.Gamepad1 then
                                shared.makeRepairButton("Press <b>Ⓧ</b> to put out fire", "FireLabel")
                                return
                            end

                            shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Press <b>6</b> to put out fire" else "Tap to put out fire", "FireLabel")
                        end
                    end

                    function createAndDestroyPart(a1, a2) -- Line: 2183; upvalues: u4096 (val), TweenService (val)
                        local _rFiredot, _rFiredot_2, v1

                        for k, v in next, u4096.modulesAttr do
                            if v ~= a1
                                and not string.find(v.Name, "Track")
                                and not string.find(v.Name, "Wheel")
                                and v.Name ~= "APS"
                                and v.Name ~= "APS Radar"
                                and v.Name ~= "LWS"
                                and v.Name ~= "MAW"
                                and v.Name ~= "IRCM"
                                and v.Name ~= "Radar"
                                and v.Name ~= "Secondary"
                                and v.Name ~= "Cannon"
                                and (a1.Position - v.Position).Magnitude < a2 then
                                _rFiredot_2 = u4096._rFiredot
                                v1 = math.clamp((a1.Position - v.Position).Magnitude ^ -1, 0, 1)

                                _rFiredot_2:FireServer(v, v1)
                            end
                        end

                        for k2, i in next, u4096.crewAttr do
                            if (a1.Position - i.Position).Magnitude < a2 then
                                _rFiredot = u4096._rFiredot
                                v1 = math.clamp((a1.Position - i.Position).Magnitude ^ -1, 0, 1)

                                _rFiredot:FireServer(i, v1)
                            end
                        end

                        local v2 = Instance.new("Part", u4096.gui2.ViewportFrame)
                        v2.Shape = Enum.PartType.Ball
                        v2.Position = a1.Position
                        v2.Anchored = true
                        v2.Material = Enum.Material.Neon
                        v2.Color = Color3.new(1, 0.5, 0)
                        v2.Size = Vector3.new(1, 1, 1)

                        TweenService:Create(
                            v2,
                            TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = Vector3.new(7, 7, 7)}
                        ):Play()

                        TweenService:Create(
                            v2,
                            TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {Transparency = 1}
                        ):Play()

                        u4096.debris:AddItem(v2, 0.8)
                    end

                    function u4096.fireTw(a1)
                        -- Line: 2220
                        -- upvalues: u4096 (val), makeFireLabel (val), createAndDestroyPart (val), u4295 (ref)
                        -- upvalues: u3199 (val)
                        local chassis = u4096.chassis
                        task.defer(function()
                            -- Line: 2223
                            -- upvalues: a1 (val), u4096 (upval), makeFireLabel (upval), chassis (val)
                            -- upvalues: createAndDestroyPart (upval), u4295 (upval), u3199 (upval)
                            if a1.Name ~= "Engine" then
                                shared.onFire = true

                                if shared.repairInputConns then
                                    local _next = next
                                    local repairInputConns = shared.repairInputConns

                                    for k3, j in _next, repairInputConns do
                                        j:Disconnect()
                                    end
                                end

                                u4096.destroyChildren("RepairLabel")
                                u4096.destroyChildren("UnRepairLabel")
                                u4096.destroyChildren("OtherRepairLabel")
                                u4096.destroyChildren("UnOtherRepairLabel")
                                makeFireLabel()

                                local u55 = 0

                                while a1:GetAttribute("Fire") == 1 do
                                    if chassis:GetAttribute("Dead") == true then
                                        break
                                    end

                                    if not chassis:IsDescendantOf(workspace) then
                                        return
                                    end

                                    u55 = u55 + 0.3

                                    if not u4096.gui2:FindFirstChild("ViewportFrame") then
                                        break
                                    end

                                    task.defer(function()
                                        -- Line: 2241
                                        -- upvalues: createAndDestroyPart (upval), a1 (upval), u55 (ref)
                                        createAndDestroyPart(a1, u55)
                                    end)

                                    task.wait(0.3)
                                end

                                return
                            end

                            if a1.Name == "Engine" and u4295 == 0 then
                                local v1 = 0
                                local _next_2 = next
                                local v2 = nil

                                for k, v in _next_2, u3199, v2 do
                                    v1 = v1
                                        + (math.clamp(v:GetAttribute("Health"), 0, (1 / 0)))
                                            / v:GetAttribute("TotalHealth")
                                end

                                if (math.random(0, 10000)) <= (1 - v1 / #u3199) * 10000 then
                                    shared.stopRep()

                                    shared.onFire = true
                                    u4295 = 1
                                    v2 = a1

                                    u4096._rFireHandler:FireServer(v2, "fire")

                                    if shared.repairInputConns then
                                        local _next_3 = next
                                        local repairInputConns_2 = shared.repairInputConns

                                        for k2, i in _next_3, repairInputConns_2 do
                                            i:Disconnect()
                                        end
                                    end

                                    u4096.destroyChildren("RepairLabel")
                                    u4096.destroyChildren("UnRepairLabel")
                                    u4096.destroyChildren("OtherRepairLabel")
                                    u4096.destroyChildren("UnOtherRepairLabel")
                                    makeFireLabel()

                                    local u139 = 0
                                    local _shared = shared
                                    _shared.ef = (a1:GetAttributeChangedSignal("Fire")):Connect(function()
                                        -- Line: 2264
                                        -- upvalues: a1 (upval), u4295 (upval), u139 (ref), chassis (upval)
                                        -- upvalues: createAndDestroyPart (upval)
                                        if a1:GetAttribute("Fire") == 0 then
                                            u4295 = 0
                                            u139 = 0

                                            if shared.ef then
                                                shared.ef:Disconnect()

                                                shared.ef = nil
                                            end

                                            return
                                        end

                                        while a1:GetAttribute("Fire") == 1 do
                                            if chassis:GetAttribute("Dead") == true then
                                                break
                                            end

                                            if not chassis:IsDescendantOf(workspace) then
                                                return
                                            end

                                            u139 = u139 + 0.3
                                            task.defer(function()
                                                -- Line: 2280
                                                -- upvalues: createAndDestroyPart (upval), a1 (upval), u139 (upval)
                                                createAndDestroyPart(a1, u139)
                                            end)

                                            wait(0.3)
                                        end
                                    end)
                                end
                            end
                        end)
                    end

                    u4096.frameNotif.Size = UDim2.new(1, 0, 1, 0)
                    u4096.frameNotif.Position = UDim2.new(0.225, 10, -0.025, -60)
                    u4096.frameNotif.BorderSizePixel = 0
                    u4096.frameNotif.BackgroundTransparency = 1
                    u4096.moduleframe = Instance.new("Frame", u4096.notifGuiOwn)
                    u4096.moduleframe.SizeConstraint = Enum.SizeConstraint.RelativeYY
                    u4096.moduleframe.BackgroundTransparency = 1
                    u4096.moduleframe.Name = "ModuleFrame"
                    v33 = Instance.new("UIListLayout", u4096.moduleframe)
                    v33.FillDirection = Enum.FillDirection.Vertical
                    v33.VerticalAlignment = Enum.VerticalAlignment.Bottom
                    v33 = Instance.new("UIListLayout", u4096.frameNotif)
                    v33.FillDirection = Enum.FillDirection.Vertical
                    v33.VerticalAlignment = Enum.VerticalAlignment.Bottom
                    u4096.frameRounded = Instance.new("Frame", u4096.notifGuiOwn)
                    u4096.frameRounded.BackgroundTransparency = 1
                    u4096.frameRounded.BorderSizePixel = 0
                    u4096.frameRounded.BackgroundColor3 = Color3.new(0, 0, 0)
                    u4096.frameRounded.AnchorPoint = Vector2.new(0, 1)
                    u4096.frameRounded.Position = UDim2.new(0, 0, 0.996, 0)
                    u4096.frameRounded.ZIndex = -1

                    Instance.new("UICorner", u4096.frameRounded)

                    shared.totalCrew = #u4096.crewAttr
                    u4096.currentCrew = #u4096.crewAttr
                    shared.repairMods = {}
                    shared.ammoracktbl = {}

                    table.insert(u2512, shared.repairMods)
                    table.insert(u2512, shared.ammoracktbl)

                    Sounds = game:GetService("SoundService").Sounds
                    Interior = game:GetService("SoundService").Interior
                    u4096.turretSoundHz = Instance.new("Sound")
                    u4096.turretSoundHz.SoundId = "rbxassetid://" .. script.Parent.HzSound.Value
                    u4096.turretSoundHz.Looped = true
                    u4096.turretSoundHz.Playing = true
                    u4096.turretSoundHz.SoundGroup = Interior
                    u4096.turretSoundHz.Volume = 1.8
                    u4096.turretSoundHz.RollOffMinDistance = 40
                    u4096.turretSoundVt = u4096.turretSoundHz:Clone()
                    u4096.turretSoundVt.SoundId = "rbxassetid://" .. script.Parent.VtSound.Value
                    u4096.turretSoundVt.Volume = 1.4
                    u4096.turretSoundVt.RollOffMinDistance = 40
                    u4096.turretSoundHz.Parent = u4096.alignPartHz
                    u4096.turretSoundVt.Parent = u4096.alignPartVt
                    v34 = shared.zoomFollow.Changed:Connect(function()
                        -- Line: 2350
                        -- upvalues: TweenService (val), u4096 (val), Sounds (val), Interior (val)
                        game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle")

                        if shared.zoom ~= 0 then
                            TweenService:Create(
                                Sounds.EqualizerSoundEffect,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {HighGain = 0, MidGain = 0, LowGain = 0}
                            ):Play()

                            TweenService:Create(
                                Interior,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Volume = 0.3}
                            ):Play()

                            TweenService:Create(
                                u4096.tweenValue,
                                TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                {Value = 0}
                            ):Play()

                            return
                        end

                        if shared.zoomed.Value then
                            TweenService:Create(
                                u4096.tweenValue,
                                TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                {Value = 1}
                            ):Play()
                            return
                        end

                        TweenService:Create(
                            u4096.tweenValue,
                            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                            {Value = 1}
                        ):Play()
                    end)

                    table.insert(shared.turretConns, v34)

                    v34 = shared.zoomed.Changed:Connect(function(a1)
                        -- Line: 2386
                        -- upvalues: u4096 (val), TweenService (val), Sounds (val), Interior (val), Inputs (val)
                        -- upvalues: u4219 (val), u4239 (val), u4228 (val), u4249 (val), Camera (val)
                        local ReloadCircle = game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle")

                        if not a1 then
                            if shared.zoom ~= 0 then
                                TweenService:Create(
                                    u4096.tweenValue,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {Value = 0}
                                ):Play()
                            else
                                TweenService:Create(
                                    u4096.tweenValue,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {Value = 1}
                                ):Play()
                            end

                            Inputs.zoomTransp(u4096.chassis, 0)

                            TweenService:Create(
                                Sounds.EqualizerSoundEffect,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {HighGain = 0, MidGain = 0, LowGain = 0}
                            ):Play()

                            TweenService:Create(
                                Interior,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Volume = 0.3}
                            ):Play()

                            if ReloadCircle then
                                ReloadCircle.ReloadCircleFrame.Position = UDim2.new(0, Camera.ViewportSize.X / 2, 0, Camera.ViewportSize.Y / 3)
                                TweenService:Create(
                                    ReloadCircle.ReloadCircleFrame,
                                    TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {Size = UDim2.new(0.05, 0, 0.05, 0)}
                                ):Play()
                            end

                            return
                        end

                        if not shared.zoomed.Value then
                            TweenService:Create(
                                u4096.tweenValue,
                                TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                {Value = 1}
                            ):Play()
                            return
                        end

                        if not shared.BToggle then
                            local v1 = 1 - (u4096.turretModelReal:GetAttribute("OpenTop") or 0)
                            TweenService:Create(
                                Sounds.EqualizerSoundEffect,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {HighGain = -15 * v1, MidGain = -18 * v1, LowGain = -4 * v1}
                            ):Play()

                            TweenService:Create(
                                Interior,
                                TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {Volume = 1}
                            ):Play()

                            Inputs.zoomTransp(u4096.chassis, 1, u4219, u4239, u4096.crewAttr, u4228, u4249)
                        end

                        TweenService:Create(
                            u4096.tweenValue,
                            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                            {Value = 1}
                        ):Play()

                        if not game.Players.LocalPlayer.PlayerGui:FindFirstChild("ReloadCircle") then
                            return
                        end

                        ReloadCircle.ReloadCircleFrame.Position = UDim2.new(0, Camera.ViewportSize.X / 2, 0, Camera.ViewportSize.Y / 2)
                        local ReloadCircleFrame_2 = ReloadCircle.ReloadCircleFrame
                        local v2 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
                        local v3 = {}
                        local v4 = shared.FCS and u4096.range and UDim2.new(0.03, 0, 0.03, 0)
                            or UDim2.new(0.05, 0, 0.05, 0)
                        v3.Size = v4

                        TweenService:Create(ReloadCircleFrame_2, v2, v3):Play()
                    end)
                    table.insert(shared.turretConns, v34)

                    shared.ib = u4096.UserInputService.InputBegan:Connect(v24)
                    shared.ie = u4096.UserInputService.InputEnded:Connect(v25)

                    require(script:WaitForChild("Extra")).init(u4096)

                    v7 = heyo.Parent.TurretHinge
                    v34 = shared.repairing
                    u4096.crewRole = shared.crewRole
                    dispatch = if u4096.crewRole ~= "gunner" then 288 else 287
                end
            elseif dispatch < 288 then
                u4096.crewAim = require(script:WaitForChild("CrewAim")).new(u4096)
                dispatch = 288
            else
                require(script:WaitForChild("VisualAndControl")).init(u4096)
                u4096.guiCreatorMS.createXRayGui(u4096.frameBox, u4219, u4239, u4096.crewAttr, u4228, u4249)
                u4096.guiCreatorMS.createBinoGui(u4096.frameBox)

                dispatch = if not u4096.smokeTbl[1] then 290 else 289
            end
        elseif dispatch < 291 then
            if dispatch < 290 then
                v35 = _G
                v35.countermeasureframes = u4096.guiCreatorMS.createSmokeGui(u4096.frameBox, #u4096.smokeTbl, u4096.smokeTbl)
                v34 = (shared.barTile(u4096.frameBox, "Smoke")).MouseButton1Click:Connect(function()
                    -- Line: 2511
                    -- upvalues: Inputs (val), u4096 (val)
                    Inputs.doTheThing(u4096.frameBox, u4096.smokeTbl, u4096.chassis)
                end)
                v35 = _G

                function v35.smoke() -- Line: 2515; upvalues: Inputs (val), u4096 (val)
                    Inputs.doTheThing(u4096.frameBox, u4096.smokeTbl, u4096.chassis)
                end

                table.insert(shared.turretConns, v34)

                dispatch = 290
            else
                dispatch = if not u4096.countermeasureTbl[1] then 292 else 291
            end
        elseif dispatch < 292 then
            u4096.guiCreatorMS.createFlareGui(u4096.frameBox, #u4096.countermeasureTbl, u4096.countermeasureTbl)

            v25 = (shared.barTile(u4096.frameBox, "Flare")).MouseButton1Click:Connect(function()
                -- Line: 2525
                -- upvalues: Inputs (val), u4096 (val)
                Inputs.doTheThing(u4096.frameBox, u4096.countermeasureTbl, u4096.chassis, false, nil, 2, u4096.countermeasureTbl)
            end)
            v35 = _G

            function v35.flare() -- Line: 2537; upvalues: Inputs (val), u4096 (val)
                Inputs.doTheThing(u4096.frameBox, u4096.countermeasureTbl, u4096.chassis, false, nil, 2, u4096.countermeasureTbl)
            end

            table.insert(shared.turretConns, v25)

            dispatch = 292
        elseif dispatch < 293 then
            require(script:WaitForChild("Camera")).init(u4096)

            v35 = u4096.runservice.Stepped:Connect(function(a1, a2)
                -- Line: 2554
                -- upvalues: u4096 (val), u4165 (val), heyo (val)
                if u4096.chassis
                    and u4096.chassis:FindFirstChild("HullNode")
                    and shared.TurretWeight
                    and shared.GunWeight then
                    u4096.lastPhysicsDt = a2

                    if not u4165 then
                        u4096.hullNode.HingeC.ServoMaxTorque = 10000
                            * (shared.TurretWeight + shared.GunWeight)
                        u4096.hullNode.HingeC.TargetAngle = heyo.Parent.TurretHinge.CurrentAngle

                        return
                    end

                    if u4096.gunWeightAttach and u4096.gunMountPart and u4096.gunBrickPart then
                        local HullNode = u4096.chassis.HullNode
                        local v1 = u4096.gunMountPart.Position:Lerp(u4096.gunBrickPart.Position, 0.4)
                        u4096.gunWeightAttach.Position = HullNode.CFrame:PointToObjectSpace(v1)
                        u4096.gunGravityTimer = (u4096.gunGravityTimer or 0) + a2

                        if 1 <= u4096.gunGravityTimer then
                            u4096.gunGravityTimer = 0
                            u4096.gunWeightFullForce = u4096.gunWeightMass * workspace.Gravity
                        end

                        v1 = math.clamp(shared.GroundedRatio or 1, 0, 1)
                        u4096.gunWeightForce.Force = Vector3.new(0, -u4096.gunWeightFullForce * v1, 0)

                        return
                    end

                    return
                end

                if not u4096.chassis or not u4096.chassis:FindFirstChild("HullNode") then
                    shared.RemoveTankFunc()
                end
            end)
            table.insert(shared.turretConns, v35)

            task.spawn(function() -- Line: 2583; upvalues: u4096 (val), TweenService (val)
                local Children, _rFiredot, _rFiredot_2, v1, v2, v3, v4

                while task.wait(1) do
                    if not u4096.chassis or u4096.chassis:GetAttribute("Dead") then
                        break
                    end

                    if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Garage") then
                        break
                    end

                    if workspace:GetAttribute("custom") then
                        break
                    end

                    Children = workspace:GetAttribute("disable_spawn_damage") and {}
                        or workspace.Spawns:GetChildren()
                    v1 = false

                    for k, v in pairs(Children) do
                        if u4096.player.Team then
                            v4 = nil

                            if u4096.player.Team.Name == "Team 1" then
                                v4 = "Team2"
                            elseif u4096.player.Team.Name == "Team 2" then
                                v4 = "Team1"
                            end

                            if v.Name:find(v4) then
                                v3 = math.clamp(math.max(v.Size.X, v.Size.Y) * 6, 0, 600)

                                if u4096.chassis
                                    and u4096.chassis.PrimaryPart
                                    and (v.Position - u4096.chassis.PrimaryPart.Position).Magnitude
                                        <= v3 * 1.1 then
                                    v1 = true

                                    for k2, i in next, u4096.modulesAttr do
                                        if not string.find(i.Name, "Track")
                                            and not string.find(i.Name, "Wheel")
                                            and i.Name ~= "APS"
                                            and i.Name ~= "APS Radar"
                                            and i.Name ~= "LWS"
                                            and i.Name ~= "MAW"
                                            and i.Name ~= "IRCM"
                                            and i.Name ~= "Radar"
                                            and i.Name ~= "Secondary"
                                            and i.Name ~= "Cannon" then
                                            _rFiredot_2 = u4096._rFiredot
                                            v2 = (math.clamp(Random.new():NextNumber(0, 2.5) ^ -1, 0, 1))
                                                * 0.2

                                            _rFiredot_2:FireServer(i, v2)
                                        end
                                    end

                                    for k3, j in next, u4096.crewAttr do
                                        _rFiredot = u4096._rFiredot
                                        v2 = (math.clamp(Random.new():NextNumber(0, 2.5) ^ -1, 0, 1))
                                            * 0.2

                                        _rFiredot:FireServer(j, v2)
                                    end
                                end
                            end
                        end
                    end

                    if not v1 then
                        if u4096.player
                            and u4096.player:FindFirstChild("PlayerGui")
                            and u4096.player.PlayerGui:FindFirstChild("Warnings") then
                            TweenService:Create(
                                u4096.player.PlayerGui.Warnings.spawn,
                                TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                                {TextTransparency = 1}
                            ):Play()
                        end
                    elseif u4096.player
                        and u4096.player:FindFirstChild("PlayerGui")
                        and u4096.player.PlayerGui:FindFirstChild("Warnings") then
                        TweenService:Create(
                            u4096.player.PlayerGui.Warnings.spawn,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                            {TextTransparency = 0}
                        ):Play()
                    end
                end
            end)

            dispatch = if not shared.turretConns then 303 else 293
        else
            dispatch = if not shared.ib then 295 else 294
        end
    elseif dispatch < 299 then
        if dispatch < 296 then
            if dispatch < 295 then
                table.insert(shared.turretConns, shared.ib)

                dispatch = 295
            else
                dispatch = if not shared.ie then 297 else 296
            end
        elseif dispatch < 297 then
            table.insert(shared.turretConns, shared.ie)

            dispatch = 297
        elseif dispatch < 298 then
            dispatch = if not shared.rpd then 299 else 298
        else
            table.insert(shared.turretConns, shared.rpd)

            dispatch = 299
        end
    elseif dispatch < 301 then
        if dispatch < 300 then
            dispatch = if not shared.intc then 301 else 300
        else
            table.insert(shared.turretConns, shared.intc)

            dispatch = 301
        end
    elseif dispatch < 302 then
        dispatch = if not shared.ef then 303 else 302
    else
        if not (dispatch < 303) then
            shared.sightReady = true
            return u4096
        end

        table.insert(shared.turretConns, shared.ef)

        dispatch = 303
    end
end