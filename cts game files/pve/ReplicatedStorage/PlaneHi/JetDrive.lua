-- Script path: game:GetService("ReplicatedStorage").PlaneHi.JetDrive
-- Decompile time: 30.16 ms

local u0 = {}
u0.__index = u0

local function cfg(a1, a2, a3) -- Line: 88
    local v1 = a1 and a1[a2]

    if v1 == nil then
        return a3
    end

    return v1
end

function u0.thrustLapse(a1, a2, a3, a4, a5)
    -- Line: 128
    -- types: a1: string?, a2: number?, a3: number?, a4: number?, a5: number?
    local v1, v2
    local v3 = math.max(a2 or 0, 0)
    local v4 = v3 * 0.2 * v3 + 1
    local v5 = (a3 or 1) * v4
    local v6 = (a4 or 1) * v4 ^ 3.5
    v4 = math.max(v5 - (a5 or 1.07), 0)

    if a1 ~= "high_bypass" then
        v2 = v6 * (1 - v4 * 3.8 / v5)
        v1 = v6 * (1 - v4 * 3.5 / v5)
    else
        v1 = v6 * (1 - math.sqrt(v3) * 0.49 - v4 * 3 / (v3 + 1.5))
    end

    return (math.max(v2, 0)), (math.max(v1, 0)), v6 / math.sqrt(v5)
end

function u0.defaultThrottleRatio(a1) -- Line: 147
    if a1 == "high_bypass" then
        return 1
    end

    return 1.07
end

