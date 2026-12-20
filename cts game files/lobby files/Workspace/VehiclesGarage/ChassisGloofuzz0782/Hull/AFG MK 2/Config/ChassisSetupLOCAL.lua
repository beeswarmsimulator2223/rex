-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisSetupLOCAL
-- Decompile time: 8.78 ms

game:GetService("PhysicsService")

local u5 = {}

local function createFollowHinge(a1) -- Line: 8
    local v1 = Instance.new("HingeConstraint", a1)
    v1.Name = "FollowHinge"
    v1.ActuatorType = Enum.ActuatorType.Motor
    v1.MotorMaxTorque = 100

    return v1
end

function u5.InitValues(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 18; upvalues: u5 (val)
    function u5.Folders()
        -- Line: 19
        -- upvalues: a1 (val), a6 (val), a8 (val), a3 (val), a4 (val), a10 (val), a2 (val), a5 (val), a11 (val)
        local CFrame_2, Children_3, Children_4, Position, Wheel, X, Y, Z, Z_2, _next_2, _next_3, new_2, v1, v2, v3,
            v4, v5, v6, v7, v8, v9, v10
        local v11 = a1.Hull[a1.HullStr.Value]
        local WheelsFolder = a1:FindFirstChild("WheelsFolder")
        local _next = next
        local Children, Children_2 = a1.WheelsFolder:GetChildren()

        for k, v in _next, Children, Children_2 do
            v.Parent = WheelsFolder
            Wheel = v.Wheel
            v8 = {}
            v7 = {}
            v10 = nil
            _next_2 = next
            Children_3, Children_4 = v:GetChildren()

            for k2, i in _next_2, Children_3, Children_4 do
                if i:GetAttribute("WheelFollow") then
                    table.insert(v8, i)
                end

                if i.Name == "WheelRoller" then
                    table.insert(v7, i)
                end

                if i:IsA("Part") and i.Name == "Wheel" then
                    v10 = i
                end
            end

            table.sort(
                v8,
                function(a1_2, a2) -- Line: 44; upvalues: a1 (upval)
                    return (a1.HullNode.CFrame:ToObjectSpace(a1_2.CFrame)).Position.Z
                        < a1.HullNode.CFrame:ToObjectSpace(a2.CFrame).Position.Z
                end
            )

            v9 = v8[1]
            CFrame_2 = v8[1].CFrame
            Y = v8[1].Size.Y
            _next_3 = next
            v1 = nil

            for k3, j in _next_3, v8, v1 do
                if k3 ~= 1 then
                    v2 = Instance.new("Part", v)
                    v2.Name = "Wheel"

                    if not a1:GetAttribute("Server") then
                        v2.CollisionGroup = "5WHEELS"
                    else
                        v2.CollisionGroup = "5WHEELSSERVER"
                    end

                    v2.Transparency = 1
                    v2.CFrame = a1.HullNode.CFrame
                        * a1.HullNode.CFrame:ToObjectSpace(j.CFrame)
                    v2.Shape = Enum.PartType.Ball
                    v2.Size = Vector3.new(j.Size.Y + a6 * 2, j.Size.Y + a6 * 2, j.Size.Y + a6 * 2)
                    j.Name = "WheelFollow"

                    if j:GetAttribute("WHAT") then
                        v2:SetAttribute("WHAT", "cuh")
                    end

                    j.Transparency = 0
                    v3 = Instance.new("ObjectValue", j)
                    v3.Name = "ObjVal"
                    v3.Value = v2

                    if v.Name == "Left" then
                        CFrame_2 = CFrame_2 * CFrame.Angles(0, 3.141592653589793, 0)
                    end

                    Position = (CFrame_2:ToObjectSpace(j.CFrame)).Position
                    v2.CustomPhysicalProperties = PhysicalProperties.new(3 / (Y / 2) ^ 3, a8 * 1, 0, 1, 100)
                    v4 = Instance.new("Attachment", a1.HullNode)
                    v6 = a1.HullNode.CFrame:ToObjectSpace(j.CFrame)
                    new_2 = CFrame.new
                    X = Position.X
                    v4.Position = v6
                        * new_2(X * (if v.Name ~= "Left" then -1 else 1), a3, 0).Position
                    v4.Orientation = Vector3.new(0, 0, -90)
                    v3 = Instance.new("CylindricalConstraint", a1.HullNode)
                    v3.Name = "DriveHinge" .. v.Name
                    v3.LimitsEnabled = true
                    v3.LowerLimit = 0.2 + a4
                    v3.UpperLimit = a3 + a4 + 0.2
                    v3.Attachment0 = v4
                    v3.AngularActuatorType = Enum.ActuatorType.Motor
                    v3.MotorMaxTorque = a10
                    v3.InclinationAngle = 90
                    v5 = Instance.new("ObjectValue", j)
                    v5.Name = "CylRef"
                    v5.Value = v3
                    Z = a1.HullNode.CFrame:ToObjectSpace(j.CFrame).Position.Z
                    v5 = Instance.new("Attachment", v2)
                    v3.Attachment1 = v5
                    v3 = Instance.new("SpringConstraint", a1.HullNode)
                    v3.Name = k3 .. v.Name .. "Spring"
                    v3.Damping = math.clamp(a2, 0, 3000)
                    v3.FreeLength = a3 + a4
                    Z_2 = (a1.HullNode.CFrame:ToObjectSpace(j.CFrame)).Position.Z
                    v3.Stiffness = math.clamp(a5 + a11 * a5 * Z_2, 0, a5 * 2)
                    v3.MaxForce = v3.Stiffness * 2
                    v3.Attachment0 = v4
                    v3.Attachment1 = v5
                    v6 = Instance.new("AlignOrientation", v2)
                    v6.RigidityEnabled = true
                    v6.ReactionTorqueEnabled = true
                    v6.Attachment0 = v2.Attachment
                    v6.Attachment1 = v10.Attachment
                    v6.MaxTorque = a10
                    v6.Responsiveness = 200
                end
            end
        end
    end

    function u5.Mounts() -- Line: 127
    end
end

return u5