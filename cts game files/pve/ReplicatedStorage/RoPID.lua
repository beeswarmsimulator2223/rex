-- Script path: game:GetService("ReplicatedStorage").RoPID
-- Decompile time: 5.80 ms

local u0 = {}
u0.__index = u0
u0.Util = script.Util

function u0.new(a1, a2, a3, a4, a5)
    -- Line: 8
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number?, a5: number?
    assert(a1 and a2 and a3, "Need 3 gains: P, I, D")
    return (setmetatable(
        {
            _integral = 0,
            _pastErr = 0,
            Gains = {kP = a1, kI = a2, kD = a3},
            Bounds = {Min = a4 or (-1 / 0), Max = a5 or (1 / 0)},
        },
        u0
    ))
end

function u0.Compound(a1, ...) -- Line: 25; upvalues: u0 (val)
    local v1 = table.create(
        a1,
        {}
    )

    for i = 1, a1 do
        v1[i] = (u0.new(...))
    end

    return v1
end

function u0.Is(a1) -- Line: 33; upvalues: u0 (val)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = (getmetatable(a1)) == u0
    end

    return v1
end

function u0.Calculate(a1, a2, a3, a4) -- Line: 37; types: a1: table, a2: number, a3: number, a4: number
    local v1 = a2 - a3
    local v2 = a1.Gains.kP * v1
    local v3 = a1.Gains.kD * (v1 - a1._pastErr) / a4
    local v4 = a1._integral + v1 * a4
    local v5 = a1.Gains.kI * v4
    local v6 = v2 + v5 + v3
    v3 = math.clamp(v6, a1.Bounds.Min, a1.Bounds.Max)

    if v6 == v3 then
        a1._integral = v4
    elseif not (a1.Bounds.Max < v6) then
        if v6 < a1.Bounds.Min and v1 > 0 then
            a1._integral = v4
        end
    elseif v1 < 0 or v6 < a1.Bounds.Min and v1 > 0 then
        a1._integral = v4
    end

    a1._pastErr = v1

    return v3
end

function u0._shouldClamp(a1, a2, a3, a4) -- Line: 60
    local v1 = false

    if a2 ~= a3 then
        v1 = (math.sign(a2)) == math.sign(a4)
    end

    return v1
end

return u0