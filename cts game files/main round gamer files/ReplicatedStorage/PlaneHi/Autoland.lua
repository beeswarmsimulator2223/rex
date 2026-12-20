-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Autoland
-- Decompile time: 665.15 ms

local units = require((game:GetService("ReplicatedStorage")):WaitForChild("units"))
local WindProfile = require(script.Parent.WindProfile)
local FlightMode = require(script.Parent.FlightMode)
local success, err = pcall(function() -- Line: 68
    local VehicleModuleScripts = (game:GetService("ReplicatedStorage")):FindFirstChild("VehicleModuleScripts")
    local v1 = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("HeliControls")
    v1 = v1 and v1:FindFirstChild("LandingGear")
    local GroundSurface = v1 and v1:FindFirstChild("GroundSurface")

    return GroundSurface and require(GroundSurface)
end)
local u29 = success and err or nil
local u30 = {}
u30.__index = u30
local u31 = {
    LANDING_FLAP = 1,
    WIND_ADD_MAX_KT = 20,
    GUST_SIGMA_K = 2,
    GUST_DECAY_KT_S = 0.25,
    SURFACE_WIND_M = 10,
    TD_VS_FACTOR = 1.2,
    VFE_FACTOR = 1.8,
    FLAP_SETTLE_S = 5,
    FLAP_GAMMA_TOL_DEG = 1,
    FLAP_VS_TOL_MS = 1,
    FLAP_FF_GAIN = 1,
    CONFIG_MARGIN_KT = 5,
    XWIND_MAX_KT = nil,
    XWIND_VS0_FRACTION = 0.2,
    TAILWIND_MAX_KT = 10,
    SCREEN_HEIGHT_M = 15,
    LD_FACTOR = 1.15,
    HW_CREDIT = 0.5,
    TW_PENALTY = 1.5,
    TRANSITION_S = 2,
    ROLL_MU = 0.02,
    ANTISKID_MU_FRAC = 0.8,
    RESIDUAL_LIFT = 0.25,
    RESIDUAL_LIFT_SPOIL = 0.08,
    CREDIT_REVERSE = false,
    STOP_MARGIN_M = 60,
    MAX_BANK_DEG = 25,
    LOC_TAU_S = 10,
    LOC_MIN_LOOK_M = 150,
    LOC_INTERCEPT_DEG = 30,
    DRIFT_TAU_S = 2,
    WINGTIP_MARGIN = 0.5,
    GS_CONVERGE_M = 350,
    GS_MAX_DEV_DEG = 3,
    GS_SINK_FRAC = 0.9,
    HIGH_WARN_FRAC = 0.6,
    ALT_TAU_S = 8,
    ALT_VS_MAX_MS = 5,
    ALPHA_TAU_S = 2,
    GAMMA_KP = 0.5,
    GAMMA_KI = 0.4,
    GAMMA_I_MAX_DEG = 6,
    PITCH_MIN_DEG = -10,
    PITCH_MAX_DEG = 20,
    PITCH_RATE_DEG_S = 4,
    FLARE_RATE_DEG_S = 6,
    TAILSTRIKE_MARGIN_DEG = 2,
    STAB_GATE_M = 300,
    STAB_GATE_MIN_M = 50,
    GEAR_TRANSIT_S = 6,
    SETUP_BANK_DEG = 20,
    SETUP_SINK_MS = 5,
    SETUP_MIN_M = 80,
    SETUP_MIN_DIST_M = 800,
    SETUP_EXIT_DEG = 30,
    SETUP_MAX_S = 300,
    SPEEDBRAKE_KT = 10,
    STAB_SPD_LO_KT = 5,
    STAB_SPD_HI_KT = 15,
    STAB_SINK_FPM = 1000,
    STAB_LOC_DOTS = 1,
    STAB_GS_DOTS = 1,
    STAB_PERSIST_S = 1.5,
    AUTO_CONFIG = true,
    SHEAR_GA = 0.5,
    FLARE_TAU_S = 3,
    FLARE_TD_SINK_MS = 0.6,
    FLARE_MIN_M = 5,
    FLARE_MAX_M = 20,
    FLARE_LEAD_S = 1,
    RETARD_M = 10,
    ALIGN_M = 9,
    ALIGN_TAU_S = 1,
    ALIGN_PEDAL_K = 2,
    ALIGN_PEDAL_KI = 1,
    PEDAL_MAX = 0.8,
    PEDAL_SLEW = 3,
    LAT_BANK_K_M = 0.03,
    LAT_BANK_K_MS = 0.1,
    TD_CONFIRM_S = 0.1,
    LONG_LAND_CHECK = true,
    SHORT_FIELD = true,
    SHORT_VREF_FACTOR = 1.2,
    SHORT_TD_FRAC = 0.08,
    SHORT_TCH_MIN_M = 2,
    SHORT_FLARE_TAU_S = 1.2,
    SHORT_TD_SINK_MS = 1.3,
    SHORT_FLARE_MIN_M = 3,
    DEROT_RATE_DEG_S = 2,
    ROLLOUT_NOSE_DEG = -1,
    ROLLOUT_TAU_S = 3,
    ROLLOUT_MIN_LOOK_M = 30,
    REV_CANCEL_KT = 60,
    AUTOBRAKE_DELAY_S = 1,
    AUTOBRAKE_MIN_MS2 = 1.2,
    AUTOBRAKE_KP = 0.15,
    AUTOBRAKE_KI = 0.2,
    STOP_KT = 5,
    GA_PITCH_DEG = 15,
    GA_PITCH_RATE_DEG_S = 3,
    GA_CLIMB_MS = 1.5,
    GA_SPEED_VS_FACTOR = 1.2,
    GA_CLIMB_GAIN_M = 100,
    GA_MIN_ALT_M = 150,
    GA_MAX_S = 60,
    STICK_DISC = 0.3,
    ALERT_S = 6,
}

local function wrap(a1) -- Line: 258
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function hdgOf(a1) -- Line: 262
    return (math.atan2(a1.X, -a1.Z))
end

local function dirFrom(a1, a2) -- Line: 263
    local v1 = math.cos(a2)
    return (Vector3.new(math.sin(a1) * v1, math.sin(a2), -(math.cos(a1)) * v1))
end

local function lpf(a1, a2, a3, a4) -- Line: 267
    return a1 + (a2 - a1) * (1 - math.exp(-a3 / (math.max(a4, 0.001))))
end

local function flatUnit(a1) -- Line: 270
    local v1 = Vector3.new(a1.X, 0, a1.Z)
    local Magnitude = v1.Magnitude

    return Magnitude > 0.0001 and v1 / Magnitude or nil
end

function u30.new(a1, a2) -- Line: 282; upvalues: u30 (val), u31 (val)
    local v1
    local u57 = setmetatable(
        {},
        u30
    )
    u57.config = a1
    u57.d = a2 or {}
    u57.spm = a1.STUDS_PER_METER or 3.57
    u57.k = {}
    local v2 = a1

    for k, v in pairs(u31) do
        v1 = v2["AUTOLAND_" .. k]

        if v1 == nil then
            v1 = v
        end

        u57.k[k] = v1
    end

    if v2.AUTOLAND_XWIND_MAX_KT ~= nil then
        u57.k.XWIND_MAX_KT = v2.AUTOLAND_XWIND_MAX_KT
    end

    u57.phase = "OFF"
    u57.cmd = {
        armSpoilers = false,
        stowSpeedbrake = false,
        speedbrake = false,
        groundSpoilers = false,
        reverse = false,
        idle = false,
        flapStep = 0,
    }
    u57.status = {
        active = false,
        phase = "OFF",
        lat = "",
        vert = "",
        thr = "",
        armed = "",
    }
    u57._aimCF = nil
    u57._handback = false
    u57._pedal = 0
    u57._hwPeak = nil
    u57._alphaF = 0
    u57._driftF = 0

    u57._installPedals(u57)

    local landingGear = u57.d.landingGear

    if landingGear and landingGear.OnImpact then
        u57._impactConn = landingGear:OnImpact(function(a1, a2, a3, a4) -- Line: 324; upvalues: u57 (val)
            if a4 and a4.phase == "touchdown" then
                u57._tdEvent = {t = os.clock(), sink = a2}
            end
        end)
    end

    return u57
end

function u30._installPedals(a1) -- Line: 337
    local controlSurfaces = a1.d.controlSurfaces

    if controlSurfaces and not controlSurfaces.SetAutoStick then
        local _wasd = controlSurfaces._wasd

        if type(_wasd) ~= "function" then
            return
        end

        function controlSurfaces._wasd(a1_2, a2) -- Line: 343; upvalues: _wasd (val), a1 (val)
            local v1, v2, v3, v4 = _wasd(a1_2, a2)
            local v5 = a1._pedal or 0

            if v5 ~= 0 then
                v3 = math.clamp((v3 or 0) + v5, -1, 1)
            end

            return v1, v2, v3, v4
        end

        a1._wasdWrapped = true
    end
end

function u30:_writePedal(a2) -- Line: 352
    self._pedal = a2
    local controlSurfaces = self.d.controlSurfaces

    if controlSurfaces and controlSurfaces.SetAutoStick then
        controlSurfaces:SetAutoStick(0, 0, a2)
    end
end

function u30.IsActive(a1) -- Line: 361
    return a1.phase ~= "OFF"
end

function u30:OwnsControls() -- Line: 362
    local phase = self.phase
    local v1 = false

    if phase ~= "OFF" then
        v1 = phase ~= "ARMED"
    end

    return v1
end

function u30.GetPhase(a1) -- Line: 366
    return a1.phase
end

function u30.GetStatus(a1) -- Line: 367
    return a1.status
end

function u30.GetAimCF(a1) -- Line: 369
    return a1._aimCF
end

function u30.TakeHandback(a1) -- Line: 371
    local _handback = a1._handback
    a1._handback = false

    return _handback
end

function u30.GetModeText(a1) -- Line: 377
    return a1.status.mode
end

function u30.Toggle(a1) -- Line: 379
    if a1.phase == "OFF" then
        return a1:Engage()
    end

    a1:Disengage("O KEY", "info")

    return false
end

function u30:_alert(a2, a3) -- Line: 387
    local status = self.status
    local status_2 = self.status
    status.alert = a2
    status_2.alertLevel = a3 or "caution"
    self._alertT = self._now or 0
end

function u30._say(a1, a2, ...) -- Line: 392
    print("[Autoland] " .. a2:format(...))
end

function u30:_rigGeometry(a2) -- Line: 399
    local v1

    if self._geo then
        return self._geo
    end

    local v2 = {halfTrack = 0, mainFrac = 0.9, tipBank = 0.17453292519943295, wheels = {}}
    local landingGear = self.d.landingGear
    local Z_2 = nil
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = 0
    local _ipairs = ipairs

    for i, v in _ipairs(
        landingGear and landingGear.wheels or {}
    ) do
        if typeof(v.localOffset) == "Vector3" then
            table.insert(v2.wheels, v.localOffset)

            if not v.isNoseWheel then
                v3 = v3 + v.localOffset.Z
                v4 = v4 + 1
                v2.halfTrack = math.max(v2.halfTrack, (math.abs(v.localOffset.X)))
                v5 = v5 + (v.tireGrip or 0.55)
                v6 = v6 + (v.brakeForce or 0)
            else
                Z_2 = v.localOffset.Z
            end
        end
    end

    v2.tireGrip = v4 > 0 and v5 / v4 or 0.55
    v2.hasBrakes = v6 > 0
    v2.brakeForce = v4 > 0 and v6 / v4 or 0

    if not Z_2 then
        if v4 > 0 then
            v2.mainFrac = 1
        end
    elseif v4 > 0 then
        local Z = a2.comBody and a2.comBody.Z or 0
        v5 = v3 / v4

        if 0.001 < (math.abs(Z_2 - v5)) then
            v2.mainFrac = math.clamp((Z_2 - Z) / (Z_2 - v5), 0.5, 1)
        end
    elseif v4 > 0 then
        v2.mainFrac = 1
    end

    v4 = (1 / 0)

    for i2, i3 in ipairs(v2.wheels) do
        v4 = math.min(v4, i3.Y)
    end

    if v4 == (1 / 0) then
        v4 = -2
    end

    v2.bottomY = v4
    local v7 = 0
    local Y = nil
    local _ipairs_2 = ipairs
    local wingParts = self.d.wingParts or {}

    for i4, j in _ipairs_2(wingParts) do
        if j and j.Parent then
            v3 = a2.cf:PointToObjectSpace(j.Position)
            v1 = (math.abs(v3.X)) + j.Size.X * 0.5

            if v7 < v1 then
                v7 = v1
                Y = v3.Y
            end
        end
    end

    if v7 <= 0 then
        v7 = (self.config.WING_SPAN or 44) * 0.5
        Y = v4 + 4
    end

    v2.tipBank = math.atan2(math.max(Y - v4, 0.5), v7)
    self._geo = v2

    return v2
end

function u30._gearHeight(a1, a2, a3) -- Line: 453
    if a2.heightAGL and not (999 <= a2.heightAGL) then
        local Y = a2.rayOrigin and a2.rayOrigin.Y or a2.cf.Position.Y
        local v1 = (1 / 0)

        for i, v in ipairs(a3.wheels) do
            v1 = math.min(v1, (a2.cf:PointToWorldSpace(v)).Y)
        end

        if v1 == (1 / 0) then
            return a2.heightAGL
        end

        return a2.heightAGL - (Y - v1)
    end

    return (1 / 0)
end

