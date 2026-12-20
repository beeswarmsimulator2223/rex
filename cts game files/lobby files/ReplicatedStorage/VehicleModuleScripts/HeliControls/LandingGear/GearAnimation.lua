-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.LandingGear.GearAnimation
-- Decompile time: 27.93 ms

local v1, v2
local HttpService = game:GetService("HttpService")
local u5 = {}
u5.__index = u5
u5.DATA_NAME = "GearAnimation"
u5.FORMAT = "gearanim"
u5.COPY_NAME = "GearAnimLocal"
local COPY_NAME = u5.COPY_NAME
local u10 = {"Light", "ParticleEmitter", "Beam", "Trail", "Fire", "Smoke", "Sparkles"}

local function isEffect(a1) -- Line: 13; upvalues: u10 (val)
    for i, v in ipairs(u10) do
        if a1:IsA(v) then
            return true
        end
    end

    return false
end

local function copyPart(a1) -- Line: 22; upvalues: COPY_NAME (val)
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
        if string.sub(k, 1, 4) == "Susp"
            or string.sub(k, 1, 8) == "GearAnim"
            or k == "DoorAnim" then
            v1:SetAttribute(k, nil)
        end
    end

    v1.Name = COPY_NAME
    v1.Anchored = true
    v1.CanCollide = false
    v1.CanQuery = false
    v1.CanTouch = false
    v1.Massless = true
    v1.Archivable = false

    return v1
end

function u5.fromModelled(a1, a2) -- Line: 48
    local v1 = a1[1]

    if v1 and v1 ~= CFrame.identity then
        local identity, v2, v3
        _, v3 = v1:ToAxisAngle()

        if v1.Position.Magnitude < 0.0001 and (math.abs(v3)) < 0.0001 then
            return
        end

        v3 = v1:Inverse()

        for i, v in ipairs(a1) do
            v2 = math.clamp(a2[i] or 0, 0, 1)
            identity = CFrame.identity
            a1[i] = v * v3:Lerp(identity, v2)
        end
    end
end

