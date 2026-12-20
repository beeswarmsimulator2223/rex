-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Autopilot
-- Decompile time: 21.63 ms

local u0 = {}
u0.__index = u0
u0.OFF = 0
u0.SPEED = 1
local u3 = {[0] = "OFF", "SPD"}

function u0.new(a1) -- Line: 46; upvalues: u0 (val)
    return (setmetatable(
        {
            _spdRef = 0,
            _thr = 0,
            _thrI = 0,
            config = a1,
            _mode = u0.OFF,
        },
        u0
    ))
end

function u0.GetMode(a1) -- Line: 56
    return a1._mode
end

function u0.ModeName(a1) -- Line: 59; upvalues: u0 (val), u3 (val)
    if u0.SPEED <= a1._mode and a1._leverOvr then
        return a1._leverOvrName or "THR"
    end

    return u3[a1._mode] or "?"
end

function u0.IsEngaged(a1) -- Line: 65; upvalues: u0 (val)
    return u0.OFF < a1._mode
end

function u0.HoldsSpeed(a1) -- Line: 66; upvalues: u0 (val)
    return u0.SPEED <= a1._mode
end

function u0.GetSpeedTarget(a1) -- Line: 67; upvalues: u0 (val)
    return u0.SPEED <= a1._mode and a1._spdRef or nil
end

function u0.Cycle(a1, a2, a3, a4) -- Line: 72; upvalues: u0 (val)
    if a1._mode ~= u0.OFF then
        a1:Disengage("H")
        return a1._mode
    end

    local config = a1.config

    if a2.AssemblyLinearVelocity.Magnitude / (config.STUDS_PER_METER or 3.57)
        < (config.AP_MIN_ENGAGE_MS or 25) then
        print("[Autopilot] too slow to engage")
        return a1._mode
    end

    a1._spdRef = math.floor((a3 or 0) + 0.5)
    a1._thr = math.clamp(a4 or 0, 0, 1)
    a1._thrI = a1._thr
    a1._mode = u0.SPEED

    print(("[Autopilot] SPEED  %d kt -- Shift/Ctrl select, H disconnects"):format(a1._spdRef))

    return a1._mode
end

function u0:Disengage(a2) -- Line: 98; upvalues: u0 (val)
    if self._mode == u0.OFF then
        return false
    end

    self._mode = u0.OFF
    self._leverOvr = nil
    self._leverOvrName = nil

    print(("[Autopilot] OFF (%s)"):format(a2 or "commanded"))

    return true
end

function u0.Engage(a1, a2, a3, a4) -- Line: 113; upvalues: u0 (val)
    if u0.SPEED <= a1._mode then
        if a2 then
            a1._spdRef = math.max(a2, 0)
        end

        return true
    end

    a1._spdRef = math.max(math.floor((a2 or 0) + 0.5), 0)
    a1._thr = math.clamp(a3 or 0, 0, 1)
    a1._thrI = a1._thr
    a1._mode = u0.SPEED

    print(("[Autopilot] SPEED  %d kt (%s)"):format(a1._spdRef, a4 or "commanded"))

    return true
end

function u0.SetSpeedTarget(a1, a2) -- Line: 127; upvalues: u0 (val)
    if not (a1._mode < u0.SPEED) and a2 then
        a1._spdRef = math.max(a2, 0)
    end
end

function u0.SetLeverOverride(a1, a2, a3) -- Line: 137
    a1._leverOvr = a2
    a1._leverOvrName = a2 and a3 or nil
end

function u0.GetLeverOverride(a1) -- Line: 141
    return a1._leverOvr, a1._leverOvrName
end

function u0.AdjustSpeed(a1, a2) -- Line: 148; upvalues: u0 (val)
    if a1._mode < u0.SPEED then
        return
    end

    a1._spdRef = math.max(a1._spdRef + a2, 0)
end

function u0.UpdateSpeed(a1, a2, a3, a4, a5, a6) -- Line: 165; upvalues: u0 (val)
    debug.profilebegin("Plane.Autopilot:UpdateSpeed")

    if not (a1._mode < u0.SPEED) and not (a2 <= 0) then
        local v1, v2
        local config = a1.config
        local v3 = math.clamp(a6 or 1, 0, 1)

        if a4 and a4 > 0 then
            a1._spdRef = math.max(a1._spdRef, a4 * (config.AP_SPD_MARGIN or 1.3))
        end

        if a1._leverOvr then
            v1 = math.clamp(a1._leverOvr, 0, v3)
            v2 = (config.AP_AT_RATE or 0.8) * a2
            a1._thr = math.clamp(a1._thr + math.clamp(v1 - a1._thr, -v2, v2), 0, v3)
            a1._thrI = a1._thr

            debug.profileend()

            return a1._thr
        end

        v1 = a1._spdRef - (a3 or 0)
        v2 = v1 - (config.AP_AT_KD or 2.5) * (a5 or 0)
        local v4 = a1._thrI + (config.AP_AT_KP or 0.04) * v2
        v2 = math.clamp(v4, 0, v3)

        if v4 == v2 then
            a1._thrI = math.clamp(a1._thrI + (config.AP_AT_KI or 0.012) * v1 * a2, 0, v3)
        elseif not (v2 < v4) then
            if v4 < v2 and v1 > 0 then
                a1._thrI = math.clamp(a1._thrI + (config.AP_AT_KI or 0.012) * v1 * a2, 0, v3)
            end
        elseif v1 < 0 or v4 < v2 and v1 > 0 then
            a1._thrI = math.clamp(a1._thrI + (config.AP_AT_KI or 0.012) * v1 * a2, 0, v3)
        end

        v4 = (config.AP_AT_RATE or 0.8) * a2
        a1._thr = math.clamp(a1._thr + math.clamp(v2 - a1._thr, -v4, v4), 0, v3)

        debug.profileend()

        return a1._thr
    end

    debug.profileend()

    return nil
end

return u0