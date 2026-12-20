-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.LandingGear
-- Decompile time: 270.50 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RigConversion = require((game:GetService("ReplicatedStorage")):WaitForChild("RigConversion"))
local SuspensionRig = script:FindFirstChild("SuspensionRig")

if SuspensionRig then
    SuspensionRig = require(script.SuspensionRig)
end

local GearAnimation = script:FindFirstChild("GearAnimation")

if GearAnimation then
    GearAnimation = require(script.GearAnimation)
end

local GroundSurface = script:FindFirstChild("GroundSurface")

if GroundSurface then
    GroundSurface = require(script.GroundSurface)
end

local u48 = {}
u48.__index = u48

local function slipAngleScale(a1, a2, a3) -- Line: 72
    return (math.sin((math.atan((math.atan2(math.abs(a1), (math.max(math.abs(a2), a3)))) * 18.884569290928876)) * 1.3))
end

local function loadAdjustedGrip(a1, a2, a3) -- Line: 111
    if a1 <= 0 then
        return 0
    end

    local v1 = (a1 / (a3 or 5000)) ^ -0.15000000000000002

    return a1 * a2 * v1
end

local function patchMass(a1, a2, a3, a4) -- Line: 117
    local v1 = a3:Cross(a4)
    return 1
        / (1 / a1 + v1.X * v1.X / a2.X + v1.Y * v1.Y / a2.Y
            + v1.Z * v1.Z / a2.Z)
end

local function pacejkaScale(a1) -- Line: 125
    return math.sin((math.atan(8 * (a1 / 0.9))) * 1.6) / 0.7360973961456656
end

local function getBoneRestWorldCF(a1) -- Line: 130
    local CFrame_2 = a1.CFrame
    local Parent = a1.Parent

    while Parent do
        if not Parent:IsA("Bone") then
            break
        end

        CFrame_2 = Parent.CFrame * CFrame_2
        Parent = Parent.Parent
    end

    if Parent and Parent:IsA("BasePart") then
        return Parent.CFrame * CFrame_2
    end

    return CFrame_2
end

local function screechTemplate(a1) -- Line: 153
    local TyreScreech = a1 and a1:FindFirstChild("TyreScreech", true)
    return TyreScreech and TyreScreech:IsA("Sound") and TyreScreech or nil
end

local function touchdownScreech(a1, a2, a3) -- Line: 158
    if not a1 then
        return
    end

    local v1 = math.clamp((a3 - 12) / 28, 0, 1)
    local u11 = a1:Clone()
    u11.Looped = false
    u11.Volume = a1.Volume * (v1 ^ 2 * 0.75 + 0.25)
    u11.PlaybackSpeed = a1.PlaybackSpeed * (0.98 + math.random() * 0.04)
    u11.Parent = a2

    u11.Ended:Once(function() -- Line: 169; upvalues: u11 (val)
        u11:Destroy()
    end)

    ;(game:GetService("Debris")):AddItem(u11, (math.max(10, a1.TimeLength / (math.max(u11.PlaybackSpeed, 0.05)) + 1)))
    u11:Play()
end

function u48:_touchdownCheck(a2, a3, a4) -- Line: 175; upvalues: touchdownScreech (val)
    local v1
    local v2 = os.clock()
    local v3 = a2.fxGrounded ~= false
    a2.fxGrounded = a3 ~= nil

    if not v1 then
        if v3 then
            a2.fxAirSince = v2
        end

        return
    end

    if not v3 and a2.fxAirSince and not (v2 - a2.fxAirSince < 0.35) then
        if v2 - (a2.fxLast or -1000000000) < 1 then
            return
        end

        local STUDS_PER_METER = self.config and self.config.STUDS_PER_METER or 3.57
        local Normal = a3.Normal
        local VelocityAtPosition = a4:GetVelocityAtPosition(a3.Position)
        local v4 = (VelocityAtPosition - Normal * VelocityAtPosition:Dot(Normal)).Magnitude
            / STUDS_PER_METER

        if v4 < 12 then
            return
        end

        a2.fxLast = v2
        touchdownScreech(self._screech, a2.visual or a2.part, v4)
    end
end

function u48:_saveState() -- Line: 198
    local model = self.model

    if model and model.Parent then
        if (model:GetAttribute("parking_brake")) ~= self._parkingBrake then
            model:SetAttribute("parking_brake", self._parkingBrake)
        end

        if (model:GetAttribute("gear_wear")) ~= self._gearWear then
            model:SetAttribute("gear_wear", self._gearWear)
        end

        if (model:GetAttribute("gear_failed")) ~= self._gearFailed then
            model:SetAttribute("gear_failed", self._gearFailed)
        end

        local v1 = {}
        local _ipairs = ipairs
        local wheels = self.wheels or {}

        for i, v in _ipairs(wheels) do
            if v.collapsed then
                table.insert(v1, v.part.Name)
            end
        end

        local v2 = table.concat(v1, ",")

        if (model:GetAttribute("gear_legs_failed") or "") ~= v2 then
            model:SetAttribute("gear_legs_failed", v2)
        end
    end
end

function u48.new(a1, a2, a3, a4, a5)
    -- Line: 222
    -- upvalues: u48 (val), GroundSurface (val), RigConversion (val), getBoneRestWorldCF (val), RunService (val)
    -- upvalues: GearAnimation (val), SuspensionRig (val)
    local CFrame_5, Magnitude, Magnitude_2, Position, Position_3, Position_4, Suspension, VisualLocal, X_2, Y_2,
        _visualOriginals, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
    local u1341 = setmetatable(
        {},
        u48
    )
    u1341.model = a1
    u1341.config = a2
    u1341.heliModules = a3
    u1341.visualOnly = a4 == true
    u1341.body = a1
    u1341.wheels = {}
    u1341.connections = {}
    u1341._steerAngleDeg = 0
    u1341._steerEffectiveDeg = 0
    u1341._steerMaxAngleDeg = 35
    u1341._grounded = false
    u1341._gearWear = a1:GetAttribute("gear_wear") or 0
    u1341._gearFailed = a1:GetAttribute("gear_failed") == true
    u1341._brakeEngagement = 0
    u1341._parkKeyWasDown = false
    u1341._parkKeyPressTime = 0
    u1341._parkKeyFired = false
    u1341._parkingBrake = a1:GetAttribute("parking_brake") == true
    u1341.gears = {}
    u1341._deploy = 1
    u1341._deployTarget = 1
    u1341._wetness = GroundSurface and GroundSurface.newWetness() or nil
    u1341._impactListeners = {}
    u1341._impactQueue = {}
    u1341._surfaceInfo = {}
    local v20 = RigConversion.Factors(RigConversion.Scales.CleanRigging, a2 and a2.STUDS_PER_METER or RigConversion.WorldStudsPerMeter())
    u1341._suspLen = 5 * v20.MeshLength
    local Wheels = a1:WaitForChild("Wheels", 5)

    if not Wheels then
        warn("LandingGear: Wheels folder not found in", a1:GetFullName())
        return u1341
    end

    local CFrame_2 = a1.CFrame
    local UpVector = CFrame_2.UpVector
    local v21 = {a1.Parent or a1}
    local v22 = {MainLeft = true, MainRight = true, Nose = true}
    local v23 = {
        MainLeft = {arm = "LeftMain", wheel = "LeftWheel"},
        MainRight = {arm = "RightMain", wheel = "RightWheel"},
        Nose = {arm = "Nose", wheel = "NoseWheel"},
    }
    local v24 = {}

    for i, v in ipairs(Wheels:GetDescendants()) do
        if v:IsA("BasePart") and v22[v.Name] then
            v1 = v24[v.Name]

            if not v1 or not v1:FindFirstChild("RestPos") and v:FindFirstChild("RestPos") then
                v24[v.Name] = v
            end
        end
    end

    for i2, i3 in ipairs(Wheels:GetDescendants()) do
        if v24[i3.Name] == i3 then
            i3.CanCollide = false

            if i3:GetAttribute("Stiffness") == nil then
                i3:SetAttribute("Stiffness", 600)
            end

            if i3:GetAttribute("Damping") == nil then
                i3:SetAttribute("Damping", 50)
            end

            if i3:GetAttribute("BrakeForce") == nil then
                i3:SetAttribute("BrakeForce", 1.5)
            end

            if i3:GetAttribute("TireGrip") == nil then
                i3:SetAttribute("TireGrip", 0.55)
            end

            if i3:GetAttribute("RollFriction") == nil then
                i3:SetAttribute("RollFriction", 0.005)
            end

            if i3:GetAttribute("SteerAuthority") == nil then
                i3:SetAttribute("SteerAuthority", 0.7)
            end

            v22 = i3:WaitForChild("RestPos", 5)
            CFrame_5 = v22
                and (v22:IsA("BasePart") and v22.CFrame
                    or v22:IsA("Attachment") and v22.WorldCFrame)

            if CFrame_5 then
                Position = CFrame_5.Position
                v3 = (CFrame_2:ToObjectSpace(CFrame_5)).Position
                    - Vector3.new(0, (math.max(i3.Size.X, i3.Size.Y, i3.Size.Z)) * 0.5, 0)
                v2 = string.find(string.lower(i3.Name), "nose") ~= nil

                if i3:GetAttribute("OleoCurve") == nil then
                    i3:SetAttribute("OleoCurve", if not v2 then 1.5 else 1)
                end

                if v2 and i3:GetAttribute("SteerAngle") == nil then
                    i3:SetAttribute("SteerAngle", 35)
                end

                v1 = i3:FindFirstChild("Visual")
                v4 = nil

                if v1 and v1:IsA("BasePart") then
                    VisualLocal = i3:FindFirstChild("VisualLocal")

                    if VisualLocal then
                        VisualLocal:Destroy()
                    end

                    v5 = v1
                    v1 = v5:Clone()

                    for i4, j in ipairs(v1:GetDescendants()) do
                        if j:IsA("JointInstance") or j:IsA("WeldConstraint") or j:IsA("Constraint") then
                            j:Destroy()
                        end
                    end

                    v1.Name = "VisualLocal"
                    v1.Anchored = true
                    v1.CanCollide = false
                    v1.CanQuery = false
                    v1.CanTouch = false
                    v1.Massless = true
                    v1.Parent = i3
                    v5.LocalTransparencyModifier = 1
                    _visualOriginals = u1341._visualOriginals or {}
                    u1341._visualOriginals = _visualOriginals

                    table.insert(u1341._visualOriginals, v5)
                    table.insert(v21, v5)

                    X_2 = v1.Size.X
                    Y_2 = v1.Size.Y

                    table.insert(v21, v1)

                    v4 = CFrame.new(v3 + Vector3.new(0, math.max(X_2, Y_2, v1.Size.Z) * 0.5, 0))
                end

                v5 = v23[i3.Name]
                v6 = nil
                v7 = nil
                Position_4 = nil
                Magnitude_2 = nil
                v8 = nil
                v9 = nil
                v10 = nil
                v11 = nil
                v12 = nil
                v13 = nil

                if v5 and v1 then
                    Suspension = Wheels:FindFirstChild("Suspension")
                        or Wheels:FindFirstChild("SuspensionControl")

                    if Suspension then
                        v14 = Suspension:FindFirstChild(v5.arm, true)

                        if v14 and v14:IsA("Bone") then
                            v6 = v14
                            v15 = getBoneRestWorldCF(v14)
                            Position_3 = v15.Position
                            Position_4 = CFrame_2:ToObjectSpace((CFrame.new(Position_3))).Position
                            v12 = CFrame_2:ToObjectSpace(v15)
                            v17 = CFrame.lookAt(Position_3, Position, UpVector)
                            Magnitude_2 = (Position - Position_3).Magnitude
                            v8 = v17:ToObjectSpace(v15)
                            v17 = v14:FindFirstChild(v5.wheel, true)

                            if v17 and v17:IsA("Bone") then
                                v7 = v17
                                v16 = getBoneRestWorldCF(v17)
                                v9 = v15:ToObjectSpace(v16)
                                v13 = CFrame_2:ToObjectSpace(v16)
                                v10 = v16:ToObjectSpace((CFrame.new(Position)) * (CFrame_2 - CFrame_2.Position))
                                v18 = CFrame_2:ToObjectSpace(v16)
                                v11 = v18 - v18.Position
                            end
                        end
                    end
                end

                table.insert(v21, i3)

                table.insert(
                    u1341.wheels,
                    {
                        compMult = 2.5,
                        extMult = 0.4,
                        part = i3,
                        localOffset = v3,
                        isNoseWheel = v2,
                        visual = v1,
                        visualRadius = 0,
                        armBone = v6,
                        armLocalPos = Position_4,
                        wheelBone = v7,
                        oleoRestLength = Magnitude_2,
                        oleoRestDelta = v8,
                        wheelRestCFrame = v9,
                        wheelToVisualOffset = v10,
                        wheelRestRotInBody = v11,
                        restVisualLocalCF = v4,
                        restArmBoneLocalCF = v12,
                        restWheelBoneLocalCF = v13,
                        stiffness = (i3:GetAttribute("Stiffness") or 0) * v20.SpringRate,
                        damping = (i3:GetAttribute("Damping") or 0) * v20.SpringDamping,
                        oleoCurve = i3:GetAttribute("OleoCurve"),
                        brakeForce = i3:GetAttribute("BrakeForce"),
                        tireGrip = i3:GetAttribute("TireGrip"),
                        rollFriction = i3:GetAttribute("RollFriction"),
                        brakeFrictionMult = 1 + i3:GetAttribute("BrakeForce") * 0.5333333333333333,
                        steerAuthority = i3:GetAttribute("SteerAuthority"),
                        steerAngle = i3:GetAttribute("SteerAngle"),
                    }
                )
            else
                warn("LandingGear: wheel", i3:GetFullName(), "is missing a RestPos BasePart or Attachment")
            end
        end
    end

    for i5, k in ipairs(u1341.wheels) do
        if k.isNoseWheel and k.steerAngle then
            u1341._steerMaxAngleDeg = k.steerAngle
            break
        end
    end

    local Attribute = a1:GetAttribute("gear_legs_failed")

    if type(Attribute) == "string" and Attribute ~= "" then
        for i6, n in ipairs(u1341.wheels) do
            if string.find("," .. Attribute .. ",", "," .. n.part.Name .. ",", 1, true) then
                n.collapsed = true
                n.legWear = 1
            end
        end
    end

    local Z = nil
    local v25 = 0
    local v26 = 0

    for i7, m in ipairs(u1341.wheels) do
        if not m.isNoseWheel then
            v25 = v25 + m.localOffset.Z
            v26 = v26 + 1
        else
            Z = m.localOffset.Z
        end
    end

    local v27 = Z and v26 > 0 and math.max(math.abs(Z - v25 / v26), 1) or 10
    u1341._wheelbase = v27

    local function insideLeg(a1) -- Line: 471; upvalues: Wheels (val)
        local Parent = a1.Parent

        while Parent do
            if Parent == Wheels then
                break
            end

            if Parent:IsA("BasePart") and Parent.Name == "Gear" then
                return true
            end

            Parent = Parent.Parent
        end

        return false
    end

    for i8, i52 in ipairs(Wheels:GetDescendants()) do
        v19 = i52:IsA("BasePart")

        if v19 then
            v19 = false

            if i52.Name == "Gear" then
                v19 = not insideLeg(i52) and i52:FindFirstChild("Rotate")
            end
        end

        if v19 and v19:IsA("Attachment") then
            v20 = {part = i52}
            v20.restLocal = CFrame_2:ToObjectSpace(i52.CFrame)
            v20.pivot = CFrame_2:PointToObjectSpace(v19.WorldPosition)
            v20.axis = CFrame_2:VectorToObjectSpace(v19.WorldCFrame.RightVector).Unit
            v20.angle = math.rad((tonumber((i52:GetAttribute("Angle")))) or 90)
            v20.children = {}

            for i9, i62 in ipairs(i52:GetDescendants()) do
                if i62:IsA("BasePart") then
                    table.insert(
                        v20.children,
                        {part = i62, restLocal = CFrame_2:ToObjectSpace(i62.CFrame)}
                    )

                    table.insert(v21, i62)
                end
            end

            table.insert(u1341.gears, v20)
            table.insert(v21, i52)

            v1 = nil
            v2 = nil

            for i10, i72 in ipairs(u1341.wheels) do
                Magnitude = (i72.part.Position - i52.Position).Magnitude

                if not v2 or Magnitude < v2 then
                    v1 = i72
                    v2 = Magnitude
                end
            end

            if v1 and not v1.gear then
                v1.gear = v20
            end
        end
    end

    u1341.rayParams = RaycastParams.new()
    u1341.rayParams.ExcludeInstances = v21
    u1341.rayParams.IgnoreWater = true
    u1341.rayParams.RespectCanCollide = true
    u1341._spawnClock = os.clock()
    local Wheels_2 = a1:FindFirstChild("Wheels")
    v23 = Wheels_2 and Wheels_2:FindFirstChild("TyreScreech", true)
    u1341._screech = v23 and v23:IsA("Sound") and v23 or nil

    if u1341._screech then
        task.spawn(function() -- Line: 517; upvalues: u1341 (val)
            (game:GetService("ContentProvider")):PreloadAsync({u1341._screech})
        end)
    end

    if not a5 and not u1341.visualOnly then
        local __G = _G

        function __G.helibrake(a1_2, a2) -- Line: 523; upvalues: a1 (val)
            if a1_2 ~= nil then
                local _shared = shared
                local v1 = workspace:FindFirstChild("VehiclesGarage")
                    and a1:IsDescendantOf(workspace.VehiclesGarage)
                    or not not a1_2
                _shared.brakeActive = v1
            end

            shared.brakeStrength = a2 or 1
        end

        u1341.connections.step = RunService.PreSimulation:Connect(function(a1) -- Line: 530; upvalues: u1341 (val)
            if u1341:_isFar() then
                return
            end

            u1341:_step(a1)
        end)
    end

    if GearAnimation then
        local success, err = pcall(
            GearAnimation.new,
            {body = u1341.body, wheels = u1341.wheels},
            {
                skip = function(a1) -- Line: 537
                    local Attribute = a1:GetAttribute("SuspRole")
                    local v1 = false

                    if Attribute ~= nil then
                        v1 = Attribute ~= "Mount"
                    end

                    return v1
                end,
            }
        )

        if not success then
            warn("LandingGear: gear animation not built:", err)
        elseif err then
            local gear
            u1341._gearAnim = err

            table.insert(u1341.gears, err.master)

            for i11, i82 in ipairs(u1341.wheels) do
                gear = err.entries[i82] or i82.gear
                i82.gear = gear
            end
        end
    end

    if SuspensionRig then
        local _gearAnim = u1341._gearAnim
        local new_2 = SuspensionRig.new
        v26 = {body = u1341.body, wheels = u1341.wheels, suspLen = u1341._suspLen}
        v27 = {}
        local v28 = _gearAnim
            and function(a1) -- Line: 556; upvalues: _gearAnim (val)
                return _gearAnim:CopyOf(a1)
            end
        v27.remap = v28
        v27.clip = _gearAnim
        local success_2, err_2 = pcall(new_2, v26, v27)

        if not success_2 then
            warn("LandingGear: suspension rig not built:", err_2)
        else
            u1341._suspension = err_2
        end
    end

    u1341.connections.render = RunService.RenderStepped:Connect(function() -- Line: 568; upvalues: u1341 (val)
        if u1341:_isFar() then
            u1341:_holdRest()
            return
        end

        u1341:_updateVisuals()
    end)

    return u1341
