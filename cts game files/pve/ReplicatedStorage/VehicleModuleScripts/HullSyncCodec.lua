-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HullSyncCodec
-- Decompile time: 30.17 ms

local u0 = {
    ATTR_ENABLE = "hullsync",
    ATTR_RATE = "hullsyncrate",
    ATTR_MAX = "hullsyncmax",
    ATTR_RANGE = "hullsyncrange",
    ATTR_DELAY = "hullsyncdelay",
    ATTR_SMOOTH = "hullsyncsmooth",
    ATTR_DEBUG = "hullsyncdebug",
    ATTR_JOINTS = "hullsyncjoints",
    ATTR_ID = "HullSyncId",
    ATTR_OWNER = "HullSyncOwner",
    ATTR_JOINT = "HullSyncJ",
    ATTR_JOINT_COUNT = "HullSyncJN",
    ATTR_VEL = "SyncVel",
    ATTR_ANGVEL = "SyncAngVel",
    REMOTE_DATA = "HullSyncData",
    REMOTE_SUB = "HullSyncSub",
    SERVER_OWNER = "server",
    MAX_PACKET = 880,
    MAX_JOINTS = 15,
    MAX_SUBS = 32,
    IDLE_RATE = 5,
    HEADER = 50,
    KIND_HINGE = 0,
    KIND_FREE = 1,
}
u0.JOINT_CLASSES = {
    HingeConstraint = u0.KIND_HINGE,
    PrismaticConstraint = u0.KIND_FREE,
    SpringConstraint = u0.KIND_FREE,
    CylindricalConstraint = u0.KIND_FREE,
    UniversalConstraint = u0.KIND_FREE,
    BallSocketConstraint = u0.KIND_FREE,
    RopeConstraint = u0.KIND_FREE,
    RodConstraint = u0.KIND_FREE,
}
local HEADER = u0.HEADER

local function num(a1, a2, a3, a4) -- Line: 47
    local Attribute = workspace:GetAttribute(a1)

    if type(Attribute) == "number"
        and Attribute == Attribute
        and a3 <= Attribute
        and Attribute <= a4 then
        return Attribute
    end

    return a2
end

function u0.enabled() -- Line: 55; upvalues: u0 (val)
    return workspace:GetAttribute(u0.ATTR_ENABLE) == true
end

function u0.rate() -- Line: 59; upvalues: u0 (val)
    local ATTR_RATE = u0.ATTR_RATE
    local Attribute = workspace:GetAttribute(ATTR_RATE)

    if type(Attribute) == "number"
        and Attribute == Attribute
        and Attribute >= 5
        and Attribute <= 60 then
        return Attribute
    end

    return 30
end

function u0.maxHulls() -- Line: 63; upvalues: u0 (val)
    local ATTR_MAX = u0.ATTR_MAX
    local MAX_SUBS = u0.MAX_SUBS
    local Attribute = workspace:GetAttribute(ATTR_MAX)

    return (math.floor(if type(Attribute) ~= "number" then 8 else if Attribute ~= Attribute then 8 else if not (Attribute >= 1) then 8 else if not (Attribute <= MAX_SUBS) then 8 else Attribute))
end

function u0.range() -- Line: 67; upvalues: u0 (val)
    local ATTR_RANGE = u0.ATTR_RANGE
    local Attribute = workspace:GetAttribute(ATTR_RANGE)

    if type(Attribute) == "number"
        and Attribute == Attribute
        and Attribute >= 50
        and Attribute <= 10000 then
        return Attribute
    end

    return 800
end

function u0.delay() -- Line: 71; upvalues: u0 (val)
    local ATTR_DELAY = u0.ATTR_DELAY
    local Attribute = workspace:GetAttribute(ATTR_DELAY)

    if type(Attribute) == "number"
        and Attribute == Attribute
        and Attribute >= 0
        and Attribute <= 0.2 then
        return Attribute
    end

    return 0.08
end

function u0.smooth() -- Line: 75; upvalues: u0 (val)
    local ATTR_SMOOTH = u0.ATTR_SMOOTH
    local Attribute = workspace:GetAttribute(ATTR_SMOOTH)

    if type(Attribute) == "number"
        and Attribute == Attribute
        and Attribute >= 0
        and Attribute <= 0.2 then
        return Attribute
    end

    return 0.03
end

function u0.jointsEnabled() -- Line: 79; upvalues: u0 (val)
    return workspace:GetAttribute(u0.ATTR_JOINTS) ~= false
end

