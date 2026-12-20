-- Script path: game:GetService("ReplicatedStorage").PlaneHi.PropDrive
-- Decompile time: 87.59 ms

local u0 = {}
u0.__index = u0

local function cfg(a1, a2, a3) -- Line: 74
    local v1 = a1 and a1[a2]

    if v1 == nil then
        return a3
    end

    return v1
end

function u0.new(a1, a2) -- Line: 87; upvalues: u0 (val)
    local PROP_GOV_MIN_FRAC
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    local PROP_RPM_MAX = a1 and a1.PROP_RPM_MAX
    v1.rpmMax = if PROP_RPM_MAX ~= nil then PROP_RPM_MAX else 2700
    local PROP_RPM_IDLE = a1 and a1.PROP_RPM_IDLE
    v1.rpmIdle = if PROP_RPM_IDLE ~= nil then PROP_RPM_IDLE else 700
    v1.idleN = v1.rpmIdle / v1.rpmMax
    local v2 = a2

    if not v2 then
        local PROP_DIAMETER_M = a1 and a1.PROP_DIAMETER_M
        v2 = if PROP_DIAMETER_M ~= nil then PROP_DIAMETER_M else 1.9
    end

    v1.diameter = math.max(v2, 0.3)
    v1.vRef = v1.rpmMax / 60 * v1.diameter
    local PROP_TORQUE_PEAK_FRAC = a1 and a1.PROP_TORQUE_PEAK_FRAC
    v1.tqPeak = if PROP_TORQUE_PEAK_FRAC ~= nil then PROP_TORQUE_PEAK_FRAC else 0.65
    local PROP_TORQUE_CURVATURE = a1 and a1.PROP_TORQUE_CURVATURE
    v1.tqCurve = if PROP_TORQUE_CURVATURE ~= nil then PROP_TORQUE_CURVATURE else 1.5
    v1.tqScale = 1 + v1.tqCurve * (1 - v1.tqPeak) ^ 2
    local PROP_MOTORING_LINEAR = a1 and a1.PROP_MOTORING_LINEAR
    v1.fricLin = if PROP_MOTORING_LINEAR ~= nil then PROP_MOTORING_LINEAR else 0.04
    local PROP_MOTORING_QUAD = a1 and a1.PROP_MOTORING_QUAD
    v1.fricQuad = if PROP_MOTORING_QUAD ~= nil then PROP_MOTORING_QUAD else 0.26
    local PROP_MOTORING_OVERSPEED = a1 and a1.PROP_MOTORING_OVERSPEED
    v1.fricOver = if PROP_MOTORING_OVERSPEED ~= nil then PROP_MOTORING_OVERSPEED else 3
    local PROP_SEIZE_FRICTION = a1 and a1.PROP_SEIZE_FRICTION
    v1.fricSeize = if PROP_SEIZE_FRICTION ~= nil then PROP_SEIZE_FRICTION else 8
    local PROP_IDLE_MAP = a1 and a1.PROP_IDLE_MAP
    v1.idleMap = if PROP_IDLE_MAP ~= nil then PROP_IDLE_MAP else 0.15
    local PROP_IDLE_GAIN = a1 and a1.PROP_IDLE_GAIN
    v1.idleGain = if PROP_IDLE_GAIN ~= nil then PROP_IDLE_GAIN else 1.5
    local PROP_IDLE_RESIDUAL = a1 and a1.PROP_IDLE_RESIDUAL
    v1.idleResidual = if PROP_IDLE_RESIDUAL ~= nil then PROP_IDLE_RESIDUAL else 0
    local PROP_IDLE_BAND = a1 and a1.PROP_IDLE_BAND
    v1.idleBand = if PROP_IDLE_BAND ~= nil then PROP_IDLE_BAND else 0.1
    local PROP_J_ZERO_FINE = a1 and a1.PROP_J_ZERO_FINE
    v1.jZeroFine = if PROP_J_ZERO_FINE ~= nil then PROP_J_ZERO_FINE else 0.7
    local PROP_J_ZERO_COARSE = a1 and a1.PROP_J_ZERO_COARSE
    v1.jZeroCoarse = if PROP_J_ZERO_COARSE ~= nil then PROP_J_ZERO_COARSE else 2.2
    local PROP_CP_FINE = a1 and a1.PROP_CP_FINE
    v1.cpFine = if PROP_CP_FINE ~= nil then PROP_CP_FINE else 0.75
    local PROP_CP_PITCH_EXP = a1 and a1.PROP_CP_PITCH_EXP
    v1.cpPitchExp = if PROP_CP_PITCH_EXP ~= nil then PROP_CP_PITCH_EXP else 1.5
    local PROP_ETA_MAX = a1 and a1.PROP_ETA_MAX
    v1.etaMax = if PROP_ETA_MAX ~= nil then PROP_ETA_MAX else 0.85
    local PROP_J_ETA_PEAK = a1 and a1.PROP_J_ETA_PEAK
    v1.jEta = if PROP_J_ETA_PEAK ~= nil then PROP_J_ETA_PEAK else 1.25
    local PROP_ETA_FALLOFF = a1 and a1.PROP_ETA_FALLOFF
    v1.etaFalloff = if PROP_ETA_FALLOFF ~= nil then PROP_ETA_FALLOFF else 1.2
    local PROP_GOVERNOR = a1 and a1.PROP_GOVERNOR
    v1.governed = (if PROP_GOVERNOR ~= nil then PROP_GOVERNOR else true) ~= false
    local PROP_GOV_RPM = a1 and a1.PROP_GOV_RPM
    v1.govN = ((if PROP_GOV_RPM ~= nil then PROP_GOV_RPM else nil) or v1.rpmMax) / v1.rpmMax
    local PROP_GOV_RPM_MIN = a1 and a1.PROP_GOV_RPM_MIN
    local v3 = if PROP_GOV_RPM_MIN ~= nil then PROP_GOV_RPM_MIN else nil

    if not v3 then
        PROP_GOV_MIN_FRAC = a1 and a1.PROP_GOV_MIN_FRAC
        v2 = if PROP_GOV_MIN_FRAC ~= nil then PROP_GOV_MIN_FRAC else 0.815
    else
        v2 = v3 / v1.rpmMax

        if not v2 then
            PROP_GOV_MIN_FRAC = a1 and a1.PROP_GOV_MIN_FRAC
            v2 = if PROP_GOV_MIN_FRAC ~= nil then PROP_GOV_MIN_FRAC else 0.815
        end
    end

    v1.govNMin = v2
    local PROP_GOV_SCHED_START = a1 and a1.PROP_GOV_SCHED_START
    v1.govSchedStart = if PROP_GOV_SCHED_START ~= nil then PROP_GOV_SCHED_START else 0.2
    local PROP_GOV_GAIN = a1 and a1.PROP_GOV_GAIN
    v1.govGain = if PROP_GOV_GAIN ~= nil then PROP_GOV_GAIN else 20
    local PROP_GOV_RATE = a1 and a1.PROP_GOV_RATE
    v1.govRate = if PROP_GOV_RATE ~= nil then PROP_GOV_RATE else 0.7
    local PROP_GOV_LEAD = a1 and a1.PROP_GOV_LEAD
    v1.govLead = if PROP_GOV_LEAD ~= nil then PROP_GOV_LEAD else 0.15
    local PROP_PITCH_FIXED = a1 and a1.PROP_PITCH_FIXED
    v1.pitchFixed = if PROP_PITCH_FIXED ~= nil then PROP_PITCH_FIXED else 0.45
    local PROP_SHAFT_INERTIA = a1 and a1.PROP_SHAFT_INERTIA
    v1.inertia = if PROP_SHAFT_INERTIA ~= nil then PROP_SHAFT_INERTIA else 2.5
    local PROP_RPM_BURST_FRAC = a1 and a1.PROP_RPM_BURST_FRAC
    v1.nBurst = if PROP_RPM_BURST_FRAC ~= nil then PROP_RPM_BURST_FRAC else 1.55
    local PROP_RPM_REDLINE_FRAC = a1 and a1.PROP_RPM_REDLINE_FRAC
    v1.nRedline = if PROP_RPM_REDLINE_FRAC ~= nil then PROP_RPM_REDLINE_FRAC else 1.05
    local PROP_TURBO_DENSITY = a1 and a1.PROP_TURBO_DENSITY
    v1.turboDensity = if PROP_TURBO_DENSITY ~= nil then PROP_TURBO_DENSITY else nil
    local PROP_STARTER_TORQUE = a1 and a1.PROP_STARTER_TORQUE
    v1.starterTorque = if PROP_STARTER_TORQUE ~= nil then PROP_STARTER_TORQUE else 0.35
    local PROP_STARTER_MAX_RPM = a1 and a1.PROP_STARTER_MAX_RPM
    v1.starterMaxN = if PROP_STARTER_MAX_RPM ~= nil then PROP_STARTER_MAX_RPM else 0.15
    local PROP_CRANK_TIME = a1 and a1.PROP_CRANK_TIME
    v1.crankTime = if PROP_CRANK_TIME ~= nil then PROP_CRANK_TIME else 1.6
    local PROP_LIGHT_RPM = a1 and a1.PROP_LIGHT_RPM
    v1.lightN = if PROP_LIGHT_RPM ~= nil then PROP_LIGHT_RPM else 0.05
    local PROP_FIRE_RAMP = a1 and a1.PROP_FIRE_RAMP
    v1.fireRamp = if PROP_FIRE_RAMP ~= nil then PROP_FIRE_RAMP else 0.9
    local PROP_START_ENRICH = a1 and a1.PROP_START_ENRICH
    v1.startEnrich = if PROP_START_ENRICH ~= nil then PROP_START_ENRICH else 0.3
    local PROP_RELIGHT_RPM = a1 and a1.PROP_RELIGHT_RPM
    v1.relightN = if PROP_RELIGHT_RPM ~= nil then PROP_RELIGHT_RPM else 0.18
    local PROP_FLAMEOUT_RPM = a1 and a1.PROP_FLAMEOUT_RPM
    v1.flameoutN = if PROP_FLAMEOUT_RPM ~= nil then PROP_FLAMEOUT_RPM else 0.045
    local PROP_WINDMILL_EXTRA = a1 and a1.PROP_WINDMILL_EXTRA
    v1.windmillExtra = if PROP_WINDMILL_EXTRA ~= nil then PROP_WINDMILL_EXTRA else 1
    local ENGINE_MAX_THRUST = a1 and a1.ENGINE_MAX_THRUST
    v1.maxThrust = if ENGINE_MAX_THRUST ~= nil then ENGINE_MAX_THRUST else 3000
    local PROP_TURBINE = a1 and a1.PROP_TURBINE
    v1.turbine = (if PROP_TURBINE ~= nil then PROP_TURBINE else false) == true

    if v1.turbine then
        local TURBINE_NG_ZERO = a1 and a1.TURBINE_NG_ZERO
        v1.ngZero = if TURBINE_NG_ZERO ~= nil then TURBINE_NG_ZERO else 0.25
        local TURBINE_NG_IDLE = a1 and a1.TURBINE_NG_IDLE
        v1.ngIdle = if TURBINE_NG_IDLE ~= nil then TURBINE_NG_IDLE else 0.6
        local TURBINE_NG_LIGHT = a1 and a1.TURBINE_NG_LIGHT
        v1.ngLight = if TURBINE_NG_LIGHT ~= nil then TURBINE_NG_LIGHT else 0.12
        local TURBINE_NG_STARTER = a1 and a1.TURBINE_NG_STARTER
        v1.ngStarter = if TURBINE_NG_STARTER ~= nil then TURBINE_NG_STARTER else 0.18
        local TURBINE_NG_CUTOUT = a1 and a1.TURBINE_NG_CUTOUT
        v1.ngCutout = if TURBINE_NG_CUTOUT ~= nil then TURBINE_NG_CUTOUT else 0.5
        local TURBINE_NG_FLAMEOUT = a1 and a1.TURBINE_NG_FLAMEOUT
        v1.ngFlameout = if TURBINE_NG_FLAMEOUT ~= nil then TURBINE_NG_FLAMEOUT else 0.4
        local TURBINE_SPOOL_UP_S = a1 and a1.TURBINE_SPOOL_UP_S
        v1.ngAccelS = if TURBINE_SPOOL_UP_S ~= nil then TURBINE_SPOOL_UP_S else 5
        local TURBINE_SPOOL_DOWN_S = a1 and a1.TURBINE_SPOOL_DOWN_S
        v1.ngDecelS = if TURBINE_SPOOL_DOWN_S ~= nil then TURBINE_SPOOL_DOWN_S else 3
        local TURBINE_START_ACCEL_S = a1 and a1.TURBINE_START_ACCEL_S
        v1.ngStartS = if TURBINE_START_ACCEL_S ~= nil then TURBINE_START_ACCEL_S else 8
        local TURBINE_THERMO = a1 and a1.TURBINE_THERMO
        v1.thermo = if TURBINE_THERMO ~= nil then TURBINE_THERMO else 1.3
        local TURBINE_LAPSE_EXP = a1 and a1.TURBINE_LAPSE_EXP
        v1.thermoExp = if TURBINE_LAPSE_EXP ~= nil then TURBINE_LAPSE_EXP else 0.75
        local TURBINE_ITT_IDLE = a1 and a1.TURBINE_ITT_IDLE
        v1.ittIdle = if TURBINE_ITT_IDLE ~= nil then TURBINE_ITT_IDLE else 520
        local TURBINE_ITT_MAX = a1 and a1.TURBINE_ITT_MAX
        v1.ittMax = if TURBINE_ITT_MAX ~= nil then TURBINE_ITT_MAX else 805
        local TURBINE_ITT_START = a1 and a1.TURBINE_ITT_START
        v1.ittStart = if TURBINE_ITT_START ~= nil then TURBINE_ITT_START else 900
        local TURBINE_IDLE_FLOW = a1 and a1.TURBINE_IDLE_FLOW
        v1.fuelIdle = if TURBINE_IDLE_FLOW ~= nil then TURBINE_IDLE_FLOW else 0.12
        local TURBINE_PT_TORQUE_MAX = a1 and a1.TURBINE_PT_TORQUE_MAX
        v1.ptQMax = if TURBINE_PT_TORQUE_MAX ~= nil then TURBINE_PT_TORQUE_MAX else 2.5
        v2 = v1.fricLin * 0.4
        local v4 = v1.fricQuad * 0.4
        v1.fricLin = v2
        v1.fricQuad = v4
        local TURBINE_CRANK_TIME = a1 and a1.TURBINE_CRANK_TIME
        v1.crankTime = if TURBINE_CRANK_TIME ~= nil then TURBINE_CRANK_TIME else 2.5
        local TURBINE_FIRE_RAMP = a1 and a1.TURBINE_FIRE_RAMP
        v1.fireRamp = if TURBINE_FIRE_RAMP ~= nil then TURBINE_FIRE_RAMP else 1.5
        v1.ng = 0
        v1.itt = 15
        v1.feather = 1
        v1._fric1 = v1.fricLin + v1.fricQuad
    end

    v1.revLoad = 1.2
    v1.revEff = 0.5
    v1.revCapable = false
    v1.rev = 0
    v1.state = "OFF"
    v1.commanded = false
    v1.seized = false
    v1.nRel = 0
    v1.beta = if not v1.governed then v1.pitchFixed else 0
    v1.combustion = 0
    v1._crankT = 0
    v1._fireT = 0
    v1._dnRate = 0
    v1.power = 0
    v1.absorbed = 0
    v1.eta = 0
    v1.J = 0
    v1.thrust = 0

    v1:_calibrate()

    return v1
