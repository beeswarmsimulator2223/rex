-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisControls.Control
-- Decompile time: 52.91 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
local v1 = {}
local TweenService = game:GetService("TweenService")

function v1.init(a1) -- Line: 7; upvalues: TweenService (val), InputPriority (val)
    function a1.resetSuspension(a1_2) -- Line: 8; upvalues: a1 (val)
        print("resetting...")

        local v1 = a1.LFPID[a1_2]
        v1._integral = 0
        v1 = a1.LFPID[a1_2]
        v1._pastErr = 0
        a1.controllerTurn._pastErr = 0
        a1.controllerTurn._integral = 0
    end

    function a1.resetSuspensionHullAim(a1_2) -- Line: 16; upvalues: a1 (val)
        a1.resetSuspension(a1_2)

        a1.controllerElevation._pastErr = 0
        a1.controllerElevation._integral = 0
        a1.controllerHullTurn._pastErr = 0
        a1.controllerHullTurn._integral = 0
    end

    function a1.UpdateSuspension(a1_2, a2) -- Line: 24; upvalues: a1 (val)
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
            j.Stiffness = a1.Stiffness
        end
    end

    function a1.UpdateSuspensionHullAim(a1_2, a2, a3) -- Line: 39; upvalues: a1 (val)
        local Z, originalSpringLength, v1
        local v2 = a1.SpringLength + a1.SpringLengthOffset + 2

        for k, v in next, a1.hingeLeftDrive do
            v.UpperLimit = v2
        end

        for k2, i in next, a1.hingeRightDrive do
            i.UpperLimit = v2
        end

        if not shared.hullAimFrozen then
            if not shared.hullAimFrozen then
                a1.frozenElevation = nil
            end
        elseif not a1.frozenElevation then
            a1.frozenElevation = a1.outputElevation
        elseif not shared.hullAimFrozen then
            a1.frozenElevation = nil
        end

        local frozenElevation = shared.hullAimFrozen and a1.frozenElevation
            or a1.outputElevation

        for k3, j in next, a1.SPTbl do
            j.Damping = a1.Damping * 4
            originalSpringLength = a1.originalSpringLength
            Z = (a1.hullNode.CFrame:ToObjectSpace(j.Attachment1.Parent.CFrame)).Position.Z
            v1 = math.clamp(frozenElevation, a1.Elevs[1], a1.Elevs[2])
            j.FreeLength = originalSpringLength - Z * math.tan(v1)
        end
    end

    local v1 = a1.targetSpd.Changed:Connect(function(a1_2) -- Line: 62; upvalues: a1 (val), TweenService (upval)
        if not (a1.targetSpd.Value < 0) then
            if not (0 < a1.targetSpd.Value) then
                if a1.targetSpd.Value == 0 then
                    TweenService:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 0, 0)}
                    ):Play()

                    TweenService:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Rotation = -90}
                    ):Play()

                    TweenService:Create(
                        a1.ccImg,
                        TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                    ):Play()
                end
            elseif a1.prevTarget <= 0 then
                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 1, 0)}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = -180}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(0, 255, 0)}
                ):Play()
            elseif a1.targetSpd.Value == 0 then
                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 0, 0)}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = -90}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                ):Play()
            end
        elseif 0 <= a1.prevTarget then
            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(1, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Rotation = 0}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
            ):Play()
        elseif not (0 < a1.targetSpd.Value) then
            if a1.targetSpd.Value == 0 then
                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Size = UDim2.new(1, 0, 0, 0)}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Rotation = -90}
                ):Play()

                TweenService:Create(
                    a1.ccImg,
                    TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {ImageColor3 = Color3.fromRGB(200, 200, 200)}
                ):Play()
            end
        elseif a1.prevTarget <= 0 then
            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(1, 0, 1, 0)}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Rotation = -180}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.fromRGB(0, 255, 0)}
            ):Play()
        elseif a1.targetSpd.Value == 0 then
            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Size = UDim2.new(1, 0, 0, 0)}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {Rotation = -90}
            ):Play()

            TweenService:Create(
                a1.ccImg,
                TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {ImageColor3 = Color3.fromRGB(200, 200, 200)}
            ):Play()
        end

        a1.prevTarget = a1.targetSpd.Value
    end)

    table.insert(shared.chassisConns, v1)

    function a1.onKeyDown(a1_2, a2) -- Line: 80; upvalues: InputPriority (upval), a1 (val)
        if not a2 and not InputPriority.active() then
            if a1_2.KeyCode ~= Enum.KeyCode.Q then
                if a1_2.KeyCode ~= Enum.KeyCode.E then
                    if a1_2.KeyCode ~= Enum.KeyCode.W
                        and a1_2.KeyCode ~= Enum.KeyCode.S
                        and a1.chassis.EngineOn.Value then
                        return
                    end

                    if _G.controllingdrone then
                        return
                    end

                    a1.targetSpd.Value = 0
                elseif _G.controllingdrone then
                end
            elseif _G.controllingdrone then
            end
        end
    end

    a1.sru = false
    a1.srd = false

    function a1.onKeyUp(a1_2, a2) -- Line: 97; upvalues: a1 (val)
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

    local __G = _G

    function __G.cruisecontrolup() -- Line: 107; upvalues: a1 (val)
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

    function __G_2.cruisecontroldown() -- Line: 123; upvalues: a1 (val)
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

    function __G_3.sightrangeup() -- Line: 139; upvalues: a1 (val)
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

    function __G_4.sightrangedown() -- Line: 155; upvalues: a1 (val)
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

    v1 = a1.UserInputService.InputBegan:Connect(a1.onKeyDown)

    table.insert(shared.chassisConns, v1)

    v1 = a1.UserInputService.InputEnded:Connect(a1.onKeyUp)
    table.insert(shared.chassisConns, v1)

    v1 = a1.runService.Stepped:Connect(function(a1_2, a2) -- Line: 175; upvalues: a1 (val)
        local v1, v2

        if not a1.chassis:FindFirstChild("HullNode") then
            shared.RemoveTankFunc()
            return
        end

        if not a1.chassis.EngineOn.Value then
            a1.neutralGear = true
            local _shared = shared
            _shared.throttle = if not a1.brakeState() then 0 else -1
            shared.steer = 0
            a1.targetSpd.Value = 0
        end

        local v3 = math.clamp(30 / a1.frameRate, 1, 10)
        local v4 = a1.hullNode.CFrame:vectorToObjectSpace(a1.hullNode.AssemblyAngularVelocity)
        local v5 = a1.hullNode.CFrame:vectorToObjectSpace(a1.hullNode.AssemblyLinearVelocity)
        a1.bumpSoundCooldown = a1.bumpSoundCooldown - a2
        local v6 = math.abs(v5.Y - a1.prev.Y)

        if a2 * 200 < v6 and a1.bumpSoundCooldown <= 0 then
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

        if shared.isHullAim then
            math.rad((a1.gyroBrickVt.CFrame:VectorToObjectSpace(a1.gyroBrickVt.Orientation)).X)
            math.rad((a1.gyroBrickHz.CFrame:VectorToObjectSpace(a1.gyroBrickHz.Orientation)).Y)

            v6 = -a1.hullNode.CFrame:ToObjectSpace(a1.gyroBrickVt.CFrame).UpVector.Z
            v2 = -a1.hullNode.CFrame:ToObjectSpace(a1.gyroBrickHz.CFrame).LookVector.X

            math.rad((a1.hullNode.CFrame:VectorToObjectSpace(a1.hullNode.Orientation)).X)

            if not a1.hullAimMode then
                a1.controllerElevation._pastErr = 0
                a1.controllerElevation._integral = 0
                a1.controllerHullTurn._pastErr = 0
                a1.controllerHullTurn._integral = 0

                a1.UpdateSuspension(a2, v3)
            else
                if not shared.hullAimFrozen then
                    a1.outputElevation = a1.controllerElevation:Calculate(0, v6, a2)
                end

                if not a1.trueHullAim then
                    if a1.trueHullAim and shared.steer ~= 0 then
                        a1.controllerHullTurn._pastErr = 0
                        a1.controllerHullTurn._integral = 0
                    end
                elseif shared.steer == 0 then
                    a1.controllerHullTurn._integral = math.clamp(a1.controllerHullTurn._integral, -0.05, 0.05)
                    a1.controllerHullTurn.Gains.kP = math.clamp(math.abs(v2 * 300), 0.001, 4)
                    a1.controllerHullTurn.Gains.kD = math.clamp(math.abs(v2 * 4), 0.0001, 0.4)
                    a1.outputTurn = a1.controllerHullTurn:Calculate(math.clamp((math.sign(v2)) * a1.TurnSpeed * math.abs(v2) ^ 0.2, -a1.TurnSpeed * 2, a1.TurnSpeed * 2), 0, a2)

                    if a1.revSteerLocked then
                        a1.outputTurn = -a1.outputTurn
                    end
                elseif a1.trueHullAim and shared.steer ~= 0 then
                    a1.controllerHullTurn._pastErr = 0
                    a1.controllerHullTurn._integral = 0
                end

                a1.UpdateSuspensionHullAim(a2, v3, v6)
            end

            if not shared.BQToggle then
                a1.hullAimMode = shared.BQToggle
            else
                a1.hullAimMode = true
            end
        end

        if not a1.hullAimMode then
            a1.UpdateSuspension(a2, v3)
        end

        a1.rotSpeed()

        if shared.throttle < 0 then
            if a1.speedKeepSign < 0 then
                a1.revSteerLocked = true
            end
        elseif a1.targetSpd.Value < 0 and a1.speedKeepSign < 0 then
            a1.revSteerLocked = true
        end

        if a1.revSteerLocked then
            if shared.throttle ~= 0 then
                if 0 < shared.throttle then
                    a1.revSteerLocked = false
                end
            elseif 0 < a1.speedKeepSign or 0 < shared.throttle then
                a1.revSteerLocked = false
            end
        end

        if not a1.hullAimMode or a1.hullAimMode and not a1.trueHullAim then
            local Y_4 = v4.Y

            if a1.revSteerLocked then
                Y_4 = -v4.Y
            end

            if shared.steer == 0 then
                a1.outputTurn = 0
                a1.controllerTurn._pastErr = 0
                a1.controllerTurn._integral = 0
            elseif 10 < (math.abs(a1.outputTurn)) then
                a1.controllerTurn._pastErr = 0
                a1.controllerTurn._integral = 0
                a1.prevSteer = shared.steer
            elseif shared.steer == a1.prevSteer then
                a1.outputTurn = a1.controllerTurn:Calculate(a1.TurnSpeed * -shared.steer * 1, Y_4, a2)
            else
                a1.controllerTurn._pastErr = 0
                a1.controllerTurn._integral = 0
                a1.prevSteer = shared.steer
            end
        end

        if not a1.disableAO then
            if a1.outputTurn == 0 then
                a1.ctrAO = a1.ctrAO - a2
                local alignO = a1.alignO
                v2 = not a1.waterActivated and math.clamp(a1.AOTorque, 0, 10000000) or 0
                alignO.MaxTorque = v2
            else
                a1.ctrAO = 0.4
                a1.alignO.MaxTorque = 0
            end

            if 0 < a1.ctrAO
                or shared.rightTrackDestroyedMult == 0
                or shared.leftTrackDestroyedMult == 0 then
                a1.alignO.CFrame = a1.hullNode.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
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

        if 0 < shared.throttle then
            a1.spd = -a1.forwardGears[a1.currentForwardGear]
        elseif shared.throttle < 0 then
            a1.spd = a1.reverseGears[a1.currentReverseGear]
        elseif shared.throttle == 0 then
            if a1.targetSpd.Value < 0 then
                a1.spd = -a1.forwardGears[a1.currentForwardGear]
            elseif not (0 < a1.targetSpd.Value) then
                a1.spd = 0
            else
                a1.spd = a1.reverseGears[a1.currentReverseGear]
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
        v4 = 1.05
            - math.clamp(a1.rotCombinedAbs / a1.forwardGears[#a1.forwardGears], 0, 1)

        if shared.steer == 0 then
            a1.ctrOL = 0
            a1.storeSpeed = a1.speedKeepSign
        else
            local storeSpeed = a1.storeSpeed

            if math.abs(a1.speedKeepSign) < storeSpeed then
                a1.storeSpeed = a1.speedKeepSign
            end

            if 0 < shared.throttle then
                a1.resetN = true
                a1.resetS = true

                if a1.resetW then
                    a1.ctrOL = 0
                    a1.resetW = false
                end

                a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * math.clamp((a1.forwardGears[#a1.forwardGears] - a1.speed * 2) / a1.forwardGears[#a1.forwardGears], -1, 1), 0, (1 / 0))
                a1.outputLinear = math.clamp(-a1.storeSpeed - a1.ctrOL, -a1.forwardGears[#a1.forwardGears], a1.forwardGears[#a1.forwardGears])
            elseif shared.throttle ~= 0 then
                if shared.throttle < 0 then
                    a1.resetW = true
                    a1.resetN = true

                    if a1.resetS then
                        a1.ctrOL = 0
                        a1.resetS = false
                    end

                    a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * -math.clamp((a1.reverseGears[#a1.reverseGears] - a1.speed * 2) / a1.reverseGears[#a1.reverseGears], -1, 1), 0, (1 / 0))
                    a1.outputLinear = math.clamp(-a1.storeSpeed + a1.ctrOL, -a1.reverseGears[#a1.reverseGears], a1.reverseGears[#a1.reverseGears])
                elseif shared.throttle ~= 0 or not (0 < a1.targetSpd.Value) then
                    a1.resetW = true
                    a1.resetS = true

                    if a1.resetN then
                        a1.ctrOL = 0
                        a1.resetN = false
                    end

                    a1.outputLinear = -a1.storeSpeed
                else
                    a1.resetW = true
                    a1.resetN = true

                    if a1.resetS then
                        a1.ctrOL = 0
                        a1.resetS = false
                    end

                    a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * -math.clamp((a1.reverseGears[#a1.reverseGears] - a1.speed * 2) / a1.reverseGears[#a1.reverseGears], -1, 1), 0, (1 / 0))
                    a1.outputLinear = math.clamp(-a1.storeSpeed + a1.ctrOL, -a1.reverseGears[#a1.reverseGears], a1.reverseGears[#a1.reverseGears])
                end
            elseif a1.targetSpd.Value < 0 then
                a1.resetN = true
                a1.resetS = true

                if a1.resetW then
                    a1.ctrOL = 0
                    a1.resetW = false
                end

                a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * math.clamp((a1.forwardGears[#a1.forwardGears] - a1.speed * 2) / a1.forwardGears[#a1.forwardGears], -1, 1), 0, (1 / 0))
                a1.outputLinear = math.clamp(-a1.storeSpeed - a1.ctrOL, -a1.forwardGears[#a1.forwardGears], a1.forwardGears[#a1.forwardGears])
            elseif shared.throttle < 0 then
                a1.resetW = true
                a1.resetN = true

                if a1.resetS then
                    a1.ctrOL = 0
                    a1.resetS = false
                end

                a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * -math.clamp((a1.reverseGears[#a1.reverseGears] - a1.speed * 2) / a1.reverseGears[#a1.reverseGears], -1, 1), 0, (1 / 0))
                a1.outputLinear = math.clamp(-a1.storeSpeed + a1.ctrOL, -a1.reverseGears[#a1.reverseGears], a1.reverseGears[#a1.reverseGears])
            elseif shared.throttle ~= 0 or not (0 < a1.targetSpd.Value) then
                a1.resetW = true
                a1.resetS = true

                if a1.resetN then
                    a1.ctrOL = 0
                    a1.resetN = false
                end

                a1.outputLinear = -a1.storeSpeed
            else
                a1.resetW = true
                a1.resetN = true

                if a1.resetS then
                    a1.ctrOL = 0
                    a1.resetS = false
                end

                a1.ctrOL = math.clamp(a1.ctrOL + a2 * (a1.Acceleration * v4 + a1.accelMult) * -math.clamp((a1.reverseGears[#a1.reverseGears] - a1.speed * 2) / a1.reverseGears[#a1.reverseGears], -1, 1), 0, (1 / 0))
                a1.outputLinear = math.clamp(-a1.storeSpeed + a1.ctrOL, -a1.reverseGears[#a1.reverseGears], a1.reverseGears[#a1.reverseGears])
            end
        end

        if shared.throttle == 0 then
            a1.accelMultMult = 0
        else
            a1.accelMultMult = math.clamp(a1.accelMultMult + a2 / 2, 0, 1)
        end

        a1.accelMult = (math.clamp(10 / math.abs(v5.Z) - 1, 0, 10)) / a1.WheelRadius
            * 5
            * a1.accelMultMult

        if shared.throttle == 0 and a1.targetSpd.Value ~= 0 then
            v2 = shared.steer ~= 0
                and (math.sign(a1.outputLinear))
                    * math.min(math.abs(a1.outputLinear), (math.abs(a1.targetSpd.Value)))
                or -a1.targetSpd.Value
            a1.outputLinear = v2
        end

        a1.DriveHinges(a1.outputLinear, a1.outputTurn, a2, v4)

        if a1.floaty then
            v4 = a1.hullNode.Position + Vector3.new(0, 10, 0)
            v6 = RaycastParams.new()
            v6.IgnoreWater = false
            v6.ExcludeInstances = {a1.chassis}
            v2 = workspace:Raycast(v4, Vector3.new(-0, -10, -0), v6)
            local v7 = v2 and v2.Material == Enum.Material.Water
            a1.waterActivated = v7

            if a1.waterActivated then
                local Position = a1.waterActivated and v2.Position or a1.hullNode.Position
                v6 = Position + Vector3.new(0, a1.hullModel:GetAttribute("FloatHeightOffset"), 0)
                local Unit = ((v6 + a1.hullNode.CFrame.LookVector - v6) * Vector3.new(1, 0, 1)).Unit
                local Unit_2 = Unit:Cross((Vector3.new(0, 1, 0))).Unit
                local Unit_3 = (Unit_2:Cross(Unit)).Unit
                local v8 = (math.rad((math.sin(a1_2 * 0.6)) * 0.5 + 2.5))
                    * math.sin(a1_2 * 0.6)
                local v9 = (math.rad((math.cos(a1_2 * 0.6)) * 0.5 + 2.5))
                    * math.cos(a1_2 * 0.6 + 0.7853981633974483)
                v1 = CFrame.fromMatrix(v6, Unit_2, Unit_3, Unit)
                v7 = CFrame.Angles(v8 + (math.sign(v5.Z)) * math.sqrt((math.abs(v5.Z))) / (a1.floaty / 1500), 0, v9)
                a1.floatPartFollow.CFrame = v1 * v7
            end

            a1.hullNode.zoox.Enabled = a1.waterActivated
            a1.hullNode.zooy.Enabled = a1.waterActivated
        end

        if a1.neutralGear ~= false then
            a1.textBoxGear.Text = "Gear: N"
        elseif a1.shouldReverseOrForward() == "forward" then
            a1.decideGearForward(a2, a1.rotCombined)

            if shared.throttle ~= 0 or not (a1.speed < 1) then
                a1.textBoxGear.Text = "Gear: " .. tostring(a1.currentForwardGear)
            else
                a1.textBoxGear.Text = "Gear: 1"
            end
        elseif a1.shouldReverseOrForward() == "reverse" then
            a1.decideGearReverse(a2, a1.rotCombined)

            if shared.throttle ~= 0 or not (a1.speed < 1) then
                a1.textBoxGear.Text = "Gear: R" .. tostring(a1.currentReverseGear)
            else
                a1.textBoxGear.Text = "Gear: 1"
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
        local speedKeepSign_2 = a1.speedKeepSign
        textBoxSpeed.Text = v6
            .. (tostring((math.floor(speedKeepSign_2 / (if not shared.metric then 1.61 else 1) + 0.5))))
                .. v5

        if next(a1.speedcontrolled) then
            for k, v in pairs(a1.speedcontrolled) do
                if v:GetAttribute("DeactivateAboveKPH")
                    and v:GetAttribute("TargetAngle")
                    and v:FindFirstChild("HingeConstraint") then
                    v1 = math.floor(a1.speedKeepSign / 1 + 0.5)

                    if not (v:GetAttribute("DeactivateAboveKPH") < v1) then
                        v.HingeConstraint.TargetAngle = v:GetAttribute("TargetAngle")
                    else
                        v.HingeConstraint.TargetAngle = 0
                    end
                end
            end
        end

        local lastcheck = a1.lastcheck or tick()
        a1.lastcheck = lastcheck

        if 3 <= tick() - a1.lastcheck then
            local v10
            a1.lastcheck = tick()

            for k2, i in pairs(a1.chassis:GetDescendants()) do
                if i:IsA("Folder") then
                    for k3, j in pairs(i:GetDescendants()) do
                        if j.ClassName:match("Value")
                            and j:GetAttribute("Orig") ~= nil
                            and (j:GetAttribute("Orig")) ~= j.Value then
                            a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                        end
                    end
                end

                if i:IsA("BodyPosition") then
                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                end

                if i:IsA("BodyGyro") and not i:HasTag("q") then
                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 1)
                end
            end

            if _G.menu then
                a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)
            end

            for k4, k5 in pairs(workspace.Vehicles:GetDescendants()) do
                if k5:IsA("BasePart") then
                    if not k5:GetAttribute("MaterialChanged")
                        and not a1.cs:GetTagged("MonitoredVehicle")[1] then
                        if k5:IsA("BasePart")
                            and k5:GetAttribute("origname")
                            and k5.Name ~= k5:GetAttribute("origname") then
                            v10 = a1.chassis.WheelsFolder

                            if not k5:IsDescendantOf(v10) then
                                a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)
                                return
                            end
                        end

                        continue
                    end

                    a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)

                    return
                end

                if k5:IsA("BasePart")
                    and k5:GetAttribute("origname")
                    and k5.Name ~= k5:GetAttribute("origname") then
                    v10 = a1.chassis.WheelsFolder

                    if not k5:IsDescendantOf(v10) then
                        a1._r:FireServer(a1.engineSound.Pitch, a1.whirSound.Pitch, a1.engineSound, a1.whirSound, a1.eq, a1.eq.LowGain, a1.eq.MidGain, a1.eq.HighGain, a1.trackSoundSlow.Pitch, a1.trackSoundFast.Pitch, a1.trackSoundSlow, a1.trackSoundFast, workspace.Gravity, a1.engineSound.RollOffMinDistance, a1.hullModel:GetAttribute("HullAim"), a1.hullModel:GetAttribute("NeutralSteer"), a1.turretModel:GetAttribute("ReloadMultiplier"), a1.turretModel:GetAttribute("RangefinderType"), 2)
                        return
                    end
                end
            end
        end
    end)
    table.insert(shared.chassisConns, v1)
end

return v1