function u0.debug() -- Line: 83; upvalues: u0 (val)
    return workspace:GetAttribute(u0.ATTR_DEBUG) == true
end

function u0.jointKind(a1) -- Line: 87; upvalues: u0 (val)
    return u0.JOINT_CLASSES[a1.ClassName]
end

function u0.jointSize(a1) -- Line: 91; upvalues: u0 (val)
    if a1 == u0.KIND_FREE then
        return 13
    end

    return 7
end

local function clampi16(a1) -- Line: 95
    if a1 ~= a1 then
        return 0
    end

    return (math.clamp(math.round(a1), -32767, 32767))
end

local function writeRot(a1, a2, a3) -- Line: 102
    local v1, v2, v3 = a3:ToEulerAnglesYXZ()
    local v4 = v1 * 10430.060040584269
    local v5 = if v4 == v4 then math.clamp(math.round(v4), -32767, 32767) else 0

    buffer.writei16(a1, a2, v5)

    local v6 = a2 + 2
    v4 = v2 * 10430.060040584269
    v5 = if v4 == v4 then math.clamp(math.round(v4), -32767, 32767) else 0

    buffer.writei16(a1, v6, v5)

    v6 = a2 + 4
    v4 = v3 * 10430.060040584269
    v5 = if v4 == v4 then math.clamp(math.round(v4), -32767, 32767) else 0

    buffer.writei16(a1, v6, v5)
end

local function readRot(a1, a2) -- Line: 109
    return CFrame.fromEulerAnglesYXZ(buffer.readi16(a1, a2) / 10430.060040584269, buffer.readi16(a1, a2 + 2) / 10430.060040584269, buffer.readi16(a1, a2 + 4) / 10430.060040584269)
end

local function writePos(a1, a2, a3) -- Line: 113
    local v1 = a3.X * 100
    local v2 = if v1 == v1 then math.clamp(math.round(v1), -32767, 32767) else 0

    buffer.writei16(a1, a2, v2)

    local v3 = a2 + 2
    v1 = a3.Y * 100
    v2 = if v1 == v1 then math.clamp(math.round(v1), -32767, 32767) else 0

    buffer.writei16(a1, v3, v2)

    v3 = a2 + 4
    v1 = a3.Z * 100
    v2 = if v1 == v1 then math.clamp(math.round(v1), -32767, 32767) else 0

    buffer.writei16(a1, v3, v2)
end

local function readPos(a1, a2) -- Line: 119
    return (Vector3.new(buffer.readi16(a1, a2) / 100, buffer.readi16(a1, a2 + 2) / 100, (buffer.readi16(a1, a2 + 4)) / 100))
end