end

function u0:_fullThrottlePower(a2) -- Line: 329
    local v1 = a2 - self.tqPeak
    return (math.max(self.tqScale - self.tqCurve * v1 * v1, 0))
        * math.max(a2, 0)
end

function u0:_motoringPower(a2) -- Line: 335
    local v1 = math.max(a2, 0)
    local v2 = math.max(0, v1 - 1)
    local v3 = self.fricLin * v1 + self.fricQuad * v1 * v1
        + self.fricOver * v1 * v2 * v2

    if self.seized then
        v3 = v3 * self.fricSeize
    end

    return v3
end

function u0:_densityLapse(a2) -- Line: 343
    local v1 = math.clamp(a2 or 1, 0.05, 1.5)

    if self.turboDensity then
        if self.turboDensity <= v1 then
            return 1
        end

        v1 = v1 / self.turboDensity
    end

    return (math.clamp((v1 - 0.117) / 0.883, 0, 1.2))
end

function u0:_manifold(a2, a3) -- Line: 357
    local v1 = self.idleMap + (1 - self.idleMap) * math.clamp(a2 or 0, 0, 1)

    if (a2 or 0) < 0.05 then
        v1 = v1 + math.clamp((self.idleN - a3) * self.idleGain, 0, 0.15)
    end

    if self.state == "START" then
        v1 = math.max(v1, self.startEnrich)
    end

    return (math.clamp(v1, 0, 1.1))
