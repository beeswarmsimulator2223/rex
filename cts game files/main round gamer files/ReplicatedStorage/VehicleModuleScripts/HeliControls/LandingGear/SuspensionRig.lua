-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.LandingGear.SuspensionRig
-- Decompile time: 258.53 ms

local u0 = {}
u0.__index = u0
local u1 = {
    Mount = true,
    Slider = true,
    Arm = true,
    Carried = true,
    Telescope = true,
    Link = true,
}
local u2 = {MainLeft = true, MainRight = true, Nose = true}
local u3 = {"Light", "ParticleEmitter", "Beam", "Trail", "Fire", "Smoke", "Sparkles"}
u0.ROLES = u1
u0.WHEEL_NAMES = u2
u0.COPY_NAME = "SuspLocal"
u0.MIN_SLIDE_COS = 0.25

local function isEffect(a1) -- Line: 18; upvalues: u3 (val)
    for i, v in ipairs(u3) do
        if a1:IsA(v) then
            return true
        end
    end

    return false
end

local function arc(a1, a2) -- Line: 27
    local v1 = math.clamp(a1:Dot(a2), -1, 1)

    if v1 > 0.999999999 then
        return CFrame.identity
    end

    local v2 = a1:Cross(a2)

    if v2.Magnitude < 1e-06 then
        v2 = a1:Cross((Vector3.new(1, 0, 0)))

        if v2.Magnitude < 0.001 then
            v2 = a1:Cross((Vector3.new(0, 1, 0)))
        end
    end

    return CFrame.fromAxisAngle(v2.Unit, (math.acos(v1)))
end

local function frame(a1, a2, a3) -- Line: 42
    local Unit = a2.Unit
    local Unit_2 = (a3 - Unit * a3:Dot(Unit)).Unit

    return CFrame.fromMatrix(a1, Unit, Unit_2, Unit:Cross(Unit_2))
end

function u0.longAxis(a1) -- Line: 48
    local RightVector, v1
    local Size = a1.Size
    local CFrame_2 = a1.CFrame

    if not (Size.Y <= Size.X) then
        if not (Size.Z <= Size.Y) then
            RightVector = CFrame_2.LookVector
            v1 = Size.Z / 2
        else
            RightVector = CFrame_2.UpVector
            v1 = Size.Y / 2
        end
    elseif Size.Z <= Size.X then
        RightVector = CFrame_2.RightVector
        v1 = Size.X / 2
    elseif not (Size.Z <= Size.Y) then
        RightVector = CFrame_2.LookVector
        v1 = Size.Z / 2
    else
        RightVector = CFrame_2.UpVector
        v1 = Size.Y / 2
    end

    return RightVector, CFrame_2.Position + RightVector * v1, CFrame_2.Position - RightVector * v1
end

function u0.distanceToPart(a1, a2) -- Line: 61
    local v1 = a2.CFrame:PointToObjectSpace(a1)
    local v2 = a2.Size / 2

    return (v1 - Vector3.new(math.clamp(v1.X, -v2.X, v2.X), math.clamp(v1.Y, -v2.Y, v2.Y), (math.clamp(v1.Z, -v2.Z, v2.Z)))).Magnitude
end

function u0.gearXform(a1, a2) -- Line: 68
    if a1 and a1.animated then
        return a1.anim:Xform(a1.bone, 1 - a2)
    end

    if a1 and not (a2 >= 1) then
        return (CFrame.new(a1.pivot))
            * CFrame.fromAxisAngle(a1.axis, a1.angle * (1 - a2))
            * CFrame.new(-a1.pivot)
    end

    return CFrame.identity
end

function u0.findWheels(a1) -- Line: 78; upvalues: u2 (val)
    local v1
    local v2 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and u2[v.Name] then
            v1 = v2[v.Name]

            if not v1 or not v1:FindFirstChild("RestPos") and v:FindFirstChild("RestPos") then
                v2[v.Name] = v
            end
        end
    end

    local v3 = {}

    for i2, i3 in ipairs(a1:GetDescendants()) do
        if v2[i3.Name] == i3 then
            table.insert(v3, i3)
        end
    end

    return v3
end

function u0.findLegs(a1) -- Line: 97
    local Parent, v1
    local v2 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "Gear" then
            Parent = v.Parent
            v1 = false

            while Parent do
                if Parent == a1 then
                    break
                end

                v1 = v1 or Parent:IsA("BasePart") and Parent.Name == "Gear"
                Parent = Parent.Parent
            end

            if not v1 then
                table.insert(v2, v)
            end
        end
    end

    return v2
end

function u0.context(a1, a2) -- Line: 114; upvalues: u0 (val)
    local CFrame_5, Magnitude, RestPos, Rotate, Visual, v1, v2, v3, v4
    local CFrame_2 = a1.CFrame
    local v5 = {body = a1, suspLen = a2}
    v5.wheels = {}
    v5.gears = {}
    local Wheels = a1:FindFirstChild("Wheels")

    if not Wheels then
        return v5
    end

    for i, v in ipairs(u0.findWheels(Wheels)) do
        RestPos = v:FindFirstChild("RestPos")
        CFrame_5 = RestPos
            and (RestPos:IsA("BasePart") and RestPos.CFrame
                or RestPos:IsA("Attachment") and RestPos.WorldCFrame)

        if CFrame_5 then
            v1 = math.max(v.Size.X, v.Size.Y, v.Size.Z) * 0.5
            Visual = v:FindFirstChild("Visual")

            if Visual and not Visual:IsA("BasePart") then
                Visual = nil
            end

            table.insert(
                v5.wheels,
                {
                    part = v,
                    visual = Visual,
                    visualRadius = if not Visual then
                        0
                    else
                        math.max(Visual.Size.X, Visual.Size.Y, Visual.Size.Z)
                            * 0.5,
                    localOffset = CFrame_2:ToObjectSpace(CFrame_5).Position - Vector3.new(0, v1, 0),
                }
            )
        end
    end

    for i2, i3 in ipairs(u0.findLegs(Wheels)) do
        Rotate = i3:FindFirstChild("Rotate")

        if Rotate and Rotate:IsA("Attachment") then
            v2 = {part = i3}
            v2.restLocal = CFrame_2:ToObjectSpace(i3.CFrame)
            v2.pivot = CFrame_2:PointToObjectSpace(Rotate.WorldPosition)
            v2.axis = CFrame_2:VectorToObjectSpace(Rotate.WorldCFrame.RightVector).Unit
            v2.angle = math.rad((tonumber((i3:GetAttribute("Angle")))) or 90)
            v2.children = {}

            for i4, j in ipairs(i3:GetDescendants()) do
                if j:IsA("BasePart") then
                    table.insert(
                        v2.children,
                        {part = j, restLocal = CFrame_2:ToObjectSpace(j.CFrame)}
                    )
                end
            end

            table.insert(v5.gears, v2)

            v3 = nil
            v4 = nil

            for i5, k in ipairs(v5.wheels) do
                Magnitude = (k.part.Position - i3.Position).Magnitude

                if not v4 or Magnitude < v4 then
                    v3 = k
                    v4 = Magnitude
                end
            end

            if v3 and not v3.gear then
                v3.gear = v2
            end
        end
    end

    return v5