function u0.encode(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 123; upvalues: HEADER (val), u0 (val)
    local Position_2, v1, v2, v3, v4, v5, v6
    local v7 = #a6
    local v8 = HEADER

    for i = 1, v7 do
        v8 = v8 + u0.jointSize(a7[i])
    end

    local v9 = buffer.create(v8)
    buffer.writeu8(v9, 0, v8)
    buffer.writeu16(v9, 1, a1)
    buffer.writef64(v9, 3, a2)

    local Position = a3.Position
    local X = Position.X

    buffer.writef32(v9, 11, X)

    local Y = Position.Y
    buffer.writef32(v9, 15, Y)

    local Z = Position.Z
    buffer.writef32(v9, 19, Z)

    local v10, v11, v12 = a3:ToEulerAnglesYXZ()
    local v13 = v10 * 10430.060040584269
    local v14 = if v13 == v13 then math.clamp(math.round(v13), -32767, 32767) else 0

    buffer.writei16(v9, 23, v14)

    v13 = v11 * 10430.060040584269
    v14 = if v13 == v13 then math.clamp(math.round(v13), -32767, 32767) else 0

    buffer.writei16(v9, 25, v14)

    v13 = v12 * 10430.060040584269
    v14 = if v13 == v13 then math.clamp(math.round(v13), -32767, 32767) else 0

    buffer.writei16(v9, 27, v14)

    local X_2 = a4.X
    buffer.writef32(v9, 29, X_2)

    local Y_2 = a4.Y
    buffer.writef32(v9, 33, Y_2)

    local Z_2 = a4.Z
    buffer.writef32(v9, 37, Z_2)

    local v15 = a5.X * 1000
    local v16 = if v15 == v15 then math.clamp(math.round(v15), -32767, 32767) else 0

    buffer.writei16(v9, 41, v16)

    v15 = a5.Y * 1000
    v16 = if v15 == v15 then math.clamp(math.round(v15), -32767, 32767) else 0

    buffer.writei16(v9, 43, v16)

    v15 = a5.Z * 1000
    v16 = if v15 == v15 then math.clamp(math.round(v15), -32767, 32767) else 0

    buffer.writei16(v9, 45, v16)
    buffer.writeu8(v9, 47, v7)
    buffer.writeu16(v9, 48, a8)

    v8 = HEADER

    for j = 1, v7 do
        v16 = a7[j]
        buffer.writeu8(v9, v8, v16)

        v15 = v8 + 1
        v14, v13, v1 = a6[j]:ToEulerAnglesYXZ()
        v6 = v14 * 10430.060040584269
        v5 = if v6 == v6 then math.clamp(math.round(v6), -32767, 32767) else 0

        buffer.writei16(v9, v15, v5)

        v4 = v15 + 2
        v6 = v13 * 10430.060040584269
        v5 = if v6 == v6 then math.clamp(math.round(v6), -32767, 32767) else 0

        buffer.writei16(v9, v4, v5)

        v4 = v15 + 4
        v6 = v1 * 10430.060040584269
        v5 = if v6 == v6 then math.clamp(math.round(v6), -32767, 32767) else 0

        buffer.writei16(v9, v4, v5)

        if v16 ~= u0.KIND_FREE then
            v8 = v8 + 7
        else
            v15 = v8 + 7
            Position_2 = a6[j].Position
            v3 = Position_2.X * 100
            v2 = if v3 == v3 then math.clamp(math.round(v3), -32767, 32767) else 0

            buffer.writei16(v9, v15, v2)

            v1 = v15 + 2
            v3 = Position_2.Y * 100
            v2 = if v3 == v3 then math.clamp(math.round(v3), -32767, 32767) else 0

            buffer.writei16(v9, v1, v2)

            v1 = v15 + 4
            v3 = Position_2.Z * 100
            v2 = if v3 == v3 then math.clamp(math.round(v3), -32767, 32767) else 0

            buffer.writei16(v9, v1, v2)

            v8 = v8 + 13
        end
    end

    return v9
end

local function jointsLength(a1, a2, a3, a4) -- Line: 161; upvalues: HEADER (val), u0 (val)
    local v1
    local v2 = a2 + HEADER
    local v3, v4 = a4, a1

    for i = 1, a3 do
        if v3 < v2 + 1 then
            return nil
        end

        v1 = buffer.readu8(v4, v2)

        if v1 ~= u0.KIND_HINGE and v1 ~= u0.KIND_FREE then
            return nil
        end

        v2 = v2 + u0.jointSize(v1)
    end

    return v2 - a2
end

function u0.peek(a1) -- Line: 176; upvalues: HEADER (val), u0 (val), jointsLength (val)
    if typeof(a1) ~= "buffer" then
        return nil
    end

    local v1 = buffer.len(a1)

    if not (v1 < HEADER) and not (v1 > 255) then
        if buffer.readu8(a1, 0) ~= v1 then
            return nil
        end

        local v2 = buffer.readu8(a1, 47)

        if not (u0.MAX_JOINTS < v2) and jointsLength(a1, 0, v2, v1) == v1 then
            return (buffer.readu16(a1, 1))
        end

        return nil
    end

    return nil
end

function u0.decode(a1, a2) -- Line: 194; upvalues: HEADER (val), u0 (val), jointsLength (val)
    local v1 = buffer.len(a1)

    if v1 < a2 + HEADER then
        return nil
    end

    local v2 = buffer.readu8(a1, a2)
    local v3 = a2 + 47
    local v4 = buffer.readu8(a1, v3)

    if not (u0.MAX_JOINTS < v4)
        and not (v1 < a2 + v2)
        and jointsLength(a1, a2, v4, v1) == v2 then
        local fromEulerAnglesYXZ_2, fromEulerAnglesYXZ_3, j, j_2, new, v5, v6, v7, v8, v9, v10
        local v11 = a2 + 11
        v3 = buffer.readf32(a1, v11)
        local v12 = a2 + 15
        local v13 = buffer.readf32(a1, v12)
        local v14 = a2 + 19
        v1 = Vector3.new(v3, v13, (buffer.readf32(a1, v14)))
        local v15 = {}
        v11 = a2 + 1
        v15.id = buffer.readu16(a1, v11)
        v11 = a2 + 3
        v15.t = buffer.readf64(a1, v11)
        v13 = CFrame.new(v1)
        v12 = a2 + 23
        local fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
        local v16 = buffer.readi16(a1, v12) / 10430.060040584269
        local v17 = v12 + 2
        local v18 = buffer.readi16(a1, v17) / 10430.060040584269
        local v19 = v12 + 4
        v15.cf = v13
            * fromEulerAnglesYXZ(v16, v18, buffer.readi16(a1, v19) / 10430.060040584269)
        v12 = a2 + 29
        v13 = buffer.readf32(a1, v12)
        v14 = a2 + 33
        v11 = buffer.readf32(a1, v14)
        v16 = a2 + 37
        v15.lv = Vector3.new(v13, v11, (buffer.readf32(a1, v16)))
        v14 = a2 + 41
        v13 = buffer.readi16(a1, v14) / 1000
        v16 = a2 + 43
        v11 = buffer.readi16(a1, v16) / 1000
        v18 = a2 + 45
        v15.av = Vector3.new(v13, v11, (buffer.readi16(a1, v18)) / 1000)
        v15.jn = v4
        v11 = a2 + 48
        v15.jh = buffer.readu16(a1, v11)
        v15.j = table.create(v4)
        v15.jk = table.create(v4)
        v1 = a2 + HEADER
        local v20 = a1

        for i = 1, v4 do
            v12 = buffer.readu8(v20, v1)
            v15.jk[i] = v12

            if v12 ~= u0.KIND_FREE then
                j_2 = v15.j
                v18 = v1 + 1
                fromEulerAnglesYXZ_3 = CFrame.fromEulerAnglesYXZ
                v5 = buffer.readi16(v20, v18) / 10430.060040584269
                v7 = v18 + 2
                v17 = buffer.readi16(v20, v7) / 10430.060040584269
                v8 = v18 + 4
                j_2[i] = (fromEulerAnglesYXZ_3(v5, v17, buffer.readi16(v20, v8) / 10430.060040584269))
                v1 = v1 + 7
            else
                j = v15.j
                new = CFrame.new
                v5 = v1 + 7
                v19 = buffer.readi16(v20, v5) / 100
                v9 = v5 + 2
                v6 = buffer.readi16(v20, v9) / 100
                v10 = v5 + 4
                v18 = new((Vector3.new(v19, v6, (buffer.readi16(v20, v10)) / 100)))
                v5 = v1 + 1
                fromEulerAnglesYXZ_2 = CFrame.fromEulerAnglesYXZ
                v19 = buffer.readi16(v20, v5) / 10430.060040584269
                v9 = v5 + 2
                v6 = buffer.readi16(v20, v9) / 10430.060040584269
                v10 = v5 + 4
                j[i] = v18
                    * fromEulerAnglesYXZ_2(v19, v6, buffer.readi16(v20, v10) / 10430.060040584269)
                v1 = v1 + 13
            end
        end

        return v15, a2 + v2
    end

    return nil
end

function u0.each(a1, a2) -- Line: 231; upvalues: u0 (val)
    local v1, v2

    if typeof(a1) ~= "buffer" then
        return
    end

    local v3 = 0
    local v4 = buffer.len(a1)

    while v3 < v4 do
        v1, v2 = u0.decode(a1, v3)

        if not v1 then
            return
        end

        a2(v1)

        v3 = v2
    end
end

local u59 = setmetatable(
    {},
    {__mode = "k"}
)

function u0.scanJoints(a1) -- Line: 249; upvalues: u0 (val)
    local ATTR_JOINT, Attachment0, Attachment1, Attribute, Parent, Parent_2, v1
    local v2 = {}
    local v3 = a1

    for i, v in ipairs(a1:GetDescendants()) do
        v1 = u0.JOINT_CLASSES[v.ClassName]

        if v1 then
            ATTR_JOINT = u0.ATTR_JOINT
            Attribute = v:GetAttribute(ATTR_JOINT)

            if type(Attribute) == "number" and v.Enabled then
                Attachment0 = v.Attachment0
                Attachment1 = v.Attachment1
                Parent = Attachment0 and Attachment0.Parent
                Parent_2 = Attachment1 and Attachment1.Parent

                if Parent
                    and Parent_2
                    and Parent ~= Parent_2
                    and Parent:IsA("BasePart")
                    and Parent_2:IsA("BasePart")
                    and Parent:IsDescendantOf(v3)
                    and Parent_2:IsDescendantOf(v3) then
                    v2[#v2 + 1] = {
                        joint = v,
                        kind = v1,
                        idx = Attribute,
                        a0 = Attachment0,
                        a1 = Attachment1,
                        p0 = Parent,
                        p1 = Parent_2,
                    }
                end
            end
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 265
            return a1.idx < a2.idx
        end
    )

    local v4 = #v2
    local v5 = u0.MAX_JOINTS + 1

    for i2 = v4, v5, -1 do
        v2[i2] = nil
    end

    v5 = #v2

    for i3, j in ipairs(v2) do
        v5 = (v5 * 131 + j.idx * 2 + j.kind) % 65536
    end

    return v2, v5