end

function u0:_ggFrac(a2) -- Line: 380
    local v1 = math.max((a2 - self.ngZero) / (1 - self.ngZero), 0)
    return v1 * v1 * v1
end

function u0:_thermoAt(a2) -- Line: 386
    return self.thermo * (math.clamp(a2 or 1, 0.05, 1.5)) ^ self.thermoExp
end

function u0:_ngCap(a2) -- Line: 392
    local v1 = 1 / math.max(self:_thermoAt(a2), 0.001)

    if v1 >= 1 then
        return 1
    end

    return self.ngZero + (1 - self.ngZero) * v1 ^ 0.3333333333333333
end

function u0:_updateGasGenerator(a2, a3, a4) -- Line: 398
    local v1, v2
    local ng = self.ng
    local v3 = 1 - self.ngIdle

    if self.state == "CRANK" then
        v1 = ng + (self.ngStarter - ng) * math.min(a2 / 1.2, 1)
    elseif self.state == "START" then
        v1 = math.min(ng + (self.ngIdle - self.ngLight) / self.ngStartS * a2 * math.max(self.combustion, 0.3), self.ngIdle)
    else
        local v4, v5, v6

        if self.state ~= "RUN"
            or not (ng < self.ngIdle * 0.98)
            or not (1 <= self.combustion) then
            if self.state ~= "RUN" then
                v1 = math.max(ng - ng * a2 / 4, 0)

                if v1 < 0.005 then
                    v1 = 0
                end
            else
                v4 = (math.min(self.ngIdle + v3 * math.clamp(a3 or 0, 0, 1), (self:_ngCap(a4))))
                    - ng
                v5 = v3 / self.ngAccelS
                v6 = v3 / self.ngDecelS
                v1 = ng
                    + math.clamp(v4 * math.min(a2 / 0.6, 1), -v6 * a2, v5 * a2)
            end
        elseif self._starting then
            v1 = math.min(ng + (self.ngIdle - self.ngLight) / self.ngStartS * a2 * math.max(self.combustion, 0.3), self.ngIdle)
        elseif self.state ~= "RUN" then
            v1 = math.max(ng - ng * a2 / 4, 0)

            if v1 < 0.005 then
                v1 = 0
            end
        else
            v4 = (math.min(self.ngIdle + v3 * math.clamp(a3 or 0, 0, 1), (self:_ngCap(a4))))
                - ng
            v5 = v3 / self.ngAccelS
            v6 = v3 / self.ngDecelS
            v1 = ng
                + math.clamp(v4 * math.min(a2 / 0.6, 1), -v6 * a2, v5 * a2)
        end
    end

    self.ng = math.clamp(v1, 0, 1.05)
    self._pGas = (self:_ggFrac(self.ng)) * self:_thermoAt(a4) * self.combustion

    if self.state == "RUN" then
        local ng_3 = self.ng

        if self.ngIdle * 0.98 <= ng_3 then
            self._starting = false
        end
    end

    if not (0 < self.combustion) then
        v2 = 15
    else
        v3 = self:_ggFrac(self.ng)
        v2 = self.ittIdle + (self.ittMax - self.ittIdle) * v3 ^ 1.2

        if self.state == "START" or self._starting then
            v2 = v2
                + (self.ittStart - self.ittIdle) * (math.clamp(a3 or 0, 0, 1) * 0.6 + 1)
                    * math.clamp(1 - (self.ng - self.ngLight) / math.max(self.ngIdle - self.ngLight, 0.05), 0, 1)
        end

        v2 = v2 * math.max(self.combustion, 0.2)
    end

    self.itt = self.itt + (v2 - self.itt) * math.min(a2 / 1.2, 1)