end

function u0.copyPart(a1) -- Line: 171
    local Archivable = a1.Archivable
    a1.Archivable = true
    local v1 = a1:Clone()
    a1.Archivable = Archivable

    for i, v in ipairs(v1:GetDescendants()) do
        if v:IsA("BasePart")
            or v:IsA("LuaSourceContainer")
            or v:IsA("JointInstance")
            or v:IsA("WeldConstraint")
            or v:IsA("Constraint")
            or v:IsA("ValueBase") then
            v:Destroy()
        end
    end

    for k in pairs(v1:GetAttributes()) do
        if string.sub(k, 1, 4) == "Susp" then
            v1:SetAttribute(k, nil)
        end
    end

    v1.Name = "SuspLocal"
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.Massless = true
    v1.Archivable = false

    return v1
end

local function objectValue(a1, a2) -- Line: 197
    local v1 = a1:FindFirstChild(a2)
    local Value = v1 and v1:IsA("ObjectValue") and v1.Value

    if Value and Value:IsA("BasePart") and Value ~= a1 then
        return Value
    end

    return nil
end

local function attachment(a1, a2) -- Line: 206
    local v1 = a1:FindFirstChild(a2)
    return v1 and v1:IsA("Attachment") and v1 or nil
end

local function armAngle(a1, a2) -- Line: 211
    if a1.R < 1e-06 then
        return 0
    end

    local v1 = math.clamp((a1.A + a2) / a1.R, -1, 1)

    if 0 <= a1.phi then
        return a1.phi - math.acos(v1)
    end

    return a1.phi + math.acos(v1)
end

