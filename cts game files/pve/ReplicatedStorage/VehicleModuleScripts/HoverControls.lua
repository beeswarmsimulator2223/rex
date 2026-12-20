-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HoverControls
-- Decompile time: 139.50 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Pid = require(script.Pid)
local LowPassFilter = require((game:GetService("ReplicatedStorage")):WaitForChild("LowPassFilter"))
local u25 = {}
u25.__index = u25
local u26 = {
    MaxSpeed = 400,
    VerticalSpeed = 25,
    MaxTiltAngle = 12,
    SwivelAngle = 38,
    SwivelRate = 150,
    HullLeanRatio = 0.05,
    ThrustToWeight = 5,
    PitchAccel = 18,
    YawAccel = 15,
    YawSwivelAngle = 38,
    YawSwivelRate = 240,
    YawAssist = 0.5,
    FloatHeight = 7,
    FloatGain = 5,
    SlopeMaxAngle = 30,
    SlopeFadeHeight = 20,
    MaxAltAdjust = 500,
    YawRate = 60,
    YawDamp = 2,
    AngDamp = 5,
    DragLinear = 0.02,
    DragQuad = 0.0005,
    HoverYawOffset = 0,
}

local function finiteV3(a1) -- Line: 46
    local v1 = false

    if a1.X - a1.X == 0 then
        v1 = false

        if a1.Y - a1.Y == 0 then
            v1 = a1.Z - a1.Z == 0
        end
    end

    return v1
end

local function attrNum(a1, a2) -- Line: 50; upvalues: u26 (val)
    local Attribute = a1 and a1:GetAttribute(a2)
    return not (typeof(Attribute) ~= "number") and Attribute or u26[a2]
end

function u25.new() -- Line: 55; upvalues: u25 (val)
    return (setmetatable(
        {},
        u25
    ))
end