end

function u48:_advanceDeploy() -- Line: 579
    local v1 = os.clock()
    local v2 = self._deployClock or v1
    self._deployClock = v1
    local v3 = self._deploy or 1
    local v4 = self._deployTarget or 1

    if v3 ~= v4 then
        local v5 = math.min(v1 - v2, 0.1) / 4
        local v6 = v3 < v4 and math.min(v3 + v5, v4)
            or math.max(v3 - v5, v4)
        self._deploy = v6
    end

    return v3
end

function u48._gearXform(a1, a2, a3) -- Line: 592
    if a2 and a2.animated then
        return a2.anim:Xform(a2.bone, 1 - a3)
    end

    if a2 and not (a3 >= 1) then
        return (CFrame.new(a2.pivot))
            * CFrame.fromAxisAngle(a2.axis, a2.angle * (1 - a3))
            * CFrame.new(-a2.pivot)
    end

    return CFrame.identity
end

function u48:_detachGears() -- Line: 598
    if not self._gearsDetached and #self.gears ~= 0 then
        local part, part_2, v1, v2
        self._gearsDetached = true
        local Parent = self.body:FindFirstAncestorWhichIsA("Model") or self.body.Parent
        local v3 = {}

        for i, v in ipairs(self.gears) do
            if not v.animated then
                v3[v.part] = true

                for i2, i3 in ipairs(v.children) do
                    v3[i3.part] = true
                end
            end
        end

        local _ipairs = ipairs

        for i4, j in _ipairs(
            Parent and Parent:GetDescendants() or {}
        ) do
            if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
                if v3[j.Part0] or v3[j.Part1] then
                    j:Destroy()
                end
            end
        end

        local function lift(a1, a2) -- Line: 615
            a1.was = {
                Anchored = a2.Anchored,
                CanCollide = a2.CanCollide,
                CanTouch = a2.CanTouch,
                CanQuery = a2.CanQuery,
            }
            a2.Anchored = true
            a2.CanCollide = false
            a2.CanTouch = false
            a2.CanQuery = false
        end

        for i5, k in ipairs(self.gears) do
            if not k.animated then
                part = k.part
                v2 = {
                    Anchored = part.Anchored,
                    CanCollide = part.CanCollide,
                    CanTouch = part.CanTouch,
                    CanQuery = part.CanQuery,
                }
                k.was = v2
                part.Anchored = true
                part.CanCollide = false
                part.CanTouch = false
                part.CanQuery = false

                for i6, n in ipairs(k.children) do
                    part_2 = n.part
                    v1 = {
                        Anchored = part_2.Anchored,
                        CanCollide = part_2.CanCollide,
                        CanTouch = part_2.CanTouch,
                        CanQuery = part_2.CanQuery,
                    }
                    n.was = v1
                    part_2.Anchored = true
                    part_2.CanCollide = false
                    part_2.CanTouch = false
                    part_2.CanQuery = false
                end
            end
        end
    end
end

function u48:_poseGears(a2, a3) -- Line: 628
    local v1

    if #self.gears == 0 then
        return
    end

    self:_detachGears()

    local v2, v3, v4 = a2, a3, self

    for i, v in ipairs(self.gears) do
        if not v.animated then
            v1 = v2 * v4:_gearXform(v, v3)

            if v.part.Parent then
                v.part.CFrame = v1 * v.restLocal
            end

            for i2, i3 in ipairs(v.children) do
                if i3.part.Parent then
                    i3.part.CFrame = v1 * i3.restLocal
                end
            end
        else
            v.anim:Pose(v2, 1 - v3)
        end
    end
end

function u48:_stepSuspension() -- Line: 646
    local _suspension = self._suspension

    if not _suspension then
        return
    end

    local success, err = pcall(_suspension.Step, _suspension)

    if not success then
        warn("LandingGear: suspension rig disabled:", err)
        _suspension:Destroy()

        self._suspension = nil
    end
end

function u48.SetDeployed(a1, a2) -- Line: 657
    if #a1.gears == 0 then
        return true
    end

    if not a2 and a1._grounded then
        return 1 <= (a1._deployTarget or 1)
    end

    a1:_advanceDeploy()

    a1._deployTarget = if not a2 then 0 else 1

    if a2 then
        return true
    end

    return false
end

function u48.GetDeployFraction(a1) -- Line: 667
    return a1._deploy or 1
end

function u48:_isFar() -- Line: 671
    local body = self.body

    if body and body.Parent then
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return false
        end

        local v1 = body.Position - CurrentCamera.CFrame.Position

        return 62500 < (v1:Dot(v1))
    end

    return false
end

function u48:_holdRest() -- Line: 680
    local body = self.body

    if body and body.Parent then
        local CFrame_2 = body.CFrame
        local v1 = self:_advanceDeploy()
        local v2 = self

        for i, v in ipairs(self.wheels) do
            if v.armBone and v.restArmBoneLocalCF then
                v.armBone.WorldCFrame = CFrame_2 * v.restArmBoneLocalCF
            end

            if v.wheelBone and v.restWheelBoneLocalCF then
                v.wheelBone.WorldCFrame = CFrame_2 * v.restWheelBoneLocalCF
            end

            if v.visual and v.restVisualLocalCF then
                v.visual.CFrame = CFrame_2 * v2:_gearXform(v.gear, v1) * v.restVisualLocalCF
            end

            v.compression = 0
            v.steerDeg = 0
        end

        v2:_poseGears(CFrame_2, v1)
        v2:_stepSuspension()
    end
end

function u48.SetSteerTarget(a1, a2, a3) -- Line: 702
    a1._steerTarget = a2
    a1._steerLatG = a3
end

function u48.GetSteerGeometry(a1) -- Line: 707
    return a1._wheelbase or 10, a1._steerMaxAngleDeg or 35, a1._steerTarget and a1._steerLatG or 0.25
end

function u48:_updateSteering(a2, a3, a4) -- Line: 712; upvalues: UserInputService (val)
    local v1
    local v2 = 0

    if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
        v2 = 1
    elseif UserInputService:IsKeyDown(Enum.KeyCode.E) then
        v2 = -1
    end

    local v3 = self._steerMaxAngleDeg or 35

    if (math.abs(v2)) > 0.01 then
        self._steerAngleDeg = math.clamp(self._steerAngleDeg + v2 * 20 * a2, -v3, v3)
        return
    end

    if self._steerTarget then
        v1 = math.clamp(self._steerTarget, -v3, v3)
        local v4 = 150 * a2
        self._steerAngleDeg = self._steerAngleDeg
            + math.clamp(v1 - self._steerAngleDeg, -v4, v4)

        return
    end

    v1 = (math.abs((a3:Dot(a4.LookVector))) * 0.5 + 1) * 15 * a2

    if math.abs(self._steerAngleDeg) <= v1 then
        self._steerAngleDeg = 0
        return
    end

    self._steerAngleDeg = self._steerAngleDeg - math.sign(self._steerAngleDeg) * v1
