-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.WheeledControls.Control
-- Decompile time: 46.01 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
return {
    init = function(a1) -- Line: 5; upvalues: InputPriority (val)
        function a1.resetSuspension(a1_2) -- Line: 6; upvalues: a1 (val)
            print("resetting...")

            local v1 = a1.LFPID[a1_2]
            v1._integral = 0
            v1 = a1.LFPID[a1_2]
            v1._pastErr = 0
        end

        function a1.UpdateSuspension(a1_2, a2) -- Line: 12; upvalues: a1 (val)
            local v1 = a1.SpringLength + a1.SpringLengthOffset

            for k, v in next, a1.hingeLeftDrive do
                v.UpperLimit = v1
            end

            for k2, i in next, a1.hingeRightDrive do
                i.UpperLimit = v1
            end

            for k3, j in next, a1.SPTbl do
                j.Damping = a1.Damping
                j.FreeLength = v1
            end
        end

        local u8 = a1.targetSpd.Changed:Connect(function(a1_2) -- Line: 27; upvalues: a1 (val)
            if not (a1.targetSpd.Value < 0) then
                if not (0 < a1.targetSpd.Value) then
                    if a1.targetSpd.Value == 0 then
                        a1.ts:Create(
                            a1.ccImg,
                            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                            {Size = UDim2.new(1, 0, 0, 0)}
                        ):Play()

                        a1.ts:Create(
                            a1.ccImg,
                            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                            {Rotation = -90}
                        ):Play()

                        a1.ts:Create(
                            a1.ccImg,
                            TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                        ):Play()
                    end
                elseif a1.prevTarget <= 0 then
                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Rotation = -180}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageColor3 = Color3.fromRGB(0, 255, 0)}
                    ):Play()
                elseif a1.targetSpd.Value == 0 then
                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 0, 0)}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Rotation = -90}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                    ):Play()
                end
            elseif 0 <= a1.prevTarget then
                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 1, 0)}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = 0}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
                ):Play()
            elseif not (0 < a1.targetSpd.Value) then
                if a1.targetSpd.Value == 0 then
                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 0, 0)}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Rotation = -90}
                    ):Play()

                    a1.ts:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                    ):Play()
                end
            elseif a1.prevTarget <= 0 then
                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 1, 0)}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = -180}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(0, 255, 0)}
                ):Play()
            elseif a1.targetSpd.Value == 0 then
                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 0, 0)}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = -90}
                ):Play()

                a1.ts:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                ):Play()
            end

            a1.prevTarget = a1.targetSpd.Value
        end)

        table.insert(shared.chassisConns, u8)

        function a1.adjustSpeedContinuously(a1_2) -- Line: 45; upvalues: a1 (val)
            local v1

            if shared.zoomed.Value
                and not shared.BToggle
                and a1.plr.PlayerGui.hi.FrameCont:FindFirstChild("ZoomUIElements") then
                local v2
                local sightVal = shared.sightVal
                sightVal.Value = math.clamp(a1.roundToNearest50(shared.sightVal.Value + a1_2 * 50), 0, 5000)

                task.wait(0.25)

                v1 = a1_2

                while true do
                    if not a1.isQHeld then
                        if a1.isEHeld and v1 > 0 then
                            if not a1.chassis:IsDescendantOf(workspace) then
                                return
                            end

                            v2 = a1.roundToNearest50(shared.sightVal.Value + v1 * 50)
                            shared.sightVal.Value = math.clamp(v2, 0, 5000)

                            task.wait(0.02)
                            continue
                        end

                        return
                    else
                        if not (v1 < 0) then
                            if a1.isEHeld and v1 > 0 then
                                if not a1.chassis:IsDescendantOf(workspace) then
                                    return
                                end

                                v2 = a1.roundToNearest50(shared.sightVal.Value + v1 * 50)
                                shared.sightVal.Value = math.clamp(v2, 0, 5000)

                                task.wait(0.02)
                                continue
                            end

                            return
                        end

                        if not a1.chassis:IsDescendantOf(workspace) then
                            return
                        end

                        v2 = a1.roundToNearest50(shared.sightVal.Value + v1 * 50)
                        shared.sightVal.Value = math.clamp(v2, 0, 5000)

                        task.wait(0.02)
                    end
                end
            end

            if a1.chassis.EngineOn.Value then
                a1.targetSpd.Value = math.clamp(a1.targetSpd.Value + a1_2, a1.minSpd, a1.maxSpd)
                task.wait(0.25)

                v1 = a1_2

                while true do
                    if not a1.isQHeld2 then
                        if a1.isEHeld2 and v1 > 0 then
                            if not a1.chassis:IsDescendantOf(workspace) then
                                return
                            end

                            a1.targetSpd.Value = math.floor((math.clamp(a1.targetSpd.Value + v1, a1.minSpd, a1.maxSpd)) + 0.5)
                            task.wait(0.02)
                            continue
                        end

                        return
                    else
                        if not (v1 < 0) then
                            if a1.isEHeld2 and v1 > 0 then
                                if not a1.chassis:IsDescendantOf(workspace) then
                                    return
                                end

                                a1.targetSpd.Value = math.floor((math.clamp(a1.targetSpd.Value + v1, a1.minSpd, a1.maxSpd)) + 0.5)
                                task.wait(0.02)
                                continue
                            end

                            return
                        end

                        if not a1.chassis:IsDescendantOf(workspace) then
                            return
                        end

                        a1.targetSpd.Value = math.floor((math.clamp(a1.targetSpd.Value + v1, a1.minSpd, a1.maxSpd)) + 0.5)
                        task.wait(0.02)
                    end
                end
            end
        end

        function a1.onKeyDown(a1_2, a2) -- Line: 67; upvalues: InputPriority (upval), a1 (val)
            if not a2 and not InputPriority.active() then
                if a1_2.KeyCode == Enum.KeyCode.Q then
                    if _G.controllingdrone then
                        return
                    end

                    a1.isQHeld = true
                    task.spawn(a1.adjustSpeedContinuously, -1)

                    return
                end

                if a1_2.KeyCode == Enum.KeyCode.E then
                    if _G.controllingdrone then
                        return
                    end

                    a1.isEHeld = true
                    task.spawn(a1.adjustSpeedContinuously, 1)

                    return
                end

                if a1_2.KeyCode ~= Enum.KeyCode.W
                    and a1_2.KeyCode ~= Enum.KeyCode.S
                    and a1.chassis.EngineOn.Value then
                    return
                end

                if _G.controllingdrone then
                    return
                end

                a1.targetSpd.Value = 0
            end
        end

        function a1.onKeyUp(a1_2, a2) -- Line: 84; upvalues: a1 (val)
            if not a2 then
                if a1_2.KeyCode == Enum.KeyCode.Q then
                    a1.isQHeld = false
                    return
                end

                if a1_2.KeyCode == Enum.KeyCode.E then
                    a1.isEHeld = false
                end
            end
        end

        local v1 = a1.runService.Stepped:Connect(function(a1_2, a2) -- Line: 94; upvalues: a1 (val), u8 (val)
            local v1, v2, v3

            if not a1.chassis:FindFirstChild("HullNode") then
                u8:Disconnect()
                return
            end

            if not a1.chassis.EngineOn.Value then
                a1.neutralGear = true
                local _shared = shared
                _shared.throttle = if not a1.brakeState() then 0 else -1
                a1.targetSpd.Value = 0
            end

            local v4 = math.clamp(30 / a1.frameRate, 1, 10)
            a1.chassis.HullNode.CFrame:vectorToObjectSpace(a1.chassis.HullNode.AssemblyAngularVelocity)

            local v5 = a1.chassis.HullNode.CFrame:vectorToObjectSpace(a1.chassis.HullNode.AssemblyLinearVelocity)
            a1.bumpSoundCooldown = a1.bumpSoundCooldown - a2
            local v6 = math.abs(v5.Y - a1.prev.Y)

            if a2 * 120 < v6 and a1.bumpSoundCooldown <= 0 then
                a1.shakeModule.ShakeCam(150, (math.clamp((v5 - a1.prev).Magnitude / a2 / 600, 0, 1)))

                v6 = (a1.bumpSoundFolder:GetChildren())[math.random(1, #a1.bumpSoundFolder:GetChildren())]:Clone()
                a1.bumpSoundCooldown = 0.6
                v6.SoundGroup = game.SoundService.Sounds
                v6.PlaybackSpeed = math.random(900, 1100) / 1000

                v6:Play()

                v6.Parent = a1.hullNode
                a1.debris:AddItem(v6, v6.TimeLength / v6.PlaybackSpeed)
            end

            a1.prev = v5
            a1.UpdateSuspension(a2, v4)
            a1.rotSpeed()

            if 0 < shared.throttle then
                a1.spd = a1.forwardGears[a1.currentForwardGear]
            elseif shared.throttle < 0 then
                a1.spd = -a1.reverseGears[a1.currentReverseGear]
            elseif shared.throttle == 0 then
                a1.spd = 0
            end

            if 0 < shared.steer then
                for k, v in next, a1.leftSteerHinge do
                    v4 = a1.calculateGoal(shared.steer, k, "Left")
                    a1.tweenOrientation(v, v4)
                end

                for k2, i in next, a1.rightSteerHinge do
                    v3 = a1.calculateGoal(shared.steer, k2, "Right")
                    a1.tweenOrientation(i, v3)
                end
            elseif shared.steer < 0 then
                for k6, n in next, a1.leftSteerHinge do
                    v4 = a1.calculateGoal(shared.steer, k6, "Left")
                    a1.tweenOrientation(n, v4)
                end

                for k7, m in next, a1.rightSteerHinge do
                    v3 = a1.calculateGoal(shared.steer, k7, "Right")
                    a1.tweenOrientation(m, v3)
                end
            elseif shared.steer == 0 then
                for k3, j in next, a1.leftSteerHinge do
                    a1.steerZero(j)
                end

                for k4, k5 in next, a1.rightSteerHinge do
                    a1.steerZero(k5)
                end
            end

            if a1.neutralGear == true then
                a1.gearDwellTimeCtr = a1.gearDwellTimeCtr + a2
                local gearDwellTimeCtr = a1.gearDwellTimeCtr

                if math.clamp(a1.gearDwellTime / shared.transMult, 0, 3) < gearDwellTimeCtr then
                    a1.neutralGear = false
                    a1.gearDwellTimeCtr = 0
                end
            end

            a1.outputLinear = a1.spd

            if not a1.disableAO then
                if shared.steer == 0 then
                    a1.ctrAO = a1.ctrAO - a2
                    local alignO = a1.alignO
                    v2 = not a1.waterActivated and math.clamp(a1.AOTorque, 0, 10000000)
                        or 0
                    alignO.MaxTorque = v2
                else
                    a1.ctrAO = 0.4
                    a1.alignO.MaxTorque = 0
                end

                if 0 < a1.ctrAO
                    or shared.rightTrackDestroyedMult == 0
                    or shared.leftTrackDestroyedMult == 0 then
                    a1.alignO.CFrame = a1.hullNode.CFrame
                        * CFrame.Angles(0, 1.5707963267948966, 0)
                end

                if shared.rightTrackDestroyedMult == 0 then
                    a1.alignO.Enabled = false
                elseif shared.leftTrackDestroyedMult ~= 0 then
                    a1.alignO.Responsiveness = 5
                    a1.alignO.Enabled = true
                else
                    a1.alignO.Enabled = false
                end
            end

            if shared.throttle == 0 then
                a1.accelMultMult = 0
            else
                a1.accelMultMult = math.clamp(a1.accelMultMult + a2 / 2, 0, 1)
            end

            a1.accelMult = (math.clamp(10 / math.abs(v5.Z) - 1, 0, 10))
                / a1.WheelRadius
                * 5
                * a1.accelMultMult

            if shared.throttle == 0 and a1.targetSpd.Value ~= 0 then
                a1.outputLinear = math.floor(a1.targetSpd.Value / a1.WheelRadius + 0.5)
            end

            a1.DriveHinges(a1.outputLinear, a2)

            if a1.floaty then
                v6 = a1.hullNode.Position + Vector3.new(0, 10, 0)
                v2 = RaycastParams.new()
                v2.IgnoreWater = false
                v2.ExcludeInstances = {a1.chassis}
                local v7 = workspace:Raycast(v6, Vector3.new(-0, -10, -0), v2)
                local v8 = v7 and v7.Material == Enum.Material.Water
                a1.waterActivated = v8

                if a1.waterActivated then
                    local Position = a1.waterActivated and v7.Position
                        or a1.hullNode.Position
                    v2 = Position
                        + Vector3.new(0, a1.hullModel:GetAttribute("FloatHeightOffset"), 0)
                    local Unit = ((v2 + a1.hullNode.CFrame.LookVector - v2) * Vector3.new(1, 0, 1)).Unit
                    local Unit_2 = Unit:Cross((Vector3.new(0, 1, 0))).Unit
                    local Unit_3 = (Unit_2:Cross(Unit)).Unit
                    v3 = (math.rad((math.sin(a1_2 * 0.6)) * 0.5 + 2.5))
                        * math.sin(a1_2 * 0.6)
                    v1 = (math.rad((math.cos(a1_2 * 0.6)) * 0.5 + 2.5))
                        * math.cos(a1_2 * 0.6 + 0.7853981633974483)
                    local v9 = CFrame.fromMatrix(v2, Unit_2, Unit_3, Unit)
                    v8 = CFrame.Angles(v3 + (math.sign(v5.Z)) * math.sqrt((math.abs(v5.Z))) / (a1.floaty / 1500), 0, v1)
                    a1.floatPartFollow.CFrame = v9 * v8
                end

                a1.hullNode.zoox.Enabled = a1.waterActivated
                a1.hullNode.zooy.Enabled = a1.waterActivated
            end

            if a1.neutralGear ~= false then
                a1.textBoxGear.Text = "GEAR: N"
            elseif a1.shouldReverseOrForward() == "forward" then
                a1.decideGearForward(a2, a1.rotCombined)

                if shared.throttle ~= 0 or not (a1.speed < 1) then
                    a1.textBoxGear.Text = "GEAR: " .. tostring(a1.currentForwardGear)
                else
                    a1.textBoxGear.Text = "GEAR: 1"
                end
            elseif a1.shouldReverseOrForward() == "reverse" then
                a1.decideGearReverse(a2, a1.rotCombined)

                if shared.throttle ~= 0 or not (a1.speed < 1) then
                    a1.textBoxGear.Text = "GEAR: R" .. tostring(a1.currentReverseGear)
                else
                    a1.textBoxGear.Text = "GEAR: 1"
                end
            end

            v5 = ""

            if a1.targetSpd.Value ~= 0 then
                local Value_2 = a1.targetSpd.Value
                v5 = " / "
                    .. tostring((math.floor(Value_2 / (if not shared.metric then 1.61 else 1) + 0.5)))
            end

            v6 = if not shared.metric then "MPH: " else "KPH: "
            local textBoxSpeed = a1.textBoxSpeed
            local speedKeepSign = a1.speedKeepSign
            textBoxSpeed.Text = v6
                .. (tostring((math.floor(speedKeepSign / (if not shared.metric then 1.61 else 1) + 0.5))))
                    .. v5

            if next(a1.speedcontrolled) then
                for k8, i5 in pairs(a1.speedcontrolled) do
                    if i5:GetAttribute("DeactivateAboveKPH")
                        and i5:GetAttribute("TargetAngle")
                        and i5:FindFirstChild("HingeConstraint") then
                        v1 = math.floor(a1.speedKeepSign / 1 + 0.5)

                        if not (i5:GetAttribute("DeactivateAboveKPH") < v1) then
                            i5.HingeConstraint.TargetAngle = i5:GetAttribute("TargetAngle")
                        else
                            i5.HingeConstraint.TargetAngle = 0
                        end
                    end
                end
            end

            local lastcheck = a1.lastcheck or tick()
            a1.lastcheck = lastcheck

            if not (3 <= tick() - a1.lastcheck) then
                return
            end

            a1.lastcheck = tick()

            for k9, i6 in pairs(a1.chassis:GetDescendants()) do
                if i6:IsA("Folder") then
                    for k10, i7 in pairs(i6:GetDescendants()) do
                        if i7.ClassName:match("Value")
                            and i7:GetAttribute("Orig") ~= nil
                            and (i7:GetAttribute("Orig")) ~= i7.Value then
                            a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                        end
                    end
                end

                if i6:IsA("BodyPosition") then
                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                end

                if i6:IsA("BodyGyro") and not i6:HasTag("q") then
                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                end
            end

            if _G.menu then
                a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)
            end

            for k11, i8 in pairs(workspace.Vehicles:GetDescendants()) do
                if i8:IsA("BasePart") then
                    if not i8:GetAttribute("MaterialChanged")
                        and not a1.cs:GetTagged("MonitoredVehicle")[1] then
                        continue
                    end

                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)

                    return
                end
            end
        end)

        table.insert(shared.chassisConns, v1)

        local __G = _G

        function __G.cruisecontrolup() -- Line: 300; upvalues: a1 (val)
            if not _G.controllingdrone and not shared.zoomed.Value then
                if a1.targetSpd.Value == 0 then
                    a1.targetSpd.Value = math.clamp(a1.speedKeepSign, a1.minSpd, a1.maxSpd)
                end

                while _G.keybindSystem:isActionActive("cruisecontrolup") do
                    if not a1.chassis:IsDescendantOf(workspace) then
                        return
                    end

                    a1.targetSpd.Value = math.floor((math.clamp(a1.targetSpd.Value + 1, a1.minSpd, a1.maxSpd)) + 0.5)
                    task.wait(0.02)
                end
            end
        end

        local __G_2 = _G

        function __G_2.cruisecontroldown() -- Line: 316; upvalues: a1 (val)
            if not _G.controllingdrone and not shared.zoomed.Value then
                if a1.targetSpd.Value == 0 then
                    a1.targetSpd.Value = math.clamp(a1.speedKeepSign, a1.minSpd, a1.maxSpd)
                end

                while _G.keybindSystem:isActionActive("cruisecontroldown") do
                    if not a1.chassis:IsDescendantOf(workspace) then
                        return
                    end

                    a1.targetSpd.Value = math.floor((math.clamp(a1.targetSpd.Value + -1, a1.minSpd, a1.maxSpd)) + 0.5)
                    task.wait(0.02)
                end
            end
        end

        local __G_3 = _G

        function __G_3.sightrangeup() -- Line: 332; upvalues: a1 (val)
            if shared.zoomed.Value then
                local v1
                local sightVal = shared.sightVal
                sightVal.Value = math.clamp(a1.roundToNearest50(shared.sightVal.Value + 50), 0, 5000)

                task.wait(0.1)

                while _G.keybindSystem:isActionActive("sightrangeup") do
                    if not a1.chassis:IsDescendantOf(workspace) then
                        return
                    end

                    v1 = a1.roundToNearest50(shared.sightVal.Value + 50)
                    shared.sightVal.Value = math.clamp(v1, 0, 5000)

                    task.wait(0.02)
                end
            end
        end

        local __G_4 = _G

        function __G_4.sightrangedown() -- Line: 347; upvalues: a1 (val)
            if shared.zoomed.Value then
                local v1
                local sightVal = shared.sightVal
                sightVal.Value = math.clamp(a1.roundToNearest50(shared.sightVal.Value + -50), 0, 5000)

                task.wait(0.1)

                while _G.keybindSystem:isActionActive("sightrangedown") do
                    if not a1.chassis:IsDescendantOf(workspace) then
                        return
                    end

                    v1 = a1.roundToNearest50(shared.sightVal.Value + -50)
                    shared.sightVal.Value = math.clamp(v1, 0, 5000)

                    task.wait(0.02)
                end
            end
        end
    end,
}