function u0.new(a1) -- Line: 154; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    local JET_N2_IDLE = a1 and a1.JET_N2_IDLE
    v1.idleN2 = if JET_N2_IDLE ~= nil then JET_N2_IDLE else 0.6
    local JET_N1_FLOOR_N2 = a1 and a1.JET_N1_FLOOR_N2
    v1.floorN2 = if JET_N1_FLOOR_N2 ~= nil then JET_N1_FLOOR_N2 else 0.3
    local JET_N1_MAP_EXP = a1 and a1.JET_N1_MAP_EXP
    v1.mapExp = if JET_N1_MAP_EXP ~= nil then JET_N1_MAP_EXP else 1.6
    local JET_LEVER_EXP = a1 and a1.JET_LEVER_EXP
    v1.leverExp = if JET_LEVER_EXP ~= nil then JET_LEVER_EXP else 0.85
    local JET_SPOOL_GAIN = a1 and a1.JET_SPOOL_GAIN
    v1.spoolGain = if JET_SPOOL_GAIN ~= nil then JET_SPOOL_GAIN else 2.2
    local JET_ACCEL_MIN = a1 and a1.JET_ACCEL_MIN
    v1.accelMin = if JET_ACCEL_MIN ~= nil then JET_ACCEL_MIN else 0.05
    local JET_ACCEL_MAX = a1 and a1.JET_ACCEL_MAX
    v1.accelMax = if JET_ACCEL_MAX ~= nil then JET_ACCEL_MAX else 0.3
    local JET_DECEL_RATE = a1 and a1.JET_DECEL_RATE
    v1.decelRate = if JET_DECEL_RATE ~= nil then JET_DECEL_RATE else 0.35
    local JET_LP_TAU = a1 and a1.JET_LP_TAU
    v1.lpTau = if JET_LP_TAU ~= nil then JET_LP_TAU else 1.1
    local JET_LP_TAU_WM = a1 and a1.JET_LP_TAU_WM
    v1.lpTauWm = if JET_LP_TAU_WM ~= nil then JET_LP_TAU_WM else 3
    local JET_SPOOLDOWN_TAU = a1 and a1.JET_SPOOLDOWN_TAU
    v1.spooldownTau = if JET_SPOOLDOWN_TAU ~= nil then JET_SPOOLDOWN_TAU else 9
    local JET_THRUST_EXP = a1 and a1.JET_THRUST_EXP
    v1.thrustExp = if JET_THRUST_EXP ~= nil then JET_THRUST_EXP else 2.6
    local JET_IDLE_RESIDUAL = a1 and a1.JET_IDLE_RESIDUAL
    v1.idleResidual = if JET_IDLE_RESIDUAL ~= nil then JET_IDLE_RESIDUAL else 0
    local JET_SIGMA_EXP = a1 and a1.JET_SIGMA_EXP
    v1.sigmaExp = if JET_SIGMA_EXP ~= nil then JET_SIGMA_EXP else 0.85
    local JET_RAM_FRAC = a1 and a1.JET_RAM_FRAC
    v1.ramFrac = if JET_RAM_FRAC ~= nil then JET_RAM_FRAC else 0.3
    local JET_RAM_REF_SPEED = a1 and a1.JET_RAM_REF_SPEED
    v1.ramRef = if JET_RAM_REF_SPEED ~= nil then JET_RAM_REF_SPEED else 300
    local JET_KIND = a1 and a1.JET_KIND
    v1.kind = if JET_KIND ~= nil then JET_KIND else "low_bypass"
    local v2 = u0.defaultThrottleRatio(v1.kind)
    local JET_THROTTLE_RATIO = a1 and a1.JET_THROTTLE_RATIO
    v1.tr = if JET_THROTTLE_RATIO ~= nil then JET_THROTTLE_RATIO else v2
    local JET_WM_N1_MAX = a1 and a1.JET_WM_N1_MAX
    v1.wmN1Max = if JET_WM_N1_MAX ~= nil then JET_WM_N1_MAX else 0.5
    local JET_WM_N2_MAX = a1 and a1.JET_WM_N2_MAX
    v1.wmN2Max = if JET_WM_N2_MAX ~= nil then JET_WM_N2_MAX else 0.3
    local JET_WM_REF_SPEED = a1 and a1.JET_WM_REF_SPEED
    v1.wmRef = if JET_WM_REF_SPEED ~= nil then JET_WM_REF_SPEED else 250
    local JET_STARTER_ACCEL = a1 and a1.JET_STARTER_ACCEL
    v1.starterAccel = if JET_STARTER_ACCEL ~= nil then JET_STARTER_ACCEL else 0.05
    local JET_STARTER_CUT_N2 = a1 and a1.JET_STARTER_CUT_N2
    v1.starterCut = if JET_STARTER_CUT_N2 ~= nil then JET_STARTER_CUT_N2 else 0.45
    local JET_LIGHT_N2 = a1 and a1.JET_LIGHT_N2
    v1.lightN2 = if JET_LIGHT_N2 ~= nil then JET_LIGHT_N2 else 0.16
    local JET_CRANK_MIN_TIME = a1 and a1.JET_CRANK_MIN_TIME
    v1.crankMin = if JET_CRANK_MIN_TIME ~= nil then JET_CRANK_MIN_TIME else 2
    local JET_LIGHT_RAMP = a1 and a1.JET_LIGHT_RAMP
    v1.lightRamp = if JET_LIGHT_RAMP ~= nil then JET_LIGHT_RAMP else 2
    local JET_START_ACCEL = a1 and a1.JET_START_ACCEL
    v1.startAccel = if JET_START_ACCEL ~= nil then JET_START_ACCEL else 0.09
    local JET_RELIGHT_N2 = a1 and a1.JET_RELIGHT_N2
    v1.relightN2 = if JET_RELIGHT_N2 ~= nil then JET_RELIGHT_N2 else 0.1
    local JET_FLAMEOUT_FRAC = a1 and a1.JET_FLAMEOUT_FRAC
    v1.flameoutFrac = if JET_FLAMEOUT_FRAC ~= nil then JET_FLAMEOUT_FRAC else 0.6
    local JET_EGT_IDLE = a1 and a1.JET_EGT_IDLE
    v1.egtIdle = if JET_EGT_IDLE ~= nil then JET_EGT_IDLE else 430
    local JET_EGT_MAX = a1 and a1.JET_EGT_MAX
    v1.egtMax = if JET_EGT_MAX ~= nil then JET_EGT_MAX else 830
    local JET_EGT_LIGHTOFF = a1 and a1.JET_EGT_LIGHTOFF
    v1.egtLightoff = if JET_EGT_LIGHTOFF ~= nil then JET_EGT_LIGHTOFF else 560
    local JET_EGT_ACCEL_ADD = a1 and a1.JET_EGT_ACCEL_ADD
    v1.egtAccelAdd = if JET_EGT_ACCEL_ADD ~= nil then JET_EGT_ACCEL_ADD else 90
    local JET_AB_EGT_ADD = a1 and a1.JET_AB_EGT_ADD
    v1.egtAbAdd = if JET_AB_EGT_ADD ~= nil then JET_AB_EGT_ADD else 90
    local JET_EGT_TAU_UP = a1 and a1.JET_EGT_TAU_UP
    v1.egtTauUp = if JET_EGT_TAU_UP ~= nil then JET_EGT_TAU_UP else 1.6
    local JET_EGT_TAU_DOWN = a1 and a1.JET_EGT_TAU_DOWN
    v1.egtTauDown = if JET_EGT_TAU_DOWN ~= nil then JET_EGT_TAU_DOWN else 6
    v1.ambient = 15
    local JET_IDLE_BURN = a1 and a1.JET_IDLE_BURN
    v1.idleBurn = if JET_IDLE_BURN ~= nil then JET_IDLE_BURN else 0.1
    local JET_START_BURN = a1 and a1.JET_START_BURN
    v1.startBurn = if JET_START_BURN ~= nil then JET_START_BURN else 0.15
    local ENGINE_MAX_THRUST = a1 and a1.ENGINE_MAX_THRUST
    v1.maxThrust = if ENGINE_MAX_THRUST ~= nil then ENGINE_MAX_THRUST else 3000
    v1.state = "OFF"
    v1.commanded = false
    v1.seized = false
    v1.n1 = 0
    v1.n2 = 0
    v1.combustion = 0
    v1.egt = v1.ambient
    v1.wf = 0
    v1.thrust = 0
    v1.gross = 0
    v1.ram = 0
    v1._crankT = 0
    v1._lightT = 0
    v1._n2Rate = 0

    return v1
