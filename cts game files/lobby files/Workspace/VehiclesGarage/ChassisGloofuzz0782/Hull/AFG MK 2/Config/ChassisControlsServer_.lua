-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisControlsServer_
-- Decompile time: 62.73 ms

return {
    Init = function(a1) -- Line: 3
        local v1
        game:GetService("PathfindingService")

        local Parent = script.Parent.Parent
        local Parent_2 = Parent.Parent.Parent
        local HullNode = Parent_2.HullNode

        local function findGroundPosition(a1) -- Line: 12
            local v1 = RaycastParams.new()
            v1.ExcludeInstances = {workspace.Vehicles, workspace.VehiclesSim}
            v1.IgnoreWater = true
            v1.CollisionGroup = "2MAP"
            local v2 = Ray.new(a1, (Vector3.new(0, -100, 0)))
            local v3 = workspace:Raycast(a1, v2.Direction, v1)

            print(v3)

            if v3 then
                return v3.Position
            end

            return nil
        end

        local function makePart(a1, a2, a3) -- Line: 27
            if not a2 then
                a2 = Vector3.new(0.5, 0.5, 0.5)
            end

            local v1 = if a3 then a3 else Color3.fromRGB(255, 0, 255)
            local Part = Instance.new("Part")
            Part.Position = a1
            Part.Size = a2
            Part.Material = Enum.Material.Neon
            Part.Color = v1
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.CollisionGroup = "1IGNORED"
            Part.Parent = workspace.Projectiles

            return Part
        end

        game.ReplicatedStorage:WaitForChild("ReplicatorChassis", 5)
        game:GetService("Players")
        game:GetService("Debris")

        local RunService = game:GetService("RunService")
        local Value_4 = script.Parent.ForwardGears.Value
        local Value_5 = script.Parent.ReverseGears.Value
        local Value_6 = script.Parent.SpringStiffness.Value
        local Value_7 = script.Parent.SpringDamping.Value
        local Value_8 = script.Parent.SpringBias.Value
        local Value_9 = script.Parent.SpringLength.Value
        local Value_10 = script.Parent.SpringLengthOffset.Value
        local Value_11 = script.Parent.FrontWheelTrackOffsetStuds.Value
        local Value_12 = script.Parent.RearWheelTrackOffsetStuds.Value
        local u1176 = math.rad(script.Parent.TurnSpeed.Value)
        local Value_14 = script.Parent.WheelFriction.Value
        local Y = Parent_2.WheelsFolder.Left.Wheel.Size.Y
        local v2 = math.abs((Parent_2.HullNode.CFrame:ToObjectSpace(Parent_2.WheelsFolder.Left.Wheel.CFrame)).Position.X)
        local u1185 = Y / 2
        local u1179 = script.Parent.Acceleration.Value / u1185
        local u1188 = script.Parent.Torque.Value * u1185
        local v3 = 0
        local _next = next
        local Descendants, Descendants_2 = Parent.Wheels:GetDescendants()

        for k, v in _next, Descendants, Descendants_2 do
            if v:IsA("Part") then
                table.insert(
                    {},
                    v
                )
            end
        end

        local v4 = Parent_2.Turret[Parent_2.TurretStr.Value]
        local v5 = Parent.Config.SpringLength.Value
            + Parent.Config.SpringLengthOffset.Value

        Parent_2.Turret:WaitForChild("GyroPartVt")
        Parent_2.Turret:WaitForChild("GyroPartHz")

        local NumberValue = Instance.new("NumberValue")
        local _next_2 = next
        local Children, Children_2 = Parent_2.WheelsFolder.Left:GetChildren()

        for k2, i in _next_2, Children, Children_2 do
            if i.Name == "Wheel" then
                v3 = v3 + 1
            end
        end

        local v6 = nil
        local u1199 = nil
        local u1189 = {}
        local _next_3 = next
        local v7, v8 = Parent_2.Hull:WaitForChild(Parent_2.HullStr.Value):GetDescendants()

        for k3, j in _next_3, v7, v8 do
            if not j:IsA("Sound") then
                if j:IsA("Attachment") then
                    if j.Name == "Exhaust" then
                        v1 = j:FindFirstChildWhichIsA("ParticleEmitter")

                        if v1 then
                            u1189[v1] = {v1.Rate, v1.Lifetime}
                        end
                    elseif j.Name == "DroneScript" then
                        require(j)
                    end
                elseif not j:IsA("BasePart") then
                    if j.Name == "DroneScript" then
                        require(j)
                    end
                elseif j.Name == "Exhaust" then
                    v1 = j:FindFirstChildWhichIsA("ParticleEmitter")

                    if v1 then
                        u1189[v1] = {v1.Rate, v1.Lifetime}
                    end
                elseif j.Name == "DroneScript" then
                    require(j)
                end
            elseif j.Name == "Engine" then
                v6 = j
            elseif j.Name ~= "Whir" and j.Name == "Whine" then
                u1199 = j
            end
        end

        v6:WaitForChild("EqualizerSoundEffect")

        local Value = v6:WaitForChild("DivFactor").Value
        local Value_2 = v6:WaitForChild("IdlePitch").Value

        v6:WaitForChild("DistortionSoundEffect")

        local v9 = {}
        v1 = {}
        local u1052 = {v9, v1}
        local v10 = {}
        local v11 = {}
        local v12 = {}
        local v13 = {}
        local v14 = next
        local v15, v16 = HullNode:GetChildren()

        for k4, k5 in v14, v15, v16 do
            if k5:IsA("CylindricalConstraint") and string.find(k5.Name, "DriveHinge") then
                if not string.find(k5.Name, "Left") then
                    table.insert(v1, k5)
                else
                    table.insert(v9, k5)
                end
            end
        end

        v1 = require(game.ReplicatedStorage.RoPID)
        v14 = {}
        v15 = {}
        v16 = next
        local v17, v18 = Parent_2.HullNode:GetChildren()

        for k6, n in v16, v17, v18 do
            if n.Name == "RollerFollowLeft" then
                table.insert(v10, n)
            elseif n.Name == "RollerFollowRight" then
                table.insert(v11, n)
            elseif string.find(n.Name, "LeftSpring") then
                table.insert(v12, n)
            elseif string.find(n.Name, "RightSpring") then
                table.insert(v13, n)
            end

            if n:IsA("LineForce") then
                table.insert(v14, n)

                v9 = (Parent_2.HullNode.CFrame:ToObjectSpace(n.Attachment1.WorldCFrame)).Position.Z
                table.insert(v15, (v1.new(Value_6, 0, Value_7, 0, (math.clamp(Value_6 + Value_8 * Value_6 * v9, 0, Value_6 * 2)))))
            end
        end

        v15 = false

        if Parent_2.Hull[Parent_2.HullStr.Value]:GetAttribute("HullAim") == true then
            v15 = Parent_2.Hull[Parent_2.HullStr.Value]:GetAttribute("TD") == true
        end

        if v15 then
            v16 = next
            v17, v18 = Parent_2.Hull:GetDescendants()

            for k7, m in v16, v17, v18 do
                if m:IsA("BasePart") and m.CollisionGroup == "4BODY" then
                    m.CollisionGroup = "9MYBODY2"
                end
            end
        else
            v16 = next
            v17, v18 = Parent_2.Hull:GetDescendants()

            for k8, i5 in v16, v17, v18 do
                if i5:IsA("BasePart") and i5.CollisionGroup == "4BODY" then
                    i5.CollisionGroup = "9MYBODY"
                end
            end
        end

        table.sort(
            v12,
            function(a1, a2) -- Line: 172
                return a1.Name < a2.Name
            end
        )

        table.sort(
            v13,
            function(a1, a2) -- Line: 178
                return a1.Name < a2.Name
            end
        )

        table.sort(
            {},
            function(a1, a2) -- Line: 184; upvalues: Parent_2 (val)
                return (Parent_2.HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    < Parent_2.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
            end
        )

        table.sort(
            {},
            function(a1, a2) -- Line: 190; upvalues: Parent_2 (val)
                return (Parent_2.HullNode.CFrame:ToObjectSpace(a1.CFrame)).Position.Z
                    < Parent_2.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
            end
        )

        v14 = Parent:GetAttribute("HullAim")
        local v19 = string.split(v4.Config.VtLimits.Value, ",")
        local v20 = Vector3.new(0, 10, 0) / u1185
        local u410 = v1.new(v20.X, v20.Y, v20.Z, u1176 * -3 / u1185 * v2, u1176 * 3 / u1185 * v2)

        v1.new(10, 10, 0, -3, 3)

        if v14 then
            v1.new(16, 0, 8, u1176 * -1.5 / u1185 * v2, u1176 * 1.5 / u1185 * v2)

            if not v15 then
                v19[1] = -0.08726646259971647
                v19[2] = 0.08726646259971647

                v1.new(0, 0.5, 0, v19[1], v19[2])
            else
                v19[1] = (math.rad(v19[1]))
                v19[2] = (math.rad(v19[2]))

                v1.new(0, 4, 0, v19[1], v19[2])
            end
        end

        local u469 = string.split(Value_4, ",")
        local u480 = string.split(Value_5, ",")

        for k9, i6 in next, u469 do
            u469[k9] = (tonumber(i6))
        end

        for k10, i7 in next, u480 do
            u480[k10] = (tonumber(i7))
        end

        local Value_3 = script.Parent.NeutralTime.Value
        local u506 = 0
        local u507 = 0
        local u508 = 0
        local u509 = 0
        local u510 = 0
        local u511 = 0
        local u512 = 0
        local u513 = 1
        local u514 = 0
        local u515 = 1
        local u516 = 0
        local u517 = false
        local u518 = 1
        local u519 = 1
        local u520 = 0
        local v21 = Parent.Config.TrackWidth.Value
        local v22 = Parent.Config.TrackThickness.Value
        local IntValue = Instance.new("IntValue")
        v21 = (IntValue.Changed:Connect(function(a1) -- Line: 251; upvalues: u1199 (ref)
        end))

        table.insert(shared["chassisConns" .. a1.Name], v21)

        local function brakeState() -- Line: 258; upvalues: u512 (ref), a1 (val), NumberValue (val), u509 (ref)
            if u512 > 3 and shared["throttle" .. a1.Name] < 0 then
                return true
            end

            if u512 < -3 and 0 < shared["throttle" .. a1.Name] then
                return true
            end

            if shared["throttle" .. a1.Name] == 0 then
                if 0 < NumberValue.Value and u509 + NumberValue.Value < -5 then
                    return true
                end

                if NumberValue.Value < 0 and 5 < u509 + NumberValue.Value then
                    return true
                end
            end

            return false
        end

        local function setWheelAO(a1_2) -- Line: 266; upvalues: Parent_2 (val), a1 (val)
            local AlignOrientation = a1_2:FindFirstChildWhichIsA("AlignOrientation")

            if not AlignOrientation then
                return
            end

            local v1 = true

            if Parent_2:GetAttribute("Dead") ~= true then
                v1 = shared["repairing" .. a1.Name]

                if not v1 then
                    v1 = true

                    if shared["driverMult" .. a1.Name] ~= 0 then
                        v1 = true

                        if shared["engineMult" .. a1.Name] ~= 0 then
                            v1 = true

                            if shared["transMult" .. a1.Name] ~= 0 then
                                v1 = false
                            end
                        end
                    end
                end
            end

            if AlignOrientation then
                if v1 then
                    AlignOrientation.Enabled = false
                    return
                end

                AlignOrientation.Enabled = true
            end
        end

        local function rotSpeed()
            -- Line: 281
            -- upvalues: Parent_2 (val), u507 (ref), u1185 (val), u508 (ref), setWheelAO (val), u509 (ref), u510 (ref)
            -- upvalues: u511 (ref), u512 (ref), u517 (ref), u519 (ref), u469 (val), Value (val), u518 (ref)
            -- upvalues: Value_2 (val), u480 (val), a1 (val), NumberValue (val), brakeState (val), u520 (ref)
            -- upvalues: u1189 (val), u1199 (ref)
            local Left = Parent_2.WheelsFolder:FindFirstChild("Left")
            local Right = Parent_2.WheelsFolder:FindFirstChild("Right")

            if Left and Right then
                u507 = Left.Wheel.CFrame:vectorToObjectSpace(Left.Wheel.AssemblyAngularVelocity).X
                    * u1185
                u508 = Right.Wheel.CFrame:vectorToObjectSpace(Right.Wheel.AssemblyAngularVelocity).X
                    * u1185
                local _next = next
                local Children, Children_2 = Left:GetChildren()

                for k, v in _next, Children, Children_2 do
                    setWheelAO(v)
                end

                local _next_2 = next
                local Children_3, Children_4 = Right:GetChildren()

                for k2, i in _next_2, Children_3, Children_4 do
                    setWheelAO(i)
                end

                u509 = (u507 + u508) / 2
                u510 = ((math.abs(u507)) + math.abs(u508)) / 2
                u511 = Parent_2.HullNode.AssemblyLinearVelocity.Magnitude
                u512 = -Parent_2.HullNode.CFrame:vectorToObjectSpace(Parent_2.HullNode.AssemblyLinearVelocity).Z
                u519 = if u517 then
                    Value_2
                else
                    if not (u509 < 0) then
                        math.clamp(u510 / u480[1] / Value * u518 + Value_2, 0, 1 / Value + Value_2)
                    else
                        math.clamp(u510 / u469[1] / Value * u518 + Value_2, 0, 1 / Value + Value_2)

                if u517 then
                    u520 = 0

                    for k3, j in next, u1189 do
                        k3.Rate = j[1]
                        k3.Lifetime = j[2]
                    end
                else
                    local new, v1

                    if shared["throttle" .. a1.Name] ~= 0 then
                        if not brakeState() then
                            u520 = math.clamp(u510 / u469[1] * u518 * 0.6, 0, 0.6)

                            for k4, k5 in next, u1189 do
                                k4.Rate = k5[1] * 2
                                new = NumberRange.new
                                v1 = k5[2].Min * 2
                                k4.Lifetime = new(v1, k5[2].Max * 2)
                            end
                        else
                            u520 = 0

                            for k6, n in next, u1189 do
                                k6.Rate = n[1]
                                k6.Lifetime = n[2]
                            end
                        end
                    elseif shared["steer" .. a1.Name] ~= 0 then
                        if not brakeState() then
                            u520 = math.clamp(u510 / u469[1] * u518 * 0.6, 0, 0.6)

                            for k7, m in next, u1189 do
                                k7.Rate = m[1] * 2
                                new = NumberRange.new
                                v1 = m[2].Min * 2
                                k7.Lifetime = new(v1, m[2].Max * 2)
                            end
                        else
                            u520 = 0

                            for k8, i5 in next, u1189 do
                                k8.Rate = i5[1]
                                k8.Lifetime = i5[2]
                            end
                        end
                    elseif NumberValue.Value == 0 then
                        u520 = 0

                        for k9, i6 in next, u1189 do
                            k9.Rate = i6[1]
                            k9.Lifetime = i6[2]
                        end
                    elseif not brakeState() then
                        u520 = math.clamp(u510 / u469[1] * u518 * 0.6, 0, 0.6)

                        for k10, i7 in next, u1189 do
                            k10.Rate = i7[1] * 2
                            new = NumberRange.new
                            v1 = i7[2].Min * 2
                            k10.Lifetime = new(v1, i7[2].Max * 2)
                        end
                    else
                        u520 = 0

                        for k11, i8 in next, u1189 do
                            k11.Rate = i8[1]
                            k11.Lifetime = i8[2]
                        end
                    end
                end

                return u507, u508, u509, u510, u511
            end
        end

        function v12() -- Line: 329; upvalues: a1 (val), u512 (ref)
            if 0 < shared["throttle" .. a1.Name] and u512 > -3 then
                return "forward"
            end

            if u512 >= 3 then
                return "forward"
            end

            if shared["throttle" .. a1.Name] < 0 and u512 < 3 then
                return "reverse"
            end

            if u512 <= -3 then
                return "reverse"
            end

            return false
        end

        local u564 = 0
        local u565 = 0
        local u566 = 0
        local u568 = 1
        local u569 = false
        local u574 = Parent:GetAttribute("FloatForce")
        local u575 = false
        local u584 = nil
        local u604 = nil
        local u610 = nil
        local u616 = nil

        if u574 then
            u584 = Instance.new("Part", Parent_2)
            u584.CollisionGroup = "1IGNORED"
            u584.CanCollide = false
            u584.CanQuery = false
            u584.CanTouch = false
            u584.Anchored = true
            v11 = Instance.new("Attachment", u584)
            HullNode.zoox.Attachment1 = v11
            HullNode.zooy.Attachment1 = v11
            u604 = v1.new(u574 / 25, u574 / 25, 0)
            u610 = v1.new(u574 / 25, u574 / 25, 0)
            u616 = v1.new(u574, u574, 0)
        end

        local u617 = nil
        local u630 = Parent:FindFirstChild("DroneScript", true)

        if not u630 then
            u630 = Parent:FindFirstChild("Flight", true)
        end

        local u637 = nil
        local u643 = nil

        if not u630 then
            u637 = Instance.new("AlignOrientation")
            u637.Name = "SteerAO"
            u643 = Parent.Config.HullWeight.Value * 40000
            u637.MaxTorque = u643
            u637.MaxAngularVelocity = 30
            u637.Responsiveness = 5
            u637.Mode = Enum.OrientationAlignmentMode.OneAttachment
            u637.AlignType = Enum.AlignType.PrimaryAxisPerpendicular
            u637.PrimaryAxis = Vector3.new(1, 0, 0)
            u637.CFrame = HullNode.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
            u637.Attachment0 = HullNode.VectorForceRecoil
            u637.Parent = Parent_2
        end

        local u666 = (Parent:GetAttribute("NeutralSteer"))

        local function DriveHinges(a1_2, a2, a3, a4)
            -- Line: 384
            -- upvalues: u569 (ref), HullNode (val), u574 (val), Parent (val), a1 (val), u575 (ref), u617 (ref)
            -- upvalues: u616 (ref), u604 (ref), u610 (ref), Parent_2 (val), u1052 (val), u512 (ref), brakeState (val)
            -- upvalues: u511 (ref), u1188 (val), u1179 (val), u568 (ref), u666 (val), u1185 (val), u517 (ref)
            local _next_2, v1, v2, v3, v4, v5, v6

            if u569 then
                a2 = -a2
            end

            local v7 = HullNode.CFrame:VectorToObjectSpace(HullNode.AssemblyLinearVelocity)
            local v8 = HullNode.CFrame:VectorToObjectSpace(HullNode.AssemblyAngularVelocity)

            if u574 then
                local Attribute = Parent:GetAttribute("WaterSpeed")
                local v9 = -shared["steer" .. a1.Name] * 1

                if shared["steer" .. a1.Name] == 0 then
                    v9 = 0
                end

                if u575 then
                    if u617 ~= shared["steer" .. a1.Name] then
                        u616._integral = 0
                    end

                    u617 = shared["steer" .. a1.Name]
                end

                if not u575 then
                    HullNode.Left.VectorForce.Force = Vector3.new(0, 0, 0)
                    HullNode.Right.VectorForce.Force = Vector3.new(0, 0, 0)
                    u604._integral = 0
                    u610._integral = 0
                    u616._integral = 0
                else
                    local v10, v11, v12

                    if a1_2 ~= 0 then
                        v6 = math.clamp(math.sign(a1_2) * 25, -Attribute, Attribute)
                        v12 = math.clamp(math.sign(a1_2) * 25, -Attribute, Attribute)
                        v10 = u616:Calculate(v9, v8.Y, a3)
                        v11 = u604
                        HullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (v11:Calculate(v6, v7.Z, a3) + v10)
                        v11 = u610
                        HullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (v11:Calculate(v12, v7.Z, a3) - v10)
                    elseif shared["steer" .. a1.Name] == 0 then
                        HullNode.Left.VectorForce.Force = Vector3.new(0, 0, 0)
                        HullNode.Right.VectorForce.Force = Vector3.new(0, 0, 0)
                        u604._integral = 0
                        u610._integral = 0
                        u616._integral = 0
                    else
                        v6 = math.clamp(math.sign(a1_2) * 25, -Attribute, Attribute)
                        v12 = math.clamp(math.sign(a1_2) * 25, -Attribute, Attribute)
                        v10 = u616:Calculate(v9, v8.Y, a3)
                        v11 = u604
                        HullNode.Left.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (v11:Calculate(v6, v7.Z, a3) + v10)
                        v11 = u610
                        HullNode.Right.VectorForce.Force = Vector3.new(0, 0, 1)
                            * (v11:Calculate(v12, v7.Z, a3) - v10)
                    end
                end
            end

            Parent_2.HullNode.CFrame:vectorToObjectSpace(Parent_2.HullNode.AssemblyAngularVelocity)

            local _next = next
            v6 = nil
            local v13, v14 = a1_2, a4

            for k, v in _next, u1052, v6 do
                _next_2 = next
                v1 = nil

                for k2, i in _next_2, v, v1 do
                    v8 = if not (0 < shared["throttle" .. a1.Name]) then
                        if not (u512 >= 3) then
                            if not (shared["throttle" .. a1.Name] < 0) then
                                if not (u512 <= -3) then false else "reverse"
                            else
                                if u512 < 3 then "reverse" else if not (u512 <= -3) then false else "reverse"
                        else
                            "forward"
                    else
                        if u512 > -3 then
                            "forward"
                        else
                            if not (u512 >= 3) then
                                if not (shared["throttle" .. a1.Name] < 0) then
                                    if not (u512 <= -3) then false else "reverse"
                                else
                                    if u512 < 3 then
                                        "reverse"
                                    else
                                        if not (u512 <= -3) then false else "reverse"
                            else
                                "forward"
                    v7 = not brakeState() and shared["steer" .. a1.Name] ~= 0
                    v2 = if k ~= 1 then 1 else 1
                    v3 = true

                    if Parent_2:GetAttribute("Dead") ~= true then
                        v3 = shared["repairing" .. a1.Name]
                    end

                    if u511 < 3 and shared["steer" .. a1.Name] ~= 0 then end

                    if v8 == "forward" or v8 == "reverse" then
                        v4 = u1188 * v14
                        i.MotorMaxTorque = v4 * shared["DestroTorque" .. a1.Name]
                        v4 = u1179 * v14
                        i.MotorMaxAngularAcceleration = v4 + u568
                    end

                    if v7 then
                        i.MotorMaxTorque = 500000 * shared["DestroTorque" .. a1.Name]
                        i.MotorMaxAngularAcceleration = 100
                    end

                    if shared["steer" .. a1.Name] ~= 0
                        and shared["throttle" .. a1.Name] == 0
                        and u511 < 6 then
                        v13 = 0
                    end

                    if u666 then
                        v4 = v13 / u1185
                        v5 = if k ~= 1 then -1 else 1
                        i.AngularVelocity = v4 + a2 * v5
                    elseif k ~= 1 then
                        if not u569 then
                            v4 = math.min(v13 / u1185 - math.min(a2, 0) * 2, 0)
                            i.AngularVelocity = v4 - math.max(a2, 0) * 2
                        else
                            v4 = math.max(v13 / u1185 - math.max(a2, 0) * 2, 0)
                            i.AngularVelocity = v4 - math.min(a2, 0) * 2
                        end
                    elseif not u569 then
                        v4 = math.min(v13 / u1185 + math.max(a2, 0) * 2, 0)
                        i.AngularVelocity = v4 + math.min(a2, 0) * 2
                    else
                        v4 = math.max(v13 / u1185 + math.min(a2, 0) * 2, 0)
                        i.AngularVelocity = v4 + math.max(a2, 0) * 2
                    end

                    if brakeState() then
                        v4 = shared["steer" .. a1.Name]

                        if v4 * (if k ~= 1 then -1 else 1) <= 0 or v2 == 0 or v3 then
                            i.AngularVelocity = 0
                            i.MotorMaxTorque = 500000
                            i.MotorMaxAngularAcceleration = 50 / u1185
                        end
                    elseif v2 == 0 or v3 then
                        i.AngularVelocity = 0
                        i.MotorMaxTorque = 500000
                        i.MotorMaxAngularAcceleration = 50 / u1185
                    end

                    if u517 and not brakeState() and shared["steer" .. a1.Name] == 0 then
                        i.MotorMaxAngularAcceleration = 2 / u1185
                        i.AngularVelocity = 0
                    end

                    if shared["driverMult" .. a1.Name] == 0
                        or shared["engineMult" .. a1.Name] == 0
                        or shared["transMult" .. a1.Name] == 0
                        or Parent_2:GetAttribute("Dead") == true then
                        i.MotorMaxAngularAcceleration = 20 / u1185
                        i.MotorMaxTorque = 500000
                        i.AngularVelocity = 0
                    end
                end
            end
        end

        local function decideGearForward(a1_2, a2)
            -- Line: 479
            -- upvalues: u469 (val), u513 (ref), u514 (ref), a1 (val), u517 (ref), u511 (ref), u518 (ref)
            -- upvalues: IntValue (val)
            local v1 = -a2

            if u469[u513] * 0.7 < v1 then
                u514 = u514 + a1_2
            else
                if u513 ~= 1 then
                    if -a2 < tonumber(u469[(math.clamp(u513 - 1, 1, 999))] * 0.3) then
                        u513 = math.clamp(u513 - 1, 1, (math.clamp(math.floor(#u469 * shared["transMult" .. a1.Name] + 0.5), 1, 999)))
                        u517 = true
                    end
                end

                u514 = 0
            end

            if u514 >= 2 or u469[u513] + a2 < 1 then
                v1 = u511

                if u469[1] / 1.4 < v1 and u513 ~= #u469 then
                    u513 = math.clamp(u513 + 1, 1, (math.clamp(math.floor(#u469 * shared["transMult" .. a1.Name] + 0.5), 1, 999)))
                    u517 = true
                    u514 = 0
                end
            end

            u518 = u469[1] / u469[u513]
            IntValue.Value = u513
        end

        local function decideGearReverse(a1_2, a2)
            -- Line: 498
            -- upvalues: u480 (val), u515 (ref), u516 (ref), a1 (val), u517 (ref), u511 (ref), u518 (ref)
            -- upvalues: IntValue (val)
            if u480[u515] * 0.7 < a2 then
                u516 = u516 + a1_2
            else
                if u515 ~= 1 then
                    if a2 < tonumber(u480[(math.clamp(u515 - 1, 1, 999))] * 0.3) then
                        u515 = math.clamp(u515 - 1, 1, (math.clamp(math.floor(#u480 * shared["transMult" .. a1.Name] + 0.5), 1, 999)))
                        u517 = true
                    end
                end

                u516 = 0
            end

            if u516 >= 2 or u480[u515] - a2 < 1 then
                local v1 = u511

                if u480[1] / 1.4 < v1 and u515 ~= #u480 then
                    u515 = math.clamp(u515 + 1, 1, (math.clamp(math.floor(#u480 * shared["transMult" .. a1.Name] + 0.5), 1, 999)))
                    u517 = true
                    u516 = 0
                end
            end

            u518 = u480[1] / u480[u515]
            IntValue.Value = u515
        end

        local u749 = 0
        local u750 = 0
        local u751 = 0
        local u752 = 0
        local u754 = Vector3.new()
        local u755 = true
        local u756 = true
        local u757 = true
        local v23 = RunService.Stepped:Connect(function(a1_2, a2)
            -- Line: 524
            -- upvalues: Parent_2 (val), u754 (ref), rotSpeed (val), a1 (val), u512 (ref), u569 (ref), u565 (ref)
            -- upvalues: u410 (val), u1176 (val), u630 (val), u751 (ref), u637 (ref), u575 (ref), u643 (ref)
            -- upvalues: HullNode (val), u566 (ref), u469 (val), u513 (ref), u480 (val), u515 (ref), u517 (ref)
            -- upvalues: u506 (ref), Value_3 (val), u564 (ref), u510 (ref), u749 (ref), NumberValue (val), u755 (ref)
            -- upvalues: u757 (ref), u756 (ref), u750 (ref), u1179 (val), u568 (ref), u511 (ref), u752 (ref)
            -- upvalues: u1185 (val), DriveHinges (val), u574 (val), Parent (val), u584 (ref), decideGearForward (val)
            -- upvalues: u509 (ref), decideGearReverse (val)
            if Parent_2:FindFirstChild("HullNode") then
                local v1
                local v2 = Parent_2.HullNode.CFrame:vectorToObjectSpace(Parent_2.HullNode.AssemblyAngularVelocity)
                local v3 = Parent_2.HullNode.CFrame:vectorToObjectSpace(Parent_2.HullNode.AssemblyLinearVelocity)
                u754 = v3

                rotSpeed()

                if shared["throttle" .. a1.Name] < 0 and u512 < 0 then
                    u569 = true
                end

                if u569 then
                    if shared["throttle" .. a1.Name] ~= 0 then
                        if 0 < shared["throttle" .. a1.Name] then
                            u569 = false
                        end
                    elseif u512 > 0 or 0 < shared["throttle" .. a1.Name] then
                        u569 = false
                    end
                end

                local Y = v2.Y

                if u569 then
                    Y = -v2.Y
                end

                if shared["steer" .. a1.Name] == 0 then
                    if shared["steer" .. a1.Name] == 0 then
                        u565 = 0
                        u410._pastErr = 0
                        u410._integral = 0
                    end
                elseif not (10 < (math.abs(u565))) then
                    u565 = u410:Calculate(u1176 * -shared["steer" .. a1.Name] * 1, Y, a2)
                else
                    u410._pastErr = 0
                    u410._integral = 0
                end

                if not u630 then
                    if u565 == 0 then
                        u751 = u751 - a2
                        v1 = u637
                        local v4 = not u575 and math.clamp(u643, 0, 10000000) or 0
                        v1.MaxTorque = v4
                    else
                        u751 = 0.4
                        u637.MaxTorque = 0
                    end

                    if u751 > 0
                        or shared["rightTrackDestroyedMult" .. a1.Name] == 0
                        or shared["leftTrackDestroyedMult" .. a1.Name] == 0 then
                        u637.CFrame = HullNode.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                    end

                    if shared["rightTrackDestroyedMult" .. a1.Name] == 0 then
                        u637.Enabled = false
                    elseif shared["leftTrackDestroyedMult" .. a1.Name] ~= 0 then
                        u637.Enabled = true
                    else
                        u637.Enabled = false
                    end
                end

                if 0 < shared["throttle" .. a1.Name] then
                    u566 = -u469[u513]
                elseif shared["throttle" .. a1.Name] < 0 then
                    u566 = u480[u515]
                elseif shared["throttle" .. a1.Name] == 0 then
                    u566 = 0
                end

                if u517 == true then
                    u506 = u506 + a2
                    v1 = u506

                    if math.clamp(Value_3 / shared["transMult" .. a1.Name], 0, 3) < v1 then
                        u517 = false
                        u506 = 0
                    end
                end

                u564 = u566
                v2 = 1.05 - math.clamp(u510 / u469[#u469], 0, 1)

                if shared["steer" .. a1.Name] == 0 then
                    u750 = 0
                    u749 = u512
                else
                    if math.abs(u512) < u749 then
                        u749 = u512
                    end

                    if 0 < shared["throttle" .. a1.Name] then
                        u755 = true
                        u757 = true

                        if u756 then
                            u750 = 0
                            u756 = false
                        end

                        u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * math.clamp((u469[#u469] - u511 * 2) / u469[#u469], -1, 1), 0, (1 / 0))
                        u564 = math.clamp(-u749 - u750, -u469[#u469], u469[#u469])
                    elseif shared["throttle" .. a1.Name] ~= 0 then
                        if shared["throttle" .. a1.Name] < 0 then
                            u756 = true
                            u755 = true

                            if u757 then
                                u750 = 0
                                u757 = false
                            end

                            u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * -math.clamp((u480[#u480] - u511 * 2) / u480[#u480], -1, 1), 0, (1 / 0))
                            u564 = math.clamp(-u749 + u750, -u480[#u480], u480[#u480])
                        elseif shared["throttle" .. a1.Name] ~= 0 or not (NumberValue.Value < 0) then
                            u756 = true
                            u757 = true

                            if u755 then
                                u750 = 0
                                u755 = false
                            end

                            u564 = -u749
                        else
                            u756 = true
                            u755 = true

                            if u757 then
                                u750 = 0
                                u757 = false
                            end

                            u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * -math.clamp((u480[#u480] - u511 * 2) / u480[#u480], -1, 1), 0, (1 / 0))
                            u564 = math.clamp(-u749 + u750, -u480[#u480], u480[#u480])
                        end
                    elseif 0 < NumberValue.Value then
                        u755 = true
                        u757 = true

                        if u756 then
                            u750 = 0
                            u756 = false
                        end

                        u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * math.clamp((u469[#u469] - u511 * 2) / u469[#u469], -1, 1), 0, (1 / 0))
                        u564 = math.clamp(-u749 - u750, -u469[#u469], u469[#u469])
                    elseif shared["throttle" .. a1.Name] < 0 then
                        u756 = true
                        u755 = true

                        if u757 then
                            u750 = 0
                            u757 = false
                        end

                        u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * -math.clamp((u480[#u480] - u511 * 2) / u480[#u480], -1, 1), 0, (1 / 0))
                        u564 = math.clamp(-u749 + u750, -u480[#u480], u480[#u480])
                    elseif shared["throttle" .. a1.Name] ~= 0 or not (NumberValue.Value < 0) then
                        u756 = true
                        u757 = true

                        if u755 then
                            u750 = 0
                            u755 = false
                        end

                        u564 = -u749
                    else
                        u756 = true
                        u755 = true

                        if u757 then
                            u750 = 0
                            u757 = false
                        end

                        u750 = math.clamp(u750 + a2 * (u1179 * v2 + u568) * -math.clamp((u480[#u480] - u511 * 2) / u480[#u480], -1, 1), 0, (1 / 0))
                        u564 = math.clamp(-u749 + u750, -u480[#u480], u480[#u480])
                    end
                end

                u752 = if shared["throttle" .. a1.Name] == 0 then
                    0
                else
                    math.clamp(u752 + a2 / 2, 0, 1)
                u568 = (math.clamp(10 / math.abs(v3.Z) - 1, 0, 10)) / u1185 * 5
                    * u752

                if shared["throttle" .. a1.Name] == 0 and NumberValue.Value ~= 0 then
                    u564 = shared["steer" .. a1.Name] ~= 0
                        and (math.sign(u564))
                            * math.min(math.abs(u564), (math.abs(NumberValue.Value)))
                        or -NumberValue.Value
                end

                DriveHinges(u564, u565, a2, v2)

                if u574 then
                    v2 = HullNode.Position + Vector3.new(0, 10, 0)
                    local v5 = RaycastParams.new()
                    v5.IgnoreWater = false
                    v5.ExcludeInstances = {Parent_2}
                    v1 = workspace:Raycast(v2, Vector3.new(-0, -10, -0), v5)
                    u575 = v1 and v1.Material == Enum.Material.Water

                    if u575 then
                        local Position = u575 and v1.Position or HullNode.Position
                        v2 = Position + Vector3.new(0, Parent:GetAttribute("FloatHeightOffset"), 0)
                        local Unit = ((v2 + HullNode.CFrame.LookVector - v2) * Vector3.new(1, 0, 1)).Unit
                        local Unit_2 = Unit:Cross((Vector3.new(0, 1, 0))).Unit
                        local Unit_3 = (Unit_2:Cross(Unit)).Unit
                        local v6 = (math.rad((math.sin(a1_2 * 0.6)) * 0.5 + 2.5))
                            * math.sin(a1_2 * 0.6)
                        local v7 = (math.rad((math.cos(a1_2 * 0.6)) * 0.5 + 2.5))
                            * math.cos(a1_2 * 0.6 + 0.7853981633974483)
                        local v8 = CFrame.fromMatrix(v2, Unit_2, Unit_3, Unit)
                        local v9 = CFrame.Angles(v6 + (math.sign(v3.Z)) * math.sqrt((math.abs(v3.Z))) / (u574 / 1500), 0, v7)
                        u584.CFrame = v8 * v9
                    end

                    HullNode.zoox.Enabled = u575
                    HullNode.zooy.Enabled = u575
                end

                if u517 == false then
                    if (if not (0 < shared["throttle" .. a1.Name]) then
                        if not (u512 >= 3) then
                            if not (shared["throttle" .. a1.Name] < 0) then
                                if not (u512 <= -3) then false else "reverse"
                            else
                                if u512 < 3 then "reverse" else if not (u512 <= -3) then false else "reverse"
                        else
                            "forward"
                    else
                        if u512 > -3 then
                            "forward"
                        else
                            if not (u512 >= 3) then
                                if not (shared["throttle" .. a1.Name] < 0) then
                                    if not (u512 <= -3) then false else "reverse"
                                else
                                    if u512 < 3 then
                                        "reverse"
                                    else
                                        if not (u512 <= -3) then false else "reverse"
                            else
                                "forward")
                        == "forward" then
                        decideGearForward(a2, u509)
                        return
                    end

                    if (if not (0 < shared["throttle" .. a1.Name]) then
                        if not (u512 >= 3) then
                            if not (shared["throttle" .. a1.Name] < 0) then
                                if not (u512 <= -3) then false else "reverse"
                            else
                                if u512 < 3 then "reverse" else if not (u512 <= -3) then false else "reverse"
                        else
                            "forward"
                    else
                        if u512 > -3 then
                            "forward"
                        else
                            if not (u512 >= 3) then
                                if not (shared["throttle" .. a1.Name] < 0) then
                                    if not (u512 <= -3) then false else "reverse"
                                else
                                    if u512 < 3 then
                                        "reverse"
                                    else
                                        if not (u512 <= -3) then false else "reverse"
                            else
                                "forward")
                        == "reverse" then
                        decideGearReverse(a2, u509)
                    end
                end
            end
        end)

        table.insert(shared["chassisConns" .. a1.Name], v23)

        v23 = shared
        v23["steer" .. a1.Name] = 0
    end,
}