end

function u0:_shaftPower(a2, a3, a4, a5) -- Line: 446
    local v1, v2

    if self.turbine then
        v1 = self:_motoringPower(a2)
        v2 = 0

        if 0 < self.combustion then
            v2 = math.min((self:_ggFrac(self.ng)) * self:_thermoAt(a4) * (1 + self._fric1) * (a5 or 1) * self.combustion, self.ptQMax * (math.max(a2, 0.08)))
        end

        return v2 - v1
    end

    v1 = self:_motoringPower(a2)
    v2 = 0

    if 0 < self.combustion then
        local v3 = self:_manifold(a3, a2)
        v2 = (self:_fullThrottlePower(a2) + v1) * v3 * self:_densityLapse(a4) * (a5 or 1)
            * self.combustion
    end

    return v2 - v1
end

function u0:_starterTorque(a2) -- Line: 482
    if self.turbine then
        return 0
    end

    local v1 = true

    if self.state ~= "CRANK" then
        v1 = false

        if self.state == "START" then
            v1 = self.combustion < 0.6
        end
    end

    if not v1 then
        return 0
    end

    return self.starterTorque * math.max(0, 1 - a2 / self.starterMaxN)
end

function u0:_zeroPowerJ(a2) -- Line: 495
    return self.jZeroFine
        + (math.clamp(a2, 0, 1)) * (self.jZeroCoarse - self.jZeroFine)
