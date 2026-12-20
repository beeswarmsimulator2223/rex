-- Script path: game:GetService("ReplicatedStorage").SpringModule
-- Decompile time: 3.26 ms

local u0 = {}
local exp = math.exp
local cos = math.cos
local sin = math.sin
local new = Vector3.new

function u0.new(a1, a2) -- Line: 9; upvalues: u0 (val), new (val)
    local v1 = {__index = u0}
    local v2 = setmetatable(
        {},
        v1
    )
    v2.initial = a1
    v2.pos = a1
    v2.velocity = new()
    v2.target = a2
    v2.zeta = 1
    v2.omega = 6

    return v2
end

function u0.update(a1, a2) -- Line: 23; upvalues: exp (val), cos (val), sin (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = a1.pos - a1.target

    if 1.0001 < a1.zeta then
        v1 = -a1.omega * a1.zeta
        v2 = a1.omega * (a1.zeta * a1.zeta - 1) ^ 0.5
        v3 = v1 - v2
        v4 = v1 + v2
        v5 = exp(v3 * a2)
        v6 = exp(v4 * a2)
        v3 = (a1.velocity - v7 * v4) / (-2 * v2)
        v2 = v7 - v3
        a1.pos = a1.target + v3 * v5 + v2 * v6
        a1.velocity = v3 * v4 * v5 + v2 * v4 * v6

        return
    end

    if 0.9999 < a1.zeta then
        v1 = exp(-a1.omega * a2)
        v2 = a1.velocity + a1.omega * v7
        v3 = (v2 * a2 + v7) * v1
        a1.pos = a1.target + v3
        a1.velocity = v2 * v1 - v3 * a1.omega

        return
    end

    v1 = a1.omega * a1.zeta
    v2 = a1.omega * (1 - a1.zeta * a1.zeta) ^ 0.5
    v3 = exp(-a2 * v1)
    v4 = cos(a2 * v2)
    v5 = sin(a2 * v2)
    v6 = (a1.velocity + v7 * v1) / v2
    a1.pos = a1.target + v3 * (v7 * v4 + v6 * v5)
    a1.velocity = -v3 * ((v7 * v1 - v6 * v2) * v4 + (v7 * v2 + v6 * v1) * v5)
end

return u0