end

local function cacheFor(a1) -- Line: 278; upvalues: u59 (val)
    local u7 = u59[a1]

    if not u7 then
        u7 = {
            dirty = true,
            at = 0,
            hash = 0,
            list = {},
            conns = {},
            kinds = {},
        }
        u59[a1] = u7

        local function mark() -- Line: 283; upvalues: u7 (ref)
            u7.dirty = true
        end

        a1.DescendantAdded:Connect(mark)
        a1.DescendantRemoving:Connect(mark)
        a1.AttributeChanged:Connect(mark)
    end

    return u7
end

function u0.joints(a1) -- Line: 293; upvalues: cacheFor (val), u0 (val)
    local u3 = cacheFor(a1)
    local v1 = os.clock()

    if u3.dirty then
        local v2 = v1 - u3.at

        if v2 >= 0.5 then
            local conns, conns_2, v3, v4
            u3.dirty = false
            u3.at = v1

            for i, v in ipairs(u3.conns) do
                v:Disconnect()
            end

            u3.conns = {}
            v2, v3 = u0.scanJoints(a1)
            u3.list = v2
            u3.hash = v3
            u3.kinds = {}

            for i2, i3 in ipairs(u3.list) do
                u3.kinds[i2] = i3.kind
                conns = u3.conns
                v4 = #u3.conns + 1
                conns[v4] = ((i3.joint:GetPropertyChangedSignal("Enabled")):Connect(function()
                    -- Line: 307
                    -- upvalues: u3 (val)
                    u3.dirty = true
                end))
                conns_2 = u3.conns
                v4 = #u3.conns + 1
                conns_2[v4] = ((i3.joint:GetAttributeChangedSignal(u0.ATTR_JOINT)):Connect(function()
                    -- Line: 310
                    -- upvalues: u3 (val)
                    u3.dirty = true
                end))
            end
        end
    end

    return u3.list, u3.hash, u3.kinds
