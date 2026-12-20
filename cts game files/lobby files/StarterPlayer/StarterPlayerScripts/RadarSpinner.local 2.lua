-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["RadarSpinner.local 2"]
-- Decompile time: 28.02 ms

local RunService = game:GetService("RunService")
local _workspace = workspace

local function findChassis(a1) -- Line: 6
    local Parent = a1.Parent

    while Parent do
        if Parent:IsA("Model") and Parent:FindFirstChild("HullNode") then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

local u7 = {}

local function captureOffsets(a1, a2) -- Line: 20
    local v = a1.v
    local panMotor = a1.panMotor
    local identity = a2.Part1 and a2.Part1.CFrame:ToObjectSpace(v.CFrame)
        or CFrame.identity
    a1.dishOff = identity
    local identity_2 = panMotor
        and panMotor.Part1
            and a2.Part0 and panMotor.Part1.CFrame:ToObjectSpace(a2.Part0.CFrame)
        or CFrame.identity
    a1.holderOff = identity_2
end

local function register(a1) -- Line: 26; upvalues: u7 (val), findChassis (val), captureOffsets (val)
    if u7[a1] then
        return
    end

    local Parent = a1.Parent

    if Parent and Parent:IsA("BasePart") then
        local v1 = findChassis(Parent)
        local v2 = {}

        if v1 then
            for i, v in ipairs(v1:GetDescendants()) do
                if v:IsA("Folder") and v.Name == "Deploy" and v:GetAttribute("DeployRadar") ~= nil then
                    table.insert(v2, v)
                end
            end
        end

        local v3 = {
            angle = 0,
            sweepDir = 1,
            v = Parent,
            chassis = v1,
            folds = v2,
            panMotor = Parent:FindFirstChild("PanMotor"),
        }
        captureOffsets(v3, a1)

        u7[a1] = v3
    end
end

for i, v in ipairs(_workspace:GetDescendants()) do
    if v:IsA("Motor6D") and v.Name == "SpinMotor" then
        register(v)
    end
end

_workspace.DescendantAdded:Connect(function(a1) -- Line: 48; upvalues: register (val)
    if a1:IsA("Motor6D") and a1.Name == "SpinMotor" then
        register(a1)
    end
end)

_workspace.DescendantRemoving:Connect(function(a1) -- Line: 51; upvalues: u7 (val)
    if u7[a1] then
        u7[a1] = nil
    end
end)

local function angDiff(a1, a2) -- Line: 55
    local v1 = (a1 - a2) % 360

    if v1 > 180 then
        v1 = v1 - 360
    end

    return v1
end

local function aimAngleAboutX(a1, a2, a3) -- Line: 61
    local RightVector = a1.RightVector
    local v1 = a2 - RightVector * a2:Dot(RightVector)
    local v2 = a3 - a1.Position
    v2 = v2 - RightVector * v2:Dot(RightVector)

    if not (v1.Magnitude < 0.0001) and not (v2.Magnitude < 0.0001) then
        local Unit = v1.Unit
        local Unit_2 = v2.Unit

        return (math.atan2(RightVector:Dot((Unit:Cross(Unit_2))), (math.clamp(Unit:Dot(Unit_2), -1, 1))))
    end

    return 0
end

local function lookRot(a1) -- Line: 71
    return CFrame.lookAt(Vector3.new(0, 0, 0), a1, if not (0.999 < (math.abs(a1.Y))) then Vector3.new(0, 1, 0) else Vector3.new(0, 0, 1))
end

local function aimTransform(a1, a2, a3) -- Line: 80
    local v1 = a1:PointToObjectSpace(a3)

    if v1.Magnitude < 0.0001 then
        return CFrame.identity
    end

    local Unit = v1.Unit
    local v2 = if not (0.999 < (math.abs(Unit.Y))) then
        Vector3.new(0, 1, 0)
    else
        Vector3.new(0, 0, 1)
    local v3 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v2)
    v2 = if not (0.999 < (math.abs(a2.Y))) then
        Vector3.new(0, 1, 0)
    else
        Vector3.new(0, 0, 1)

    return v3 * CFrame.lookAt(Vector3.new(0, 0, 0), a2, v2):Inverse()
end