end

function u0:_absorbedPower(a2, a3, a4) -- Line: 500
    local v1 = self:_zeroPowerJ(a3)
    local v2 = self.cpFine * (v1 / self.jZeroFine) ^ self.cpPitchExp
    local v3 = a2 / v1

    return math.max(v2 * (1 - v3 * v3), -4 * v2) * a4 * a4 * a4
end

function u0:_governedN(a2) -- Line: 512
    if self.govN <= self.govNMin then
        return self.govN
    end

    local v1 = math.clamp(((a2 or 0) - self.govSchedStart) / math.max(1 - self.govSchedStart, 0.001), 0, 1)

    return self.govNMin + (self.govN - self.govNMin) * v1
end

function u0:_govSlew(a2, a3, a4) -- Line: 522
    return (math.clamp((a2 - self:_governedN(a4) + self.govLead * (a3 or 0)) * self.govGain, -self.govRate, self.govRate))
end

function u0:_efficiency(a2) -- Line: 527
    local v1 = a2 / self.jEta

    if v1 <= 1 then
        return self.etaMax * v1 * (2 - v1)
    end

    local v2 = (v1 - 1) / self.etaFalloff

    return (math.max(self.etaMax * (1 - v2 * v2), 0.25 * self.etaMax))
end

function u0:_thrustRaw(a2, a3, a4) -- Line: 545
    local v1 = math.max(a3, 0.05)
    local v2 = (math.max(a2, 0)) / (self.vRef * v1)
    local v3 = v2 / self.jEta

    if v3 <= 1 then
        local v4 = self.etaMax * v3 * (2 - v3)
        return self.etaMax * a4 * (2 - v3) / (self.jEta * self.vRef * v1), v2, v4
    end

    v3 = self:_efficiency(v2)

    return v3 * a4 / math.max(a2, 0.05), v2, v3
