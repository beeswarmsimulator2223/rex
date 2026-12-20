-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AimLaw
-- Decompile time: 274.92 ms

local INDI = require(script.Parent.INDI)
local RatePID = require(script.Parent.RatePID)
local AimLaw2 = require(script.Parent.AimLaw2)

require(script.Parent.FlightMode)

local u20 = {}
u20.__index = u20
u20.DEFAULTS = {
    AIM_G_IN = 12,
    AIM_G_FULL = 25,
    AIM_G_ONSET = 6,
    AIM_POINT_LAG = 0.1,
    AIM_POINT_TAU = 0.12,
    AIM_LOCK_DEG = 0,
    AIM_LOCK_SLIP_K = 1.5,
    AIM_LOCK_LEVEL_FAST = 0,
    AIM_SLIP_BANK_K = 0,
    AIM_POINT_SLIP_BANK_K = 1.5,
    AIM_ASSIST = 0.25,
    AIM_ASSIST_IN = 1.5,
    AIM_ASSIST_OUT = 3,
    AIM_ASSIST_TAU = 0.15,
    AIM_ASSIST_RATE_TAU = 0.08,
    AIM_ASSIST_G_FULL = 3,
    AIM_ASSIST_G_NONE = 4,
    AIM_ASSIST_STALL = 0.6,
    AIM_ASSIST_INDI = 1,
    AIM_POINT_INT = 6,
    AIM_POINT_INT_MOST = 3,
    AIM_POINT_INT_DROP = 0.08,
    AIM_POINT_TAU_YAW = 0.28,
    AIM_MAGNET = 2,
    AIM_MAGNET_DEG = 5,
    AIM_MAGNET_HOLD = 1.5,
    AIM_DEG_PER_G = 3,
    AIM_G_POWER = 1.5,
    AIM_TURN_RATE_LAW = 0,
    AIM_TURN_TAU = 1,
    AIM_TURN_BRAKE = 1.2,
    AIM_TURN_FINE_TAU = 0.35,
    AIM_SMALL_G = 0.15,
    AIM_SMALL_IN = 2.5,
    AIM_SMALL_OUT = 5,
    AIM_FINE_I = 4,
    AIM_FINE_I_MOST = 0.35,
    AIM_FINE_I_LEAK = 2,
    AIM_CLOSE_LEAD = 0.15,
    AIM_FF_SMOOTH = 0.18,
    AIM_INPUT_SMOOTH = 0.08,
    AIM_FF_MOST = 1.6,
    AIM_FF_DEAD = 1.5,
    AIM_FF_SMOOTH_DOWN = 0.03,
    AIM_FF_BANK_SMOOTH_DOWN = 0.05,
    AIM_FF_CATCH = 0.4,
    AIM_FF_CATCH_FLOOR = 1,
    AIM_FF_GATE_SMOOTH = 0.15,
    AIM_FF_BANK_SMOOTH = 0.3,
    AIM_FF_BANK_DEAD = 1.2,
    AIM_FF_BANK_RUN_IN = 0.15,
    AIM_FF_BANK_RUN_FULL = 0.45,
    AIM_FF_BANK_RUN_MIN = 3,
    AIM_LIFT_BANK_SIDE_IN = 0.05,
    AIM_LIFT_BANK_SIDE_FULL = 0.2,
    AIM_BANK_CALM = 0.25,
    AIM_ROLLOUT_IN = 8,
    AIM_ROLLOUT_FULL = 20,
    AIM_ROLLOUT_GAIN = 1,
    AIM_LIFT_HOLD_MARGIN = 0.15,
    AIM_LIFT_HOLD_SHARE = 1,
    AIM_ARRIVE_UNLOAD = 0,
    AIM_ARRIVE_SLACK = 0.5,
    AIM_BANK_DEAD_DEG = 4,
    AIM_BANK_DEAD_WAIT = 1.5,
    AIM_BANK_DEAD_FULL = 1.5,
    AIM_LIFT_HOLD_KEEP = 0,
    AIM_LIFT_HOLD_KEEP_S = 1.5,
    AIM_PATH_LEAD = 0,
    AIM_BANK_FROM_PATH = 0,
    AIM_ROLLOUT_LEAD = 0,
    AIM_LIFT_FROM_NOSE_SLIP = 0,
    AIM_INNER_PID = 0,
    AIM_LAW2 = 0,
    AIM_INPUT_SMOOTH_SLOW = 0.35,
    AIM_JITTER_SLOW = 0.7,
    AIM_JITTER_FAST = 1.2,
    AIM_JITTER_HOLD = 0.5,
    AIM_LINE_LEAD = 0.12,
    AIM_NOSE_ROLL_ALPHA = 7,
    AIM_NOSE_ROLL_IN = 6,
    AIM_NOSE_ROLL_OUT = 15,
    AIM_NO_LOFT = 0,
    AIM_PID_KP = 7,
    AIM_PID_KI = 14,
    AIM_PID_KD = 0.05,
    AIM_PUSH_SIDE = 30,
    AIM_PUSH_MOST = 30,
    AIM_PUSH_BANK = 30,
    AIM_UNLOAD_G = 0,
    AIM_NEG_G = -2,
    AIM_ALPHA_MARGIN = 1.5,
    AIM_ALPHA_LIMIT_DEG = 90,
    AIM_ALPHA_SHARE = 0.85,
    AIM_LIMIT_K = 5,
    AIM_MEASURED_EFF = 0,
    AIM_LIMIT_LEAD = 0.35,
    AIM_LIMIT_BRAKE = 0.35,
    AIM_LIMIT_LEAD_BOTH = 0,
    AIM_PULL_ON_LINE = 1,
    AIM_LIFT_FROM_NOSE = 1,
    AIM_ROLL_RATE = 260,
    AIM_ROLL_AVAIL = 0.85,
    AIM_BW_LEAST = 0.4,
    AIM_ROLL_FIRST_SHARE = 0.4,
    AIM_ROLL_FIRST_IN = 5,
    AIM_ROLL_FIRST_FULL = 20,
    AIM_ROLL_FREE_ALPHA = 5,
    AIM_ROLL_SLOW_ALPHA = 15,
    AIM_ROLL_K = 4.5,
    AIM_LEVEL_K = 2.2,
    AIM_LEVEL_RATE = 70,
    AIM_ROLL_OVER_TIME = 1.5,
    AIM_ROLL_OVER_BELOW = 30,
    AIM_ROLLOUT_BUDGET = 1.5,
    AIM_LEVEL_ALPHA = 2.5,
    AIM_LEVEL_LEAST = 0.35,
    AIM_ROLL_BRAKE = 0.35,
    AIM_ROLL_LAG = 0.15,
    AIM_ACT_LEAD_R = 0.6,
    AIM_ACT_LEAD_P = 0.5,
    AIM_BANK_SMOOTH = 0.25,
    AIM_FINE_IN = 2.5,
    AIM_FINE_OUT = 7,
    AIM_FINE_G_FULL = 2,
    AIM_FINE_G_NONE = 4,
    AIM_LIGHT_G_FULL = 2,
    AIM_LIGHT_G_NONE = 4,
    AIM_BETA_K = 5,
    AIM_FINE_BETA_FREE = 0.6,
    AIM_FINE_SLIP_MAX = 0,
    AIM_FINE_I_NEAR = 0,
    AIM_POINT_BETA_FREE = 1,
    AIM_POINT_SLIP_MAX = 6,
    AIM_POINT_I = 12,
    AIM_POINT_I_LEAK = 8,
    AIM_POINT_I_MOST = 0.6,
    AIM_POINT_I_NEAR = 0,
    AIM_FINE_I_PAST = 0.25,
    AIM_YAW_K = 2.5,
    AIM_YAW_FF = 1,
    AIM_LIFT_IN = 3,
    AIM_LIFT_FULL = 8,
    AIM_ROLL_EXCESS_G = 0,
    AIM_LIFT_REACH = 1,
    AIM_KEY_ROLL_RATE = 3,
    AIM_ROLL_RELEASE_STOP = 0.5,
    AIM_ROLL_RELEASE_DONE = 0.35,
    AIM_KEY_ROLL_NOSE = 1,
    AIM_DEADZONE_DEG = 0.03,
    AIM_SOFT_ZONE_DEG = 0,
    AIM_ROTATE_DEG = 8,
    AIM_CLIMB_OUT_S = 20,
    AIM_CLIMB_OUT_M = 60,
    AIM_GROUND_PITCH = 2,
}

function u20.new(a1) -- Line: 286; upvalues: u20 (val), INDI (val), RatePID (val)
    local v1 = setmetatable(
        {},
        u20
    )
    v1.config = a1
    local v2 = {INDI_NU_MARGIN = a1.AIM_INDI_MARGIN or 2.5}
    local v3 = {__index = a1}
    local v4 = setmetatable(v2, v3)
    v1.indiPitch = INDI.new(v4, "pitch")
    v1.indiRoll = INDI.new(v4, "roll")
    v1.indiYaw = INDI.new(v4, "yaw")
    v1.pidPitch = RatePID.new(v4, "pitch")
    v1.pidRoll = RatePID.new(v4, "roll")
    v1.ownsEnvelope = true
    v1._dbg = {}

    v1:Reset()

    return v1
end

local u185 = game:GetService("RunService"):IsStudio()
u20.live = {}

function u20:_k(a2) -- Line: 311; upvalues: u20 (val), u185 (val)
    local v1 = u20.live[a2]

    if v1 ~= nil then
        return v1
    end

    if u185 then
        local Attribute = workspace:GetAttribute("AimK_" .. a2)

        if Attribute ~= nil then
            return Attribute
        end
    end

    local v2 = self.config[a2]

    if v2 == nil then
        return u20.DEFAULTS[a2]
    end

    return v2
end