function u0.new(a1, a2) -- Line: 222; upvalues: u1 (val), u0 (val)
    local Attribute, v1, v2
    local v3 = a2 or {}
    local Parent = a1.body:FindFirstAncestorWhichIsA("Model") or a1.body.Parent
    local v4 = {}
    local v5 = a1

    for i, v in ipairs(Parent:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "SuspLocal" then
            v2 = v:GetAttribute("SuspRole")
            Attribute = v:GetAttribute("SuspWheel")

            if u1[v2] and type(Attribute) == "string" then
                v1 = v4[Attribute] or {}
                v4[Attribute] = v1

                table.insert(v4[Attribute], v)
            end
        end
    end

    if next(v4) == nil then
        return nil
    end

    local v6 = {
        ctx = v5,
        options = v3,
        groups = {},
        problems = {},
        copies = {},
        hidden = {},
        effects = {},
        parts = {},
        cframes = {},
        tyreFollows = v3.tyreFollows ~= false,
    }
    local v7 = setmetatable(v6, u0)

    for i2, i3 in ipairs(v5.wheels) do
        v2 = v4[i3.part.Name]

        if v2 then
            table.sort(
                v2,
                function(a1, a2) -- Line: 254
                    return (a1:GetFullName()) < a2:GetFullName()
                end
            )

            table.insert(v7.groups, (v7:_buildGroup(i3, v2)))
        end
    end

    return v7
end

function u0:_problem(a2, a3) -- Line: 263
    table.insert(a2.problems, a3)
    table.insert(self.problems, a2.wd.part.Name .. ": " .. a3)
end

function u0:_buildGroup(a2, a3) -- Line: 268; upvalues: u0 (val)
    local Attribute, Magnitude, SuspAim, SuspParent, SuspPartner, SuspPivot, Unit_2, Unit_3, Value, Value_2, parent,
        parent_2, part_5, part_7, rest, rest_2, target, target_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local ctx = self.ctx
    local remap = self.options.remap

    if not remap then
        function remap(a1) -- Line: 270
            return a1
        end
    end

    local CFrame_2 = ctx.body.CFrame
    local v12 = nil

    for i, v in ipairs(a3) do
        if v:GetAttribute("SuspRole") == "Mount" then
            v12 = v
            break
        end
    end

    v12 = v12 or a2.gear and a2.gear.part or ctx.body
    local u1428 = remap(v12)
    local CFrame_3 = u1428.CFrame
    local v13 = a2.localOffset + Vector3.new(0, a2.visualRadius, 0)
    local v14 = 0

    if a2.visual and 0 < ctx.suspLen then
        v14 = math.clamp((CFrame_2:PointToObjectSpace(a2.visual.Position).Y - v13.Y) / ctx.suspLen, 0, 1)
    end

    local u1119 = {wd = a2, mount = u1428, c0 = v14}
    u1119.up = CFrame_3:VectorToObjectSpace(CFrame_2.UpVector)
    u1119.W0 = CFrame_3:PointToObjectSpace(CFrame_2 * (v13 + (Vector3.new(0, v14 * ctx.suspLen, 0))))
    u1119.elements = {}
    u1119.clipped = {}
    u1119.byPart = {}
    u1119.steps = {}
    u1119.problems = {}
    local clip = self.options.clip
    v13 = false

    if v12 ~= ctx.body then
        local SuspSteer = v12:FindFirstChild("SuspSteer")
        v13 = SuspSteer and SuspSteer:IsA("Attachment") and SuspSteer or nil
    end

    if v13 then
        local Unit = CFrame_3:VectorToObjectSpace(v13.WorldCFrame.RightVector).Unit

        if (Unit:Dot(u1119.up)) < 0 then
            Unit = -Unit
        end

        u1119.steer = {
            pivot = CFrame_3:PointToObjectSpace(v13.WorldPosition),
            axis = Unit,
            bodyRest = CFrame_2:ToObjectSpace(CFrame_3),
        }
        local v15 = v12:GetAttribute("GearAnimBone")

        if clip and type(v15) == "string" and clip.tracks[v15] then
            u1119.steer.bone = v15
        end

        if not self.options.dry then
            local steer = u1119.steer
            local v16 = if u1428 == v12 then self:_copy(v12) else u1428
            steer.copy = v16
        end
    end

    for i2, i3 in ipairs(a3) do
        v13 = i3:GetAttribute("SuspRole")

        if v13 ~= "Mount" then
            v12 = {part = i3, role = v13}
            v12.rest = CFrame_3:ToObjectSpace(i3.CFrame)
            v12.kids = {}
            rest = v12.rest
            rest_2 = v12.rest
            v12.now = rest
            v12.base = rest_2

            if clip then
                if v13 == "Slider" or v13 == "Arm" then
                    Attribute = i3:GetAttribute("GearAnimBone")

                    if type(Attribute) == "string" and clip.tracks[Attribute] then
                        v1 = CFrame_2:ToObjectSpace(i3.CFrame)
                        v12.clipBone = Attribute
                        v12.bodyRest = v1

                        table.insert(u1119.clipped, v12)
                    end
                end
            end

            u1119.byPart[i3] = v12
            table.insert(u1119.elements, v12)
        end
    end

    local function restOf(a1) -- Line: 338; upvalues: u1428 (val), u1119 (val), CFrame_3 (val)
        if a1 == u1428 then
            return CFrame.identity
        end

        local v1 = u1119.byPart[a1]

        if v1 then
            return v1.rest
        end

        return CFrame_3:ToObjectSpace(a1.CFrame)
    end

    local function parentOf(a1) -- Line: 348; upvalues: u1428 (val), u1119 (val), remap (val)
        local v1
        local part = a1.part
        local SuspParent = part:FindFirstChild("SuspParent")
        local Value = SuspParent and SuspParent:IsA("ObjectValue") and SuspParent.Value

        if not (if not Value then
            nil
        else
            if not Value:IsA("BasePart") then nil else if Value == part then nil else Value) then
            return u1428
        end

        if u1119.byPart[v1] then
            return v1
        end

        return (remap(v1))
    end

    local u1290 = {[u1428] = true}

    local function isReady(a1) -- Line: 357; upvalues: u1290 (val), u1119 (val)
        local v1 = true

        if u1290[a1] ~= true then
            v1 = u1119.byPart[a1] == nil
        end

        return v1
    end

    local v17 = {}

    for i4, j in ipairs(u1119.elements) do
        part_7 = j.part
        SuspParent = part_7:FindFirstChild("SuspParent")
        Value_2 = SuspParent and SuspParent:IsA("ObjectValue") and SuspParent.Value
        v3 = if not Value_2 then
            nil
        else
            if not Value_2:IsA("BasePart") then nil else if Value_2 == part_7 then nil else Value_2
        v2 = if v3 then if not u1119.byPart[v3] then remap(v3) else v3 else u1428
        j.parent = v2
        SuspPivot = j.part:FindFirstChild("SuspPivot")
        v2 = SuspPivot and SuspPivot:IsA("Attachment") and SuspPivot or nil

        if j.role == "Slider" then
            j.parent = u1428
            v4 = (if not v2 then CFrame_3:VectorToObjectSpace((u0.longAxis(j.part))) else CFrame_3:VectorToObjectSpace(v2.WorldCFrame.RightVector)):Dot(u1119.up)

            if (math.abs(v4)) < 0.25 then
                self:_problem(u1119, j.part.Name .. " slides almost sideways to the wheel's travel")

                v4 = if not (v4 < 0) then 0.25 else -0.25
            end

            Unit_2 = v3.Unit
            v6 = 1 / v4
            j.axis = Unit_2
            j.perTravel = v6

            table.insert(
                u1119.steps,
                {kind = "Slider", e = j}
            )

            u1290[j.part] = true
        elseif j.role ~= "Arm" then
            table.insert(v17, j)
        else
            j.parent = u1428

            if not v2 then
                _, v6, v7 = u0.longAxis(j.part)
                v5 = CFrame_3 * u1119.W0
                Magnitude = (v6 - v5).Magnitude
                v4 = (u1119.W0 - (CFrame_3:PointToObjectSpace(if not ((v7 - v5).Magnitude < Magnitude) then v7 else v6))):Cross(u1119.up)
                Unit_3 = if not (1e-06 < v4.Magnitude) then
                    CFrame_3:VectorToObjectSpace(CFrame_2.RightVector)
                else
                    v4.Unit
            else
                v3 = CFrame_3:PointToObjectSpace(v2.WorldPosition)
                Unit_3 = CFrame_3:VectorToObjectSpace(v2.WorldCFrame.RightVector).Unit
            end

            v5 = u1119.W0 - v3
            v6 = v5 - Unit_3 * v5:Dot(Unit_3)
            v7 = u1119.up:Dot(v6)
            v8 = u1119.up:Dot((Unit_3:Cross(v6)))
            v9 = math.sqrt(v7 * v7 + v8 * v8)
            v10 = math.atan2(v8, v7)
            j.P = v3
            j.h = Unit_3
            j.A = v7
            j.R = v9
            j.phi = v10

            if (math.abs(v8)) < math.max(v6.Magnitude, 1e-06) * 0.05 then
                self:_problem(u1119, j.part.Name .. "'s hinge can't lift the wheel (arm points along the travel)")
            end

            table.insert(
                u1119.steps,
                {kind = "Arm", e = j}
            )

            u1290[j.part] = true
        end
    end

    local v18 = {}
    local v19 = {}

    for i5, k in ipairs(v17) do
        if not v19[k] then
            if k.role == "Telescope" then
                part_5 = k.part
                SuspPartner = part_5:FindFirstChild("SuspPartner")
                Value = SuspPartner and SuspPartner:IsA("ObjectValue") and SuspPartner.Value
                v3 = if not Value then
                    nil
                else
                    if not Value:IsA("BasePart") then nil else if Value == part_5 then nil else Value
                v4 = v3 and u1119.byPart[v3]

                if not v4 or v4.role ~= k.role then
                    if k.role ~= "Telescope" or not v3 then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    else
                        SuspAim = k.part:FindFirstChild("SuspAim")

                        if (not SuspAim or not SuspAim:IsA("Attachment") or not SuspAim) and true then
                            self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                            table.insert(
                                v18,
                                {kind = "Carried", e = k}
                            )
                        elseif not v4 then
                            v19[k] = true
                            table.insert(
                                v18,
                                {
                                    kind = "Aim",
                                    e = k,
                                    target = if not v4 then remap(v3) else v3,
                                }
                            )
                        elseif v4.role == "Telescope" then
                            self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                            table.insert(
                                v18,
                                {kind = "Carried", e = k}
                            )
                        else
                            v19[k] = true
                            table.insert(
                                v18,
                                {
                                    kind = "Aim",
                                    e = k,
                                    target = if not v4 then remap(v3) else v3,
                                }
                            )
                        end
                    end
                elseif not v19[v4] then
                    v19[k] = true
                    v19[v4] = true

                    table.insert(
                        v18,
                        {kind = k.role, a = k, b = v4}
                    )
                elseif k.role ~= "Telescope" or not v3 then
                    self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                    table.insert(
                        v18,
                        {kind = "Carried", e = k}
                    )
                else
                    SuspAim = k.part:FindFirstChild("SuspAim")

                    if (not SuspAim or not SuspAim:IsA("Attachment") or not SuspAim) and true then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    elseif not v4 then
                        v19[k] = true
                        table.insert(
                            v18,
                            {
                                kind = "Aim",
                                e = k,
                                target = if not v4 then remap(v3) else v3,
                            }
                        )
                    elseif v4.role == "Telescope" then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    else
                        v19[k] = true
                        table.insert(
                            v18,
                            {
                                kind = "Aim",
                                e = k,
                                target = if not v4 then remap(v3) else v3,
                            }
                        )
                    end
                end
            elseif k.role ~= "Link" then
                table.insert(
                    v18,
                    {kind = "Carried", e = k}
                )
            else
                part_5 = k.part
                SuspPartner = part_5:FindFirstChild("SuspPartner")
                Value = SuspPartner and SuspPartner:IsA("ObjectValue") and SuspPartner.Value
                v3 = if not Value then
                    nil
                else
                    if not Value:IsA("BasePart") then nil else if Value == part_5 then nil else Value
                v4 = v3 and u1119.byPart[v3]

                if not v4 or v4.role ~= k.role then
                    if k.role ~= "Telescope" or not v3 then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    else
                        SuspAim = k.part:FindFirstChild("SuspAim")

                        if (not SuspAim or not SuspAim:IsA("Attachment") or not SuspAim) and true then
                            self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                            table.insert(
                                v18,
                                {kind = "Carried", e = k}
                            )
                        elseif not v4 then
                            v19[k] = true
                            table.insert(
                                v18,
                                {
                                    kind = "Aim",
                                    e = k,
                                    target = if not v4 then remap(v3) else v3,
                                }
                            )
                        elseif v4.role == "Telescope" then
                            self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                            table.insert(
                                v18,
                                {kind = "Carried", e = k}
                            )
                        else
                            v19[k] = true
                            table.insert(
                                v18,
                                {
                                    kind = "Aim",
                                    e = k,
                                    target = if not v4 then remap(v3) else v3,
                                }
                            )
                        end
                    end
                elseif not v19[v4] then
                    v19[k] = true
                    v19[v4] = true

                    table.insert(
                        v18,
                        {kind = k.role, a = k, b = v4}
                    )
                elseif k.role ~= "Telescope" or not v3 then
                    self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                    table.insert(
                        v18,
                        {kind = "Carried", e = k}
                    )
                else
                    SuspAim = k.part:FindFirstChild("SuspAim")

                    if (not SuspAim or not SuspAim:IsA("Attachment") or not SuspAim) and true then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    elseif not v4 then
                        v19[k] = true
                        table.insert(
                            v18,
                            {
                                kind = "Aim",
                                e = k,
                                target = if not v4 then remap(v3) else v3,
                            }
                        )
                    elseif v4.role == "Telescope" then
                        self:_problem(u1119, k.part.Name .. " is a " .. k.role .. " half without its partner; riding rigidly instead")

                        table.insert(
                            v18,
                            {kind = "Carried", e = k}
                        )
                    else
                        v19[k] = true
                        table.insert(
                            v18,
                            {
                                kind = "Aim",
                                e = k,
                                target = if not v4 then remap(v3) else v3,
                            }
                        )
                    end
                end
            end
        end
    end

    local function pinOf(a1, a2) -- Line: 432; upvalues: CFrame_3 (val), u0 (upval)
        local v1, v2
        local SuspPivot = a1.part:FindFirstChild("SuspPivot")
        local v3 = SuspPivot and SuspPivot:IsA("Attachment") and SuspPivot or nil

        if v3 then
            return CFrame_3:PointToObjectSpace(v3.WorldPosition)
        end

        _, v1, v2 = u0.longAxis(a1.part)
        local Position = a2.part.Position
        local Magnitude = (v1 - Position).Magnitude

        return CFrame_3:PointToObjectSpace(if not ((v2 - Position).Magnitude < Magnitude) then v2 else v1)
    end

    local function prepare(a1)
        -- Line: 442
        -- upvalues: u1428 (val), u1119 (val), CFrame_3 (val), self (val), pinOf (val), u0 (upval), CFrame_2 (val)
        local SuspKnee, identity_5, identity_6, identity_7, v1, v2, v3, v4, v5

        if a1.kind == "Carried" then
            local identity
            local e = a1.e
            local parent = a1.e.parent

            if parent ~= u1428 then
                local v6 = u1119.byPart[parent]
                identity = if not v6 then CFrame_3:ToObjectSpace(parent.CFrame) else v6.rest
            else
                identity = CFrame.identity
            end

            e.rel = (identity:Inverse()) * a1.e.rest

            return
        end

        if a1.kind == "Aim" then
            local identity_2, identity_3
            local e_2 = a1.e
            local SuspPivot = e_2.part:FindFirstChild("SuspPivot")
            local v7 = SuspPivot and SuspPivot:IsA("Attachment") and SuspPivot or nil
            e_2.q0 = CFrame_3:PointToObjectSpace(if not v7 then e_2.part.Position else v7.WorldPosition)
            local parent_2 = e_2.parent

            if parent_2 ~= u1428 then
                v7 = u1119.byPart[parent_2]
                identity_2 = if not v7 then CFrame_3:ToObjectSpace(parent_2.CFrame) else v7.rest
            else
                identity_2 = CFrame.identity
            end

            e_2.pin = identity_2:PointToObjectSpace(e_2.q0)
            local SuspAim = e_2.part:FindFirstChild("SuspAim")
            v1 = CFrame_3:PointToObjectSpace((SuspAim and SuspAim:IsA("Attachment") and SuspAim or nil).WorldPosition)
            local target = a1.target

            if target ~= u1428 then
                v3 = u1119.byPart[target]
                identity_3 = if not v3 then CFrame_3:ToObjectSpace(target.CFrame) else v3.rest
            else
                identity_3 = CFrame.identity
            end

            a1.aim = identity_3:PointToObjectSpace(v1)
            v2 = v1 - e_2.q0

            if v2.Magnitude < 0.0001 then
                self:_problem(u1119, e_2.part.Name .. " aims at its own pin")

                v2 = Vector3.new(0, 1, 0)
            end

            a1.v0 = v2.Unit

            return
        end

        if a1.kind == "Telescope" then
            local identity_4, parent_3

            for i5, k in ipairs({{a1.a, a1.b}, {a1.b, a1.a}}) do
                v3 = k[1]
                v3.q0 = pinOf(v3, k[2])
                parent_3 = v3.parent

                if parent_3 ~= u1428 then
                    v4 = u1119.byPart[parent_3]
                    identity_4 = if not v4 then
                        CFrame_3:ToObjectSpace(parent_3.CFrame)
                    else
                        v4.rest
                else
                    identity_4 = CFrame.identity
                end

                v3.pin = identity_4:PointToObjectSpace(v3.q0)
            end

            local v8 = a1.b.q0 - a1.a.q0

            if v8.Magnitude < 0.0001 then
                self:_problem(u1119, a1.a.part.Name .. " and " .. a1.b.part.Name .. " are pinned at the same point")

                v8 = Vector3.new(0, 1, 0)
            end

            a1.v0 = v8.Unit

            return
        end

        local a_2 = a1.a
        local b_2 = a1.b
        v1 = pinOf(a_2, b_2)
        v2 = pinOf(b_2, a_2)
        a_2.q0 = v1
        b_2.q0 = v2
        v1 = {}

        for i, v in ipairs({a_2, b_2}) do
            SuspKnee = v.part:FindFirstChild("SuspKnee")
            v5 = SuspKnee and SuspKnee:IsA("Attachment") and SuspKnee or nil

            if v5 then
                table.insert(v1, (CFrame_3:PointToObjectSpace(v5.WorldPosition)))
            end
        end

        if #v1 == 2 then
            v2 = (v1[1] + v1[2]) / 2
        elseif #v1 ~= 1 then
            local v9
            _, v3, v4 = u0.longAxis(a_2.part)
            _, v5, v9 = u0.longAxis(b_2.part)
            local v10 = nil

            for i2, i3 in ipairs({v3, v4}) do
                for i4, j in ipairs({v5, v9}) do
                    if not v10 or (i3 - j).Magnitude < v10[1] then
                        v10 = {(i3 - j).Magnitude, (i3 + j) / 2}
                    end
                end
            end

            v2 = CFrame_3:PointToObjectSpace(v10[2])
        else
            v2 = v1[1]
        end

        local Magnitude = (v2 - a_2.q0).Magnitude
        local Magnitude_2 = (v2 - b_2.q0).Magnitude
        a1.la = Magnitude
        a1.lb = Magnitude_2
        v1 = (v2 - a_2.q0):Cross(b_2.q0 - a_2.q0)

        if v1.Magnitude < math.max(a1.la * a1.lb, 1e-06) * 1e-06 then
            self:_problem(u1119, a_2.part.Name .. " / " .. b_2.part.Name .. " are straight: can't tell which way they fold")

            v1 = (CFrame_3:VectorToObjectSpace(CFrame_2.RightVector)):Cross(b_2.q0 - a_2.q0)

            if v1.Magnitude < 1e-06 then
                v1 = Vector3.new(1, 0, 0)
            end
        end

        local Unit = v1.Unit
        local parent_4 = a_2.parent

        if parent_4 ~= u1428 then
            v4 = u1119.byPart[parent_4]
            identity_5 = if not v4 then CFrame_3:ToObjectSpace(parent_4.CFrame) else v4.rest
        else
            identity_5 = CFrame.identity
        end

        a1.nLocal = identity_5:VectorToObjectSpace(Unit)
        local parent_5 = a_2.parent

        if parent_5 ~= u1428 then
            v4 = u1119.byPart[parent_5]
            identity_6 = if not v4 then CFrame_3:ToObjectSpace(parent_5.CFrame) else v4.rest
        else
            identity_6 = CFrame.identity
        end

        a_2.pin = identity_6:PointToObjectSpace(a_2.q0)
        local parent_6 = b_2.parent

        if parent_6 ~= u1428 then
            v4 = u1119.byPart[parent_6]
            identity_7 = if not v4 then CFrame_3:ToObjectSpace(parent_6.CFrame) else v4.rest
        else
            identity_7 = CFrame.identity
        end

        b_2.pin = identity_7:PointToObjectSpace(b_2.q0)
        local q0_12 = a_2.q0
        local Unit_2 = (v2 - a_2.q0).Unit
        local Unit_3 = (Unit - Unit_2 * Unit:Dot(Unit_2)).Unit
        a_2.relF = (CFrame.fromMatrix(q0_12, Unit_2, Unit_3, Unit_2:Cross(Unit_3)):Inverse())
            * a_2.rest
        local q0_13 = b_2.q0
        local Unit_4 = (v2 - b_2.q0).Unit
        local Unit_5 = (Unit - Unit_4 * Unit:Dot(Unit_4)).Unit
        b_2.relF = (CFrame.fromMatrix(q0_13, Unit_4, Unit_5, Unit_4:Cross(Unit_5)):Inverse())
            * b_2.rest
    end

    local function members(a1) -- Line: 516
        if a1.kind ~= "Carried" and a1.kind ~= "Aim" then
            return {a1.a, a1.b}
        end

        return {a1.e}
    end

    v1 = true

    while #v18 > 0 do
        if not v1 then
            break
        end

        v1 = false

        for n = #v18, 1, -1 do
            v3 = v18[n]
            v4 = true
            v5 = members(v3)

            for i6, m in ipairs(v5) do
                parent = m.parent

                if not v3.a then
                    v11 = true

                    if u1290[parent] ~= true then
                        v11 = u1119.byPart[parent] == nil
                    end

                    if not v11 then
                        v4 = false
                    end
                elseif parent == v3.a.part or parent == v3.b.part then
                    v4 = false
                else
                    v11 = true

                    if u1290[parent] ~= true then
                        v11 = u1119.byPart[parent] == nil
                    end

                    if not v11 then
                        v4 = false
                    end
                end
            end

            if v3.kind == "Aim" then
                if v3.target == v3.e.part then
                    v4 = false
                else
                    target = v3.target
                    v6 = true

                    if u1290[target] ~= true then
                        v6 = u1119.byPart[target] == nil
                    end

                    if not v6 then
                        v4 = false
                    end
                end
            end

            if v4 then
                prepare(v3)
                table.insert(u1119.steps, v3)

                for i7, i52 in ipairs(v5) do
                    u1290[i52.part] = true
                end

                table.remove(v18, n)

                v1 = true
            end
        end
    end

    for i8, i62 in ipairs(v18) do
        for i9, i72 in ipairs((members(i62))) do
            self:_problem(u1119, i72.part.Name .. " rides on something that rides on it; riding the mount instead")

            i72.parent = u1428
            v1 = {kind = "Carried", e = i72}

            prepare(v1)
            table.insert(u1119.steps, v1)
        end
    end

    for i10, i82 in ipairs({"Slider", "Arm"}) do
        for i11, i92 in ipairs(u1119.elements) do
            if not u1119.carrier and i92.role == i82 then
                u1119.carrier = i92
            end
        end
    end

    if u1119.carrier then
        u1119.axleRel = (u1119.carrier.rest:Inverse()) * CFrame.new(u1119.W0)
    end

    u1119.externals = {}
    u1119.lastExternal = {}
    local u528 = {}

    local function external(a1) -- Line: 569; upvalues: u1428 (val), u1119 (val), u528 (val)
        if a1 and a1 ~= u1428 and not u1119.byPart[a1] and not u528[a1] then
            u528[a1] = true
            table.insert(u1119.externals, a1)
        end
    end

    for i12, i102 in ipairs(u1119.elements) do
        parent_2 = i102.parent

        if parent_2
            and parent_2 ~= u1428
            and not u1119.byPart[parent_2]
            and not u528[parent_2] then
            u528[parent_2] = true
            table.insert(u1119.externals, parent_2)
        end
    end

    for i13, i112 in ipairs(u1119.steps) do
        if i112.kind == "Aim" then
            target_2 = i112.target

            if target_2
                and target_2 ~= u1428
                and not u1119.byPart[target_2]
                and not u528[target_2] then
                u528[target_2] = true
                table.insert(u1119.externals, target_2)
            end
        end
    end

    for i14, i122 in ipairs(u1119.elements) do
        for i15, i132 in ipairs(i122.part:GetDescendants()) do
            if i132:IsA("BasePart") and i132.Name ~= "SuspLocal" and not u1119.byPart[i132] then
                table.insert(
                    i122.kids,
                    {
                        part = i132,
                        rel = (i122.rest:Inverse()) * CFrame_3:ToObjectSpace(i132.CFrame),
                    }
                )
            end
        end
    end

    if not self.options.dry then
        for i16, i142 in ipairs(u1119.elements) do
            i142.copy = self:_copy(i142.part)

            for i17, i152 in ipairs(i142.kids) do
                i152.copy = self:_copy(i152.part)
            end
        end
    end

    return u1119
end

function u0:_copy(a2) -- Line: 603; upvalues: u0 (val), u3 (val)
    local SuspLocal = a2:FindFirstChild("SuspLocal")

    if SuspLocal then
        SuspLocal:Destroy()
    end

    local v1 = u0.copyPart(a2)
    v1.Parent = a2

    table.insert(self.copies, v1)

    if self.hidden[a2] == nil then
        self.hidden[a2] = a2.LocalTransparencyModifier
        a2.LocalTransparencyModifier = 1

        for i, v in ipairs(a2:GetDescendants()) do
            for i2, i3 in ipairs(u3) do
                if v:IsA(i3) then
                    if v:FindFirstAncestorWhichIsA("BasePart") == v2 and v3.effects[v] == nil then
                        v3.effects[v] = v.Enabled
                        v.Enabled = false
                    end

                    break
                end
            end

            if false then
                v3.effects[v] = v.Enabled
                v.Enabled = false
            end
        end
    end

    return v1
end

function u0._solve(a1, a2, a3, a4, a5) -- Line: 624; upvalues: arc (val)
    local Magnitude, Unit, Unit_2, Unit_3, Unit_4, Unit_5, a, a_2, b, b_2, e, e_2, e_3, e_4, fromAxisAngle, h,
        identity, identity_10, identity_2, identity_3, identity_4, identity_5, identity_6, identity_7, identity_8,
        identity_9, kind, la, lb, parent, parent_2, parent_3, parent_4, parent_5, parent_6, parent_7, target, v1, v2,
        v3, v4, v5, v6, v7, v8, v9
    local mount = a2.mount
    local byPart = a2.byPart

    local function now(a1) -- Line: 626; upvalues: mount (val), byPart (val), a4 (val), a5 (val)
        if a1 == mount then
            return CFrame.identity
        end

        local v1 = byPart[a1]

        if v1 then
            return v1.now
        end

        local CFrame_2 = if not a5 then a1.CFrame else a5(a1)

        return a4:ToObjectSpace(CFrame_2)
    end

    local v10 = a3

    for i, v in ipairs(a2.steps) do
        kind = v.kind

        if kind == "Slider" then
            e = v.e
            e.now = (CFrame.new(e.axis * (v10 * e.perTravel))) * e.base
        elseif kind == "Arm" then
            e_2 = v.e
            v4 = CFrame.new(e_2.P)
            fromAxisAngle = CFrame.fromAxisAngle
            h = e_2.h

            if not (e_2.R < 1e-06) then
                v8 = math.clamp((e_2.A + v10) / e_2.R, -1, 1)
                v7 = if not (0 <= e_2.phi) then
                    e_2.phi + math.acos(v8)
                else
                    e_2.phi - math.acos(v8)
            else
                v7 = 0
            end

            e_2.now = v4 * fromAxisAngle(h, v7) * CFrame.new(-e_2.P) * e_2.base
        elseif kind == "Carried" then
            e_3 = v.e
            parent = v.e.parent

            if parent ~= mount then
                v4 = byPart[parent]
                identity = if not v4 then
                    a4:ToObjectSpace(if not a5 then parent.CFrame else a5(parent))
                else
                    v4.now
            else
                identity = CFrame.identity
            end

            e_3.now = identity * v.e.rel
        elseif kind == "Aim" then
            e_4 = v.e
            parent_2 = e_4.parent

            if parent_2 ~= mount then
                v4 = byPart[parent_2]
                identity_2 = if not v4 then
                    a4:ToObjectSpace(if not a5 then parent_2.CFrame else a5(parent_2))
                else
                    v4.now
            else
                identity_2 = CFrame.identity
            end

            v1 = identity_2 * e_4.pin
            target = v.target

            if target ~= mount then
                v6 = byPart[target]
                identity_3 = if not v6 then
                    a4:ToObjectSpace(if not a5 then target.CFrame else a5(target))
                else
                    v6.now
            else
                identity_3 = CFrame.identity
            end

            v2 = identity_3 * v.aim - v1
            identity_4 = if not (1e-06 < v2.Magnitude) then
                CFrame.identity
            else
                arc(v.v0, v2.Unit)
            e_4.now = CFrame.new(v1) * identity_4 * CFrame.new(-e_4.q0)
                * e_4.rest
        elseif kind ~= "Telescope" then
            a_2 = v.a
            b_2 = v.b
            parent_5 = a_2.parent

            if parent_5 ~= mount then
                v6 = byPart[parent_5]
                identity_8 = if not v6 then
                    a4:ToObjectSpace(if not a5 then parent_5.CFrame else a5(parent_5))
                else
                    v6.now
            else
                identity_8 = CFrame.identity
            end

            v2 = identity_8 * a_2.pin
            parent_6 = b_2.parent

            if parent_6 ~= mount then
                v6 = byPart[parent_6]
                identity_9 = if not v6 then
                    a4:ToObjectSpace(if not a5 then parent_6.CFrame else a5(parent_6))
                else
                    v6.now
            else
                identity_9 = CFrame.identity
            end

            v3 = identity_9 * b_2.pin
            parent_7 = a_2.parent

            if parent_7 ~= mount then
                v6 = byPart[parent_7]
                identity_10 = if not v6 then
                    a4:ToObjectSpace(if not a5 then parent_7.CFrame else a5(parent_7))
                else
                    v6.now
            else
                identity_10 = CFrame.identity
            end

            v4 = identity_10:VectorToWorldSpace(v.nLocal)
            v5 = v3 - v2
            Magnitude = v5.Magnitude
            v5 = if not (Magnitude > 1e-06) then Vector3.new(0, 1, 0) else v5 / Magnitude
            v4 = v4 - v5 * v4:Dot(v5)
            Unit = if not (1e-06 < v4.Magnitude) then v.nLocal else v4.Unit
            la = v.la
            lb = v.lb
            v6 = math.clamp(Magnitude, math.abs(la - lb) + 0.0001, la + lb - 0.0001)
            v9 = math.clamp((la * la + v6 * v6 - lb * lb) / (2 * la * v6), -1, 1)
            v8 = v2 + (v5 * v9 + (v5:Cross(Unit)) * math.sqrt(1 - v9 * v9)) * la
            Unit_2 = (v8 - v2).Unit
            Unit_3 = (Unit - Unit_2 * Unit:Dot(Unit_2)).Unit
            a_2.now = CFrame.fromMatrix(v2, Unit_2, Unit_3, Unit_2:Cross(Unit_3))
                * a_2.relF
            Unit_4 = (v8 - v3).Unit
            Unit_5 = (Unit - Unit_4 * Unit:Dot(Unit_4)).Unit
            b_2.now = CFrame.fromMatrix(v3, Unit_4, Unit_5, Unit_4:Cross(Unit_5))
                * b_2.relF
        else
            a = v.a
            b = v.b
            parent_3 = a.parent

            if parent_3 ~= mount then
                v6 = byPart[parent_3]
                identity_5 = if not v6 then
                    a4:ToObjectSpace(if not a5 then parent_3.CFrame else a5(parent_3))
                else
                    v6.now
            else
                identity_5 = CFrame.identity
            end

            v2 = identity_5 * a.pin
            parent_4 = b.parent

            if parent_4 ~= mount then
                v6 = byPart[parent_4]
                identity_6 = if not v6 then
                    a4:ToObjectSpace(if not a5 then parent_4.CFrame else a5(parent_4))
                else
                    v6.now
            else
                identity_6 = CFrame.identity
            end

            v3 = identity_6 * b.pin
            v4 = v3 - v2
            identity_7 = if not (1e-06 < v4.Magnitude) then
                CFrame.identity
            else
                arc(v.v0, v4.Unit)
            a.now = CFrame.new(v2) * identity_7 * CFrame.new(-a.q0) * a.rest
            b.now = CFrame.new(v3) * identity_7 * CFrame.new(-b.q0) * b.rest
        end
    end
end

function u0._still(a1, a2, a3, a4, a5, a6) -- Line: 678
    local CFrame_2
    local v1 = false

    if a2.lastMount == a3 then
        v1 = false

        if a2.lastCompression == a5 then
            v1 = false

            if a2.lastAlpha == a6 then
                v1 = a2.lastBody == a4
            end
        end
    end

    for i, v in ipairs(a2.externals) do
        CFrame_2 = v.CFrame

        if a2.lastExternal[i] ~= CFrame_2 then
            v1 = false
            a2.lastExternal[i] = CFrame_2
        end
    end

    a2.lastMount = a3
    a2.lastCompression = a5
    a2.lastAlpha = a6
    a2.lastBody = a4

    return v1
end

function u0.Step(a1) -- Line: 692
    local compression, copy, copy_2, copy_3, identity, mount, steer, tyreFollows, v1, v2, v3, v4, v5, v6, v7, v8
    local parts = a1.parts
    local cframes = a1.cframes
    local suspLen = a1.ctx.suspLen
    local clip = a1.options.clip
    local localOf = a1.options.localOf

    if not localOf then
        localOf = clip

        if localOf then
            localOf = clip.LocalOf

            if localOf then
                function localOf(a1) -- Line: 697; upvalues: clip (val)
                    return clip:LocalOf(a1)
                end
            end
        end
    end

    local alpha = clip and clip.alpha
    local body = a1.ctx.body
    local CFrame_2 = body.CFrame

    local function localOf_2(a1) -- Line: 703; upvalues: body (val), localOf (val), CFrame_2 (val)
        if a1 == body then
            return CFrame.identity
        end

        return localOf and localOf(a1) or CFrame_2:ToObjectSpace(a1.CFrame)
    end

    local v9 = 0
    local v10 = a1

    for i, v in ipairs(a1.groups) do
        mount = v.mount

        if mount.Parent then
            identity = if mount == body then
                CFrame.identity
            else
                localOf and localOf(mount) or CFrame_2:ToObjectSpace(mount.CFrame)
            v1 = identity
            steer = v.steer

            if steer then
                if steer.bone then
                    v1 = (clip:Current(steer.bone)) * steer.bodyRest
                end

                identity = v1 * CFrame.new(steer.pivot)
                    * CFrame.fromAxisAngle(steer.axis, (math.rad(v.wd.steerDeg or 0)))
                    * CFrame.new(-steer.pivot)
            end

            compression = v.wd.compression or v.c0
            tyreFollows = v10.tyreFollows and v.carrier and v.wd.visual

            if not v10:_still(v, identity, CFrame_2, compression, alpha) then
                for i2, i3 in ipairs(v.clipped) do
                    v7 = (clip:Current(i3.clipBone)) * i3.bodyRest
                    i3.base = v1:ToObjectSpace(v7)
                end

                v5 = (compression - v.c0) * suspLen
                v10:_solve(v, v5, identity, localOf_2)

                if steer and steer.copy and steer.copy.Parent then
                    v9 = v9 + 1
                    copy = steer.copy
                    v4 = CFrame_2 * identity
                    parts[v9] = copy
                    cframes[v9] = v4
                end

                for i4, j in ipairs(v.elements) do
                    copy_2 = j.copy

                    if copy_2 and copy_2.Parent then
                        v2 = identity * j.now
                        v9 = v9 + 1
                        v6 = CFrame_2 * v2
                        parts[v9] = copy_2
                        cframes[v9] = v6

                        for i5, k in ipairs(j.kids) do
                            if k.copy and k.copy.Parent then
                                v9 = v9 + 1
                                copy_3 = k.copy
                                v8 = CFrame_2 * (v2 * k.rel)
                                parts[v9] = copy_3
                                cframes[v9] = v8
                            end
                        end
                    end
                end

                if tyreFollows and tyreFollows.Parent then
                    v.tyreAt = CFrame_2
                        * (identity * (v.carrier.now * v.axleRel).Position)
                    v9 = v9 + 1
                    v3 = (CFrame.new(v.tyreAt)) * tyreFollows.CFrame.Rotation
                    parts[v9] = tyreFollows
                    cframes[v9] = v3
                end
            else
                if steer and steer.copy == mount and not steer.bone then
                    v9 = v9 + 1
                    v3 = CFrame_2 * identity
                    parts[v9] = mount
                    cframes[v9] = v3
                end

                if tyreFollows and v.tyreAt and tyreFollows.Parent then
                    v9 = v9 + 1
                    v3 = (CFrame.new(v.tyreAt)) * tyreFollows.CFrame.Rotation
                    parts[v9] = tyreFollows
                    cframes[v9] = v3
                end
            end
        end
    end

    local v11 = #parts
    local v12 = v9 + 1

    for n = v11, v12, -1 do
        parts[n] = nil
        cframes[n] = nil
    end

    if v9 > 0 then
        workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function u0.Check(a1) -- Line: 774
    local CFrame_2, CFrame_3, Magnitude, Position, v1
    local v2 = {}
    local v3 = a1

    for i, v in ipairs(a1.groups) do
        for i2, i3 in ipairs({0, 1}) do
            v1 = (i3 - v.c0) * v3.ctx.suspLen
            CFrame_3 = v.mount.CFrame

            v3:_solve(v, v1, CFrame_3)

            for i4, j in ipairs(v.steps) do
                if j.kind == "Link" then
                    Position = (j.a.now * (j.a.relF:Inverse())).Position
                    Magnitude = ((j.b.now * j.b.relF:Inverse()).Position - Position).Magnitude

                    if j.la + j.lb + 0.001 < Magnitude
                        or Magnitude < math.abs(j.la - j.lb) - 0.001 then
                        table.insert(v2, (("%s: %s / %s can't reach at %s"):format(v.wd.part.Name, j.a.part.Name, j.b.part.Name, if i3 ~= 0 then "full compression" else "full extension")))
                    end
                end
            end
        end

        CFrame_2 = v.mount.CFrame
        v3:_solve(v, 0, CFrame_2)
    end

    return v2
end

function u0:Destroy() -- Line: 797
    for i, v in ipairs(self.copies) do
        v:Destroy()
    end

    for k, i2 in pairs(self.hidden) do
        k.LocalTransparencyModifier = i2
    end

    for k2, j in pairs(self.effects) do
        k2.Enabled = j
    end

    table.clear(self.copies)
    table.clear(self.hidden)
    table.clear(self.effects)
    table.clear(self.parts)
    table.clear(self.cframes)
    table.clear(self.groups)
end

return u0