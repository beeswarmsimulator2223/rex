-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Skeleton
-- Decompile time: 14.60 ms

local u0 = {}
u0.__index = u0
local identity = CFrame.identity

function u0.new(a1, a2) -- Line: 23; upvalues: u0 (val), identity (val); types: a1: userdata, a2: number?
    local visit
    local u5 = setmetatable(
        {},
        u0
    )
    u5.root = a1
    u5.list = {}
    u5.byName = {}
    u5.frame = 0
    u5.epoch = 0
    u5.written = {}
    u5.fade = nil
    local u12 = a2 or 1
    u5.k = u12
    local u13 = 1 / u12

    function visit(a1, a2) -- Line: 35; upvalues: u12 (ref), u13 (val), identity (upval), u5 (val), visit (val)
        local CFrame_2, Position, v1, v2
        local v3 = a1

        for i, j in a2:GetChildren() do
            if j:IsA("Bone") then
                CFrame_2 = j.CFrame

                if u12 ~= 1 then
                    CFrame_2 = CFrame_2.Rotation + CFrame_2.Position * u13
                end

                v2 = (v3 and v3.W or identity) * CFrame_2
                v1 = {
                    qFrame = -1,
                    t = Vector3.new(0, 0, 0),
                    tFrame = -1,
                    stamp = -1,
                    lastT = Vector3.new(0, 0, 0),
                }
                v1.inst = j
                v1.name = j.Name
                v1.parent = v3
                v1.W = v2
                v1.R = v2.Rotation
                v1.Rinv = v2.Rotation:Inverse()
                v1.P = v2.Position
                Position = v3 and v2.Position - v3.P or v2.Position
                v1.offset = Position
                v1.q = identity
                v1.G = identity
                v1.Pc = v2.Position
                v1.lastQ = identity
                u5.byName[j.Name] = v1

                table.insert(u5.list, v1)
                visit(v1, j)
            end
        end
    end

    visit(nil, a1)

    return u5
end

function u0.bone(a1, a2) -- Line: 72; types: a1: table, a2: string
    return a1.byName[a2]
end

function u0.begin(a1) -- Line: 77
    a1.frame = a1.frame + 1
    a1.epoch = a1.epoch + 1
end

function u0.set(a1, a2, a3) -- Line: 82; types: a1: table, a3: userdata
    a2.q = a3
    a2.qFrame = a1.frame
    a1.epoch = a1.epoch + 1
end

function u0.get(a1, a2) -- Line: 88; upvalues: identity (val)
    return not (a2.qFrame ~= a1.frame) and a2.q or identity
end

function u0.move(a1, a2, a3) -- Line: 92; types: a1: table, a3: vector
    a2.t = a3
    a2.tFrame = a1.frame
    a1.epoch = a1.epoch + 1
end

function u0:fk(a2) -- Line: 99; upvalues: identity (val)
    if a2.stamp == self.epoch then
        return a2
    end

    local parent = a2.parent
    local q = not (a2.qFrame ~= self.frame) and a2.q or identity
    local t = not (a2.tFrame ~= self.frame) and a2.t or nil

    if not parent then
        local P = t and a2.P + t or a2.P
        a2.Pc = P
        a2.G = q
    else
        self:fk(parent)

        local Pc = parent.Pc
        local G = parent.G
        local offset = t and a2.offset + t or a2.offset
        a2.Pc = Pc + G * offset
        a2.G = parent.G * q
    end

    a2.stamp = self.epoch

    return a2
end

function u0.dirty(a1) -- Line: 119
    a1.epoch = a1.epoch + 1
end

function u0.crossfade(a1, a2) -- Line: 125; types: a1: table, a2: number
    local lastQ, lastT

    for i, j in a1.list do
        lastQ = j.lastQ
        lastT = j.lastT
        j.fromQ = lastQ
        j.fromT = lastT
    end

    a1.fade = {at = os.clock(), dur = math.max(a2, 0.001)}
end

function u0.write(a1) -- Line: 133; upvalues: identity (val)
    local q, t, v1, v2, v3
    local written = a1.written
    local k = a1.k
    local v4 = 1
    local fade = a1.fade

    if fade then
        local v5 = (os.clock() - fade.at) / fade.dur

        if not (v5 >= 1) then
            v5 = math.max(v5, 0)
            v4 = v5 * v5 * (3 - 2 * v5)
        else
            a1.fade = nil
        end
    end

    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1.list, v6, v7 do
        v1 = j.qFrame == v8.frame
        v2 = j.tFrame == v8.frame
        q = v1 and j.q or identity
        t = v2 and j.t or Vector3.new(0, 0, 0)

        if v4 < 1 then
            q = j.fromQ:Lerp(q, v4)
            t = j.fromT:Lerp(t, v4)
            v1 = true
            v2 = true
        end

        j.lastQ = q
        j.lastT = t

        if v1 or v2 then
            v3 = v1 and j.Rinv * q * j.R or identity

            if v2 then
                v3 = CFrame.new(j.Rinv * t * k) * v3
            end

            j.inst.Transform = v3
            written[j] = true
        elseif written[j] then
            j.inst.Transform = identity
            written[j] = nil
        end
    end
end

function u0.reset(a1) -- Line: 171; upvalues: identity (val)
    for i, j in a1.list do
        j.inst.Transform = identity
        j.lastQ = identity
        j.lastT = Vector3.new(0, 0, 0)
    end

    table.clear(a1.written)

    a1.fade = nil
end

return u0