function u25.init(a1, a2, a3, a4) -- Line: 59; upvalues: u26 (val), Pid (val), LowPassFilter (val), RunService (val)
    local Motor6D, VectorForce_2, part, v1, v2
    a1.chassis = a2
    a1.primary = a2:WaitForChild("HullNode")
    a1.hullModel = a2.Hull[a2.HullStr.Value]
    a1.speedLabel = a3
    a1.altLabel = a4
    local hullModel = a1.hullModel
    local Attribute = hullModel and hullModel:GetAttribute("MaxSpeed")
    a1.maxSpeed = not (typeof(Attribute) ~= "number") and Attribute or u26.MaxSpeed
    local hullModel_2 = a1.hullModel
    local Attribute_2 = hullModel_2 and hullModel_2:GetAttribute("VerticalSpeed")
    a1.verticalSpeed = not (typeof(Attribute_2) ~= "number") and Attribute_2 or u26.VerticalSpeed
    local hullModel_3 = a1.hullModel
    local Attribute_3 = hullModel_3 and hullModel_3:GetAttribute("MaxTiltAngle")
    a1.maxAngle = math.rad(not (typeof(Attribute_3) ~= "number") and Attribute_3 or u26.MaxTiltAngle)
    local hullModel_4 = a1.hullModel
    local Attribute_4 = hullModel_4 and hullModel_4:GetAttribute("SwivelAngle")
    a1.swivelAngle = math.rad(not (typeof(Attribute_4) ~= "number") and Attribute_4 or u26.SwivelAngle)
    local hullModel_5 = a1.hullModel
    local Attribute_5 = hullModel_5 and hullModel_5:GetAttribute("SwivelRate")
    a1.swivelRate = math.rad(not (typeof(Attribute_5) ~= "number") and Attribute_5 or u26.SwivelRate)
    local hullModel_6 = a1.hullModel
    local Attribute_6 = hullModel_6 and hullModel_6:GetAttribute("YawSwivelAngle")
    a1.yawSwivelAngle = math.rad(not (typeof(Attribute_6) ~= "number") and Attribute_6 or u26.YawSwivelAngle)
    local hullModel_7 = a1.hullModel
    local Attribute_7 = hullModel_7 and hullModel_7:GetAttribute("YawRate")
    a1.yawRateMax = math.rad(not (typeof(Attribute_7) ~= "number") and Attribute_7 or u26.YawRate)
    local hullModel_8 = a1.hullModel
    local Attribute_8 = hullModel_8 and hullModel_8:GetAttribute("YawDamp")
    a1.yawDamp = not (typeof(Attribute_8) ~= "number") and Attribute_8 or u26.YawDamp
    local hullModel_9 = a1.hullModel
    local Attribute_9 = hullModel_9 and hullModel_9:GetAttribute("YawSwivelRate")
    a1.yawSwivelRate = math.rad(not (typeof(Attribute_9) ~= "number") and Attribute_9 or u26.YawSwivelRate)
    local hullModel_10 = a1.hullModel
    local Attribute_10 = hullModel_10 and hullModel_10:GetAttribute("YawAssist")
    a1.yawAssist = math.clamp(not (typeof(Attribute_10) ~= "number") and Attribute_10 or u26.YawAssist, 0, 1)
    local hullModel_11 = a1.hullModel
    local Attribute_11 = hullModel_11 and hullModel_11:GetAttribute("FloatHeight")
    a1.floatHeight = not (typeof(Attribute_11) ~= "number") and Attribute_11 or u26.FloatHeight
    local hullModel_12 = a1.hullModel
    local Attribute_12 = hullModel_12 and hullModel_12:GetAttribute("FloatGain")
    a1.floatGain = not (typeof(Attribute_12) ~= "number") and Attribute_12 or u26.FloatGain
    local hullModel_13 = a1.hullModel
    local Attribute_13 = hullModel_13 and hullModel_13:GetAttribute("SlopeMaxAngle")
    a1.slopeMaxAngle = math.rad(not (typeof(Attribute_13) ~= "number") and Attribute_13 or u26.SlopeMaxAngle)
    local hullModel_14 = a1.hullModel
    local Attribute_14 = hullModel_14 and hullModel_14:GetAttribute("SlopeFadeHeight")
    a1.slopeFadeHeight = not (typeof(Attribute_14) ~= "number") and Attribute_14
        or u26.SlopeFadeHeight
    local hullModel_15 = a1.hullModel
    local Attribute_15 = hullModel_15 and hullModel_15:GetAttribute("MaxAltAdjust")
    a1.maxAltAdjust = not (typeof(Attribute_15) ~= "number") and Attribute_15 or u26.MaxAltAdjust
    local hullModel_16 = a1.hullModel
    local Attribute_16 = hullModel_16 and hullModel_16:GetAttribute("HullLeanRatio")
    a1.hullLeanRatio = not (typeof(Attribute_16) ~= "number") and Attribute_16 or u26.HullLeanRatio
    local hullModel_17 = a1.hullModel
    local Attribute_17 = hullModel_17 and hullModel_17:GetAttribute("ThrustToWeight")
    a1.thrustToWeight = not (typeof(Attribute_17) ~= "number") and Attribute_17
        or u26.ThrustToWeight
    local hullModel_18 = a1.hullModel
    local Attribute_18 = hullModel_18 and hullModel_18:GetAttribute("PitchAccel")
    a1.pitchAccel = not (typeof(Attribute_18) ~= "number") and Attribute_18 or u26.PitchAccel
    local hullModel_19 = a1.hullModel
    local Attribute_19 = hullModel_19 and hullModel_19:GetAttribute("YawAccel")
    a1.yawAccel = not (typeof(Attribute_19) ~= "number") and Attribute_19 or u26.YawAccel
    local hullModel_20 = a1.hullModel
    local Attribute_20 = hullModel_20 and hullModel_20:GetAttribute("AngDamp")
    a1.angDamp = not (typeof(Attribute_20) ~= "number") and Attribute_20 or u26.AngDamp
    local hullModel_21 = a1.hullModel
    local Attribute_21 = hullModel_21 and hullModel_21:GetAttribute("DragLinear")
    a1.dragLinear = not (typeof(Attribute_21) ~= "number") and Attribute_21 or u26.DragLinear
    local hullModel_22 = a1.hullModel
    local Attribute_22 = hullModel_22 and hullModel_22:GetAttribute("DragQuad")
    a1.dragQuad = not (typeof(Attribute_22) ~= "number") and Attribute_22 or u26.DragQuad
    local hullModel_23 = a1.hullModel
    local Attribute_23 = hullModel_23 and hullModel_23:GetAttribute("HoverYawOffset")
    a1.yawOffset = math.rad(not (typeof(Attribute_23) ~= "number") and Attribute_23 or u26.HoverYawOffset)
    local u423 = {}
    local Propulsion = a1.hullModel:FindFirstChild("Propulsion", true)

    local function gather(a1) -- Line: 92; upvalues: u423 (val)
        for i, v in ipairs(a1:GetDescendants()) do
            if v:IsA("BasePart") then
                if v.Name == "Thruster" or v:GetAttribute("Thruster") ~= nil then
                    table.insert(u423, v)
                end
            end
        end
    end

    if Propulsion then
        gather(Propulsion)
    end

    if #u423 == 0 then
        gather(a1.hullModel)
    end

    if #u423 == 0 then
        warn("[HoverControls] no Propulsion/Thruster parts in", a1.hullModel:GetFullName(), "- using HullNode as a single virtual thruster")
        table.insert(u423, a1.primary)
    end

    local CFrame_2 = a1.primary.CFrame
    a1.thrusters = {}
    local v3 = a2

    for i, v in ipairs(u423) do
        v2 = v:FindFirstChild("ThrustVector")

        if not v2 then
            v2 = Instance.new("Attachment")
            v2.Name = "ThrustVector"
            v2.Parent = v
            v2.WorldCFrame = CFrame.fromMatrix(v.Position, CFrame_2.XVector, CFrame_2.YVector, CFrame_2.ZVector)
        end

        VectorForce_2 = Instance.new("VectorForce")
        VectorForce_2.Name = "HoverThrust"
        VectorForce_2.Attachment0 = v2
        VectorForce_2.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
        VectorForce_2.ApplyAtCenterOfMass = false
        VectorForce_2.Force = Vector3.new(0, 0, 0)
        VectorForce_2.Parent = v

        table.insert(
            a1.thrusters,
            {part = v, att = v2, attBase = v2.CFrame, vf = VectorForce_2}
        )
    end

    for i2, i3 in ipairs(a1.thrusters) do
        part = i3.part

        if part ~= a1.primary then
            v1 = {}

            for i4, j in ipairs(v3:GetDescendants()) do
                if j:IsA("WeldConstraint") or j:IsA("Weld") then
                    if j.Enabled then
                        if j.Part0 == part or j.Part1 == part then
                            j.Enabled = false
                            table.insert(v1, j)
                        end
                    end
                elseif j:IsA("Motor6D") and j.Enabled then
                    if j.Part0 == part or j.Part1 == part then
                        j.Enabled = false
                        table.insert(v1, j)
                    end
                end
            end

            if #v1 > 0 then
                part.Massless = true
                Motor6D = Instance.new("Motor6D")
                Motor6D.Name = "SwivelMotor"
                Motor6D.Part0 = a1.primary
                Motor6D.Part1 = part
                Motor6D.C0 = a1.primary.CFrame:ToObjectSpace(part.CFrame)
                Motor6D.Parent = part

                if part.AssemblyRootPart ~= a1.primary.AssemblyRootPart then
                    Motor6D:Destroy()

                    for i5, k in ipairs(v1) do
                        k.Enabled = true
                    end
                else
                    i3.motor = Motor6D
                end
            end
        end
    end

    local Attachment = Instance.new("Attachment")
    Attachment.Name = "HoverCoM"
    Attachment.Parent = a1.primary
    a1.comAtt = Attachment
    local Torque = Instance.new("Torque")
    Torque.Name = "HoverTorque"
    Torque.Attachment0 = Attachment
    Torque.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
    Torque.Torque = Vector3.new(0, 0, 0)
    Torque.Parent = a1.primary
    a1.bodyTorque = Torque
    local VectorForce = Instance.new("VectorForce")
    VectorForce.Name = "HoverDrag"
    VectorForce.Attachment0 = Attachment
    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
    VectorForce.ApplyAtCenterOfMass = true
    VectorForce.Force = Vector3.new(0, 0, 0)
    VectorForce.Parent = a1.primary
    a1.dragForce = VectorForce
    a1.pidPitch = Pid.new()
    a1.pidPitch.P = 0.35
    a1.pidPitch.I = 0.5
    a1.pidPitch.D = 0.002
    a1.pidPitch.Bounds = {Min = -1, Max = 1}
    a1.pidRoll = Pid.new()
    a1.pidRoll.P = 0.35
    a1.pidRoll.I = 0.5
    a1.pidRoll.D = 0.002
    a1.pidRoll.Bounds = {Min = -1, Max = 1}
    a1.pidYawAngle = Pid.new()
    a1.pidYawAngle.P = 5
    a1.pidYawAngle.I = 0.15
    a1.pidYawAngle.D = 0.01
    a1.pidYawAngle.Bounds = {Min = -a1.yawRateMax, Max = a1.yawRateMax}
    a1.pidYawRate = Pid.new()
    a1.pidYawRate.P = 0.15
    a1.pidYawRate.I = 1.5
    a1.pidYawRate.D = 0
    a1.pidYawRate.Bounds = {Min = -0.2, Max = 0.2}
    a1.pidThrottle = Pid.new()
    a1.pidThrottle.P = 0.2
    a1.pidThrottle.I = 0.6
    a1.pidThrottle.D = 0
    a1.pidThrottle.Bounds = {Min = -1, Max = 1}
    a1.pidAnglePitch = Pid.new()
    a1.pidAnglePitch.P = 0.5
    a1.pidAnglePitch.I = 0
    a1.pidAnglePitch.D = 0
    a1.pidVelocityPitch = Pid.new()
    a1.pidVelocityPitch.P = 0.04
    a1.pidVelocityPitch.I = 0
    a1.pidVelocityPitch.D = 0
    a1.pidVelocityPitch.Bounds = {Min = -a1.swivelAngle, Max = a1.swivelAngle}
    a1.pidAngleRoll = Pid.new()
    a1.pidAngleRoll.P = 0.5
    a1.pidAngleRoll.I = 0
    a1.pidAngleRoll.D = 0
    a1.pidVelocityRoll = Pid.new()
    a1.pidVelocityRoll.P = 0.04
    a1.pidVelocityRoll.I = 0
    a1.pidVelocityRoll.D = 0
    a1.pidVelocityRoll.Bounds = {Min = -a1.swivelAngle, Max = a1.swivelAngle}
    a1.longitudinalFilter = LowPassFilter.new(60)
    a1.lateralFilter = LowPassFilter.new(60)
    a1.yawFilter = LowPassFilter.new(40)
    a1.verticalFilter = LowPassFilter.new(80)
    a1.dragFilter = LowPassFilter.newVector3(8)
    a1.slopePitchFilter = LowPassFilter.new(40)
    a1.slopeRollFilter = LowPassFilter.new(40)
    a1.aglServoFilter = LowPassFilter.new(60)
    a1.keyLongitudinal = 0
    a1.keyLateral = 0
    a1.keyYaw = 0
    a1.keyVertical = 0
    a1.swivelPitch = 0
    a1.swivelRoll = 0
    a1.yawSwivel = 0
    a1.slopePitch = 0
    a1.slopeRoll = 0
    a1.altHoldY = nil
    a1.keyYawSteer = 0
    a1._headingLatched = false
    a1._swivelCmdPitch = 0
    a1._swivelCmdRoll = 0
    a1.accumulatedTime = 0
    a1.targetYawAngle = 0
    a1.inputThrottle = 0
    a1.inputPitch = 0
    a1.inputRoll = 0
    a1.inputYaw = 0
    a1.engineFactor = 0
    a1.soundThrottle = 0
    a1._massStamp = 0
    a1._zeroed = false
    a1.engineOn = v3:FindFirstChild("EngineOn")
    a1.enginePart = nil

    for i6, n in ipairs(a1.hullModel:GetDescendants()) do
        if n:IsA("BasePart") and n.Name == "Engine" and n:FindFirstChildWhichIsA("Sound") then
            a1.enginePart = n
            break
        end
    end

    if not a1.enginePart then
        local Engine = a1.hullModel:FindFirstChild("Engine", true)

        if Engine and Engine:IsA("BasePart") then
            a1.enginePart = Engine
        end
    end

    if a1.enginePart then
        local v4 = a1.enginePart:FindFirstChild("Engine")
        local Whir = a1.enginePart:FindFirstChild("Whir")

        if v4 and v4:IsA("Sound") then
            v4.Looped = true
            v4.Volume = 0

            v4:Play()

            if not Whir or not Whir:IsA("Sound") then
                Whir = nil
            else
                Whir.Looped = true
                Whir.Volume = 0

                Whir:Play()
            end

            a1.engineSound = {engineSound = v4, whirSound = Whir}
        end
    end

    a1.rayParams = RaycastParams.new()
    a1.rayParams.FilterType = Enum.RaycastFilterType.Exclude
    a1.rayParams.FilterDescendantsInstances = {v3}

    a1:_refreshMass()

    shared.GroundedRatio = 0
    local v5 = RunService.PostSimulation:Connect(function(a1_2) -- Line: 311; upvalues: a1 (val)
        a1:step(a1_2)
    end)

    if type(shared.chassisConns) == "table" then
        table.insert(shared.chassisConns, v5)
    end

    a1._conn = v5
