-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.DoorAnimation
-- Decompile time: 31.60 ms

local v1, v2
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local u10 = {}
u10.__index = u10
u10.DATA_NAME = "DoorAnimation"
u10.FORMAT = "doors"
u10.TAG = "DoorAnimation"
u10.PART_ATTRIBUTE = "DoorAnim"
u10.COPY_NAME = "DoorAnimLocal"
u10.REMOTE_NAME = "DoorToggle"
u10.KEY_ACTION = "doortoggle"
local COPY_NAME = u10.COPY_NAME
local PART_ATTRIBUTE = u10.PART_ATTRIBUTE
local u20 = {DoorAnimLocal = true, GearAnimLocal = true, SuspLocal = true, SuspPreview = true}
local u21 = {"Light", "ParticleEmitter", "Beam", "Trail", "Fire", "Smoke", "Sparkles"}
local RenderStepped = if not RunService:IsRunning() then
    RunService.Heartbeat
else
    if not RunService:IsClient() then RunService.Heartbeat else RunService.RenderStepped

local function isEffect(a1) -- Line: 22; upvalues: u21 (val)
    for i, v in ipairs(u21) do
        if a1:IsA(v) then
            return true
        end
    end

    return false
end

local function copyPart(a1) -- Line: 31; upvalues: PART_ATTRIBUTE (val), COPY_NAME (val)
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
        if k == PART_ATTRIBUTE
            or string.sub(k, 1, 4) == "Susp"
            or string.sub(k, 1, 8) == "GearAnim" then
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

local function targetOf(a1) -- Line: 57
    if type(a1) == "number" then
        return (math.clamp(a1, 0, 1))
    end

    if a1 then
        return 1
    end

    return 0
end

local function sample(a1, a2) -- Line: 64
    local v1
    local keys = a1.keys
    local times = a1.times
    local v2 = #times

    if v2 == 0 then
        return CFrame.identity
    end

    if a2 <= times[1] then
        v1 = keys[1]
    elseif not (times[v2] <= a2) then
        local v3
        local v4 = 1
        local v5 = v2
        local v6 = a2

        while 1 < v5 - v4 do
            v3 = (v4 + v5) // 2

            if not (times[v3] <= v6) then
                v5 = v3
            else
                v4 = v3
            end
        end

        v3 = times[v4]
        local v7 = times[v5]
        v1 = keys[v4]:Lerp(keys[v5], if not (v3 < v7) then 1 else (v6 - v3) / (v7 - v3))
    else
        v1 = keys[v2]
    end

    return a1.toP * v1 * a1.fromP
end

u10.sample = sample

function u10.find(a1) -- Line: 91; upvalues: u10 (val)
    if a1:IsA("StringValue") and a1.Name == u10.DATA_NAME then
        return a1
    end

    local v1 = a1:FindFirstChild(u10.DATA_NAME, true)

    if v1 and v1:IsA("StringValue") then
        return v1
    end

    return nil
end

function u10.SetOpen(a1, a2, a3) -- Line: 99; upvalues: u10 (val)
    local v1 = u10.find(a1)

    if not v1 then
        return false
    end

    if v1:GetAttribute(a2) == nil and not u10.Groups(v1)[a2] then
        return false
    end

    v1:SetAttribute(a2, if type(a3) ~= "number" then a3 == true else math.clamp(a3, 0, 1))

    return true
end

function u10.IsOpen(a1, a2) -- Line: 108; upvalues: u10 (val)
    local v1 = u10.find(a1)
    local v2 = false

    if v1 ~= nil then
        local Attribute = v1:GetAttribute(a2)
        v2 = 0.5
            <= (if type(Attribute) ~= "number" then
                if not Attribute then 0 else 1
            else
                math.clamp(Attribute, 0, 1))
    end

    return v2
end

function u10.Toggle(a1, a2) -- Line: 113; upvalues: u10 (val)
    local v1 = not u10.IsOpen(a1, a2)

    if u10.SetOpen(a1, a2, v1) then
        return v1
    end

    return nil
end

function u10.ToggleAll(a1) -- Line: 121; upvalues: u10 (val)
    local v1 = u10.find(a1)

    if not v1 then
        return nil
    end

    local v2 = u10.Groups(v1)
    local v3 = false
    local v4 = false

    for k in pairs(v2) do
        v4 = true

        if not u10.IsOpen(v1, k) then
            v3 = true
        end
    end

    for k2 in pairs(v2) do
        u10.SetOpen(v1, k2, v3)
    end

    if v4 then
        return v3
    end

    return nil