function u20:_actLag() -- Line: 332; upvalues: u185 (val)
    local v1 = self.config.CS_MAX_SLEW or 6

    if u185 then
        local Attribute = workspace:GetAttribute("TestActRate")

        if type(Attribute) == "number" then
            v1 = Attribute
        end
    end

    return (math.max(1 / math.max(v1, 0.2) - 0.16666666666666666, 0))
end

function u20:Reset() -- Line: 341
    self.indiPitch:Reset()
    self.indiRoll:Reset()
    self.indiYaw:Reset()
    self.pidPitch:Reset()
    self.pidRoll:Reset()

    self._pathPrev = nil
    self._pathRate = 0
    self._p2 = nil
    self._aimPrev = nil
    self._aimPrevRaw = nil
    self._handMix = nil
    self._rawSpeed = nil
    self._ff = Vector3.new(0, 0, 0)
    self._ffBank = nil
    self._ffRun = 0
    self._perAvail = nil
    self._aSmooth = nil
    self._aLed = nil
    self._ffGate = nil
    self._upWant = nil
    self._pushing = false
    self._rollSign = 0
    self._altRef = nil
    self._yawI = 0
    self._offPrev = nil
    self._offRate = 0
    self._keyHeld = false
    self._stopUntil = 0
    self._bigMove = false
    self._deadT = 0
    self._pointMode = false
    self._magMix = 0
    self._holdKeep = 0
    self._holdAsk = 0
    self._slipCut = 1
    self._perA = nil
    self._lock = 0
    self._pointInt = nil
    self._levelTurn = false
    self._phiCap = nil
end

function u20.SetActuatorState(a1, a2, a3) -- Line: 376
    a1.indiPitch:SetActuator(a2)
    a1.indiRoll:SetActuator(a3)
    a1.pidPitch:SetActuator(a2)
    a1.pidRoll:SetActuator(a3)
end

function u20.BleedIntegral(a1, a2, a3, a4) -- Line: 384
end

function u20.WorldMoved(a1, a2) -- Line: 388; upvalues: AimLaw2 (val)
    if a1._aimPrev then
        a1._aimPrev = a2:VectorToWorldSpace(a1._aimPrev)

        if a1._aimPrevRaw then
            a1._aimPrevRaw = a2:VectorToWorldSpace(a1._aimPrevRaw)
        end
    end

    if a1._ff then
        a1._ff = a2:VectorToWorldSpace(a1._ff)
    end

    if a1._ffBank then
        a1._ffBank = a2:VectorToWorldSpace(a1._ffBank)
    end

    if a1._upWant then
        a1._upWant = a2:VectorToWorldSpace(a1._upWant)
    end

    if a1._aSmooth then
        a1._aSmooth = a2:VectorToWorldSpace(a1._aSmooth)

        if a1._aLed then
            a1._aLed = a2:VectorToWorldSpace(a1._aLed)
        end
    end

    AimLaw2.worldMoved(a1, a2)
end

local function smoothstep(a1, a2, a3) -- Line: 413
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function rollTo(a1, a2) -- Line: 419; types: a1: userdata, a2: vector
    local v1 = a1:VectorToObjectSpace(a2)
    return (math.atan2(-v1.X, v1.Y))
end

