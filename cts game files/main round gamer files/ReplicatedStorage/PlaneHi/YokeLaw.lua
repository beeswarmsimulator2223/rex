-- Script path: game:GetService("ReplicatedStorage").PlaneHi.YokeLaw
-- Decompile time: 18.77 ms

local INDI = require(script.Parent.INDI)
local u5 = {}
u5.__index = u5

function u5.new(a1) -- Line: 87; upvalues: INDI (val), u5 (val)
    return (setmetatable(
        {
            _active = false,
            cfg = a1,
            indiP = INDI.new(a1, "pitch"),
            indiR = INDI.new(a1, "roll"),
        },
        u5
    ))
end

function u5:Reset() -- Line: 100
    self._active = false
    self._gammaRef = nil
    self._phiRef = nil

    self.indiP:Reset()
    self.indiR:Reset()
end

function u5:Step(a2, a3, a4) -- Line: 110
    local v1
    debug.profilebegin("Plane.YokeLaw:Step")

    local cfg = self.cfg
    local dt = a4.dt
    local eff = a4.eff
    local v2 = a4.vel / a4.spm
    local Magnitude = v2.Magnitude
    local v3 = not a4.grounded

    if v3 then
        v3 = false

        if Magnitude > 5 then
            v3 = eff

            if v3 then
                v3 = false

                if 0.001 < (eff.pitch or 0) then
                    v3 = 0.001 < (eff.roll or 0)
                end
            end
        end
    end

    if not v3 then
        if self._active then
            self:Reset()
        end

        debug.profileend()

        return a2, a3
    end

    if not self._active then
        self._active = true
        self.indiP:SetActuator(a4.uP or a2)
        self.indiR:SetActuator(a4.uR or a3)

        self._gammaRef = nil
        self._phiRef = nil
    end

    local cf = a4.cf
    local X = a4.angVel.X
    local Z = a4.angVel.Z
    local RightVector = cf.RightVector
    local v4 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X * RightVector.X + RightVector.Z * RightVector.Z)))
    local v5 = math.asin((math.clamp(v2.Y / math.max(Magnitude, 0.001), -1, 1)))
    local v6 = math.min(math.rad(cfg.TURN_SPEED_PITCH or math.deg(cfg.NDI_PITCH_RATE or 2.5)), ((cfg.YOKE_G_MAX or math.min(cfg.G_LIMIT_PITCH or 6, 3.5)) - 1) * 9.80665 / (math.max(Magnitude, 1)))
    local v7 = math.max(math.cos(v4), 0.2)
    v2 = 9.80665 / math.max(Magnitude, 1) * math.sin(v4) ^ 2 / v7
    local v8 = math.abs(a2)

    if not (v8 > 0.02) then
        if not self._gammaRef then
            self._gammaRef = v5 + X * v7 * 0.25
        end

        v1 = math.clamp((self._gammaRef - v5) / 1.2 / v7 + v2, -v6, v6)
        local v9 = cf:VectorToObjectSpace(a4.vel)
        v8 = math.atan2(-v9.Y, (math.max(-v9.Z, 0.1)))
        v9 = math.rad((a4.stallDeg or 15) * 0.75)

        if v9 < v8 then
            v1 = math.min(v1, -(v8 - v9) / 0.5)
            self._gammaRef = v5
        end
    else
        self._gammaRef = nil
        v1 = a2 * v6 + v2
    end

    v6 = math.min(math.rad(cfg.TURN_SPEED_ROLL or math.deg(cfg.NDI_ROLL_RATE or 4)), (math.rad(cfg.YOKE_ROLL_RATE_MAX or 90)))

    if not (0.02 < (math.abs(a3))) then
        if not self._phiRef then
            v7 = v4 + Z * 0.15

            if (math.abs(v7)) < 0.06981317007977318 then
                v7 = 0
            end

            self._phiRef = v7
        end

        v8 = math.clamp(((self._phiRef - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / 0.6, -v6, v6)
    else
        self._phiRef = nil
        v8 = a3 * v6
    end

    v6 = self.indiP:Step(v1, X, eff.pitch, dt, (math.min(1, eff.pitchLimit or 1)))
    v4 = self.indiR:Step(v8, Z, eff.roll, dt, (math.min(1, eff.rollLimit or 1)))
    local _dbg = self._dbg or {}
    self._dbg = _dbg
    local _dbg_2 = self._dbg
    local _dbg_3 = self._dbg
    _dbg_2.qCmd = v1
    _dbg_3.pCmd = v8
    local _dbg_4 = self._dbg
    local _dbg_5 = self._dbg
    local _gammaRef_2 = self._gammaRef
    local _phiRef_2 = self._phiRef
    _dbg_4.gammaRef = _gammaRef_2
    _dbg_5.phiRef = _phiRef_2

    debug.profileend()

    return v6, v4
end

return u5