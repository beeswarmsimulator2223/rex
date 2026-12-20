-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.Float
-- Decompile time: 18.00 ms

local FloatShared = require(game.ReplicatedStorage.VehicleModuleScripts.QhassisV5.FloatShared)
local u7 = {}
u7.__index = u7

function u7.new() -- Line: 6; upvalues: u7 (val)
    local v1 = setmetatable(
        {},
        u7
    )
    v1.active = false
    v1.waterActivated = false
    v1._chassis = nil
    v1._body = nil
    v1._hullModel = nil
    v1._physics = nil
    v1._floatPart = nil
    v1._zoox = nil
    v1._zooy = nil
    v1._leftForce = nil
    v1._rightForce = nil
    v1._floatForce = 0
    v1._maxSwimSpeed = 25
    v1._heightOffset = 0
    v1._swimPIDL = nil
    v1._swimPIDR = nil
    v1._swimPIDRot = nil
    v1._lastSteerSign = 0
    v1._smoothedThrottle = 0
    v1._smoothedSteer = 0
    v1._swimSetpoint = 0
    v1._wasInWater = false
    v1._flapTracks = {}
    v1._flapAlpha = 0
    v1._leftRig = nil
    v1._rightRig = nil
    v1._waterSound = nil
    v1._rayParams = nil

    return v1
end

