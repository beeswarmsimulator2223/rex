-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisControls.Drive
-- Decompile time: 38.01 ms

local v1 = {}
local TweenService = game:GetService("TweenService")

function v1.init(a1) -- Line: 5; upvalues: TweenService (val)
    a1.gearChange = Instance.new("IntValue")
    local v1 = a1.gearChange.Changed:Connect(function(a1_2) -- Line: 7; upvalues: a1 (val), TweenService (upval)
        if a1.whineSound then
            a1.whineSound.FlangeSoundEffect.Depth = 0.6
            TweenService:Create(
                a1.whineSound.FlangeSoundEffect,
                TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0),
                {Depth = 0}
            ):Play()
        end
    end)

    table.insert(shared.chassisConns, v1)

    function a1.brakeState() -- Line: 15; upvalues: a1 (val)
        if 3 < a1.speedKeepSign and shared.throttle < 0 then
            return true
        end

        if a1.speedKeepSign < -3 and 0 < shared.throttle then
            return true
        end

        if shared.throttle == 0 then
            if 0 < a1.targetSpd.Value and a1.rotCombined + a1.targetSpd.Value < -5 then
                return true
            end

            if a1.targetSpd.Value < 0 and 5 < a1.rotCombined + a1.targetSpd.Value then
                return true
            end
        end

        return false
    end

    function a1.setWheelAO(a1_2) -- Line: 23; upvalues: a1 (val)
        local AlignOrientation = a1_2:FindFirstChildWhichIsA("AlignOrientation")

        if not AlignOrientation then
            return
        end

        local repairing = true

        if a1.chassis:GetAttribute("Dead") ~= true then
            repairing = shared.repairing

            if not repairing then
                repairing = a1.plr.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel")

                if not repairing then
                    repairing = true

                    if shared.driverMult ~= 0 then
                        repairing = true

                        if shared.engineMult ~= 0 then
                            repairing = true

                            if shared.transMult ~= 0 then
                                repairing = true

                                if shared.leftTrackDestroyedMult ~= 0 then
                                    repairing = shared.rightTrackDestroyedMult == 0
                                end
                            end
                        end
                    end
                end
            end
        end

        if AlignOrientation then
            if repairing then
                AlignOrientation.Enabled = false
                return
            end

            AlignOrientation.Enabled = true
        end
    end

    function a1.rotSpeed() -- Line: 36; upvalues: a1 (val), TweenService (upval)
        local v1 = a1.DopplerEffect:calculateFactorForPart(a1.hullNode)
        local Left = a1.chassis.WheelsFolder:FindFirstChild("Left")
        local Right = a1.chassis.WheelsFolder:FindFirstChild("Right")

        if Left and Right then
            local v2
            a1.rotLeft = Left.Wheel.CFrame:vectorToObjectSpace(Left.Wheel.AssemblyAngularVelocity).X
                * a1.WheelRadius
            a1.rotRight = Right.Wheel.CFrame:vectorToObjectSpace(Right.Wheel.AssemblyAngularVelocity).X
                * a1.WheelRadius
            local _next = next
            local Children, Children_2 = Left:GetChildren()

            for k, v in _next, Children, Children_2 do
                a1.setWheelAO(v)
            end

            local _next_2 = next
            local Children_3, Children_4 = Right:GetChildren()

            for k2, i in _next_2, Children_3, Children_4 do
                a1.setWheelAO(i)
            end

            a1.rotCombined = (a1.rotLeft + a1.rotRight) / 2
            a1.rotCombinedAbs = ((math.abs(a1.rotLeft)) + math.abs(a1.rotRight)) / 2
            a1.speed = a1.hullNode.AssemblyLinearVelocity.Magnitude
            a1.speedKeepSign = -a1.hullNode.CFrame:vectorToObjectSpace(a1.hullNode.AssemblyLinearVelocity).Z
            a1.trackSoundSlow.Pitch = a1.rotCombinedAbs ^ 0.5 / 3
            a1.trackSoundFast.Pitch = a1.rotCombinedAbs ^ 0.5 / 6
            a1.trackSoundSlow.Volume = math.clamp(1.2 - a1.rotCombinedAbs ^ 3 / 3000, 0, 1.2)
                * 2
            a1.trackSoundFast.Volume = math.clamp(a1.rotCombinedAbs ^ 3 / 3000, 0, 1.2) * 3

            if a1.neutralGear then
                a1.engineTargetPitch = a1.idlePitch
                v2 = 0.8
            else
                if not (a1.rotCombined < 0) then
                    a1.engineTargetPitch = math.clamp(a1.rotCombinedAbs / a1.reverseGears[1] / a1.divFactor * a1.gearFR + a1.idlePitch, 0, 1 / a1.divFactor + a1.idlePitch)
                else
                    a1.engineTargetPitch = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] / a1.divFactor * a1.gearFR + a1.idlePitch, 0, 1 / a1.divFactor + a1.idlePitch)
                end

                v2 = 0.1
            end

            a1.engineTargetPitch = a1.engineTargetPitch * v1
            a1.whirSound.Pitch = a1.engineTargetPitch * 1.2

            if a1.neutralGear then
                TweenService:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {HighGain = -5}
                ):Play()

                TweenService:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {LowGain = -3}
                ):Play()

                TweenService:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {MidGain = -2}
                ):Play()

                TweenService:Create(
                    a1.engineSound,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {RollOffMinDistance = 30}
                ):Play()

                a1.distortionTarget = 0

                for k3, j in next, a1.exhaustParticles do
                    k3.Rate = j[1]
                    k3.Lifetime = j[2]
                end
            else
                local new, v3

                if shared.throttle ~= 0 then
                    if not a1.brakeState() then
                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = 2}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = 5}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = 0}
                        ):Play()

                        TweenService:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 250}
                        ):Play()

                        a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                        for k4, k5 in next, a1.exhaustParticles do
                            k4.Rate = k5[1] * 2
                            new = NumberRange.new
                            v3 = k5[2].Min * 2
                            k4.Lifetime = new(v3, k5[2].Max * 2)
                        end
                    else
                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = -5}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = -3}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = -2}
                        ):Play()

                        TweenService:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 30}
                        ):Play()

                        a1.distortionTarget = 0

                        for k6, n in next, a1.exhaustParticles do
                            k6.Rate = n[1]
                            k6.Lifetime = n[2]
                        end
                    end
                elseif shared.steer ~= 0 then
                    if not a1.brakeState() then
                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = 2}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = 5}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = 0}
                        ):Play()

                        TweenService:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 250}
                        ):Play()

                        a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                        for k7, m in next, a1.exhaustParticles do
                            k7.Rate = m[1] * 2
                            new = NumberRange.new
                            v3 = m[2].Min * 2
                            k7.Lifetime = new(v3, m[2].Max * 2)
                        end
                    else
                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = -5}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = -3}
                        ):Play()

                        TweenService:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = -2}
                        ):Play()

                        TweenService:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 30}
                        ):Play()

                        a1.distortionTarget = 0

                        for k8, i5 in next, a1.exhaustParticles do
                            k8.Rate = i5[1]
                            k8.Lifetime = i5[2]
                        end
                    end
                elseif a1.targetSpd.Value == 0 then
                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = -5}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = -3}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = -2}
                    ):Play()

                    TweenService:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 30}
                    ):Play()

                    a1.distortionTarget = 0

                    for k9, i6 in next, a1.exhaustParticles do
                        k9.Rate = i6[1]
                        k9.Lifetime = i6[2]
                    end
                elseif not a1.brakeState() then
                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = 2}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = 5}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = 0}
                    ):Play()

                    TweenService:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 250}
                    ):Play()

                    a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                    for k10, i7 in next, a1.exhaustParticles do
                        k10.Rate = i7[1] * 2
                        new = NumberRange.new
                        v3 = i7[2].Min * 2
                        k10.Lifetime = new(v3, i7[2].Max * 2)
                    end
                else
                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = -5}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = -3}
                    ):Play()

                    TweenService:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = -2}
                    ):Play()

                    TweenService:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 30}
                    ):Play()

                    a1.distortionTarget = 0

                    for k11, i8 in next, a1.exhaustParticles do
                        k11.Rate = i8[1]
                        k11.Lifetime = i8[2]
                    end
                end
            end

            TweenService:Create(
                a1.engineSound,
                TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Pitch = a1.engineTargetPitch}
            ):Play()

            TweenService:Create(
                a1.distortion,
                TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Level = a1.distortionTarget}
            ):Play()

            if a1.whineSound then
                local v4 = a1.whineOrigPitch
                    + a1.rotCombinedAbs / (20 * a1.whineSound:GetAttribute("DivFactor"))
                a1.whineSound.Pitch = v4 * v1
            end

            return a1.rotLeft, a1.rotRight, a1.rotCombined, a1.rotCombinedAbs, a1.speed
        end
    end

    function a1.shouldReverseOrForward() -- Line: 98; upvalues: a1 (val)
        if shared.throttle == 0 and a1.targetSpd.Value ~= 0 then
            if a1.targetSpd.Value < 0 then
                return "forward"
            end

            return "reverse"
        end

        if 0 < shared.throttle and -3 < a1.speedKeepSign then
            return "forward"
        end

        if 3 <= a1.speedKeepSign then
            return "forward"
        end

        if shared.throttle < 0 and a1.speedKeepSign < 3 then
            return "reverse"
        end

        if a1.speedKeepSign <= -3 then
            return "reverse"
        end

        return false
    end

    v1 = {}
    local Left = a1.chassis.WheelsFolder:FindFirstChild("Left")
    local Right = a1.chassis.WheelsFolder:FindFirstChild("Right")

    if Left and Right then
        local _next = next
        local Children, Children_2 = Left:GetChildren()

        for k, v in _next, Children, Children_2 do
            if v:IsA("Part") then
                table.insert(v1, v)
            end
        end

        local _next_2 = next
        local Children_3, Children_4 = Right:GetChildren()

        for k2, i in _next_2, Children_3, Children_4 do
            if i:IsA("Part") then
                table.insert(v1, i)
            end
        end
    end

    if v1[1] and v1[1].CustomPhysicalProperties and v1[1].CustomPhysicalProperties.Friction then end

    function a1.DriveHinges(a1_2, a2, a3, a4) -- Line: 135; upvalues: a1 (val)
        local _next_2, leftTrackDestroyedMult, v1, v2, v3, v4, v5, v6

        if a1.revSteerLocked then
            a2 = -a2
        end

        local v7 = a1.hullNode.CFrame:VectorToObjectSpace(a1.hullNode.AssemblyLinearVelocity)
        local v8 = a1.hullNode.CFrame:VectorToObjectSpace(a1.hullNode.AssemblyAngularVelocity)
        local v9 = math.abs(a1.rotCombined)
        local v10 = math.abs(a1.speedKeepSign)
        local v11 = 0

        if v9 > 0.5 then
            v11 = math.abs(v9 - v10) / v9
        end

        v10 = math.abs(v7.X)
        v9 = math.abs(v7.Z)
        local v12 = 0
        local v13 = math.sqrt(v10 ^ 2 + v9 ^ 2)

        if v13 > 1 then
            v12 = v10 / v13

            if v9 > 10 then
                v12 = v12 * math.clamp(v9 / 20, 1, 2)
            end
        end

        v13 = math.sqrt(v11 ^ 2 + v12 ^ 2)
        v11 = if v13 < 0.15 then
            math.clamp(v13 * 0.5 + 1, 1, 1.075)
        else
            if not (v13 < 0.3) then
                math.clamp(0.7 - (v13 - 0.3) * 0.3, 0.4, 0.7)
            else
                1.075 - (v13 - 0.15) * 2

        if v12 > 0.2 then
            v11 = v11 * math.clamp(1 - v12 * 0.5, 0.5, 1)
        end

        if a1.floaty then
            v12 = a1.hullModel:GetAttribute("WaterSpeed")
            v11 = -shared.steer * 1

            if shared.steer == 0 then
                v11 = 0
            end

            if a1.waterActivated then
                if a1.prevSteer ~= shared.steer then
                    a1.swimPIDRotation._integral = 0
                end

                a1.prevSteer = shared.steer
            end

            if not a1.waterActivated then
                a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 0)
                a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 0)
                a1.swimPIDL._integral = 0
                a1.swimPIDR._integral = 0
                a1.swimPIDRotation._integral = 0
            elseif a1_2 ~= 0 then
                v10 = math.clamp(math.sign(a1_2) * 25, -v12, v12)
                v9 = math.clamp(math.sign(a1_2) * 25, -v12, v12)
                v1 = a1.swimPIDRotation:Calculate(v11, v8.Y, a3)
                a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                    * (a1.swimPIDL:Calculate(v10, v7.Z, a3) + v1)
                a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                    * (a1.swimPIDR:Calculate(v9, v7.Z, a3) - v1)
            elseif shared.steer == 0 then
                a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 0)
                a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 0)
                a1.swimPIDL._integral = 0
                a1.swimPIDR._integral = 0
                a1.swimPIDRotation._integral = 0
            else
                v10 = math.clamp(math.sign(a1_2) * 25, -v12, v12)
                v9 = math.clamp(math.sign(a1_2) * 25, -v12, v12)
                v1 = a1.swimPIDRotation:Calculate(v11, v8.Y, a3)
                a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                    * (a1.swimPIDL:Calculate(v10, v7.Z, a3) + v1)
                a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                    * (a1.swimPIDR:Calculate(v9, v7.Z, a3) - v1)
            end
        end

        _, v2 = a1.hullNode.CFrame:ToObjectSpace(a1.gyroBrickHz.BodyGyro.CFrame):ToOrientation()
        local v14 = a1.shouldReverseOrForward()
        v1 = not a1.brakeState() and shared.steer ~= 0
        local repairing = true

        if a1.chassis:GetAttribute("Dead") ~= true then
            repairing = shared.repairing
                or a1.plr.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel")
        end

        local neutralGear = a1.neutralGear and not a1.brakeState() and shared.steer == 0
        local v15 = true

        if shared.driverMult ~= 0 then
            v15 = true

            if shared.engineMult ~= 0 then
                v15 = true

                if shared.transMult ~= 0 then
                    v15 = a1.chassis:GetAttribute("Dead") == true
                end
            end
        end

        if not a1.hullAimMode or repairing or not a1.trueHullAim then
            a1.turnStartTime = tick()
        else
            local v16
            local v17 = shared.leftTrackDestroyedMult + shared.rightTrackDestroyedMult
            a1.alignO.Responsiveness = 30 * (v17 / 2) ^ 2
            a1.alignO.Enabled = not not (0 < v17 * shared.engineMult * shared.transMult)
            a1.alignO.MaxTorque = 50000000

            if not ((math.abs(v2)) <= 0.01) then
                v16 = (math.min((tick()) - a1.turnStartTime, 1)) * a1.TurnSpeed
            else
                v16 = 0.1
                a1.turnStartTime = tick()
            end

            a1.alignO.MaxAngularVelocity = (math.max(v16, 0.1)) * (v17 / 2) ^ 2
            a1.alignO.CFrame = a1.hullNode.CFrame
                * CFrame.Angles(0, 1.5707963267948966 + math.clamp(v2, -0.5, 0.5), 0)
        end

        local _next = next
        local hingeTbl = a1.hingeTbl
        local v18 = nil
        local v19, v20 = a1_2, a4

        for k, v in _next, hingeTbl, v18 do
            leftTrackDestroyedMult = not (k ~= 1) and shared.leftTrackDestroyedMult
                or shared.rightTrackDestroyedMult
            v3 = if k ~= 1 then -1 else 1
            _next_2 = next
            v4 = nil

            for k2, i in _next_2, v, v4 do
                if v14 == "forward" or v14 == "reverse" then
                    v6 = a1.Torque * v20
                    i.MotorMaxTorque = v6 * shared.DestroTorque
                    v6 = a1.Acceleration * v20
                    i.MotorMaxAngularAcceleration = v6 + a1.accelMult
                end

                if v1 then
                    i.MotorMaxTorque = 500000 * shared.DestroTorque
                    i.MotorMaxAngularAcceleration = 50 / a1.WheelRadius
                end

                if not a1.hullAimMode or repairing or not a1.trueHullAim then
                    if shared.steer ~= 0 and shared.throttle == 0 and a1.speed < 6 then
                        v19 = 0
                    end

                    if a1.neutralSteer then
                        v6 = v19 / a1.WheelRadius
                        i.AngularVelocity = v6 + a2 * v3
                    elseif k ~= 1 then
                        if not a1.revSteerLocked then
                            v6 = math.min(v19 / a1.WheelRadius - math.min(a2, 0) * 2, 0)
                            i.AngularVelocity = v6 - math.max(a2, 0) * 2
                        else
                            v6 = math.max(v19 / a1.WheelRadius - math.max(a2, 0) * 2, 0)
                            i.AngularVelocity = v6 - math.min(a2, 0) * 2
                        end
                    elseif not a1.revSteerLocked then
                        v6 = math.min(v19 / a1.WheelRadius + math.max(a2, 0) * 2, 0)
                        i.AngularVelocity = v6 + math.min(a2, 0) * 2
                    else
                        v6 = math.max(v19 / a1.WheelRadius + math.min(a2, 0) * 2, 0)
                        i.AngularVelocity = v6 + math.max(a2, 0) * 2
                    end

                    if not a1.brakeState() then
                        if leftTrackDestroyedMult == 0 or repairing then
                            i.AngularVelocity = 0
                            i.MotorMaxTorque = 500000
                            i.MotorMaxAngularAcceleration = 50 / a1.WheelRadius
                        end
                    elseif shared.steer * v3 <= 0 or leftTrackDestroyedMult == 0 or repairing then
                        i.AngularVelocity = 0
                        i.MotorMaxTorque = 500000
                        i.MotorMaxAngularAcceleration = 50 / a1.WheelRadius
                    end
                else
                    v5 = v19 / a1.WheelRadius + a2 * v3
                    v6 = a1.brakeState() and 500000 * shared.DestroTorque
                        or a1.Torque * v20 * shared.DestroTorque
                    i.MotorMaxTorque = v6
                    v6 = a1.brakeState() and 50 / a1.WheelRadius
                        or a1.Acceleration * v20 + a1.accelMult
                    i.MotorMaxAngularAcceleration = v6
                    v6 = if leftTrackDestroyedMult ~= 0 then v5 else 0
                    i.AngularVelocity = v6
                end

                if neutralGear then
                    i.MotorMaxAngularAcceleration = 2 / a1.WheelRadius
                    i.AngularVelocity = 0
                end

                if v15 then
                    i.MotorMaxAngularAcceleration = 20 / a1.WheelRadius
                    i.MotorMaxTorque = 500000
                    i.AngularVelocity = 0
                end
            end
        end
    end

    function a1.decideGearForward(a1_2, a2) -- Line: 305; upvalues: a1 (val)
        local v1 = -a2

        if a1.forwardGears[a1.currentForwardGear] * 0.7 < v1 then
            a1.forwardGearTimeCounter = a1.forwardGearTimeCounter + a1_2
        else
            if a1.currentForwardGear ~= 1 then
                if -a2
                    < tonumber(a1.forwardGears[(math.clamp(a1.currentForwardGear - 1, 1, 999))] * 0.3) then
                    a1.currentForwardGear = math.clamp(a1.currentForwardGear - 1, 1, (math.clamp(math.floor(#a1.forwardGears * shared.transMult + 0.5), 1, 999)))
                    a1.neutralGear = true
                end
            end

            a1.forwardGearTimeCounter = 0
        end

        if 2 <= a1.forwardGearTimeCounter
            or a1.forwardGears[a1.currentForwardGear] + a2 < 1 then
            local speed = a1.speed

            if a1.forwardGears[1] / 1.4 < speed
                and a1.currentForwardGear ~= #a1.forwardGears then
                a1.currentForwardGear = math.clamp(a1.currentForwardGear + 1, 1, (math.clamp(math.floor(#a1.forwardGears * shared.transMult + 0.5), 1, 999)))
                a1.neutralGear = true
                a1.forwardGearTimeCounter = 0
            end
        end

        a1.gearFR = a1.forwardGears[1] / a1.forwardGears[a1.currentForwardGear]
        a1.gearChange.Value = a1.currentForwardGear
    end

    function a1.decideGearReverse(a1_2, a2) -- Line: 324; upvalues: a1 (val)
        if a1.reverseGears[a1.currentReverseGear] * 0.7 < a2 then
            a1.reverseGearTimeCounter = a1.reverseGearTimeCounter + a1_2
        else
            if a1.currentReverseGear ~= 1 then
                if a2
                    < tonumber(a1.reverseGears[(math.clamp(a1.currentReverseGear - 1, 1, 999))] * 0.3) then
                    a1.currentReverseGear = math.clamp(a1.currentReverseGear - 1, 1, (math.clamp(math.floor(#a1.reverseGears * shared.transMult + 0.5), 1, 999)))
                    a1.neutralGear = true
                end
            end

            a1.reverseGearTimeCounter = 0
        end

        if 2 <= a1.reverseGearTimeCounter
            or a1.reverseGears[a1.currentReverseGear] - a2 < 1 then
            local speed = a1.speed

            if a1.reverseGears[1] / 1.4 < speed
                and a1.currentReverseGear ~= #a1.reverseGears then
                a1.currentReverseGear = math.clamp(a1.currentReverseGear + 1, 1, (math.clamp(math.floor(#a1.reverseGears * shared.transMult + 0.5), 1, 999)))
                a1.neutralGear = true
                a1.reverseGearTimeCounter = 0
            end
        end

        a1.gearFR = a1.reverseGears[1] / a1.reverseGears[a1.currentReverseGear]
        a1.gearChange.Value = a1.currentReverseGear
    end
end

return v1