end

function u0:_n1Steady(a2) -- Line: 306
    local v1 = (a2 - self.floorN2) / (1 - self.floorN2)

    if v1 <= 0 then
        return 0
    end

    return (math.min(v1, 1.2)) ^ self.mapExp
end

function u0:_windmillN1(a2) -- Line: 312
    local v1 = self.wmN1Max * math.clamp(a2 / self.wmRef, 0, 1.2)

    if self.seized then
        v1 = v1 * 0.6
    end

    return v1
end

function u0:_windmillN2(a2) -- Line: 321
    if self.seized then
        return 0
    end

    return self.wmN2Max * math.clamp(a2 / self.wmRef, 0, 1.2)
end

function u0:_commandedN2(a2, a3) -- Line: 330
    return (math.min(self.idleN2 + (1 - self.idleN2) * (math.clamp(a2 or 0, 0, 1)) ^ self.leverExp, self.idleN2 + (1 - self.idleN2) * math.clamp(a3 or 1, 0, 1)))
end

function u0:_starterRate() -- Line: 340
    local v1 = true

    if self.state ~= "CRANK" then
        v1 = false

        if self.state == "LIGHT" then
            v1 = self.n2 < self.starterCut
        end
    end

    if v1 and not self.seized then
        return self.starterAccel * math.max(0, 1 - self.n2 / self.starterCut)
    end

    return 0
end

function u0.SetCommanded(a1, a2) -- Line: 352
    local v1 = not not a2

    if v1 == a1.commanded then
        return
    end

    a1.commanded = v1

    if not v1 then
        a1.state = "OFF"
        a1.combustion = 0
        a1._crankT = 0
        a1._lightT = 0

        return
    end

    if a1.seized then
        return
    end

    if a1.relightN2 <= a1.n2 then
        a1.state = "LIGHT"
        a1._lightT = 0

        return
    end

    a1.state = "CRANK"
    a1._crankT = 0
end