end

function u10.Label(a1) -- Line: 140
    return string.lower((string.gsub(string.gsub(tostring(a1), "(%l)(%u)", "%1 %2"), "_+", " ")))
end

function u10.Groups(a1) -- Line: 145; upvalues: u10 (val), HttpService (val)
    local u4 = u10.find(a1)
    local success, err = pcall(function() -- Line: 147; upvalues: HttpService (upval), u4 (val)
        return HttpService:JSONDecode(u4.Value)
    end)
    local v1 = {}

    if success and type(err) == "table" and type(err.groups) == "table" then
        for k, v in pairs(err.groups) do
            v1[k] = tonumber(v.d) or 1
        end
    end

    return v1
end

function u10.new(a1, a2)
    -- Line: 159
    -- upvalues: HttpService (val), u10 (val), sample (val), u20 (val), PART_ATTRIBUTE (val)
    local v1 = a2 or {}
    local Parent = a1 and a1.Parent

    if a1 and a1:IsA("StringValue") and Parent and Parent:IsA("BasePart") then
        local Attribute, _pairs, k, new, t, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17,
            v18, v19, v20, v21, v22
        local v23 = HttpService:JSONDecode(a1.Value)

        if type(v23) ~= "table"
            or v23.format ~= u10.FORMAT
            or type(v23.groups) ~= "table" then
            error("DoorAnimation on " .. (Parent:GetFullName()) .. " isn't door animation data", 0)
        end

        local Parent_2 = Parent:FindFirstAncestorWhichIsA("Model") or Parent.Parent
        local Scale = if not Parent_2:IsA("Model") then 1 else Parent_2:GetScale()
        local v24 = {
            holder = a1,
            body = Parent,
            manual = v1.manual == true,
            groups = {},
            byName = {},
            hidden = {},
            effects = {},
            parts = {},
            cframes = {},
            sampled = {},
        }
        local u517 = setmetatable(v24, u10)

        for k2, v in pairs(v23.groups) do
            v3 = tonumber(v.s) or tonumber(v23.importScale) or 1
            v2 = Scale / v3
            v3 = {
                alpha = 0,
                target = 0,
                shown = false,
                closedAtRest = true,
                name = k2,
                duration = math.max(tonumber(v.d) or 1, 0.001),
                tracks = {},
                pieces = {},
            }
            _pairs = pairs

            for k3, i in _pairs(
                if type(v.tracks) ~= "table" then {} else v.tracks
            ) do
                t = i.t
                k = i.k
                v9 = if type(i.p) ~= "table" then
                    Vector3.new(0, 0, 0)
                else
                    Vector3.new(i.p[1], i.p[2], i.p[3]) * v2
                v10 = table.create(#t)
                v11 = #t

                for j = 1, v11 do
                    v13 = (j - 1) * 7
                    v14 = k[v13 + 4]
                    v15 = k[v13 + 5]
                    v16 = k[v13 + 6]
                    v17 = k[v13 + 7]
                    v18 = math.sqrt(v14 * v14 + v15 * v15 + v16 * v16 + v17 * v17)
                    new = CFrame.new
                    v19 = k[v13 + 1] * v2
                    v20 = k[v13 + 2] * v2
                    v21 = k[v13 + 3] * v2
                    v10[j] = (new(v19, v20, v21, v14 / v18, v15 / v18, v16 / v18, v17 / v18))
                end

                v8 = {
                    times = t,
                    keys = v10,
                    toP = CFrame.new(v9),
                    fromP = CFrame.new(-v9),
                }
                v3.tracks[k3] = v8
                v10 = sample(v8, 0)
                _, v12 = v10:ToAxisAngle()

                if 0.0001 < v10.Position.Magnitude or 0.0001 < (math.abs(v12)) then
                    v3.closedAtRest = false
                end
            end

            u517.byName[k2] = v3
            table.insert(u517.groups, v3)
        end

        table.sort(
            u517.groups,
            function(a1, a2) -- Line: 212
                return a1.name < a2.name
            end
        )

        v24 = {}
        local v25 = {}

        for i2, k4 in ipairs(Parent_2:GetDescendants()) do
            if k4:IsA("BasePart") and not u20[k4.Name] then
                v22 = k4:GetAttribute(PART_ATTRIBUTE)
                v4 = nil
                v5 = nil

                if type(v22) == "string" then
                    v6, v7 = string.match(v22, "^(.-)/(.+)$")
                    v4 = v6
                    v5 = v7
                end

                v22 = v4 and u517.byName[v4]

                if v22 and v22.tracks[v5] then
                    table.insert(
                        v24,
                        {part = k4, group = v22, track = v22.tracks[v5]}
                    )

                    v25[k4] = true
                end
            end
        end

        table.sort(
            v24,
            function(a1, a2) -- Line: 231
                return (a1.part:GetFullName()) < a2.part:GetFullName()
            end
        )

        local CFrame_2 = Parent.CFrame

        for i3, n in ipairs(v24) do
            v23 = {
                part = n.part,
                track = n.track,
                rest = CFrame_2:ToObjectSpace(n.part.CFrame),
                kids = {},
            }

            for i4, m in ipairs(n.part:GetDescendants()) do
                if m:IsA("BasePart") and not v25[m] and not u20[m.Name] then
                    table.insert(
                        v23.kids,
                        {part = m, rel = n.part.CFrame:ToObjectSpace(m.CFrame)}
                    )
                end
            end

            table.insert(n.group.pieces, v23)
        end

        for i5, i52 in ipairs(u517.groups) do
            if not u517.manual then
                Attribute = a1:GetAttribute(i52.name)
                v25 = if type(Attribute) ~= "number" then
                    if not Attribute then 0 else 1
                else
                    math.clamp(Attribute, 0, 1)
            else
                v25 = 0
            end

            i52.alpha = v25
            i52.target = v25
        end

        if not u517.manual then
            u517.attributeConn = a1.AttributeChanged:Connect(function(a1_2)
                -- Line: 250
                -- upvalues: u517 (val), a1 (val)
                local v1 = u517.byName[a1_2]

                if v1 then
                    local Attribute = a1:GetAttribute(a1_2)
                    u517:_setTarget(v1, if type(Attribute) ~= "number" then if not Attribute then 0 else 1 else math.clamp(Attribute, 0, 1))
                end
            end)
        end

        u517:_wake()

        return u517
    end

    return nil
end

function u10.Set(a1, a2, a3) -- Line: 261
    local v1 = a1.byName[a2]

    if v1 then
        a1:_setTarget(v1, if type(a3) ~= "number" then if not a3 then 0 else 1 else math.clamp(a3, 0, 1))
    end
end

function u10.Get(a1, a2) -- Line: 268
    local v1 = a1.byName[a2]

    if v1 then
        return v1.alpha, v1.target
    end

    return nil
end

function u10:_setTarget(a2, a3) -- Line: 276
    a2.target = a3
    self:_wake()
end

function u10:_wake() -- Line: 281; upvalues: RenderStepped (val)
    if not self.conn and not self.destroyed then
        for i, v in ipairs(self.groups) do
            if v.alpha == v.target and not (0 < v.alpha) and v.closedAtRest then
                continue
            end

            self.clock = os.clock()
            self.bodyCF = nil
            self.conn = RenderStepped:Connect(function() -- Line: 289; upvalues: self (val)
                self:Step()
            end)

            self:Step()

            return
        end
    end
end

function u10:_hide(a2) -- Line: 298; upvalues: u21 (val)
    if self.hidden[a2] ~= nil then
        return
    end

    self.hidden[a2] = a2.LocalTransparencyModifier
    a2.LocalTransparencyModifier = 1

    for i, v in ipairs(a2:GetDescendants()) do
        for i2, i3 in ipairs(u21) do
            if v:IsA(i3) then
                if v:FindFirstAncestorWhichIsA("BasePart") == v1 and v2.effects[v] == nil then
                    v2.effects[v] = v.Enabled
                    v.Enabled = false
                end

                break
            end
        end

        if false then
            v2.effects[v] = v.Enabled
            v.Enabled = false
        end
    end
end

function u10:_unhide(a2) -- Line: 312
    local v1 = self.hidden[a2]

    if v1 == nil then
        return
    end

    self.hidden[a2] = nil
    a2.LocalTransparencyModifier = v1

    for k, v in pairs(self.effects) do
        if k:FindFirstAncestorWhichIsA("BasePart") == a2 then
            k.Enabled = v
            self.effects[k] = nil
        end
    end
end

function u10:_show(a2, a3) -- Line: 327; upvalues: copyPart (val)
    local _ipairs, copy, kids, v1
    a2.shown = a3
    local v2, v3 = self, a3

    for i, v in ipairs(a2.pieces) do
        _ipairs = ipairs
        v1 = {}
        kids = v.kids
        v1[1] = v
        v1[2] = table.unpack(kids)

        for i2, i3 in _ipairs(v1) do
            if i3.part.Parent then
                if not v3 then
                    if i3.copy then
                        i3.copy.Parent = nil
                    end

                    v2:_unhide(i3.part)
                else
                    copy = i3.copy or copyPart(i3.part)
                    i3.copy = copy
                    i3.copy.Parent = i3.part

                    v2:_hide(i3.part)
                end
            end
        end
    end
end

function u10:Step() -- Line: 347; upvalues: sample (val)
    local copy, copy_2, target, v1, v2, v3, v4, v5, v6
    local v7 = os.clock()
    local v8 = math.min(v7 - (self.clock or v7), 0.1)
    self.clock = v7
    local body = self.body

    if not body.Parent then
        return self:_sleep()
    end

    local CFrame_2 = body.CFrame
    v7 = CFrame_2 ~= self.bodyCF
    self.bodyCF = CFrame_2
    local parts = self.parts
    local cframes = self.cframes
    local sampled = self.sampled
    local v9 = 0
    local v10 = false
    local v11 = self

    for i, v in ipairs(self.groups) do
        v1 = v7

        if v.alpha ~= v.target then
            v2 = v8 / v.duration
            target = v.target
            v3 = if not (v.alpha < target) then
                math.max(v.alpha - v2, v.target)
            else
                math.min(v.alpha + v2, v.target)
            v.alpha = v3
            v1 = true
        end

        v2 = true

        if not (0 < v.alpha) then
            v2 = not v.closedAtRest
        end

        if v2 ~= v.shown then
            v11:_show(v, v2)

            v1 = true
        end

        if v.shown and v1 then
            table.clear(sampled)

            for i2, i3 in ipairs(v.pieces) do
                copy = i3.copy

                if copy and copy.Parent then
                    v4 = sampled[i3.track]

                    if not v4 then
                        v4 = sample(i3.track, v.alpha)
                        sampled[i3.track] = v4
                    end

                    v5 = CFrame_2 * v4 * i3.rest
                    v9 = v9 + 1
                    parts[v9] = copy
                    cframes[v9] = v5

                    for i4, j in ipairs(i3.kids) do
                        if j.copy and j.copy.Parent then
                            v9 = v9 + 1
                            copy_2 = j.copy
                            v6 = v5 * j.rel
                            parts[v9] = copy_2
                            cframes[v9] = v6
                        end
                    end
                end
            end
        end

        v10 = v10 or v.shown or v.alpha ~= v.target
    end

    local v12 = #parts
    local v13 = v9 + 1

    for k = v12, v13, -1 do
        parts[k] = nil
        cframes[k] = nil
    end

    if v9 > 0 then
        workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)
    end

    if not v10 then
        v11:_sleep()
    end
end

function u10:_sleep() -- Line: 408
    if self.conn then
        self.conn:Disconnect()

        self.conn = nil
    end
end

function u10:Destroy() -- Line: 415
    local _ipairs, kids, v1
    self.destroyed = true

    self:_sleep()

    if self.attributeConn then
        self.attributeConn:Disconnect()

        self.attributeConn = nil
    end

    local v2 = self

    for i, v in ipairs(self.groups) do
        for i2, i3 in ipairs(v.pieces) do
            _ipairs = ipairs
            v1 = {}
            kids = i3.kids
            v1[1] = i3
            v1[2] = table.unpack(kids)

            for i4, j in _ipairs(v1) do
                if j.copy then
                    j.copy:Destroy()

                    j.copy = nil
                end

                v2:_unhide(j.part)
            end
        end

        v.shown = false
    end

    table.clear(v2.parts)
    table.clear(v2.cframes)
end

return u10