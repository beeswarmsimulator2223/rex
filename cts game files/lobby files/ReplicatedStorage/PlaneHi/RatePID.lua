-- Script path: game:GetService("ReplicatedStorage").PlaneHi.RatePID
-- Decompile time: 3.39 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 20; upvalues: u0 (val)
    return (setmetatable(
        {
            _u = 0,
            _i = 0,
            _dF = 0,
            cfg = a1,
            axis = a2 or "?",
        },
        u0
    ))
end

function u0.Reset(a1) -- Line: 31
    a1._u = 0
    a1._i = 0
    a1._ratePrev = nil
    a1._dF = 0
end

function u0.SetActuator(a1, a2) -- Line: 37
    if a2 then
        local v1 = math.clamp(a2, -1, 1)

        if not a1._stepped then
            a1._i = v1
        end

        a1._u = v1
    end

    a1._stepped = false
end

function u0.Step(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 48
    local cfg = a1.cfg

    if a5 <= 0 then
        return a1._u
    end

    local v1 = a6 or 1
    local v2 = math.max(a4, cfg.INDI_G_MIN or 0.05)
    local v3 = a7 or 7
    local v4 = a8 or 14
    local v5 = a2 - a3
    local v6 = if not a1._ratePrev then 0 else (a3 - a1._ratePrev) / a5
    a1._ratePrev = a3
    local v7 = math.max(cfg.INDI_LPF_HZ or 12, 0.1)
    a1._dF = a1._dF + (v6 - a1._dF) * (1 - math.exp(-6.283185307179586 * v7 * a5))
    v7 = (v3 * v5 - (a9 or 0.05) * a1._dF * v3) / v2
    local _i = math.clamp(a1._i + v4 * v5 / v2 * a5, -v1, v1)
    local v8 = v7 + _i

    if v1 < math.abs(v8) and (math.sign(v4 * v5)) == math.sign(v8) then
        _i = a1._i
    end

    a1._i = _i
    v8 = math.clamp(v7 + a1._i, -v1, v1)
    v6 = v8 - a1._u
    local auth = a1.auth or cfg.INDI_AUTH or 4
    local v9 = math.abs(v8)
    v8 = if not (math.abs(a1._u) < v9) then
        cfg.CS_RAMP_DOWN_FBW or 20
    else
        cfg.CS_RAMP_UP_FBW or 16
    local v10 = auth * a5 / math.max(1 - math.exp(-v8 * a5), 1e-06)
    a1._u = math.clamp(a1._u + (math.clamp(v6, -v10, v10)), -v1, v1)
    a1._stepped = true
    a1._dbg = {
        e = v5,
        p = v7,
        i = a1._i,
        u = a1._u,
        G = v2,
    }

    return a1._u
end

return u0