end

function u0:_calibrate() -- Line: 567
    local v1 = 0.4
    local pitchFixed = if not self.governed then self.pitchFixed else 0
    local state = self.state
    local combustion = self.combustion
    self.state = "RUN"
    self.combustion = 1
    local ng = self.ng

    if self.turbine then
        self.ng = self:_ngCap(1)
    end

    local v2 = 0
    local v3 = self

    for i = 1, 600 do
        if v3.governed then
            pitchFixed = math.clamp(pitchFixed + v3:_govSlew(v1, v2, 1) * 0.05, 0, 1)
        end

        v1 = math.clamp(v1 + ((v3:_shaftPower(v1, 1, 1, 1)) - v3:_absorbedPower(0, pitchFixed, v1)) / (v3.inertia * math.max(v1, 0.08)) * 0.05, 0.05, v3.nBurst)
    end

    v3.staticN = v1
    v3.staticBeta = pitchFixed
    local v4 = v3:_thrustRaw(0, v1, (v3:_absorbedPower(0, pitchFixed, v1)))
    local config = v3.config and v3.config.ENGINE_POWER_RIG

    if type(config) ~= "number" then
        v3.thrustScale = v3.maxThrust / math.max(v4, 1e-06)
    else
        v3.thrustScale = v3.config.ENGINE_POWER_RIG
        v3.maxThrust = v4 * v3.thrustScale
    end

    v3.state = state
    v3.combustion = combustion

    if v3.turbine then
        v3.ng = ng
    end
end

function u0.SetCommanded(a1, a2) -- Line: 615
    local v1 = not not a2

    if v1 == a1.commanded then
        return
    end

    a1.commanded = v1

    if not v1 then
        a1.state = "OFF"
        a1.combustion = 0
        a1._crankT = 0
        a1._fireT = 0

        return
    end

    if a1.seized then
        return
    end

    if not a1.turbine then
        if a1.relightN <= a1.nRel then
            a1.state = "START"
            a1._fireT = 0

            return
        end

        a1.state = "CRANK"
        a1._crankT = 0

        return
    end

    if not (a1.ngLight <= a1.ng) then
        a1.state = "CRANK"
        a1._crankT = 0

        return
    end

    a1.state = "START"
    a1._fireT = 0
    a1._starting = true
end

function u0.HotStart(a1) -- Line: 650
    if a1.seized then
        return
    end

    a1.commanded = true
    a1.state = "RUN"
    a1.combustion = 1
    a1.nRel = math.max(a1.nRel, a1.idleN)
    a1.beta = if not a1.governed then a1.pitchFixed else 0
    a1.rev = 0

    if a1.turbine then
        local ngIdle = a1.ngIdle
        local ittIdle = a1.ittIdle
        a1.ng = ngIdle
        a1.itt = ittIdle
        a1.feather = 0
        a1._starting = false
    end
end

function u0.SetReverseCapable(a1, a2) -- Line: 667
    if a2 ~= nil and a2 ~= false then
        if type(a2) == "number" then
            if a2 <= 0 then
                a1.revCapable = false
                a1.rev = 0

                return
            end

            a1.revEff = a2
        end

        a1.revCapable = true

        return
    end

    a1.revCapable = false
    a1.rev = 0
end

function u0.HasReverse(a1) -- Line: 682
    return a1.revCapable
end