end

function u0.invalidateJoints(a1) -- Line: 318; upvalues: cacheFor (val)
    local v1 = cacheFor(a1)
    v1.dirty = true
end

function u0.jointRels(a1, a2) -- Line: 323; upvalues: u0 (val)
    local v1
    local v2 = a2 or table.create(#a1)

    for i, v in ipairs(a1) do
        if v.kind ~= u0.KIND_FREE then
            v1 = v.p0.CFrame.Rotation:Inverse()
            v2[i] = v1 * v.p1.CFrame.Rotation
        else
            v2[i] = (v.p0.CFrame:ToObjectSpace(v.p1.CFrame))
        end
    end

    local v3 = #v2
    local v4 = #a1 + 1

    for i2 = v3, v4, -1 do
        v2[i2] = nil
    end

    return v2
end

function u0.sample(a1, a2, a3, a4) -- Line: 338; upvalues: u0 (val), cacheFor (val)
    local v1, v2, v3 = u0.joints(a1)

    if not u0.jointsEnabled() then
        v1 = {}
        v2 = 0
        v3 = {}
    end

    local v4 = cacheFor(a1)
    local VelocityAtPosition = a3:GetVelocityAtPosition(a3.Position)
    local AssemblyAngularVelocity = a3.AssemblyAngularVelocity
    local v5 = u0.jointRels(v1, v4.rels)
    v4.rels = v5
    v1 = u0.encode(a2, a4, a3.CFrame, VelocityAtPosition, AssemblyAngularVelocity, v5, v3, v2)
    v5 = buffer.len(v1)
    v3 = (buffer.readstring(v1, 23, 6)) .. buffer.readstring(v1, 47, v5 - 47)
    v5 = false

    if VelocityAtPosition.Magnitude < 0.3 then
        v5 = false

        if AssemblyAngularVelocity.Magnitude < 0.03 then
            v5 = v4.lastKey == v3
        end
    end

    v4.lastKey = v3

    return v1, v5
end

return u0