function u20:_assist(a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 426
    -- types: self: table, a2: userdata, a3: vector, a4: vector, a5: vector, a6: number, a7: number, a8: number
    local v1 = self:_k("AIM_ASSIST")

    if not (v1 <= 0)
        and not self.grounded
        and not self.aimFrozen
        and not self._pushing then
        local v2 = math.abs(self.pilotYaw or 0)

        if not (v2 > 0.05) then
            v2 = math.acos((math.clamp(a2.LookVector:Dot(a3), -1, 1)))
            local v3 = math.rad((self:_k("AIM_ASSIST_IN")))
            local v4 = math.rad((self:_k("AIM_ASSIST_OUT")))
            local v5 = math.clamp((v2 - v3) / (v4 - v3), 0, 1)
            local v6 = 1 - v5 * v5 * (3 - v5 * 2)
            v4 = self:_k("AIM_ASSIST_G_FULL")
            v5 = self:_k("AIM_ASSIST_G_NONE")
            local v7 = math.clamp((math.abs(a6) - v4) / (v5 - v4), 0, 1)
            local v8 = v6 * (1 - v7 * v7 * (3 - v7 * 2))
            v2 = self:_k("AIM_ASSIST_STALL")
            v3 = v2 * a8
            v4 = (v2 + 0.2) * a8
            local v9 = math.clamp((math.abs(a7) - v3) / (v4 - v3), 0, 1)
            v8 = v8 * (1 - v9 * v9 * (3 - v9 * 2))

            if v8 <= 0 then
                return nil
            end

            v2 = a2:VectorToObjectSpace(a3)
            v6 = a2:VectorToObjectSpace(a4)
            local v10 = math.max(self:_k("AIM_ASSIST_TAU"), 0.02)
            v3 = 1 / math.max(self:_k("AIM_ASSIST_RATE_TAU"), 0.02)
            v4 = (v6.X + math.atan2(v2.Y, -v2.Z) / v10 - a5.X) * v3
            v5 = (v6.Y + math.atan2(-v2.X, -v2.Z) / v10 - a5.Y) * v3
            local pitchPhys = a9.pitchPhys or a9.pitch or 0
            v3 = v1 * math.max(pitchPhys, 0)
            local yawPhys = a9.yawPhys or a9.yaw or 0
            v10 = v1 * math.max(yawPhys, 0)

            return (Vector3.new(math.clamp(v4, -v3, v3) * v8, math.clamp(v5, -v10, v10) * v8, 0))
        end
    end

    return nil
end

function u20:_rollOutCap(a2, a3, a4, a5, a6, a7, a8)
    -- Line: 458
    -- types: self: table, a2: vector, a3: number, a4: vector, a5: number, a6: number?, a8: number
    local config = self.config
    local v1 = self:_k("AIM_ROLLOUT_BUDGET")
    local v2 = Vector3.new(0, 1, 0) - a4 * a4.Y
    self._phiCap = nil

    if v1 > 0 and not self.grounded and a3 > 0.0001 and 0.2 < v2.Magnitude then
        local v3, v4
        local Unit = v2.Unit
        local v5 = a4:Cross(Unit)
        local v6 = a2:Dot(v5)
        local v7 = (a2:Dot(Unit)) + 9.81 * v2.Magnitude
        local v8 = math.rad((self:_k("AIM_LEVEL_RATE")))

        if config.ROLL_PB2V and config.WING_SPAN_M and a6 then
            v8 = math.min(v8, (self:_k("AIM_ROLL_AVAIL")) * config.ROLL_PB2V * 2 * a6 / config.WING_SPAN_M * (a7.rollLimit or 1))
        end

        local u343 = math.max(v8, 0.08726646259971647)
        self._pRoll = u343
        local v9 = self:_k("AIM_ROLL_OVER_TIME")

        if not (v9 > 0) or not (v7 < 2.943) or not (a3 > 0.7853981633974483) then
            self._levelTurn = false
            self._dbg.rollOver = nil
        else
            v4 = math.rad((self:_k("AIM_ROLL_OVER_BELOW")))

            if not (-math.sin(v4) < a8) then
                self._levelTurn = false
                self._dbg.rollOver = nil
            else
                local _cfNow = self._cfNow
                v3 = if not _cfNow then
                    0
                else
                    math.atan2(math.abs((_cfNow.UpVector:Dot(v5))), (_cfNow.UpVector:Dot(Unit)))
                v4 = math.atan2(math.abs(v6), v7)

                if self._levelTurn then
                    self._levelTurn = true
                    a2 = v5
                        * ((if 0.49050000000000005 < (math.abs(v6)) then
                            math.sign(v6)
                        else
                            if not _cfNow
                                or not (0.05 < (math.abs((_cfNow.UpVector:Dot(v5))))) then
                                1
                            else
                                math.sign((_cfNow.UpVector:Dot(v5))))
                            * math.max(a2.Magnitude, 9.81))
                    v6 = a2:Dot(v5)
                    v7 = 9.81 * v2.Magnitude
                    self._dbg.rollOver = 0
                elseif not (v9 < (v4 - v3) / u343) then
                    self._dbg.rollOver = 1
                else
                    self._levelTurn = true
                    a2 = v5
                        * ((if 0.49050000000000005 < (math.abs(v6)) then
                            math.sign(v6)
                        else
                            if not _cfNow
                                or not (0.05 < (math.abs((_cfNow.UpVector:Dot(v5))))) then
                                1
                            else
                                math.sign((_cfNow.UpVector:Dot(v5))))
                            * math.max(a2.Magnitude, 9.81))
                    v6 = a2:Dot(v5)
                    v7 = 9.81 * v2.Magnitude
                    self._dbg.rollOver = 0
                end
            end
        end

        if not (v7 > 2.943) then
            if v1 > 0 then
                self._dbg.rollOutCap = nil
            end
        elseif 0.001 < (math.abs(v6)) then
            local v10
            local u344 = math.max((a7.rollPhys or a7.roll or 2) * (a7.rollLimit or 1) * self:_k("AIM_ROLL_BRAKE"), 0.3)
            local u342 = (self:_k("AIM_ROLL_LAG")) + (self:_k("AIM_ACT_LEAD_R")) * self:_actLag()

            local function turnWhileLevelling(a1) -- Line: 508; upvalues: a5 (val), u342 (val), u343 (ref), u344 (val)
                return 9.81 / a5
                    * ((math.tan(a1)) * u342
                        + (1 / u343 + u343 / (u344 * math.max(a1, 0.001)))
                            * -math.log((math.cos(a1))))
            end

            v3 = a3 / v1
            v4 = 0
            local v11 = 1.5533430342749532

            if not (9.81 / a5
                * (math.tan(v11) * u342
                    + (1 / u343 + u343 / (u344 * math.max(v11, 0.001)))
                        * -math.log((math.cos(v11))))
                <= v3) then
                local v12

                for i = 1, 14 do
                    v12 = (v4 + v11) / 2

                    if not (v3
                        < 9.81 / a5
                            * (math.tan(v12) * u342
                                + (1 / u343 + u343 / (u344 * math.max(v12, 0.001)))
                                    * -math.log((math.cos(v12))))) then
                        v4 = v12
                    else
                        v11 = v12
                    end
                end
            else
                v4 = v11
                v10 = self
            end

            v10._phiCap = v4

            if not (v4 < math.atan2(math.abs(v6), v7)) then
                v10._dbg.rollOutCap = nil
            else
                v3 = (math.tan(v4)) * v7
                a2 = a2 + v5 * (math.sign(v6) * v3 - v6)
                v10._dbg.rollOutCap = math.deg(v4)
            end
        elseif v1 > 0 then
            self._dbg.rollOutCap = nil
        end
    end

    return a2
end

function u20:_capBank(a2, a3) -- Line: 542; types: self: table, a2: vector, a3: vector
    local _phiCap = self._phiCap
    local v1 = Vector3.new(0, 1, 0) - a3 * a3.Y

    if _phiCap and not (v1.Magnitude < 0.2) then
        local Unit = v1.Unit
        local v2 = a3:Cross(Unit)
        local v3 = a2:Dot(Unit)
        local v4 = a2:Dot(v2)

        if not (v3 <= 0) and not (math.atan2(math.abs(v4), v3) <= _phiCap) then
            return (Unit * math.cos(_phiCap) + v2 * ((math.sign(v4)) * math.sin(_phiCap))).Unit
        end

        return a2
    end

    return a2
end

function u20.Update(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 557; upvalues: AimLaw2 (val), u185 (val)
    debug.profilebegin("Plane.AimLaw:Update")

    a1._assistPrev = a1.assistAcc
    a1.assistAcc = nil

    if a2 and not (a5 <= 0) then
        local u6796, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
            v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42,
            v43, v44, v45, v46, v47
        local config = a1.config
        local v48 = config.STUDS_PER_METER or 1
        local v49 = a7 and a7 / v48
        local CFrame_2 = a3.CFrame
        local LookVector = CFrame_2.LookVector
        local UpVector = CFrame_2.UpVector
        local LookVector_2 = a2.LookVector

        if a1.grounded then
            a1._groundAt = os.clock()

            if a1.catapult then
                a1._fromCat = true
            elseif a3.AssemblyLinearVelocity.Magnitude / v48 < 20 then
                a1._fromCat = false
            end
        elseif a1._fromCat and a1._groundAt then
            v1 = os.clock() - a1._groundAt

            if v1 < a1:_k("AIM_CLIMB_OUT_S") and (v49 or (1 / 0)) < a1:_k("AIM_CLIMB_OUT_M") then
                v1 = a1:_k("AIM_CLIMB_OUT_M") / 2
                v2 = math.clamp(((v49 or 0) - v1) / v1, 0, 1)
                v1 = math.rad((a1:_k("AIM_ROTATE_DEG")) + (2 - (a1:_k("AIM_ROTATE_DEG"))) * v2)

                if math.asin((math.clamp(LookVector_2.Y, -1, 1))) < v1 then
                    v2 = Vector3.new(LookVector_2.X, 0, LookVector_2.Z)
                    local Unit = if not (0.001 < v2.Magnitude) then
                        Vector3.new(CFrame_2.LookVector.X, 0, CFrame_2.LookVector.Z).Unit
                    else
                        v2.Unit
                    LookVector_2 = Unit * math.cos(v1)
                        + Vector3.new(0, 1, 0) * math.sin(v1)
                end
            end
        end

        local v50 = a8 or {}

        if a1:_k("AIM_LAW2") ~= 0 and not a1.grounded then
            local err, success
            success, err, v3, v4 = pcall(AimLaw2.update, a1, LookVector_2, a3, a4, a5, a6, v50)

            if success then
                debug.profileend()
                return err, v3, v4
            end

            if not a1._law2Warned then
                a1._law2Warned = true
                warn("AimLaw2 failed, flying AimLaw: " .. tostring(err))
            end
        end

        a1._p2 = nil
        local airVel = a1.airVel or a3.AssemblyLinearVelocity
        v1 = airVel / v48
        v2 = math.max(v1.Magnitude, 1)
        v3 = CFrame_2:VectorToObjectSpace(v1)
        v4 = math.atan2(-v3.Y, (math.max(-v3.Z, 0.001)))
        local v51 = math.atan2(v3.X, (math.max(-v3.Z, 0.001)))
        local Unit_2 = if not (1 < v1.Magnitude) then LookVector else v1.Unit
        local X_4 = a4.X
        local Y_2 = a4.Y
        local Z_3 = a4.Z
        local v52 = 1
        local AeroForce = a3:FindFirstChild("AeroForce")
        local AssemblyMass = a3.AssemblyMass

        if AeroForce and AeroForce:IsA("VectorForce") and AssemblyMass > 0 then
            v52 = (AeroForce.Force:Dot(UpVector)) / (AssemblyMass * 9.81 * v48)
        end

        v48 = nil
        local v53 = LookVector_2
        local v54 = 0
        local v55 = a1:_k("AIM_INPUT_SMOOTH_SLOW")
        local v56 = a1:_k("AIM_INPUT_SMOOTH")

        if v56 < v55 and not a1.aimFrozen then
            v5 = a1._aSmooth or LookVector_2
            v6 = math.acos((math.clamp((a1._aLed or v5):Dot(LookVector_2), -1, 1)))
            v7 = math.rad((a1:_k("AIM_JITTER_SLOW")))
            v8 = math.rad((a1:_k("AIM_JITTER_FAST")))
            v9 = math.clamp((v6 - v7) / (v8 - v7), 0, 1)
            v54 = math.max(v9 * v9 * (3 - v9 * 2), (a1._handMix or 0) - a5 / (math.max(a1:_k("AIM_JITTER_HOLD"), 0.001)))
            a1._handMix = v54
            v6 = v55 + (v56 - v55) * v54
            a1._aSmooth = v5:Lerp(LookVector_2, 1 - (math.exp(-a5 / (math.max(v6, 0.001))))).Unit
            v48 = v6
        end

        local _aSmooth = if not v48 then LookVector_2 else a1._aSmooth

        if not v48 then
            a1._aLed = nil
        end

        if a1._aimPrev then
            v56 = a1._aimPrev:Cross(_aSmooth)
            local Magnitude_2 = v56.Magnitude
            v6 = if not (Magnitude_2 > 1e-07) then
                Vector3.new(0, 0, 0)
            else
                v56.Unit * (math.asin((math.min(Magnitude_2, 1))) / a5)

            if v48 and a1._aimPrevRaw then
                v5 = a1._aimPrevRaw:Cross(v53)
                local Magnitude_3 = v5.Magnitude
                v7 = if not (Magnitude_3 > 1e-07) then
                    Vector3.new(0, 0, 0)
                else
                    v5.Unit * (math.asin((math.min(Magnitude_3, 1))) / a5)
                v5 = (a1._rawSpeed or 0)
                    + (v7.Magnitude - (a1._rawSpeed or 0)) * (1 - math.exp(-a5 / 0.1))
                a1._rawSpeed = v5

                if v5 < v6.Magnitude then
                    v6 = if not (v5 > 1e-06) then Vector3.new(0, 0, 0) else v6.Unit * v5
                end

                v6 = v6:Lerp(v7, (math.min(v54 * 4, 1)))
            end

            v7 = a1:_k("AIM_FF_MOST")

            if v7 < v6.Magnitude then
                v6 = v6.Unit * v7
            end

            v7 = a1:_k("AIM_FF_SMOOTH_DOWN")
            v8 = if not (v7 > 0) then
                a1:_k("AIM_FF_SMOOTH")
            else
                if not (v6.Magnitude < a1._ff.Magnitude) then a1:_k("AIM_FF_SMOOTH") else v7
            a1._ff = a1._ff:Lerp(v6, 1 - math.exp(-a5 / (math.max(v8, 0.001))))
            v8 = a1:_k("AIM_FF_BANK_SMOOTH_DOWN")
            v7 = if not (v8 > 0) then
                a1:_k("AIM_FF_BANK_SMOOTH")
            else
                if not (v6.Magnitude < (a1._ffBank or Vector3.new(0, 0, 0)).Magnitude) then
                    a1:_k("AIM_FF_BANK_SMOOTH")
                else
                    v8
            v8 = 1 - math.exp(-a5 / (math.max(v7, 0.001)))
            a1._ffBank = (a1._ffBank or Vector3.new(0, 0, 0)):Lerp(v6, v8)
        end

        a1._aimPrev = _aSmooth
        a1._aimPrevRaw = v53
        local _ff = if not a1.aimFrozen then a1._ff else Vector3.new(0, 0, 0)
        v56 = math.rad((a1:_k("AIM_FF_DEAD")))

        if v56 > 0 then
            v6 = v56 * 2
            v8 = math.clamp((_ff.Magnitude - v56) / (v6 - v56), 0, 1)
            _ff = _ff * (v8 * v8 * (3 - v8 * 2))
        end

        v56 = Vector3.new(0, 0, 0)
        v5 = a1._ffBank or Vector3.new(0, 0, 0)
        v6 = math.rad((a1:_k("AIM_FF_BANK_DEAD")))

        if not a1.aimFrozen and v6 < v5.Magnitude then
            v56 = v5.Unit * (v5.Magnitude - v6)
        end

        v6 = a1:_k("AIM_FF_BANK_RUN_FULL")

        if v6 > 0 then
            local _ff_2 = a1._ff
            v8 = false
            local Magnitude_4 = _ff_2.Magnitude

            if math.rad((a1:_k("AIM_FF_BANK_RUN_MIN"))) < Magnitude_4 then
                v8 = true

                if not (v5.Magnitude < 0.0001) then
                    v8 = 0.7 < (_ff_2.Unit:Dot(v5.Unit))
                end
            end

            v9 = if not v8 then
                math.max((a1._ffRun or 0) - 2 * a5, 0)
            else
                (a1._ffRun or 0) + a5
            a1._ffRun = v9
            v10 = a1:_k("AIM_FF_BANK_RUN_IN")
            v8 = math.clamp((a1._ffRun - v10) / (v6 - v10), 0, 1)
            v56 = v56 * (v8 * v8 * (3 - v8 * 2))
        end

        v5 = a1:_k("AIM_INPUT_SMOOTH")

        if v48 then
            local _aSmooth_2 = a1._aSmooth
            v7 = a1._ff * v48
            v8 = math.acos((math.clamp(_aSmooth_2:Dot(v53), -1, 1)))

            if 1e-06 < v7.Magnitude then
                _aSmooth_2 = (CFrame.fromAxisAngle(v7.Unit, (math.min(v7.Magnitude, v8)))):VectorToWorldSpace(_aSmooth_2)
            end

            a1._aLed = _aSmooth_2
        elseif not (v5 > 0) or a1.aimFrozen then
            a1._aSmooth = nil
        else
            if a1._aSmooth then
                a1._aSmooth = a1._aSmooth:Lerp(LookVector_2, 1 - (math.exp(-a5 / v5))).Unit
            else
                a1._aSmooth = LookVector_2
            end

            local _aSmooth_4 = a1._aSmooth
            v7 = _ff * v5

            if 1e-06 < v7.Magnitude then
                _aSmooth_4 = (CFrame.fromAxisAngle(v7.Unit, v7.Magnitude)):VectorToWorldSpace(_aSmooth_4)
            end

            LookVector_2 = _aSmooth_4
        end

        v53 = math.acos((math.clamp(LookVector:Dot(LookVector_2), -1, 1)))
        v5 = LookVector:Cross(LookVector_2)
        local RightVector = if not (v5.Magnitude < 0.0001) then
            v5.Unit
        else
            if not (v53 > 1) then Vector3.new(0, 0, 0) else CFrame_2.RightVector
        v6 = math.max(v53 - math.rad((a1:_k("AIM_DEADZONE_DEG"))), 0)
        v7 = 0
        v8 = a1:_k("AIM_LOCK_DEG")

        if v8 > 0 and not a1.aimFrozen and not a1._pushing then
            v10 = math.rad(v8)
            v11 = math.rad(2 * v8)
            v12 = math.clamp((v53 - v10) / (v11 - v10), 0, 1)
            v7 = 1 - v12 * v12 * (3 - v12 * 2)
        end

        a1._lock = v7
        v8 = (a1.stallSpeedMS or 60)
            * math.sqrt((math.max(config.G_LIMIT_PITCH or 7, 1)))
        v9 = (a1:_k("AIM_POINT_TAU")) / math.clamp((a6 or v8) / v8, a1:_k("AIM_BW_LEAST"), 1)
        v8 = a1:_k("AIM_MAGNET")

        if v8 > 0 then
            v10 = math.max(if not v48 then 1 else v54, (a1._magMix or 0) - a5 / (math.max(a1:_k("AIM_MAGNET_HOLD"), 0.001)))
            a1._magMix = v10
            v14 = v8 * v10
            v15 = math.rad((a1:_k("AIM_MAGNET_DEG")))
            v16 = math.clamp((v53 - 0) / (v15 - 0), 0, 1)
            v9 = v9 / (1 + v14 * (1 - v16 * v16 * (3 - v16 * 2)))
        end

        v54 = math.rad((a1:_k("AIM_SOFT_ZONE_DEG")))

        if v54 > 0 and v6 < v54 then
            v6 = v6 * ((v6 / v54) ^ 2 * 0.85 + 0.15)
        end

        v48 = RightVector * (v6 / v9)
        v10 = _ff

        if 0.0001 < _ff.Magnitude then
            v11 = (RightVector * v53):Dot(_ff.Unit)
            v12 = math.clamp((a1:_k("AIM_FF_CATCH_FLOOR")) + v11 / math.rad((a1:_k("AIM_FF_CATCH"))), 0, 1)
            v11 = a1:_k("AIM_FF_GATE_SMOOTH")

            if v11 > 0 then
                v12 = (a1._ffGate or v12)
                    + (v12 - (a1._ffGate or v12)) * (1 - math.exp(-a5 / v11))
            end

            a1._ffGate = v12
            v10 = _ff * v12
        end

        v11 = a3.AssemblyAngularVelocity - v10
        v11 = v11 - LookVector * (v11:Dot(LookVector))
        v48 = (RightVector * v6
            - v11 * ((a1:_k("AIM_POINT_LAG")) + (a1:_k("AIM_ACT_LEAD_P")) * a1:_actLag()))
            / v9
        v9 = a1:_k("AIM_POINT_INT")
        v11 = a1._pointInt or Vector3.new(0, 0, 0)

        if not (v9 > 0) or a1.aimFrozen then
            v12 = 0
        else
            v14 = math.clamp((_ff.Magnitude - 0.03490658503988659) / 0.03490658503988659, 0, 1)
            v12 = v14 * v14 * (3 - v14 * 2)
        end

        local v57 = math.rad((a1:_k("AIM_ASSIST_IN")))
        local v58 = math.rad((a1:_k("AIM_ASSIST_OUT")))
        v15 = math.clamp((v53 - v57) / (v58 - v57), 0, 1)
        v12 = v12 * (1 - v15 * v15 * (3 - v15 * 2))

        if not (v12 > 0.05) then
            v11 = v11 * math.exp(-a5 / (math.max(a1:_k("AIM_POINT_INT_DROP"), 0.01)))
        else
            v11 = v11 + RightVector * v6 * v9 * a5 * v12
            v13 = math.rad((a1:_k("AIM_POINT_INT_MOST")))

            if v13 < v11.Magnitude then
                v11 = v11.Unit * v13
            end
        end

        v11 = v11 - LookVector * v11:Dot(LookVector)
        a1._pointInt = v11
        v48 = v48 + v11
        a1._dbg.pointInt = math.deg(v11.Magnitude)
        v10 = CFrame_2:VectorToObjectSpace(v48 + v10)
        v5 = config.G_LIMIT_PITCH or 7
        v11 = math.max(config.G_LIMIT_NEG or -3, (a1:_k("AIM_NEG_G")))
        v12 = math.rad(a1.stallAngleDeg or config.STALL_ANGLE or 15)
        v13 = math.min(v12 - math.rad((a1:_k("AIM_ALPHA_MARGIN"))), v12 * a1:_k("AIM_ALPHA_SHARE"), (math.rad((a1:_k("AIM_ALPHA_LIMIT_DEG")))))

        if a1.limitOff then
            v13 = 1.5533430342749532
        end

        v14 = -v13 * 0.6
        local Y_3 = UpVector.Y
        v58 = (v52 * 9.81 - 9.81 * Y_3) / v2
        v15 = a1:_k("AIM_LIMIT_K")
        v16 = (math.max(math.abs(v52), 0.3))
            / math.max(math.abs(v4), 0.03490658503988659)
        local v59 = (X_4 - v58) * a1:_k("AIM_LIMIT_LEAD")
        local v60 = math.max(v59, 0)
        local v61 = math.min(v59, 0)

        if a1:_k("AIM_LIMIT_LEAD_BOTH") ~= 0 then
            v60 = v59
            v61 = v59
        end

        v59 = math.min(v58 + v15 * (v13 - v4 - v60), v58 + v15 * ((v5 - v52) / v16 - v60))
        v60 = math.max(v58 + v15 * (v14 - v4 - v61), v58 + v15 * ((v11 - v52) / v16 - v61))
        v61 = a1:_k("AIM_LIMIT_BRAKE")

        if v61 > 0 then
            v17 = math.max((v50.pitchPhys or v50.pitch or 1) * (v50.pitchLimit or 1) * v61, 0.05)
            v18 = math.max(a1.config.CS_MAX_SLEW or 6, 0.2)
            v19 = a1.indiPitch._u or 0
            v20 = X_4 - v58
            v21 = (math.min(v13 - v4, (v5 - v52) / v16))
                - (math.max(v20, 0)) * math.max(v19, 0) / v18
            v22 = (math.min(v4 - v14, (v52 - v11) / v16))
                - (math.max(-v20, 0)) * math.max(-v19, 0) / v18
            v59 = math.min(v59, v58 + math.sqrt(v17 * 2 * (math.max(v21, 0))) + v15 * (math.min(v21, 0)))
            v60 = math.max(v60, v58 - math.sqrt(v17 * 2 * (math.max(v22, 0))) - v15 * (math.min(v22, 0)))
            a1._dbg.pAcc = v17
        end

        if v59 < v60 then
            v60 = v59
        end

        v61 = CFrame_2:VectorToObjectSpace(LookVector_2)
        v14 = math.abs((math.atan2(v61.X, -v61.Z)) - (math.atan2(v3.X, -v3.Z)))
        v61 = 0

        if a1._offPrev then
            v3 = (v53 - a1._offPrev) / a5
            a1._offRate = (a1._offRate or 0)
                + (v3 - (a1._offRate or 0)) * (1 - math.exp(-a5 / 0.08))
            v61 = math.max((math.min(a1._offRate, 0)) * a1:_k("AIM_CLOSE_LEAD"), v53 * -0.25)
        end

        a1._offPrev = v53
        v17 = v61
        v18 = a1:_k("AIM_PATH_LEAD")

        if v18 > 0 then
            if a1._pathPrev then
                v19 = math.clamp((v14 - a1._pathPrev) / a5, -2, 2)
                a1._pathRate = (a1._pathRate or 0)
                    + (v19 - (a1._pathRate or 0)) * (1 - math.exp(-a5 / 0.08))
            end

            v17 = math.max(math.min(a1._pathRate or 0, 0) * v18, -v14)
        end

        a1._pathPrev = v14
        v18 = 1
        v19 = a1:_k("AIM_BANK_FROM_PATH")

        if v19 > 0 and not a1.aimFrozen then
            v22 = math.rad((a1:_k("AIM_FINE_IN")))
            v23 = math.rad((a1:_k("AIM_FINE_OUT")))
            v24 = math.clamp((v53 - v22) / (v23 - v22), 0, 1)
            v20 = 1 - v24 * v24 * (3 - v24 * 2)
            v23 = a1:_k("AIM_LIGHT_G_FULL")
            v24 = a1:_k("AIM_LIGHT_G_NONE")
            v25 = math.clamp((math.abs(v52) - v23) / (v24 - v23), 0, 1)
            v18 = 1 - v19 * (v20 * (1 - v25 * v25 * (3 - v25 * 2)))
        end

        v19 = math.max(math.max((v6 + v61) * v18, v14 + v17), 0)
        a1._pointMode = false
        v18 = math.rad((a1:_k("AIM_BANK_DEAD_DEG")))

        if v18 > 0 and not a1.aimFrozen then
            v17 = math.max(a1:_k("AIM_BANK_DEAD_WAIT"), 0.01)
            v20 = if not (v53 > 0.004363323129985824) or not (v53 < v18) then
                math.max((a1._deadT or 0) - 2 * a5, 0)
            else
                (a1._deadT or 0) + a5
            a1._deadT = v20
            v21 = a1:_k("AIM_LIGHT_G_FULL")
            v22 = a1:_k("AIM_LIGHT_G_NONE")
            v14 = math.clamp((math.abs(v52) - v21) / (v22 - v21), 0, 1)
            v61 = 1 - v14 * v14 * (3 - v14 * 2)
            v22 = v17 * 2
            v24 = math.clamp((a1._deadT - v17) / (v22 - v17), 0, 1)
            v61 = v61 * (1 - v24 * v24 * (3 - v24 * 2))

            if a1:_k("AIM_BANK_DEAD_FULL") * v18 < v53 then
                a1._bigMove = true
            elseif v53 < 0.005235987755982988 then
                a1._bigMove = false
            end

            if a1._bigMove then
                v61 = 0
            end

            v20 = false

            if v61 > 0.5 then
                v20 = not a1._bigMove
            end

            a1._pointMode = v20
            v23 = v18 * v61
            v25 = (a1:_k("AIM_BANK_DEAD_FULL")) * v18
            v17 = math.clamp((v19 - v18) / (v25 - v18), 0, 1)
            v19 = math.max(v19 - v23 * (1 - v17 * v17 * (3 - v17 * 2)), 0)
        end

        v19 = v19 * (1 - v7)
        v21 = a1:_k("AIM_TURN_TAU")
        v22 = a1:_k("AIM_TURN_RATE_LAW")

        if v22 ~= 2 then
            v20 = if v22 == 0 or not (v21 > 0) then
                math.min(((math.deg(v19)) / a1:_k("AIM_DEG_PER_G")) ^ a1:_k("AIM_G_POWER"), v5)
            else
                math.min(v2 * (v19 / v21) / 9.81, v5)
        elseif v21 > 0 then
            v23 = v5 * 9.81 / v2
            v20 = math.min(v2 * math.min(v23, math.sqrt(2 * (v23 / (math.max(a1:_k("AIM_TURN_BRAKE"), 0.1))) * v19), v19 / (math.max(a1:_k("AIM_TURN_FINE_TAU"), 0.05))) / 9.81, v5)
        else
            v20 = if v22 == 0 or not (v21 > 0) then
                math.min(((math.deg(v19)) / a1:_k("AIM_DEG_PER_G")) ^ a1:_k("AIM_G_POWER"), v5)
            else
                math.min(v2 * (v19 / v21) / 9.81, v5)
        end

        v22 = math.deg(v19)
        v21 = a1:_k("AIM_SMALL_G") * v22

        if v21 < v20 then
            v24 = v20 - v21
            v25 = a1:_k("AIM_SMALL_IN")
            v26 = a1:_k("AIM_SMALL_OUT")
            v27 = math.clamp((v22 - v25) / (v26 - v25), 0, 1)
            v20 = v21 + v24 * (v27 * v27 * (3 - v27 * 2))
        end

        v23 = LookVector_2
        v24 = a1:_k("AIM_LIFT_FROM_NOSE")
        local v62 = LookVector:Cross(Unit_2)

        if a1:_k("AIM_LIFT_FROM_NOSE_SLIP") == 0 then
            local RightVector_2 = CFrame_2.RightVector
            v62 = RightVector_2 * v62:Dot(RightVector_2)
        end

        local Magnitude_7 = v62.Magnitude

        if v24 > 0 and Magnitude_7 > 1e-06 then
            v23 = (CFrame.fromAxisAngle(v62 / Magnitude_7, math.asin((math.min(Magnitude_7, 1))) * v24)):VectorToWorldSpace(LookVector_2)
        end

        v24 = v23 - Unit_2 * v23:Dot(Unit_2)
        v23 = (if not (0.0001 < v24.Magnitude) then
            Vector3.new(0, 0, 0)
        else
            v24.Unit * (v20 * 9.81))
            + (v56:Lerp(_ff, v7)):Cross(v1)
        v24 = a1:_k("AIM_LOCK_SLIP_K") * v7
        v62 = a1:_k("AIM_SLIP_BANK_K")

        if v62 > 0 and not a1._pointMode then
            v27 = math.rad((a1:_k("AIM_FINE_IN")))
            v28 = math.rad((a1:_k("AIM_FINE_OUT")))
            v29 = math.clamp((v53 - v27) / (v28 - v27), 0, 1)
            v24 = math.max(v24, v62 * (1 - v29 * v29 * (3 - v29 * 2)))
        end

        v62 = a1:_k("AIM_POINT_SLIP_BANK_K")

        if v62 > 0 and a1._pointMode then
            v30 = math.clamp((v53 - 0.008726646259971648) / 0.0174532925199433, 0, 1)
            v24 = math.max(v24, v62 * (1 - v30 * v30 * (3 - v30 * 2)))
        end

        if v24 > 0 then
            v62 = CFrame_2.RightVector - Unit_2 * CFrame_2.RightVector:Dot(Unit_2)

            if 0.001 < v62.Magnitude then
                v23 = v23 - v62.Unit * (v24 * v51 * v2)
            end
        end

        a1._cfNow = CFrame_2
        v23 = a1:_rollOutCap(v23, v19, Unit_2, v2, a6, v50, LookVector_2.Y)
        v62 = v23 + Vector3.new(0, 9.8100004196167, 0)
        v62 = v62 - Unit_2 * v62:Dot(Unit_2)
        v25 = a1:_k("AIM_LIFT_REACH")

        if v25 > 0 and 0.001 < v23.Magnitude then
            v25 = (math.max(math.abs(v52), 0.3))
                / math.max(math.abs(v4 + 0.026179938779914945), 0.03490658503988659)
            a1._perAvail = (a1._perAvail or v25)
                + (v25 - (a1._perAvail or v25)) * (1 - math.exp(-a5 / 0.3))
            v25 = math.min(v5, a1._perAvail * (v13 + 0.026179938779914945)) * 9.81

            if v25 < v62.Magnitude then
                v26 = Vector3.new(0, 9.8100004196167, 0)
                v26 = v26 - Unit_2 * v26:Dot(Unit_2)
                v27 = v23 - Unit_2 * v23:Dot(Unit_2)

                if 0.001 < v27.Magnitude then
                    local Unit_9 = v27.Unit
                    v28 = v26:Dot(Unit_9)
                    v29 = v28 * v28 - v26:Dot(v26) + v25 * v25

                    if v29 >= 0 then
                        v30 = -v28 + math.sqrt(v29)

                        if v30 > 0 then
                            v62 = v26 + Unit_9 * v30
                        end
                    end
                end
            end
        end

        v25 = v62.Magnitude / 9.81
        local _dbg_2 = a1._dbg
        _dbg_2.aimElev = math.asin((math.clamp(LookVector_2.Y, -1, 1)))
        v27 = os.clock()

        if a1.grounded then
            v28 = a1.stallSpeedMS or 60
            v29 = 0

            if v28 * 0.85 < v2 then
                v30 = math.asin((math.clamp(LookVector.Y, -1, 1)))
                v31 = math.asin((math.clamp(LookVector_2.Y, -1, 1)))
                v29 = math.clamp(((if not (v28 * 0.9 < v2) or not a1._fromCat then v31 else math.max(v31, (math.rad((a1:_k("AIM_ROTATE_DEG")))))) - v30) / a1:_k("AIM_POINT_TAU") * a1:_k("AIM_GROUND_PITCH") - X_4 * 0.8, -0.4, 1)
            end

            v30 = CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0)))
            v30 = math.clamp(math.atan2(-v30.X, v30.Y) * 1.5 - Z_3 * 0.4, -0.5, 0.5)

            a1.indiPitch:SetActuator(v29)
            a1.indiRoll:SetActuator(v30)
            a1.indiYaw:SetActuator(0)

            a1.indiDrovePitch = false
            a1.indiDroveRoll = false
            a1._upWant = nil
            _dbg_2.grounded = true

            debug.profileend()

            if v29 == v29 and v30 == v30 then
                return v29, v30, 0
            end

            return 0, 0, 0
        end

        _dbg_2.grounded = false
        v28 = UpVector - Unit_2 * UpVector:Dot(Unit_2)

        if not (v62.Magnitude < 0.3) then
            v30 = v62.Unit
            v31 = -v30
            v34 = CFrame_2:VectorToObjectSpace(v30)
            v32 = math.atan2(-v34.X, v34.Y)
            v34 = CFrame_2:VectorToObjectSpace(v31)
            v33 = math.atan2(-v34.X, v34.Y)
            v34 = if not a1._pushing then 0 else 5
            v35 = CFrame_2:VectorToObjectSpace(LookVector_2)
            v36 = math.deg((math.atan2(math.abs(v35.X), -v35.Y)))
            v37 = math.cos((math.rad((a1:_k("AIM_PUSH_BANK")) + (if not a1._pushing then 0 else 10))))
            v38 = false

            if (v62:Dot(v28)) < 0 then
                v38 = false

                if v35.Y < 0 then
                    v38 = false

                    if v37 < UpVector.Y then
                        v38 = false

                        if v36 < a1:_k("AIM_PUSH_SIDE") + v34 then
                            v38 = false

                            if (math.deg(v53)) < a1:_k("AIM_PUSH_MOST") + v34 then
                                v38 = (math.abs(v33)) < math.abs(v32)
                            end
                        end
                    end
                end
            end

            a1._pushing = v38
            v29 = if not v38 then v30 else v31
            v37 = (a1:_k("AIM_LIFT_HOLD_SHARE")) * (1 - v7)
            v36 = a1:_k("AIM_ROLLOUT_LEAD")
            v35 = -(a1._offRate or 0)

            if v36 > 0 and v35 > 0.03490658503988659 then
                v34 = v53 / v35
                v32 = CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0)))
                v33 = (math.abs((math.atan2(-v32.X, v32.Y))))
                    / math.rad((a1:_k("AIM_LEVEL_RATE")))
                    * v36
                v40 = 0.5 * v33
                v31 = math.clamp((v34 - v40) / (v33 - v40), 0, 1)
                v37 = v37 * (v31 * v31 * (3 - v31 * 2))
            end

            v30 = v62.Magnitude
                + math.max(math.max(v52, 0) * 9.81 - v62.Magnitude - a1:_k("AIM_LIFT_HOLD_MARGIN") * 9.81, 0)
                    * v37
            v39 = 0

            if not v38 and v37 > 0 and v62.Magnitude + 0.05 < v30 then
                v40 = Vector3.new(0, 1, 0) - Unit_2 * Unit_2.Y

                if 0.2 < v40.Magnitude then
                    v40 = v40.Unit
                    v41 = v62:Dot(v40)
                    v42 = v62 - v40 * v41
                    v43 = a1:_k("AIM_LIFT_HOLD_KEEP")
                    v44 = 0

                    if v43 > 0 then
                        v47 = a1._holdKeep or 0
                        local v63 = a5 / math.max(a1:_k("AIM_LIFT_HOLD_KEEP_S"), 0.1)
                        v46 = v47 - v63 * (if not ((a1._holdAsk or 0) < 0.5) then 0 else 1)
                        v63 = math.clamp(((v30 - v62.Magnitude) / 9.81 - 0.1) / (v43 - 0.1), 0, 1)
                        v44 = math.max(math.min(v46, v63 * v63 * (3 - v63 * 2)), 0)
                    end

                    v43 = if not (0.5 < v42.Magnitude) then nil else v42.Unit

                    if v44 > 0 and v42.Magnitude < 1.9620000000000002 then
                        v45 = v28 - v40 * v28:Dot(v40)

                        if 0.05 < v45.Magnitude then
                            v43 = v45.Unit
                        end
                    end

                    if v43 then
                        v45 = math.sqrt((math.max(v30 * v30 - v41 * v41, 0)))
                        v46 = (v40 * v41 + v43 * v45).Unit
                        v45 = a1:_k("AIM_LIFT_BANK_SIDE_FULL")

                        if not (v45 > 0) then
                            v47 = 1
                        else
                            local v64 = a1:_k("AIM_LIFT_BANK_SIDE_IN")
                            local v65 = math.clamp((v42.Magnitude / math.max(math.abs(v41), 9.81) - v64) / (v45 - v64), 0, 1)
                            v47 = v65 * v65 * (3 - v65 * 2)
                        end

                        a1._holdAsk = v47
                        v47 = math.max(v47, v44)
                        v39 = v47
                        v29 = v29:Lerp(v46, v47).Unit
                    end
                end
            end

            a1._holdKeep = v39
            a1._dbg.hold = v39
        else
            v29 = if not (0.001 < v28.Magnitude) then UpVector else v28.Unit
        end

        if a1.aimCarried then
            v28 = (v56:Cross(v1)) + Vector3.new(0, 9.8100004196167, 0)
            v28 = v28 - Unit_2 * v28:Dot(Unit_2)

            if 0.3 < v28.Magnitude then
                v29 = v28.Unit
            end
        end

        if not a1._pushing then
            v29 = a1:_capBank(v29, Unit_2)
        end

        v1 = 1
            - math.clamp(math.max(math.deg(v6) - 1, 0) / 4 + v56.Magnitude / 0.06981317007977318, 0, 1)
        v31 = math.rad((a1:_k("AIM_ROLLOUT_IN")))
        v32 = math.rad((a1:_k("AIM_ROLLOUT_FULL")))
        v36 = CFrame_2:VectorToObjectSpace(v29)
        v34 = math.clamp((math.abs((math.atan2(-v36.X, v36.Y))) - v31) / (v32 - v31), 0, 1)
        v30 = v34 * v34 * (3 - v34 * 2)
        v1 = v1 * (1 - v30)
        a1._bigRoll = v30
        v30 = 1
            - math.exp(-a5 / (math.max((a1:_k("AIM_BANK_SMOOTH")) + a1:_k("AIM_BANK_CALM") * v1, 0.001)))
        a1._upWant = if not a1._upWant then v29 else a1._upWant:Lerp(v29, v30)

        if a1._upWant.Magnitude < 0.001 then
            a1._upWant = v29
        end

        v1 = CFrame_2:VectorToObjectSpace(a1._upWant.Unit)
        v30 = math.atan2(-v1.X, v1.Y)

        if 2.6179938779914944 < (math.abs(v30))
            and a1._rollSign ~= 0
            and (math.sign(v30)) ~= a1._rollSign then
            v30 = v30 + a1._rollSign * 2 * 3.141592653589793
        end

        a1._rollSign = if not (0.3490658503988659 < (math.abs(v30))) then 0 else math.sign(v30)
        v31 = math.clamp(math.max(math.deg(v6) - 2, 0) / 6 + v56.Magnitude / 0.15, 0, 1)
        v6 = a1:_k("AIM_ROLL_EXCESS_G")

        if v6 > 0 then
            v31 = math.max(v31, (math.clamp((v52 - v25) / v6, 0, 1)))
        end

        v32 = math.max(v31, (a1._bigRoll or 0) * (a1:_k("AIM_ROLLOUT_GAIN")))
        v33 = false

        if a1._afterKey then
            if (math.abs(v30)) < 0.03490658503988659 then
                a1._afterKey = nil
            elseif not a1._keyRoll or not (0.02 < (math.abs(a1._keyRoll))) then
                v32 = 1
                v33 = true
            else
                a1._afterKey = nil
            end
        end

        v34 = (a1:_k("AIM_LEVEL_K")) + ((a1:_k("AIM_ROLL_K")) - a1:_k("AIM_LEVEL_K")) * v32
        v32 = a1:_k("AIM_LEVEL_RATE")
        v35 = math.rad((a1:_k("AIM_LEVEL_ALPHA")))

        if v35 > 0 then
            v32 = v32
                * math.max(v35 / (v35 + math.max(v4 - v25 / v16, 0)), (a1:_k("AIM_LEVEL_LEAST")))
            v32 = v32 + (a1:_k("AIM_LEVEL_RATE") - v32) * v7 * a1:_k("AIM_LOCK_LEVEL_FAST")
        end

        v35 = math.rad(v32 + (a1:_k("AIM_ROLL_RATE") - v32) * (if not v33 then v31 else 1))

        if config.ROLL_PB2V and config.WING_SPAN_M and a6 then
            v35 = math.min(v35, (a1:_k("AIM_ROLL_AVAIL")) * config.ROLL_PB2V * 2 * a6 / config.WING_SPAN_M * (v50.rollLimit or 1))
        end

        v35 = v35
            * math.clamp(1 - 0.75 * ((math.abs(v4)) - math.rad((a1:_k("AIM_ROLL_FREE_ALPHA")))) / math.rad((a1:_k("AIM_ROLL_SLOW_ALPHA")) - (a1:_k("AIM_ROLL_FREE_ALPHA"))), 0.25, 1)
        v32 = math.clamp((math.abs(v4)) / math.max(v12, 0.1), 0, 1)
        v31 = math.max((v50.rollPhys or v50.roll or 2) * (v50.rollLimit or 1) * a1:_k("AIM_ROLL_BRAKE") * math.max(1 - v32 * v32, 0.3), 0.3)
        local v66 = v30
            - Z_3 / (math.max(math.cos(v4), 0.3))
                * ((a1:_k("AIM_ROLL_LAG")) + (a1:_k("AIM_ACT_LEAD_R")) * a1:_actLag())

        if (math.sign(v66)) ~= math.sign(v30) then
            v66 = 0
        end

        v32 = math.abs(v66)
        v66 = (math.sign(v30))
            * math.min(v34 * v32, v35, (math.sqrt(v31 * 2 * v32)))
        v34 = a1._keyRoll or 0
        v32 = false

        if 0.02 < (math.abs(v34)) then
            v66 = v34 * math.min(a1:_k("AIM_KEY_ROLL_RATE"), (1 / 0))
            a1._keyHeld = true
            v32 = true
        elseif a1._keyHeld then
            a1._keyHeld = false
            a1._stopUntil = v27 + a1:_k("AIM_ROLL_RELEASE_STOP")
            a1._upWant = nil
            a1._afterKey = true
        end

        if v27 < a1._stopUntil then
            v34 = a1:_k("AIM_ROLL_RELEASE_DONE")

            if not (v34 > 0) or not (math.abs(Z_3) < v34) then
                v66 = 0
                a1._upWant = nil
                v32 = true
            else
                a1._stopUntil = 0
                a1._afterKey = true
            end
        end

        a1._rollReleasedAt = if not (v27 < a1._stopUntil) then nil else a1._stopUntil
        v33 = v66 * math.cos(v4)
        v31 = (math.clamp(Z_3, -4, 4)) * math.tan((math.clamp(v4, -0.5, 0.5)))
        v27 = 0
        v36 = math.rad((a1:_k("AIM_NOSE_ROLL_ALPHA")))

        if v36 > 0 and not a1.aimFrozen then
            v39 = math.rad((a1:_k("AIM_NOSE_ROLL_IN")))
            v40 = math.rad((a1:_k("AIM_NOSE_ROLL_OUT")))
            v41 = math.clamp((v53 - v39) / (v40 - v39), 0, 1)
            v37 = 1 - v41 * v41 * (3 - v41 * 2)
            v40 = v36 * 2
            v42 = math.clamp((math.abs(v4) - v36) / (v40 - v36), 0, 1)
            v27 = v37 * (1 - v42 * v42 * (3 - v42 * 2))
            v31 = v31 * (1 - v27)
        end

        if v7 > 0 then
            v31 = v31 * (1 - v7)
            v27 = math.max(v27, v7)
        end

        if v32 and not a1.aimFrozen then
            v36 = math.clamp(a1:_k("AIM_KEY_ROLL_NOSE"), 0, 1)
            v31 = v31 * (1 - v36)
            v27 = math.max(v27, v36)
            v33 = v33 + (v66 - v33) * v36
        end

        v32 = v62:Dot(UpVector) / 9.81
        v32 = if not a1._pushing then math.max(v32, 0) else math.max(v32, v11)
        v62 = nil
        v36 = a1:_k("AIM_PULL_ON_LINE")

        if v36 > 0 and not a1._pushing then
            v66 = v23 - Unit_2 * v23:Dot(Unit_2)

            if 0.5 < v66.Magnitude then
                v36 = Unit_2:Cross(v66.Unit)
                v37 = UpVector
                v38 = a1:_k("AIM_LINE_LEAD")

                if v38 > 0 then
                    v40 = math.clamp((a3.AssemblyAngularVelocity:Dot(LookVector)) * v38, -math.abs(v30), (math.abs(v30)))

                    if 0.0001 < (math.abs(v40)) then
                        v37 = (CFrame.fromAxisAngle(LookVector, v40)):VectorToWorldSpace(UpVector)
                    end
                end

                v39 = v37:Dot(v36)

                if 0.05 < (math.abs(v39)) then
                    v37 = v36.Y / v39
                    v32 = math.min(v32, (math.max(v37, (math.min(v32, (math.max(Y_3, 0)))))))

                    if v38 > 0 then
                        v62 = v37
                    end
                end
            end
        end

        v37 = math.rad((a1:_k("AIM_ROLL_FIRST_IN")))
        v38 = math.rad((a1:_k("AIM_ROLL_FIRST_FULL")))
        v40 = math.clamp((math.abs(v30) - v37) / (v38 - v37), 0, 1)
        v23 = v40 * v40 * (3 - v40 * 2) * a1:_k("AIM_ROLL_FIRST_SHARE")
        v36 = a1:_k("AIM_ROLL_OVER_TIME")

        if v36 > 0 then
            v37 = (math.abs(v30)) / (math.max(a1._pRoll or v35, 0.08726646259971647))
            v40 = 2 * v36
            v41 = math.clamp((v37 - v36) / (v40 - v36), 0, 1)
            v23 = v23 * (1 - v41 * v41 * (3 - v41 * 2))
        end

        if not a1._pushing then
            v35 = math.min(v32, (math.max(Y_3, 0)))

            if v62 then
                v35 = math.max(v35, (math.min(v32, v62)))
            end

            v32 = v32 + (v35 - v32) * v23
        end

        v59 = math.min(v59, v58 + v15 * (v13 * (1 - 0.5 * v23) - v4))

        if v59 < v60 then
            v60 = v59
        end

        v62 = (v32 * 9.81 - 9.81 * Y_3) / v2
        v36 = math.rad((a1:_k("AIM_LIFT_IN")))
        v37 = math.rad((a1:_k("AIM_LIFT_FULL")))
        v23 = math.clamp((v53 - v36) / (v37 - v36), 0, 1)
        v32 = v23 * v23 * (3 - v23 * 2)
        v15 = v10.X + (v62 - v10.X) * v32
        v13 = v15
        v37 = math.rad((a1:_k("AIM_G_IN")))
        v38 = math.rad((a1:_k("AIM_G_FULL")))
        v39 = math.clamp((v53 - v37) / (v38 - v37), 0, 1)
        v36 = v39 * v39 * (3 - v39 * 2)

        if v36 > 0 then
            v37 = math.clamp(v15 * v2 / 9.81 + Y_3, v11, v5)
            v38 = (math.max(math.abs(v52), 0.3))
                / math.max(math.abs(v4 + 0.026179938779914945), 0.03490658503988659)
            a1._perA = (a1._perA or v38)
                + (v38 - (a1._perA or v38)) * (1 - math.exp(-a5 / 0.3))
            v13 = v15
                + (v58 + (a1:_k("AIM_G_ONSET")) * (v37 - v52) / math.max(a1._perA, 5)
                    - v15)
                    * v36
        end

        v13 = math.clamp(v13, v60, v59)
        v11 = a1:_k("AIM_ARRIVE_UNLOAD")

        if v11 > 0 and not a1._pushing and v58 > 0 then
            v5 = v4 - v25 / v16 - math.rad((a1:_k("AIM_ARRIVE_SLACK")))

            if v5 > 0 then
                v36 = v58 / (1 + v11 * v5 / math.max(v53, 0.0008726646259971648))

                if v36 < v13 then
                    v13 = math.max(v36, v60)
                end
            end
        end

        if a1:_k("AIM_NO_LOFT") ~= 0 and not a1._pushing then
            v16 = LookVector_2 - LookVector * LookVector_2:Dot(LookVector)

            if 0.0001 < v16.Magnitude then
                v16 = v16.Unit
                v38 = math.clamp((v53 - 0.06981317007977318) / 0.10471975511965977, 0, 1)
                v36 = 1 - v38 * v38 * (3 - v38 * 2)
                v40 = math.clamp((v16.Y - 0.3) / 0.3, 0, 1)
                v58 = v36 * (1 - v40 * v40 * (3 - v40 * 2))
                v36 = Unit_2:Cross(v16)
                v37 = UpVector:Dot(v36)

                if v58 > 0 then
                    v38 = math.abs(v37)

                    if v38 > 0.1 then
                        v38 = math.max(v36.Y / v37, (math.max(Y_3, 0)))

                        if v38 < v52 then
                            v39 = math.max(a1._perA or (math.max(math.abs(v52), 0.3)) / math.max(math.abs(v4 + 0.026179938779914945), 0.03490658503988659), 5)
                            v40 = (v38 * 9.81 - 9.81 * Y_3) / v2
                                + (a1:_k("AIM_G_ONSET")) * (v38 - v52) / v39

                            if v40 < v13 then
                                v13 = v13 + (math.max(v40, v60) - v13) * v58 * (1 - v7)
                            end
                        end
                    end
                end

                _dbg_2.loftW = v58
            end
        end

        if not a1._pushing then
            v13 = math.max(v13, (math.min((a1:_k("AIM_UNLOAD_G") * 9.81 - 9.81 * Y_3) / v2, v59)))
        end

        v57 = a1._qCmdF or v13
        v57 = v57 + (v13 - v57) * (1 - math.exp(-a5 / 0.35))
        a1._qCmdF = v57
        local v67 = a1._qAchF or X_4
        v67 = v67 + (X_4 - v67) * (1 - math.exp(-a5 / 0.15))
        a1._qAchF = v67
        v36 = a1._pitchEff or 1
        v37 = math.abs(v57)

        if not (v37 > 0.05235987755982989) then
            v36 = v36 + (1 - v36) * (1 - math.exp(-a5 / 3))
        else
            v37 = math.clamp(v67 / v57, 0, 1.2)
            v38 = if not (v37 < v36) then 1.5 else 0.3
            v36 = v36 + (v37 - v36) * (1 - math.exp(-a5 / v38))
        end

        a1._pitchEff = v36
        _dbg_2.pitchEff = v36

        if a1:_k("AIM_MEASURED_EFF") ~= 0 then
            v13 = X_4 + (v13 - X_4) * math.clamp(v36, 0.3, 1)
        end

        v38 = math.rad((a1:_k("AIM_FINE_IN")))
        v39 = math.rad((a1:_k("AIM_FINE_OUT")))
        v40 = math.clamp((v53 - v38) / (v39 - v38), 0, 1)
        v36 = 1 - v40 * v40 * (3 - v40 * 2)
        v37 = v10.Y
        v38 = a1:_k("AIM_POINT_TAU_YAW")

        if v38 > 0 then
            v37 = v10.Y
                - CFrame_2:VectorToObjectSpace(v48).Y * (1 - a1:_k("AIM_POINT_TAU") / v38)
        end

        if a1._pointMode == true then
            u6796 = not a1.aimFrozen
        else
            u6796 = false

            if v7 > 0.5 then
                u6796 = not a1.aimFrozen
            end
        end

        function v38(a1_2, a2) -- Line: 1653; upvalues: u6796 (val), a1 (val); types: a1_2: string, a2: string
            if u6796 then
                return (a1:_k(a1_2))
            end

            return (a1:_k(a2))
        end

        if u6796 then
            v39 = math.rad((a1:_k("AIM_BANK_DEAD_DEG")))
            v44 = v39 * 2
            v45 = math.clamp((v53 - v39) / (v44 - v39), 0, 1)
            v36 = math.max(v36, 1 - v45 * v45 * (3 - v45 * 2))
        end

        v41 = a1:_k("AIM_FINE_G_FULL")
        v42 = a1:_k("AIM_FINE_G_NONE")
        v44 = math.clamp((math.abs(v52) - v41) / (v42 - v41), 0, 1)
        v36 = v36 * (1 - v44 * v44 * (3 - v44 * 2))
        v36 = math.max(v36, v27, v7)

        if a1.aimFrozen then
            v36 = 0
        end

        v27 = v52 * 9.81 * UpVector - Vector3.new(0, 9.8100004196167, 0)
        v27 = v27 - Unit_2 * (v27:Dot(Unit_2))
        v27 = CFrame_2:VectorToObjectSpace((Unit_2:Cross(v27)) / v2).Y
        v40 = if not u6796 then a1:_k("AIM_FINE_BETA_FREE") else a1:_k("AIM_POINT_BETA_FREE")
        v7 = 1 - v40 * v36
        local v68 = 1
        v2 = math.rad(if not u6796 then a1:_k("AIM_FINE_SLIP_MAX") else a1:_k("AIM_POINT_SLIP_MAX"))

        if v2 > 0 and 0 < v37 * v51 then
            v40 = v2 * 0.6
            local v69 = math.clamp((math.abs(v51) - v40) / (v2 - v40), 0, 1)
            v68 = 1 - v69 * v69 * (3 - v69 * 2)
        end

        a1._slipCut = v68
        v39 = v36 * v37 * v68
        v37 = v27 + v31 + v39 - a1:_k("AIM_BETA_K") * v7 * v51
        v40 = -(a1:_k("AIM_BETA_K")) * v7 * v51
        _dbg_2.rPath = v27
        _dbg_2.rRoll = v31
        _dbg_2.rFine = v39
        _dbg_2.rBeta = v40
        v39 = v50.pitchLimit or 1
        v31 = v50.rollLimit or 1

        if a1:_k("AIM_INNER_PID") == 0 then
            v40 = a1.indiPitch:Step(v13, X_4, v50.pitch or 1, a5, v39, a1._assistPrev and not (a1:_k("AIM_ASSIST_INDI") == 0) and a1._assistPrev.X or nil)
            v41 = a1.indiRoll:Step(v33, Z_3, v50.roll or 1, a5, v31)
            v42 = a1.pidPitch
            v43 = a1.pidRoll
            v42._stepped = false
            v43._stepped = false
        else
            v42 = a1:_k("AIM_PID_KP")
            v43 = a1:_k("AIM_PID_KI")
            v44 = a1:_k("AIM_PID_KD")
            v40 = a1.pidPitch:Step(v13, X_4, v50.pitch or 1, a5, v39, v42, v43, v44)
            v41 = a1.pidRoll:Step(v33, Z_3, v50.roll or 1, a5, v31, v42, v43, v44)

            a1.indiPitch:SetActuator(v40)
            a1.indiRoll:SetActuator(v41)

            v45 = a1.indiPitch
            v46 = a1.indiRoll
            v45._ratePrev = X_4
            v46._ratePrev = Z_3
        end

        v39 = math.max(v50.yawPhys or v50.yaw or 1, 0.05)
        v31 = CFrame_2:VectorToObjectSpace(LookVector_2)
        v27 = math.atan2(-v31.X, -v31.Z)

        if not (v36 > 0.3) then
            a1._yawI = (a1._yawI or 0) * math.exp(-a5 / 0.4)
        else
            v43 = a1._yawI or 0
            v46 = -a5
            v47 = if not u6796 then a1:_k("AIM_FINE_I_LEAK") else a1:_k("AIM_POINT_I_LEAK")
            a1._yawI = v43 * math.exp(v46 / v47)
            v44 = if not u6796 then a1:_k("AIM_FINE_I") else a1:_k("AIM_POINT_I")
            v31 = v44 * v27 * v36 * a5

            if 0 < v31 * a1._yawI or v31 * (a1._yawI or 0) == 0 then
                v31 = v31 * (a1._slipCut or 1)
            end

            v7 = if not u6796 then a1:_k("AIM_FINE_I_NEAR") else a1:_k("AIM_POINT_I_NEAR")

            if v7 > 0 then
                v44 = math.rad(v7)
                v45 = math.rad(v7 * 2)
                v68 = math.clamp((math.abs(v27) - v44) / (v45 - v44), 0, 1)
                v31 = v31 * (1 - v68 * v68 * (3 - v68 * 2))

                if v27 * a1._yawI < 0 then
                    a1._yawI = a1._yawI
                        * math.exp(-a5 / (math.max(a1:_k("AIM_FINE_I_PAST"), 0.05)))
                end
            end

            a1._yawI = math.clamp(a1._yawI + v31, -(if not u6796 then a1:_k("AIM_FINE_I_MOST") else a1:_k("AIM_POINT_I_MOST")), if not u6796 then a1:_k("AIM_FINE_I_MOST") else a1:_k("AIM_POINT_I_MOST"))
        end

        v38 = math.clamp((a1:_k("AIM_YAW_K")) * (v37 - Y_2) / v39 + a1._yawI, -1, 1)
        v39 = a1:_k("AIM_YAW_FF")

        if v39 ~= 0 and v50.rudPerRate then
            v38 = math.clamp(v38 + v39 * v50.rudPerRate * v37, -1, 1)
        end

        _dbg_2.yawFF = if not v50.rudPerRate then 0 else v50.rudPerRate * v37

        if v50.yawLimit then
            v38 = math.clamp(v38, -v50.yawLimit, v50.yawLimit)
            a1._yawI = math.clamp(a1._yawI or 0, -v50.yawLimit, v50.yawLimit)
        end

        if 0.05 < (math.abs(a1.pilotYaw or 0)) then
            a1.indiYaw:SetActuator(0)

            v38 = 0
        end

        a1.indiDrovePitch = true
        a1.indiDroveRoll = true

        if u185 then
            v42 = workspace:GetAttribute("TestRawRoll")
            v43 = workspace:GetAttribute("TestRawYaw")

            if type(v42) == "number" then
                v41 = v42
                a1.indiRoll:SetActuator(v42)

                a1.indiDroveRoll = false
            end

            if type(v43) == "number" then
                v38 = v43
            end
        end

        _dbg_2.off = math.deg(v53)
        _dbg_2.bankErr = v30
        v39 = CFrame_2:VectorToObjectSpace(v29)
        _dbg_2.bankWant = math.atan2(-v39.X, v39.Y)
        _dbg_2.nAsk = v20
        _dbg_2.bankNow = math.atan2(-CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0))).X, (CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0)))).Y)
        _dbg_2.pushing = if not a1._pushing then 0 else 1
        _dbg_2.nNeed = v25
        _dbg_2.nNow = v52
        _dbg_2.alpha = math.deg(v4)
        _dbg_2.beta = math.deg(v51)
        _dbg_2.qCmd = v13
        _dbg_2.q = X_4
        _dbg_2.qPoint = v10.X
        _dbg_2.qLift = v62
        _dbg_2.wLift = v32
        _dbg_2.qRate = v15
        _dbg_2.qHi = v59
        _dbg_2.qLo = v60
        _dbg_2.pCmd = v33
        _dbg_2.p = Z_3
        _dbg_2.rCmd = v37
        _dbg_2.r = Y_2
        _dbg_2.yawI = a1._yawI or 0
        _dbg_2.fine = v36
        _dbg_2.ff = _ff.Magnitude
        _dbg_2.ffBank = v56.Magnitude
        _dbg_2.dPitch = v40
        _dbg_2.dRoll = v41
        _dbg_2.dYaw = v38
        v42 = v50.pitch or 0
        v43 = v50.roll or 0
        v45 = v50.yaw
        _dbg_2.effP = v42
        _dbg_2.effR = v43
        _dbg_2.effY = v45 or 0
        a1.assistAcc = a1:_assist(CFrame_2, LookVector_2, _ff, a4, v52, v4, v12, v50)
        _dbg_2.assistP = if not a1.assistAcc then 0 else a1.assistAcc.X
        _dbg_2.assistY = if not a1.assistAcc then 0 else a1.assistAcc.Y

        if u185 and workspace:GetAttribute("TestAimDbg") == true then
            a3:SetAttribute("AimDbg", (string.format("off %.2f ask %.2f phiCap %s ffB %.1f bankErr %.1f want %.1f nAsk %.2f nNow %.2f nNeed %.2f hold %.2f cap %s pCmd %.1f qCmd %.1f rCmd %.1f pm %s big %s push %d", math.deg(v53), math.deg(v19), a1._phiCap and ("%.0f"):format((math.deg(a1._phiCap))) or "-", math.deg(v56.Magnitude), math.deg(v30), math.deg(_dbg_2.bankWant or 0), v20, v52, v25, _dbg_2.hold or 0, _dbg_2.rollOutCap and ("%.0f"):format(_dbg_2.rollOutCap) or "-", math.deg(v33 or 0), math.deg(v13 or 0), math.deg(v37 or 0), tostring(a1._pointMode), tostring(a1._bigMove), if not a1._pushing then 0 else 1)))
        end

        debug.profileend()

        if v40 == v40 and v41 == v41 and v38 == v38 then
            return v40, v41, (math.clamp(v38, -1, 1))
        end

        a1:Reset()

        return 0, 0, 0
    end

    debug.profileend()

    return 0, 0, 0
end

return u20