end

function u25:_refreshMass() -- Line: 321
    local AssemblyMass = self.primary.AssemblyMass

    if AssemblyMass - AssemblyMass ~= 0 or AssemblyMass <= 0 then
        AssemblyMass = self.mass or 1000
        self._massStamp = os.clock() - 0.4
    elseif not (AssemblyMass > 10000000) then
        self._massStamp = os.clock()
    else
        AssemblyMass = self.mass or 1000
        self._massStamp = os.clock() - 0.4
    end

    local _bboxSize = self._bboxSize

    if not _bboxSize then
        local Size
        local v1 = self.hullModel:FindFirstChild("Bounding Box", true)

        if not v1 or not v1:IsA("BasePart") then
            local Hull = self.hullModel:FindFirstChild("Hull")
            Size = Hull and Hull:IsA("Model") and Hull:GetExtentsSize()
                or Vector3.new(10, 5, 15)
        else
            Size = v1.Size
        end

        self._bboxSize = (Vector3.new(math.clamp(Size.X, 3, 60), math.clamp(Size.Y, 3, 60), (math.clamp(Size.Z, 3, 60))))
    end

    self.mass = AssemblyMass
    self.Ipitch = AssemblyMass
        * (_bboxSize.Y * _bboxSize.Y + _bboxSize.Z * _bboxSize.Z)
        / 12
    self.Iyaw = AssemblyMass
        * (_bboxSize.X * _bboxSize.X + _bboxSize.Z * _bboxSize.Z)
        / 12
    self.Iroll = AssemblyMass
        * (_bboxSize.X * _bboxSize.X + _bboxSize.Y * _bboxSize.Y)
        / 12
