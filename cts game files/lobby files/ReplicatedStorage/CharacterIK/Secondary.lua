-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Secondary
-- Decompile time: 10.01 ms

local u0 = {}
u0.__index = u0
u0.KINDS = {
    cowlick = {hz = 5, damp = 0.2, feel = 0.35, max = 25},
    pony = {hz = 2.4, damp = 0.4, feel = 0.35, max = 45},
    tail = {hz = 2, damp = 0.3, feel = 0.45, max = 40},
    bun = {hz = 3, damp = 0.3, feel = 0.5, max = 22},
    ear = {hz = 3.5, damp = 0.35, feel = 0.3, max = 22},
    hair = {hz = 3.5, damp = 0.55, feel = 0.2, max = 8},
}
u0.MATCH = {
    {"cowlick", "cowlick"},
    {"pony", "pony"},
    {"braid", "pony"},
    {"pigtail", "pony"},
    {"ribbon", "pony"},
    {"tail", "tail"},
    {"bun", "bun"},
    {"antenna", "cowlick"},
    {"ear", "ear"},
    {"hair", "hair"},
}

function u0.new(a1, a2) -- Line: 46; upvalues: u0 (val)
    local offset, v1, v2, v3

    if a2.Secondary == false then
        return nil
    end

    local Secondary_2 = not (type(a2.Secondary) ~= "table") and a2.Secondary or {}
    local u273 = {}

    local function take(a1) -- Line: 52; upvalues: u273 (val)
        if type(a1) == "string" then
            u273[a1] = true
        end
    end

    local Root = a2.Root

    if type(Root) == "string" then
        u273[Root] = true
    end

    for i, j in a2.Body or {} do
        if type(j) == "string" then
            u273[j] = true
        end
    end

    local v4 = {a2.Legs or {}, a2.Arms or {}}
    local v5 = nil
    local v6 = nil

    for k, n in v4, v5, v6 do
        v2 = nil
        v3 = nil

        for m, i5 in n, v2, v3 do
            for i6, i7 in i5 do
                if type(i7) == "string" then
                    u273[i7] = true
                end
            end
        end
    end

    if type(a2.Eyes) == "table" then
        local L = a2.Eyes.L

        if type(L) == "string" then
            u273[L] = true
        end

        local R = a2.Eyes.R

        if type(R) == "string" then
            u273[R] = true
        end
    end

    local v7 = {}
    v5 = nil
    v6 = nil

    for i8, i9 in a1.list, v5, v6 do
        if i9.parent and not u273[i9.name] then
            v1 = Secondary_2[i9.name]

            if type(v1) == "string" then
                v1 = u0.KINDS[v1]
            elseif v1 == nil then
                v2 = string.lower(i9.name)

                for i10, i11 in u0.MATCH do
                    if string.find(v2, i11[1], 1, true) then
                        v1 = u0.KINDS[i11[2]]
                        break
                    end
                end
            end

            if type(v1) == "table" then
                v2 = nil
                v3 = 0

                for i12, i13 in a1.list do
                    if i13.parent == i9 then
                        v2 = i13
                        v3 = v3 + 1
                    end
                end

                offset = not (v3 ~= 1) and 0.05 < v2.offset.Magnitude and v2.offset
                    or i9.R * Vector3.new(0, 0.3499999940395355, 0)
                v3 = 6.283185307179586 * (v1.hz or 3)

                table.insert(
                    v7,
                    {
                        d = i9,
                        tip = offset,
                        len = offset.Magnitude,
                        k = v3 * v3,
                        c = 2 * (v1.damp or 0.4) * v3,
                        feel = math.clamp(v1.feel or 0.4, 0, 1),
                        max = math.rad(v1.max or 20),
                    }
                )
            end
        end
    end

    if #v7 == 0 then
        return nil
    end

    return (setmetatable(
        {bones = v7},
        u0
    ))
end

function u0.step(a1, a2, a3, a4) -- Line: 116; types: a1: table, a3: userdata, a4: number
    local Magnitude, Magnitude_2, Magnitude_3, Unit, Unit_2, d, v, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = math.min(a4, 0.03333333333333333)
    local bones = a1.bones
    local v13 = nil
    local v14 = nil
    local v15, v16 = a2, a3

    for i, j in bones, v13, v14 do
        d = j.d
        v1 = v15:fk(d.parent)
        v3 = v1.G * (v15:get(d))
        v2 = v1.Pc + v1.G * d.offset
        v4 = v2 + v3 * j.tip
        v5 = v16 * v2
        v6 = v16 * v4

        if not j.x then
            j.x = v6
            j.v = Vector3.new(0, 0, 0)
            j.Tw = v6
        else
            Magnitude = (j.x - v6).Magnitude

            if j.len * 3 + 2 < Magnitude then
                j.x = v6
                j.v = Vector3.new(0, 0, 0)
                j.Tw = v6
            end
        end

        v7 = v6 - j.Tw
        j.x = j.x + v7 * (1 - j.feel)
        j.Tw = v6
        v8 = v7 * (j.feel / v12)
        v = j.v
        v10 = (v6 - j.x) * j.k
        v11 = v8 - j.v
        j.v = v + (v10 + v11 * j.c) * v12
        j.x = j.x + j.v * v12
        v8 = j.x - v5
        Magnitude_2 = v8.Magnitude

        if Magnitude_2 > 1e-05 then
            v6 = v8 / Magnitude_2
            j.x = v5 + v6 * j.len
            j.v = j.v - v6 * j.v:Dot(v6)
        end

        Unit = (v4 - v2).Unit
        Unit_2 = v16:VectorToObjectSpace(j.x - v5).Unit
        v4 = Unit:Cross(Unit_2)
        Magnitude_3 = v4.Magnitude

        if Magnitude_3 > 1e-05 then
            v9 = math.atan2(Magnitude_3, (Unit:Dot(Unit_2)))
            v4 = v4 / Magnitude_3

            if 2 * j.max < v9 then
                v10 = v16:VectorToWorldSpace((CFrame.fromAxisAngle(v4, 2 * j.max)) * Unit)
                j.x = v5 + v10 * j.len
                v9 = 2 * j.max
            end

            v15:set(d, (v1.G:Inverse()) * (CFrame.fromAxisAngle(v4, j.max * (math.tanh(v9 / j.max)))) * v3)
        end
    end
end

function u0.reset(a1) -- Line: 163
    for i, j in a1.bones do
        j.x = nil
        j.v = nil
    end
end

return u0