end

function u48.SetTorqueDivisors(a1, a2, a3, a4) -- Line: 743
    local function k(a1) -- Line: 744
        return (math.max(tonumber(a1) or 1, 0.01))
    end

    local v1 = Vector3.new(math.max(tonumber(a2) or 1, 0.01), math.max(tonumber(a3) or 1, 0.01), (math.max(tonumber(a4) or 1, 0.01)))
    a1._torqueDiv = if v1.X ~= 1 then
        v1 or nil
    else
        if v1.Y ~= 1 then v1 or nil else not (v1.Z == 1) and v1 or nil
end

function u48:_impulseAt(a2, a3, a4, a5, a6) -- Line: 749
    local _torqueDiv = self._torqueDiv

    if not _torqueDiv then
        a2:ApplyImpulseAtPosition(a5, a6)
        return
    end

    a2:ApplyImpulse(a5)

    local v1 = a3:VectorToObjectSpace(((a6 - a4):Cross(a5)))
    a2:ApplyAngularImpulse((a3:VectorToWorldSpace((Vector3.new(v1.X / _torqueDiv.X, v1.Y / _torqueDiv.Y, v1.Z / _torqueDiv.Z)))))
end

function u48:_massProperties(a2, a3) -- Line: 761
    local AssemblyMass = a2.AssemblyMass

    if AssemblyMass == AssemblyMass and AssemblyMass ~= (1 / 0) and not (AssemblyMass <= 0) then
        local _massCache = self._massCache

        if _massCache and (math.abs(AssemblyMass - _massCache.m)) <= _massCache.m * 0.02 then
            return _massCache.m, _massCache.I
        end

        local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
        local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent
        local v1 = 0
        local v2 = 0
        local v3 = 0

        if Parent then
            local Mass, Size, v4

            for i, v in ipairs(Parent:GetDescendants()) do
                if v:IsA("BasePart") and not v.Massless then
                    Mass = v:GetMass()

                    if Mass > 0 then
                        v4 = a3:VectorToObjectSpace(v.Position - AssemblyCenterOfMass)
                        Size = v.Size
                        v1 = v1
                            + Mass
                                * (v4.Y * v4.Y + v4.Z * v4.Z
                                    + (Size.Y * Size.Y + Size.Z * Size.Z) / 12)
                        v2 = v2
                            + Mass
                                * (v4.X * v4.X + v4.Z * v4.Z
                                    + (Size.X * Size.X + Size.Z * Size.Z) / 12)
                        v3 = v3
                            + Mass
                                * (v4.X * v4.X + v4.Y * v4.Y
                                    + (Size.X * Size.X + Size.Y * Size.Y) / 12)
                    end
                end
            end
        end

        local v5 = Vector3.new(math.max(v1, 0.001), math.max(v2, 0.001), (math.max(v3, 0.001)))
        self._massCache = {m = AssemblyMass, I = v5}

        return AssemblyMass, v5
    end

    self._spawnClock = os.clock()
    local v6 = 0
    local Parent_2 = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent

    if Parent_2 then
        for i2, i3 in ipairs(Parent_2:GetDescendants()) do
            if i3:IsA("BasePart") and not i3.Massless then
                v6 = v6 + i3:GetMass()
            end
        end
    end

    local v7 = math.max(v6, 0.001)
    local _massCache_2 = self._massCache
    local I = _massCache_2 and _massCache_2.I or Vector3.new(v7, v7, v7)

    return v7, I
end

function u48:_staticShares(a2, a3) -- Line: 804
    local v1, v2, v3, v4, v5, v6
    local wheels = self.wheels
    local v7 = #wheels

    if v7 == 0 then
        return
    end

    local Z = a2:PointToObjectSpace(a3).Z
    local v8 = 0
    local v9 = 0
    local v10 = 0
    local v11 = 0

    for i, v in ipairs(wheels) do
        if not v.isNoseWheel then
            v10 = v10 + v.localOffset.Z
            v11 = v11 + 1
        else
            v8 = v8 + v.localOffset.Z
            v9 = v9 + 1
        end
    end

    local v12 = 0

    if not (v9 > 0) then
        if v11 == 0 then
            v12 = 1
        end
    elseif v11 > 0 then
        v8 = v8 / v9
        v10 = v10 / v11
        v1 = v10 - v8
        v12 = 0.1 < (math.abs(v1)) and math.clamp((v10 - Z) / v1, 0.05, 0.6)
            or v9 / v7
    elseif v11 == 0 then
        v12 = 1
    end

    local v13 = a2:PointToObjectSpace(a3)
    v1 = 0
    local v14 = 0

    for i2, i3 in ipairs(wheels) do
        v1 = v1 + i3.localOffset.Y
        v14 = v14 + 1
    end

    v7 = math.max(v13.Y - v1 / math.max(v14, 1), 0)
    v14 = math.max(math.abs(v10 - v8), 0.1)
    local weight = self._gctx and self._gctx.weight or 0
    local config = self.config or {}
    v8 = config.GEAR_ULTIMATE_FACTOR or 1.5

    for i4, j in ipairs(wheels) do
        if not j.isNoseWheel then
            v2 = (1 - v12) / math.max(v11, 1)
            v3 = math.max(v2, (if not (v9 > 0) then 1 else 0.92) / (math.max(v11, 1)))
            j.staticShare = v2
            j.designShare = v3
            v5 = 2 / math.max(v11, 1)
            v6 = v3 * 2
            j.vLimitN = math.max(v5, v6) * weight
            j.dLimitN = v3 * 1.064 * weight
        else
            v13 = v12 / math.max(v9, 1)
            v2 = math.max(v13, 0.15 / (math.max(v9, 1)))
            j.staticShare = v13
            j.designShare = v2
            v4 = v2 * 2.25
            v5 = v13 + v7 * 0.8 / v14 / (math.max(v9, 1))
            j.vLimitN = math.max(v4, v5) * weight
            j.dLimitN = v2 * 1.8 * weight
        end

        j.ultFactor = v8
    end

    if config.GEAR_AUTO_TUNE == true and weight > 0 then
        self:_autoTune(weight)
    end
end

function u48:_autoTune(a2) -- Line: 860
    local v1, v2, v3, v4, v5, v6
    local config = self.config
    local Gravity = workspace.Gravity
    local _suspLen = self._suspLen
    local v7 = 6.283185307179586 * math.max(config.GEAR_HEAVE_HZ or 2, 0.3)
    local v8 = config.GEAR_DAMPING_RATIO or 0.4
    local v9 = config.GEAR_REBOUND_RATIO or 1

    for i, v in ipairs(self.wheels) do
        v6 = math.max(v.oleoCurve or 1, 0.5)
        v1 = math.max((v.staticShare or 0) * a2, 0.001)
        v2 = math.clamp(v6 * Gravity / (v7 * v7) / _suspLen, 0.01, 0.5)
        v3 = v1 / (_suspLen * v2 ^ v6)
        v4 = v6 * v1 / (v2 * _suspLen)
        v.stiffness = v3
        v5 = v4 * v1 / Gravity
        v.damping = math.sqrt(v5) * 2
        v.compMult = v8
        v.extMult = v9
        v.gripRefN = v1
        v.tuneR0 = v2
    end
end