function u0.SetReverse(a1, a2) -- Line: 688
    a1.rev = a1.revCapable and math.clamp(a2 or 0, 0, 1) or 0
end

function u0.GetReverse(a1) -- Line: 692
    return a1.rev
end

function u0.SetSeized(a1, a2) -- Line: 694
    a1.seized = not not a2

    if a1.seized then
        a1.state = "OFF"
        a1.combustion = 0
        a1.commanded = false
    end
end

function u0:_advanceTurbine(a2) -- Line: 707
    if self.state == "CRANK" then
        self._crankT = self._crankT + a2
        self.combustion = 0

        if self.crankTime <= self._crankT and self.ngLight <= self.ng then
            self.state = "START"
            self._fireT = 0
            self._starting = true

            return
        end

        return
    end

    if self.state == "START" then
        self._fireT = self._fireT + a2
        self.combustion = math.clamp(self._fireT / self.fireRamp, 0, 1)

        if not (1 <= self.combustion) then
            return
        end

        self.state = "RUN"

        return
    end

    if self.state ~= "RUN" then
        self.combustion = 0
        return
    end

    self.combustion = 1

    if not self._starting and self.ng < self.ngFlameout then
        self.state = "OFF"
        self.combustion = 0
    end
end

function u0:_advanceState(a2) -- Line: 728
    if self.turbine then
        return self:_advanceTurbine(a2)
    end

    if self.state == "CRANK" then
        self._crankT = self._crankT + a2

        if self.crankTime <= self._crankT and self.lightN <= self.nRel then
            self.state = "START"
            self._fireT = 0
        end

        self.combustion = 0

        return
    end

    if self.state ~= "START" then
        if self.state == "RUN" then
            self.combustion = 1

            if not (self.nRel < self.flameoutN) then
                return
            end

            self.state = "OFF"
            self.combustion = 0

            return
        end

        self.combustion = 0

        return
    end

    self._fireT = self._fireT + a2
    self.combustion = math.clamp(self._fireT / self.fireRamp, 0, 1)

    if not (1 <= self.combustion) then
        return
    end

    local nRel_2 = self.nRel

    if not (self.idleN * 0.9 <= nRel_2) then
        local _fireT = self._fireT

        if not (self.fireRamp * 4 < _fireT) then
            return
        end
    end

    self.state = "RUN"
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7) -- Line: 788
    debug.profilebegin("Plane.PropDrive:Update")

    local v1 = math.clamp(a2 or 0, 0, 0.2)
    local v2 = math.max(a4 or 0, 0)

    a1:_advanceState(v1)

    if a1.turbine then
        a1:_updateGasGenerator(v1, a3, a5)
    end

    local nRel = a1.nRel

    if not a1.governed then
        a1.beta = a1.pitchFixed
    elseif not (0 < a1.combustion) then
        if not a1.turbine then
            a1.beta = math.max(0, a1.beta - a1.govRate * v1)
        else
            a1.beta = math.min(1, a1.beta + a1.govRate * v1)
            a1.feather = math.min(a1.feather + v1 / 3, 1)
        end
    elseif not a1.seized then
        a1.beta = math.clamp(a1.beta + a1:_govSlew(nRel, a1._dnRate, a3) * v1, 0, 1)

        if a1.turbine then
            a1.feather = math.max(a1.feather - v1 / 2, 0)
        end
    elseif not a1.turbine then
        a1.beta = math.max(0, a1.beta - a1.govRate * v1)
    else
        a1.beta = math.min(1, a1.beta + a1.govRate * v1)
        a1.feather = math.min(a1.feather + v1 / 3, 1)
    end

    local v3 = v2 / (a1.vRef * math.max(nRel, 0.05))
    local v4 = a1:_shaftPower(nRel, a3, a5, a6)
    local v5 = a1:_absorbedPower(v3, a1.beta, nRel)

    if 0 < a1.rev then
        v5 = v5 + (a1.cpFine * a1.revLoad * nRel * nRel * nRel - v5) * a1.rev
    end

    if a7 then
        v5 = v5 * math.clamp(a7, 0, 1)
    end

    if a1.turbine and 0 < (a1.feather or 0) then
        v5 = v5 * (1 - 0.92 * a1.feather)
    end

    a1._dnRate = (v4 - v5) / (a1.inertia * math.max(nRel, 0.08))
        + (a1:_starterTorque(nRel)) / a1.inertia
    a1.nRel = math.clamp(nRel + a1._dnRate * v1, 0, a1.nBurst)
    a1.power = v4
    a1.absorbed = v5
    local v6, v7, v8 = a1:_thrustRaw(v2, nRel, v5)
    a1.J = v7
    a1.eta = v8
    v8 = v6 * a1.thrustScale

    if 0 < a1.rev then
        v8 = v8 * (1 - (1 + a1.revEff) * a1.rev)
    elseif not (v8 < 0) then
        v7 = math.clamp((a3 or 0) / math.max(a1.idleBand, 0.001), 0, 1)
        v7 = v7 * v7 * (3 - v7 * 2)
        v8 = v8 * (a1.idleResidual + (1 - a1.idleResidual) * v7)
    else
        v8 = v8 * a1.windmillExtra
    end

    a1.thrust = v8
    debug.profileend()

    return v8