end

function u25:_zeroForces() -- Line: 355
    if self._zeroed then
        return
    end

    self._zeroed = true

    for i, v in ipairs(self.thrusters) do
        if v.vf.Parent then
            v.vf.Force = Vector3.new(0, 0, 0)
        end
    end

    if self.bodyTorque.Parent then
        self.bodyTorque.Torque = Vector3.new(0, 0, 0)
    end

    if self.dragForce.Parent then
        self.dragForce.Force = Vector3.new(0, 0, 0)
    end

    if self.engineSound then
        self.engineSound.engineSound.Volume = 0

        if self.engineSound.whirSound then
            self.engineSound.whirSound.Volume = 0
        end
    end
end

function u25:_resetControllers() -- Line: 379
    self.pidPitch:ResetIntegral()
    self.pidRoll:ResetIntegral()
    self.pidYawAngle:ResetIntegral()
    self.pidYawRate:ResetIntegral()
    self.pidThrottle:ResetIntegral()

    self.accumulatedTime = 0
    self.inputThrottle = 0
    self.inputPitch = 0
    self.inputRoll = 0
    self.inputYaw = 0
    self._swivelCmdPitch = 0
    self._swivelCmdRoll = 0
    self._headingLatched = false
end

function u25:step(a2) -- Line: 395; upvalues: UserInputService (val)
    local chassis = self.chassis
    local primary = self.primary

    if primary.Parent and chassis:IsDescendantOf(workspace) then
        if chassis:GetAttribute("Dead") then
            self:_zeroForces()
            return
        end

        if primary.Anchored then
            self:_resetControllers()
            return
        end

        self._zeroed = false
        local AssemblyLinearVelocity = primary.AssemblyLinearVelocity
        local v1 = false

        if AssemblyLinearVelocity.X - AssemblyLinearVelocity.X == 0 then
            v1 = false

            if AssemblyLinearVelocity.Y - AssemblyLinearVelocity.Y == 0 then
                v1 = AssemblyLinearVelocity.Z - AssemblyLinearVelocity.Z == 0
            end
        end

        if v1 then
            local AssemblyAngularVelocity = primary.AssemblyAngularVelocity
            v1 = false

            if AssemblyAngularVelocity.X - AssemblyAngularVelocity.X == 0 then
                v1 = false

                if AssemblyAngularVelocity.Y - AssemblyAngularVelocity.Y == 0 then
                    v1 = AssemblyAngularVelocity.Z - AssemblyAngularVelocity.Z == 0
                end
            end

            if v1 then
                local Position = primary.Position
                v1 = false

                if Position.X - Position.X == 0 then
                    v1 = false

                    if Position.Y - Position.Y == 0 then
                        v1 = Position.Z - Position.Z == 0
                    end
                end

                if v1 then
                    local AssemblyLinearVelocity_2, Unit_2, Y_17, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                        v14
                    local v15 = math.min(a2, 0.06666666666666667)
                    v1 = math.clamp(1 / v15 / 60, 0.3333333333333333, 1)
                    self.pidPitch.P = v1 * 0.35
                    self.pidPitch.I = v1 * 0.5
                    self.pidRoll.P = v1 * 0.35
                    self.pidRoll.I = v1 * 0.5
                    self.pidAnglePitch.P = v1 * 0.5
                    self.pidVelocityPitch.P = v1 * 0.04
                    self.pidAngleRoll.P = v1 * 0.5
                    self.pidVelocityRoll.P = v1 * 0.04
                    self.pidYawAngle.P = v1 * 5
                    self.pidYawRate.P = v1 * 0.15
                    self.pidYawRate.I = v1 * 1.5
                    self.pidThrottle.P = v1 * 0.2
                    self.pidThrottle.I = v1 * 0.6

                    if 0.5 < os.clock() - self._massStamp then
                        self:_refreshMass()
                    end

                    local controllingdrone = _G.controllingdrone
                    local v16 = 0
                    local v17 = 0

                    if not controllingdrone then
                        if UserInputService:IsKeyDown(Enum.KeyCode.E) then
                            v16 = v16 + 1
                        end

                        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
                            v16 = v16 - 1
                        end

                        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                            v17 = v17 + 1
                        end

                        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                            v17 = v17 - 1
                        end
                    end

                    v1 = self.longitudinalFilter:Apply(not controllingdrone and tonumber(shared.throttle) or 0, v15)
                    local v18 = self.lateralFilter:Apply(v16, v15)
                    v16 = self.yawFilter:Apply(not controllingdrone and tonumber(shared.steer) or 0, v15)
                    local v19 = 1

                    if self.engineOn then
                        v19 = if not self.engineOn.Value then 0 else 1
                    end

                    local v20 = self.engineFactor < v19 and v15 / 1.5 or v15 / 1
                    self.engineFactor = self.engineFactor
                        + math.clamp(v19 - self.engineFactor, -v20, v20)
                    v20 = 1
                    local enginePart = self.enginePart

                    if enginePart and enginePart.Parent then
                        v14 = enginePart:GetAttribute("Health")
                        local Attribute = enginePart:GetAttribute("TotalHealth")

                        if typeof(v14) == "number"
                            and typeof(Attribute) == "number"
                            and Attribute > 0 then
                            v20 = math.clamp(0.35 + 0.65 * (v14 / Attribute), 0.35, 1)
                        end
                    end

                    local CFrame_2 = primary.CFrame
                    v14 = CFrame_2:VectorToObjectSpace(primary.AssemblyAngularVelocity)
                    local _workspace_2 = workspace
                    local Position_2 = primary.Position
                    local rayParams = self.rayParams
                    local v21 = _workspace_2:Raycast(Position_2, Vector3.new(0, -2000, 0), rayParams)
                    self.agl = v21 and primary.Position.Y - v21.Position.Y or nil
                    local v22 = v21 and {v21.Position.Y} or nil
                    local v23 = 0
                    local v24 = 0

                    if self.agl and self.agl < self.slopeFadeHeight and self._bboxSize then
                        v21 = CFrame_2.LookVector * Vector3.new(1, 0, 1)
                        v21 = 0.001 < v21.Magnitude and v21.Unit or Vector3.new(0, 0, -1)
                        v2 = Vector3.new(-v21.Z, 0, v21.X)
                        v3 = self._bboxSize.Z * 0.35
                        v4 = self._bboxSize.X * 0.35
                        local Position_3 = primary.Position
                        local _workspace_3 = workspace
                        v8 = Position_3 + v21 * v3
                        local rayParams_2 = self.rayParams
                        v6 = _workspace_3:Raycast(v8, Vector3.new(0, -2000, 0), rayParams_2)
                        local _workspace_4 = workspace
                        v9 = Position_3 - v21 * v3
                        local rayParams_3 = self.rayParams
                        v7 = _workspace_4:Raycast(v9, Vector3.new(0, -2000, 0), rayParams_3)
                        local _workspace_5 = workspace
                        v10 = Position_3 + v2 * v4
                        local rayParams_4 = self.rayParams
                        v21 = _workspace_5:Raycast(v10, Vector3.new(0, -2000, 0), rayParams_4)
                        local _workspace_6 = workspace
                        v10 = Position_3 - v2 * v4
                        local rayParams_5 = self.rayParams
                        v8 = _workspace_6:Raycast(v10, Vector3.new(0, -2000, 0), rayParams_5)

                        if v6 and v7 and v21 and v8 then
                            local Y = primary.Position.Y

                            local function sane(a1) -- Line: 507; upvalues: Y (val)
                                return (math.abs(a1.Position.Y - Y)) < 60
                            end

                            v9 = (math.abs(v6.Position.Y - Y)) < 60

                            if v9 then
                                v9 = (math.abs(v7.Position.Y - Y)) < 60

                                if v9 then
                                    v9 = (math.abs(v21.Position.Y - Y)) < 60

                                    if v9 then
                                        v9 = (math.abs(v8.Position.Y - Y)) < 60

                                        if v9 then
                                            self.agl = math.min(self.agl, Y - (math.max(v6.Position.Y, v7.Position.Y, v21.Position.Y, v8.Position.Y)))
                                            table.insert(v22, v6.Position.Y)
                                            table.insert(v22, v7.Position.Y)
                                            table.insert(v22, v21.Position.Y)
                                            table.insert(v22, v8.Position.Y)

                                            if not self.altHoldY then
                                                v9 = math.clamp((self.slopeFadeHeight - self.agl) / math.max(self.slopeFadeHeight - self.floatHeight, 1), 0, 1)
                                                v23 = math.clamp(math.atan((v6.Position.Y - v7.Position.Y) / (2 * v3)), -self.slopeMaxAngle, self.slopeMaxAngle)
                                                    * v9
                                                v24 = math.clamp(math.atan((v21.Position.Y - v8.Position.Y) / (2 * v4)), -self.slopeMaxAngle, self.slopeMaxAngle)
                                                    * v9
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end

                    self.slopePitch = self.slopePitchFilter:Apply(v23, v15)
                    self.slopeRoll = self.slopeRollFilter:Apply(v24, v15)

                    if not v22 then
                        self.aglServo = nil
                    else
                        v2 = (-1 / 0)
                        v3 = (-1 / 0)

                        for i, v in ipairs(v22) do
                            if v2 < v then
                                v3 = v2
                                v2 = v
                            elseif v3 < v then
                                v3 = v
                            end
                        end

                        self.aglServo = self.aglServoFilter:Apply(primary.Position.Y - (#v22 >= 3 and v3 or v2), v15)
                    end

                    local Y_14 = primary.Position.Y
                    v22 = self.aglServo and Y_14 - self.aglServo or nil

                    if v17 > 0 then
                        if not self.altHoldY then
                            self.altHoldY = Y_14
                        end

                        v2 = v22 and v22 + self.floatHeight + self.maxAltAdjust or (1 / 0)
                        self.altHoldY = math.min(self.altHoldY + self.verticalSpeed * v15, v2)
                    elseif v17 < 0 and self.altHoldY then
                        self.altHoldY = self.altHoldY - self.verticalSpeed * v15
                    end

                    if self.altHoldY and v22 and self.altHoldY <= v22 + self.floatHeight then
                        self.altHoldY = nil
                    end

                    self.accumulatedTime = self.accumulatedTime + v15
                    local v25 = self

                    while 0.016666666666666666 <= v25.accumulatedTime do
                        v25.accumulatedTime = v25.accumulatedTime - 0.016666666666666666
                        v25.keyLongitudinal = v1
                        v25.keyLateral = v18
                        v25.keyYawSteer = v16
                        AssemblyLinearVelocity_2 = primary.AssemblyLinearVelocity
                        v22 = Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z)
                        v17 = CFrame_2.LookVector * Vector3.new(1, 0, 1)
                        Unit_2 = if not (0.001 < v17.Magnitude) then
                            CFrame_2.LookVector
                        else
                            v17.Unit
                        v2 = Vector3.new(-Unit_2.Z, 0, Unit_2.X)
                        v3 = v22:Dot(Unit_2)
                        v17 = v22:Dot(v2)
                        v2 = math.asin((math.clamp(CFrame_2.LookVector.Y, -1, 1)))
                        v22 = math.asin((math.clamp(CFrame_2.RightVector.Y, -1, 1)))
                        v4 = -v25.pidVelocityPitch:Calculate(v3 - v25.keyLongitudinal * v25.maxSpeed, 0.016666666666666666)
                        v3 = -v25.pidVelocityRoll:Calculate(v17 - v25.keyLateral * v25.maxSpeed, 0.016666666666666666)
                        v4 = math.clamp(v4, -v25.swivelAngle, v25.swivelAngle)
                        v3 = math.clamp(v3, -v25.swivelAngle, v25.swivelAngle)
                        v17 = math.sin(v4)
                        v5 = math.sin(v3)
                        v6 = math.sin(v25.swivelAngle)
                        v7 = math.sqrt(v17 * v17 + v5 * v5)

                        if v6 < v7 then
                            v8 = v6 / v7
                            v4 = math.asin((math.clamp(v17 * v8, -1, 1)))
                            v3 = math.asin((math.clamp(v5 * v8, -1, 1)))
                        end

                        v7 = (math.clamp(v4 * v25.hullLeanRatio, -v25.maxAngle, v25.maxAngle))
                            + v25.slopePitch
                        v6 = (math.clamp(v3 * v25.hullLeanRatio, -v25.maxAngle, v25.maxAngle))
                            + v25.slopeRoll
                        v25._swivelCmdPitch = math.clamp(v4 - v2, -v25.swivelAngle, v25.swivelAngle)
                        v25._swivelCmdRoll = math.clamp(v3 - v22, -v25.swivelAngle, v25.swivelAngle)
                        v5 = math.clamp(v25.pidAnglePitch:Calculate(v2 - v7, 0.016666666666666666) * 8, -1.8, 1.8)
                        v7 = math.clamp(v25.pidAngleRoll:Calculate(v22 - v6, 0.016666666666666666) * 8, -1.8, 1.8)
                        v25.inputPitch = math.clamp(v25.pidPitch:Calculate(v14.X - v5, 0.016666666666666666), -1, 1)
                        v25.inputRoll = math.clamp(v25.pidRoll:Calculate(v14.Z - v7, 0.016666666666666666), -1, 1)
                        _, v9 = CFrame_2:ToEulerAnglesYXZ()

                        if not (0.05 < (math.abs(v25.keyYawSteer))) then
                            if not v25._headingLatched then
                                v25._headingLatched = true
                                v25.targetYawAngle = v9

                                v25.pidYawAngle:ResetIntegral()
                            end

                            v8 = (v25.targetYawAngle - v9) % 6.283185307179586

                            if v8 > 3.141592653589793 then
                                v8 = v8 - 6.283185307179586
                            end

                            v10 = math.clamp(v25.pidYawAngle:Calculate(-v8, 0.016666666666666666), -v25.yawRateMax, v25.yawRateMax)
                        else
                            v10 = -v25.keyYawSteer * v25.yawRateMax
                            v25._headingLatched = false
                        end

                        v25.inputYaw = v25.pidYawRate:Calculate(v14.Y - v10, 0.016666666666666666)
                        Y_17 = CFrame_2.UpVector.Y

                        if Y_17 == 0 then
                            Y_17 = 0.001
                        end

                        v9 = 0

                        if v25.altHoldY then
                            v9 = math.clamp((v25.altHoldY - primary.Position.Y) * v25.floatGain, -v25.verticalSpeed, v25.verticalSpeed)

                            if v25.aglServo and v25.aglServo < v25.floatHeight then
                                v9 = math.max(v9, (math.clamp((v25.floatHeight - v25.aglServo) * v25.floatGain, -v25.verticalSpeed, v25.verticalSpeed)))
                            end
                        elseif v25.aglServo then
                            v9 = math.clamp((v25.floatHeight - v25.aglServo) * v25.floatGain, -v25.verticalSpeed, v25.verticalSpeed)
                        end

                        if v25.agl and v25.agl < v25.floatHeight * 0.6 then
                            v9 = math.max(v9, (math.min((v25.floatHeight - v25.agl) * v25.floatGain * 1.5, v25.verticalSpeed)))
                        end

                        v25.inputThrottle = math.clamp((v25.pidThrottle:Calculate(AssemblyLinearVelocity_2.Y - v9, 0.016666666666666666)) * math.sign(Y_17), 0, 1)
                    end

                    v16 = v25.swivelRate * v15
                    v25.swivelPitch = v25.swivelPitch
                        + math.clamp(v25._swivelCmdPitch - v25.swivelPitch, -v16, v16)
                    v25.swivelRoll = v25.swivelRoll
                        + math.clamp(v25._swivelCmdRoll - v25.swivelRoll, -v16, v16)
                    v16 = CFrame.fromEulerAnglesXYZ(v25.swivelPitch, 0, v25.swivelRoll)
                    local Gravity = workspace.Gravity
                    v18 = v25.engineFactor * v20
                    v20 = v25.mass * Gravity * v25.thrustToWeight
                    local att = v25.thrusters[1] and v25.thrusters[1].att
                    local Y_18 = att and att.Parent and att.WorldCFrame.YVector.Y
                        or CFrame_2.UpVector.Y
                    v3 = math.min(v25.inputThrottle / (math.max(Y_18, 0.5)), 1) * v20
                        * v18

                    if v3 - v3 ~= 0 then
                        v3 = 0
                    end

                    v2 = Vector3.new(v25.inputPitch * v25.Ipitch * v25.pitchAccel, v25.inputYaw * v25.Iyaw * v25.yawAccel, v25.inputRoll * v25.Iroll * v25.pitchAccel)
                        * v18
                        + Vector3.new(-v14.X * v25.Ipitch * v25.angDamp, -v14.Y * v25.Iyaw * v25.yawDamp, -v14.Z * v25.Iroll * v25.angDamp)
                    v4 = CFrame_2:PointToObjectSpace(primary.AssemblyCenterOfMass)
                    v5 = 0
                    v6 = 0
                    v7 = 0

                    for i2, i3 in ipairs(v25.thrusters) do
                        if not i3.att.Parent then
                            i3._rx = nil
                            i3._rz = nil
                            i3._f = nil
                        else
                            v11 = CFrame_2:PointToObjectSpace(i3.att.WorldPosition)
                            v12 = v11.X - v4.X
                            v13 = v11.Z - v4.Z
                            i3._rx = v12
                            i3._rz = v13
                            v5 = v5 + i3._rx
                            v6 = v6 + i3._rz
                            v7 = v7 + 1
                        end
                    end

                    v8 = 0
                    v9 = 0
                    v10 = 0

                    if v7 > 0 then
                        local v26, v27, v28
                        local v29 = v5 / v7
                        local v30 = v6 / v7
                        v11 = 0
                        v12 = 0

                        for i4, j in ipairs(v25.thrusters) do
                            if j._rx then
                                v11 = v11 + (j._rx - v29) ^ 2
                                v12 = v12 + (j._rz - v30) ^ 2
                            end
                        end

                        v4 = v3 / v7
                        v13 = v20 * v18 / v7
                        local v31 = v20 * 0.02 < v3
                            and v12 > 0.25 and (-v2.X - v3 * v30) / v12
                            or 0
                        v12 = v26 and v11 > 0.25 and (v2.Z - v3 * v29) / v11 or 0
                        v11 = 0

                        for i5, k in ipairs(v25.thrusters) do
                            if k._rx then
                                v27 = math.clamp(v4 + v31 * (k._rz - v30) + v12 * (k._rx - v29), 0, v13)
                                v28 = not (v27 - v27 ~= 0) and v27 or v4
                                k._f = v28
                                v11 = v11
                                    + (math.sqrt(k._rx ^ 2 + k._rz ^ 2)) * k._f
                            end
                        end

                        v31 = v2.Y * (1 - v25.yawAssist)
                        v13 = 0

                        if v26 and v11 > 1 then
                            v13 = math.asin((math.clamp(-v31 / v11, -math.sin(v25.yawSwivelAngle), (math.sin(v25.yawSwivelAngle)))))
                        end

                        v31 = v25.yawSwivelRate * v15
                        v25.yawSwivel = v25.yawSwivel
                            + math.clamp(v13 - v25.yawSwivel, -v31, v31)
                        v31 = math.sin(v25.yawSwivel)

                        for i6, n in ipairs(v25.thrusters) do
                            if not n._rx then
                                if n.vf.Parent then
                                    n.vf.Force = Vector3.new(0, 0, 0)
                                end
                            elseif n._f then
                                n.vf.Force = Vector3.new(0, n._f, 0)
                                v8 = v8 - n._rz * n._f
                                v10 = v10 + n._rx * n._f
                                v26 = math.sqrt(n._rx ^ 2 + n._rz ^ 2)
                                v9 = v9 - v26 * n._f * v31
                                v13 = v16

                                if v26 > 0.5 then
                                    v13 = CFrame.fromAxisAngle(Vector3.new(n._rx / v26, 0, n._rz / v26), v25.yawSwivel)
                                        * v16
                                end

                                if not n.motor then
                                    if n.att.Parent then
                                        n.att.CFrame = n.attBase * v13
                                    end
                                elseif n.motor.Parent then
                                    n.motor.Transform = v13
                                elseif n.att.Parent then
                                    n.att.CFrame = n.attBase * v13
                                end
                            elseif n.vf.Parent then
                                n.vf.Force = Vector3.new(0, 0, 0)
                            end
                        end
                    end

                    v7 = (Vector3.new(v2.X - v8, v2.Y - v9, v2.Z - v10))
                        + Vector3.new(-v14.X * v25.Ipitch * 0.5, -v14.Y * v25.Iyaw * 0.8, -v14.Z * v25.Iroll * 0.5)

                    if v7.X - v7.X ~= 0
                        or v7.Y - v7.Y ~= 0
                        or v7.Z - v7.Z ~= 0 then
                        v7 = Vector3.new(0, 0, 0)
                    end

                    v25.bodyTorque.Torque = Vector3.new(math.clamp(v7.X, -v25.Ipitch * 100, v25.Ipitch * 100), math.clamp(v7.Y, -v25.Iyaw * 100, v25.Iyaw * 100), (math.clamp(v7.Z, -v25.Iroll * 100, v25.Iroll * 100)))
                    v10 = primary.AssemblyLinearVelocity
                    v8 = v25.dragFilter:ApplyVector3(-(v10 * v25.dragLinear + v10 * v10.Magnitude * v25.dragQuad) * v25.mass, v15)

                    if v8.X ~= v8.X then
                        v25.dragForce.Force = Vector3.new(0, 0, 0)
                        v25.dragFilter:Reset((Vector3.new(0, 0, 0)))
                    else
                        v9 = v25.mass * Gravity * 3

                        if v9 < v8.Magnitude then
                            v8 = v8.Unit * v9
                        end

                        v25.dragForce.Force = v8
                    end

                    shared.GroundedRatio = 0

                    if v25.engineSound then
                        v25.soundThrottle = v25.soundThrottle
                            + math.clamp(v25.engineFactor * (0.35 + 0.65 * v25.inputThrottle) - v25.soundThrottle, -v15 * 2, v15 * 2)
                        v8 = v25.engineSound.engineSound
                        v8.Volume = 0.55 * v25.soundThrottle
                        v8.PlaybackSpeed = 0.7 + 0.75 * v25.soundThrottle
                        v8 = v25.engineSound.whirSound

                        if v8 then
                            v8.Volume = 0.35 * v25.soundThrottle
                            v8.PlaybackSpeed = 0.8 + 0.6 * v25.soundThrottle
                        end
                    end

                    if v25.speedLabel and v25.speedLabel.Parent then
                        v7 = Vector3.new(v10.X, 0, v10.Z)
                        v6 = CFrame_2.LookVector * Vector3.new(1, 0, 1)
                        v5 = 0.001 < v6.Magnitude and v7:Dot(v6.Unit) or 0
                        v7 = if not shared.metric then "MPH: " else "KPH: "
                        v6 = if not shared.metric then 1.61 else 1
                        v25.speedLabel.Text = v7 .. tostring((math.floor(v5 / v6 + 0.5)))
                    end

                    if v25.altLabel and v25.altLabel.Parent then
                        if v25.agl then
                            v25.altLabel.Text = "ALT: " .. tostring((math.floor(v25.agl + 0.5)))
                            return
                        end

                        v25.altLabel.Text = "ALT: ---"
                    end

                    return
                end
            end
        end

        self:_zeroForces()

        self._zeroed = false
        self:_resetControllers()
    end
end

return u25