local function isOperational(a1) -- Line: 86
    if not (#a1.folds > 0) then
        return a1.v:GetAttribute("RadarOn") ~= false
    end

    for i, v in ipairs(a1.folds) do
        if v:GetAttribute("FullyStowed") ~= true then
            return false
        end
    end

    return true
end

local function isDead(a1) -- Line: 96
    if a1.chassis and a1.chassis:GetAttribute("Dead") == true then
        return true
    end

    local Attribute = a1.v:GetAttribute("Health")
    local v1 = false

    if Attribute ~= nil then
        v1 = Attribute <= 0
    end

    return v1
end

local function lockedTargetPos(a1) -- Line: 102
    local TrackTarget = a1:FindFirstChild("TrackTarget")
    local Value = TrackTarget

    if Value then
        Value = TrackTarget.Value
    end

    if Value and Value.Parent then
        if Value:IsA("BasePart") then
            return Value.Position
        end

        if Value:IsA("Model") then
            local success, err = pcall(function() -- Line: 108; upvalues: Value (val)
                return Value:GetPivot()
            end)

            if success then
                return err.Position
            end
        end

        return nil
    end

    return nil
end

RunService.Heartbeat:Connect(function(a1)
    -- Line: 114
    -- upvalues: u7 (val), lockedTargetPos (val), captureOffsets (val), isOperational (val), aimAngleAboutX (val)
    local Angles_5, Attribute, LookVector_2, LookVector_3, Transform, Transform_4, Transform_5, Transform_6, Unit,
        angle, angle_2, identity, identity_2, panMotor, v, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15

    for k, i in pairs(u7) do
        if not k.Parent then
            u7[k] = nil
        elseif i.v.Parent then
            v = i.v
            v15 = v:GetAttribute("Track") == true and lockedTargetPos(v) or nil
            panMotor = i.panMotor

            if v14 then
                if not panMotor or not panMotor.Parent then
                    panMotor = v:FindFirstChild("PanMotor")

                    if panMotor then
                        i.panMotor = panMotor
                        captureOffsets(i, k)
                    end
                end
            end

            if not i.chassis or i.chassis:GetAttribute("Dead") ~= true then
                Attribute = i.v:GetAttribute("Health")
                v2 = false

                if Attribute ~= nil then
                    v2 = Attribute <= 0
                end
            else
                v2 = true
            end

            if not v2 then
                if not v14 then
                    if v15 then
                        v2 = math.clamp(v1 * 2, 0, 1)

                        if not panMotor or not panMotor.Parent or not panMotor.Part0 then
                            if k.Part0 then
                                LookVector_3 = ((k.C1:Inverse()) * i.dishOff).LookVector
                                Transform_5 = k.Transform
                                v8 = (k.Part0.CFrame * k.C0):PointToObjectSpace(v15)

                                if not (v8.Magnitude < 0.0001) then
                                    Unit = v8.Unit
                                    v11 = if not (0.999 < (math.abs(Unit.Y))) then
                                        Vector3.new(0, 1, 0)
                                    else
                                        Vector3.new(0, 0, 1)
                                    v9 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v11)
                                    v11 = if not (0.999 < (math.abs(LookVector_3.Y))) then
                                        Vector3.new(0, 1, 0)
                                    else
                                        Vector3.new(0, 0, 1)
                                    identity = v9
                                        * CFrame.lookAt(Vector3.new(0, 0, 0), LookVector_3, v11):Inverse()
                                else
                                    identity = CFrame.identity
                                end

                                k.Transform = Transform_5:Lerp(identity, v2)
                            end
                        elseif k.Part0 then
                            v3 = panMotor.Part0.CFrame * panMotor.C0
                            panMotor.Transform = panMotor.Transform:Lerp(CFrame.Angles(aimAngleAboutX(v3, (v3 * panMotor.C1:Inverse() * i.holderOff * k.C0 * k.C1:Inverse() * i.dishOff).LookVector, v15), 0, 0), v2)
                            v4 = k.Part0.CFrame * k.C0
                            LookVector_2 = (v4 * k.C1:Inverse() * i.dishOff).LookVector
                            Transform_4 = k.Transform
                            v7 = CFrame.Angles(aimAngleAboutX(v4, LookVector_2, v15), 0, 0)
                            k.Transform = Transform_4:Lerp(v7, v2)
                        elseif k.Part0 then
                            LookVector_3 = ((k.C1:Inverse()) * i.dishOff).LookVector
                            Transform_5 = k.Transform
                            v8 = (k.Part0.CFrame * k.C0):PointToObjectSpace(v15)

                            if not (v8.Magnitude < 0.0001) then
                                Unit = v8.Unit
                                v11 = if not (0.999 < (math.abs(Unit.Y))) then
                                    Vector3.new(0, 1, 0)
                                else
                                    Vector3.new(0, 0, 1)
                                v9 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v11)
                                v11 = if not (0.999 < (math.abs(LookVector_3.Y))) then
                                    Vector3.new(0, 1, 0)
                                else
                                    Vector3.new(0, 0, 1)
                                identity = v9
                                    * CFrame.lookAt(Vector3.new(0, 0, 0), LookVector_3, v11):Inverse()
                            else
                                identity = CFrame.identity
                            end

                            k.Transform = Transform_5:Lerp(identity, v2)
                        end
                    elseif not v14 or v:GetAttribute("Search") == true then
                        v2 = v:GetAttribute("HzAngle") or 360
                        v3 = math.deg((v:GetAttribute("SpinRate")) or 0)

                        if not isOperational(i) then
                            v4 = v:GetAttribute("RestTargetAngle") or 0
                            v5 = math.max(math.abs(v3), 30)

                            if not (v2 >= 360) then
                                angle_2 = i.angle
                                v9 = (v4 - i.angle) % 360

                                if v9 > 180 then
                                    v9 = v9 - 360
                                end

                                v10 = -v5 * v1
                                v11 = v5 * v1
                                i.angle = angle_2 + math.clamp(v9, v10, v11)
                            else
                                v6 = if not (v3 < 0) then 1 else -1

                                if not (180 < (v4 - i.angle) * v6 % 360) then
                                    angle = i.angle
                                    v11 = (v4 - i.angle) % 360

                                    if v11 > 180 then
                                        v11 = v11 - 360
                                    end

                                    v12 = -v5 * v1
                                    v13 = v5 * v1
                                    i.angle = angle + math.clamp(v11, v12, v13)
                                else
                                    i.angle = (i.angle + v3 * v1) % 360
                                end
                            end
                        elseif not (v2 < 360) then
                            i.angle = (i.angle + v3 * v1) % 360
                        else
                            v4 = v2 / 2
                            v5 = math.max(math.abs(v3), 1)
                            i.angle = i.angle + v5 * i.sweepDir * v1

                            if v4 <= i.angle then
                                i.angle = v4
                                i.sweepDir = -1
                            elseif i.angle <= -v4 then
                                i.angle = -v4
                                i.sweepDir = 1
                            end
                        end

                        Angles_5 = CFrame.Angles
                        v5 = math.rad(i.angle)
                        k.Transform = Angles_5(v5, 0, 0)
                    else
                        v2 = math.clamp(v1 * 2, 0, 1)
                        Transform_6 = k.Transform
                        identity_2 = CFrame.identity
                        k.Transform = Transform_6:Lerp(identity_2, v2)

                        if panMotor and panMotor.Parent then
                            panMotor.Transform = panMotor.Transform:Lerp(CFrame.identity, v2)
                        end
                    end
                elseif not isOperational(i) then
                    v2 = math.clamp(v1 * 2, 0, 1)
                    Transform = k.Transform
                    v5 = CFrame.Angles(math.rad((k:GetAttribute("RestTargetAngle")) or 0), 0, 0)
                    k.Transform = Transform:Lerp(v5, v2)

                    if panMotor and panMotor.Parent then
                        panMotor.Transform = panMotor.Transform:Lerp(CFrame.Angles(math.rad((panMotor:GetAttribute("RestTargetAngle")) or 0), 0, 0), v2)
                    end
                elseif v15 then
                    v2 = math.clamp(v1 * 2, 0, 1)

                    if not panMotor or not panMotor.Parent or not panMotor.Part0 then
                        if k.Part0 then
                            LookVector_3 = ((k.C1:Inverse()) * i.dishOff).LookVector
                            Transform_5 = k.Transform
                            v8 = (k.Part0.CFrame * k.C0):PointToObjectSpace(v15)

                            if not (v8.Magnitude < 0.0001) then
                                Unit = v8.Unit
                                v11 = if not (0.999 < (math.abs(Unit.Y))) then
                                    Vector3.new(0, 1, 0)
                                else
                                    Vector3.new(0, 0, 1)
                                v9 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v11)
                                v11 = if not (0.999 < (math.abs(LookVector_3.Y))) then
                                    Vector3.new(0, 1, 0)
                                else
                                    Vector3.new(0, 0, 1)
                                identity = v9
                                    * CFrame.lookAt(Vector3.new(0, 0, 0), LookVector_3, v11):Inverse()
                            else
                                identity = CFrame.identity
                            end

                            k.Transform = Transform_5:Lerp(identity, v2)
                        end
                    elseif k.Part0 then
                        v3 = panMotor.Part0.CFrame * panMotor.C0
                        panMotor.Transform = panMotor.Transform:Lerp(CFrame.Angles(aimAngleAboutX(v3, (v3 * panMotor.C1:Inverse() * i.holderOff * k.C0 * k.C1:Inverse() * i.dishOff).LookVector, v15), 0, 0), v2)
                        v4 = k.Part0.CFrame * k.C0
                        LookVector_2 = (v4 * k.C1:Inverse() * i.dishOff).LookVector
                        Transform_4 = k.Transform
                        v7 = CFrame.Angles(aimAngleAboutX(v4, LookVector_2, v15), 0, 0)
                        k.Transform = Transform_4:Lerp(v7, v2)
                    elseif k.Part0 then
                        LookVector_3 = ((k.C1:Inverse()) * i.dishOff).LookVector
                        Transform_5 = k.Transform
                        v8 = (k.Part0.CFrame * k.C0):PointToObjectSpace(v15)

                        if not (v8.Magnitude < 0.0001) then
                            Unit = v8.Unit
                            v11 = if not (0.999 < (math.abs(Unit.Y))) then
                                Vector3.new(0, 1, 0)
                            else
                                Vector3.new(0, 0, 1)
                            v9 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v11)
                            v11 = if not (0.999 < (math.abs(LookVector_3.Y))) then
                                Vector3.new(0, 1, 0)
                            else
                                Vector3.new(0, 0, 1)
                            identity = v9
                                * CFrame.lookAt(Vector3.new(0, 0, 0), LookVector_3, v11):Inverse()
                        else
                            identity = CFrame.identity
                        end

                        k.Transform = Transform_5:Lerp(identity, v2)
                    end
                elseif not v14 or v:GetAttribute("Search") == true then
                    v2 = v:GetAttribute("HzAngle") or 360
                    v3 = math.deg((v:GetAttribute("SpinRate")) or 0)

                    if not isOperational(i) then
                        v4 = v:GetAttribute("RestTargetAngle") or 0
                        v5 = math.max(math.abs(v3), 30)

                        if not (v2 >= 360) then
                            angle_2 = i.angle
                            v9 = (v4 - i.angle) % 360

                            if v9 > 180 then
                                v9 = v9 - 360
                            end

                            v10 = -v5 * v1
                            v11 = v5 * v1
                            i.angle = angle_2 + math.clamp(v9, v10, v11)
                        else
                            v6 = if not (v3 < 0) then 1 else -1

                            if not (180 < (v4 - i.angle) * v6 % 360) then
                                angle = i.angle
                                v11 = (v4 - i.angle) % 360

                                if v11 > 180 then
                                    v11 = v11 - 360
                                end

                                v12 = -v5 * v1
                                v13 = v5 * v1
                                i.angle = angle + math.clamp(v11, v12, v13)
                            else
                                i.angle = (i.angle + v3 * v1) % 360
                            end
                        end
                    elseif not (v2 < 360) then
                        i.angle = (i.angle + v3 * v1) % 360
                    else
                        v4 = v2 / 2
                        v5 = math.max(math.abs(v3), 1)
                        i.angle = i.angle + v5 * i.sweepDir * v1

                        if v4 <= i.angle then
                            i.angle = v4
                            i.sweepDir = -1
                        elseif i.angle <= -v4 then
                            i.angle = -v4
                            i.sweepDir = 1
                        end
                    end

                    Angles_5 = CFrame.Angles
                    v5 = math.rad(i.angle)
                    k.Transform = Angles_5(v5, 0, 0)
                else
                    v2 = math.clamp(v1 * 2, 0, 1)
                    Transform_6 = k.Transform
                    identity_2 = CFrame.identity
                    k.Transform = Transform_6:Lerp(identity_2, v2)

                    if panMotor and panMotor.Parent then
                        panMotor.Transform = panMotor.Transform:Lerp(CFrame.identity, v2)
                    end
                end
            end
        else
            u7[k] = nil
        end
    end
end)