function u5.new(a1, a2) -- Line: 64; upvalues: u5 (val), HttpService (val), COPY_NAME (val)
    local v1 = a2 or {}
    local u701 = v1
    local body = a1.body
    local v2 = body:FindFirstChild(u5.DATA_NAME)

    if v2 and v2:IsA("StringValue") then
        local copy, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local v15 = HttpService:JSONDecode(v2.Value)

        if type(v15) ~= "table"
            or v15.format ~= u5.FORMAT
            or type(v15.bones) ~= "table"
            or v15.version ~= 2 and type(v15.times) ~= "table" then
            error("GearAnimation on " .. (body:GetFullName()) .. " isn't gear animation data", 0)
        end

        local Parent = body:FindFirstAncestorWhichIsA("Model") or body.Parent
        local v16 = (if not Parent:IsA("Model") then 1 else Parent:GetScale())
            / (tonumber(v15.importScale) or 1)
        local v17 = {}
        local v18 = {}
        local v19 = {}

        if v15.version ~= 2 then
            local new_2, v20, v21, v22
            local times_2 = v15.times
            v3 = a1

            for k2, v in pairs(v15.bones) do
                v20 = table.create(#times_2)
                v4 = #times_2

                for i = 1, v4 do
                    v5 = (i - 1) * 12
                    new_2 = CFrame.new
                    v6 = v[v5 + 1] * v16
                    v21 = v[v5 + 2] * v16
                    v7 = v[v5 + 3] * v16
                    v8 = v[v5 + 4]
                    v9 = v[v5 + 5]
                    v10 = v[v5 + 6]
                    v11 = v[v5 + 7]
                    v12 = v[v5 + 8]
                    v13 = v[v5 + 9]
                    v14 = v[v5 + 10]
                    v22 = v[v5 + 11]
                    v20[i] = (new_2(v6, v21, v7, v8, v9, v10, v11, v12, v13, v14, v22, v[v5 + 12]))
                end

                u5.fromModelled(v20, times_2)

                v17[k2] = v20
                v18[k2] = times_2
            end
        else
            local k, t, v23, v24, v25
            v3 = a1

            for k3, j in pairs(v15.bones) do
                t = j.t
                k = j.k
                v4 = if type(j.p) ~= "table" then
                    nil
                else
                    Vector3.new(j.p[1], j.p[2], j.p[3]) * v16
                v24 = CFrame.new(if type(j.c) ~= "table" then Vector3.new(0, 0, 0) else Vector3.new(j.c[1], j.c[2], j.c[3]) * v16)
                v5 = CFrame.new(-v23)
                v23 = table.create(#t)
                v25 = #t

                for k4 = 1, v25 do
                    v7 = (k4 - 1) * 7
                    v8 = k[v7 + 4]
                    v9 = k[v7 + 5]
                    v10 = k[v7 + 6]
                    v11 = k[v7 + 7]
                    v12 = math.sqrt(v8 * v8 + v9 * v9 + v10 * v10 + v11 * v11)
                    v13 = CFrame.new(k[v7 + 1] * v16, k[v7 + 2] * v16, k[v7 + 3] * v16, v8 / v12, v9 / v12, v10 / v12, v11 / v12)
                    v14 = if not v4 then v24 * v13 * v5 else v13
                    v23[k4] = v14
                end

                u5.fromModelled(v23, t)

                v17[k3] = v23
                v18[k3] = t

                if v4 then
                    v25 = {CFrame.new(v4), (CFrame.new(-v4))}
                    v19[k3] = v25
                end
            end
        end

        local v26 = {
            body = body,
            clip = v15.clip,
            trackTimes = v18,
            tracks = v17,
            pivots = v19,
            pieces = {},
            entries = {},
            copies = {},
            copyOf = {},
            hidden = {},
            effects = {},
            parts = {},
            cframes = {},
            sampled = {},
            localOf = {},
        }
        v16 = setmetatable(v26, u5)
        v16.master = {animated = true, master = true, anim = v16}
        local u605 = {}

        for i2, n in ipairs(v3.wheels) do
            u605[n.part] = true

            if n.visual then
                u605[n.visual] = true
            end
        end

        local function skip(a1) -- Line: 139; upvalues: u605 (val), COPY_NAME (upval), u701 (ref)
            local v1 = u605[a1]

            if not v1 then
                v1 = true

                if a1.Name ~= COPY_NAME then
                    v1 = true

                    if a1:GetAttribute("DoorAnim") == nil then
                        v1 = false

                        if u701.skip ~= nil then
                            v1 = u701.skip(a1)
                        end
                    end
                end
            end

            return v1
        end

        local v27 = {}
        v26 = {}

        for i3, m in ipairs(Parent:GetDescendants()) do
            if m:IsA("BasePart") then
                v4 = u605[m]

                if not v4 then
                    v4 = true

                    if m.Name ~= COPY_NAME then
                        v4 = true

                        if m:GetAttribute("DoorAnim") == nil then
                            v4 = false

                            if u701.skip ~= nil then
                                v4 = u701.skip(m)
                            end
                        end
                    end
                end

                if not v4 then
                    v15 = m:GetAttribute("GearAnimBone")

                    if type(v15) == "string" and v17[v15] then
                        table.insert(v27, m)

                        v26[m] = true
                    end
                end
            end
        end

        table.sort(
            v27,
            function(a1, a2) -- Line: 153
                return (a1:GetFullName()) < a2:GetFullName()
            end
        )

        local CFrame_2 = body.CFrame

        for i4, i5 in ipairs(v27) do
            v1 = {part = i5, bone = i5:GetAttribute("GearAnimBone")}
            v1.rest = CFrame_2:ToObjectSpace(i5.CFrame)
            v1.kids = {}

            for i6, i62 in ipairs(i5:GetDescendants()) do
                if i62:IsA("BasePart") and not v26[i62] then
                    v6 = u605[i62]

                    if not v6 then
                        v6 = true

                        if i62.Name ~= COPY_NAME then
                            v6 = true

                            if i62:GetAttribute("DoorAnim") == nil then
                                v6 = false

                                if u701.skip ~= nil then
                                    v6 = u701.skip(i62)
                                end
                            end
                        end
                    end

                    if not v6 then
                        table.insert(
                            v1.kids,
                            {part = i62, rel = i5.CFrame:ToObjectSpace(i62.CFrame)}
                        )
                    end
                end
            end

            v1.copy = v16:_copy(i5)

            for i7, i72 in ipairs(v1.kids) do
                i72.copy = v16:_copy(i72.part)
            end

            table.insert(v16.pieces, v1)
        end

        for i8, i82 in ipairs(v3.wheels) do
            v26 = i82.part:GetAttribute("GearAnimBone")

            if type(v26) == "string" and v17[v26] then
                copy = nil

                for i9, i92 in ipairs(v16.pieces) do
                    if i92.bone == v26 then
                        copy = i92.copy
                        break
                    end
                end

                v16.entries[i82] = {animated = true, anim = v16, bone = v26, part = copy}
            end
        end

        return v16
    end

    return nil
end

function u5:_copy(a2) -- Line: 187; upvalues: COPY_NAME (val), copyPart (val), u10 (val)
    local v1 = a2:FindFirstChild(COPY_NAME)

    if v1 then
        v1:Destroy()
    end

    v1 = copyPart(a2)
    v1.Parent = a2

    table.insert(self.copies, v1)

    self.copyOf[a2] = v1

    if self.hidden[a2] == nil then
        self.hidden[a2] = a2.LocalTransparencyModifier
        a2.LocalTransparencyModifier = 1

        for i, v in ipairs(a2:GetDescendants()) do
            for i2, i3 in ipairs(u10) do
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

function u5:_sample(a2, a3) -- Line: 209
    local v1 = self.tracks[a2]
    local v2 = self.trackTimes[a2]
    local v3 = if not v2 then 0 else #v2

    if v1 and v3 ~= 0 then
        local v4, v5, v6

        if a3 <= v2[1] then
            v6 = v1[1]
            v4, v5 = self, a2
        elseif not (v2[v3] <= a3) then
            local v7
            local v8 = 1
            local v9 = v3
            local v10 = a3

            while 1 < v9 - v8 do
                v7 = (v8 + v9) // 2

                if not (v2[v7] <= v10) then
                    v9 = v7
                else
                    v8 = v7
                end
            end

            v7 = v2[v8]
            local v11 = v2[v9]
            v6 = v1[v8]:Lerp(v1[v9], if not (v7 < v11) then 1 else (v10 - v7) / (v11 - v7))
        else
            v6 = v1[v3]
            v4, v5 = self, a2
        end

        v3 = v4.pivots[v5]

        if v3 then
            return v3[1] * v6 * v3[2]
        end

        return v6
    end

    return CFrame.identity
end

function u5.Xform(a1, a2, a3) -- Line: 236
    return a1:_sample(a2, (math.clamp(a3, 0, 1)))
end

function u5.CopyOf(a1, a2) -- Line: 240
    return a1.copyOf[a2] or a2
end

function u5.Current(a1, a2) -- Line: 244
    local v1 = a1.sampled[a2]

    if not v1 then
        v1 = a1:_sample(a2, a1.alpha or 0)
        a1.sampled[a2] = v1
    end

    return v1
end

function u5.LocalOf(a1, a2) -- Line: 253
    return a1.localOf[a2]
end

function u5.Pose(a1, a2, a3) -- Line: 257
    local copy, copy_2, v1, v2, v3, v4
    local v5 = math.clamp(a3, 0, 1)

    if v5 == a1.alpha and a2 == a1.bodyCF then
        return
    end

    a1.alpha = v5
    a1.bodyCF = a2
    local sampled = a1.sampled
    local parts = a1.parts
    local cframes = a1.cframes
    local localOf = a1.localOf

    table.clear(sampled)

    local v6 = 0
    local v7, v8 = a1, a2

    for i, v in ipairs(a1.pieces) do
        if v.copy.Parent then
            v1 = sampled[v.bone]

            if not v1 then
                v1 = v7:_sample(v.bone, v5)
                sampled[v.bone] = v1
            end

            v2 = v1 * v.rest
            localOf[v.copy] = v2
            v6 = v6 + 1
            copy = v.copy
            v3 = v8 * v2
            parts[v6] = copy
            cframes[v6] = v3

            for i2, i3 in ipairs(v.kids) do
                if i3.copy.Parent then
                    v1 = v2 * i3.rel
                    localOf[i3.copy] = v1
                    v6 = v6 + 1
                    copy_2 = i3.copy
                    v4 = v8 * v1
                    parts[v6] = copy_2
                    cframes[v6] = v4
                end
            end
        end
    end

    local v9 = #parts
    local v10 = v6 + 1

    for j = v9, v10, -1 do
        parts[j] = nil
        cframes[j] = nil
    end

    if v6 > 0 then
        workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)
    end
end

function u5:Destroy() -- Line: 296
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
    table.clear(self.copyOf)
    table.clear(self.localOf)
    table.clear(self.hidden)
    table.clear(self.effects)
    table.clear(self.pieces)
    table.clear(self.parts)
    table.clear(self.cframes)
end

return u5