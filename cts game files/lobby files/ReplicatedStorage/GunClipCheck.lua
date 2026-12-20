-- Script path: game:GetService("ReplicatedStorage").GunClipCheck
-- Decompile time: 7.09 ms

local u0 = {step = 2, front_half = 90, min_arc = 10}

local function around(a1, a2, a3) -- Line: 12
    return (CFrame.new(a1)) * CFrame.fromAxisAngle(a2, (math.rad(a3)))
        * CFrame.new(-a1)
end

function u0.check(a1) -- Line: 17; upvalues: u0 (val)
    local v1 = a1.Turret:FindFirstChild(a1.TurretStr.Value)
    local v2 = a1.Gun:FindFirstChild(a1.GunStr.Value)
    local v3 = a1.Hull:FindFirstChild(a1.HullStr.Value)
    local Cannon = v2 and v2:FindFirstChild("Cannon", true)
    v2 = a1:FindFirstChild("HullNode")
    local AlignPartHz = a1.Turret:FindFirstChild("AlignPartHz")
    local AlignPartVt = a1.Turret:FindFirstChild("AlignPartVt")
    local HingeConstraint = AlignPartVt and AlignPartVt:FindFirstChildOfClass("HingeConstraint")

    if v1
        and Cannon
        and v3
        and v2
        and AlignPartHz
        and HingeConstraint
        and HingeConstraint.Attachment0 then
        local Position, Unit_2
        local v4 = string.split(v1.Config.HzLimits.Value:gsub("%s", ""), ",")
        local v5 = tonumber(v4[1]) or 0
        local v6 = tonumber(v4[2]) or 0

        if v3:GetAttribute("TD") == true and (math.abs(v5)) < 45 and (math.abs(v6)) < 45 then
            return {warn = false, front_arc = 0, skipped = true}
        end

        local UpVector = AlignPartHz.CFrame.UpVector
        local WorldPosition = HingeConstraint.Attachment0.WorldPosition
        local WorldAxis = HingeConstraint.Attachment0.WorldAxis
        local CFrame_2 = Cannon.CFrame
        v3 = Cannon.Size.Z / 2
        local Z = CFrame_2:PointToObjectSpace(WorldPosition).Z
        local v7 = math.abs(v3 - Z)
        local u363 = Vector3.new(0, 0, if not (math.abs(-v3 - Z) < v7) then -1 else 1)

        local function flat(a1) -- Line: 47; upvalues: UpVector (val)
            return (a1 - UpVector * a1:Dot(UpVector)).Unit
        end

        local function elevation(a1) -- Line: 50; upvalues: u363 (val), UpVector (val)
            return (math.deg((math.asin(((a1:VectorToWorldSpace(u363)):Dot(UpVector))))))
        end

        local v8 = math.deg((math.asin(((CFrame_2:VectorToWorldSpace(u363)):Dot(UpVector)))))
        v7 = -(if not (v8
            < math.deg((math.asin(((((CFrame.new(WorldPosition)) * CFrame.fromAxisAngle(WorldAxis, 0.017453292519943295) * CFrame.new(-WorldPosition) * CFrame_2):VectorToWorldSpace(u363)):Dot(UpVector)))))) then
            -1
        else
            1)
            * v8
        v1 = (CFrame.new(WorldPosition))
            * CFrame.fromAxisAngle(WorldAxis, (math.rad(v7)))
            * CFrame.new(-WorldPosition)
            * CFrame_2
        local LookVector = v2.CFrame.LookVector
        local Unit = (LookVector - UpVector * LookVector:Dot(UpVector)).Unit
        v8 = Instance.new("Part")
        v8.Anchored = true
        v8.CanCollide = false
        v8.CanQuery = false
        v8.CanTouch = false
        v8.Transparency = 1
        v8.Size = Cannon.Size
        v8.Parent = workspace
        local v9 = OverlapParams.new()
        v9.FilterType = Enum.RaycastFilterType.Include
        v9.FilterDescendantsInstances = {a1.Hull}
        local v10 = 360 <= v6 - v5
        local v11 = 0
        local v12 = math.max(v5, -180)
        local v13 = math.min(v6, 180)
        local v14 = v13 - (v10 and u0.step or 0)
        local step_2 = u0.step

        for i = v12, v14, step_2 do
            Position = AlignPartHz.Position
            v8.CFrame = (CFrame.new(Position))
                * CFrame.fromAxisAngle(UpVector, (math.rad(i)))
                * CFrame.new(-Position)
                * v1
            v13 = #workspace:GetPartsInPart(v8, v9)

            if v13 > 0 then
                v13 = v8.CFrame:VectorToWorldSpace(u363)
                Unit_2 = (v13 - UpVector * v13:Dot(UpVector)).Unit

                if (math.abs((math.deg((math.atan2((Unit:Cross(Unit_2)):Dot(UpVector), (Unit:Dot(Unit_2))))))))
                    <= u0.front_half then
                    v11 = v11 + 1
                end
            end
        end

        v8:Destroy()

        local v15 = v11 * u0.step

        return {skipped = false, warn = u0.min_arc <= v15, front_arc = v15}
    end

    return nil
end

return u0