function u0.HotStart(a1) -- Line: 377
    if a1.seized then
        return
    end

    a1.commanded = true
    a1.state = "RUN"
    a1.combustion = 1
    a1.n2 = math.max(a1.n2, a1.idleN2)
    a1.n1 = math.max(a1.n1, (a1:_n1Steady(a1.n2)))
    a1.egt = math.max(a1.egt, a1.egtIdle)
end

function u0.SetSeized(a1, a2) -- Line: 387
    a1.seized = not not a2

    if a1.seized then
        a1.state = "OFF"
        a1.combustion = 0
        a1.commanded = false
    end
end

function u0:_advanceState(a2) -- Line: 396
    if self.state == "CRANK" then
        self._crankT = self._crankT + a2
        self.combustion = 0

        if self.crankMin <= self._crankT and self.lightN2 <= self.n2 then
            self.state = "LIGHT"
            self._lightT = 0

            return
        end

        return
    end

    if self.state ~= "LIGHT" then
        if self.state == "RUN" then
            self.combustion = 1

            if not (self.n2 < self.idleN2 * self.flameoutFrac) then
                return
            end

            self.state = "OFF"
            self.combustion = 0

            return
        end

        self.combustion = 0

        return
    end

    self._lightT = self._lightT + a2
    self.combustion = math.clamp(self._lightT / self.lightRamp, 0, 1)

    if 1 <= self.combustion then
        local n2_2 = self.n2

        if self.idleN2 * 0.95 <= n2_2 then
            self.state = "RUN"
        end
    end

    if not (25 < self._lightT) then
        return
    end

    self.state = "OFF"
    self.combustion = 0
end

function u0:_egtTarget(a2, a3) -- Line: 442
    local ambient_2, v1

    if self.state == "LIGHT" then
        ambient_2 = self.ambient + (self.egtLightoff - self.ambient) * self.combustion
    elseif not (0 < self.combustion) then
        ambient_2 = self.ambient
    else
        v1 = math.clamp((self.n2 - self.idleN2) / (1 - self.idleN2), 0, 1)
        local v2 = self.egtIdle + (self.egtMax - self.egtIdle) * v1

        if 0 < self._n2Rate then
            v2 = v2
                + self.egtAccelAdd * math.clamp(self._n2Rate / self.accelMax, 0, 1)
        end

        ambient_2 = v2 + self.egtAbAdd * math.clamp(a2 or 0, 0, 1)
    end

    v1 = (math.clamp(a3 or 1, 0, 1)) * 0.5 + 0.5

    return self.ambient + (ambient_2 - self.ambient) / v1
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 480; upvalues: u0 (val)
    local lpTau, v1, v2, v3
    debug.profilebegin("Plane.JetDrive:Update")

    local v4 = math.clamp(a2 or 0, 0, 0.2)
    local v5 = math.max(a4 or 0, 0)
    local v6 = math.clamp(a5 or 1, 0.05, 1.5)

    a1:_advanceState(v4)

    if a1.state == "RUN" then
        v1 = (a1:_commandedN2(a3, a6)) - a1.n2
        v2 = a1.accelMin
            + (a1.accelMax - a1.accelMin)
                * math.clamp((a1.n2 - a1.idleN2) / (1 - a1.idleN2), 0, 1)
        v3 = math.clamp(v1 * a1.spoolGain, -a1.decelRate, v2)
    else
        v3 = if a1.state == "LIGHT" then
            a1.startAccel * a1.combustion * math.clamp(a6 or 1, 0, 1)
                + a1:_starterRate()
        else
            if a1.state ~= "CRANK" then
                ((a1:_windmillN2(v5)) - a1.n2) / a1.spooldownTau
            else
                (a1:_starterRate()) + ((a1:_windmillN2(v5)) - a1.n2) / a1.spooldownTau
    end

    a1._n2Rate = v3
    a1.n2 = math.clamp(a1.n2 + v3 * v4, 0, 1.05)
    v3 = a1:_windmillN1(v5)

    if not (0 < a1.combustion) then
        v1 = v3
        lpTau = a1.lpTauWm
    else
        v1 = math.max(a1:_n1Steady(a1.n2), v3)
        lpTau = a1.lpTau
    end

    a1.n1 = math.clamp(a1.n1 + (v1 - a1.n1) / lpTau * v4, 0, 1.05)

    if not a1._idleGross then
        a1._idleGross = (a1:_n1Steady(a1.idleN2)) ^ a1.thrustExp * (1 - a1.idleResidual)
    end

    local _idleGross = a1._idleGross
    v1 = math.max(0, (a1.n1 ^ a1.thrustExp - _idleGross) / (math.max(1 - _idleGross, 0.001)))
    local _air = a1._air

    if not _air then
        a1._wetDry = 1
        a1.gross = a1.maxThrust * v1 * v6 ^ a1.sigmaExp * a1.combustion
        a1.ram = a1.maxThrust * a1.ramFrac * (v5 / a1.ramRef) * a1.n1 * v6
    else
        local v7, v8, v9 = u0.thrustLapse(a1.kind, _air.mach, _air.theta, _air.delta, a1.tr)
        a1._wetDry = v7 > 0.0001 and v8 / v7 or 1
        v8 = a1.maxThrust * a1.ramFrac * (v5 / a1.ramRef) * v9
        a1.gross = (a1.maxThrust * v7 + v8) * v1 * a1.combustion
        a1.ram = v8 * a1.n1
    end

    a1.thrust = a1.gross - a1.ram
    v2 = a1:_egtTarget(a7, a8)
    local egtTauUp = a1.egt < v2 and a1.egtTauUp or a1.egtTauDown
    a1.egt = a1.egt + (v2 - a1.egt) / egtTauUp * v4

    if a1.state == "LIGHT" then
        a1.wf = a1.startBurn
    elseif a1.state ~= "RUN" then
        a1.wf = 0
    else
        v2 = math.clamp((a1.n2 - a1.idleN2) / (1 - a1.idleN2), 0, 1)
        a1.wf = a1.idleBurn + (1 - a1.idleBurn) * v2 ^ 1.25

        if 0 < a1._n2Rate then
            a1.wf = math.min(a1.wf + math.clamp(a1._n2Rate / a1.accelMax, 0, 1) * 0.15, 1.1)
        end
    end

    debug.profileend()

    return a1.thrust