function u7.init(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: FloatShared (val)
    -- types: a1: table, a2: userdata, a3: userdata
    a1._chassis = a2
    a1._body = a3
    a1._physics = a4
    local HullStr = a2:FindFirstChild("HullStr")

    if HullStr and HullStr:IsA("StringValue") then
        local Hull = a2:FindFirstChild("Hull")

        if not Hull then
            return
        end

        local v1 = Hull:FindFirstChild(HullStr.Value)

        if not v1 then
            return
        end

        a1._hullModel = v1
        local v2 = v1:GetAttribute("FloatForce")

        if v2 and v2 ~= 0 then
            a1.active = true
            a1._floatForce = v2
            a1._maxSwimSpeed = v1:GetAttribute("WaterSpeed") or 25
            a1._heightOffset = v1:GetAttribute("FloatHeightOffset") or 0
            a1._zoox = a3:FindFirstChild("zoox")
            a1._zooy = a3:FindFirstChild("zooy")
            local Left = a3:FindFirstChild("Left")
            local v3 = a3:FindFirstChild("Right")

            if Left then
                a1._leftForce = Left:FindFirstChildWhichIsA("VectorForce")
            end

            if v3 then
                a1._rightForce = v3:FindFirstChildWhichIsA("VectorForce")
            end

            if a1._leftForce then
                a1._leftForce.Enabled = true
                a1._leftForce.Force = Vector3.new(0, 0, 0)
            end

            if a1._rightForce then
                a1._rightForce.Enabled = true
                a1._rightForce.Force = Vector3.new(0, 0, 0)
            end

            local Part = Instance.new("Part")
            Part.Name = "FloatPartFollow"
            Part.Size = Vector3.new(1, 1, 1)
            Part.Transparency = 1
            Part.CollisionGroup = "1IGNORED"
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.Anchored = true
            Part.Massless = true
            Part.Parent = a2
            v3 = Instance.new("Attachment")
            v3.Parent = Part

            if a1._zoox then
                a1._zoox.Attachment1 = v3
            end

            if a1._zooy then
                a1._zooy.Attachment1 = v3
            end

            a1._floatPart = Part
            local RoPID = require(game.ReplicatedStorage.RoPID)
            a1._swimPIDL = RoPID.new(v2 / 25, v2 / 25, 0, -v2, v2)
            a1._swimPIDR = RoPID.new(v2 / 25, v2 / 25, 0, -v2, v2)
            a1._swimPIDRot = RoPID.new(v2 / 4, v2 / 4, 0, -v2, v2)
            a1._waterSound = FloatShared.makeWaterSound(a3)
            v1 = RaycastParams.new()
            v1.ExcludeInstances = {a2}
            v1.IgnoreWater = false
            a1._rayParams = v1
            a1._flapTracks = {}

            for i, v in ipairs(a2:GetDescendants()) do
                if v:IsA("AnimationController") then
                    v1 = v:FindFirstChild("Float")

                    if v1 then
                        for i2, i3 in ipairs(v1:GetChildren()) do
                            if i3:IsA("Animation") then
                                v2 = v:LoadAnimation(i3)
                                v2.Looped = false
                                v2.Priority = Enum.AnimationPriority.Action

                                table.insert(a1._flapTracks, v2)
                            end
                        end
                    end
                end
            end
        end
    end
end

function u7:_updateFlap(a2) -- Line: 140; types: self: table, a2: number
    local Length, v1, v2

    if #self._flapTracks == 0 then
        return
    end

    local v3 = if not self.waterActivated then 0 else 1

    for i, v in ipairs(self._flapTracks) do
        if not v.IsPlaying then
            v:Play(0)
            v:AdjustSpeed(0)
        end

        Length = v.Length

        if Length > 0 then
            v2 = v4 / Length
            v1 = v5._flapAlpha + math.clamp(v3 - v5._flapAlpha, -v2, v2)
            v5._flapAlpha = math.clamp(v1, 0, 1)
            v.TimePosition = v5._flapAlpha * Length
        end
    end
end

function u7:_idleRigs() -- Line: 157; upvalues: FloatShared (val)
    FloatShared.idleSprayRig(self._leftRig)
    FloatShared.idleSprayRig(self._rightRig)
end

function u7.step(a1, a2, a3, a4)
    -- Line: 162
    -- upvalues: FloatShared (val)
    -- types: a1: table, a2: number, a3: number?, a4: number?
    if not a1.active then
        return
    end

    local _body = a1._body

    if _body and _body.Parent then
        local v1, v2, v3, v4, v5, v6
        local v7 = a4 or 0
        local CFrame_2 = _body.CFrame
        local v8, v9 = FloatShared.detectWater(_body, a1._rayParams)
        a1.waterActivated = v8

        if v8 and not a1._wasInWater then
            a1._swimSetpoint = math.clamp((CFrame_2:VectorToObjectSpace(_body.AssemblyLinearVelocity)).Z, -a1._maxSwimSpeed, a1._maxSwimSpeed)
        end

        a1._wasInWater = v8

        if a1.waterActivated and a1._floatPart and v9 then
            local Unit
            local Position = v9.Position
            v6 = CFrame_2.LookVector * Vector3.new(1, 0, 1)
            local Unit_2 = (if not (v6.Magnitude < 0.001) then v6.Unit else Vector3.new(0, 0, -1)):Cross((Vector3.new(0, 1, 0))).Unit
            local Unit_3 = (Unit_2:Cross(Unit)).Unit
            v2 = os.clock()
            v3 = (math.rad((math.sin(v2 * 0.6)) * 0.5 + 2.5)) * math.sin(v2 * 0.6)
            v4 = (math.rad((math.cos(v2 * 0.6)) * 0.5 + 2.5))
                * math.cos(v2 * 0.6 + 0.7853981633974483)
            v2 = CFrame_2:VectorToObjectSpace(_body.AssemblyLinearVelocity)
            v5 = (math.sign(v2.Z)) * math.sqrt((math.abs(v2.Z)))
                / (a1._floatForce / 1500)
            v2 = CFrame.fromMatrix(Position + Vector3.new(0, a1._heightOffset, 0), Unit_2, Unit_3, Unit)
            v1 = CFrame.Angles(v3 + v5, 0, v4)
            a1._floatPart.CFrame = v2 * v1
        end

        if a1._zoox then
            a1._zoox.Enabled = a1.waterActivated
        end

        if a1._zooy then
            a1._zooy.Enabled = a1.waterActivated
        end

        local v10 = a2 / 0.8
        v6 = a2 / 2
        a1._smoothedThrottle = a1._smoothedThrottle
            + math.clamp((a3 or 0) - a1._smoothedThrottle, -v10, v10)
        a1._smoothedSteer = a1._smoothedSteer
            + math.clamp(v7 - a1._smoothedSteer, -v6, v6)
        v6 = a2 / 0.12
        a1._ffSteer = a1._ffSteer or 0
        a1._ffSteer = a1._ffSteer + math.clamp(v7 - a1._ffSteer, -v6, v6)
        v6 = math.sign(v7)

        if v6 ~= 0 and a1._lastSteerSign ~= 0 and v6 ~= a1._lastSteerSign then
            a1._swimPIDRot._integral = 0
        end

        if v6 ~= 0 then
            a1._lastSteerSign = v6
        end

        if not a1.waterActivated then
            if a1._leftForce then
                a1._leftForce.Force = Vector3.new(0, 0, 0)
            end

            if a1._rightForce then
                a1._rightForce.Force = Vector3.new(0, 0, 0)
            end

            a1._swimSetpoint = 0
            a1:_idleRigs()
        else
            v6 = CFrame_2:VectorToObjectSpace(_body.AssemblyLinearVelocity)
            v10 = CFrame_2:VectorToObjectSpace(_body.AssemblyAngularVelocity)
            v1 = -a1._smoothedSteer
            v2 = math.max(math.abs(a1._smoothedThrottle), (math.abs(a1._smoothedSteer)))

            if not (v2 > 0.01) then
                if a1._leftForce then
                    a1._leftForce.Force = Vector3.new(0, 0, 0)
                end

                if a1._rightForce then
                    a1._rightForce.Force = Vector3.new(0, 0, 0)
                end

                a1._swimPIDL._integral = 0
                a1._swimPIDR._integral = 0
                a1._swimPIDRot._integral = 0
                a1._swimSetpoint = 0

                a1:_idleRigs()
            else
                local _maxSwimSpeed_2 = a1._maxSwimSpeed
                v4 = -math.clamp(a1._smoothedThrottle * _maxSwimSpeed_2, -_maxSwimSpeed_2, _maxSwimSpeed_2)
                v3 = math.sqrt(v6.X * v6.X + v6.Z * v6.Z)
                v4 = v4
                    * math.clamp(1 - (if not (v3 > 1) then 0 else math.abs(v6.X) / v3) * 0.9, 0.09999999999999998, 1)
                v5 = v4 - a1._swimSetpoint
                v4 = false

                if a1._swimSetpoint ~= 0 then
                    v4 = (math.sign(v5)) ~= math.sign(a1._swimSetpoint)
                end

                v3 = (if not v4 then 5 else 10) * a2
                a1._swimSetpoint = a1._swimSetpoint + math.clamp(v5, -v3, v3)
                v5 = math.clamp((a1._swimPIDRot:Calculate(v1, v10.Y, a2)) + -a1._ffSteer * a1._floatForce * 0.3, -a1._floatForce, a1._floatForce)
                v4 = a1._swimPIDL:Calculate(a1._swimSetpoint, v6.Z, a2) + v5
                v3 = a1._swimPIDR:Calculate(a1._swimSetpoint, v6.Z, a2) - v5

                if a1._leftForce then
                    a1._leftForce.Force = Vector3.new(0, 0, 1) * v4
                end

                if a1._rightForce then
                    a1._rightForce.Force = Vector3.new(0, 0, 1) * v3
                end

                local Front = if not (v4 >= 0) then
                    Enum.NormalId.Back
                else
                    Enum.NormalId.Front
                local Front_2 = if not (v3 >= 0) then
                    Enum.NormalId.Back
                else
                    Enum.NormalId.Front
                local Y_2 = v9 and v9.Position.Y
                local _leftForce = a1._leftForce and a1._leftForce.Attachment0
                local _rightForce = a1._rightForce and a1._rightForce.Attachment0

                if Y_2 and _leftForce then
                    local _leftRig = a1._leftRig or FloatShared.createSprayRig(_body, "FloatSpray")
                    a1._leftRig = _leftRig

                    FloatShared.updateSprayRig(a1._leftRig, _leftForce.WorldPosition, Y_2, CFrame_2.LookVector, v2, Front)
                end

                if Y_2 and _rightForce then
                    local _rightRig = a1._rightRig
                        or FloatShared.createSprayRig(_body, "FloatSpray")
                    a1._rightRig = _rightRig

                    FloatShared.updateSprayRig(a1._rightRig, _rightForce.WorldPosition, Y_2, CFrame_2.LookVector, v2, Front_2)
                end
            end

            if a1._physics and a1._physics._steerAO then
                a1._physics._steerAO.MaxTorque = 0
                a1._physics._steerAOTorque = 0
            end
        end

        a1:_updateFlap(a2)

        local AssemblyLinearVelocity_4 = _body.AssemblyLinearVelocity
        FloatShared.updateWaterSound(a1._waterSound, a1.waterActivated, math.clamp((math.sqrt(AssemblyLinearVelocity_4.X * AssemblyLinearVelocity_4.X + AssemblyLinearVelocity_4.Z * AssemblyLinearVelocity_4.Z)) / math.max(a1._maxSwimSpeed, 1), 0, 1), a2)
    end
end

return u7