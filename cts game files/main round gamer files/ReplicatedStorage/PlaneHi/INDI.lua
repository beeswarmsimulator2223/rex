-- Script path: game:GetService("ReplicatedStorage").PlaneHi.INDI
-- Decompile time: 14.38 ms

local u7 = game:GetService("RunService"):IsStudio()
local u8 = {}
u8.__index = u8

function u8.new(a1, a2) -- Line: 115; upvalues: u8 (val)
    return (setmetatable(
        {
            _u = 0,
            _wdotF = 0,
            _winT = 0,
            _winFail = 0,
            _winESum = 0,
            _winUS = 0,
            _winRS = 0,
            _winUMx = 0,
            cfg = a1,
            axis = a2 or "?",
        },
        u8
    ))
end

function u8.Reset(a1) -- Line: 131
    a1._u = 0
    a1._ratePrev = nil
    a1._wdotF = 0
    a1._gEst = nil
    a1._winT = 0
    a1._winESum = 0
    a1._winFail = 0
    a1._winUS = 0
    a1._winRS = 0
    a1._winUMx = 0
    a1._winURef = nil
end

function u8.SetActuator(a1, a2) -- Line: 145
    if a2 then
        a1._u = math.clamp(a2, -1, 1)
    end
end

function u8.Step(a1, a2, a3, a4, a5, a6, a7) -- Line: 158; upvalues: u7 (val)
    local v1, v2, v3
    debug.profilebegin("Plane.INDI:Step")

    local cfg = a1.cfg

    if a5 <= 0 then
        debug.profileend()
        return a1._u
    end

    local v4 = a6 or 1
    local v5 = 0

    if a1._ratePrev then
        v5 = (a3 - a1._ratePrev) / a5
    end

    a1._ratePrev = a3
    local v6 = 1
        - (math.exp(-6.283185307179586 * (math.max(cfg.INDI_LPF_HZ or 12, 0.1)) * a5))
    a1._wdotF = a1._wdotF + (v5 - a1._wdotF) * v6
    v6 = (cfg.INDI_K_RATE or 7) * (a2 - a3)
    local v7 = a4 * v4 * (cfg.INDI_NU_MARGIN or 0.8)

    if v7 > 0 then
        v6 = math.clamp(v6, -v7, v7)
    end

    local v8 = (v6 - (a1._wdotF - (a7 or 0))) / math.max(a4, cfg.INDI_G_MIN or 0.05)
    local auth = a1.auth or cfg.INDI_AUTH or 4

    if u7 then
        local Attribute = workspace:GetAttribute("TestActRate")

        if type(Attribute) == "number" then
            auth = if not a1.auth then Attribute else math.min(a1.auth, Attribute)
        end
    end

    local v9 = math.abs(a1._u + v8)
    local CS_RAMP_UP_FBW = if not (math.abs(a1._u) < v9) then
        cfg.CS_RAMP_DOWN_FBW or 20
    else
        cfg.CS_RAMP_UP_FBW or 16
    local v10 = auth * a5 / math.max(1 - math.exp(-CS_RAMP_UP_FBW * a5), 1e-06)
    v8 = math.clamp(v8, -v10, v10)
    v9 = a2 - a3
    local v11 = math.abs(a1._u)
    a1._winT = (a1._winT or 0) + a5
    a1._winESum = (a1._winESum or 0) + v9 * a5
    a1._winUS = (a1._winUS or 0) + v11 * a5
    a1._winRS = (a1._winRS or 0) + math.abs(a3) * a5
    a1._winUMx = math.max(a1._winUMx or 0, v11)

    if 0.4 <= a1._winT then
        v9 = a1._winESum / a1._winT
        v11 = a1._winUS / a1._winT
        v1 = a1._winRS / a1._winT
        v2 = false

        if v9 >= 0 == (0 <= a1._u) then
            local _winUMx = a1._winUMx
            v2 = 0.55 * v4 < _winUMx
        end

        v9 = true
        local _winUMx_2 = a1._winUMx

        if not (0.95 * v4 <= _winUMx_2) then
            v9 = (a1._winURef or v11) * 1.02 < v11
        end

        local v12 = v1
            < 0.25 * (a4 * v4 * (cfg.INDI_NU_MARGIN or 0.8))
                / math.max(cfg.INDI_K_RATE or 7, 0.1)

        if not v2 or not v9 or not v12 then
            a1._winFail = 0
        else
            a1._winFail = (a1._winFail or 0) + 1
        end

        a1._winURef = v11
        a1._winT = 0
        a1._winESum = 0
        a1._winUS = 0
        a1._winUMx = 0
        a1._winRS = 0
    end

    if 4 <= (a1._winFail or 0) then
        if v8 >= 0 == (0 <= a1._u) then
            v8 = 0
        end

        a1._u = a1._u - a1._u * math.min(a5 / 0.8, 1)
    end

    a1._u = math.clamp(a1._u + v8, -v4, v4)
    v1 = math.abs(a1._u)

    if v1 > 0.15 then
        v1 = (math.abs(a1._wdotF)) / math.abs(a1._u)
        v2 = a1._gEst and a1._gEst + (v1 - a1._gEst) * math.min(a5 * 2, 1)
            or v1
        a1._gEst = v2
    end

    v1 = {
        wdot = v5,
        wdotF = a1._wdotF,
        nu = v6,
        G = a4,
        nuMax = v7,
        gEst = a1._gEst,
        dU = v8,
        awT = a1._winFail,
        aw = v3,
    }
    local v13 = math.abs(v8)
    v1.sat = v10 * 0.999 <= v13
    v1.u = a1._u
    a1._dbg = v1

    debug.profileend()

    return a1._u
end

return u8