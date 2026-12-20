-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.WheeledControls.Drive
-- Decompile time: 45.23 ms

return {
    init = function(a1) -- Line: 3
        function a1.brakeState() -- Line: 4; upvalues: a1 (val)
            if 3 < a1.speedKeepSign and shared.throttle < 0 then
                return true
            end

            if a1.speedKeepSign < -3 and 0 < shared.throttle then
                return true
            end

            if shared.throttle == 0 then
                if 0 < a1.targetSpd.Value
                    and a1.rotCombined + a1.targetSpd.Value < -5 then
                    return true
                end

                if a1.targetSpd.Value < 0
                    and 5 < a1.rotCombined + a1.targetSpd.Value then
                    return true
                end
            end

            return false
        end

        function a1.isFlipped() -- Line: 12; upvalues: a1 (val)
            return a1.hullNode.CFrame.UpVector.Y < 0.3
        end

        function a1.isStuck() -- Line: 16; upvalues: a1 (val)
            local v1 = (math.abs(a1.rotCombined)) * a1.WheelRadius
            local v2 = math.abs(a1.speedKeepSign)
            local v3 = false

            if v1 > 5 then
                v3 = v2 < v1 * 0.3
            end

            return v3
        end

        function a1.wheelsHaveGroundContact(a1_2) -- Line: 24; upvalues: a1 (val)
            local chassis
            local v1 = a1_2 or 0.3
            local v2 = 0
            local v3 = 0

            for k, v in pairs(a1.wheelTbl) do
                if v:IsA("BasePart") then
                    v2 = v2 + 1

                    for k2, i in pairs((v:GetTouchingParts())) do
                        chassis = a1.chassis

                        if not i:IsDescendantOf(chassis)
                            and i.CanCollide
                            and i.CollisionGroup ~= "1IGNORED" then
                            v3 = v3 + 1
                            break
                        end
                    end
                end
            end

            if v2 > 0 then
                return v1 <= v3 / v2
            end

            return false
        end

        function a1.rotSpeed() -- Line: 56; upvalues: a1 (val)
            local v1
            a1.rotLeft = a1.lWheelRef.CFrame:vectorToObjectSpace(a1.lWheelRef.AssemblyAngularVelocity).X
            a1.rotRight = a1.rWheelRef.CFrame:vectorToObjectSpace(a1.rWheelRef.AssemblyAngularVelocity).X
            a1.rotCombined = (a1.rotLeft + a1.rotRight) / 2
            a1.rotCombinedAbs = ((math.abs(a1.rotLeft)) + math.abs(a1.rotRight)) / 2
            a1.speed = a1.chassis.HullNode.Velocity.Magnitude
            a1.speedKeepSign = -a1.chassis.HullNode.CFrame:vectorToObjectSpace(a1.chassis.HullNode.AssemblyLinearVelocity).Z
            a1.trackSoundSlow.Pitch = a1.rotCombinedAbs ^ 0.5 / 3
            a1.trackSoundFast.Pitch = a1.rotCombinedAbs ^ 0.5 / 6
            a1.trackSoundSlow.Volume = math.clamp(1.2 - a1.rotCombinedAbs ^ 3 / 3000, 0, 0.7)
            a1.trackSoundFast.Volume = math.clamp(a1.rotCombinedAbs ^ 3 / 3000, 0, 0.5)

            if a1.neutralGear then
                a1.engineTargetPitch = a1.idlePitch
                v1 = 0.8
            else
                if not (a1.rotCombined < 0) then
                    a1.engineTargetPitch = math.clamp(a1.rotCombinedAbs / a1.reverseGears[1] / a1.divFactor * a1.gearFR + a1.idlePitch, 0, 1 / a1.divFactor + a1.idlePitch)
                else
                    a1.engineTargetPitch = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] / a1.divFactor * a1.gearFR + a1.idlePitch, 0, 1 / a1.divFactor + a1.idlePitch)
                end

                v1 = 0.1
            end

            a1.whirSound.Pitch = a1.engineSound.Pitch * 2

            if a1.neutralGear then
                a1.ts:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {HighGain = -5}
                ):Play()

                a1.ts:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {LowGain = -3}
                ):Play()

                a1.ts:Create(
                    a1.eq,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {MidGain = -2}
                ):Play()

                a1.ts:Create(
                    a1.engineSound,
                    TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {RollOffMinDistance = 30}
                ):Play()

                a1.distortionTarget = 0

                for k, v in next, a1.exhaustParticles do
                    k.Rate = v[1]
                    k.Lifetime = v[2]
                end
            else
                local new, v2

                if shared.throttle ~= 0 then
                    if not a1.brakeState() then
                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = 2}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = 5}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = 0}
                        ):Play()

                        a1.ts:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 250}
                        ):Play()

                        a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                        for k2, i in next, a1.exhaustParticles do
                            k2.Rate = i[1] * 2
                            new = NumberRange.new
                            v2 = i[2].Min * 1.7
                            k2.Lifetime = new(v2, i[2].Max * 1.7)
                        end
                    else
                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = -5}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = -3}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = -2}
                        ):Play()

                        a1.ts:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 30}
                        ):Play()

                        a1.distortionTarget = 0

                        for k3, j in next, a1.exhaustParticles do
                            k3.Rate = j[1]
                            k3.Lifetime = j[2]
                        end
                    end
                elseif shared.steer ~= 0 then
                    if not a1.brakeState() then
                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = 2}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = 5}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = 0}
                        ):Play()

                        a1.ts:Create(
                            a1.engineSound,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {RollOffMinDistance = 250}
                        ):Play()

                        a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                        for k4, k5 in next, a1.exhaustParticles do
                            k4.Rate = k5[1] * 2
                            new = NumberRange.new
                            v2 = k5[2].Min * 1.7
                            k4.Lifetime = new(v2, k5[2].Max * 1.7)
                        end
                    else
                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {HighGain = -5}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {LowGain = -3}
                        ):Play()

                        a1.ts:Create(
                            a1.eq,
                            TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                            {MidGain = -2}
                        ):Play()

                        a1.ts:Create(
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
                elseif a1.targetSpd.Value == 0 then
                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = -5}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = -3}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = -2}
                    ):Play()

                    a1.ts:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 30}
                    ):Play()

                    a1.distortionTarget = 0

                    for k7, m in next, a1.exhaustParticles do
                        k7.Rate = m[1]
                        k7.Lifetime = m[2]
                    end
                elseif not a1.brakeState() then
                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = 2}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = 5}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = 0}
                    ):Play()

                    a1.ts:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 250}
                    ):Play()

                    a1.distortionTarget = math.clamp(a1.rotCombinedAbs / a1.forwardGears[1] * a1.gearFR * 0.6, 0, 0.6)

                    for k8, i5 in next, a1.exhaustParticles do
                        k8.Rate = i5[1] * 2
                        new = NumberRange.new
                        v2 = i5[2].Min * 1.7
                        k8.Lifetime = new(v2, i5[2].Max * 1.7)
                    end
                else
                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {HighGain = -5}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {LowGain = -3}
                    ):Play()

                    a1.ts:Create(
                        a1.eq,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {MidGain = -2}
                    ):Play()

                    a1.ts:Create(
                        a1.engineSound,
                        TweenInfo.new(0.6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {RollOffMinDistance = 30}
                    ):Play()

                    a1.distortionTarget = 0

                    for k9, i6 in next, a1.exhaustParticles do
                        k9.Rate = i6[1]
                        k9.Lifetime = i6[2]
                    end
                end
            end

            a1.ts:Create(
                a1.engineSound,
                TweenInfo.new(v1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Pitch = a1.engineTargetPitch}
            ):Play()

            a1.ts:Create(
                a1.distortion,
                TweenInfo.new(v1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {Level = a1.distortionTarget}
            ):Play()

            return a1.rotLeft, a1.rotRight, a1.rotCombined, a1.rotCombinedAbs, a1.speed
        end

        function a1.shouldReverseOrForward() -- Line: 106; upvalues: a1 (val)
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

        local v1 = {}

        for k, v in next, a1.wheelsLeft do
            table.insert(v1, v)
        end

        for k2, i in next, a1.wheelsRight do
            table.insert(v1, i)
        end

        local Friction = v1[1].CustomPhysicalProperties.Friction

        function a1.DriveHinges(a1_2, a2) -- Line: 126; upvalues: a1 (val)
            local _next_2, v1, v2, v3, v4
            local v5 = 1.05
                - math.clamp(a1.rotCombinedAbs / a1.forwardGears[#a1.forwardGears], 0, 1)
            local v6 = a1.hullNode.CFrame:VectorToObjectSpace(a1.hullNode.AssemblyLinearVelocity)
            local v7 = a1.hullNode.CFrame:VectorToObjectSpace(a1.hullNode.AssemblyAngularVelocity)
            local v8 = a1.isFlipped()
            local v9 = a1.isStuck()
            local v10 = a1.wheelsHaveGroundContact()
            local v11 = a1.chassis:GetAttribute("Dead") == true
            local repairing = shared.repairing
                or a1.plr.PlayerGui.ownNotif:FindFirstChild("UnOtherRepairLabel")
            local v12 = (math.abs(a1.rotCombined)) * a1.WheelRadius
            local v13 = math.abs(a1.speedKeepSign)
            local v14 = 0

            if v12 > 0.5 then
                v14 = math.abs(v12 - v13) / v12
            end

            v13 = math.abs(v6.X)
            v12 = math.abs(v6.Z)
            local v15 = 0
            local v16 = math.sqrt(v13 ^ 2 + v12 ^ 2)

            if v16 > 1 then
                v15 = v13 / v16

                if v12 > 10 then
                    v15 = v15 * math.clamp(v12 / 20, 1, 2)
                end
            end

            v16 = math.sqrt(v14 ^ 2 + v15 ^ 2)
            v14 = if v16 < 0.15 then
                math.clamp(v16 * 0.5 + 1, 1, 1.075)
            else
                if not (v16 < 0.3) then
                    math.clamp(0.7 - (v16 - 0.3) * 0.3, 0.4, 0.7)
                else
                    1.075 - (v16 - 0.15) * 2

            if v15 > 0.2 then
                v14 = v14 * math.clamp(1 - v15 * 0.5, 0.5, 1)
            end

            if a1.skidSound then
                v15 = 0
                v14 = 1

                if v16 > 0.01 and a1.wheelsHaveGroundContact(1) and not v11 then
                    v12 = math.sqrt((math.clamp((v16 - 0.01) / 0.5, 0, 1)))
                    v1 = math.clamp(a1.speed / 120, 0, 1)
                    v15 = v12 * 0.5 + 0.3
                    v14 = v12 * 0.4 + 0.3 + v1 * 0.3
                end

                a1.ts:Create(
                    a1.skidSound,
                    TweenInfo.new(0.15, Enum.EasingStyle.Linear),
                    {Volume = v15}
                ):Play()

                a1.skidSound.Pitch = v14
            end

            if a1.floaty then
                local Attribute = a1.hullModel:GetAttribute("WaterSpeed")
                v1 = -shared.steer * 0.4

                if shared.steer == 0 then
                    v1 = 0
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
                else
                    local v17, v18

                    if a1_2 ~= 0 then
                        v17 = math.clamp(-math.sign(a1_2) * 25, -Attribute, Attribute)
                        v2 = math.clamp(-math.sign(a1_2) * 25, -Attribute, Attribute)
                        v18 = a1.swimPIDRotation:Calculate(v1, v7.Y, a2)
                        a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (a1.swimPIDL:Calculate(v17, v6.Z, a2) + v18)
                        a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (a1.swimPIDR:Calculate(v2, v6.Z, a2) - v18)
                    elseif shared.steer == 0 then
                        a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 0)
                        a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 0)
                        a1.swimPIDL._integral = 0
                        a1.swimPIDR._integral = 0
                        a1.swimPIDRotation._integral = 0
                    else
                        v17 = math.clamp(-math.sign(a1_2) * 25, -Attribute, Attribute)
                        v2 = math.clamp(-math.sign(a1_2) * 25, -Attribute, Attribute)
                        v18 = a1.swimPIDRotation:Calculate(v1, v7.Y, a2)
                        a1.hullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (a1.swimPIDL:Calculate(v17, v6.Z, a2) + v18)
                        a1.hullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (a1.swimPIDR:Calculate(v2, v6.Z, a2) - v18)
                    end
                end
            end

            local _next = next
            v2 = nil

            for k, v in _next, a1.hingeTbl, v2 do
                _next_2 = next
                v3 = nil

                for k2, i in _next_2, v, v3 do
                    v4 = a1.Acceleration * a1.gearFR
                    i.MotorMaxAngularAcceleration = v4 * shared.engineMult

                    if a1.shouldReverseOrForward() == "forward"
                        or a1.shouldReverseOrForward() == "reverse" then
                        v4 = a1.Torque * v5
                        i.MotorMaxTorque = v4 * shared.DestroTorque
                        v4 = a1.Acceleration * v5
                        i.MotorMaxAngularAcceleration = v4 + a1.accelMult
                    end

                    i.AngularVelocity = -a1_2

                    if a1.brakeState() then
                        i.MotorMaxTorque = (1 / 0)
                        i.MotorMaxAngularAcceleration = 50 / a1.WheelRadius
                        i.AngularVelocity = 0
                    end

                    if v8 or not v10 then
                        i.MotorMaxTorque = 0
                        i.MotorMaxAngularAcceleration = 0.5 / a1.WheelRadius
                    end

                    if v9 and not a1.brakeState() then
                        i.MotorMaxTorque = (1 / 0)
                        i.MotorMaxAngularAcceleration = 500 / a1.WheelRadius
                        i.AngularVelocity = v6.Z / a1.WheelRadius
                    end

                    if repairing or v11 then
                        i.MotorMaxTorque = (1 / 0)
                        i.MotorMaxAngularAcceleration = 50 / a1.WheelRadius
                        i.AngularVelocity = 0
                    end

                    if a1.neutralGear and not a1.brakeState() then
                        i.MotorMaxAngularAcceleration = 2 / a1.WheelRadius
                        i.AngularVelocity = 0
                    end

                    if shared.driverMult == 0
                        or shared.engineMult == 0
                        or shared.transMult == 0 then
                        i.MotorMaxAngularAcceleration = 20 / a1.WheelRadius
                        i.MotorMaxTorque = (1 / 0)
                        i.AngularVelocity = 0
                    end
                end
            end
        end

        function a1.decideGearForward(a1_2, a2) -- Line: 280; upvalues: a1 (val)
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
        end

        function a1.decideGearReverse(a1_2, a2) -- Line: 298; upvalues: a1 (val)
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
        end
    end,
}