function u48:_surfaceContact(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 882; upvalues: GroundSurface (val)
    local _suspLen, compMult, damping, tyreX

    if not GroundSurface then
        return 0, 0
    end

    local spm = a7.spm
    local v1 = GroundSurface.classify(a3.Instance, a3.Material)
    a2.surf = v1

    if not a2.radiusM then
        a2.radiusM = math.clamp((not (not a2.visualRadius or not (0 < a2.visualRadius)) and a2.visualRadius or math.max(a2.part.Size.X, a2.part.Size.Y, a2.part.Size.Z) * 0.5) / spm, 0.1, 1.5)
    end

    local radiusM = a2.radiusM
    local v2, v3, v4 = GroundSurface.props(v1, a7.wet)
    a2.surfMuPeakScale = v2 / GroundSurface.PAVED_MU_PEAK
    a2.surfMuSlideScale = v3 / GroundSurface.PAVED_MU_SLIDE
    a2.surfAntiskid = v1.antiskid

    if not a8 and 0.08 <= a7.now - (a2.lastDown or (-1 / 0)) then
        a2.profInit = false
    end

    local Position = a3.Position
    local v5 = GroundSurface.height(v1, Position.X / spm, Position.Z / spm, a7.rough)
    local v6 = a5 - a6 * a5:Dot(a6)
    local v7 = v6.Magnitude / spm * a4
    local v8 = math.max(0.2, 0.9 * radiusM)

    if a2.profInit then
        a2.profH = a2.profH + (v5 - a2.profH) * (1 - math.exp(-v7 / v8))
    else
        a2.profInit = true
        a2.profH = v5
        a2.sinkM = 0
        a2.profPrevOff = nil
        a2.tyreX = nil
    end

    v8 = math.max((a2.designShare or a2.staticShare or 0) * a7.weight, 0.001)
    a2.sinkM = a2.sinkM
        + ((GroundSurface.sinkDepth(v1, (a2.loadF or 0) / v8, a7.wet, radiusM))
            - a2.sinkM)
            * (1 - math.exp(-a4 / 0.12))
    v7 = v6.Magnitude / spm
    v5 = (self.config and self.config.GEAR_TYRE_PRESSURE_KPA or 0) * 1000
    v6 = GroundSurface.sinkCrr(a2.sinkM, radiusM, v1.sinkN)
    local v9 = v1
    local v10 = v7
    local v11 = GroundSurface.displacementCrr(v9, v10, a2.sinkM, radiusM, v5 > 0 and v5 or nil)
    a2.surfCrrExtra = math.max(v4 - GroundSurface.PAVED_CRR, 0) + v6 + v11
    v11 = a2.profH - a2.sinkM
    v7 = v11 * spm

    if v7 ~= 0 then
        _suspLen = self._suspLen
        v6 = math.clamp(a9 or 0, 0.01 * _suspLen, _suspLen)
        v4 = a2.stiffness * a2.oleoCurve * (v6 / _suspLen) ^ (a2.oleoCurve - 1)
        v5 = v8 / math.max(0.2 * radiusM * spm, 0.001)
        tyreX = a2.tyreX or v7 * v5 / (v5 + v4)
        v9 = tyreX < v7 * v5 / (v5 + v4)
        damping = a2.damping
        compMult = v9 and a2.compMult or a2.extMult
        v10 = damping * compMult
        v6 = tyreX + a4 * (v5 * (v7 - tyreX) - v4 * tyreX) / (v10 + a4 * (v5 + v4))

        if v6 ~= v6 or math.abs(v6) == (1 / 0) then
            v6 = 0
        end

        a2.tyreX = v6
        v7 = v6
    elseif not a2.tyreX or a2.tyreX == 0 then
        a2.tyreX = 0
    else
        _suspLen = self._suspLen
        v6 = math.clamp(a9 or 0, 0.01 * _suspLen, _suspLen)
        v4 = a2.stiffness * a2.oleoCurve * (v6 / _suspLen) ^ (a2.oleoCurve - 1)
        v5 = v8 / math.max(0.2 * radiusM * spm, 0.001)
        tyreX = a2.tyreX or v7 * v5 / (v5 + v4)
        v9 = tyreX < v7 * v5 / (v5 + v4)
        damping = a2.damping
        compMult = v9 and a2.compMult or a2.extMult
        v10 = damping * compMult
        v6 = tyreX + a4 * (v5 * (v7 - tyreX) - v4 * tyreX) / (v10 + a4 * (v5 + v4))

        if v6 ~= v6 or math.abs(v6) == (1 / 0) then
            v6 = 0
        end

        a2.tyreX = v6
        v7 = v6
    end

    v8 = a2.profPrevOff and (v7 - a2.profPrevOff) / a4 or 0
    a2.profPrevOff = v7
    v8 = math.clamp(v8, -18 * spm, 18 * spm)
    v9 = v11 * spm
    local now = a7.now
    a2.profOffStuds = v9
    a2.profStepClock = now
    v11 = self._surfaceInfo[a2.part.Name]

    if not v11 then
        self._surfaceInfo[a2.part.Name] = {}
    end

    local name = v1.name
    local Material = a3.Material
    v11.class = name
    v11.material = Material
    local wet = a7.wet
    local profH_2 = a2.profH
    local sinkM_3 = a2.sinkM
    v11.wetness = wet
    v11.roughM = profH_2
    v11.sinkM = sinkM_3
    v11.crr = GroundSurface.PAVED_CRR + a2.surfCrrExtra
    v11.muPeak = v2
    v11.muSlide = v3
    local now_2 = a7.now
    v11.grounded = true
    v11.time = now_2
    v11.rmsM = v1.rms

    return v7, v8
end

function u48:_visualProfile(a2, a3) -- Line: 966; upvalues: GroundSurface (val)
    if GroundSurface and a3 then
        if a2.profStepClock and os.clock() - a2.profStepClock < 0.25 then
            return a2.profOffStuds or 0
        end

        local STUDS_PER_METER = self.config and self.config.STUDS_PER_METER or 3.57
        local v1 = GroundSurface.classify(a3.Instance, a3.Material)

        if not v1.rough then
            return 0
        end

        local v2 = tonumber((workspace:GetAttribute("ground_roughness_scale")))

        return GroundSurface.height(v1, a3.Position.X / STUDS_PER_METER, a3.Position.Z / STUDS_PER_METER, v2 or 1)
            * STUDS_PER_METER
    end

    return 0
end

function u48:_emitImpact(a2, a3, a4, a5, a6, a7, a8) -- Line: 978
    local err, leg, success
    local v1 = math.max((a2.staticShare or 0.33) * (self._gctx and self._gctx.weight or 1), 0.001)
    local v2 = a2.vLimitN and 0 < a2.vLimitN and a2.vLimitN / v1 or 3

    if a5 == nil then
        a5 = (a8 or 0) * v2
    end

    if a8 == nil then
        a8 = a5 / v2
    end

    v1 = {
        leg = a2.part.Name,
        pos = a2.part.Position,
        phase = a3,
        sinkRateMS = a4,
        loadRatio = a5,
        limitRatio = v2,
        ratedRatio = a8,
        speedMS = a6,
        airTime = a7,
    }
    v1.surface = a2.surf and a2.surf.name or "paved"
    v1.time = os.clock()
    local _impactQueue = self._impactQueue

    table.insert(_impactQueue, v1)

    if #_impactQueue > 32 then
        table.remove(_impactQueue, 1)
    end

    if #self._impactListeners == 0 then
        return
    end

    for i, v in ipairs(table.clone(self._impactListeners)) do
        leg = v1.leg
        success, err = pcall(v, leg, a4, a5, v1)

        if not success then
            warn("LandingGear OnImpact listener:", err)
        end
    end
end

function u48:_legDamage(a2, a3) -- Line: 1006
    local heliModules = self.heliModules and self.heliModules.Fuselage
    local damageown = (game:GetService("ReplicatedStorage")):FindFirstChild("damageown")

    if heliModules and damageown then
        local Attribute, Attribute_2, v1, v2
        local v3 = 400 * a3 ^ 1.3

        if v3 <= 0 then
            return
        end

        for k, v in pairs(heliModules) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 and Attribute > 0 then
                v1 = v3 * math.max(0, 1 / (1 + (v.Position - a2).Magnitude * 0.2))
                v2 = math.max(0, Attribute - v1)

                damageown:FireServer(v, v2, v1)
            end
        end
    end
end

function u48:_rated(a2) -- Line: 1022
    if os.clock() - (self._spawnClock or 0) < 4 then
        return false
    end

    local config = self.config or {}
    local GEAR_LOAD_DAMAGE = config.GEAR_LOAD_DAMAGE

    if GEAR_LOAD_DAMAGE == nil then
        GEAR_LOAD_DAMAGE = "unpaved"
    end

    local v1 = true

    if GEAR_LOAD_DAMAGE ~= "all" then
        v1 = true

        if GEAR_LOAD_DAMAGE ~= true then
            v1 = false

            if GEAR_LOAD_DAMAGE == "unpaved" then
                v1 = false

                if a2.surf ~= nil then
                    v1 = not a2.surf.paved
                end
            end
        end
    end

    return v1
end

function u48:_collapseLeg(a2, a3, a4, a5, a6, a7, a8) -- Line: 1031
    if a2.collapsed then
        return
    end

    a2.collapsed = true
    a2.legWear = 1

    warn(("GEAR LEG COLLAPSE: %s -- %s, on %s"):format(a2.part.Name, a3, a2.surf and a2.surf.name or "paved"))
    self:_emitImpact(a2, "collapse", a6, nil, a8, nil, a7 or a2.ultFactor or 1.5)
    self:_saveState()
    self:_legDamage(a4, a5)
end

function u48:_rateEpisode(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 1041
    local v1 = a2.ultFactor or 1.5
    local v2 = "ov" .. a3
    local v3 = "ovR" .. a3

    if a4 > 1 then
        a2[v2] = (math.max(a2[v2] or 0, a4))
        a2[v3] = a2[v3] or a5

        if a5 and v1 <= a4 then
            a2[v2] = nil
            a2[v3] = nil

            self:_collapseLeg(a2, ("%s load %.2fx limit (ultimate %.2f)"):format(a6, a4, v1), a7, 1, a8, a4, a9)

            return
        end

        return
    end

    if a2[v2] then
        local v4 = a2[v2]
        local v5 = a2[v3]
        a2[v2] = nil
        a2[v3] = nil
        local v6 = math.clamp((v4 - 1) / math.max(v1 - 1, 0.001), 0, 1)

        self:_emitImpact(a2, "overload", a8, nil, a9, nil, v4)

        if v5 and not a2.collapsed then
            a2.legWear = (a2.legWear or 0) + v6

            if 1 <= a2.legWear then
                self:_collapseLeg(a2, ("accumulated %s overload (last %.2fx limit)"):format(a6, v4), a7, v6, a8, v4, a9)
                return
            end

            warn(("STRUT OVERLOAD %s %s %.2fx limit on %s | leg %d%%"):format(a2.part.Name, a6, v4, a2.surf and a2.surf.name or "paved", (math.floor((1 - a2.legWear) * 100 + 0.5))))
        end
    end
end

function u48:_strutLoad(a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 1070
    local config = self.config or {}
    local spm = a10.spm
    local now = a10.now
    local v1 = math.max((a2.staticShare or 1 / math.max(#self.wheels, 1)) * a10.weight, 0.001)
    local v2 = now - (a2.lastDown or (-1 / 0))
    local v3 = not a9 and v2 >= 0.08

    if v3 then
        a2.loadF = 0
    end

    if v3 and now - (self._spawnClock or 0) < 1.5 then
        v3 = false
    end

    a2.loadF = (a2.loadF or 0) + (a3 - (a2.loadF or 0)) * (1 - math.exp(-a4 / 0.04))
    local v4 = a2.loadF / v1
    a2.loadRatio = v4
    local v5 = a2.vLimitN and 0 < a2.vLimitN and a2.loadF / a2.vLimitN or 0
    a2.ratedRatio = math.max(v5, a2.dragU or 0)
    local v6 = self._surfaceInfo[a2.part.Name]

    if v6 then
        local ratedRatio = a2.ratedRatio
        v6.loadRatio = v4
        v6.ratedRatio = ratedRatio
    end

    v6 = self:_rated(a2)
    local v7 = math.max(0, -a5) / spm
    local v8 = (a6 - a7 * a6:Dot(a7)).Magnitude / spm

    if v3 then
        local v9 = now + 0.25
        a2.tdPeak = v4
        a2.tdUntil = v9
        a2.tdSink = v7

        self:_emitImpact(a2, "touchdown", v7, a3 / v1, v8, v2)

        local v10 = config.GEAR_LIMIT_SINK_MPS or 3.05
        v9 = v10 * 1.2

        if v6 and v10 < v7 and not a2.collapsed then
            if not (v9 <= v7) then
                local v11 = (v7 - v10) / math.max(v9 - v10, 0.001)
                a2.legWear = (a2.legWear or 0) + v11

                if not (1 <= a2.legWear) then
                    warn(("HARD TOUCHDOWN %s %.2f m/s (limit %.2f) on %s | leg %d%%"):format(a2.part.Name, v7, v10, a2.surf and a2.surf.name or "paved", (math.floor((1 - a2.legWear) * 100 + 0.5))))
                else
                    self:_collapseLeg(a2, ("touchdown %.2f m/s on a worn leg"):format(v7), a8, v11, v7, nil, v8)
                end
            else
                self:_collapseLeg(a2, ("touchdown %.2f m/s, past the %.2f m/s reserve-energy descent"):format(v7, v9), a8, 1, v7, nil, v8)
            end
        end
    end

    if a2.tdUntil then
        a2.tdPeak = math.max(a2.tdPeak, v4)

        if a2.tdUntil <= now then
            a2.tdUntil = nil
            print(("[GearLoad] %s touchdown %.2f m/s on %s: peak %.2fx static = %.2fx limit load%s"):format(a2.part.Name, a2.tdSink, a2.surf and a2.surf.name or "paved", a2.tdPeak, a2.vLimitN and 0 < a2.vLimitN and a2.tdPeak * v1 / a2.vLimitN or 0, if not v6 then " [not rated here]" else ""))
            self:_emitImpact(a2, "peak", a2.tdSink, a2.tdPeak, v8, nil)
        end
    elseif not (v4 >= 1.6) then
        if v4 < 1.2800000000000002 then
            a2.bumpLatched = false
        end
    elseif not a2.bumpLatched then
        a2.bumpLatched = true
        self:_emitImpact(a2, "bump", v7, v4, v8, nil)
    end

    if not a2.tdUntil and not a2.collapsed then
        self:_rateEpisode(a2, "V", v5, v6, "vertical", a8, v7, v8)
    end
end

function u48:_dragLoad(a2, a3, a4, a5, a6) -- Line: 1140
    if not a2.collapsed and a2.dLimitN and not (a2.dLimitN <= 0) then
        a2.dragF = (a2.dragF or 0)
            + (a3 - (a2.dragF or 0)) * (1 - math.exp(-a4 / 0.04))
        local v1 = a2.dragF / a2.dLimitN
        a2.dragU = v1

        self:_rateEpisode(a2, "D", v1, self:_rated(a2), "drag", a5, 0, 0)
    end
end

function u48:_step(a2) -- Line: 1148; types: self: table, a2: number
    local body = self.body

    if body and body.Parent and not (a2 <= 0) then
        local Attribute_2, Attribute_3, Instance_2, Magnitude_2, Magnitude_3, Normal, Position_10, Position_6,
            Position_9, STUDS_PER_METER_2, brakeFrictionMult, compMult, config_2, damageown, gripRefN, gripRefN_2,
            gripRefN_3, heliModules, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
            v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33
        local CFrame_2 = body.CFrame
        local AssemblyLinearVelocity = body.AssemblyLinearVelocity
        local AssemblyAngularVelocity = body.AssemblyAngularVelocity

        if CFrame_2 == self._simCF
            and AssemblyLinearVelocity == self._simVel
            and AssemblyAngularVelocity == self._simAngVel then
            self._bankedDt = (self._bankedDt or 0) + a2
            return
        end

        local v34 = a2 + (self._bankedDt or 0)
        self._bankedDt = 0
        self._simCF = CFrame_2
        self._simVel = AssemblyLinearVelocity
        self._simAngVel = AssemblyAngularVelocity

        if v34 > 0.05 then
            v34 = 0.05
        end

        local v35 = false
        local v36 = false

        if _G.keybindSystem and _G.keybindSystem.isActionActive then
            v35 = not not _G.keybindSystem:isActionActive("helibrake")
            v36 = not not _G.keybindSystem:isActionActive("heliparkbrake")
        end

        local v37 = tick()

        if not v36 then
            if v36 and not self._parkKeyFired and 0.5 <= v37 - self._parkKeyPressTime then
                self._parkKeyFired = true
                self._parkingBrake = not self._parkingBrake

                self:_saveState()
                print(("[Brakes] parking brake %s"):format(if not self._parkingBrake then "RELEASED" else "SET"))
            end
        elseif not self._parkKeyWasDown then
            self._parkKeyPressTime = v37
            self._parkKeyFired = false
        elseif v36 and not self._parkKeyFired and 0.5 <= v37 - self._parkKeyPressTime then
            self._parkKeyFired = true
            self._parkingBrake = not self._parkingBrake

            self:_saveState()
            print(("[Brakes] parking brake %s"):format(if not self._parkingBrake then "RELEASED" else "SET"))
        end

        self._parkKeyWasDown = v36

        if not shared.repairing then
            if not shared.repairing and self._repairBrakeApplied then
                self._repairBrakeApplied = nil
                self._gearWear = 0
                self._gearFailed = false

                for i, v in ipairs(self.wheels) do
                    v.collapsed = false
                    v.legWear = 0
                end

                self:_saveState()
            end
        elseif not self._repairBrakeApplied then
            self._repairBrakeApplied = true
            self._parkingBrake = true

            self:_saveState()
        elseif not shared.repairing and self._repairBrakeApplied then
            self._repairBrakeApplied = nil
            self._gearWear = 0
            self._gearFailed = false

            for i2, i3 in ipairs(self.wheels) do
                i3.collapsed = false
                i3.legWear = 0
            end

            self:_saveState()
        end

        local _shared = shared
        _shared.brakeActive = v35 or self._parkingBrake
        local AssemblyLinearVelocity_2 = body.AssemblyLinearVelocity
        local AssemblyAngularVelocity_2 = body.AssemblyAngularVelocity
        local AssemblyCenterOfMass = body.AssemblyCenterOfMass
        local CFrame_3 = body.CFrame
        local UpVector = CFrame_3.UpVector
        local RightVector = CFrame_3.RightVector
        local LookVector = CFrame_3.LookVector

        self:_updateSteering(v34, AssemblyLinearVelocity_2, CFrame_3)

        self._steerEffectiveDeg = self._steerAngleDeg
        local v38 = shared.brakeActive == true
        local v39 = shared.brakeStrength or 1
        local v40 = v34 / 0.7

        if not v38 then
            self._brakeEngagement = math.max(self._brakeEngagement - v40 * 2, 0)
        else
            self._brakeEngagement = math.min(self._brakeEngagement + v40, 1)
        end

        local _brakeEngagement = self._brakeEngagement
        local config = self.config and self.config.ANTISKID == true
        local v41 = false
        local v42, v43 = self:_massProperties(body, CFrame_3)

        if self._torqueDiv then
            local _torqueDiv = self._torqueDiv
            v43 = Vector3.new(v43.X * _torqueDiv.X, v43.Y * _torqueDiv.Y, v43.Z * _torqueDiv.Z)
        end

        local v44 = self:_advanceDeploy()
        local _gctx = self._gctx or {}
        self._gctx = _gctx
        _gctx.spm = self.config and self.config.STUDS_PER_METER or 3.57
        _gctx.weight = v42 * workspace.Gravity
        _gctx.now = os.clock()
        local v45 = self._wetness and self._wetness:step(v34, CFrame_3.Position) or 0
        _gctx.wet = v45
        _gctx.rough = tonumber((workspace:GetAttribute("ground_roughness_scale"))) or 1

        self:_staticShares(CFrame_3, AssemblyCenterOfMass)

        local v46 = self

        for i4, j in ipairs(self.wheels) do
            v2 = CFrame_3 * j.localOffset + UpVector * v46._suspLen

            if j.simGrounded then
                j.lastDown = _gctx.now
            end

            v1 = j.simGrounded == true
            j.simGrounded = false
            j.dGrounded = false
            j.dHit = nil
            j.dCompression = 0
            j.dRatio = 0
            j.dVertVel = 0
            j.dSpring = 0
            j.dDamp = 0
            j.dForce = 0
            j.dVLong = 0
            j.dVLat = 0
            j.dStick = 0
            j.dLatImp = 0
            j.dLatCap = 0
            j.dRoll = 0
            j.dRollCap = 0
            j.dBrakeImp = 0
            j.dHold = 0
            j.dSteerEff = 0
            j.dMEff = 0
            j.dDampClamped = false
            j.dLongF = 0
            j.dPos = nil

            if not j.gear then
                if not j.collapsed then
                    v3 = workspace:Raycast(v2, -UpVector * v46._suspLen, v46.rayParams)

                    if v3 then
                        v4 = v46._suspLen - (v3.Position - v2).Magnitude
                        Normal = v3.Normal
                        v5 = AssemblyLinearVelocity_2
                            + AssemblyAngularVelocity_2:Cross(v3.Position - AssemblyCenterOfMass)
                        v6 = v5:Dot(Normal)
                        v7, v8 = v46:_surfaceContact(j, v3, v34, v5, Normal, _gctx, v1, v4)
                        v4 = v4 + v7

                        if not (v4 <= 0) then
                            v7 = v6 - v8
                            v41 = true
                            Instance_2 = v3.Instance
                            j.dGrounded = true
                            j.dHit = Instance_2
                            j.dCompression = v4

                            if not v46._gearFailed then
                                v9 = os.clock() - (v46._spawnClock or 0)

                                if v9 > 1.5 then
                                    v9 = os.clock() - (v46._lastSinkAssess or 0)

                                    if v9 > 0.5 then
                                        STUDS_PER_METER_2 = v46.config
                                            and v46.config.STUDS_PER_METER
                                            or 3.57
                                        v9 = math.max(0, -v6) / STUDS_PER_METER_2

                                        if v9 > 5 then
                                            v46._lastSinkAssess = os.clock()
                                            v8 = math.clamp((v9 - 5) / 5, 0, 1)

                                            if not (v9 >= 10) then
                                                v46._gearWear = v46._gearWear + v8
                                            else
                                                v46._gearWear = 1
                                            end

                                            if not (1 <= v46._gearWear) then
                                                warn(string.format("HARD LANDING %.1f m/s | gear %d%%", v9, (math.floor((1 - v46._gearWear) * 100 + 0.5))))
                                            else
                                                v46._gearFailed = true
                                                warn(string.format("GEAR COLLAPSE (%.1f m/s touchdown)", v9))
                                            end

                                            v46:_saveState()

                                            heliModules = v46.heliModules
                                                and v46.heliModules.Fuselage
                                            damageown = (game:GetService("ReplicatedStorage")):FindFirstChild("damageown")

                                            if heliModules and damageown then
                                                v12 = v8 ^ 1.3 * 400

                                                if v12 > 0 then
                                                    for k, k2 in pairs(heliModules) do
                                                        Attribute_2 = k2:GetAttribute("Health")
                                                        Attribute_3 = k2:GetAttribute("TotalHealth")

                                                        if Attribute_2 and Attribute_3 and Attribute_2 > 0 then
                                                            v21 = v12
                                                                * math.max(0, 1 / (1 + (k2.Position - v3.Position).Magnitude * 0.2))
                                                            v25 = math.max(0, Attribute_2 - v21)

                                                            damageown:FireServer(k2, v25, v21)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            if not v46._gearFailed then
                                v9 = math.clamp(v4 / v46._suspLen, 0, 1)
                                v4 = j.stiffness * v46._suspLen * v9 ^ j.oleoCurve
                                compMult = v7 < 0 and j.compMult or j.extMult
                                v11 = -j.damping * compMult * v7
                                v10 = CFrame_3:VectorToObjectSpace(v3.Position - AssemblyCenterOfMass)
                                v15 = v10:Cross((CFrame_3:VectorToObjectSpace(Normal)))
                                v12 = 1
                                    / (1 / v42 + v15.X * v15.X / v43.X
                                        + v15.Y * v15.Y / v43.Y
                                        + v15.Z * v15.Z / v43.Z)
                                v13 = math.abs(v7) * v12 / v34
                                v7 = false

                                if v13 < v11 then
                                    v11 = v13
                                    v7 = true
                                elseif v11 < -v13 then
                                    v11 = -v13
                                    v7 = true
                                end

                                v13 = v4 + v11

                                if v13 < 0 then
                                    v13 = 0
                                end

                                j.dRatio = v9
                                j.dVertVel = v6
                                j.dSpring = v4
                                j.dDamp = v11
                                j.dForce = v13
                                j.dMEff = v12
                                j.dDampClamped = v7

                                v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, Normal * v13 * v34, v2)

                                j.simGrounded = true
                                Position_6 = v3.Position

                                v46:_strutLoad(j, v13, v34, v6, v5, Normal, Position_6, v1, _gctx)

                                if not j.collapsed then
                                    v12 = not j.isNoseWheel
                                    v14 = j.surfMuPeakScale or 1
                                    v15 = j.surfMuSlideScale or 1
                                    v16 = j.surfCrrExtra or 0
                                    v17 = j.surfAntiskid or 1
                                    v11 = RightVector - Normal * RightVector:Dot(Normal)
                                    Magnitude_2 = v11.Magnitude

                                    if Magnitude_2 > 0.0001 then
                                        v11 = v11 / Magnitude_2
                                    end

                                    v7 = LookVector - Normal * LookVector:Dot(Normal)
                                    Magnitude_3 = v7.Magnitude

                                    if Magnitude_3 > 0.0001 then
                                        v7 = v7 / Magnitude_3
                                        v18 = v7
                                        v19 = v11

                                        if j.isNoseWheel and 0.01 < (math.abs(v46._steerAngleDeg)) then
                                            v11 = math.abs((v5:Dot(v7)))
                                            v4 = math.atan((v46._steerTarget and v46._steerLatG or 0.25) * workspace.Gravity * v46._wheelbase / (math.max(v11 * v11, 0.001)))
                                            v11 = math.clamp(math.rad(v46._steerAngleDeg), -v4, v4)
                                            v46._steerEffectiveDeg = math.deg(v11)
                                            j.dSteerEff = v46._steerEffectiveDeg
                                            v6 = CFrame.fromAxisAngle(Normal, v11)
                                            v18 = v6 * v18
                                            v19 = v6 * v19
                                        end

                                        v7 = v5:Dot(v18)
                                        v2 = v5:Dot(v19)
                                        v5 = math.clamp(1 - math.sqrt(v7 * v7 + v2 * v2) / 1.2, 0, 1)
                                        j.dVLong = v7
                                        j.dVLat = v2
                                        j.dStick = v5
                                        v1 = 0.5 / #v46.wheels
                                        v24 = v10:Cross((CFrame_3:VectorToObjectSpace(v19)))
                                        v20 = 1
                                            / (1 / v42 + v24.X * v24.X / v43.X
                                                + v24.Y * v24.Y / v43.Y
                                                + v24.Z * v24.Z / v43.Z)
                                            * v1
                                        v25 = v10:Cross((CFrame_3:VectorToObjectSpace(v18)))
                                        v21 = 1
                                            / (1 / v42 + v25.X * v25.X / v43.X
                                                + v25.Y * v25.Y / v43.Y
                                                + v25.Z * v25.Z / v43.Z)
                                            * v1
                                        config_2 = v46.config or {}
                                        v22 = 0
                                        v23 = 0
                                        v1 = false

                                        if config_2.GEAR_STICTION == true then
                                            v1 = v5 > 0.5
                                        end

                                        v24 = v12 and _brakeEngagement > 0.5

                                        if not v1 then
                                            j.anchor = nil
                                        else
                                            if not j.anchor
                                                or 0.1 < _gctx.now - (j.anchorClock or 0) then
                                                j.anchor = v3.Position
                                            end

                                            v25 = v3.Position - j.anchor
                                            v25 = v25 - Normal * v25:Dot(Normal)
                                            v26 = v25:Dot(v18)

                                            if not v24 then
                                                j.anchor = j.anchor + v18 * v26
                                                v26 = 0
                                            end

                                            v27 = v25:Dot(v19)

                                            if 0.5 < (math.abs(v27)) or 0.5 < (math.abs(v26)) then
                                                v27 = 0
                                                v26 = 0
                                                j.anchor = v3.Position
                                            end

                                            v22 = -v27 / 0.2
                                            v23 = -v26 / 0.2
                                            j.anchorClock = _gctx.now
                                        end

                                        if Magnitude_2 > 0.0001 then
                                            if not v12 then
                                                v25 = j.tireGrip * j.steerAuthority
                                            else
                                                v26 = math.clamp(math.abs(v7) / 8, 0, 1)
                                                v26 = _brakeEngagement
                                                    * (if not config then v26 * 0.55 else 0.25)
                                                v25 = j.tireGrip * (1 - v26)
                                            end

                                            v25 = v25 * v14
                                            gripRefN = j.gripRefN

                                            if not (v13 <= 0) then
                                                v30 = (v13 / (gripRefN or 5000)) ^ -0.15000000000000002
                                                v26 = v13 * v25 * v30
                                            else
                                                v26 = 0
                                            end

                                            if config_2.GEAR_SLIP_ANGLE_TYRES ~= true then
                                                v27 = v26
                                                    * (math.sin((math.atan(8 * ((math.abs(v2)) / 0.9))) * 1.6)
                                                        / 0.7360973961456656)
                                                    * v34
                                            else
                                                v29 = v26 * 1.35
                                                v31 = 1.5 * _gctx.spm
                                                v27 = v29
                                                    * math.sin((math.atan((math.atan2(math.abs(v2), (math.max(math.abs(v7), v31)))) * 18.884569290928876)) * 1.3)
                                                    * v34
                                            end

                                            v26 = math.max(v27, v26 * 1.3 * v34 * v5)

                                            if v26 ~= v26 or v26 < 0 then
                                                v26 = 0
                                            end

                                            v28 = (v22 - v2) * v20
                                            v27 = math.clamp(v28, -v26, v26)

                                            if v1 and v26 < math.abs(v28) then
                                                j.anchor = v3.Position
                                            end

                                            j.dLatImp = v27
                                            j.dLatCap = v26

                                            v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, v19 * v27, v3.Position)
                                        end

                                        brakeFrictionMult = v38 and v12 and j.brakeFrictionMult or 1
                                        v20 = -v7 * v21
                                        v19 = v13 * (j.rollFriction * brakeFrictionMult + v16)
                                            * v34

                                        if v19 ~= v19 or v19 < 0 then
                                            v19 = 0
                                        end

                                        v22 = math.clamp(v20, -v19, v19)
                                        v25 = 0
                                        v26 = 0

                                        if v12 and _brakeEngagement > 0 then
                                            v16 = v13 * j.brakeForce * v39 * _brakeEngagement

                                            if not config then
                                                v16 = v16 * v15
                                            else
                                                v33 = j.tireGrip * v14
                                                gripRefN_2 = j.gripRefN

                                                if not (v13 <= 0) then
                                                    v10 = (v13 / (gripRefN_2 or 5000)) ^ -0.15000000000000002
                                                    v32 = v13 * v33 * v10
                                                else
                                                    v32 = 0
                                                end

                                                v16 = math.min(v16, v32 * 0.8 * v17 * _brakeEngagement)
                                            end

                                            v9 = math.abs(v20) * 0.6
                                            v25 = math.clamp(-math.sign(v7) * v16 * v34, -v9, v9)

                                            if v5 > 0 then
                                                v32 = j.tireGrip * v14
                                                gripRefN_3 = j.gripRefN

                                                if not (v13 <= 0) then
                                                    v9 = (v13 / (gripRefN_3 or 5000)) ^ -0.15000000000000002
                                                    v30 = v13 * v32 * v9
                                                else
                                                    v30 = 0
                                                end

                                                v16 = v30 * 1.3 * v34 * v5 * _brakeEngagement

                                                if v16 ~= v16 or v16 < 0 then
                                                    v16 = 0
                                                end

                                                v2 = v20 + v23 * v21 - v22 - v25
                                                v26 = math.clamp(v2, -v16, v16)

                                                if v1 and v24 and v16 < math.abs(v2) then
                                                    j.anchor = v3.Position
                                                end
                                            end
                                        end

                                        v24 = math.max(math.abs(v20), (math.abs(v20 + v23 * v21)))
                                        v23 = math.clamp(v22 + v25 + v26, -v24, v24)
                                        j.dRoll = v22
                                        j.dRollCap = v19
                                        j.dBrakeImp = v25
                                        j.dHold = v26

                                        if 1e-06 < (math.abs(v23)) then
                                            v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, v18 * v23, v3.Position)
                                        end

                                        v30 = math.abs(v23) / v34
                                        Position_9 = v3.Position

                                        v46:_dragLoad(j, v30, v34, Position_9, _gctx)

                                        v27 = v23 / v34
                                        Position_10 = v3.Position
                                        j.dLongF = v27
                                        j.dFwd = v18
                                        j.dPos = Position_10
                                    end
                                end
                            end
                        end
                    else
                        j.profInit = false
                    end
                end
            elseif not (v44 < 0.98) and not j.collapsed then
                v3 = workspace:Raycast(v2, -UpVector * v46._suspLen, v46.rayParams)

                if v3 then
                    v4 = v46._suspLen - (v3.Position - v2).Magnitude
                    Normal = v3.Normal
                    v5 = AssemblyLinearVelocity_2
                        + AssemblyAngularVelocity_2:Cross(v3.Position - AssemblyCenterOfMass)
                    v6 = v5:Dot(Normal)
                    v7, v8 = v46:_surfaceContact(j, v3, v34, v5, Normal, _gctx, v1, v4)
                    v4 = v4 + v7

                    if not (v4 <= 0) then
                        v7 = v6 - v8
                        v41 = true
                        Instance_2 = v3.Instance
                        j.dGrounded = true
                        j.dHit = Instance_2
                        j.dCompression = v4

                        if not v46._gearFailed then
                            v9 = os.clock() - (v46._spawnClock or 0)

                            if v9 > 1.5 then
                                v9 = os.clock() - (v46._lastSinkAssess or 0)

                                if v9 > 0.5 then
                                    STUDS_PER_METER_2 = v46.config and v46.config.STUDS_PER_METER
                                        or 3.57
                                    v9 = math.max(0, -v6) / STUDS_PER_METER_2

                                    if v9 > 5 then
                                        v46._lastSinkAssess = os.clock()
                                        v8 = math.clamp((v9 - 5) / 5, 0, 1)

                                        if not (v9 >= 10) then
                                            v46._gearWear = v46._gearWear + v8
                                        else
                                            v46._gearWear = 1
                                        end

                                        if not (1 <= v46._gearWear) then
                                            warn(string.format("HARD LANDING %.1f m/s | gear %d%%", v9, (math.floor((1 - v46._gearWear) * 100 + 0.5))))
                                        else
                                            v46._gearFailed = true
                                            warn(string.format("GEAR COLLAPSE (%.1f m/s touchdown)", v9))
                                        end

                                        v46:_saveState()

                                        heliModules = v46.heliModules and v46.heliModules.Fuselage
                                        damageown = (game:GetService("ReplicatedStorage")):FindFirstChild("damageown")

                                        if heliModules and damageown then
                                            v12 = v8 ^ 1.3 * 400

                                            if v12 > 0 then
                                                for k3, n in pairs(heliModules) do
                                                    Attribute_2 = n:GetAttribute("Health")
                                                    Attribute_3 = n:GetAttribute("TotalHealth")

                                                    if Attribute_2 and Attribute_3 and Attribute_2 > 0 then
                                                        v21 = v12
                                                            * math.max(0, 1 / (1 + (n.Position - v3.Position).Magnitude * 0.2))
                                                        v25 = math.max(0, Attribute_2 - v21)

                                                        damageown:FireServer(n, v25, v21)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end

                        if not v46._gearFailed then
                            v9 = math.clamp(v4 / v46._suspLen, 0, 1)
                            v4 = j.stiffness * v46._suspLen * v9 ^ j.oleoCurve
                            compMult = v7 < 0 and j.compMult or j.extMult
                            v11 = -j.damping * compMult * v7
                            v10 = CFrame_3:VectorToObjectSpace(v3.Position - AssemblyCenterOfMass)
                            v15 = v10:Cross((CFrame_3:VectorToObjectSpace(Normal)))
                            v12 = 1
                                / (1 / v42 + v15.X * v15.X / v43.X
                                    + v15.Y * v15.Y / v43.Y
                                    + v15.Z * v15.Z / v43.Z)
                            v13 = math.abs(v7) * v12 / v34
                            v7 = false

                            if v13 < v11 then
                                v11 = v13
                                v7 = true
                            elseif v11 < -v13 then
                                v11 = -v13
                                v7 = true
                            end

                            v13 = v4 + v11

                            if v13 < 0 then
                                v13 = 0
                            end

                            j.dRatio = v9
                            j.dVertVel = v6
                            j.dSpring = v4
                            j.dDamp = v11
                            j.dForce = v13
                            j.dMEff = v12
                            j.dDampClamped = v7

                            v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, Normal * v13 * v34, v2)

                            j.simGrounded = true
                            Position_6 = v3.Position

                            v46:_strutLoad(j, v13, v34, v6, v5, Normal, Position_6, v1, _gctx)

                            if not j.collapsed then
                                v12 = not j.isNoseWheel
                                v14 = j.surfMuPeakScale or 1
                                v15 = j.surfMuSlideScale or 1
                                v16 = j.surfCrrExtra or 0
                                v17 = j.surfAntiskid or 1
                                v11 = RightVector - Normal * RightVector:Dot(Normal)
                                Magnitude_2 = v11.Magnitude

                                if Magnitude_2 > 0.0001 then
                                    v11 = v11 / Magnitude_2
                                end

                                v7 = LookVector - Normal * LookVector:Dot(Normal)
                                Magnitude_3 = v7.Magnitude

                                if Magnitude_3 > 0.0001 then
                                    v7 = v7 / Magnitude_3
                                    v18 = v7
                                    v19 = v11

                                    if j.isNoseWheel and 0.01 < (math.abs(v46._steerAngleDeg)) then
                                        v11 = math.abs((v5:Dot(v7)))
                                        v4 = math.atan((v46._steerTarget and v46._steerLatG or 0.25) * workspace.Gravity * v46._wheelbase / (math.max(v11 * v11, 0.001)))
                                        v11 = math.clamp(math.rad(v46._steerAngleDeg), -v4, v4)
                                        v46._steerEffectiveDeg = math.deg(v11)
                                        j.dSteerEff = v46._steerEffectiveDeg
                                        v6 = CFrame.fromAxisAngle(Normal, v11)
                                        v18 = v6 * v18
                                        v19 = v6 * v19
                                    end

                                    v7 = v5:Dot(v18)
                                    v2 = v5:Dot(v19)
                                    v5 = math.clamp(1 - math.sqrt(v7 * v7 + v2 * v2) / 1.2, 0, 1)
                                    j.dVLong = v7
                                    j.dVLat = v2
                                    j.dStick = v5
                                    v1 = 0.5 / #v46.wheels
                                    v24 = v10:Cross((CFrame_3:VectorToObjectSpace(v19)))
                                    v20 = 1
                                        / (1 / v42 + v24.X * v24.X / v43.X
                                            + v24.Y * v24.Y / v43.Y
                                            + v24.Z * v24.Z / v43.Z)
                                        * v1
                                    v25 = v10:Cross((CFrame_3:VectorToObjectSpace(v18)))
                                    v21 = 1
                                        / (1 / v42 + v25.X * v25.X / v43.X
                                            + v25.Y * v25.Y / v43.Y
                                            + v25.Z * v25.Z / v43.Z)
                                        * v1
                                    config_2 = v46.config or {}
                                    v22 = 0
                                    v23 = 0
                                    v1 = false

                                    if config_2.GEAR_STICTION == true then
                                        v1 = v5 > 0.5
                                    end

                                    v24 = v12 and _brakeEngagement > 0.5

                                    if not v1 then
                                        j.anchor = nil
                                    else
                                        if not j.anchor
                                            or 0.1 < _gctx.now - (j.anchorClock or 0) then
                                            j.anchor = v3.Position
                                        end

                                        v25 = v3.Position - j.anchor
                                        v25 = v25 - Normal * v25:Dot(Normal)
                                        v26 = v25:Dot(v18)

                                        if not v24 then
                                            j.anchor = j.anchor + v18 * v26
                                            v26 = 0
                                        end

                                        v27 = v25:Dot(v19)

                                        if 0.5 < (math.abs(v27)) or 0.5 < (math.abs(v26)) then
                                            v27 = 0
                                            v26 = 0
                                            j.anchor = v3.Position
                                        end

                                        v22 = -v27 / 0.2
                                        v23 = -v26 / 0.2
                                        j.anchorClock = _gctx.now
                                    end

                                    if Magnitude_2 > 0.0001 then
                                        if not v12 then
                                            v25 = j.tireGrip * j.steerAuthority
                                        else
                                            v26 = math.clamp(math.abs(v7) / 8, 0, 1)
                                            v26 = _brakeEngagement
                                                * (if not config then v26 * 0.55 else 0.25)
                                            v25 = j.tireGrip * (1 - v26)
                                        end

                                        v25 = v25 * v14
                                        gripRefN = j.gripRefN

                                        if not (v13 <= 0) then
                                            v30 = (v13 / (gripRefN or 5000)) ^ -0.15000000000000002
                                            v26 = v13 * v25 * v30
                                        else
                                            v26 = 0
                                        end

                                        if config_2.GEAR_SLIP_ANGLE_TYRES ~= true then
                                            v27 = v26
                                                * (math.sin((math.atan(8 * ((math.abs(v2)) / 0.9))) * 1.6)
                                                    / 0.7360973961456656)
                                                * v34
                                        else
                                            v29 = v26 * 1.35
                                            v31 = 1.5 * _gctx.spm
                                            v27 = v29
                                                * math.sin((math.atan((math.atan2(math.abs(v2), (math.max(math.abs(v7), v31)))) * 18.884569290928876)) * 1.3)
                                                * v34
                                        end

                                        v26 = math.max(v27, v26 * 1.3 * v34 * v5)

                                        if v26 ~= v26 or v26 < 0 then
                                            v26 = 0
                                        end

                                        v28 = (v22 - v2) * v20
                                        v27 = math.clamp(v28, -v26, v26)

                                        if v1 and v26 < math.abs(v28) then
                                            j.anchor = v3.Position
                                        end

                                        j.dLatImp = v27
                                        j.dLatCap = v26

                                        v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, v19 * v27, v3.Position)
                                    end

                                    brakeFrictionMult = v38 and v12 and j.brakeFrictionMult or 1
                                    v20 = -v7 * v21
                                    v19 = v13 * (j.rollFriction * brakeFrictionMult + v16) * v34

                                    if v19 ~= v19 or v19 < 0 then
                                        v19 = 0
                                    end

                                    v22 = math.clamp(v20, -v19, v19)
                                    v25 = 0
                                    v26 = 0

                                    if v12 and _brakeEngagement > 0 then
                                        v16 = v13 * j.brakeForce * v39 * _brakeEngagement

                                        if not config then
                                            v16 = v16 * v15
                                        else
                                            v33 = j.tireGrip * v14
                                            gripRefN_2 = j.gripRefN

                                            if not (v13 <= 0) then
                                                v10 = (v13 / (gripRefN_2 or 5000)) ^ -0.15000000000000002
                                                v32 = v13 * v33 * v10
                                            else
                                                v32 = 0
                                            end

                                            v16 = math.min(v16, v32 * 0.8 * v17 * _brakeEngagement)
                                        end

                                        v9 = math.abs(v20) * 0.6
                                        v25 = math.clamp(-math.sign(v7) * v16 * v34, -v9, v9)

                                        if v5 > 0 then
                                            v32 = j.tireGrip * v14
                                            gripRefN_3 = j.gripRefN

                                            if not (v13 <= 0) then
                                                v9 = (v13 / (gripRefN_3 or 5000)) ^ -0.15000000000000002
                                                v30 = v13 * v32 * v9
                                            else
                                                v30 = 0
                                            end

                                            v16 = v30 * 1.3 * v34 * v5 * _brakeEngagement

                                            if v16 ~= v16 or v16 < 0 then
                                                v16 = 0
                                            end

                                            v2 = v20 + v23 * v21 - v22 - v25
                                            v26 = math.clamp(v2, -v16, v16)

                                            if v1 and v24 and v16 < math.abs(v2) then
                                                j.anchor = v3.Position
                                            end
                                        end
                                    end

                                    v24 = math.max(math.abs(v20), (math.abs(v20 + v23 * v21)))
                                    v23 = math.clamp(v22 + v25 + v26, -v24, v24)
                                    j.dRoll = v22
                                    j.dRollCap = v19
                                    j.dBrakeImp = v25
                                    j.dHold = v26

                                    if 1e-06 < (math.abs(v23)) then
                                        v46:_impulseAt(body, CFrame_3, AssemblyCenterOfMass, v18 * v23, v3.Position)
                                    end

                                    v30 = math.abs(v23) / v34
                                    Position_9 = v3.Position

                                    v46:_dragLoad(j, v30, v34, Position_9, _gctx)

                                    v27 = v23 / v34
                                    Position_10 = v3.Position
                                    j.dLongF = v27
                                    j.dFwd = v18
                                    j.dPos = Position_10
                                end
                            end
                        end
                    end
                else
                    j.profInit = false
                end
            end
        end

        v46._grounded = v41
        v46:_debug(
            v34,
            body,
            CFrame_3,
            AssemblyCenterOfMass,
            {
                brakeActive = v38,
                brakeEngage = _brakeEngagement,
                parkingBrake = v46._parkingBrake,
                steerDeg = v46._steerAngleDeg,
                steerEff = v46._steerEffectiveDeg,
                steerMax = v46._steerMaxAngleDeg,
                anyContact = v41,
                gearWear = v46._gearWear,
                gearFailed = v46._gearFailed,
            }
        )
    end
end

function u48:_updateVisuals() -- Line: 1520
    local body = self.body

    if body and body.Parent then
        local Magnitude, Position, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local CFrame_2 = body.CFrame
        local UpVector = CFrame_2.UpVector
        local v10 = CFrame_2 - CFrame_2.Position
        local v11 = self:_advanceDeploy()
        local v12 = self

        for i, v in ipairs(self.wheels) do
            v2 = CFrame_2 * v.localOffset + UpVector * v12._suspLen
            v1 = workspace:Raycast(v2, -UpVector * v12._suspLen, v12.rayParams)
            v5 = v
            v6 = if not v.gear then v1 or nil else not (v11 < 0.98) and v1 or nil

            v12:_touchdownCheck(v5, v6, body)

            if v.visual then
                v3 = if not v1 then
                    v2 - UpVector * v12._suspLen + UpVector * v.visualRadius
                else
                    v1.Position + UpVector * (v.visualRadius + v12:_visualProfile(v, v1))
                v2 = v.localOffset.Y + v.visualRadius
                v1 = v2 + v12._suspLen
                v5 = math.clamp((CFrame_2:PointToObjectSpace(v3)).Y, v2, v1)
                v3 = CFrame_2 * Vector3.new(v.localOffset.X, v5, v.localOffset.Z)

                if v.armBone
                    and v.oleoRestLength
                    and v.armLocalPos
                    and not v.isNoseWheel then
                    v5 = CFrame_2 * v.armLocalPos
                    v4 = v3 - v5
                    Magnitude = v4.Magnitude

                    if Magnitude > 0.0001 then
                        v7 = (CFrame.lookAt(v5, v5 + v4 / Magnitude, UpVector))
                            * v.oleoRestDelta
                        v.armBone.WorldCFrame = v7

                        if v.wheelBone and v.wheelRestCFrame and v.wheelRestRotInBody then
                            Position = (v7 * v.wheelRestCFrame).Position
                            v8 = v10 * v.wheelRestRotInBody
                            v9 = CFrame.new(Position) * v8
                            v.wheelBone.WorldCFrame = v9
                        end
                    end
                end

                if not v.wheelBone or not v.wheelToVisualOffset or v.isNoseWheel then
                    v7 = CFrame.new()

                    if v.isNoseWheel then
                        v7 = CFrame.fromAxisAngle(UpVector, (math.rad(v12._steerEffectiveDeg)))
                    end

                    v6 = CFrame.new(v3) * v10 * v7
                else
                    v6 = v.wheelBone.WorldCFrame * v.wheelToVisualOffset
                end

                v7 = math.clamp((CFrame_2:PointToObjectSpace(v6.Position)).Y, v2, v1)
                v.compression = (v7 - v2) / v12._suspLen
                v.steerDeg = v.isNoseWheel and v12._steerEffectiveDeg or 0
                v3 = Vector3.new(v.localOffset.X, v7, v.localOffset.Z)
                v7 = v6 - v6.Position
                v6 = CFrame.new(CFrame_2 * v3) * v7

                if v.gear and v11 < 1 then
                    v6 = CFrame_2 * v12:_gearXform(v.gear, v11) * CFrame_2:ToObjectSpace(v6)
                end

                v.visual.CFrame = v6
            end
        end

        v12:_poseGears(CFrame_2, v11)
        v12:_stepSuspension()
    end
end

function u48:_debug(a2, a3, a4, a5, a6) -- Line: 1603
    local AssemblyAngularVelocity, AssemblyLinearVelocity, AssemblyMass, Gravity, Magnitude, Name_2, Z_6, _dbgAccum,
        _dbgPrevPos, line, u604, v1, v2, v3, v4, v5, v6, v7, v8, v9

    if not _G.geardebug and not workspace:GetAttribute("geardebug") then
        self._dbgPrevPos = a3.Position
        return
    end

    local v10 = true

    if _G.geardebugfull ~= true then
        v10 = workspace:GetAttribute("geardebugfull") == true
    end

    if not v10 then
        Gravity = workspace.Gravity
        AssemblyMass = a3.AssemblyMass
        v2 = AssemblyMass * Gravity
        AssemblyLinearVelocity = a3.AssemblyLinearVelocity
        AssemblyAngularVelocity = a3.AssemblyAngularVelocity
        _dbgPrevPos = self._dbgPrevPos or a3.Position
        Magnitude = (a3.Position - _dbgPrevPos).Magnitude
        v3 = math.max(Magnitude - AssemblyLinearVelocity.Magnitude * a2, 0)
        self._dbgPrevPos = a3.Position
        v4 = 0
        v5 = 0

        for i, v in ipairs(self.wheels) do
            v4 = v4 + (v.dForce or 0)

            if v.dGrounded then
                v5 = v5 + 1
            end
        end

        v6 = v4 / math.max(v2, 1)
        v7 = a4:PointToObjectSpace(a5)

        if not v10 then
            self._dbgRows = (self._dbgRows or 0) % 30

            if self._dbgRows == 0 then
                print("[LG] grnd supp |     vY   unexpl |  angVel |  per wheel: ratio  F/Wi  vLong  vLat  stick")
            end

            self._dbgRows = self._dbgRows + 1
            v8 = {}
            v1, v9 = self, a6

            for i4, j in ipairs(self.wheels) do
                table.insert(v8, (("%s %.2f %5.2f %+5.1f %+5.1f %.2f"):format(if not j.dGrounded then "." else "G", j.dRatio or 0, (j.dForce or 0) / math.max(v2 / math.max(#v1.wheels, 1), 1), j.dVLong or 0, j.dVLat or 0, j.dStick or 0)))
            end

            print(("[LG] %d/%d %5.2f | %+6.2f %7.4f | %6.3f | %s%s"):format(v5, #v1.wheels, v6, AssemblyLinearVelocity.Y, v3, AssemblyAngularVelocity.Magnitude, table.concat(v8, " | "), if not v9.gearFailed then "" else "  GEAR-FAILED"))

            return
        end

        u604 = {}

        function line(a1) -- Line: 1662; upvalues: u604 (val)
            table.insert(u604, a1)
        end

        table.insert(u604, "")
        table.insert(u604, (("=============== GEAR DEBUG  t+%.1fs  (%s) ==============="):format(time(), (a3:GetFullName()))))
        table.insert(u604, (("MASS %.2f u (%.0f kg)   weight %.0f   gravity %.1f   dt %.4f"):format(AssemblyMass, AssemblyMass * 21.952, v2, Gravity, a2)))
        table.insert(u604, (("SUPPORT  %.0f / %.0f = %.3f   %s"):format(v4, v2, v6, if not (v6 < 0.98) then "ok" else "<-- struts are NOT holding the aircraft (collision solver is)")))
        table.insert(u604, (("grounded %d/%d   gearWear %.2f   failed %s   brake %s (engage %.2f, parking %s)"):format(v5, #self.wheels, a6.gearWear or 0, tostring(a6.gearFailed), tostring(a6.brakeActive), a6.brakeEngage or 0, (tostring(a6.parkingBrake)))))
        table.insert(u604, "-- BODY ------------------------------------------------------------")
        table.insert(u604, (("  pos (%.1f, %.1f, %.1f)   vel (%.2f, %.2f, %.2f) |v| %.2f"):format(a3.Position.X, a3.Position.Y, a3.Position.Z, AssemblyLinearVelocity.X, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z, AssemblyLinearVelocity.Magnitude)))
        table.insert(u604, (("  angVel (%.3f, %.3f, %.3f) |w| %.3f   steer %.1f -> %.1f deg (lock %.0f)"):format(AssemblyAngularVelocity.X, AssemblyAngularVelocity.Y, AssemblyAngularVelocity.Z, AssemblyAngularVelocity.Magnitude, a6.steerDeg or 0, a6.steerEff or 0, a6.steerMax or 35)))
        table.insert(u604, (("  moved %.4f;  velocity explains %.4f;  UNEXPLAINED %.4f %s"):format(Magnitude, math.min(Magnitude, AssemblyLinearVelocity.Magnitude * _dbgAccum), v3, if not (v3 > 0.001) then "" else "<-- something is WRITING CFrame")))
        table.insert(u604, "-- CENTRE OF MASS --------------------------------------------------")
        table.insert(u604, (("  world (%.2f, %.2f, %.2f)"):format(a5.X, a5.Y, a5.Z)))
        table.insert(u604, (("  body  (%+.2f, %+.2f, %+.2f)  [+X right, +Y up, -Z fwd]"):format(v7.X, v7.Y, v7.Z)))
        table.insert(u604, (("  root '%s'  (RootPriority %d)  parts in assembly carry %.2f u"):format(a3.AssemblyRootPart and a3.AssemblyRootPart.Name or "?", a3.RootPriority, AssemblyMass)))
        table.insert(u604, "-- WHEELS ----------------------------------------------------------")

        v1 = self

        for i2, i3 in ipairs(self.wheels) do
            Name_2 = i3.part and i3.part.Name
                or i3.visual and i3.visual.Name or "?"
            Z_6 = i3.localOffset and i3.localOffset.Z or 0

            table.insert(u604, (("  %s  [%s]  %s  localZ %+.2f (CoM %+.2f)"):format(Name_2, if not i3.dGrounded then "  AIR " else "GROUND", if not i3.isNoseWheel then "main" else "nose", Z_6, v7.Z)))
            table.insert(u604, (("     k %.0f  c %.0f (x%.2f comp / x%.2f ext)  oleoCurve %.2f  travel %.1f%s"):format(i3.stiffness, i3.damping, i3.compMult, i3.extMult, i3.oleoCurve, v1._suspLen, i3.tuneR0 and ("  AUTO: static at %.0f%% travel, share %.1f%%"):format(i3.tuneR0 * 100, (i3.staticShare or 0) * 100) or "")))

            if i3.dGrounded then
                table.insert(u604, (("     compression %.3f  ratio %.3f  vertVel %+.3f  on '%s'"):format(i3.dCompression, i3.dRatio, i3.dVertVel, i3.dHit and i3.dHit.Name or "?")))
                table.insert(u604, (("     spring %.0f  damping %+.0f  -> FORCE %.0f  (%.2f x its share of weight)"):format(i3.dSpring, i3.dDamp, i3.dForce, i3.dForce / (math.max(v2 / math.max(#v1.wheels, 1), 1)))))
                table.insert(u604, (("     effective mass at patch %.1f of %.1f total%s"):format(i3.dMEff or 0, AssemblyMass, if not i3.dDampClamped then "" else "   <-- DAMPER CLAMPED (would have overshot)")))
                table.insert(u604, (("     vLong %+.2f  vLat %+.2f  stick %.2f"):format(i3.dVLong, i3.dVLat, i3.dStick)))
                table.insert(u604, (("     lateral %+.1f / cap %.1f   roll %+.1f / cap %.1f   brake %+.1f   hold %+.1f"):format(i3.dLatImp, i3.dLatCap, i3.dRoll, i3.dRollCap, i3.dBrakeImp, i3.dHold)))

                if i3.surf then
                    table.insert(u604, (("     surface %s  profile %+.3f m  sink %.3f m  crr +%.3f  mu x%.2f/x%.2f  load %.2fx static  wear %.2f"):format(i3.surf.name, i3.profH or 0, i3.sinkM or 0, i3.surfCrrExtra or 0, i3.surfMuPeakScale or 1, i3.surfMuSlideScale or 1, i3.loadRatio or 0, i3.legWear or 0)))
                end
            elseif not i3.collapsed then
                table.insert(u604, "     no contact")
            else
                table.insert(u604, "     LEG COLLAPSED")
            end
        end

        table.insert(u604, "====================================================================")
        print(table.concat(u604, "\n"))

        return
    end

    self._dbgAccum = (self._dbgAccum or 0) + a2
    local geardebugrate = _G.geardebugrate or workspace:GetAttribute("geardebugrate") or 1

    if self._dbgAccum < geardebugrate then
        return
    end

    _dbgAccum = self._dbgAccum
    self._dbgAccum = 0
    Gravity = workspace.Gravity
    AssemblyMass = a3.AssemblyMass
    v2 = AssemblyMass * Gravity
    AssemblyLinearVelocity = a3.AssemblyLinearVelocity
    AssemblyAngularVelocity = a3.AssemblyAngularVelocity
    _dbgPrevPos = self._dbgPrevPos or a3.Position
    Magnitude = (a3.Position - _dbgPrevPos).Magnitude
    v3 = math.max(Magnitude - AssemblyLinearVelocity.Magnitude * _dbgAccum, 0)
    self._dbgPrevPos = a3.Position
    v4 = 0
    v5 = 0

    for i5, k in ipairs(self.wheels) do
        v4 = v4 + (k.dForce or 0)

        if k.dGrounded then
            v5 = v5 + 1
        end
    end

    v6 = v4 / math.max(v2, 1)
    v7 = a4:PointToObjectSpace(a5)

    if not v10 then
        self._dbgRows = (self._dbgRows or 0) % 30

        if self._dbgRows == 0 then
            print("[LG] grnd supp |     vY   unexpl |  angVel |  per wheel: ratio  F/Wi  vLong  vLat  stick")
        end

        self._dbgRows = self._dbgRows + 1
        v8 = {}
        v1, v9 = self, a6

        for i7, m in ipairs(self.wheels) do
            table.insert(v8, (("%s %.2f %5.2f %+5.1f %+5.1f %.2f"):format(if not m.dGrounded then "." else "G", m.dRatio or 0, (m.dForce or 0) / math.max(v2 / math.max(#v1.wheels, 1), 1), m.dVLong or 0, m.dVLat or 0, m.dStick or 0)))
        end

        print(("[LG] %d/%d %5.2f | %+6.2f %7.4f | %6.3f | %s%s"):format(v5, #v1.wheels, v6, AssemblyLinearVelocity.Y, v3, AssemblyAngularVelocity.Magnitude, table.concat(v8, " | "), if not v9.gearFailed then "" else "  GEAR-FAILED"))

        return
    end

    u604 = {}

    function line(a1) -- Line: 1662; upvalues: u604 (val)
        table.insert(u604, a1)
    end

    table.insert(u604, "")
    table.insert(u604, (("=============== GEAR DEBUG  t+%.1fs  (%s) ==============="):format(time(), (a3:GetFullName()))))
    table.insert(u604, (("MASS %.2f u (%.0f kg)   weight %.0f   gravity %.1f   dt %.4f"):format(AssemblyMass, AssemblyMass * 21.952, v2, Gravity, a2)))
    table.insert(u604, (("SUPPORT  %.0f / %.0f = %.3f   %s"):format(v4, v2, v6, if not (v6 < 0.98) then "ok" else "<-- struts are NOT holding the aircraft (collision solver is)")))
    table.insert(u604, (("grounded %d/%d   gearWear %.2f   failed %s   brake %s (engage %.2f, parking %s)"):format(v5, #self.wheels, a6.gearWear or 0, tostring(a6.gearFailed), tostring(a6.brakeActive), a6.brakeEngage or 0, (tostring(a6.parkingBrake)))))
    table.insert(u604, "-- BODY ------------------------------------------------------------")
    table.insert(u604, (("  pos (%.1f, %.1f, %.1f)   vel (%.2f, %.2f, %.2f) |v| %.2f"):format(a3.Position.X, a3.Position.Y, a3.Position.Z, AssemblyLinearVelocity.X, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z, AssemblyLinearVelocity.Magnitude)))
    table.insert(u604, (("  angVel (%.3f, %.3f, %.3f) |w| %.3f   steer %.1f -> %.1f deg (lock %.0f)"):format(AssemblyAngularVelocity.X, AssemblyAngularVelocity.Y, AssemblyAngularVelocity.Z, AssemblyAngularVelocity.Magnitude, a6.steerDeg or 0, a6.steerEff or 0, a6.steerMax or 35)))
    table.insert(u604, (("  moved %.4f;  velocity explains %.4f;  UNEXPLAINED %.4f %s"):format(Magnitude, math.min(Magnitude, AssemblyLinearVelocity.Magnitude * _dbgAccum), v3, if not (v3 > 0.001) then "" else "<-- something is WRITING CFrame")))
    table.insert(u604, "-- CENTRE OF MASS --------------------------------------------------")
    table.insert(u604, (("  world (%.2f, %.2f, %.2f)"):format(a5.X, a5.Y, a5.Z)))
    table.insert(u604, (("  body  (%+.2f, %+.2f, %+.2f)  [+X right, +Y up, -Z fwd]"):format(v7.X, v7.Y, v7.Z)))
    table.insert(u604, (("  root '%s'  (RootPriority %d)  parts in assembly carry %.2f u"):format(a3.AssemblyRootPart and a3.AssemblyRootPart.Name or "?", a3.RootPriority, AssemblyMass)))
    table.insert(u604, "-- WHEELS ----------------------------------------------------------")

    v1 = self

    for i6, n in ipairs(self.wheels) do
        Name_2 = n.part and n.part.Name
            or n.visual and n.visual.Name or "?"
        Z_6 = n.localOffset and n.localOffset.Z or 0

        table.insert(u604, (("  %s  [%s]  %s  localZ %+.2f (CoM %+.2f)"):format(Name_2, if not n.dGrounded then "  AIR " else "GROUND", if not n.isNoseWheel then "main" else "nose", Z_6, v7.Z)))
        table.insert(u604, (("     k %.0f  c %.0f (x%.2f comp / x%.2f ext)  oleoCurve %.2f  travel %.1f%s"):format(n.stiffness, n.damping, n.compMult, n.extMult, n.oleoCurve, v1._suspLen, n.tuneR0 and ("  AUTO: static at %.0f%% travel, share %.1f%%"):format(n.tuneR0 * 100, (n.staticShare or 0) * 100) or "")))

        if n.dGrounded then
            table.insert(u604, (("     compression %.3f  ratio %.3f  vertVel %+.3f  on '%s'"):format(n.dCompression, n.dRatio, n.dVertVel, n.dHit and n.dHit.Name or "?")))
            table.insert(u604, (("     spring %.0f  damping %+.0f  -> FORCE %.0f  (%.2f x its share of weight)"):format(n.dSpring, n.dDamp, n.dForce, n.dForce / (math.max(v2 / math.max(#v1.wheels, 1), 1)))))
            table.insert(u604, (("     effective mass at patch %.1f of %.1f total%s"):format(n.dMEff or 0, AssemblyMass, if not n.dDampClamped then "" else "   <-- DAMPER CLAMPED (would have overshot)")))
            table.insert(u604, (("     vLong %+.2f  vLat %+.2f  stick %.2f"):format(n.dVLong, n.dVLat, n.dStick)))
            table.insert(u604, (("     lateral %+.1f / cap %.1f   roll %+.1f / cap %.1f   brake %+.1f   hold %+.1f"):format(n.dLatImp, n.dLatCap, n.dRoll, n.dRollCap, n.dBrakeImp, n.dHold)))

            if n.surf then
                table.insert(u604, (("     surface %s  profile %+.3f m  sink %.3f m  crr +%.3f  mu x%.2f/x%.2f  load %.2fx static  wear %.2f"):format(n.surf.name, n.profH or 0, n.sinkM or 0, n.surfCrrExtra or 0, n.surfMuPeakScale or 1, n.surfMuSlideScale or 1, n.loadRatio or 0, n.legWear or 0)))
            end
        elseif not n.collapsed then
            table.insert(u604, "     no contact")
        else
            table.insert(u604, "     LEG COLLAPSED")
        end
    end

    table.insert(u604, "====================================================================")
    print(table.concat(u604, "\n"))
end

function u48.GetWheelForces(a1, a2) -- Line: 1736
    local v1, v2
    local v3 = a2 or a1._dbgWheels or {}
    a1._dbgWheels = a1._dbgWheels or v3
    local v4 = a1._deploy or 1
    local _ipairs = ipairs
    local wheels = a1.wheels or {}

    for i, v in _ipairs(wheels) do
        v1 = v3[i]

        if not v1 then
            v3[i] = {}
        end

        v1.part = v.part
        v1.pos = v.dPos
        v2 = v.dPos and v.dFwd and v.dFwd * (v.dLongF or 0)
            or Vector3.new(0, 0, 0)
        v1.force = v2

        if v.gear == nil then
            v2 = v.collapsed == true
        else
            v2 = true

            if not (v4 < 0.98) then
                v2 = v.collapsed == true
            end
        end

        v1.stowed = v2
    end

    local wheels_2 = a1.wheels or {}
    local v5 = #wheels_2 + 1
    local v6 = #v3

    for i2 = v5, v6 do
        v3[i2] = nil
    end

    return v3
end

function u48.IsGrounded(a1) -- Line: 1752
    return a1._grounded == true
end

function u48.IsGearFailed(a1) -- Line: 1756
    if a1._gearFailed == true then
        return true
    end

    local _ipairs = ipairs
    local wheels = a1.wheels or {}

    for i, v in _ipairs(wheels) do
        if v.collapsed then
            return true
        end
    end

    return false
end

function u48.IsLegFailed(a1, a2) -- Line: 1764
    local _ipairs = ipairs
    local wheels = a1.wheels or {}

    for i, v in _ipairs(wheels) do
        if v.part.Name == a2 then
            return v.collapsed == true
        end
    end

    return false
end

function u48.GetWheelSurfaces(a1) -- Line: 1771
    local v1
    local _surfaceInfo = a1._surfaceInfo
    local _ipairs = ipairs
    local wheels = a1.wheels or {}

    for i, v in _ipairs(wheels) do
        v1 = _surfaceInfo[v.part.Name]

        if v1 then
            v1.grounded = v.simGrounded == true
            v1.loadRatio = v1.grounded and v.loadRatio or 0
            v1.ratedRatio = v1.grounded and v.ratedRatio or 0
            v1.legWear = v.legWear or 0
            v1.failed = v.collapsed == true
        end
    end

    return _surfaceInfo
end

function u48.GetSurfaceClass(a1, a2) -- Line: 1786
    local v1 = a1._surfaceInfo[a2]
    return v1 and v1.class or "paved"
end

function u48.OnImpact(a1, a2) -- Line: 1791
    local _impactListeners = a1._impactListeners
    table.insert(_impactListeners, a2)

    return {
        Disconnect = function() -- Line: 1795; upvalues: _impactListeners (val), a2 (val)
            local v1 = table.find(_impactListeners, a2)

            if v1 then
                table.remove(_impactListeners, v1)
            end
        end,
    }
end

function u48.GetTouchdownEvents(a1) -- Line: 1802
    local _impactQueue = a1._impactQueue

    if #_impactQueue == 0 then
        return _impactQueue
    end

    a1._impactQueue = {}

    return _impactQueue
end

function u48.GetGearTransit(a1) -- Line: 1809
    local v1 = a1._deploy or 1
    local v2 = a1._deployTarget or 1

    return if v1 ~= v2 then
        if not (v1 < v2) then "retracting" else "extending"
    else
        if not (v2 >= 1) then if not (v2 <= 0) then "down" else "up" else "down", v1, v2
end

function u48.IsGearInTransit(a1) -- Line: 1820
    return (a1._deploy or 1) ~= (a1._deployTarget or 1)
end

function u48:Destroy() -- Line: 1825
    if self.connections then
        for i, j in self.connections do
            j:Disconnect()
        end
    end

    if self.connections then
        table.clear(self.connections)
    end

    if self._suspension then
        self._suspension:Destroy()

        self._suspension = nil
    end

    if self._gearAnim then
        self._gearAnim:Destroy()

        self._gearAnim = nil
    end

    if self._gearsDetached and self.body and self.body.Parent then
        local _ipairs_2, children

        local function restore(a1) -- Line: 1846; upvalues: self (val)
            local part = a1.part

            if part.Parent then
                part.CFrame = self.body.CFrame * a1.restLocal

                if a1.was then
                    local CanCollide = a1.was.CanCollide
                    part.Anchored = false
                    part.CanCollide = CanCollide
                    local CanTouch = a1.was.CanTouch
                    local CanQuery = a1.was.CanQuery
                    part.CanTouch = CanTouch
                    part.CanQuery = CanQuery
                end

                local WeldConstraint = Instance.new("WeldConstraint")
                WeldConstraint.Part0 = self.body
                WeldConstraint.Part1 = part
                WeldConstraint.Parent = part
            end
        end

        local _ipairs = ipairs
        local gears = self.gears or {}

        for i2, v in _ipairs(gears) do
            if not v.animated then
                restore(v)

                _ipairs_2 = ipairs
                children = v.children or {}

                for i3, k in _ipairs_2(children) do
                    restore(k)
                end
            end
        end
    end

    local _ipairs_3 = ipairs
    local wheels = self.wheels or {}

    for i4, n in _ipairs_3(wheels) do
        if n.visual and n.visual.Name == "VisualLocal" then
            n.visual:Destroy()
        end
    end

    local _ipairs_4 = ipairs
    local _visualOriginals = self._visualOriginals or {}

    for i5, m in _ipairs_4(_visualOriginals) do
        if m.Parent then
            m.LocalTransparencyModifier = 0
        end
    end

    if self.wheels then
        table.clear(self.wheels)
    end
end

return u48