end

function u0.SetAir(a1, a2, a3, a4) -- Line: 600
    local _air = a1._air or {}
    _air.mach = a2 or 0
    _air.theta = a3 or 1
    _air.delta = a4 or 1
    a1._air = _air
end

function u0.GetWetDryRatio(a1) -- Line: 609
    return a1._wetDry or 1
end

function u0.GetRPMFraction(a1) -- Line: 611
    return a1.n1
end

function u0.GetN1Fraction(a1) -- Line: 612
    return a1.n1
end

function u0.GetN2Fraction(a1) -- Line: 613
    return a1.n2
end

function u0.GetState(a1) -- Line: 614
    return a1.state
end

function u0.IsCombusting(a1) -- Line: 615
    return 1 <= a1.combustion
end

function u0.IsStarting(a1) -- Line: 616
    local v1 = true

    if a1.state ~= "CRANK" then
        v1 = a1.state == "LIGHT"
    end

    return v1
end

function u0.GetEGT(a1) -- Line: 617
    return a1.egt
end

function u0.GetFuelFlow(a1) -- Line: 618
    return a1.wf
end

function u0.GetDebug(a1) -- Line: 620
    return {
        state = a1.state,
        n1 = a1.n1,
        n2 = a1.n2,
        egt = a1.egt,
        wf = a1.wf,
        gross = a1.gross,
        ram = a1.ram,
        thrust = a1.thrust,
    }
end

function u0.Describe(a1) -- Line: 635
    return ("twin-spool %s TR %.2f  idle N2=%.0f%% N1=%.0f%%  EGT idle/max %d/%d C  ram %.0f%% @ %.0f m/s  static=%.0f"):format(a1.kind, a1.tr, a1.idleN2 * 100, a1:_n1Steady(a1.idleN2) * 100, a1.egtIdle, a1.egtMax, a1.ramFrac * 100, a1.ramRef, a1.maxThrust)
end

return u0