end

function u0.GetRPM(a1) -- Line: 905
    return a1.nRel * a1.rpmMax
end

function u0.GetRPMFraction(a1) -- Line: 906
    return a1.nRel
end

function u0.GetState(a1) -- Line: 907
    return a1.state
end

function u0.IsCombusting(a1) -- Line: 908
    return 1 <= a1.combustion
end

function u0.IsStarting(a1) -- Line: 909
    local v1 = true

    if a1.state ~= "CRANK" then
        v1 = a1.state == "START"
    end

    return v1
end

function u0.GetBladePitch(a1) -- Line: 910
    return a1.beta
end

function u0.GetPitchSigned(a1) -- Line: 913
    return 0 < a1.rev and -a1.rev or a1.beta
end

function u0.GetPowerFraction(a1) -- Line: 914
    return a1.power
end

function u0.GetEfficiency(a1) -- Line: 915
    return a1.eta
end

function u0.GetAdvanceRatio(a1) -- Line: 916
    return a1.J
end

function u0.IsOverspeeding(a1) -- Line: 917
    return a1.nRedline < a1.nRel
end

function u0.GetOverspeed(a1) -- Line: 919
    return (math.max(0, (a1.nRel - a1.nRedline) / a1.nRedline))
end

function u0.IsTurbine(a1) -- Line: 928
    return a1.turbine == true
end

function u0.GetNgFraction(a1) -- Line: 929
    return a1.turbine and a1.ng or nil
end

function u0.GetITT(a1) -- Line: 930
    return a1.turbine and a1.itt or nil
end

function u0.GetFeather(a1) -- Line: 931
    return a1.turbine and a1.feather or 0
end

function u0.GetTorqueFraction(a1) -- Line: 933
    if not a1.turbine then
        return nil
    end

    return (math.max(a1.power, 0)) / math.max(a1.nRel, 0.05)
end

function u0.GetFuelFlow(a1) -- Line: 940
    if not a1.turbine then
        return nil
    end

    if a1.state == "CRANK" or a1.combustion <= 0 then
        return 0
    end

    return (a1.fuelIdle + (1 - a1.fuelIdle) * math.clamp(a1._pGas or 0, 0, 1.3))
        * a1.combustion
end

function u0.GetManifoldPressure(a1, a2, a3, a4) -- Line: 949
    if a1.turbine then
        return nil
    end

    local v1 = math.clamp(a2 or 1, 0.05, 1.2) * 29.92

    if a1.combustion <= 0 and a1.nRel < 0.01 then
        return v1
    end

    local v2 = a1:_manifold(a3, a1.nRel)

    return (math.clamp(v1 * v2 * (1 - 0.55 * a1.nRel * (1 - v2)) * ((math.max(a4 or 0, 0)) * 0.0004 + 1) + 4 * (1 - v2), 5, v1 * 1.05))
end

function u0.Describe(a1) -- Line: 962
    if a1.turbine then
        return ("TURBOPROP (free turbine)  D=%.2fm  Np redline=%.0f  Ng idle %.0f%%  rated at %.0f%% Ng SL, flat to sigma %.2f  spool %.1fs  static=%.0f rpm  scale=%.0f"):format(a1.diameter, a1.rpmMax, a1.ngIdle * 100, a1:_ngCap(1) * 100, (1 / a1.thermo) ^ (1 / a1.thermoExp), a1.ngAccelS, a1.staticN * a1.rpmMax, a1.thrustScale)
    end

    local diameter_2 = a1.diameter
    local vRef = a1.vRef
    local rpmMax_2 = a1.rpmMax
    local rpmIdle = a1.rpmIdle

    return ("D=%.2fm  Vref=%.1f m/s  redline=%.0f  idle=%.0f  %s  static=%.0f rpm (beta %.2f)  scale=%.0f"):format(diameter_2, vRef, rpmMax_2, rpmIdle, if not a1.governed then "fixed-pitch" else "constant-speed", a1.staticN * a1.rpmMax, a1.staticBeta, a1.thrustScale)
end

return u0