function u30:_detents() -- Line: 465
    local v1

    if self._det then
        return self._det
    end

    local v2 = {0}
    local surfaces = self.d.surfaces
    local GetFlapSteps = surfaces and surfaces.GetFlapSteps and surfaces:GetFlapSteps()

    if not GetFlapSteps then
        if surfaces and surfaces.HasFlaps and surfaces:HasFlaps() then
            v1 = self.config.FLAP_NOTCHES or 3

            for i = 1, v1 do
                table.insert(v2, i / v1)
            end
        end
    elseif #GetFlapSteps > 0 then
        local v3

        for i2, v in ipairs(GetFlapSteps) do
            v3 = GetFlapSteps[#GetFlapSteps]
            table.insert(v2, v / v3)
        end
    elseif surfaces and surfaces.HasFlaps and surfaces:HasFlaps() then
        v1 = self.config.FLAP_NOTCHES or 3

        for j = 1, v1 do
            table.insert(v2, j / v1)
        end
    end

    self._det = v2

    return v2
end

function u30:_landingFlap() -- Line: 479
    local v1 = self:_detents()

    if #v1 <= 1 then
        return 0
    end

    local LANDING_FLAP = self.k.LANDING_FLAP
    local v2 = v1[#v1]

    for i, v in ipairs(v1) do
        if LANDING_FLAP - 0.001 <= v then
            return v
        end
    end

    return v2
end

function u30:_nextDetent(a2, a3) -- Line: 488
    local v1 = self:_detents()

    if a3 > 0 then
        for i2, v in ipairs(v1) do
            if a2 + 0.001 < v then
                return v
            end
        end

        return nil
    end

    for i = #v1, 1, -1 do
        if v1[i] < a2 - 0.001 then
            return v1[i]
        end
    end

    return nil
end

function u30:_cgFactor(a2) -- Line: 504
    local wings = self.d.wings
    local GetTailStation = wings and wings.GetTailStation and wings:GetTailStation()

    if GetTailStation and a2.acBody and a2.comBody then
        local v1 = a2.acBody.Z - a2.comBody.Z
        local v2 = GetTailStation.Z - a2.comBody.Z

        if v2 <= 0.001 then
            return 1
        end

        return (math.clamp(1 + v1 / v2, 0.95, 1.3))
    end

    return 1
end

function u30:_vsKt(a2, a3) -- Line: 516
    local wings = self.d.wings

    if wings and wings.GetStallSpeed then
        local StallSpeed = wings:GetStallSpeed(a2.mass, self.config.GRAVITY or workspace.Gravity, 1, 1, a3, true)

        if not StallSpeed then
            return nil
        end

        return StallSpeed * 1.94384 * math.sqrt(self._cgFac or 1)
    end

    return nil
end

function u30:_components(a2, a3) -- Line: 526
    local LookVector = a3.cf.LookVector
    local RightVector = a3.cf.RightVector
    local v1 = 1.94384 / self.spm

    return -a2:Dot(LookVector) * v1, a2:Dot(RightVector) * v1
end

function u30:_surfaceMu(a2) -- Line: 532; upvalues: u29 (ref)
    if self._muRw == a2 and self._mu then
        return self._mu, self._surfName
    end

    local v1 = 0.8
    local v2 = "paved"

    if u29 and a2 and a2.part then
        local v3 = RaycastParams.new()
        v3.FilterType = Enum.RaycastFilterType.Exclude
        v3.FilterDescendantsInstances = {a2.part, self.d.model and self.d.model.Parent or nil}
        v3.RespectCanCollide = true
        local v4 = workspace:Raycast(a2.part.Position + Vector3.new(0, 20, 0), Vector3.new(0, -60, 0), v3)
        v3 = u29.classify(v4 and v4.Instance or a2.part, v4 and v4.Material or a2.part.Material)

        if v3 then
            local landingGear = self.d.landingGear
            local Attribute = workspace:GetAttribute("ground_wetness")

            if type(Attribute) ~= "number" then
                Attribute = landingGear and landingGear._wetness and landingGear._wetness.w
                    or 0
            end

            v1 = u29.props(v3, Attribute)
            local _pairs = pairs
            local CLASSES = u29.CLASSES or {}

            for k, v in _pairs(CLASSES) do
                if v == v3 then
                    v2 = k
                end
            end

            if Attribute > 0.3 then
                v2 = v2 .. " wet"
            end
        end
    end

    self._muRw = a2
    self._mu = v1
    self._surfName = v2

    return v1, v2
end

function u30:_performance(a2, a3, a4) -- Line: 559; upvalues: WindProfile (val)
    local u159, v1
    local k = self.k
    local spm = self.spm
    local perf = self.perf or {}
    self.perf = perf
    self._cgFac = self:_cgFactor(a2)
    local u22 = self:_vsKt(a2, (self:_landingFlap()))
    perf.vs0 = u22

    if not u22 then
        return perf
    end

    local v2, v3 = self:_components((WindProfile.windAt(a2.gradientWind or Vector3.new(0, 0, 0), k.SURFACE_WIND_M * spm, spm)) + (a2.regionWind or Vector3.new(0, 0, 0)), a4)
    local v4 = self:_components((a2.meanWind or Vector3.new(0, 0, 0)) + (a2.regionWind or Vector3.new(0, 0, 0)), a4)
    local v5 = self:_components(a2.wind or Vector3.new(0, 0, 0), a4)
    local v6 = math.max((self._hwPeak or v5) - v4, (a2.turbSigma or 0) * 1.94384 * k.GUST_SIGMA_K, 0)
    perf.hw = v2
    perf.xw = v3
    perf.gust = v6
    local v7 = math.sqrt(v2 * v2 + v3 * v3)
    perf.xwCheck = (math.abs(v3)) + v6 * ((math.abs(v3)) / math.max(v7, 1))
    perf.tw = math.max(-v2, 0)
    local XWIND_MAX_KT = k.XWIND_MAX_KT or k.XWIND_VS0_FRACTION * u22
    perf.xwLimit = XWIND_MAX_KT
    local u111 = math.clamp(math.max(v2, 0) * 0.5 + v6, 0, k.WIND_ADD_MAX_KT)
    v6 = math.max(self.d.densityAt and self.d.densityAt(a4.cf.Position.Y) or a2.airDensity or 1, 0.2)
    perf.sigma = v6
    local u137 = 1 / math.sqrt(v6)
    local u148 = math.tan((math.rad(a3.gsDeg)))

    if not (v2 >= 0) then
        u159 = v2 * k.TW_PENALTY
    else
        u159 = v2 * k.HW_CREDIT

        if not u159 then
            u159 = v2 * k.TW_PENALTY
        end
    end

    local u177 = math.max((u22 * k.TD_VS_FACTOR * u137 - u159) / 1.94384, 3)
    v7 = self:_rigGeometry(a2)
    local v8 = self:_surfaceMu(a3)
    local v9 = v7.hasBrakes and v7.tireGrip * (v8 / 0.8) * k.ANTISKID_MU_FRAC or 0
    local surfaces = self.d.surfaces
    local RESIDUAL_LIFT_SPOIL = surfaces and surfaces.HasSpoilers and surfaces:HasSpoilers()
        and k.RESIDUAL_LIFT_SPOIL
        or k.RESIDUAL_LIFT
    local v10 = 9.80665 * (v9 * v7.mainFrac * (1 - RESIDUAL_LIFT_SPOIL) + k.ROLL_MU)
    perf.decelMax = v10

    if k.CREDIT_REVERSE and self.d.hasReverse then
        v10 = v10 + 0.980665
    end

    local u268 = u177 * k.TRANSITION_S + u177 * u177 / (math.max(v10, 0.1) * 2)
    local u287 = a3.length / spm

    local function fly(a1)
        -- Line: 615
        -- upvalues: k (val), self (val), u22 (val), u111 (val), u137 (val), u159 (val), u148 (val), u177 (val)
        -- upvalues: u287 (val), u268 (val)
        local v1 = {short = a1}
        v1.vrefF = a1 and k.SHORT_VREF_FACTOR or self.config.VREF_FACTOR or 1.3
        local SHORT_FLARE_TAU_S = a1 and k.SHORT_FLARE_TAU_S or k.FLARE_TAU_S
        v1.tau = SHORT_FLARE_TAU_S
        local SHORT_TD_SINK_MS = a1 and k.SHORT_TD_SINK_MS or k.FLARE_TD_SINK_MS
        v1.sTd = SHORT_TD_SINK_MS
        local SHORT_FLARE_MIN_M = a1 and k.SHORT_FLARE_MIN_M or k.FLARE_MIN_M
        v1.hMin = SHORT_FLARE_MIN_M
        v1.vref = u22 * v1.vrefF
        v1.vapp = v1.vref + u111
        v1.vAppGs = math.max((v1.vapp * u137 - u159) / 1.94384, 5)
        v1.sinkApp = v1.vAppGs * u148
        local v2 = math.min(math.clamp(v1.tau * (v1.sinkApp - v1.sTd), v1.hMin, k.FLARE_MAX_M), k.SCREEN_HEIGHT_M)
        v1.hF = v2
        local v3 = v1.tau * math.log((v2 / v1.tau + v1.sTd) / v1.sTd)
        local v4 = 0.5 * (v1.vAppGs + u177) * v3

        if not a1 then
            v1.tch = k.SCREEN_HEIGHT_M
        else
            v1.tch = math.clamp(v2 + (k.SHORT_TD_FRAC * u287 - v4) * u148, k.SHORT_TCH_MIN_M, k.SCREEN_HEIGHT_M)
        end

        v1.airD = math.max((v1.tch - v2) / u148 + v4, 0)
        v1.ldM = (v1.airD + u268) * k.LD_FACTOR

        return v1
    end

    if not self._plan then
        v1 = fly(false)

        if k.SHORT_FIELD and u287 < v1.ldM then
            v1 = fly(true)
        end
    else
        v1 = fly(self._plan.short)
    end

    perf.plan = v1
    local vref = v1.vref
    local vapp = v1.vapp
    perf.vref = vref
    perf.vapp = vapp
    perf.sinkFpm = v1.sinkApp * 196.850394
    perf.flareM = v1.hF
    perf.airM = v1.airD
    perf.gndM = u268
    perf.ldM = v1.ldM
    perf.ldaM = u287
    perf.vTdGs = u177

    return perf
end

function u30:_refuse(a2) -- Line: 666
    self:_alert("NO LAND: " .. a2, "caution")
    warn("[Autoland] refused -- " .. a2)

    return false, a2
end

function u30:Engage() -- Line: 672; upvalues: units (val)
    local _ctx = self._ctx

    if not _ctx then
        return self:_refuse("NO DATA")
    end

    local d = self.d
    local k = self.k
    local spm = self.spm

    if _ctx.grounded then
        return self:_refuse("ON GROUND")
    end

    local controlSurfaces = d.controlSurfaces

    if controlSurfaces
        and controlSurfaces._yoke
        and controlSurfaces._yoke.IsEnabled
        and controlSurfaces._yoke:IsEnabled() then
        return self:_refuse("YOKE MODE")
    end

    if self.config.MOUSE_AIM_ENABLED == false then
        return self:_refuse("AIM DISABLED")
    end

    local v1 = nil
    local v2 = nil

    if d.ils and d.ils.GetApproach then
        local Approach, Approach_2 = d.ils:GetApproach()
        v1 = Approach
        v2 = Approach_2
    end

    if v1 and v2 then
        local LookVector, LookVector_2, Magnitude, Magnitude_2, engine, landingGear, v3, v4, v5, v6, v7, v8, v9, vel,
            wings

        if not v1.part then
            v8 = v2.cf:PointToObjectSpace(_ctx.cf.Position)

            if not (v8.Z <= 0) and not (v1.range < v8.Z) then
                if (math.deg((math.atan2(math.abs(v8.X), v8.Z + v1.length))))
                    > 35 then
                    return self:_refuse("OUTSIDE LOC")
                end

                vel = _ctx.vel
                v7 = Vector3.new(vel.X, 0, vel.Z)
                Magnitude = v7.Magnitude
                v8 = Magnitude > 0.0001 and v7 / Magnitude or nil

                if not v8 then
                    LookVector = _ctx.cf.LookVector
                    v3 = Vector3.new(LookVector.X, 0, LookVector.Z)
                    Magnitude_2 = v3.Magnitude
                    v8 = Magnitude_2 > 0.0001 and v3 / Magnitude_2 or nil
                end

                v6 = math.atan2(v8.X, -v8.Z)
                LookVector_2 = v2.cf.LookVector
                v6 = v6 - (math.atan2(LookVector_2.X, -LookVector_2.Z)) + 3.141592653589793

                if (math.deg((math.abs(v6 % 6.283185307179586 - 3.141592653589793)))) > 90 then
                    return self:_refuse("NOT ALIGNED")
                end

                engine = d.engine

                if engine then
                    if not engine:IsRunning() then
                        return self:_refuse("ENGINE OFF")
                    end

                    if engine:GetLiveEngineCount() == 0 then
                        return self:_refuse("NO ENGINE")
                    end
                end

                landingGear = d.landingGear

                if landingGear and landingGear.IsGearFailed and landingGear:IsGearFailed() then
                    return self:_refuse("GEAR FAIL")
                end

                wings = d.wings

                if wings and wings.IsSideDestroyed then
                    if not wings:IsSideDestroyed("left") and not wings:IsSideDestroyed("right") then
                        if _ctx.staticMargin
                            and 0 < (_ctx.designMargin or 0)
                            and _ctx.staticMargin < 0 then
                            return self:_refuse("CG AFT LIMIT")
                        end

                        v9 = self:_performance(_ctx, v1, v2)

                        if not v9.vs0 then
                            return self:_refuse("NO VS")
                        end

                        if k.TAILWIND_MAX_KT < v9.tw then
                            return self:_refuse((("TAILWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.tw / 1.94384)) + 0.5), math.floor((units.convert("wind", k.TAILWIND_MAX_KT / 1.94384)) + 0.5), (string.upper((units.sym("wind")))))))
                        end

                        if v9.xwLimit < v9.xwCheck then
                            return self:_refuse((("XWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.xwCheck / 1.94384)) + 0.5), math.floor((units.convert("wind", v9.xwLimit / 1.94384))), (string.upper((units.sym("wind")))))))
                        end

                        if k.STAB_SINK_FPM < v9.sinkFpm then
                            return self:_refuse((("G/S %.1f DEG TOO STEEP"):format(v1.gsDeg)))
                        end

                        if v9.plan.short then
                            self:_say("SHORT FIELD  VREF %.2f Vs  TCH %.1f m  firm flare  max braking", v9.plan.vrefF, v9.plan.tch)
                        end

                        if v9.ldaM < v9.ldM then
                            self:_say("CAUTION RWY %dM < LD %dM -- max braking", math.floor(v9.ldaM), (math.floor(v9.ldM)))
                            warn(("[Autoland] caution -- RWY %dM < LD %dM"):format(math.floor(v9.ldaM), (math.floor(v9.ldM))))
                        end

                        v8 = self:_rigGeometry(_ctx)

                        if v1.halfWidth < v8.halfTrack + 1.5 * spm then
                            self:_say("CAUTION RWY NARROW  %.0f m wide, track %.1f m", 2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm)
                            warn(("[Autoland] caution -- RWY NARROW %.0f m, track %.1f m"):format(2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm))
                        end

                        if not v8.hasBrakes then
                            self:_say("no wheel brakes on this rig -- rollout on drag alone")
                        end

                        self._gateLatchM = nil
                        v3, v4, v5 = self:_chooseGate(_ctx, v1, v2, v9, v8)

                        if not v3 then
                            if v5 ~= "config" then
                                if v5 == "high" and self:_canOrbit(_ctx, v1, v2, v8) then
                                    self._gateLatchM = (self:_nominalGateM(v1))
                                    self._plan = v9.plan
                                    self.rw = v1
                                    self.e = v2
                                    self._spdTgt = nil
                                    self._gsDotsPrev = nil
                                    self.phase = "ARMED"
                                    self._t0 = self._now or 0
                                    self._gearCmdDone = false
                                    self._flapT = (-1 / 0)
                                    self._stabBadT = 0
                                    self._atOurs = false
                                    self._noGA = false
                                    self._ga = nil
                                    self._rollout = nil
                                    self._flare = nil
                                    self._vappNow = v9.vapp
                                    self.status.alert = nil

                                    self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                                    if true then
                                        self:_enterSetup(v4)
                                    end

                                    return true
                                end

                                return self:_refuse(v4)
                            else
                                v3 = math.min(k.STAB_GATE_MIN_M, (self:_nominalGateM(v1)))
                            end
                        end

                        self._gateLatchM = v3
                        self._plan = v9.plan
                        self.rw = v1
                        self.e = v2
                        self._spdTgt = nil
                        self._gsDotsPrev = nil
                        self.phase = "ARMED"
                        self._t0 = self._now or 0
                        self._gearCmdDone = false
                        self._flapT = (-1 / 0)
                        self._stabBadT = 0
                        self._atOurs = false
                        self._noGA = false
                        self._ga = nil
                        self._rollout = nil
                        self._flare = nil
                        self._vappNow = v9.vapp
                        self.status.alert = nil

                        self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                        if false then
                            self:_enterSetup(v4)
                        end

                        return true
                    end

                    return self:_refuse("WING DAMAGE")
                end

                if _ctx.staticMargin
                    and 0 < (_ctx.designMargin or 0)
                    and _ctx.staticMargin < 0 then
                    return self:_refuse("CG AFT LIMIT")
                end

                v9 = self:_performance(_ctx, v1, v2)

                if not v9.vs0 then
                    return self:_refuse("NO VS")
                end

                if k.TAILWIND_MAX_KT < v9.tw then
                    return self:_refuse((("TAILWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.tw / 1.94384)) + 0.5), math.floor((units.convert("wind", k.TAILWIND_MAX_KT / 1.94384)) + 0.5), (string.upper((units.sym("wind")))))))
                end

                if v9.xwLimit < v9.xwCheck then
                    return self:_refuse((("XWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.xwCheck / 1.94384)) + 0.5), math.floor((units.convert("wind", v9.xwLimit / 1.94384))), (string.upper((units.sym("wind")))))))
                end

                if k.STAB_SINK_FPM < v9.sinkFpm then
                    return self:_refuse((("G/S %.1f DEG TOO STEEP"):format(v1.gsDeg)))
                end

                if v9.plan.short then
                    self:_say("SHORT FIELD  VREF %.2f Vs  TCH %.1f m  firm flare  max braking", v9.plan.vrefF, v9.plan.tch)
                end

                if v9.ldaM < v9.ldM then
                    self:_say("CAUTION RWY %dM < LD %dM -- max braking", math.floor(v9.ldaM), (math.floor(v9.ldM)))
                    warn(("[Autoland] caution -- RWY %dM < LD %dM"):format(math.floor(v9.ldaM), (math.floor(v9.ldM))))
                end

                v8 = self:_rigGeometry(_ctx)

                if v1.halfWidth < v8.halfTrack + 1.5 * spm then
                    self:_say("CAUTION RWY NARROW  %.0f m wide, track %.1f m", 2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm)
                    warn(("[Autoland] caution -- RWY NARROW %.0f m, track %.1f m"):format(2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm))
                end

                if not v8.hasBrakes then
                    self:_say("no wheel brakes on this rig -- rollout on drag alone")
                end

                self._gateLatchM = nil
                v3, v4, v5 = self:_chooseGate(_ctx, v1, v2, v9, v8)

                if not v3 then
                    if v5 ~= "config" then
                        if v5 == "high" and self:_canOrbit(_ctx, v1, v2, v8) then
                            self._gateLatchM = (self:_nominalGateM(v1))
                            self._plan = v9.plan
                            self.rw = v1
                            self.e = v2
                            self._spdTgt = nil
                            self._gsDotsPrev = nil
                            self.phase = "ARMED"
                            self._t0 = self._now or 0
                            self._gearCmdDone = false
                            self._flapT = (-1 / 0)
                            self._stabBadT = 0
                            self._atOurs = false
                            self._noGA = false
                            self._ga = nil
                            self._rollout = nil
                            self._flare = nil
                            self._vappNow = v9.vapp
                            self.status.alert = nil

                            self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                            if true then
                                self:_enterSetup(v4)
                            end

                            return true
                        end

                        return self:_refuse(v4)
                    else
                        v3 = math.min(k.STAB_GATE_MIN_M, (self:_nominalGateM(v1)))
                    end
                end

                self._gateLatchM = v3
                self._plan = v9.plan
                self.rw = v1
                self.e = v2
                self._spdTgt = nil
                self._gsDotsPrev = nil
                self.phase = "ARMED"
                self._t0 = self._now or 0
                self._gearCmdDone = false
                self._flapT = (-1 / 0)
                self._stabBadT = 0
                self._atOurs = false
                self._noGA = false
                self._ga = nil
                self._rollout = nil
                self._flare = nil
                self._vappNow = v9.vapp
                self.status.alert = nil

                self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                if false then
                    self:_enterSetup(v4)
                end

                return true
            end

            return self:_refuse("OUT OF RANGE")
        end

        if v1.part.Parent ~= nil and v1.part:GetAttribute("active") ~= false then
            v8 = v2.cf:PointToObjectSpace(_ctx.cf.Position)

            if not (v8.Z <= 0) and not (v1.range < v8.Z) then
                if (math.deg((math.atan2(math.abs(v8.X), v8.Z + v1.length))))
                    > 35 then
                    return self:_refuse("OUTSIDE LOC")
                end

                vel = _ctx.vel
                v7 = Vector3.new(vel.X, 0, vel.Z)
                Magnitude = v7.Magnitude
                v8 = Magnitude > 0.0001 and v7 / Magnitude or nil

                if not v8 then
                    LookVector = _ctx.cf.LookVector
                    v3 = Vector3.new(LookVector.X, 0, LookVector.Z)
                    Magnitude_2 = v3.Magnitude
                    v8 = Magnitude_2 > 0.0001 and v3 / Magnitude_2 or nil
                end

                v6 = math.atan2(v8.X, -v8.Z)
                LookVector_2 = v2.cf.LookVector
                v6 = v6 - (math.atan2(LookVector_2.X, -LookVector_2.Z)) + 3.141592653589793

                if (math.deg((math.abs(v6 % 6.283185307179586 - 3.141592653589793)))) > 90 then
                    return self:_refuse("NOT ALIGNED")
                end

                engine = d.engine

                if engine then
                    if not engine:IsRunning() then
                        return self:_refuse("ENGINE OFF")
                    end

                    if engine:GetLiveEngineCount() == 0 then
                        return self:_refuse("NO ENGINE")
                    end
                end

                landingGear = d.landingGear

                if landingGear and landingGear.IsGearFailed and landingGear:IsGearFailed() then
                    return self:_refuse("GEAR FAIL")
                end

                wings = d.wings

                if wings and wings.IsSideDestroyed then
                    if not wings:IsSideDestroyed("left") and not wings:IsSideDestroyed("right") then
                        if _ctx.staticMargin
                            and 0 < (_ctx.designMargin or 0)
                            and _ctx.staticMargin < 0 then
                            return self:_refuse("CG AFT LIMIT")
                        end

                        v9 = self:_performance(_ctx, v1, v2)

                        if not v9.vs0 then
                            return self:_refuse("NO VS")
                        end

                        if k.TAILWIND_MAX_KT < v9.tw then
                            return self:_refuse((("TAILWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.tw / 1.94384)) + 0.5), math.floor((units.convert("wind", k.TAILWIND_MAX_KT / 1.94384)) + 0.5), (string.upper((units.sym("wind")))))))
                        end

                        if v9.xwLimit < v9.xwCheck then
                            return self:_refuse((("XWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.xwCheck / 1.94384)) + 0.5), math.floor((units.convert("wind", v9.xwLimit / 1.94384))), (string.upper((units.sym("wind")))))))
                        end

                        if k.STAB_SINK_FPM < v9.sinkFpm then
                            return self:_refuse((("G/S %.1f DEG TOO STEEP"):format(v1.gsDeg)))
                        end

                        if v9.plan.short then
                            self:_say("SHORT FIELD  VREF %.2f Vs  TCH %.1f m  firm flare  max braking", v9.plan.vrefF, v9.plan.tch)
                        end

                        if v9.ldaM < v9.ldM then
                            self:_say("CAUTION RWY %dM < LD %dM -- max braking", math.floor(v9.ldaM), (math.floor(v9.ldM)))
                            warn(("[Autoland] caution -- RWY %dM < LD %dM"):format(math.floor(v9.ldaM), (math.floor(v9.ldM))))
                        end

                        v8 = self:_rigGeometry(_ctx)

                        if v1.halfWidth < v8.halfTrack + 1.5 * spm then
                            self:_say("CAUTION RWY NARROW  %.0f m wide, track %.1f m", 2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm)
                            warn(("[Autoland] caution -- RWY NARROW %.0f m, track %.1f m"):format(2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm))
                        end

                        if not v8.hasBrakes then
                            self:_say("no wheel brakes on this rig -- rollout on drag alone")
                        end

                        self._gateLatchM = nil
                        v3, v4, v5 = self:_chooseGate(_ctx, v1, v2, v9, v8)

                        if not v3 then
                            if v5 ~= "config" then
                                if v5 == "high" and self:_canOrbit(_ctx, v1, v2, v8) then
                                    self._gateLatchM = (self:_nominalGateM(v1))
                                    self._plan = v9.plan
                                    self.rw = v1
                                    self.e = v2
                                    self._spdTgt = nil
                                    self._gsDotsPrev = nil
                                    self.phase = "ARMED"
                                    self._t0 = self._now or 0
                                    self._gearCmdDone = false
                                    self._flapT = (-1 / 0)
                                    self._stabBadT = 0
                                    self._atOurs = false
                                    self._noGA = false
                                    self._ga = nil
                                    self._rollout = nil
                                    self._flare = nil
                                    self._vappNow = v9.vapp
                                    self.status.alert = nil

                                    self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                                    if true then
                                        self:_enterSetup(v4)
                                    end

                                    return true
                                end

                                return self:_refuse(v4)
                            else
                                v3 = math.min(k.STAB_GATE_MIN_M, (self:_nominalGateM(v1)))
                            end
                        end

                        self._gateLatchM = v3
                        self._plan = v9.plan
                        self.rw = v1
                        self.e = v2
                        self._spdTgt = nil
                        self._gsDotsPrev = nil
                        self.phase = "ARMED"
                        self._t0 = self._now or 0
                        self._gearCmdDone = false
                        self._flapT = (-1 / 0)
                        self._stabBadT = 0
                        self._atOurs = false
                        self._noGA = false
                        self._ga = nil
                        self._rollout = nil
                        self._flare = nil
                        self._vappNow = v9.vapp
                        self.status.alert = nil

                        self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                        if false then
                            self:_enterSetup(v4)
                        end

                        return true
                    end

                    return self:_refuse("WING DAMAGE")
                end

                if _ctx.staticMargin
                    and 0 < (_ctx.designMargin or 0)
                    and _ctx.staticMargin < 0 then
                    return self:_refuse("CG AFT LIMIT")
                end

                v9 = self:_performance(_ctx, v1, v2)

                if not v9.vs0 then
                    return self:_refuse("NO VS")
                end

                if k.TAILWIND_MAX_KT < v9.tw then
                    return self:_refuse((("TAILWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.tw / 1.94384)) + 0.5), math.floor((units.convert("wind", k.TAILWIND_MAX_KT / 1.94384)) + 0.5), (string.upper((units.sym("wind")))))))
                end

                if v9.xwLimit < v9.xwCheck then
                    return self:_refuse((("XWIND %d>%d %s"):format(math.floor((units.convert("wind", v9.xwCheck / 1.94384)) + 0.5), math.floor((units.convert("wind", v9.xwLimit / 1.94384))), (string.upper((units.sym("wind")))))))
                end

                if k.STAB_SINK_FPM < v9.sinkFpm then
                    return self:_refuse((("G/S %.1f DEG TOO STEEP"):format(v1.gsDeg)))
                end

                if v9.plan.short then
                    self:_say("SHORT FIELD  VREF %.2f Vs  TCH %.1f m  firm flare  max braking", v9.plan.vrefF, v9.plan.tch)
                end

                if v9.ldaM < v9.ldM then
                    self:_say("CAUTION RWY %dM < LD %dM -- max braking", math.floor(v9.ldaM), (math.floor(v9.ldM)))
                    warn(("[Autoland] caution -- RWY %dM < LD %dM"):format(math.floor(v9.ldaM), (math.floor(v9.ldM))))
                end

                v8 = self:_rigGeometry(_ctx)

                if v1.halfWidth < v8.halfTrack + 1.5 * spm then
                    self:_say("CAUTION RWY NARROW  %.0f m wide, track %.1f m", 2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm)
                    warn(("[Autoland] caution -- RWY NARROW %.0f m, track %.1f m"):format(2 * v1.halfWidth / spm, 2 * v8.halfTrack / spm))
                end

                if not v8.hasBrakes then
                    self:_say("no wheel brakes on this rig -- rollout on drag alone")
                end

                self._gateLatchM = nil
                v3, v4, v5 = self:_chooseGate(_ctx, v1, v2, v9, v8)

                if not v3 then
                    if v5 ~= "config" then
                        if v5 == "high" and self:_canOrbit(_ctx, v1, v2, v8) then
                            self._gateLatchM = (self:_nominalGateM(v1))
                            self._plan = v9.plan
                            self.rw = v1
                            self.e = v2
                            self._spdTgt = nil
                            self._gsDotsPrev = nil
                            self.phase = "ARMED"
                            self._t0 = self._now or 0
                            self._gearCmdDone = false
                            self._flapT = (-1 / 0)
                            self._stabBadT = 0
                            self._atOurs = false
                            self._noGA = false
                            self._ga = nil
                            self._rollout = nil
                            self._flare = nil
                            self._vappNow = v9.vapp
                            self.status.alert = nil

                            self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                            if true then
                                self:_enterSetup(v4)
                            end

                            return true
                        end

                        return self:_refuse(v4)
                    else
                        v3 = math.min(k.STAB_GATE_MIN_M, (self:_nominalGateM(v1)))
                    end
                end

                self._gateLatchM = v3
                self._plan = v9.plan
                self.rw = v1
                self.e = v2
                self._spdTgt = nil
                self._gsDotsPrev = nil
                self.phase = "ARMED"
                self._t0 = self._now or 0
                self._gearCmdDone = false
                self._flapT = (-1 / 0)
                self._stabBadT = 0
                self._atOurs = false
                self._noGA = false
                self._ga = nil
                self._rollout = nil
                self._flare = nil
                self._vappNow = v9.vapp
                self.status.alert = nil

                self:_say("ARMED  RWY %s%s  VREF %d  VAPP %d (hw %+d gust %d)  X/W %d/%d  T/W %d/%d  LD %d/%d m (%s mu %.2f, sigma %.3f)  CG x%.3f  flare %.1f m  gate %.0f m", v2.number, v2.side or "", math.floor(v9.vref + 0.5), math.floor(v9.vapp + 0.5), math.floor(v9.hw + 0.5), math.floor(v9.gust + 0.5), math.floor(v9.xwCheck + 0.5), math.floor(v9.xwLimit), math.floor(v9.tw + 0.5), k.TAILWIND_MAX_KT, math.floor(v9.ldM), math.floor(v9.ldaM), self._surfName or "?", self._mu or 0, v9.sigma, self._cgFac or 1, v9.flareM, v3)

                if false then
                    self:_enterSetup(v4)
                end

                return true
            end

            return self:_refuse("OUT OF RANGE")
        end

        return self:_refuse("RWY CLOSED")
    end

    return self:_refuse("NO ILS")
end

function u30:_canOrbit(a2, a3, a4, a5) -- Line: 797
    local v1 = self:_approachGeometry(a2, a3, a4)
    local v2 = (math.min(self:_gearHeight(a2, a5), v1.hGearRwy)) / self.spm
    local v3 = false

    if self.k.SETUP_MIN_M < v2 then
        v3 = self.k.SETUP_MIN_DIST_M < v1.dist / self.spm
    end

    return v3
end

function u30:_takeControls() -- Line: 804
    local _ctx = self._ctx
    self._thetaCmd = math.asin((math.clamp(_ctx.cf.LookVector.Y, -1, 1)))
    self._gI = 0
    self._pedalI = 0
    local autopilot = self.d.autopilot

    if autopilot then
        if not autopilot:IsEngaged() then
            autopilot:Engage(_ctx.ias, _ctx.throttle, "autoland")
        end

        self._atOurs = true
    end
end

function u30:_enterSetup(a2) -- Line: 818
    local _ag = self._ag
    self.phase = "SETUP"
    local v1 = {turned = 0, t0 = self._now or 0}
    v1.dir = if not (0 <= (_ag and _ag.lat or 0)) then -1 else 1
    self._setup = v1

    self:_takeControls()
    self:_alert("SETUP ORBIT: " .. a2, "info")
    self:_say("SETUP ORBIT (%s) -- descending turn to lose height", a2)
end

function u30:_enterLoc(a2) -- Line: 827
    self.phase = "LOC"
    self._softBad = nil
    self._altHoldM = a2.hGearRwy / self.spm

    self:_takeControls()
end

function u30:Disengage(a2, a3) -- Line: 835
    if self.phase == "OFF" then
        return
    end

    local v1 = self:OwnsControls()
    local phase = self.phase
    self.phase = "OFF"
    self.rw = nil
    self.e = nil
    self._gateLatchM = nil
    self._plan = nil
    self._aimCF = nil

    if v1 then
        self._handback = true
    end

    self:_writePedal(0)
    self:_setBrake(0)

    for k in pairs(self.cmd) do
        if k == "flapStep" then
            self.cmd[k] = 0
        elseif k ~= "gearDown" then
            self.cmd[k] = false
        else
            self.cmd[k] = nil
        end
    end

    local autopilot = self.d.autopilot

    if autopilot and autopilot.SetLeverOverride then
        autopilot:SetLeverOverride(nil)

        if phase == "FLARE" then
            if autopilot:IsEngaged() then
                autopilot:Disengage("autoland off")
            end
        elseif phase == "ROLLOUT" and autopilot:IsEngaged() then
            autopilot:Disengage("autoland off")
        end
    end

    if a3 == "warn" then
        self:_alert("AUTOLAND DISC: " .. a2, "warning")
        warn("[Autoland] DISCONNECT -- " .. a2)

        return
    end

    if a3 == "landed" then
        self:_alert("LANDED", "info")
        self:_say("LANDED -- %s", a2 or "")

        return
    end

    self:_alert("AUTOLAND OFF" .. (a2 and ": " .. a2 or ""), "info")
    self:_say("OFF (%s)", a2 or "")
end

function u30:_goAround(a2) -- Line: 871
    if self._noGA then
        if not self._noGAWarned then
            self._noGAWarned = true
            self:_alert("NO GA: " .. a2, "warning")
            warn("[Autoland] " .. a2 .. " -- no thrust for a go-around, continuing")
        end

        return
    end

    local _ctx = self._ctx
    self.phase = "GA"
    self._ga = {
        gearUp = false,
        flapUp = false,
        t0 = self._now or 0,
        hStart = self._hGearM or 0,
        reason = a2,
        theta = self._thetaCmd,
    }
    local cmd = self.cmd
    local cmd_2 = self.cmd
    local cmd_3 = self.cmd
    cmd.groundSpoilers = false
    cmd_2.reverse = false
    cmd_3.idle = false
    self.cmd.stowSpeedbrake = true
    local autopilot = self.d.autopilot

    if autopilot then
        if not autopilot:IsEngaged() and _ctx then
            autopilot:Engage(_ctx.ias, _ctx.throttle, "go-around")

            self._atOurs = true
        end

        autopilot:SetLeverOverride((1 / 0), "TOGA")
    end

    self:_alert("GO AROUND: " .. a2, "warning")
    warn("[Autoland] GO AROUND -- " .. a2)
end

function u30:_setBrake(a2) -- Line: 906
    local landingGear = self.d.landingGear

    if not landingGear then
        return
    end

    local v1 = math.clamp(a2 or 0, 0, 1)

    if landingGear.SetAutoBrake then
        landingGear:SetAutoBrake(v1 > 0.001 and v1 or nil)
        return
    end

    if not (v1 > 0.001) then
        if self._brakeHack then
            self._brakeHack = false
            landingGear._parkingBrake = self._parkWas
            shared.brakeStrength = 1
        end

        return
    end

    if not self._brakeHack then
        self._brakeHack = true
        self._parkWas = landingGear._parkingBrake == true
    end

    landingGear._parkingBrake = true
    shared.brakeStrength = v1
end

function u30:_nominalGateM(a2) -- Line: 931
    return (math.min(self.k.STAB_GATE_M, 0.5 * (a2.range / self.spm * (math.tan((math.rad(a2.gsDeg)))) + self:_getPlan().tch)))
end

function u30:_getPlan() -- Line: 938
    local _plan = self._plan or self.perf and self.perf.plan

    if _plan then
        return _plan
    end

    local k = self.k
    local _normalPlan = self._normalPlan
        or {
            short = false,
            tch = k.SCREEN_HEIGHT_M,
            tau = k.FLARE_TAU_S,
            sTd = k.FLARE_TD_SINK_MS,
            hMin = k.FLARE_MIN_M,
        }
    self._normalPlan = _normalPlan

    return self._normalPlan
end

function u30:_gateM(a2) -- Line: 948
    return self._gateLatchM or self:_nominalGateM(a2)
end

function u30:_chooseGate(a2, a3, a4, a5, a6) -- Line: 955; upvalues: units (val)
    local v1, v2
    local k = self.k
    local spm = self.spm
    local v3 = self:_approachGeometry(a2, a3, a4)
    local v4 = Vector3.new(a2.vel.X, 0, a2.vel.Z).Magnitude / spm
    local v5 = math.min(self:_gearHeight(a2, a6), v3.hGearRwy) / spm
    local v6 = (v3.hGearRwy - v3.hPath) / spm
    local v7 = self:_landingFlap()
    local v8 = a2.flapTarget or 0
    local v9 = 0

    for i, v in ipairs(self:_detents()) do
        if v8 + 0.001 < v and v <= v7 + 0.001 then
            v9 = v9 + 1
        end
    end

    _, v1 = self:_configured(a2)
    local v10 = a2.ias or 0
    v8 = math.max(a5.vapp - k.STAB_SPD_LO_KT - v10, v10 - (a5.vapp + k.STAB_SPD_HI_KT), 0)
    local v11 = v9 > 0 and (v9 + 1) * k.FLAP_SETTLE_S or 0
    v10 = math.max(v11, if not v1 then k.GEAR_TRANSIT_S else 0, v8 / 2)
    v1 = v5 - a5.sinkFpm / 196.850394 * v10
    v8 = false

    if (math.abs(v3.locDots)) <= 0.8 * k.STAB_LOC_DOTS then
        v8 = (math.abs(v3.gsDots)) <= 0.8 * k.STAB_GS_DOTS
    end

    v7 = self:_nominalGateM(a3)
    v9 = math.min(k.STAB_GATE_MIN_M, v7)
    local v12 = v7
    local v13, v14 = a3, self

    while v9 - 1e-06 <= v12 do
        v7 = true

        if not (v10 <= 0) then
            v7 = v12 <= v1
        end

        v2 = true

        if not (v6 <= 0) then
            v2 = v6 <= v14:_highCapacity(v13, v3, v4, v12)
        end

        v11 = true

        if not (v12 <= v5) then
            v11 = v8
        end

        if v7 and v2 and v11 then
            return v12
        end

        v12 = v12 - 5
    end

    if v6 > 0 and v14:_highCapacity(v13, v3, v4, v9) < v6 then
        return nil, "TOO HIGH " .. string.upper(units.fmt("alt", v6)), "high"
    end

    if not (v9 <= v5) and not v8 then
        return nil, "TOO LOW: OFF BEAM", "beam"
    end

    return nil, (("TOO LOW TO CONFIG (%.0f S)"):format(v10)), "config"
end

function u30:_approachGeometry(a2, a3, a4) -- Line: 993
    local _ag = self._ag or {}
    self._ag = _ag
    local spm = self.spm
    local v1 = self:_rigGeometry(a2)
    local v2 = a4.cf:PointToObjectSpace(a2.cf.Position)
    local v3 = math.tan((math.rad(a3.gsDeg)))
    local v4 = (1 / 0)

    for i, v in ipairs(v1.wheels) do
        v4 = math.min(v4, (a2.cf:PointToWorldSpace(v)).Y)
    end

    v4 = v2.Y - (v4 < (1 / 0) and a2.cf.Position.Y - v4 or 0)
    v1 = self:_getPlan().tch * spm / v3
    _ag.dist = v2.Z
    _ag.along = -v2.Z
    _ag.lat = v2.X
    _ag.hGearRwy = v4
    _ag.hPath = (v2.Z + v1) * v3
    _ag.gsDots = math.clamp(((math.atan2(math.max(v4, 0), (math.max(v2.Z + v1, 1)))) - (math.rad(a3.gsDeg))) / math.rad(a3.gsFull), -3, 3)
    _ag.locDots = math.clamp((math.deg((math.atan2(v2.X, (math.max(v2.Z + a3.length, 1)))))) / a3.locFull, -3, 3)
    _ag.tanGs = v3

    return _ag
end

function u30:_flapAlphaPerUnit() -- Line: 1022
    if self._kFlap then
        return self._kFlap
    end

    local wings = self.d.wings
    local v1 = wings and wings._flapK and wings:_flapK() or 1
    self._kFlap = (self.config.FLAPS_LIFT_BONUS or 0.45) * v1
        / math.max(wings and wings.liftSlope or 6.283185307179586, 0.5)
        * self.k.FLAP_FF_GAIN

    return self._kFlap
end

function u30:_pathGamma(a2, a3, a4) -- Line: 1034
    local k = self.k
    return (math.max(-(math.atan(a2.tanGs)) - (math.clamp(math.atan(a4 / k.GS_CONVERGE_M), -math.rad(k.GS_MAX_DEV_DEG), (math.rad(k.GS_MAX_DEV_DEG)))), -(math.atan2(k.GS_SINK_FRAC * k.STAB_SINK_FPM / 196.850394, (math.max(a3, 5))))))
end

function u30:_highCapacity(a2, a3, a4, a5) -- Line: 1047
    local k = self.k
    local spm = self.spm
    local v1 = a5 or self:_gateM(a2)
    local v2 = math.atan(a3.tanGs)
    local v3 = k.GS_SINK_FRAC * k.STAB_SINK_FPM / 196.850394
    v3 = math.max((math.tan((math.min(v2 + math.rad(k.GS_MAX_DEV_DEG), (math.atan2(v3, (math.max(a4, 5)))))))) - a3.tanGs, 0)
    local v4 = self:_getPlan().tch / a3.tanGs
    v2 = v1 / a3.tanGs - v4
    local v5 = math.max(a3.dist / spm - v2, 0)
    local v6 = v2 + v4
    local gsFull = self.rw and self.rw.gsFull or a2.gsFull
    local v7 = v6 * math.tan((math.rad(gsFull))) * k.STAB_GS_DOTS * 0.8

    return v5 * v3 + v7
end

function u30:_configured(a2) -- Line: 1065
    local landingGear = self.d.landingGear
    local gearDown = a2.gearDown

    if not landingGear then
        if landingGear and landingGear.GetDeployFraction then
            gearDown = gearDown and 0.99 <= (landingGear:GetDeployFraction() or 1)
        end
    elseif landingGear.GetGearTransit then
        local GearTransit, GearTransit_2 = landingGear:GetGearTransit()
        local v1 = gearDown

        if v1 then
            v1 = false

            if GearTransit == "down" then
                v1 = 0.99 <= (GearTransit_2 or 1)
            end
        end

        gearDown = v1
    elseif landingGear and landingGear.GetDeployFraction then
        gearDown = gearDown and 0.99 <= (landingGear:GetDeployFraction() or 1)
    end

    local v2 = a2.flapNow or 0
    local v3 = self:_landingFlap() - 0.02 <= v2

    return gearDown and v3, gearDown, v3
end

function u30.Update(a1, a2, a3) -- Line: 1086; upvalues: units (val), FlightMode (val)
    local Approach, Approach_2, LookVector, LookVector_2, STICK_DISC, _alphaF, _driftF, _flare, _flare_2, _gsDotsPrev,
        _rollout, _setup, _vappNow, _vappNow_2, _vsF, autopilot, autopilot_2, cf, cmd, controlSurfaces, decelMax, e,
        engine, engines, k, liveEngines, locHeading, perf, phase, rw, sink, spm, status, u42, u534, u595, v1, v2, v3,
        v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26,
        v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, vapp, vel
    local dispatch = 0

    while true do
        if dispatch < 222 then
            if dispatch < 111 then
                if dispatch < 55 then
                    if dispatch < 27 then
                        if dispatch < 13 then
                            if dispatch < 6 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        debug.profilebegin("Plane.Autoland:Update")

                                        a1._ctx = a3
                                        dispatch = if not (a2 <= 0) then 2 else 1
                                    elseif dispatch < 2 then
                                        debug.profileend()
                                        return
                                    else
                                        a1._now = (a1._now or 0) + a2
                                        k = a1.k
                                        spm = a1.spm
                                        status = a1.status
                                        dispatch = if not status.alert then 6 else 3
                                    end
                                elseif dispatch < 4 then
                                    dispatch = if not a1._alertT then 6 else 4
                                elseif dispatch < 5 then
                                    dispatch = if not (k.ALERT_S < a1._now - a1._alertT) then
                                        6
                                    else
                                        5
                                else
                                    status.alert = nil
                                    status.alertLevel = nil
                                    dispatch = 6
                                end
                            elseif dispatch < 9 then
                                if dispatch < 7 then
                                    cmd = a1.cmd
                                    cmd.armSpoilers = false
                                    cmd.stowSpeedbrake = false
                                    cmd.groundSpoilers = false
                                    cmd.speedbrake = false
                                    cmd.reverse = false
                                    cmd.idle = false
                                    cf = a3.cf
                                    vel = a3.vel
                                    LookVector = cf.LookVector
                                    v1 = Vector3.new(vel.X, 0, vel.Z)
                                    u42 = v1.Magnitude / spm
                                    dispatch = if not (1 < vel.Magnitude) then 8 else 7
                                elseif dispatch < 8 then
                                    v2 = math.asin((math.clamp(vel.Y / vel.Magnitude, -1, 1)))
                                    dispatch = if v2 then 9 else 8
                                else
                                    v2 = 0
                                    dispatch = 9
                                end
                            elseif dispatch < 11 then
                                if dispatch < 10 then
                                    v3 = math.asin((math.clamp(LookVector.Y, -1, 1)))
                                    v4 = math.atan2(LookVector.X, -LookVector.Z)
                                    dispatch = if a3.grounded then 12 else 10
                                else
                                    dispatch = if not (10 < vel.Magnitude) then 12 else 11
                                end
                            elseif dispatch < 12 then
                                _alphaF = a1._alphaF
                                a1._alphaF = _alphaF
                                    + (v3 - v2 + (a1:_flapAlphaPerUnit()) * (a3.flapNow or 0)
                                        - _alphaF)
                                        * (1
                                            - math.exp(-a2 / (math.max(k.ALPHA_TAU_S, 0.001))))
                                dispatch = 12
                            else
                                dispatch = if not (u42 > 5) then 14 else 13
                            end
                        elseif dispatch < 20 then
                            if dispatch < 16 then
                                if dispatch < 14 then
                                    _driftF = a1._driftF
                                    a1._driftF = _driftF
                                        + ((v4 - math.atan2(v1.X, -v1.Z)
                                            + 3.141592653589793)
                                            % 6.283185307179586
                                            - 3.141592653589793
                                            - _driftF)
                                            * (1
                                                - math.exp(-a2 / (math.max(k.DRIFT_TAU_S, 0.001))))
                                    dispatch = 14
                                elseif dispatch < 15 then
                                    _vsF = a1._vsF
                                    dispatch = if _vsF then 16 else 15
                                else
                                    _vsF = vel.Y / spm
                                    dispatch = 16
                                end
                            elseif dispatch < 18 then
                                if dispatch < 17 then
                                    a1._vsF = _vsF
                                        + (vel.Y / spm - _vsF) * (1 - math.exp(-a2 / 1))
                                    rw = a1.rw
                                    e = a1.e
                                    dispatch = if e then 20 else 17
                                else
                                    dispatch = if not a1.d.ils then 20 else 18
                                end
                            elseif dispatch < 19 then
                                dispatch = if not a1.d.ils.GetApproach then 20 else 19
                            else
                                Approach, Approach_2 = a1.d.ils:GetApproach()
                                rw = Approach
                                e = Approach_2
                                dispatch = 20
                            end
                        elseif dispatch < 23 then
                            if dispatch < 21 then
                                dispatch = if not e then 22 else 21
                            elseif dispatch < 22 then
                                v39 = a1:_components(a3.wind or Vector3.new(0, 0, 0), e)
                                a1._hwPeak = math.max(v39, (a1._hwPeak or v39) - k.GUST_DECAY_KT_S * a2)
                                dispatch = 22
                            else
                                dispatch = if a1.phase ~= "OFF" then 24 else 23
                            end
                        elseif not (dispatch < 25) then
                            dispatch = if dispatch < 26 then
                                if not e then 29 else 26
                            else
                                if not rw.part then 37 else 27
                        elseif dispatch < 24 then
                            a1._aimCF = nil
                            a1:_writePedal(0)

                            status.active = false
                            status.phase = "OFF"
                            status.mode = nil
                            status.lat = ""
                            status.vert = ""
                            status.thr = ""
                            status.armed = ""

                            debug.profileend()

                            return
                        else
                            dispatch = if not rw then 29 else 25
                        end
                    elseif dispatch < 41 then
                        if dispatch < 34 then
                            if dispatch < 30 then
                                dispatch = if dispatch < 28 then
                                    if rw.part.Parent == nil then 29 else 28
                                else
                                    if dispatch < 29 then
                                        if rw.part:GetAttribute("active") ~= false then 37 else 29
                                    else
                                        if a1.phase ~= "ROLLOUT" then 31 else 30
                            elseif dispatch < 32 then
                                if dispatch < 31 then
                                    a1:Disengage("RWY LOST", "warn")

                                    dispatch = 35
                                else
                                    dispatch = if a1.phase == "ARMED" then 33 else 32
                                end
                            elseif dispatch < 33 then
                                dispatch = if a1.phase ~= "GA" then 34 else 33
                            else
                                a1:Disengage("RWY LOST", "warn")

                                dispatch = 35
                            end
                        elseif dispatch < 37 then
                            if dispatch < 35 then
                                a1:_goAround("RWY LOST")

                                dispatch = 35
                            else
                                if not (dispatch < 36) then
                                    debug.profileend()
                                    return
                                end

                                dispatch = if a1.phase ~= "OFF" then 37 else 36
                            end
                        elseif dispatch < 39 then
                            if dispatch < 38 then
                                v36 = a1:_rigGeometry(a3)
                                v7 = a1:_approachGeometry(a3, rw, e)
                                v8 = math.min(a1:_gearHeight(a3, v36), v7.hGearRwy) / spm
                                a1._hGearM = v8
                                v9 = a3.ias or 0
                                a1._perfT = (a1._perfT or 0) + a2
                                dispatch = if 0.5 < a1._perfT then 39 else 38
                            else
                                dispatch = if a1.perf then 40 else 39
                            end
                        elseif dispatch < 40 then
                            a1._perfT = 0
                            a1:_performance(a3, rw, e)

                            dispatch = 40
                        else
                            perf = a1.perf
                            dispatch = if not perf.vapp then 46 else 41
                        end
                    elseif dispatch < 48 then
                        if dispatch < 44 then
                            if dispatch < 42 then
                                _vappNow = a1._vappNow
                                dispatch = if _vappNow then 43 else 42
                            elseif dispatch < 43 then
                                _vappNow = perf.vapp
                                dispatch = 43
                            else
                                vapp = perf.vapp
                                _vappNow_2 = a1._vappNow
                                dispatch = if _vappNow_2 then 45 else 44
                            end
                        elseif dispatch < 46 then
                            if dispatch < 45 then
                                _vappNow_2 = perf.vapp
                                dispatch = 45
                            else
                                a1._vappNow = _vappNow + math.clamp(vapp - _vappNow_2, -a2, a2)
                                dispatch = 46
                            end
                        elseif dispatch < 47 then
                            v11 = a1._vappNow or v9
                            engine = a1.d.engine
                            liveEngines = a3.liveEngines
                            dispatch = if liveEngines then 50 else 47
                        else
                            dispatch = if not engine then 49 else 48
                        end
                    elseif dispatch < 51 then
                        if dispatch < 49 then
                            liveEngines = engine:GetLiveEngineCount()
                            dispatch = if liveEngines then 50 else 49
                        elseif dispatch < 50 then
                            liveEngines = 1
                            dispatch = 50
                        else
                            engines = a3.engines
                            dispatch = if engines then 54 else 51
                        end
                    elseif dispatch < 53 then
                        if dispatch < 52 then
                            dispatch = if not engine then 53 else 52
                        else
                            engines = engine:GetEngineCount()
                            dispatch = if engines then 54 else 53
                        end
                    elseif dispatch < 54 then
                        engines = 1
                        dispatch = 54
                    else
                        dispatch = if liveEngines == 0 then 56 else 55
                    end
                elseif dispatch < 83 then
                    if dispatch < 69 then
                        if dispatch < 62 then
                            if dispatch < 58 then
                                if dispatch < 56 then
                                    v14 = false
                                    dispatch = 57
                                elseif dispatch < 57 then
                                    v14 = true
                                    dispatch = 57
                                else
                                    a1._noGA = v14
                                    dispatch = if liveEngines < engines then 59 else 58
                                end
                            elseif dispatch < 60 then
                                v12 = not (dispatch < 59)
                                dispatch = 60
                            elseif dispatch < 61 then
                                dispatch = if not a1:OwnsControls() then 84 else 61
                            else
                                controlSurfaces = a1.d.controlSurfaces
                                STICK_DISC = k.STICK_DISC
                                dispatch = if not controlSurfaces then 70 else 62
                            end
                        elseif dispatch < 65 then
                            dispatch = if dispatch < 63 then
                                if STICK_DISC < math.abs(controlSurfaces._pitchInput or 0) then
                                    65
                                else
                                    63
                            else
                                if dispatch < 64 then
                                    if STICK_DISC < math.abs(controlSurfaces._rollInput or 0) then
                                        65
                                    else
                                        64
                                else
                                    if not (STICK_DISC
                                        < math.abs(controlSurfaces._yawInput or 0)) then
                                        66
                                    else
                                        65
                        elseif not (dispatch < 67) then
                            dispatch = if dispatch < 68 then
                                if not controlSurfaces._yoke.IsEnabled then 70 else 68
                            else
                                if not controlSurfaces._yoke:IsEnabled() then 70 else 69
                        elseif dispatch < 66 then
                            a1:Disengage("STICK", "warn")
                            debug.profileend()

                            return
                        else
                            dispatch = if not controlSurfaces._yoke then 70 else 67
                        end
                    elseif dispatch < 76 then
                        if dispatch < 72 then
                            if dispatch < 70 then
                                a1:Disengage("YOKE", "warn")
                                debug.profileend()

                                return
                            elseif dispatch < 71 then
                                autopilot = a1.d.autopilot
                                v13 = true
                                dispatch = if a1.phase == "SETUP" then 78 else 71
                            else
                                v13 = true
                                dispatch = if a1.phase == "LOC" then 78 else 72
                            end
                        elseif dispatch < 74 then
                            if dispatch < 73 then
                                v13 = true
                                dispatch = if a1.phase == "GS" then 78 else 73
                            else
                                v13 = true
                                dispatch = if a1.phase == "GA" then 78 else 74
                            end
                        elseif dispatch < 75 then
                            v13 = false
                            dispatch = if a1.phase ~= "FLARE" then 78 else 75
                        else
                            _flare = a1._flare
                            dispatch = if not _flare then 77 else 76
                        end
                    elseif not (dispatch < 79) then
                        dispatch = if dispatch < 81 then
                            if dispatch < 80 then
                                if not a1._atOurs then 84 else 80
                            else
                                if not autopilot then 84 else 81
                        else
                            if dispatch < 82 then
                                if autopilot:IsEngaged() then 84 else 82
                            else
                                if a3.grounded then 84 else 83
                    elseif dispatch < 77 then
                        _flare = a1._flare.retard
                        dispatch = 77
                    elseif dispatch < 78 then
                        v13 = not _flare
                        dispatch = 78
                    else
                        dispatch = if not v13 then 84 else 79
                    end
                elseif dispatch < 97 then
                    if dispatch < 90 then
                        if dispatch < 86 then
                            if dispatch < 84 then
                                a1:Disengage("A/THR OFF", "warn")
                                debug.profileend()

                                return
                            elseif dispatch < 85 then
                                phase = a1.phase
                                v15 = nil
                                v16 = nil
                                v17 = nil
                                v18 = math.rad(k.MAX_BANK_DEG)
                                v19 = nil
                                v20 = nil
                                v21 = nil
                                LookVector_2 = e.cf.LookVector
                                u534 = math.atan2(LookVector_2.X, -LookVector_2.Z)
                                v22 = v1:Dot(e.cf.RightVector) / spm
                                u595 = v7.lat / spm
                                dispatch = if a3.grounded == true then 86 else 85
                            else
                                v23 = false
                                dispatch = 87
                            end
                        elseif dispatch < 88 then
                            if dispatch < 87 then
                                v23 = true
                                dispatch = 87
                            else
                                v24 = v36.tipBank * k.WINGTIP_MARGIN
                                v25 = math.clamp(1 - (v8 - 5) / 25, 0, 1)
                                v18 = v18 + (math.min(v24, v18) - v18) * v25

                                function locHeading(a1_2)
                                    -- Line: 1233
                                    -- upvalues: u42 (val), k (val), u595 (val), u534 (val), a1 (val)
                                    local v1 = math.max(u42 * k.LOC_TAU_S, k.LOC_MIN_LOOK_M)
                                    local v2 = math.atan2(-u595, v1)
                                    v1 = math.rad(a1_2 or k.LOC_INTERCEPT_DEG)

                                    return u534 + math.clamp(v2, -v1, v1) + a1._driftF
                                end

                                dispatch = if phase ~= "ARMED" then 106 else 88
                            end
                        elseif dispatch < 89 then
                            a1._aimCF = nil
                            dispatch = if not (u42 > 5) then 90 else 89
                        else
                            v25 = (math.atan2(v1.X, -v1.Z) - u534 + 3.141592653589793)
                                % 6.283185307179586
                                - 3.141592653589793
                            dispatch = if v25 then 91 else 90
                        end
                    elseif dispatch < 93 then
                        if dispatch < 91 then
                            v25 = 0
                            dispatch = 91
                        elseif dispatch < 92 then
                            dispatch = if not (u595 > 0) then 93 else 92
                        else
                            v26 = true
                            dispatch = if v25 < 0 then 98 else 93
                        end
                    elseif dispatch < 95 then
                        if dispatch < 94 then
                            dispatch = if not (u595 < 0) then 95 else 94
                        else
                            v26 = true
                            dispatch = if v25 > 0 then 98 else 95
                        end
                    elseif dispatch < 96 then
                        dispatch = if (math.abs(u595)) < 5 then 97 else 96
                    else
                        v26 = false
                        dispatch = 98
                    end
                elseif dispatch < 104 then
                    if dispatch < 100 then
                        if dispatch < 98 then
                            v26 = true
                            dispatch = 98
                        elseif dispatch < 99 then
                            v28 = u42 * u42
                                / ((math.tan((math.rad(k.MAX_BANK_DEG)))) * 9.80665)
                                * (1 - math.cos((math.abs(v25))))
                                * 1.1
                            dispatch = if not ((math.abs(v7.locDots)) < 2) then 101 else 99
                        else
                            dispatch = if not v26 then 101 else 100
                        end
                    elseif dispatch < 102 then
                        dispatch = if dispatch < 101 then
                            if math.abs(u595) <= v28 then 102 else 101
                        else
                            if not ((math.abs(v7.locDots)) < 0.5) then 103 else 102
                    elseif dispatch < 103 then
                        a1:_enterLoc(v7)

                        phase = "LOC"
                        a1:_say("LOC CAPTURE  %.0f m off, %.2f dot", u595, v7.locDots)

                        dispatch = 106
                    else
                        dispatch = if not (v7.dist < 0) then 105 else 104
                    end
                elseif dispatch < 107 then
                    if dispatch < 105 then
                        a1:Disengage("PASSED THRESHOLD", "warn")
                        debug.profileend()

                        return
                    elseif dispatch < 106 then
                        a1:_publish("LAND", "", "", "LOC G/S", v11)
                        debug.profileend()

                        return
                    else
                        dispatch = if phase == "LOC" then 108 else 107
                    end
                elseif dispatch < 109 then
                    dispatch = if dispatch < 108 then
                        if phase ~= "GS" then 159 else 108
                    else
                        if v23 then 159 else 109
                elseif dispatch < 110 then
                    v25 = (v7.hGearRwy - v7.hPath) / spm
                    a1._highCaution = false
                    dispatch = if not (v25 > 0) then 120 else 110
                else
                    dispatch = if not (a1:_gateM(rw) <= v8) then 120 else 111
                end
            elseif dispatch < 166 then
                if dispatch < 138 then
                    if dispatch < 124 then
                        if dispatch < 117 then
                            if dispatch < 114 then
                                if dispatch < 112 then
                                    dispatch = if phase == "GS" then 113 else 112
                                elseif dispatch < 113 then
                                    dispatch = if not (0.3 < v7.gsDots) then 120 else 113
                                else
                                    v26 = a1:_highCapacity(rw, v7, u42)
                                    dispatch = if not (v26 < v25) then 117 else 114
                                end
                            elseif dispatch < 115 then
                                v27 = "HIGH "
                                    .. (string.upper(units.fmt("alt", v25))) .. " ABOVE G/S"
                                dispatch = if not a1:_canOrbit(a3, rw, e, v36) then 116 else 115
                            else
                                if dispatch < 116 then
                                    a1:_enterSetup(v27)
                                else
                                    a1:_goAround(v27)
                                end

                                dispatch = 120
                            end
                        elseif dispatch < 120 then
                            if dispatch < 118 then
                                dispatch = if not (k.HIGH_WARN_FRAC * v26 < v25) then 120 else 118
                            elseif dispatch < 119 then
                                dispatch = if not (v25 > 10) then 120 else 119
                            else
                                a1._highCaution = true
                                dispatch = 120
                            end
                        else
                            dispatch = if dispatch < 122 then
                                if dispatch < 121 then if a1.phase == phase then 122 else 121 else 158
                            else
                                if dispatch < 123 then
                                    if not (k.SHEAR_GA <= (a3.shear or 0)) then 125 else 123
                                else
                                    if not (v8 > 5) then 125 else 124
                        end
                    elseif dispatch < 131 then
                        if dispatch < 127 then
                            if dispatch < 125 then
                                a1:_goAround("WINDSHEAR")

                                dispatch = 158
                            else
                                dispatch = if dispatch < 126 then
                                    if phase ~= "GS" then 158 else 126
                                else
                                    if not (v8 < a1:_gateM(rw)) then 158 else 127
                            end
                        elseif dispatch < 129 then
                            if dispatch < 128 then
                                _, v27 = a1:_configured(a3)
                                v26 = a1._vTgt or v11
                                v28 = nil
                                dispatch = if v27 then 129 else 128
                            else
                                v28 = "GEAR NOT DOWN"
                                dispatch = 145
                            end
                        elseif dispatch < 130 then
                            dispatch = if not (v9 < v26 - k.STAB_SPD_LO_KT) then 131 else 130
                        else
                            v28 = "SPEED LOW"
                            dispatch = 145
                        end
                    elseif dispatch < 134 then
                        if dispatch < 132 then
                            dispatch = if not (v26 + k.STAB_SPD_HI_KT < v9) then 133 else 132
                        elseif dispatch < 133 then
                            v28 = "SPEED HIGH"
                            dispatch = 145
                        else
                            dispatch = if not (k.STAB_SINK_FPM < -(a1._vsF or 0) * 196.850394) then
                                135
                            else
                                134
                        end
                    elseif dispatch < 136 then
                        if dispatch < 135 then
                            v28 = "SINK RATE"
                            dispatch = 145
                        else
                            dispatch = if not (k.STAB_LOC_DOTS < (math.abs(v7.locDots))) then
                                137
                            else
                                136
                        end
                    elseif dispatch < 137 then
                        v28 = "LOC DEV"
                        dispatch = 145
                    else
                        dispatch = if not (k.STAB_GS_DOTS < (math.abs(v7.gsDots))) then
                            139
                        else
                            138
                    end
                elseif dispatch < 152 then
                    if dispatch < 145 then
                        if dispatch < 141 then
                            if dispatch < 139 then
                                v28 = "G/S DEV"
                                dispatch = 145
                            else
                                dispatch = if dispatch < 140 then
                                    if not perf.xwCheck then 142 else 140
                                else
                                    if not (perf.xwLimit < perf.xwCheck) then 142 else 141
                            end
                        elseif dispatch < 143 then
                            if dispatch < 142 then
                                v28 = "CROSSWIND"
                                dispatch = 145
                            else
                                dispatch = if not perf.tw then 145 else 143
                            end
                        elseif dispatch < 144 then
                            dispatch = if not (k.TAILWIND_MAX_KT < perf.tw) then 145 else 144
                        else
                            v28 = "TAILWIND"
                            dispatch = 145
                        end
                    elseif dispatch < 148 then
                        if dispatch < 146 then
                            dispatch = if v8 < math.min(k.STAB_GATE_MIN_M, (a1:_gateM(rw))) then
                                147
                            else
                                146
                        else
                            v27 = not (dispatch < 147)
                            dispatch = 148
                        end
                    elseif dispatch < 150 then
                        dispatch = if dispatch < 149 then
                            if not v28 then 152 else 149
                        else
                            if v27 then 152 else 150
                    elseif dispatch < 151 then
                        a1._stabBadT = 0
                        dispatch = if a1._softBad == v28 then 158 else 151
                    else
                        a1._softBad = v28
                        a1:_alert("STABILISING: " .. v28, "caution")

                        dispatch = 158
                    end
                elseif dispatch < 159 then
                    if dispatch < 155 then
                        if dispatch < 153 then
                            dispatch = if v28 ~= "GEAR NOT DOWN" then 154 else 153
                        elseif dispatch < 154 then
                            a1:_goAround("UNSTABLE: " .. v28)

                            dispatch = 158
                        else
                            dispatch = if not v28 then 157 else 155
                        end
                    elseif dispatch < 157 then
                        if dispatch < 156 then
                            a1._stabBadT = (a1._stabBadT or 0) + a2
                            dispatch = if not (k.STAB_PERSIST_S <= a1._stabBadT) then 158 else 156
                        else
                            a1:_goAround("UNSTABLE: " .. v28)

                            dispatch = 158
                        end
                    elseif dispatch < 158 then
                        a1._stabBadT = 0
                        dispatch = 158
                    else
                        phase = a1.phase
                        dispatch = 159
                    end
                elseif dispatch < 162 then
                    if dispatch < 160 then
                        v25 = true
                        dispatch = if phase == "SETUP" then 164 else 160
                    elseif dispatch < 161 then
                        v25 = true
                        dispatch = if phase == "LOC" then 164 else 161
                    else
                        dispatch = if phase == "GS" then 163 else 162
                    end
                elseif not (dispatch < 164) then
                    dispatch = if dispatch < 165 then
                        if not v25 then 188 else 165
                    else
                        if not k.AUTO_CONFIG then 188 else 166
                else
                    v25 = not (dispatch < 163)
                    dispatch = 164
                end
            elseif dispatch < 194 then
                if dispatch < 180 then
                    if dispatch < 173 then
                        if dispatch < 169 then
                            if dispatch < 167 then
                                cmd.armSpoilers = true
                                cmd.stowSpeedbrake = true
                                dispatch = if a1._gearCmdDone then 171 else 167
                            else
                                dispatch = if dispatch < 168 then
                                    if a3.gearDown then 171 else 168
                                else
                                    if phase ~= "LOC" then 170 else 169
                            end
                        elseif dispatch < 171 then
                            if dispatch < 170 then
                                dispatch = if not (-1 < v7.gsDots) then 171 else 170
                            else
                                a1._gearCmdDone = true
                                cmd.gearDown = true

                                a1:_say("GEAR DOWN")

                                dispatch = 171
                            end
                        elseif dispatch < 172 then
                            v26 = a1:_landingFlap()
                            v27 = false
                            dispatch = if not ((a3.flapTarget or 0) < v26 - 0.001) then 173 else 172
                        else
                            v27 = a1:_nextDetent(a3.flapTarget or 0, 1)
                            dispatch = 173
                        end
                    elseif dispatch < 176 then
                        if dispatch < 174 then
                            dispatch = if (math.abs((a3.flapNow or 0) - (a3.flapTarget or 0)))
                                < 0.01 then
                                175
                            else
                                174
                        else
                            v26 = not (dispatch < 175)
                            dispatch = 176
                        end
                    elseif dispatch < 178 then
                        if dispatch < 177 then
                            v28 = true
                            dispatch = if a1._gammaErr == nil then 181 else 177
                        else
                            v28 = false
                            dispatch = if not ((math.abs(a1._gammaErr))
                                < math.rad(k.FLAP_GAMMA_TOL_DEG)) then
                                181
                            else
                                178
                        end
                    elseif dispatch < 179 then
                        dispatch = if (math.abs(a1._vsErr or 0)) < k.FLAP_VS_TOL_MS then
                            180
                        else
                            179
                    else
                        v28 = false
                        dispatch = 181
                    end
                elseif dispatch < 187 then
                    if dispatch < 183 then
                        if dispatch < 181 then
                            v28 = true
                            dispatch = 181
                        else
                            dispatch = if dispatch < 182 then
                                if not v27 then 190 else 182
                            else
                                if not v26 then 190 else 183
                        end
                    elseif dispatch < 185 then
                        dispatch = if dispatch < 184 then
                            if not v28 then 190 else 184
                        else
                            if not (k.FLAP_SETTLE_S <= a1._now - a1._flapT) then 190 else 185
                    elseif dispatch < 186 then
                        v29 = a1:_vsKt(a3, v27)
                        dispatch = if not v29 then 190 else 186
                    else
                        dispatch = if not (v9 <= k.VFE_FACTOR * v29) then 190 else 187
                    end
                elseif dispatch < 190 then
                    if dispatch < 188 then
                        a1._flapT = a1._now
                        cmd.flapStep = 1

                        a1:_say("FLAPS %.0f%%", v27 * 100)

                        dispatch = 190
                    elseif dispatch < 189 then
                        dispatch = if not v25 then 190 else 189
                    else
                        cmd.armSpoilers = true
                        dispatch = 190
                    end
                elseif not (dispatch < 192) then
                    dispatch = if dispatch < 193 then
                        if phase ~= "FLARE" then 209 else 193
                    else
                        if not a1._flare then 195 else 194
                elseif dispatch < 191 then
                    autopilot_2 = a1.d.autopilot
                    dispatch = if not autopilot_2 then 209 else 191
                else
                    dispatch = if v25 then 195 else 192
                end
            elseif dispatch < 208 then
                if dispatch < 201 then
                    if dispatch < 197 then
                        if dispatch < 195 then
                            dispatch = if a1._flare.retard then 209 else 195
                        elseif dispatch < 196 then
                            v27 = a1:_vsKt(a3, a3.flapTarget or 0)
                            v28 = v11
                            dispatch = if not ((a3.flapNow or 0) < a1:_landingFlap() - 0.02) then
                                198
                            else
                                196
                        else
                            dispatch = if not v27 then 198 else 197
                        end
                    elseif dispatch < 199 then
                        if dispatch < 198 then
                            v28 = math.max(v11, v27 * (a1.config.VREF_FACTOR or 1.3) + k.CONFIG_MARGIN_KT)
                            dispatch = 198
                        else
                            a1._vTgt = v28
                            dispatch = if not a1._spdTgt then 200 else 199
                        end
                    elseif dispatch < 200 then
                        v29 = a1._spdTgt
                            + math.clamp(v28 - a1._spdTgt, -2 * a2, 2 * a2)
                        dispatch = if v29 then 201 else 200
                    else
                        v29 = math.max(v28, (math.min(v9, v28 + 30)))
                        dispatch = 201
                    end
                elseif dispatch < 204 then
                    if dispatch < 202 then
                        a1._spdTgt = v29
                        autopilot_2:SetSpeedTarget(a1._spdTgt)

                        dispatch = if not v25 then 208 else 202
                    elseif dispatch < 203 then
                        v27 = v9 - v28
                        v29 = true
                        dispatch = if k.SPEEDBRAKE_KT < v27 then 206 else 203
                    else
                        dispatch = if not a1._sbOut then 205 else 204
                    end
                elseif dispatch < 206 then
                    if dispatch < 205 then
                        v29 = true
                        dispatch = if v27 > 3 then 206 else 205
                    else
                        v29 = false
                        dispatch = 206
                    end
                elseif dispatch < 207 then
                    a1._sbOut = v29
                    dispatch = if not a1._sbOut then 209 else 207
                else
                    cmd.speedbrake = true
                    cmd.stowSpeedbrake = false
                    dispatch = 209
                end
            elseif dispatch < 215 then
                if dispatch < 211 then
                    if dispatch < 209 then
                        a1._sbOut = false
                        dispatch = 209
                    elseif dispatch < 210 then
                        dispatch = if phase ~= "SETUP" then 228 else 210
                    else
                        _setup = a1._setup
                        dispatch = if not _setup.hdgPrev then 212 else 211
                    end
                elseif dispatch < 213 then
                    if dispatch < 212 then
                        _setup.turned = _setup.turned
                            + math.abs((v4 - _setup.hdgPrev + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                        dispatch = 212
                    else
                        _setup.hdgPrev = v4
                        v21 = _setup.dir * math.min(math.rad(k.SETUP_BANK_DEG), v18)
                        v27 = v7.hGearRwy / spm
                        v15 = math.atan2(math.clamp((math.max(v7.hPath / spm, k.SETUP_MIN_M) - v27) / k.ALT_TAU_S, -k.SETUP_SINK_MS, k.ALT_VS_MAX_MS), (math.max(u42, 5)))
                        v29 = false
                        dispatch = if not (u42 > 5) then 216 else 213
                    end
                elseif dispatch < 214 then
                    dispatch = if (math.abs(((math.atan2(v1.X, -v1.Z)) - u534 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
                        < math.rad(k.SETUP_EXIT_DEG) then
                        215
                    else
                        214
                else
                    v29 = false
                    dispatch = 216
                end
            elseif dispatch < 218 then
                if dispatch < 216 then
                    v29 = true
                    dispatch = 216
                else
                    dispatch = if dispatch < 217 then
                        if not (3.141592653589793 < _setup.turned) then 225 else 217
                    else
                        if not v29 then 225 else 218
                end
            elseif dispatch < 220 then
                if dispatch < 219 then
                    v30, _, v32 = a1:_chooseGate(a3, rw, e, perf, v36)
                    dispatch = if v30 then 221 else 219
                else
                    dispatch = if v32 == "config" then 221 else 220
                end
            elseif dispatch < 221 then
                dispatch = if not (v8 <= k.SETUP_MIN_M + 5) then 224 else 221
            else
                v33 = v30
                dispatch = if v33 then 223 else 222
            end
        elseif dispatch < 333 then
            if dispatch < 277 then
                if dispatch < 249 then
                    if dispatch < 235 then
                        if dispatch < 228 then
                            if dispatch < 225 then
                                if dispatch < 223 then
                                    v33 = math.min(k.STAB_GATE_MIN_M, (a1:_nominalGateM(rw)))
                                    dispatch = 223
                                else
                                    if dispatch < 224 then
                                        a1._gateLatchM = v33
                                        a1:_enterLoc(v7)

                                        phase = "LOC"
                                        a1:_say("SETUP DONE  %.0f m, %.0f m above G/S -- intercepting", v8, (v7.hGearRwy - v7.hPath) / spm)
                                    else
                                        _setup.turned = 0
                                        a1:_say("SETUP  still %.0f m above G/S -- another orbit", (v7.hGearRwy - v7.hPath) / spm)
                                    end

                                    dispatch = 225
                                end
                            elseif dispatch < 226 then
                                dispatch = if phase ~= "SETUP" then 228 else 226
                            else
                                if not (dispatch < 227) then
                                    a1:Disengage("SETUP TIMEOUT", "warn")
                                    debug.profileend()

                                    return
                                end

                                dispatch = if not (k.SETUP_MAX_S < a1._now - _setup.t0) then
                                    228
                                else
                                    227
                            end
                        elseif dispatch < 231 then
                            if dispatch < 229 then
                                dispatch = if phase ~= "LOC" then 245 else 229
                            elseif dispatch < 230 then
                                v27 = math.max(u42 * k.LOC_TAU_S, k.LOC_MIN_LOOK_M)
                                v1 = math.atan2(-u595, v27)
                                v6 = math.rad(k.LOC_INTERCEPT_DEG)
                                v17 = u534 + math.clamp(v1, -v6, v6) + a1._driftF
                                v27 = v7.hGearRwy / spm
                                dispatch = if 0.3 < v7.gsDots then 231 else 230
                            else
                                v28 = false
                                dispatch = 232
                            end
                        elseif dispatch < 233 then
                            if dispatch < 232 then
                                v28 = true
                                dispatch = 232
                            else
                                dispatch = if not v28 then 234 else 233
                            end
                        else
                            v15 = if dispatch < 234 then
                                a1:_pathGamma(v7, u42, (v7.hGearRwy - v7.hPath) / spm)
                            else
                                math.atan2(math.clamp((a1._altHoldM - v27) / k.ALT_TAU_S, -k.ALT_VS_MAX_MS, k.ALT_VS_MAX_MS), (math.max(u42, 5)))
                            dispatch = 235
                        end
                    elseif dispatch < 242 then
                        if dispatch < 238 then
                            if dispatch < 236 then
                                _gsDotsPrev = a1._gsDotsPrev
                                dispatch = if (math.abs(v7.gsDots)) <= 0.3 then 244 else 236
                            else
                                dispatch = if dispatch < 237 then
                                    if not _gsDotsPrev then 245 else 237
                                else
                                    if _gsDotsPrev < 0 then 239 else 238
                            end
                        elseif dispatch < 240 then
                            v29 = not (dispatch < 239)
                            dispatch = 240
                        elseif dispatch < 241 then
                            dispatch = if v7.gsDots < 0 then 242 else 241
                        else
                            v30 = false
                            dispatch = 243
                        end
                    elseif dispatch < 245 then
                        if dispatch < 243 then
                            v30 = true
                            dispatch = 243
                        elseif dispatch < 244 then
                            dispatch = if v29 == v30 then 245 else 244
                        else
                            a1.phase = "GS"
                            phase = "GS"

                            a1:_say("G/S CAPTURE  %.0f m", v8)

                            dispatch = 245
                        end
                    elseif dispatch < 247 then
                        if dispatch < 246 then
                            a1._gsDotsPrev = v7.gsDots
                            dispatch = if phase ~= "GS" then 249 else 246
                        else
                            v27 = math.max(u42 * k.LOC_TAU_S, k.LOC_MIN_LOOK_M)
                            v28 = math.atan2(-u595, v27)
                            v27 = math.rad(k.LOC_INTERCEPT_DEG)
                            v17 = u534 + math.clamp(v28, -v27, v27) + a1._driftF
                            v27 = -u42 * v7.tanGs
                            v15 = a1:_pathGamma(v7, u42, (v7.hGearRwy - v7.hPath) / spm)
                            v28 = a1:_getPlan()
                            v29 = math.max(-(a1._vsF or v27), v28.sTd)
                            v27 = math.clamp(v28.tau * (v29 - v28.sTd), v28.hMin, k.FLARE_MAX_M)
                            dispatch = if v8 + (a1._vsF or 0) * k.FLARE_LEAD_S <= v27 then
                                248
                            else
                                247
                        end
                    elseif dispatch < 248 then
                        dispatch = if not v23 then 249 else 248
                    else
                        a1.phase = "FLARE"
                        phase = "FLARE"
                        a1._flare = {
                            retard = false,
                            align = false,
                            hF = v27,
                            sink0 = v29,
                            t0 = a1._now,
                        }

                        a1:_say("FLARE  %.1f m  sink %.0f fpm  %d kt", v8, v29 * 196.850394, (math.floor(v9 + 0.5)))

                        dispatch = 249
                    end
                elseif dispatch < 263 then
                    if dispatch < 256 then
                        if dispatch < 252 then
                            if dispatch < 250 then
                                dispatch = if phase ~= "FLARE" then 282 else 250
                            elseif dispatch < 251 then
                                _flare_2 = a1._flare
                                v28 = a1:_getPlan()
                                cmd.stowSpeedbrake = true
                                v15 = math.atan2(math.max(-(math.max(v8 + (a1._vsF or 0) * k.FLARE_LEAD_S, 0) / v28.tau + v28.sTd), -_flare_2.sink0), (math.max(u42, 5)))
                                dispatch = if _flare_2.retard then 255 else 251
                            else
                                dispatch = if not (v8 <= k.RETARD_M) then 255 else 252
                            end
                        elseif dispatch < 254 then
                            if dispatch < 253 then
                                _flare_2.retard = true
                                dispatch = if not autopilot_2 then 254 else 253
                            else
                                autopilot_2:SetLeverOverride(0, "RETARD")

                                dispatch = 254
                            end
                        elseif dispatch < 255 then
                            a1:_say("RETARD  %.1f m", v8)

                            dispatch = 255
                        else
                            dispatch = if _flare_2.align then 258 else 256
                        end
                    elseif dispatch < 259 then
                        if dispatch < 257 then
                            dispatch = if not (v8 <= k.ALIGN_M) then 258 else 257
                        elseif dispatch < 258 then
                            _flare_2.align = true
                            a1._pedalI = 0

                            a1:_say("ALIGN  crab %.1f deg", (math.deg((v4 - u534 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)))

                            dispatch = 258
                        else
                            dispatch = if not _flare_2.align then 260 else 259
                        end
                    elseif dispatch < 261 then
                        if dispatch < 260 then
                            v20 = u534
                            v21 = math.clamp(-(k.LAT_BANK_K_M * u595 + k.LAT_BANK_K_MS * v22), -v18, v18)
                        else
                            v30 = math.max(u42 * k.LOC_TAU_S, k.LOC_MIN_LOOK_M)
                            v17 = u534
                                + math.clamp(math.atan2(-u595, v30), -0.17453292519943295, 0.17453292519943295)
                                + a1._driftF
                        end

                        dispatch = 261
                    else
                        dispatch = if dispatch < 262 then
                            if not ((math.max(rw.halfWidth / spm - v36.halfTrack / spm - 1, 0.5 * rw.halfWidth / spm))
                                < math.abs(u595)) then
                                264
                            else
                                262
                        else
                            if not (v8 > 1) then 264 else 263
                    end
                elseif dispatch < 270 then
                    if dispatch < 266 then
                        if dispatch < 264 then
                            a1:_goAround("LATERAL DEV")

                            dispatch = 264
                        else
                            dispatch = if dispatch < 265 then
                                if a1.phase ~= "FLARE" then 272 else 265
                            else
                                if not k.LONG_LAND_CHECK then 272 else 266
                        end
                    elseif dispatch < 268 then
                        dispatch = if dispatch < 267 then
                            if v28.short then 272 else 267
                        else
                            if not (v8 > 0.3) then 272 else 268
                    elseif dispatch < 269 then
                        v31 = v28.tau
                            * math.log((v8 / v28.tau + v28.sTd) / v28.sTd)
                        v32 = v7.along / spm + u42 * v31
                        v31 = perf.vTdGs or u42
                        v34 = v31 * k.TRANSITION_S
                        v35 = v31 * v31
                        decelMax = perf.decelMax
                        dispatch = if decelMax then 270 else 269
                    else
                        decelMax = 2
                        dispatch = 270
                    end
                elseif dispatch < 273 then
                    if dispatch < 271 then
                        v34 = v32 + (v34 + v35 / (2 * (math.max(decelMax, 0.1))))
                        dispatch = if not (perf.ldaM < v34) then 272 else 271
                    elseif dispatch < 272 then
                        a1:_goAround("LONG LANDING")

                        dispatch = 272
                    else
                        phase = a1.phase
                        dispatch = if phase ~= "FLARE" then 282 else 273
                    end
                elseif dispatch < 275 then
                    if dispatch < 274 then
                        dispatch = if not v23 then 275 else 274
                    else
                        _flare_2.contactT = (_flare_2.contactT or 0) + a2
                        dispatch = 276
                    end
                elseif dispatch < 276 then
                    _flare_2.contactT = 0
                    dispatch = 276
                else
                    dispatch = if not (k.TD_CONFIRM_S <= _flare_2.contactT) then 282 else 277
                end
            elseif dispatch < 305 then
                if dispatch < 291 then
                    if dispatch < 284 then
                        if dispatch < 280 then
                            if dispatch < 278 then
                                a1.phase = "ROLLOUT"
                                phase = "ROLLOUT"
                                dispatch = if not a1._tdEvent then 279 else 278
                            elseif dispatch < 279 then
                                sink = a1._tdEvent.sink
                                dispatch = if sink then 280 else 279
                            else
                                sink = -(a1._vsF or 0)
                                dispatch = 280
                            end
                        elseif dispatch < 282 then
                            if dispatch < 281 then
                                a1._rollout = {
                                    brakeI = 0,
                                    aF = 0,
                                    t0 = a1._now,
                                    theta = v3,
                                    gsPrev = u42,
                                }
                                a1:_say("TOUCHDOWN  %.0f m past threshold, %.2f m/s (%.0f fpm), %d kt, crab %.1f deg", v7.along / spm, sink, sink * 196.850394, math.floor(v9 + 0.5), (math.deg((v4 - u534 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)))

                                dispatch = if not autopilot_2 then 282 else 281
                            else
                                autopilot_2:SetLeverOverride(0, "IDLE")

                                dispatch = 282
                            end
                        elseif dispatch < 283 then
                            dispatch = if phase ~= "ROLLOUT" then 315 else 283
                        else
                            _rollout = a1._rollout
                            v22 = a1._now - _rollout.t0
                            cmd.idle = true
                            cmd.armSpoilers = true
                            cmd.groundSpoilers = true
                            v27 = false
                            dispatch = if a1.d.hasReverse ~= true then 288 else 284
                        end
                    elseif dispatch < 287 then
                        if dispatch < 285 then
                            v27 = not v12
                            dispatch = if not v27 then 288 else 285
                        elseif dispatch < 286 then
                            dispatch = if k.REV_CANCEL_KT < v9 then 287 else 286
                        else
                            v27 = false
                            dispatch = 288
                        end
                    elseif dispatch < 289 then
                        if dispatch < 288 then
                            v27 = true
                            dispatch = 288
                        else
                            cmd.reverse = v27
                            dispatch = if not _rollout.revWas then 291 else 289
                        end
                    elseif dispatch < 290 then
                        dispatch = if cmd.reverse then 291 else 290
                    else
                        a1:_say("REVERSE STOWED  %d kt", (math.floor(v9 + 0.5)))

                        dispatch = 291
                    end
                elseif dispatch < 298 then
                    if dispatch < 294 then
                        if dispatch < 292 then
                            _rollout.revWas = cmd.reverse
                            _rollout.theta = math.max(_rollout.theta - math.rad(k.DEROT_RATE_DEG_S) * a2, (math.rad(k.ROLLOUT_NOSE_DEG)))
                            dispatch = if v23 then 293 else 292
                        else
                            if dispatch < 293 then
                                v15 = math.atan2(-(a1:_getPlan()).sTd, (math.max(u42, 5)))
                            else
                                v16 = _rollout.theta
                            end

                            dispatch = 294
                        end
                    elseif dispatch < 296 then
                        if dispatch < 295 then
                            v27 = math.max(u42 * k.ROLLOUT_TAU_S, k.ROLLOUT_MIN_LOOK_M)
                            v19 = u534
                                + math.clamp(math.atan2(-u595, v27), -0.17453292519943295, 0.17453292519943295)
                            v20 = v19
                            v27 = a1:_getPlan().short
                            v28 = perf.ldaM - v7.along / spm
                                - math.min(k.STOP_MARGIN_M, 0.15 * perf.ldaM)
                            v29 = (_rollout.gsPrev - u42) / a2
                            _rollout.gsPrev = u42
                            v31 = _rollout.aF
                            _rollout.aF = v31 + (v29 - v31) * (1 - math.exp(-a2 / 0.3))
                            v29 = 0
                            dispatch = if not (k.AUTOBRAKE_DELAY_S <= v22) then 302 else 295
                        else
                            dispatch = if not v36.hasBrakes then 302 else 296
                        end
                    elseif dispatch < 297 then
                        dispatch = if not v23 then 302 else 297
                    else
                        v31 = u42 * u42 / (2 * math.max(v28, 5))
                        v32 = k.AUTOBRAKE_MIN_MS2
                        v34 = perf.decelMax
                        dispatch = if v34 then 299 else 298
                    end
                elseif dispatch < 301 then
                    if dispatch < 299 then
                        v34 = 3
                        dispatch = 299
                    elseif dispatch < 300 then
                        v30 = math.clamp(v31, v32, (math.max(v34, k.AUTOBRAKE_MIN_MS2)))
                        v31 = math.max(v36.brakeForce * 9.80665 * v36.mainFrac, 0.5)
                        v32 = v30 - _rollout.aF
                        _rollout.brakeI = math.clamp(_rollout.brakeI + k.AUTOBRAKE_KI * v32 * a2, -0.5, 0.5)
                        v29 = math.clamp(v30 / v31 + k.AUTOBRAKE_KP * v32 + _rollout.brakeI, 0, 1)
                        dispatch = if not v27 then 301 else 300
                    else
                        v29 = 1
                        dispatch = 301
                    end
                elseif dispatch < 303 then
                    if dispatch < 302 then
                        _rollout.aT = v30
                        dispatch = 302
                    else
                        a1:_setBrake(v29)

                        dispatch = if _rollout.autobrakeSaid then 305 else 303
                    end
                elseif dispatch < 304 then
                    dispatch = if not (v29 > 0) then 305 else 304
                else
                    _rollout.autobrakeSaid = true
                    a1:_say("AUTOBRAKE  target %.1f m/s^2  (%.0f m left)", _rollout.aT or 0, v28)

                    dispatch = 305
                end
            elseif dispatch < 319 then
                if dispatch < 312 then
                    if dispatch < 308 then
                        if dispatch < 306 then
                            v30 = math.abs(u595)
                            dispatch = if not (rw.halfWidth / spm < v30) then 307 else 306
                        elseif dispatch < 307 then
                            a1:Disengage("RUNWAY EXCURSION", "warn")
                            debug.profileend()

                            return
                        else
                            dispatch = if not v23 then 315 else 308
                        end
                    elseif not (dispatch < 310) then
                        dispatch = if dispatch < 311 then
                            if not v29.SetParkingBrake then 314 else 311
                        else
                            if not v29.IsParkingBrake then 313 else 312
                    elseif dispatch < 309 then
                        dispatch = if not (u42 * 1.94384 < k.STOP_KT) then 315 else 309
                    else
                        a1:_setBrake(0)

                        v29 = a1.d.landingGear
                        dispatch = if not v29 then 314 else 310
                    end
                elseif dispatch < 315 then
                    if dispatch < 313 then
                        dispatch = if v29:IsParkingBrake() then 314 else 313
                    else
                        if not (dispatch < 314) then
                            a1:Disengage(("stopped %s past threshold, %s remaining"):format(units.fmt("length", v7.along / spm), (units.fmt("length", perf.ldaM - v7.along / spm))), "landed")
                            debug.profileend()

                            return
                        end

                        v29:SetParkingBrake(true)

                        dispatch = 314
                    end
                elseif dispatch < 317 then
                    if dispatch < 316 then
                        dispatch = if phase ~= "GA" then 348 else 316
                    else
                        v10 = a1._ga
                        v17 = u534 + a1._driftF
                        v5 = a1:_vsKt(a3, a3.flapNow or 0) or 0
                        v36 = math.rad(k.GA_PITCH_DEG)
                        v27 = k.GA_SPEED_VS_FACTOR * v5
                        dispatch = if not (v9 < v27) then 318 else 317
                    end
                elseif dispatch < 318 then
                    v36 = v36 - 0.026179938779914945 * (v27 - v9)
                    dispatch = 318
                else
                    dispatch = if not (v8 < 10) then 322 else 319
                end
            elseif dispatch < 326 then
                if dispatch < 322 then
                    if dispatch < 320 then
                        v32 = a1.config.LANDING_TAILSTRIKE_DEG
                        dispatch = if v32 then 321 else 320
                    elseif dispatch < 321 then
                        v32 = 13
                        dispatch = 321
                    else
                        v36 = math.min(v36, (math.rad(v32)) - (math.rad(k.TAILSTRIKE_MARGIN_DEG)))
                        dispatch = 322
                    end
                elseif dispatch < 324 then
                    if dispatch < 323 then
                        v10.theta = (v10.theta or v3)
                            + math.clamp(v36 - (v10.theta or v3), -math.rad(k.GA_PITCH_RATE_DEG_S) * a2, (math.rad(k.GA_PITCH_RATE_DEG_S)) * a2)
                        v16 = v10.theta
                        cmd.stowSpeedbrake = true
                        v27 = false
                        dispatch = if not (k.GA_CLIMB_MS < (a1._vsF or 0)) then 326 else 323
                    else
                        dispatch = if v10.hStart + 3 < v8 then 325 else 324
                    end
                else
                    v27 = not (dispatch < 325)
                    dispatch = 326
                end
            elseif dispatch < 329 then
                if dispatch < 327 then
                    dispatch = if not v27 then 331 else 327
                elseif dispatch < 328 then
                    dispatch = if v10.gearUp then 331 else 328
                else
                    v10.gearUp = true
                    dispatch = if not a3.gearDown then 330 else 329
                end
            elseif not (dispatch < 331) then
                dispatch = if dispatch < 332 then
                    if not v10.gearUp then 340 else 332
                else
                    if v10.flapUp then 340 else 333
            elseif dispatch < 330 then
                cmd.gearDown = false
                dispatch = 330
            else
                a1:_say("POSITIVE CLIMB -- GEAR UP")

                dispatch = 331
            end
        elseif dispatch < 388 then
            if dispatch < 360 then
                if dispatch < 346 then
                    if dispatch < 339 then
                        if dispatch < 336 then
                            if dispatch < 334 then
                                v27 = a1:_nextDetent(a3.flapTarget or 0, -1)
                                v5 = v27
                                dispatch = if not v5 then 335 else 334
                            elseif dispatch < 335 then
                                v5 = a1:_vsKt(a3, v27)
                                dispatch = 335
                            else
                                dispatch = if v27 then 337 else 336
                            end
                        elseif dispatch < 337 then
                            v10.flapUp = true
                            dispatch = 340
                        else
                            dispatch = if dispatch < 338 then
                                if not v5 then 340 else 338
                            else
                                if not (1.25 * v5 <= v9) then 340 else 339
                        end
                    elseif dispatch < 342 then
                        if dispatch < 340 then
                            v10.flapUp = true
                            cmd.flapStep = -1

                            a1:_say("FLAPS %.0f%%", v27 * 100)

                            dispatch = 340
                        elseif dispatch < 341 then
                            v36 = true
                            dispatch = if math.max(v10.hStart + k.GA_CLIMB_GAIN_M, k.GA_MIN_ALT_M)
                                <= v8 then
                                344
                            else
                                341
                        else
                            dispatch = if k.GA_MAX_S < a1._now - v10.t0 then 343 else 342
                        end
                    elseif not (dispatch < 344) then
                        dispatch = if dispatch < 345 then
                            if not v36 then 348 else 345
                        else
                            if not autopilot_2 then 347 else 346
                    else
                        v36 = not (dispatch < 343)
                        dispatch = 344
                    end
                elseif dispatch < 353 then
                    if dispatch < 349 then
                        if dispatch < 347 then
                            autopilot_2:SetLeverOverride(nil)
                            autopilot_2:SetSpeedTarget((math.max(v9, v11 + 10)))

                            dispatch = 347
                        elseif dispatch < 348 then
                            a1:Disengage("GO-AROUND COMPLETE (" .. v10.reason .. ")", "info")
                            debug.profileend()

                            return
                        else
                            dispatch = if not v15 then 353 else 349
                        end
                    elseif dispatch < 351 then
                        dispatch = if dispatch < 350 then
                            if phase == "LOC" then 351 else 350
                        else
                            if phase ~= "GS" then 353 else 351
                    elseif dispatch < 352 then
                        v27 = k.GS_SINK_FRAC * k.STAB_SINK_FPM / 196.850394
                        v28 = -(a1._vsF or 0) - v27
                        dispatch = if not (v28 > 0) then 353 else 352
                    else
                        v15 = v15 + math.atan2(v28, (math.max(u42, 5)))
                        dispatch = 353
                    end
                elseif dispatch < 356 then
                    if dispatch < 354 then
                        a1._gammaErr = nil
                        a1._vsErr = nil
                        dispatch = if not v16 then 355 else 354
                    elseif dispatch < 355 then
                        v27 = v16
                        dispatch = 361
                    else
                        dispatch = if not v15 then 360 else 356
                    end
                elseif dispatch < 358 then
                    if dispatch < 357 then
                        v28 = v15 - v2
                        a1._gammaErr = v28
                        a1._vsErr = (a1._vsF or 0) - math.tan(v15) * u42
                        dispatch = if v23 then 359 else 357
                    else
                        dispatch = if not ((math.abs(v28)) < 0.026179938779914945) then 359 else 358
                    end
                elseif dispatch < 359 then
                    a1._gI = math.clamp((a1._gI or 0) + k.GAMMA_KI * v28 * a2, -math.rad(k.GAMMA_I_MAX_DEG), (math.rad(k.GAMMA_I_MAX_DEG)))
                    dispatch = 359
                else
                    v27 = v15 + a1._alphaF - (a1:_flapAlphaPerUnit()) * (a3.flapNow or 0)
                        + k.GAMMA_KP * v28
                        + (a1._gI or 0)
                    dispatch = 361
                end
            elseif dispatch < 374 then
                if dispatch < 367 then
                    if dispatch < 363 then
                        if dispatch < 361 then
                            v27 = v3
                            dispatch = 361
                        elseif dispatch < 362 then
                            v16 = math.rad(k.PITCH_MAX_DEG)
                            dispatch = if phase == "FLARE" then 363 else 362
                        else
                            dispatch = if phase ~= "ROLLOUT" then 366 else 363
                        end
                    elseif dispatch < 365 then
                        if dispatch < 364 then
                            v32 = a1.config.LANDING_TAILSTRIKE_DEG
                            dispatch = if v32 then 365 else 364
                        else
                            v32 = 13
                            dispatch = 365
                        end
                    elseif dispatch < 366 then
                        v16 = math.min(v16, (math.rad(v32)) - (math.rad(k.TAILSTRIKE_MARGIN_DEG)))
                        dispatch = 366
                    else
                        v27 = math.clamp(v27, math.rad(k.PITCH_MIN_DEG), v16)
                        dispatch = if phase ~= "FLARE" then 368 else 367
                    end
                elseif dispatch < 370 then
                    if dispatch < 368 then
                        v29 = k.FLARE_RATE_DEG_S
                        dispatch = if v29 then 369 else 368
                    elseif dispatch < 369 then
                        v29 = k.PITCH_RATE_DEG_S
                        dispatch = 369
                    else
                        v16 = math.rad(v29)
                        dispatch = if phase == "GA" then 371 else 370
                    end
                elseif dispatch < 372 then
                    if dispatch < 371 then
                        dispatch = if phase ~= "ROLLOUT" then 372 else 371
                    else
                        v16 = 0.3490658503988659
                        dispatch = 372
                    end
                elseif dispatch < 373 then
                    a1._thetaCmd = (a1._thetaCmd or v3)
                        + math.clamp(v27 - (a1._thetaCmd or v3), -v16 * a2, v16 * a2)
                    v27 = a1._thetaCmd
                    dispatch = if phase == "GS" then 374 else 373
                else
                    dispatch = if phase ~= "FLARE" then 386 else 374
                end
            elseif dispatch < 381 then
                if dispatch < 377 then
                    dispatch = if dispatch < 375 then
                        if v23 then 386 else 375
                    else
                        if dispatch < 376 then
                            if a1.config.AIM_TERRAIN_PROTECT == false then 386 else 376
                        else
                            if not FlightMode.terrainGuard(a3.flightMode or 0) then 386 else 377
                elseif dispatch < 379 then
                    if dispatch < 378 then
                        v16 = a1.config.AIM_TERRAIN_FLOOR_STUDS
                        dispatch = if v16 then 379 else 378
                    else
                        v16 = 45
                        dispatch = 379
                    end
                elseif dispatch < 380 then
                    v28 = a3.heightAGL
                    dispatch = if v28 then 381 else 380
                else
                    v28 = 1000
                    dispatch = 381
                end
            elseif dispatch < 384 then
                if dispatch < 382 then
                    v30 = math.min(vel.Y, 0)
                    v31 = a1.config.AIM_TERRAIN_PRED_S
                    dispatch = if v31 then 383 else 382
                elseif dispatch < 383 then
                    v31 = 1.6
                    dispatch = 383
                else
                    v3 = math.clamp(1 - (v28 + v30 * v31) / math.max(v16, 1), 0, 1)
                    v28 = math.clamp((cf.UpVector.Y - 0.2) / 0.3, 0, 1)
                    v29 = v3 * v3 * v28
                    v31 = a1.config.AIM_TERRAIN_PULL_DEG
                    dispatch = if v31 then 385 else 384
                end
            elseif dispatch < 386 then
                if dispatch < 385 then
                    v31 = 8
                    dispatch = 385
                else
                    v27 = v27 - v29 * math.rad(v31)
                    dispatch = 386
                end
            elseif dispatch < 387 then
                v2 = a1.config.AIM_BANK_P
                dispatch = if v2 then 388 else 387
            else
                v2 = 2.4
                dispatch = 388
            end
        elseif dispatch < 416 then
            if dispatch < 402 then
                if dispatch < 395 then
                    if dispatch < 391 then
                        if dispatch < 389 then
                            v38 = math.tan(v18) / v2
                            dispatch = if not v19 then 390 else 389
                        elseif dispatch < 390 then
                            v28 = v19
                            dispatch = 395
                        else
                            dispatch = if not v21 then 392 else 391
                        end
                    elseif dispatch < 393 then
                        if dispatch < 392 then
                            v28 = v4 + math.clamp(math.tan(v21) / v2, -v38, v38)
                            dispatch = 395
                        else
                            dispatch = if not v17 then 394 else 393
                        end
                    else
                        v28 = if dispatch < 394 then
                            v4
                                + math.clamp((v17 - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v38, v38)
                        else
                            v4
                        dispatch = 395
                    end
                elseif dispatch < 398 then
                    if dispatch < 396 then
                        v21 = cf.Position
                        v29 = CFrame.lookAt
                        v19 = math.cos(v27)
                        a1._aimCF = v29(v21, v21 + Vector3.new(math.sin(v28) * v19, math.sin(v27), -(math.cos(v28)) * v19) * 1000)
                        v28 = 0
                        dispatch = if not v20 then 403 else 396
                    elseif dispatch < 397 then
                        v27 = (v20 - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
                        dispatch = if not a3.angVel then 398 else 397
                    else
                        v29 = a3.angVel.Y
                        dispatch = if v29 then 399 else 398
                    end
                elseif dispatch < 400 then
                    if dispatch < 399 then
                        v29 = 0
                        dispatch = 399
                    else
                        v21 = -v29
                        v27 = math.clamp(v27 / k.ALIGN_TAU_S, -0.2, 0.2) - v21
                        a1._pedalI = math.clamp((a1._pedalI or 0) + k.ALIGN_PEDAL_KI * v27 * a2, -0.5, 0.5)
                        v28 = -(k.ALIGN_PEDAL_K * v27 + a1._pedalI)
                        dispatch = if phase ~= "ROLLOUT" then 402 else 400
                    end
                elseif dispatch < 401 then
                    dispatch = if not v23 then 402 else 401
                else
                    v28 = v28 * math.clamp((v9 - 30) / 40, 0, 1)
                    dispatch = 402
                end
            elseif dispatch < 409 then
                if dispatch < 405 then
                    if dispatch < 403 then
                        v28 = math.clamp(v28, -k.PEDAL_MAX, k.PEDAL_MAX)
                        dispatch = 403
                    elseif dispatch < 404 then
                        a1._pedalSm = (a1._pedalSm or 0)
                            + math.clamp(v28 - (a1._pedalSm or 0), -k.PEDAL_SLEW * a2, k.PEDAL_SLEW * a2)
                        a1:_writePedal(a1._pedalSm)

                        v29 = ""
                        v30 = ""
                        v31 = ""
                        dispatch = if phase ~= "SETUP" then 409 else 404
                    else
                        v29 = "ORBIT"
                        dispatch = if not (5 < (v7.hGearRwy - v7.hPath) / spm) then 407 else 405
                    end
                elseif dispatch < 407 then
                    if dispatch < 406 then
                        dispatch = if not (k.SETUP_MIN_M < v8) then 407 else 406
                    else
                        v32 = "DES"
                        dispatch = 408
                    end
                elseif dispatch < 408 then
                    v32 = "ALT"
                    dispatch = 408
                else
                    v30 = v32
                    dispatch = 428
                end
            elseif dispatch < 412 then
                if dispatch < 410 then
                    dispatch = if phase ~= "LOC" then 414 else 410
                elseif dispatch < 411 then
                    v29 = "LOC"
                    dispatch = if not (0.3 < v7.gsDots) then 412 else 411
                else
                    v32 = "DES"
                    dispatch = 413
                end
            elseif dispatch < 414 then
                if dispatch < 413 then
                    v32 = "ALT"
                    dispatch = 413
                else
                    v30 = v32
                    dispatch = 428
                end
            elseif dispatch < 415 then
                dispatch = if phase ~= "GS" then 419 else 415
            else
                v29 = "LOC"
                dispatch = if not a1._highCaution then 417 else 416
            end
        elseif dispatch < 430 then
            if dispatch < 423 then
                if dispatch < 419 then
                    if dispatch < 417 then
                        v32 = "G/S HIGH"
                        dispatch = 418
                    elseif dispatch < 418 then
                        v32 = "G/S"
                        dispatch = 418
                    else
                        v30 = v32
                        dispatch = 428
                    end
                elseif dispatch < 421 then
                    dispatch = if dispatch < 420 then
                        if phase ~= "FLARE" then 424 else 420
                    else
                        if not a1._flare.align then 422 else 421
                else
                    v32 = if dispatch < 422 then "ALIGN" else "LOC"
                    dispatch = 423
                end
            elseif dispatch < 426 then
                if dispatch < 424 then
                    v29 = v32
                    v30 = "FLARE"
                    dispatch = 428
                elseif dispatch < 425 then
                    dispatch = if phase ~= "ROLLOUT" then 426 else 425
                else
                    v29 = "ROLLOUT"
                    v30 = ""
                    dispatch = 428
                end
            elseif not (dispatch < 428) then
                dispatch = if dispatch < 429 then
                    if not autopilot_2 then 433 else 429
                else
                    if not autopilot_2:IsEngaged() then 431 else 430
            elseif dispatch < 427 then
                dispatch = if phase ~= "GA" then 428 else 427
            else
                v29 = "RWY"
                v30 = "GA"
                dispatch = 428
            end
        elseif dispatch < 437 then
            if dispatch < 433 then
                if dispatch < 431 then
                    v32 = autopilot_2:ModeName()
                    dispatch = if v32 then 432 else 431
                elseif dispatch < 432 then
                    v32 = ""
                    dispatch = 432
                else
                    v31 = v32
                    dispatch = 433
                end
            elseif dispatch < 435 then
                dispatch = if dispatch < 434 then
                    if phase ~= "ROLLOUT" then 438 else 434
                else
                    if not cmd.reverse then 436 else 435
            else
                v32 = if dispatch < 436 then "REV" else "IDLE"
                dispatch = 437
            end
        elseif dispatch < 440 then
            if dispatch < 438 then
                v31 = v32
                dispatch = 438
            elseif dispatch < 439 then
                dispatch = if phase ~= "LOC" then 440 else 439
            else
                v37 = "G/S"
                dispatch = 443
            end
        elseif not (dispatch < 442) then
            if not (dispatch < 443) then
                a1:_publish(v29, v30, v31, v37, v11, v12)
                debug.profileend()

                return
            end

            v37 = ""
            dispatch = 443
        elseif dispatch < 441 then
            dispatch = if phase ~= "SETUP" then 442 else 441
        else
            v37 = "LOC G/S"
            dispatch = 443
        end
    end
end

function u30:_publish(a2, a3, a4, a5, a6, a7) -- Line: 1741
    local status = self.status
    local perf = self.perf or {}
    status.active = true
    status.phase = self.phase
    status.lat = a2
    status.vert = a3
    status.thr = a4
    status.armed = a5

    if self.phase ~= "ARMED" then
        status.mode = (not (a2 == "") and a2 or "")
            .. (if a3 == "" then "" else if a2 == "" then "" else " ") .. a3
    else
        status.mode = "LAND ARM"
    end

    if a7 then
        status.mode = status.mode .. " 1E"
    end

    local vref = perf.vref
    status.vapp = a6
    status.vref = vref
    local ldM = perf.ldM
    local ldaM = perf.ldaM
    status.ldM = ldM
    status.ldaM = ldaM
    local xw = perf.xw
    local hw = perf.hw
    status.xwKt = xw
    status.hwKt = hw
end

function u30.Destroy(a1) -- Line: 1757
    if a1.phase ~= "OFF" then
        a1:Disengage("destroyed", "info")
    end

    a1:_setBrake(0)

    if a1._impactConn then
        a1._impactConn:Disconnect()

        a1._impactConn = nil
    end

    local controlSurfaces = a1.d.controlSurfaces

    if a1._wasdWrapped and controlSurfaces then
        controlSurfaces._wasd = nil
        a1._wasdWrapped = false
    end
end

return u30