-- Script path: game:GetService("ReplicatedStorage").PlaneHi.ControlSurfaces
-- Decompile time: 364.57 ms

local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")

local function isTyping() -- Line: 7; upvalues: UserInputService (val), TextChatService (val)
    if UserInputService:GetFocusedTextBox() then
        return true
    end

    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
    local v1 = false

    if ChatInputBarConfiguration ~= nil then
        v1 = ChatInputBarConfiguration.IsFocused == true
    end

    return v1
end

local AimController = require(script.Parent.AimController)
local AimLaw = require(script.Parent.AimLaw)
local u28 = game:GetService("RunService"):IsStudio()
local FlightMode = require(script.Parent.FlightMode)
local YokeLaw = require(script.Parent.YokeLaw)
local Aero = script.Parent:FindFirstChild("Aero")
local Moments = Aero

if Moments then
    Moments = Aero:FindFirstChild("Moments")

    if Moments then
        Moments = require(Aero.Moments)
    end
end

local u53 = {}
u53.__index = u53

function u53.new(a1, a2, a3)
    -- Line: 30
    -- upvalues: u53 (val), AimController (val), AimLaw (val), Moments (val), Aero (val), FlightMode (val)
    local u6 = setmetatable(
        {},
        u53
    )
    u6.model = a1
    u6.config = a2
    u6.heliModules = a3
    u6._aimDistance = a2.AIM_DISTANCE or 5000
    u6._mouseAimCF = CFrame.new()
    u6._yoke = nil
    local v1 = true

    if a2.AIM_LAW ~= "classic" then
        v1 = game:GetService("RunService"):IsStudio() and workspace:GetAttribute("AimLawClassic") == true
    end

    local v2 = if not v1 then AimLaw.new(a2) else AimController.new(a2)
    u6._aim = v2
    v1 = if not Moments then "old" else require(Aero).mode(a2)
    v2 = false

    if Moments ~= nil then
        v2 = v1 == "new"
    end

    u6._newAero = v2

    if Moments and v1 == "shadow" then
        local Shadow = require(Aero.Shadow)

        function u6._shadowAero(a1, a2, a3) -- Line: 47; upvalues: u6 (val), Shadow (val)
            local _dbg = u6._dbg

            if _dbg and a3 then
                Shadow.compare("Moments:total", _dbg.total, a1)
                Shadow.compare("Moments:deriv", _dbg.deriv, a3.deriv)
                Shadow.compare("Moments:ctl", _dbg.ctlMoment, a3.ctlMoment)
                Shadow.compare("Moments:Cm", _dbg.Cm, a3.Cm)
                Shadow.compare("Moments:Cn", _dbg.Cn, a3.Cn)
                Shadow.compare("Moments:Cl", _dbg.Cl, a3.Cl)
            end
        end
    end

    u6._flightMode = FlightMode.clamp(a2.FLIGHT_MODE_DEFAULT)
    u6._lawWanted = u6._flightMode
    u6._aim.mode = u6._flightMode
    u6._rampUp = a2.CS_RAMP_UP or 6
    u6._rampDown = a2.CS_RAMP_DOWN or 10
    u6._pitchInput = 0
    u6._rollInput = 0
    u6._yawInput = 0
    u6._trim = {p = 0, r = 0, y = 0}
    u6._trimLastPrint = 0

    return u6
end

function u53.SetStallAngle(a1, a2) -- Line: 99
    a1._stallAngleDeg = a2
end

function u53.SetTailFade(a1, a2) -- Line: 106
    a1._tailFadeIn = a2
end

function u53.SetControlFlow(a1, a2) -- Line: 114
    a1._ctlFlow = a2
end

function u53.SetTailplaneModelled(a1, a2) -- Line: 124
    a1._tailplaneModelled = not not a2
end

function u53.SetWingRateFlow(a1, a2) -- Line: 133
    a1._wingRateFlow = not not a2
end

function u53:_clR(a2) -- Line: 137
    if self._wingRateFlow then
        return self.config.CL_R_RESIDUAL or 0
    end

    return a2("CL_R")
end

function u53.SetWingDihedral(a1, a2) -- Line: 151
    a1._wingDihedral = a2 or 0
end

function u53:_clBeta(a2) -- Line: 155
    if 0.008726646259971648 < (math.abs(self._wingDihedral or 0)) then
        return self.config.CL_BETA_RESIDUAL or 0
    end

    return a2("CL_BETA")
end

function u53.SetRollAuthorityScale(a1, a2) -- Line: 162
    a1._rollAuthScale = math.clamp(a2 or 1, 0, 1)
end

function u53.SetStallSpeed(a1, a2) -- Line: 169
    a1._stallSpeedMS = a2
end

function u53.SetOverspeed(a1, a2) -- Line: 175
    a1._vneRatio = a2
end

function u53.SetMach(a1, a2) -- Line: 183
    a1._mach = a2 or 0
end

local function machControlMult(a1, a2) -- Line: 208
    local v1 = a1 or 0
    local v2 = math.min(a2 or 0.72, 1)

    if v1 <= v2 then
        return 1
    end

    return 1 - math.clamp((v1 - v2) / (1.05 - v2), 0, 1) * 0.55
end

function u53.SetMachCrit(a1, a2) -- Line: 218
    a1._machCrit = a2
end

function u53.SetPropwash(a1, a2) -- Line: 233
    a1._washDV2 = math.max(a2 or 0, 0)
end

local u75 = nil

function u53.GetCommand(a1) -- Line: 288
    local _cmd = a1._cmd

    if not _cmd then
        return 0, 0, 0
    end

    return _cmd.p, _cmd.r, _cmd.y
end

function u53.SetMouseAimCF(a1, a2) -- Line: 294
    if a2 then
        a1._mouseAimCF = a2
    end
end

function u53.SetAimCarried(a1, a2) -- Line: 304
    a1._aimCarried = a2 == true
end

function u53.SetAimFrozen(a1, a2) -- Line: 310
    a1._aimFrozen = a2 == true
end

function u53.SetGrounded(a1, a2) -- Line: 322
    a1._grounded = a2 == true
end

function u53.SetHasSpoilers(a1, a2) -- Line: 331
    a1._hasSpoilers = a2 == true
end

function u53.SetHeightAGL(a1, a2) -- Line: 338
    a1._heightAGL = a2
end

function u53.SetAirVelocity(a1, a2) -- Line: 355
    a1._airVelWorld = a2
end

function u53:SetFlightMode(a2) -- Line: 365; upvalues: FlightMode (val)
    self._lawWanted = FlightMode.clamp(a2)
    return self:_applyLaw(true)
end

function u53.SetLawCeiling(a1, a2) -- Line: 371; upvalues: FlightMode (val)
    local v1 = FlightMode.clamp(a2)

    if v1 == a1._lawCap then
        return false
    end

    a1._lawCap = v1
    local _flightMode = a1._flightMode

    a1:_applyLaw(false)

    return a1._flightMode ~= _flightMode
end

function u53:GetLawCeiling() -- Line: 380; upvalues: FlightMode (val)
    return self._lawCap or FlightMode.COUNT - 1
end

function u53:_applyLaw(a2) -- Line: 384; upvalues: FlightMode (val)
    local v1 = math.min(self._lawWanted or self._flightMode or FlightMode.ENVELOPE, (self:GetLawCeiling()))

    if not a2 and v1 == self._flightMode then
        return self._flightMode
    end

    self._flightMode = FlightMode.clamp(v1)

    if self._aim then
        self._aim.mode = self._flightMode
    end

    if self._aim then
        self._aim._altRef = nil
    end

    if self._aim and self._aim.indiPitch then
        self._aim.indiPitch:Reset()
        self._aim.indiRoll:Reset()
        self._aim:SetActuatorState(self._aimRampP or 0, self._aimRampR or 0)
    end

    return self._flightMode
end

function u53:GetFlightMode() -- Line: 411; upvalues: FlightMode (val)
    return self._flightMode or FlightMode.ENVELOPE
end

function u53.CycleFlightMode(a1) -- Line: 416; upvalues: FlightMode (val)
    local MANUAL = FlightMode.next(a1:GetFlightMode())

    if a1:GetLawCeiling() < MANUAL then
        MANUAL = FlightMode.MANUAL
    end

    return a1:SetFlightMode(MANUAL)
end

function u53.SetYoke(a1, a2) -- Line: 422
    a1._yoke = a2
end

function u53.SetExternalMoment(a1, a2) -- Line: 431
    a1._externalMoment = a2 or Vector3.new(0, 0, 0)
    a1._externalBase = a1._externalMoment
end

function u53.SetAileronHost(a1, a2) -- Line: 438
    a1._ailHost = a2
end

local u93 = {pitch = "Elevator", roll = "Ailerons", yaw = "Rudder"}

function u53:_surfaceAuthority() -- Line: 460; upvalues: Moments (val), u93 (val)
    local Attribute_2, Attribute_3, _ailHost, part, v1, v2

    if self._newAero then
        return Moments.surfaceAuthority(self)
    end

    local _surfGroups = self._surfGroups

    if not _surfGroups then
        local Attribute, Size, _pairs, parts, v3, v4, v5
        _surfGroups = {}

        for k, v in pairs(u93) do
            v5 = {total = 0, parts = {}}
            _pairs = pairs

            for k2, i in _pairs(
                self.heliModules and self.heliModules[v] or {}
            ) do
                Size = i.Size
                v3 = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z)
                parts = v5.parts
                v4 = {part = i, area = v3}
                Attribute = i:GetAttribute("TotalHealth") or i:GetAttribute("Health")
                v4.ref = Attribute

                table.insert(parts, v4)

                v5.total = v5.total + v3
            end

            if #v5.parts == 0 then
                warn(("[PlaneHi] no %s parts on this rig -- %s control disabled"):format(v, k))
            end

            _surfGroups[k] = v5
        end

        self._surfGroups = _surfGroups
    end

    local v6 = {}

    for k3, j in pairs(_surfGroups) do
        v2 = 0
        _ailHost = not (k3 ~= "roll") and self._ailHost or nil

        for i2, k4 in ipairs(j.parts) do
            part = k4.part

            if part.Parent then
                if not _ailHost or 0 < (_ailHost(part)) then
                    Attribute_2 = part:GetAttribute("Health")
                    Attribute_3 = part:GetAttribute("TotalHealth") or k4.ref

                    if Attribute_2 == nil or not (Attribute_2 <= 0) then
                        v2 = if Attribute_2 == nil or not Attribute_3 then
                            v2 + k4.area
                        else
                            if not (Attribute_3 <= 0) then
                                v2
                                    + k4.area
                                        * math.clamp(Attribute_2 / Attribute_3, 0, 1) ^ 2
                            else
                                v2 + k4.area
                    end
                end
            end
        end

        v1 = 0 < j.total and v2 / j.total or 0
        v6[k3] = v1
    end

    return v6
end

local function sampleCurve(a1, a2) -- Line: 511
    if a1 and not (#a1 < 2) then
        local v1, v2, v3

        if a2 <= a1[1].speed then
            return a1[1].mult
        end

        if a1[#a1].speed <= a2 then
            return a1[#a1].mult
        end

        local v4 = #a1 - 1
        local v5, v6 = a1, a2

        for i = 1, v4 do
            v1 = v5[i]
            v2 = v5[i + 1]

            if v1.speed <= v6 and v6 <= v2.speed then
                v3 = (v6 - v1.speed) / (v2.speed - v1.speed)
                return v1.mult + (v2.mult - v1.mult) * v3
            end
        end

        return 1
    end

    return 1
end

local function slewOf(a1) -- Line: 553; upvalues: u28 (val)
    if u28 then
        local Attribute = workspace:GetAttribute("TestActRate")

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    return a1.CS_MAX_SLEW or 6
end

local function ramp(a1, a2, a3, a4, a5, a6, a7) -- Line: 564
    local v1 = math.abs(a2)
    local v2 = math.abs(a1) < v1 and a3 or a4
    v1 = a7 and 1 - math.exp(-v2 * a5) or math.min(v2 * a5, 1)
    v2 = (a2 - a1) * v1

    if a6 then
        v1 = a6 * a5
        v2 = math.clamp(v2, -v1, v1)
    end

    return a1 + v2
end

local function altHeld() -- Line: 575; upvalues: UserInputService (val)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)
end

local function freecamActive() -- Line: 582
    return _G.freecam == false
end

function u53:_wasd(a2) -- Line: 586; upvalues: UserInputService (val), TextChatService (val), u28 (val)
    local config = self.config
    local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

    if not v1 then
        v1 = _G.freecam == false

        if not v1 then
            if not UserInputService:GetFocusedTextBox() then
                local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                v1 = false

                if ChatInputBarConfiguration ~= nil then
                    v1 = ChatInputBarConfiguration.IsFocused == true
                end
            else
                v1 = true
            end
        end
    end

    local v2 = (self._airVelWorld and self._airVelWorld.Magnitude or 0)
        * math.sqrt((math.clamp(self._airDensity or 1, 0.05, 4)))
    local v3 = 110
    local _stallSpeedMS = self._stallSpeedMS

    if _stallSpeedMS and _stallSpeedMS > 1 then
        local STUDS_PER_METER = config.STUDS_PER_METER
        v3 = math.max(v3, _stallSpeedMS * (math.sqrt((math.max(config.G_LIMIT_PITCH or 6, 1)))) * (STUDS_PER_METER or 3.57))
    end

    local v4 = 1

    if v3 < v2 then
        v4 = math.clamp((v3 / v2) ^ 2, 0.18, 1)
    end

    if self._dbg then
        local _dbg = self._dbg
        local _dbg_2 = self._dbg
        _dbg.qFeel = v4
        _dbg_2.qRef = v3
    end

    if self._aim then
        self._aim.qFeel = v4
    end

    v2 = (config.MANUAL_PITCH_GAIN or 1) * v4
    v4 = if v1 then
        0
    else
        UserInputService:IsKeyDown(Enum.KeyCode.W) and -v2
            or UserInputService:IsKeyDown(Enum.KeyCode.S) and v2 or 0
    local MANUAL_ROLL_GAIN = if v1 then
        0
    else
        if not UserInputService:IsKeyDown(Enum.KeyCode.A) then
            UserInputService:IsKeyDown(Enum.KeyCode.D) and -(config.MANUAL_ROLL_GAIN or 1.5)
                or 0
        else
            config.MANUAL_ROLL_GAIN or 1.5

    if u28 then
        local Attribute = workspace:GetAttribute("TestKeyRoll")

        if type(Attribute) == "number" then
            MANUAL_ROLL_GAIN = Attribute * (config.MANUAL_ROLL_GAIN or 1.5)
        end
    end

    self._rollKeyTarget = MANUAL_ROLL_GAIN / math.max(config.MANUAL_ROLL_GAIN or 1.5, 0.001)
    local MANUAL_YAW_GAIN = if v1 then
        0
    else
        if not UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            UserInputService:IsKeyDown(Enum.KeyCode.E) and -(config.MANUAL_YAW_GAIN or 1)
                or 0
        else
            config.MANUAL_YAW_GAIN or 1

    if not u28 then
        v1 = config.CS_MAX_SLEW or 6
    else
        local Attribute_2 = workspace:GetAttribute("TestActRate")
        v1 = if type(Attribute_2) ~= "number" then config.CS_MAX_SLEW or 6 else Attribute_2
    end

    local _pitchInput = self._pitchInput
    local _rampUp = self._rampUp
    local _rampDown = self._rampDown
    local v5 = math.abs(v4)
    v5 = math.min((math.abs(_pitchInput) < v5 and _rampUp or _rampDown) * a2, 1)
    local v6 = (v4 - _pitchInput) * v5

    if v1 then
        v5 = v1 * a2
        v6 = math.clamp(v6, -v5, v5)
    end

    self._pitchInput = _pitchInput + v6
    local _rollInput = self._rollInput
    local _rampUp_2 = self._rampUp
    local _rampDown_2 = self._rampDown
    local v7 = math.abs(MANUAL_ROLL_GAIN)
    v7 = math.min((math.abs(_rollInput) < v7 and _rampUp_2 or _rampDown_2) * a2, 1)
    v4 = (MANUAL_ROLL_GAIN - _rollInput) * v7

    if v1 then
        v7 = v1 * a2
        v4 = math.clamp(v4, -v7, v7)
    end

    self._rollInput = _rollInput + v4
    local _yawInput = self._yawInput
    local _rampUp_3 = self._rampUp
    local _rampDown_3 = self._rampDown
    v5 = math.abs(MANUAL_YAW_GAIN)
    v5 = math.min((math.abs(_yawInput) < v5 and _rampUp_3 or _rampDown_3) * a2, 1)
    v3 = (MANUAL_YAW_GAIN - _yawInput) * v5

    if v1 then
        v5 = v1 * a2
        v3 = math.clamp(v3, -v5, v5)
    end

    self._yawInput = _yawInput + v3
    local v8 = v2 > 0 and math.min(math.abs(self._pitchInput) / v2, 1) or 0

    return self._pitchInput, self._rollInput, self._yawInput, v8
end

function u53:_updateTrim(a2) -- Line: 710; upvalues: UserInputService (val), TextChatService (val)
    if not _G.overgNoLegacyKeys then
        local v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)
            or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)

        if v1 then
            v1 = _G.freecam == false

            if not v1 then
                if not UserInputService:GetFocusedTextBox() then
                    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                    v1 = false

                    if ChatInputBarConfiguration ~= nil then
                        v1 = ChatInputBarConfiguration.IsFocused == true
                    end
                else
                    v1 = true
                end

                if not v1 then
                    local config = self.config
                    local u44 = (config.TRIM_RATE or 0.3) * a2
                    local u46 = config.TRIM_MAX or 0.75
                    local _trim = self._trim
                    local u89 = false

                    if not UserInputService:IsKeyDown(Enum.KeyCode.X) then
                        local function nudge(a1, a2, a3)
                            -- Line: 725
                            -- upvalues: UserInputService (upval), u44 (val), u89 (ref), u46 (val)
                            local v1 = (UserInputService:IsKeyDown(a2) and -u44 or 0)
                                + (UserInputService:IsKeyDown(a3) and u44 or 0)

                            if v1 ~= 0 then
                                u89 = true
                            end

                            return (math.clamp(a1 + v1, -u46, u46))
                        end

                        local p = _trim.p
                        local W = Enum.KeyCode.W
                        local S = Enum.KeyCode.S
                        local v2 = (UserInputService:IsKeyDown(W) and -u44 or 0)
                            + (UserInputService:IsKeyDown(S) and u44 or 0)

                        if v2 ~= 0 then
                            u89 = true
                        end

                        _trim.p = math.clamp(p + v2, -u46, u46)
                        local r = _trim.r
                        local D = Enum.KeyCode.D
                        local A = Enum.KeyCode.A
                        v2 = (UserInputService:IsKeyDown(D) and -u44 or 0)
                            + (UserInputService:IsKeyDown(A) and u44 or 0)

                        if v2 ~= 0 then
                            u89 = true
                        end

                        _trim.r = math.clamp(r + v2, -u46, u46)
                        local y = _trim.y
                        local E = Enum.KeyCode.E
                        local Q = Enum.KeyCode.Q
                        v2 = (UserInputService:IsKeyDown(E) and -u44 or 0)
                            + (UserInputService:IsKeyDown(Q) and u44 or 0)

                        if v2 ~= 0 then
                            u89 = true
                        end

                        _trim.y = math.clamp(y + v2, -u46, u46)
                    elseif _trim.p ~= 0 or _trim.r ~= 0 or _trim.y ~= 0 then
                        _trim.p = 0
                        _trim.r = 0
                        _trim.y = 0
                        u89 = true
                    end

                    if u89 and 0.2 < time() - self._trimLastPrint then
                        self._trimLastPrint = time()
                        print(("[Trim] pitch %+.2f  roll %+.2f  yaw %+.2f"):format(_trim.p, _trim.r, _trim.y))
                    end
                end
            end
        end
    end
end

function u53:_controlEffectiveness(a2, a3, a4) -- Line: 774; upvalues: Moments (val), u75 (ref)
    if self._newAero then
        return Moments.effectiveness(self, a2, a3, a4)
    end

    local config = self.config
    local v1, v2, v3 = self:_refGeometry()
    local v4 = self:_inertiaAxes(a2)
    local v5 = math.max(v4 and v4.pitch or self:_inertia(a2) or 1, 0.001)
    local v6 = math.max(v4 and v4.roll or self:_inertia(a2) or 1, 0.001)
    local v7 = math.max(v4 and v4.yaw or self:_inertia(a2) or 1, 0.001)
    local v8 = 0.5 * (a3 or 1) * a4 * a4 * v1 * (config.MOMENT_SCALE or 1)
    local INDI_G_TRIM_PITCH = config.INDI_G_TRIM_PITCH or config.INDI_G_TRIM or 1
    local INDI_G_TRIM_ROLL = config.INDI_G_TRIM_ROLL or config.INDI_G_TRIM or 1
    local INDI_G_TRIM_YAW = config.INDI_G_TRIM_YAW or config.INDI_G_TRIM or 1

    local function d(a1) -- Line: 806; upvalues: config (val), u75 (upval)
        return not (config[a1] == nil) and config[a1] or u75[a1]
    end

    local v9 = self._mach or 0
    local v10 = math.min(self._machCrit or 0.72, 1)
    local v11 = if not (v9 <= v10) then
        1 - math.clamp((v9 - v10) / (1.05 - v10), 0, 1) * 0.55
    else
        1
    v9 = 0.5 * (a3 or 1) * (self._washDV2 or 0) * v1 * (config.MOMENT_SCALE or 1)
    v1 = math.max(v8, 1e-06)
    v10 = (v8 + v9 * 0.35) / v1
    local v12 = (v8 + v9 * 0.05) / v1
    v1 = 0

    if self._hasSpoilers then
        v1 = (math.abs(not (config.CL_SPOILERON == nil) and config.CL_SPOILERON or u75.CL_SPOILERON))
            * math.min(config.SPOILERON_GAIN or 0, 1)
    end

    local _surfAuth = self._surfAuth or {pitch = 1, roll = 1, yaw = 1}
    local v13 = 1
    local _ctlFlow = self._ctlFlow

    if _ctlFlow then
        v13 = math.max((math.clamp(1 - (_ctlFlow.finSep or 0), 0, 1)) * math.clamp(_ctlFlow.finQ or 1, 0, 1), 0.02)
    end

    local v14 = {
        pitch = (math.abs(not (config.CM_ELEV == nil) and config.CM_ELEV or u75.CM_ELEV))
            * (v8 + v9 * 0.35)
            * v3
            / (math.max(config.INERTIA_PITCH or 1, 0.01) * v5)
            * INDI_G_TRIM_PITCH
            * v11
            * math.max(_surfAuth.pitch, 0.02),
    }
    v14.roll = ((math.abs(not (config.CL_AIL == nil) and config.CL_AIL or u75.CL_AIL))
        * math.max(_surfAuth.roll, 0.02)
        + v1)
        * (v8 + v9 * 0.05)
        * v2
        / (math.max(config.INERTIA_ROLL or 1, 0.01) * v6)
        * INDI_G_TRIM_ROLL
        * v11
    v14.yaw = (math.abs(not (config.CN_RUD == nil) and config.CN_RUD or u75.CN_RUD))
        * (v8 + v9 * 0.55)
        * v2
        / (math.max(config.INERTIA_YAW or 1, 0.01) * v7)
        * INDI_G_TRIM_YAW
        * v11
        * math.max(_surfAuth.yaw, 0.02)
        * v13
    v14.washPitch = v10
    v14.washRoll = v12
    local _ctlFlow_2 = self._ctlFlow
    v10 = (math.abs(not (config.CN_RUD == nil) and config.CN_RUD or u75.CN_RUD))
        * (v8 + v9 * 0.55)
        * v2
        * v11
        * math.max(_surfAuth.yaw, 0.02)
        * v13
    local v15 = _ctlFlow_2
        and _ctlFlow_2.rateYaw
            and v10 > 1e-06 and math.clamp(-_ctlFlow_2.rateYaw / v10, -0.3, 0.3)
        or 0
    v14.rateYawRudder = v15
    local AIM_PITCH_REF_INERTIA = config.AIM_PITCH_REF_INERTIA or v4 and v4.pitchRef or v5
    v14.pitchInertiaRatio = v5 / math.max(AIM_PITCH_REF_INERTIA, 0.001)
    v14.pitchPhys = v14.pitch / math.max(INDI_G_TRIM_PITCH, 1e-06)
    v14.rollPhys = v14.roll / math.max(INDI_G_TRIM_ROLL, 1e-06)
    v14.yawPhys = v14.yaw / math.max(INDI_G_TRIM_YAW, 1e-06)

    return v14
end

function u53:_mouseAim(a2, a3, a4, a5, a6) -- Line: 914; upvalues: Moments (val), u28 (val)
    if not self._mouseAimCF then
        return 0, 0, 0
    end

    if self.config.MOUSE_AIM_MODE == "legacy" then
        return self:_mouseAsYokeLegacy(a2)
    end

    self._aim.airVel = self._airVelWorld
    self._aim.stallAngleDeg = self._stallAngleDeg
    self._aim.vneRatio = self._vneRatio
    self._aim.stallSpeedMS = self._stallSpeedMS
    self._aim.aimCarried = self._aimCarried == true
    self._aim.aimFrozen = self._aimFrozen == true
    self._aim.grounded = self._grounded == true
    self._aim.pilotYaw = self._yawInput or 0
    local v1 = self:_controlEffectiveness(a2, a6, (self._airVelWorld or a2.AssemblyLinearVelocity).Magnitude)
    local _bd = self._bd

    if _bd then
        local elev = _bd.elev
        local ail = _bd.ail
        v1.pitchLimit = elev
        v1.rollLimit = ail
    end

    if self._newAero then
        local v2 = Moments.power(self, a2)

        if 1e-06 < (math.abs(v2.yaw)) then
            v1.rudPerRate = -v2.dampYaw / v2.yaw
        end

        v1.yawLimit = v2.yawLimit
        local Attribute = u28 and workspace:GetAttribute("AimK_AIM_REAL_POWER")
            or self.config.AIM_REAL_POWER

        if Attribute == 1 or Attribute == true then
            local v3 = Moments.authority(self, a5, true)
            local v4 = math.max(v3.spd * v3.elevFlow, 0.05)
            local v5 = math.max(v3.spd * v3.ailFlow * (self._rollAuthScale or 1), 0.05)
            local v6 = math.max(v3.spd, 0.05)
            local v7 = v1.pitch * v4
            local pitchPhys = v1.pitchPhys and v1.pitchPhys * v4
            v1.pitch = v7
            v1.pitchPhys = pitchPhys
            v7 = v1.roll * v5
            local rollPhys = v1.rollPhys and v1.rollPhys * v5
            v1.roll = v7
            v1.rollPhys = rollPhys
            v7 = v1.yaw * v6
            local yawPhys = v1.yawPhys and v1.yawPhys * v6
            v1.yaw = v7
            v1.yawPhys = yawPhys
        end
    end

    return self._aim:Update(self._mouseAimCF, a2, a3, a4, a5, self._heightAGL, v1)
end

function u53:_mouseAsYokeLegacy(a2) -- Line: 984
    if not self._mouseAimCF then
        return 0, 0, 0
    end

    local config = self.config
    local v1 = a2.CFrame:VectorToObjectSpace(self._mouseAimCF.LookVector)
    local v2 = math.max(-v1.Z, 0.1)
    local v3 = v1.X / v2
    local v4 = v1.Y / v2
    v2 = math.sqrt(v3 * v3 + v4 * v4)

    if v2 > 1 then
        v3 = v3 / v2
        v4 = v4 / v2
    end

    local u33 = config.MOUSE_CURVE or 0.6
    v1 = config.BASE_PITCH_GAIN or 2
    local v5 = config.BASE_ROLL_GAIN or 1
    local v6 = config.MOUSE_PITCH_GAIN_MULTIPLIER or 1
    local v7 = config.MOUSE_ROLL_GAIN_MULTIPLIER or 1
    local v8 = config.GAIN_MULT or 1
    local v9 = config.YOKE_PITCH_SCALE or 0.8
    local v10 = config.YOKE_COORD_GAIN or 0.6

    local function curve(a1) -- Line: 1008; upvalues: u33 (val)
        return (math.sign(a1)) * (math.abs(a1)) ^ u33
    end

    local v11 = (math.sign(v4)) * math.abs(v4) ^ u33 * v1 * v8 * v6 * v9
    v9 = -((math.sign(v3)) * math.abs(v3) ^ u33) * v5 * v8 * v7
    local RightVector = a2.CFrame.RightVector
    v8 = math.atan2(RightVector.Y, (math.sqrt(RightVector.X * RightVector.X + RightVector.Z * RightVector.Z)))
    local v12 = math.max(a2.AssemblyLinearVelocity.Magnitude / (config.STUDS_PER_METER or 3.57), 1)
    v7 = math.sin(v8) * v10 * math.clamp(10 / v12, 0.2, 2)
    v10 = math.clamp(v12 / 15, 0, 1)
    v12 = v9 * 0.3 * (1 - v10)

    return v11, v9, v7 * v10 + v12
end

local function calcGForce(a1, a2) -- Line: 1037
    return a1:Cross(a2)
end

function u53:_gLimiter(a2, a3, a4) -- Line: 1041; upvalues: FlightMode (val)
    local config = self.config

    if a2.Magnitude < 0.01 or not FlightMode.gEnvelope(self:GetFlightMode()) then
        return 1
    end

    local v1 = (config.G_LIMIT or 9) * 9.81 * (config.STUDS_PER_METER or 3.57)
    local v2 = (config.G_LIMIT_PITCH or 6) * 9.81 * (config.STUDS_PER_METER or 3.57)
    local Unit = a2.Unit
    local v3 = Vector3.new(0 < Unit.X and v2 or v1, v1, v1)
    local v4 = (Vector3.new(Unit.X, Unit.Y, Unit.Z) * a3):Cross(a4)
    local Magnitude = v3.Magnitude
    local Magnitude_2 = v4.Magnitude

    if Magnitude < Magnitude_2 then
        return Magnitude / Magnitude_2
    end

    return 1
end

function u53._calcSteering(a1, a2, a3, a4, a5) -- Line: 1087
    local v1 = a4 - a3
    local v2 = a5 * a2

    return (math.clamp(v1, -v2, v2))
end

function u53:_measureLoad(a2, a3) -- Line: 1147
    local v1 = math.max(workspace.Gravity, 0.001)
    local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
    local v2 = os.clock()
    local _loadPrevV = self._loadPrevV
    local _loadPrevT = self._loadPrevT
    self._loadPrevV = AssemblyLinearVelocity
    self._loadPrevT = v2
    local _loadN = self._loadN or a3.UpVector.Y
    local _measDt = if not _loadPrevT then 0 else self._measDt or v2 - _loadPrevT or 0

    if _loadPrevV and _measDt > 0.0001 and _measDt < 0.25 then
        local v3 = (AssemblyLinearVelocity - _loadPrevV) / _measDt

        if v3.Magnitude < v1 * 30 then
            _loadN = _loadN
                + (((v3 + (Vector3.new(0, v1, 0))):Dot(a3.UpVector)) / v1 - _loadN)
                    * math.min(_measDt / 0.05, 1)
        end
    end

    self._loadN = _loadN

    return _loadN
end

function u53:_envelopeProtect(a2, a3, a4, a5, a6, a7, a8) -- Line: 1191; upvalues: FlightMode (val)
    local v1, v2
    local config = self.config
    local FlightMode_2 = self:GetFlightMode()

    if self._grounded then
        self._envPrevBank = nil
        self._envRollRate = 0

        return a4, a5
    end

    if config.ENV_BANK_PROTECT ~= false and FlightMode.bankProtect(FlightMode_2) then
        v1 = math.atan2(a2.RightVector.Y, a2.UpVector.Y)
        local v3 = v1 - (self._envPrevBank or v1)

        if v3 > 3.141592653589793 then
            v3 = v3 - 6.283185307179586
        elseif v3 < -3.141592653589793 then
            v3 = v3 + 6.283185307179586
        end

        v2 = a3 > 0 and v3 / a3 or 0
        self._envPrevBank = v1
        self._envRollRate = (self._envRollRate or 0)
            + (v2 - (self._envRollRate or 0)) * math.min(a3 / 0.1, 1)
        local _envRollRate = self._envRollRate
        v2 = if not (v1 >= 0) then -1 else 1
        local v4 = math.abs(v1)
        local v5 = math.rad(config.ENV_BANK_NEUTRAL_DEG or 33)
        local v6 = math.rad(config.ENV_BANK_MAX_DEG or 67)
        local v7 = v4 + v2 * _envRollRate * 0.3

        if 0 < a5 * v2 and v6 - 0.13962634015954636 < v7 then
            a5 = a5 * math.clamp((v6 - v7) / 0.13962634015954636, 0, 1)
        end

        if v6 < v4 and v4 < 2.356194490192345 then
            a5 = a5 - v2 * math.min((v4 - v6) * 2, 0.5)
        end

        if a7 and not a8 and v5 < v4 and v4 < 2.356194490192345 then
            a5 = a5
                + math.clamp(-v2 * (config.ENV_BANK_RETURN_GAIN or 1.2) * (v4 - v5) - 0.35 * _envRollRate, -0.5, 0.5)
        end

        self._envBank = math.deg(v1)
    end

    if config.ENV_SPEED_PROTECT ~= false
        and FlightMode.speedProtect(FlightMode_2)
        and self._vneRatio then
        v1 = math.clamp((self._vneRatio - (config.ENV_VMO_FRACTION or 0.95)) / math.max(config.ENV_OVERSPEED_BAND or 0.08, 0.001), 0, 1)

        if v1 > 0 then
            if a4 < 0 then
                a4 = a4 * (1 - v1)
            end

            if not a8 then
                a4 = a4 + v1 * (config.ENV_OVERSPEED_PULL or 0.15)
            end
        end

        self._envOvT = v1
    end

    if config.ENV_ALPHA_PROTECT ~= false
        and FlightMode.alphaProtect(FlightMode_2)
        and 10 < a6.Magnitude then
        v1 = math.atan2(-a6.Y, (math.max(-a6.Z, 0.1)))
        v2 = (math.rad(self._stallAngleDeg or config.STALL_ANGLE or 16))
            * (config.ENV_ALPHA_MAX_FRAC or 0.9)

        if a4 > 0 and v2 - 0.03490658503988659 < v1 then
            a4 = a4 * math.clamp((v2 - v1) / 0.03490658503988659, 0, 1)
        end

        if v2 < v1 then
            a4 = math.min(a4, -(config.ENV_ALPHA_PUSH_GAIN or 3) * (v1 - v2))
        end
    end

    return a4, a5
end

function u53:_gLimitPitch(a2, a3) -- Line: 1257; upvalues: FlightMode (val)
    local v1
    local config = self.config

    if not FlightMode.gEnvelope(self:GetFlightMode()) and not config.G_LIMIT_ALWAYS then
        return a2, a3
    end

    local v2 = config.G_LIMIT_PITCH or 6

    if v2 <= 0 then
        return a2, a3
    end

    local v3 = config.G_LIMIT_NEG or -3
    local v4 = math.clamp(config.G_LIMIT_FADE or 0.25, 0.01, 1)

    if a2 > 0 then
        local v5 = v2 * (1 - v4)

        if v5 < a3 then
            return a2 * math.clamp((v2 - a3) / (v2 - v5), 0, 1), a3
        end

        return a2, a3
    end

    if not (a2 < 0) then
        v1 = a2
    else
        local v6 = v3 * (1 - v4)
        v1 = if not (a3 < v6) then a2 else a2 * math.clamp((a3 - v3) / (v6 - v3), 0, 1)
    end

    return v1, a3
end

u75 = {
    CM_0 = 0,
    CM_ALPHA = -0.6,
    CM_Q = -14,
    CM_ELEV = 0.55,
    CN_BETA = 0,
    CN_BETA_FIN = 0,
    CN_R = -0.03,
    CN_RUD = 0.035,
    CL_BETA = 0.08,
    CL_P = -0.45,
    CL_R = 0.1,
    CL_SPOILERON = 0.04,
    CL_AIL = 0.07,
}

function u53:_refGeometry() -- Line: 1558
    local config = self.config
    local v1 = config.WING_AREA or 200
    local v2 = config.WING_ASPECT_RATIO or 6
    local WING_SPAN = config.WING_SPAN or math.sqrt((math.max(v2, 0.01)) * v1)
    local WING_CHORD = config.WING_CHORD or v1 / math.max(WING_SPAN, 0.01)

    return v1, WING_SPAN, WING_CHORD
end

function u53:_inertia(a2) -- Line: 1575; upvalues: Moments (val)
    if self._newAero then
        return Moments.inertia(self, a2)
    end

    if self._inertiaCache then
        return self._inertiaCache
    end

    local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
    local v1 = 0
    local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent

    if Parent then
        local err, success

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("BasePart") then
                success, err = pcall(function() -- Line: 1583; upvalues: v (val)
                    return v:GetMass()
                end)

                if success and err and err > 0 then
                    v1 = v1 + err * (v.Position - AssemblyCenterOfMass).Magnitude ^ 2
                end
            end
        end
    end

    self._inertiaCache = v1 > 0 and not (v1 == (1 / 0)) and v1 or nil

    return self._inertiaCache
end

function u53:_inertiaAxes(a2) -- Line: 1624; upvalues: Moments (val)
    local Attribute, Density, Size, Size_2, err, success, v1, v2, v3, v4, v5, v6, v7

    if self._newAero then
        return Moments.inertiaAxes(self, a2)
    end

    local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent
    local AssemblyMass = a2.AssemblyMass
    local v8 = false

    if self.config ~= nil then
        v8 = self.config.INERTIA_ASSEMBLY == true
    end

    if self._inertiaAxesCache
        and self._inertiaAxesMass == AssemblyMass
        and self._inertiaAxesWhole == v8 then
        return self._inertiaAxesCache
    end

    local CFrame_2 = a2.CFrame
    local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
    local v9 = 0
    local v10 = 0
    local v11 = 0
    local v12 = 0
    local ConnectedParts = if not v8 then
        if not Parent then {} else Parent:GetDescendants()
    else
        a2:GetConnectedParts(true)
    local v13 = self

    for i, v in ipairs(ConnectedParts) do
        if v:IsA("BasePart") and not v.Massless then
            success, err = pcall(function() -- Line: 1654; upvalues: v (val)
                return v:GetMass()
            end)

            if success and err and err > 0 then
                v1 = CFrame_2:VectorToObjectSpace(v.Position - AssemblyCenterOfMass)

                if v:GetAttribute("payload") == nil then
                    if not Parent or v:IsDescendantOf(Parent) then
                        Attribute = v:GetAttribute("auth_density")
                        Density = v.CurrentPhysicalProperties.Density
                        v4 = Attribute and Density > 0 and err * Attribute / Density or err
                        Size = v.Size
                        v12 = v12 + v4 * (v1.Y * v1.Y + v1.Z * v1.Z)
                        v2 = CFrame_2:VectorToObjectSpace(v.CFrame.RightVector)
                        v5 = CFrame_2:VectorToObjectSpace(v.CFrame.UpVector)
                        v6 = CFrame_2:VectorToObjectSpace(v.CFrame.LookVector)
                        v12 = v12
                            + v4
                                * ((Size.Y * Size.Y + Size.Z * Size.Z) * v2.X
                                    * v2.X
                                    + (Size.X * Size.X + Size.Z * Size.Z)
                                        * v5.X
                                        * v5.X
                                    + (Size.X * Size.X + Size.Y * Size.Y)
                                        * v6.X
                                        * v6.X)
                                / 12
                    end
                end

                v9 = v9 + err * (v1.Y * v1.Y + v1.Z * v1.Z)
                v10 = v10 + err * (v1.X * v1.X + v1.Z * v1.Z)
                v11 = v11 + err * (v1.X * v1.X + v1.Y * v1.Y)
                Size_2 = v.Size
                v2 = CFrame_2:VectorToObjectSpace(v.CFrame.RightVector)
                v3 = CFrame_2:VectorToObjectSpace(v.CFrame.UpVector)
                v4 = CFrame_2:VectorToObjectSpace(v.CFrame.LookVector)
                v5 = err * (Size_2.Y * Size_2.Y + Size_2.Z * Size_2.Z) / 12
                v6 = err * (Size_2.X * Size_2.X + Size_2.Z * Size_2.Z) / 12
                v7 = err * (Size_2.X * Size_2.X + Size_2.Y * Size_2.Y) / 12
                v9 = v9
                    + (v5 * v2.X * v2.X + v6 * v3.X * v3.X
                        + v7 * v4.X * v4.X)
                v10 = v10
                    + (v5 * v2.Y * v2.Y + v6 * v3.Y * v3.Y
                        + v7 * v4.Y * v4.Y)
                v11 = v11
                    + (v5 * v2.Z * v2.Z + v6 * v3.Z * v3.Z
                        + v7 * v4.Z * v4.Z)
            end
        end
    end

    if not (v9 <= 0) and v9 == v9 and v9 ~= (1 / 0) then
        local v14 = {pitch = v9, yaw = v10, roll = v11}
        v14.pitchRef = v12 > 0 and v12 or v9
        v13._inertiaAxesCache = v14
        v13._inertiaAxesMass = AssemblyMass
        v13._inertiaAxesWhole = v8

        return v13._inertiaAxesCache
    end

    return nil
end

function u53:_cmAlpha() -- Line: 1716
    local config = self.config

    if self._tailplaneModelled then
        return config.CM_ALPHA_RESIDUAL or 0
    end

    return config.CM_ALPHA or 0
end

function u53:_cmQ() -- Line: 1725
    local config = self.config

    if self._tailplaneModelled then
        return config.CM_Q_RESIDUAL or -2
    end

    return config.CM_Q or 0
end

function u53._getAeroTorque(a1, a2) -- Line: 1733
    local AeroTorque = a2:FindFirstChild("AeroTorque")

    if AeroTorque and AeroTorque:IsA("Torque") then
        return AeroTorque
    end

    local AeroAttachment = a2:FindFirstChild("AeroAttachment")

    if not AeroAttachment then
        AeroAttachment = Instance.new("Attachment")
        AeroAttachment.Name = "AeroAttachment"
        AeroAttachment.Parent = a2
    end

    local Torque = Instance.new("Torque")
    Torque.Name = "AeroTorque"
    Torque.RelativeTo = Enum.ActuatorRelativeTo.World
    Torque.Attachment0 = AeroAttachment
    Torque.Parent = a2

    return Torque
end

local function newDampEst() -- Line: 1763
    return {num = 0, den = 0, on = false, k = 0}
end

local function dampingUnstable(a1, a2, a3, a4, a5) -- Line: 1767
    if a1.tl == nil then
        a1.tl = a2
        a1.wl = a3
    end

    local v1 = 1 - math.exp(-a5 / 0.3)
    a1.tl = a1.tl + (a2 - a1.tl) * v1
    a1.wl = a1.wl + (a3 - a1.wl) * v1
    local v2 = a2 - a1.tl
    local v3 = a3 - a1.wl
    v1 = math.exp(-a5 / 0.5)
    a1.num = a1.num * v1 - v2 * v3
    a1.den = a1.den * v1 + v3 * v3
    v3 = 1e-12 < a1.den and a1.num / a1.den * a5 / a4 or 0

    if v3 ~= v3 then
        v3 = 0
    end

    a1.k = v3

    if not a1.on then
        a1.on = v3 > 1
    else
        a1.on = v3 > 0.8
    end

    return a1.on
end

function u53:WriteAeroMoment(a2, a3, a4, a5, a6) -- Line: 1798; upvalues: Moments (val), dampingUnstable (val)
    local v1, v2, v3, v4, v5

    if self._newAero then
        return Moments.write(self, a2, a3, a4, a5, a6)
    end

    local config = self.config
    local v6 = a6 or Vector3.new(0, 0, 0)
    local v7 = config.INERTIA_PITCH or 1
    local v8 = config.INERTIA_YAW or 1
    local v9 = config.INERTIA_ROLL or 1

    if v7 ~= 1 or v8 ~= 1 or v9 ~= 1 then
        v1 = Vector3.new(math.max(v7, 0.01), math.max(v8, 0.01), (math.max(v9, 0.01)))
        a3 = a3 / v1
        v6 = v6 / v1
    end

    if a4 and a5 and a5 > 0 then
        v1 = self:_inertiaAxes(a2)

        if v1 then
            local _dampK = self._dampK

            if not _dampK then
                self._dampK = {
                    {num = 0, den = 0, on = false, k = 0},
                    {num = 0, den = 0, on = false, k = 0},
                    {num = 0, den = 0, on = false, k = 0},
                }
            end

            local function implicitAxis(a1, a2, a3, a4) -- Line: 1916; upvalues: dampingUnstable (upval), a5 (val)
                if a4 <= 0 then
                    return a2
                end

                if dampingUnstable(a1, a2, a3, a4, a5) and not (0 <= a2 * a3) then
                    local v1 = a4 * math.abs(a3) / a5

                    if math.abs(a2) <= v1 then
                        return a2
                    end

                    return a2 > 0 and v1 or -v1
                end

                return a2
            end

            v2 = a3 - v6
            v4 = _dampK[1]
            local X = v2.X
            local X_2 = a4.X
            local pitch = v1.pitch

            if pitch <= 0 or not dampingUnstable(v4, X, X_2, pitch, a5) then
                v3 = X
            elseif not (0 <= X * X_2) then
                local v10 = pitch * math.abs(X_2) / a5
                v3 = if not (math.abs(X) <= v10) then X > 0 and v10 or -v10 else X
            else
                v3 = X
            end

            v5 = _dampK[2]
            local Y = v2.Y
            local Y_2 = a4.Y
            local yaw = v1.yaw

            if yaw <= 0 or not dampingUnstable(v5, Y, Y_2, yaw, a5) then
                v4 = Y
            elseif not (0 <= Y * Y_2) then
                local v11 = yaw * math.abs(Y_2) / a5
                v4 = if not (math.abs(Y) <= v11) then Y > 0 and v11 or -v11 else Y
            else
                v4 = Y
            end

            local v12 = _dampK[3]
            local Z = v2.Z
            local Z_2 = a4.Z
            local roll = v1.roll

            if roll <= 0 or not dampingUnstable(v12, Z, Z_2, roll, a5) then
                v5 = Z
            elseif not (0 <= Z * Z_2) then
                local v13 = roll * math.abs(Z_2) / a5
                v5 = if not (math.abs(Z) <= v13) then Z > 0 and v13 or -v13 else Z
            else
                v5 = Z
            end

            a3 = Vector3.new(v3, v4, v5) + v6
        end
    end

    self._gyroCorr = Vector3.new(0, 0, 0)

    if a4 and config.GYRO_CORRECTION ~= false then
        if v7 ~= v8 or v8 ~= v9 then
            v1 = self:_inertiaAxes(a2)

            if v1 then
                local v14 = math.max(v7, 0.01)
                local v15 = math.max(v8, 0.01)
                v2 = math.max(v9, 0.01)
                local v16 = Vector3.new(v1.pitch * a4.X, v1.yaw * a4.Y, v1.roll * a4.Z)
                v3 = Vector3.new(v14 * v1.pitch * a4.X, v15 * v1.yaw * a4.Y, v2 * v1.roll * a4.Z)
                v4 = a4:Cross(v16)
                v5 = a4:Cross(v3)
                v3 = v4 - Vector3.new(v5.X / v14, v5.Y / v15, v5.Z / v2)
                a3 = a3 + v3
                self._gyroCorr = v3
            end
        end
    end

    v9 = self:_inertia(a2)
    local MOMENT_CLAMP = config.MOMENT_CLAMP or v9 and v9 * (config.MAX_ANG_ACCEL or 8) or nil
    v9 = false

    if MOMENT_CLAMP and MOMENT_CLAMP < a3.Magnitude then
        a3 = a3.Unit * MOMENT_CLAMP
        v9 = true
    end

    v8 = self:_getAeroTorque(a2)
    v8.Torque = a2.CFrame:VectorToWorldSpace(a3)

    return a3, v9
end

function u53:_applyMoments(a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 1986
    -- upvalues: Moments (val), u28 (val), u75 (ref)
    local CL_AIL, CL_P, CM_0, CM_ELEV, CN_BETA, CN_BETA_FIN, CN_R, CN_RUD, v1, v2

    if self._newAero then
        return Moments.apply(self, a2, a3, a4, a5, a6, a7, a8, a9)
    end

    local config = self.config

    local function d(a1) -- Line: 1992; upvalues: u28 (upval), config (val), u75 (upval)
        if u28 then
            local Attribute = workspace:GetAttribute("Deriv_" .. a1)

            if type(Attribute) == "number" then
                return Attribute
            end
        end

        return not (config[a1] == nil) and config[a1] or u75[a1]
    end

    local v3, v4, v5 = self:_refGeometry()
    local v6 = self._externalMoment or Vector3.new(0, 0, 0)
    local Magnitude = a4.Magnitude

    if Magnitude < 1 then
        v1, v2 = self:WriteAeroMoment(a2, v6, a3, self._dt)
        local _dbg = self._dbg

        if not _dbg then
            self._dbg = {}
        end

        _dbg.alpha = 0
        _dbg.beta = 0
        _dbg.qbar = 0
        _dbg.Cm = 0
        _dbg.Cn = 0
        _dbg.Cl = 0
        _dbg.deriv = Vector3.new(0, 0, 0)
        _dbg.geo = v6
        _dbg.total = v1
        _dbg.clamped = v2
        _dbg.dampK = self._dampK
        _dbg.inertiaAxes = self:_inertiaAxes(a2)

        return
    end

    v1 = math.atan2(-a4.Y, -a4.Z)
    v2 = math.atan2(a4.X, -a4.Z)
    local X_2 = a3.X
    local Y = a3.Y
    local Z_3 = a3.Z
    local u79 = math.max(Magnitude, config.RATE_REF_MIN_SPEED or 30)
    local u81 = config.RATE_HAT_CLAMP or 0.5

    local function hat(a1, a2) -- Line: 2073; upvalues: u79 (val), u81 (val)
        return (math.clamp(a1 * a2 / (u79 * 2), -u81, u81))
    end

    local v7 = math.clamp(X_2 * v5 / (u79 * 2), -u81, u81)
    local v8 = math.clamp(Y * v4 / (u79 * 2), -u81, u81)
    local v9 = math.clamp(Z_3 * v4 / (u79 * 2), -u81, u81)
    local _ctlFlow = self._ctlFlow
    local STALL_STATIC_MULT = _ctlFlow
        and _ctlFlow.wingSep ~= nil and math.clamp(1 - _ctlFlow.wingSep, 0, 1)
        or (if not a9 then 1 else config.STALL_STATIC_MULT or 0.25)
    local v10 = config.INCIDENCE_CLAMP or 0.45
    local v11 = math.clamp(math.sin(v1), -v10, v10)
    local v12 = math.clamp(math.sin(v2), -v10, v10)
    v10 = 0

    if a9 then
        local _stallAngleDeg = self._stallAngleDeg or config.STALL_ANGLE or 16
        local SPIN_FULL_DEPTH = config.SPIN_FULL_DEPTH
        v10 = math.clamp((math.abs((math.deg(v1))) - _stallAngleDeg) / (SPIN_FULL_DEPTH or 12), 0, 1)
    end

    local v13 = (config.SPIN_AUTOROTATION or 0) * v10

    if not u28 then
        CL_P = not (config.CL_P == nil) and config.CL_P or u75.CL_P
    else
        local Attribute = workspace:GetAttribute("Deriv_CL_P")
        CL_P = if type(Attribute) ~= "number" then
            not (config.CL_P == nil) and config.CL_P or u75.CL_P
        else
            Attribute
    end

    local v14 = CL_P * (1 - 2 * v13)
    local _tailFadeIn = self._tailFadeIn or 1 - (config.SPIN_TAIL_FADE or 0.75) * v10
    local v15 = config.STALL_BREAK_RANGE or 4
    local v16 = 0

    if a9 then
        local _stallAngleDeg_2 = self._stallAngleDeg or config.STALL_ANGLE or 15
        v16 = math.clamp((math.abs((math.deg(v1))) - _stallAngleDeg_2) / v15, 0, 1)
    end

    v15 = -(config.STALL_PITCH_BREAK or 0) * v16 * _tailFadeIn
    local v17 = self._mach or 0
    local v18 = math.min(self._machCrit or 0.72, 1)
    local v19 = if not (v17 <= v18) then
        1 - math.clamp((v17 - v18) / (1.05 - v18), 0, 1) * 0.55
    else
        1

    if not u28 then
        CM_0 = not (config.CM_0 == nil) and config.CM_0 or u75.CM_0
    else
        local Attribute_2 = workspace:GetAttribute("Deriv_CM_0")
        CM_0 = if type(Attribute_2) ~= "number" then
            not (config.CM_0 == nil) and config.CM_0 or u75.CM_0
        else
            Attribute_2
    end

    v17 = CM_0 + self:_cmAlpha() * v11 * _tailFadeIn + self:_cmQ() * v7 + v15

    if not u28 then
        CM_ELEV = not (config.CM_ELEV == nil) and config.CM_ELEV or u75.CM_ELEV
    else
        v11 = workspace:GetAttribute("Deriv_CM_ELEV")
        CM_ELEV = if type(v11) ~= "number" then
            not (config.CM_ELEV == nil) and config.CM_ELEV or u75.CM_ELEV
        else
            v11
    end

    v15 = CM_ELEV * a6 * v19
    v7 = math.abs((math.asin((math.clamp(v12, -1, 1)))))
    v18 = math.rad(config.RUDDER_BETA_LIMIT or 18)
    local v20 = 1

    if 0 < a8 * v12 then
        v20 = math.clamp(1 - (v7 / v18) ^ 2, 0, 1)
    end

    local finQ = _ctlFlow and _ctlFlow.finQ or _tailFadeIn

    if not u28 then
        CN_BETA = not (config.CN_BETA == nil) and config.CN_BETA or u75.CN_BETA
    else
        v7 = workspace:GetAttribute("Deriv_CN_BETA")
        CN_BETA = if type(v7) ~= "number" then
            not (config.CN_BETA == nil) and config.CN_BETA or u75.CN_BETA
        else
            v7
    end

    local v21 = CN_BETA * v12 * STALL_STATIC_MULT

    if not u28 then
        CN_BETA_FIN = not (config.CN_BETA_FIN == nil) and config.CN_BETA_FIN
            or u75.CN_BETA_FIN
    else
        local v22 = workspace:GetAttribute("Deriv_CN_BETA_FIN")
        CN_BETA_FIN = if type(v22) ~= "number" then
            not (config.CN_BETA_FIN == nil) and config.CN_BETA_FIN or u75.CN_BETA_FIN
        else
            v22
    end

    local v23 = v21 + CN_BETA_FIN * v12 * finQ

    if not u28 then
        CN_R = not (config.CN_R == nil) and config.CN_R or u75.CN_R
    else
        local Attribute_3 = workspace:GetAttribute("Deriv_CN_R")
        CN_R = if type(Attribute_3) ~= "number" then
            not (config.CN_R == nil) and config.CN_R or u75.CN_R
        else
            Attribute_3
    end

    v13 = v23 + CN_R * v8 * finQ

    if not u28 then
        CN_RUD = not (config.CN_RUD == nil) and config.CN_RUD or u75.CN_RUD
    else
        local Attribute_4 = workspace:GetAttribute("Deriv_CN_RUD")
        CN_RUD = if type(Attribute_4) ~= "number" then
            not (config.CN_RUD == nil) and config.CN_RUD or u75.CN_RUD
        else
            Attribute_4
    end

    v18 = CN_RUD * a8 * v20 * v19
    v23 = self:_clBeta(d) * v12 * STALL_STATIC_MULT + v14 * v9 * 0.25
        + self:_clR(d) * v8 * STALL_STATIC_MULT
        + 0
    v14 = 0

    if self._hasSpoilers then
        local CL_SPOILERON

        if not u28 then
            CL_SPOILERON = not (config.CL_SPOILERON == nil) and config.CL_SPOILERON
                or u75.CL_SPOILERON
        else
            v12 = workspace:GetAttribute("Deriv_CL_SPOILERON")
            CL_SPOILERON = if type(v12) ~= "number" then
                not (config.CL_SPOILERON == nil) and config.CL_SPOILERON or u75.CL_SPOILERON
            else
                v12
        end

        v14 = CL_SPOILERON * math.clamp(a7 * (config.SPOILERON_GAIN or 0), -1, 1) * v19
    end

    if not u28 then
        CL_AIL = not (config.CL_AIL == nil) and config.CL_AIL or u75.CL_AIL
    else
        v9 = workspace:GetAttribute("Deriv_CL_AIL")
        CL_AIL = if type(v9) ~= "number" then
            not (config.CL_AIL == nil) and config.CL_AIL or u75.CL_AIL
        else
            v9
    end

    local v24 = CL_AIL * a7 * v19 + v14
    v19 = 0.5 * (a5 or 1) * Magnitude * Magnitude * v3 * (config.MOMENT_SCALE or 1)
    v8 = 0.5 * (a5 or 1) * (self._washDV2 or 0) * v3 * (config.MOMENT_SCALE or 1)
    local v25 = v19 + v8 * 0.35
    v3 = v19 + v8 * 0.55
    local v26 = v19 + v8 * 0.05
    v21 = Vector3.new((v17 * v19 + v15 * v25) * v5, (v13 * v19 + v18 * v3) * v4, (v23 * v19 + v24 * v26) * v4)
    local v27, v28 = self:WriteAeroMoment(a2, v21 + v6, a3, self._dt, (Vector3.new(v15 * v25 * v5, v18 * v3 * v4, v24 * v26 * v4)))
    local _dbg_2 = self._dbg

    if not _dbg_2 then
        self._dbg = {}
    end

    _dbg_2.alpha = v1
    _dbg_2.beta = v2
    _dbg_2.qbar = v19
    local v29 = v17 + v15
    local v30 = v13 + v18
    local v31 = v23 + v24
    _dbg_2.Cm = v29
    _dbg_2.Cn = v30
    _dbg_2.Cl = v31
    _dbg_2.wash = v19 > 1e-06 and v8 * 0.35 / v19 or 0
    _dbg_2.mach = self._mach or 0
    _dbg_2.deriv = v21
    _dbg_2.geo = v6
    _dbg_2.total = v27
    _dbg_2.trim = self._trim
    _dbg_2.clamped = v28
    _dbg_2.dampK = self._dampK
    _dbg_2.gyroCorr = self._gyroCorr
    _dbg_2.inertiaAxes = self:_inertiaAxes(a2)
    _dbg_2.spin = v10
    _dbg_2.breakDepth = v16
    _dbg_2.rudFade = v20
    _dbg_2.ctlMoment = Vector3.new(v15 * v25 * v5, v18 * v3 * v4, v24 * v26 * v4)
    _dbg_2.ctlSpoilRoll = v14 * v26 * v4
end

function u53.ApplyToForces(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 2487
    -- upvalues: YokeLaw (val), u28 (val), Moments (val), FlightMode (val), sampleCurve (val)
    local AssemblyMass, Attribute, Attribute_2, CFrame_2, ControlVector, RightVector, Stick, Stick_2,
        TURN_ACCEL_PITCH, TURN_ACCEL_ROLL, TURN_ACCEL_YAW, TURN_SPEED_PITCH, TURN_SPEED_ROLL, TURN_SPEED_YAW, Unit, X,
        Y_2, Z_3, _aim, _aimRampP_2, _aimRampR_2, _aimRampY, _aim_2, _aim_3, _aim_5, _aim_6, _airVelWorld,
        _airVelWorld_2, _airVelWorld_3, _bd, _cmd, _ctlFlow, _envRollReleased, _rampDown, _rampUp, _stallSpeedMS,
        _yoke, _yokeLaw, _yokeLaw_2, _yokeLaw_3, _yokeRampP, _yokeRampR, _yokeStickR, ail, assistAcc, bankErr, bd,
        breakDepth, config, elev, maxSep, mix, p_2, pitch, r_3, roll, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33,
        v34, v35, v36, y_2, yaw
    local dispatch = 0

    while true do
        if dispatch < 152 then
            if dispatch < 76 then
                if dispatch < 38 then
                    if dispatch < 19 then
                        if dispatch < 9 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        a1._lawOwnsNow = false
                                        debug.profilebegin("Plane.ControlSurfaces:ApplyToForces")

                                        config = a1.config
                                        CFrame_2 = a2.CFrame
                                        a1._dt = a1._simDt or a8
                                        dispatch = if not a1._simDt then 2 else 1
                                    else
                                        v1 = a8
                                        dispatch = 3
                                    end
                                elseif dispatch < 3 then
                                    v1 = nil
                                    dispatch = 3
                                else
                                    a1._measDt = v1
                                    dispatch = if not a1._aim then 5 else 4
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    a1._aim.effMass = a6
                                    dispatch = 5
                                else
                                    v1 = a1:_surfaceAuthority()
                                    a1._surfAuth = v1
                                    dispatch = if not a1._dbg then 7 else 6
                                end
                            elseif dispatch < 7 then
                                a1._dbg.surf = v1
                                dispatch = 7
                            elseif dispatch < 8 then
                                pitch = v1.pitch
                                roll = v1.roll
                                yaw = v1.yaw
                                v1 = math.clamp((a4 - (config.CS_MIN_SPEED or 2)) / ((config.CS_FULL_SPEED or 18) - (config.CS_MIN_SPEED or 2)), 0, 1)
                                _ctlFlow = a1._ctlFlow
                                dispatch = if not _ctlFlow then 9 else 8
                            else
                                v5 = (math.clamp(1 - (_ctlFlow.tailSep or 0), 0, 1))
                                    * math.clamp(_ctlFlow.tailQ or 1, 0, 1)
                                dispatch = if v5 then 10 else 9
                            end
                        elseif dispatch < 14 then
                            if dispatch < 11 then
                                if dispatch < 10 then
                                    v5 = 1
                                    dispatch = 10
                                else
                                    dispatch = if not _ctlFlow then 12 else 11
                                end
                            elseif dispatch < 12 then
                                v6 = math.clamp(1 - (_ctlFlow.ailSep or 0), 0, 1)
                                dispatch = if v6 then 13 else 12
                            elseif dispatch < 13 then
                                v6 = 1
                                dispatch = 13
                            else
                                v7 = pitch * v1 * v5
                                v5 = roll * v6 * v1 * (a1._rollAuthScale or 1)
                                dispatch = if not _ctlFlow then 15 else 14
                            end
                        elseif dispatch < 16 then
                            if dispatch < 15 then
                                v6 = (math.clamp(1 - (_ctlFlow.finSep or 0), 0, 1))
                                    * math.clamp(_ctlFlow.finQ or 1, 0, 1)
                                dispatch = if v6 then 16 else 15
                            else
                                v6 = 1
                                dispatch = 16
                            end
                        elseif dispatch < 17 then
                            v2 = yaw * v1 * v6
                            v8 = 1
                            v9 = 1
                            v10 = 1
                            _stallSpeedMS = a1._stallSpeedMS
                            dispatch = if config.CS_BLOWDOWN == false then 22 else 17
                        else
                            dispatch = if dispatch < 18 then
                                if not _stallSpeedMS then 22 else 18
                            else
                                if not (_stallSpeedMS > 1) then 22 else 19
                        end
                    elseif dispatch < 28 then
                        if dispatch < 23 then
                            if dispatch < 21 then
                                dispatch = if dispatch < 20 then
                                    if not a4 then 22 else 20
                                else
                                    if not (a4 > 1) then 22 else 21
                            elseif dispatch < 22 then
                                v3 = _stallSpeedMS
                                    * math.sqrt((math.max(config.G_LIMIT_PITCH or 6, 1)))

                                function bd(a1) -- Line: 2622; upvalues: a4 (val)
                                    local v1 = a1 / a4
                                    return (math.min(1, v1 * v1))
                                end

                                v12 = v3 * (config.CS_BLOWDOWN_ELEV or 1.1) / a4
                                v8 = math.min(1, v12 * v12)
                                v12 = v3 * 1.3 / a4
                                v9 = math.min(1, v12 * v12)
                                v12 = v3 * (config.CS_BLOWDOWN_RUD or 1) / a4
                                v10 = math.min(1, v12 * v12)
                                dispatch = 22
                            else
                                a1._bd = {elev = v8, ail = v9, rud = v10}
                                a1._airDensity = a9
                                v14, v15, v16, v17 = a1:_wasd(a8)
                                dispatch = if not (0.02 < (math.abs(v15))) then 25 else 23
                            end
                        elseif dispatch < 25 then
                            if dispatch < 24 then
                                a1._rollKeyOn = true
                                dispatch = if not a1._aim then 28 else 24
                            else
                                a1._aim._rollReleasedAt = nil
                                dispatch = 28
                            end
                        elseif dispatch < 26 then
                            dispatch = if not a1._rollKeyOn then 28 else 26
                        elseif dispatch < 27 then
                            a1._rollKeyOn = false
                            dispatch = if not a1._aim then 28 else 27
                        else
                            a1._aim._rollReleasedAt = os.clock()
                            dispatch = 28
                        end
                    elseif dispatch < 33 then
                        if dispatch < 30 then
                            if dispatch < 29 then
                                _yoke = a1._yoke
                                dispatch = if not _yoke then 30 else 29
                            else
                                _yoke = a1._yoke:IsEnabled()
                                dispatch = 30
                            end
                        elseif dispatch < 31 then
                            dispatch = if config.MOUSE_AIM_ENABLED ~= false then 32 else 31
                        else
                            v19 = not (dispatch < 32)
                            dispatch = 33
                        end
                    elseif dispatch < 35 then
                        if dispatch < 34 then
                            RightVector = CFrame_2.RightVector
                            v20 = (math.sin((math.atan2(RightVector.Y, (math.sqrt(RightVector.X * RightVector.X + RightVector.Z * RightVector.Z))))))
                                * (config.COORD_RUDDER_GAIN or 0.1)
                                * math.clamp(a4 / 30, 0, 1)
                            dispatch = if not _yoke then 84 else 34
                        else
                            ControlVector = a1._yoke:GetControlVector(config, a2, config.PITCH_CLAMP or 1, config.ROLL_CLAMP or 1, config.YAW_CLAMP or 1, v16)
                            X = ControlVector.X
                            Z_3 = ControlVector.Z
                            Y_2 = ControlVector.Y
                            dispatch = if config.YOKE_LAW == "direct" then 234 else 35
                        end
                    elseif dispatch < 36 then
                        _yokeLaw = a1._yokeLaw
                        dispatch = if _yokeLaw then 37 else 36
                    elseif dispatch < 37 then
                        _yokeLaw = YokeLaw.new(config)
                        dispatch = 37
                    else
                        a1._yokeLaw = _yokeLaw
                        dispatch = if a1._yokeWasOn then 39 else 38
                    end
                elseif dispatch < 57 then
                    if dispatch < 47 then
                        if dispatch < 42 then
                            if dispatch < 40 then
                                if dispatch < 39 then
                                    a1._yokeLaw:Reset()

                                    dispatch = 39
                                else
                                    Stick, Stick_2 = a1._yoke:GetStick(config)
                                    v22 = math.clamp(Stick + v14, -1, 1)
                                    v23 = math.clamp(Stick_2 + v15, -1, 1)
                                    a1._yokeStickR = v23
                                    _airVelWorld = a1._airVelWorld
                                    dispatch = if _airVelWorld then 41 else 40
                                end
                            elseif dispatch < 41 then
                                _airVelWorld = a2.AssemblyLinearVelocity
                                dispatch = 41
                            else
                                v21 = a1:_controlEffectiveness(a2, a9, _airVelWorld.Magnitude)
                                _bd = a1._bd
                                dispatch = if not _bd then 43 else 42
                            end
                        elseif dispatch < 44 then
                            if dispatch < 43 then
                                elev = _bd.elev
                                ail = _bd.ail
                                v21.pitchLimit = elev
                                v21.rollLimit = ail
                                dispatch = 43
                            else
                                _cmd = a1._cmd
                                _yokeLaw_2 = a1._yokeLaw
                                v27 = v22
                                v28 = v23
                                v29 = {cf = CFrame_2}
                                _airVelWorld_2 = a1._airVelWorld
                                dispatch = if _airVelWorld_2 then 45 else 44
                            end
                        elseif dispatch < 45 then
                            _airVelWorld_2 = a2.AssemblyLinearVelocity
                            dispatch = 45
                        elseif dispatch < 46 then
                            v29.vel = _airVelWorld_2
                            v29.angVel = a3
                            v29.dt = a8
                            v29.spm = config.STUDS_PER_METER or 3.57
                            dispatch = if a1._grounded == true then 47 else 46
                        else
                            v30 = false
                            dispatch = 48
                        end
                    elseif dispatch < 52 then
                        if dispatch < 49 then
                            if dispatch < 48 then
                                v30 = true
                                dispatch = 48
                            else
                                v29.grounded = v30
                                v29.eff = v21
                                v29.stallDeg = a1._stallAngleDeg
                                dispatch = if not _cmd then 50 else 49
                            end
                        elseif dispatch < 50 then
                            v30 = _cmd.p - a1._trim.p
                            dispatch = if v30 then 51 else 50
                        elseif dispatch < 51 then
                            v30 = nil
                            dispatch = 51
                        else
                            v29.uP = v30
                            dispatch = if not _cmd then 53 else 52
                        end
                    elseif dispatch < 54 then
                        if dispatch < 53 then
                            v30 = _cmd.r - a1._trim.r
                            dispatch = if v30 then 54 else 53
                        else
                            v30 = nil
                            dispatch = 54
                        end
                    elseif dispatch < 55 then
                        v29.uR = v30
                        v25, v26 = _yokeLaw_2:Step(v27, v28, v29)
                        X = v25
                        Z_3 = v26
                        _yokeLaw_3 = a1._yokeLaw
                        dispatch = if not _yokeLaw_3._active then 83 else 55
                    elseif dispatch < 56 then
                        v22 = config.CS_RAMP_UP_FBW or 16
                        v21 = config.CS_RAMP_DOWN_FBW or 20
                        dispatch = if not u28 then 58 else 56
                    else
                        Attribute = workspace:GetAttribute("TestActRate")
                        dispatch = if type(Attribute) ~= "number" then 58 else 57
                    end
                elseif dispatch < 66 then
                    if dispatch < 61 then
                        if not (dispatch < 59) then
                            dispatch = if dispatch < 60 then
                                if not a1._yokeWasOn then 61 else 60
                            else
                                if a1._yokeRampP ~= nil then 68 else 61
                        else
                            v25 = if dispatch < 58 then Attribute else config.CS_MAX_SLEW or 6
                            dispatch = 59
                        end
                    elseif dispatch < 63 then
                        if dispatch < 62 then
                            dispatch = if not _cmd then 63 else 62
                        else
                            v26 = _cmd.p - a1._trim.p
                            dispatch = if v26 then 64 else 63
                        end
                    elseif dispatch < 64 then
                        v26 = X
                        dispatch = 64
                    elseif dispatch < 65 then
                        a1._yokeRampP = v26
                        dispatch = if not _cmd then 66 else 65
                    else
                        v26 = _cmd.r - a1._trim.r
                        dispatch = if v26 then 67 else 66
                    end
                elseif dispatch < 71 then
                    if dispatch < 68 then
                        if dispatch < 67 then
                            v26 = Z_3
                            dispatch = 67
                        else
                            a1._yokeRampR = v26
                            dispatch = 68
                        end
                    elseif dispatch < 69 then
                        _yokeRampP = a1._yokeRampP
                        v30 = math.abs(X)
                        dispatch = if not (math.abs(_yokeRampP) < v30) then 70 else 69
                    elseif dispatch < 70 then
                        v29 = v22
                        dispatch = if v29 then 71 else 70
                    else
                        v29 = v21
                        dispatch = 71
                    end
                elseif dispatch < 73 then
                    if dispatch < 72 then
                        v30 = 1 - math.exp(-v29 * a8)
                        dispatch = if v30 then 73 else 72
                    else
                        v30 = math.min(v29 * a8, 1)
                        dispatch = 73
                    end
                elseif dispatch < 74 then
                    v29 = (X - _yokeRampP) * v30
                    dispatch = if not v25 then 75 else 74
                elseif dispatch < 75 then
                    v30 = v25 * a8
                    v29 = math.clamp(v29, -v30, v30)
                    dispatch = 75
                else
                    a1._yokeRampP = _yokeRampP + v29
                    _yokeRampR = a1._yokeRampR
                    v30 = math.abs(Z_3)
                    dispatch = if not (math.abs(_yokeRampR) < v30) then 77 else 76
                end
            elseif dispatch < 114 then
                if dispatch < 95 then
                    if dispatch < 85 then
                        if dispatch < 80 then
                            if dispatch < 78 then
                                if dispatch < 77 then
                                    v29 = v22
                                    dispatch = if v29 then 78 else 77
                                else
                                    v29 = v21
                                    dispatch = 78
                                end
                            elseif dispatch < 79 then
                                v30 = 1 - math.exp(-v29 * a8)
                                dispatch = if v30 then 80 else 79
                            else
                                v30 = math.min(v29 * a8, 1)
                                dispatch = 80
                            end
                        elseif dispatch < 82 then
                            if dispatch < 81 then
                                v29 = (Z_3 - _yokeRampR) * v30
                                dispatch = if not v25 then 82 else 81
                            else
                                v30 = v25 * a8
                                v29 = math.clamp(v29, -v30, v30)
                                dispatch = 82
                            end
                        elseif dispatch < 83 then
                            a1._yokeRampR = _yokeRampR + v29
                            _yokeLaw_3.indiP:SetActuator(a1._yokeRampP)
                            _yokeLaw_3.indiR:SetActuator(a1._yokeRampR)

                            X = a1._yokeRampP
                            Z_3 = a1._yokeRampR
                            dispatch = 234
                        elseif dispatch < 84 then
                            a1._yokeRampP = X
                            a1._yokeRampR = Z_3
                            dispatch = 234
                        else
                            v22 = 0
                            v23 = 0
                            dispatch = if not a1._aim then 86 else 85
                        end
                    elseif dispatch < 90 then
                        if dispatch < 87 then
                            if dispatch < 86 then
                                _aim = a1._aim
                                _aim_2 = a1._aim
                                _aim.indiDrovePitch = false
                                _aim_2.indiDroveRoll = false
                                dispatch = 86
                            else
                                dispatch = if not v19 then 169 else 87
                            end
                        elseif dispatch < 88 then
                            dispatch = if not a1._aim then 92 else 88
                        elseif dispatch < 89 then
                            _aim_3 = a1._aim
                            dispatch = if not (0 < (config.AIM_KEY_ROLL_RATE or 0)) then 90 else 89
                        else
                            v26 = a1._rollKeyTarget or v15
                            dispatch = 91
                        end
                    elseif dispatch < 92 then
                        if dispatch < 91 then
                            v26 = 0
                            dispatch = 91
                        else
                            _aim_3._keyRoll = v26
                            dispatch = 92
                        end
                    elseif dispatch < 93 then
                        v25, v26, v27 = a1:_mouseAim(a2, a3, a8, a4, a9)
                        v22 = v25
                        v23 = v26
                        v24 = v27
                        v25 = false
                        dispatch = if a1._aim.ownsEnvelope ~= true then 96 else 93
                    elseif dispatch < 94 then
                        dispatch = if (math.max(v17, math.abs(v15), (math.abs(v16))))
                            < 0.02 then
                            95
                        else
                            94
                    else
                        v25 = false
                        dispatch = 96
                    end
                elseif dispatch < 104 then
                    if dispatch < 99 then
                        if dispatch < 97 then
                            if dispatch < 96 then
                                v25 = true
                                dispatch = 96
                            else
                                a1._lawOwnsNow = v25
                                v25 = math.max(v17, math.abs(v15), (math.abs(v16)))
                                dispatch = if not (v25 > 0.01) then 99 else 97
                            end
                        elseif dispatch < 98 then
                            dispatch = if not a1._aim.BleedIntegral then 99 else 98
                        else
                            a1._aim:BleedIntegral(math.min(v25, 1), a8, v17)

                            dispatch = 99
                        end
                    elseif dispatch < 101 then
                        if dispatch < 100 then
                            assistAcc = a1._aim.assistAcc
                            dispatch = if 0 < (config.AIM_KEY_ROLL_RATE or 0) then 101 else 100
                        else
                            v27 = false
                            dispatch = 102
                        end
                    elseif dispatch < 102 then
                        v27 = true
                        dispatch = 102
                    elseif dispatch < 103 then
                        dispatch = if not v27 then 104 else 103
                    else
                        v28 = math.max(v17, (math.abs(v16)))
                        dispatch = 105
                    end
                elseif dispatch < 109 then
                    if dispatch < 106 then
                        if dispatch < 105 then
                            v28 = v25
                            dispatch = 105
                        else
                            dispatch = if not assistAcc then 110 else 106
                        end
                    elseif dispatch < 107 then
                        dispatch = if not (v28 < 0.02) then 110 else 107
                    elseif dispatch < 108 then
                        dispatch = if not Moments then 110 else 108
                    else
                        v27 = Moments.inertiaAxes(a1, a2)
                        dispatch = if not v27 then 110 else 109
                    end
                elseif dispatch < 111 then
                    if dispatch < 110 then
                        a1._externalMoment = (a1._externalBase or Vector3.new(0, 0, 0))
                            + Vector3.new(assistAcc.X * v27.pitch * math.max(config.INERTIA_PITCH or 1, 0.01), assistAcc.Y * v27.yaw * math.max(config.INERTIA_YAW or 1, 0.01), 0)
                        dispatch = 110
                    else
                        v28 = 0
                        v26 = true
                        dispatch = if config.MOUSE_AIM_MODE == "stick" then 113 else 111
                    end
                elseif dispatch < 112 then
                    v26 = false
                    dispatch = if config.MANUAL_STICK == false then 113 else 112
                elseif dispatch < 113 then
                    v26 = FlightMode.stickLaw(a1:GetFlightMode())
                    dispatch = 113
                else
                    dispatch = if a1._aim.ownsEnvelope == true then 115 else 114
                end
            elseif dispatch < 133 then
                if dispatch < 123 then
                    if dispatch < 118 then
                        if not (dispatch < 116) then
                            dispatch = if dispatch < 117 then
                                if v26 then 140 else 117
                            else
                                if v25 then 140 else 118
                        else
                            v25 = not (dispatch < 115)
                            dispatch = 116
                        end
                    elseif dispatch < 120 then
                        dispatch = if dispatch < 119 then
                            if FlightMode.gEnvelope(a1:GetFlightMode()) then 140 else 119
                        else
                            if a1._grounded then 140 else 120
                    elseif dispatch < 121 then
                        v29 = 0
                        dispatch = if not a5 then 125 else 121
                    elseif dispatch < 122 then
                        dispatch = if not a1._dbg then 123 else 122
                    else
                        breakDepth = a1._dbg.breakDepth
                        dispatch = if breakDepth then 124 else 123
                    end
                elseif dispatch < 128 then
                    if dispatch < 125 then
                        if dispatch < 124 then
                            breakDepth = 0
                            dispatch = 124
                        else
                            v29 = math.clamp(breakDepth, 0, 1)
                            dispatch = 125
                        end
                    elseif dispatch < 126 then
                        dispatch = if not _ctlFlow then 128 else 126
                    elseif dispatch < 127 then
                        maxSep = _ctlFlow.maxSep
                        dispatch = if maxSep then 129 else 127
                    else
                        maxSep = _ctlFlow.wingSep
                        dispatch = if maxSep then 129 else 128
                    end
                elseif dispatch < 130 then
                    if dispatch < 129 then
                        maxSep = 0
                        dispatch = 129
                    else
                        v29 = math.max(v29, (math.clamp(maxSep / math.max(config.LETGO_SEP_FULL or 0.15, 0.001), 0, 1)))
                        v31 = false
                        dispatch = if not (0 < (a1._letGo or 0)) then 135 else 130
                    end
                elseif dispatch < 131 then
                    v31 = true
                    dispatch = if (config.LETGO_SEP_RELEASE or 0.03) < maxSep then 135 else 131
                elseif dispatch < 132 then
                    v31 = true
                    v32 = math.abs(a3.Y)
                    dispatch = if math.rad(config.LETGO_YAW_DEG or 10) < v32 then 135 else 132
                else
                    v32 = math.abs(a3.Z)
                    dispatch = if math.rad(config.LETGO_ROLL_DEG or 20) < v32 then 134 else 133
                end
            elseif dispatch < 142 then
                if dispatch < 137 then
                    if dispatch < 135 then
                        v31 = not (dispatch < 134)
                        dispatch = 135
                    elseif dispatch < 136 then
                        v30 = a1._letGo or 0
                        dispatch = if not (v30 <= v29) then 137 else 136
                    else
                        v28 = v29
                        dispatch = 140
                    end
                elseif dispatch < 139 then
                    if dispatch < 138 then
                        dispatch = if not v31 then 139 else 138
                    else
                        v28 = v30
                        dispatch = 140
                    end
                elseif dispatch < 140 then
                    v28 = math.max(v29, v30 - a8 / (math.max(config.LETGO_RETURN_S or 1, 0.001)))
                    dispatch = 140
                elseif dispatch < 141 then
                    a1._letGo = v28
                    dispatch = if not (v28 > 0) then 143 else 141
                else
                    v23 = v23 * (1 - v28)
                    v24 = v24 * (1 - v28)
                    dispatch = if not a1._aim.BleedIntegral then 143 else 142
                end
            elseif dispatch < 147 then
                if dispatch < 144 then
                    if dispatch < 143 then
                        a1._aim:BleedIntegral(v28, a8)

                        dispatch = 143
                    else
                        dispatch = if not a1._dbg then 145 else 144
                    end
                elseif dispatch < 145 then
                    a1._dbg.letGo = v28
                    dispatch = 145
                elseif dispatch < 146 then
                    v29 = a2.CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity)
                    v30 = math.atan2(-v29.Y, (math.max(-v29.Z, 0.001)))
                    dispatch = if not (v28 > 0) then 150 else 146
                else
                    dispatch = if not (v30 > 0) then 150 else 147
                end
            elseif dispatch < 149 then
                if dispatch < 148 then
                    dispatch = if a1._stallPitchHold ~= nil then 149 else 148
                else
                    a1._stallPitchHold = v22
                    dispatch = 149
                end
            elseif dispatch < 150 then
                v22 = math.min(v22, v22 + (a1._stallPitchHold - v22) * v28)
                dispatch = 151
            elseif dispatch < 151 then
                a1._stallPitchHold = nil
                dispatch = 151
            else
                dispatch = if v26 then 153 else 152
            end
        elseif dispatch < 228 then
            if dispatch < 190 then
                if dispatch < 171 then
                    if dispatch < 161 then
                        if dispatch < 156 then
                            if dispatch < 154 then
                                dispatch = if dispatch < 153 then
                                    if not v25 then 155 else 153
                                else
                                    if not a1._dbg then 170 else 154
                            elseif dispatch < 155 then
                                a1._dbg.trimCap = 0
                                dispatch = 170
                            else
                                dispatch = if not (roll < 1) then 158 else 156
                            end
                        elseif dispatch < 158 then
                            if dispatch < 157 then
                                v23 = 0
                                dispatch = if not a1._dbg then 170 else 157
                            else
                                a1._dbg.trimCap = 0
                                dispatch = 170
                            end
                        elseif dispatch < 159 then
                            dispatch = if FlightMode.gEnvelope(a1:GetFlightMode()) then 167 else 159
                        elseif dispatch < 160 then
                            dispatch = if a1._grounded then 167 else 160
                        else
                            _aim_5 = a1._aim
                            dispatch = if not _aim_5 then 162 else 161
                        end
                    elseif dispatch < 166 then
                        if dispatch < 163 then
                            if dispatch < 162 then
                                _aim_5 = a1._aim._dbg
                                dispatch = 162
                            else
                                dispatch = if not _aim_5 then 164 else 163
                            end
                        elseif dispatch < 164 then
                            bankErr = _aim_5.bankErr
                            dispatch = if bankErr then 165 else 164
                        elseif dispatch < 165 then
                            bankErr = 0
                            dispatch = 165
                        else
                            v28 = (math.clamp(1 - math.abs(bankErr) / 0.2617993877991494, 0, 1))
                                * math.clamp(1 - math.abs(a3.Z) / 0.35, 0, 1)
                            v31 = math.max(math.abs(v23) - 0.2, 0) * v28 * 0.7
                            v23 = v23 - math.sign(v23) * v31
                            dispatch = if not a1._dbg then 170 else 166
                        end
                    elseif dispatch < 168 then
                        if dispatch < 167 then
                            a1._dbg.trimCap = v31
                            dispatch = 170
                        else
                            dispatch = if not a1._dbg then 170 else 168
                        end
                    elseif dispatch < 169 then
                        a1._dbg.trimCap = 0
                        dispatch = 170
                    elseif dispatch < 170 then
                        v24 = v20
                        dispatch = 170
                    else
                        dispatch = if not v19 then 172 else 171
                    end
                elseif dispatch < 180 then
                    if dispatch < 175 then
                        if dispatch < 173 then
                            if dispatch < 172 then
                                dispatch = if config.MOUSE_AIM_MODE ~= "legacy" then 173 else 172
                            else
                                v24 = v24 * 0.4
                                dispatch = 173
                            end
                        elseif dispatch < 174 then
                            _rampUp = a1._rampUp
                            _rampDown = a1._rampDown
                            dispatch = if not FlightMode.indi(a1:GetFlightMode()) then 175 else 174
                        else
                            _rampUp = config.CS_RAMP_UP_FBW or 16
                            _rampDown = config.CS_RAMP_DOWN_FBW or 20
                            dispatch = 175
                        end
                    elseif dispatch < 177 then
                        if dispatch < 176 then
                            dispatch = if not u28 then 178 else 176
                        else
                            Attribute_2 = workspace:GetAttribute("TestActRate")
                            dispatch = if type(Attribute_2) ~= "number" then 178 else 177
                        end
                    elseif dispatch < 178 then
                        v27 = Attribute_2
                        dispatch = 179
                    elseif dispatch < 179 then
                        v27 = config.CS_MAX_SLEW or 6
                        dispatch = 179
                    else
                        _aim_6 = a1._aim
                        v29 = false
                        dispatch = if _aim_6 == nil then 183 else 180
                    end
                elseif dispatch < 185 then
                    if dispatch < 182 then
                        if dispatch < 181 then
                            dispatch = if _aim_6.indiDrovePitch == true then 182 else 181
                        else
                            v29 = false
                            dispatch = 183
                        end
                    elseif dispatch < 183 then
                        v29 = true
                        dispatch = 183
                    elseif dispatch < 184 then
                        v30 = false
                        dispatch = if _aim_6 == nil then 187 else 184
                    else
                        dispatch = if _aim_6.indiDroveRoll == true then 186 else 185
                    end
                elseif dispatch < 187 then
                    v30 = not (dispatch < 186)
                    dispatch = 187
                elseif dispatch < 188 then
                    v32 = a1._aimRampP or 0
                    v36 = math.abs(v22)
                    dispatch = if not (math.abs(v32) < v36) then 189 else 188
                elseif dispatch < 189 then
                    v28 = _rampUp
                    dispatch = if v28 then 190 else 189
                else
                    v28 = _rampDown
                    dispatch = 190
                end
            elseif dispatch < 209 then
                if dispatch < 199 then
                    if dispatch < 194 then
                        if dispatch < 192 then
                            if dispatch < 191 then
                                dispatch = if not v29 then 192 else 191
                            else
                                v36 = 1 - math.exp(-v28 * a8)
                                dispatch = if v36 then 193 else 192
                            end
                        elseif dispatch < 193 then
                            v36 = math.min(v28 * a8, 1)
                            dispatch = 193
                        else
                            v28 = (v22 - v32) * v36
                            dispatch = if not v27 then 195 else 194
                        end
                    elseif dispatch < 196 then
                        if dispatch < 195 then
                            v36 = v27 * a8
                            v28 = math.clamp(v28, -v36, v36)
                            dispatch = 195
                        else
                            a1._aimRampP = v32 + v28
                            v32 = a1._aimRampR or 0
                            v36 = math.abs(v23)
                            dispatch = if not (math.abs(v32) < v36) then 197 else 196
                        end
                    elseif dispatch < 197 then
                        v29 = _rampUp
                        dispatch = if v29 then 198 else 197
                    elseif dispatch < 198 then
                        v29 = _rampDown
                        dispatch = 198
                    else
                        dispatch = if not v30 then 200 else 199
                    end
                elseif dispatch < 204 then
                    if dispatch < 201 then
                        if dispatch < 200 then
                            v22 = 1 - math.exp(-v29 * a8)
                            dispatch = if v22 then 201 else 200
                        else
                            v22 = math.min(v29 * a8, 1)
                            dispatch = 201
                        end
                    elseif dispatch < 202 then
                        v29 = (v23 - v32) * v22
                        dispatch = if not v27 then 203 else 202
                    elseif dispatch < 203 then
                        v22 = v27 * a8
                        v29 = math.clamp(v29, -v22, v22)
                        dispatch = 203
                    else
                        a1._aimRampR = v32 + v29
                        v32 = a1._aimRampY or 0
                        v36 = math.abs(v24)
                        dispatch = if not (math.abs(v32) < v36) then 205 else 204
                    end
                elseif dispatch < 206 then
                    if dispatch < 205 then
                        v30 = _rampUp
                        dispatch = if v30 then 206 else 205
                    else
                        v30 = _rampDown
                        dispatch = 206
                    end
                elseif dispatch < 207 then
                    v23 = math.min(v30 * a8, 1)
                    v30 = (v24 - v32) * v23
                    dispatch = if not v27 then 208 else 207
                elseif dispatch < 208 then
                    v23 = v27 * a8
                    v30 = math.clamp(v30, -v23, v23)
                    dispatch = 208
                else
                    a1._aimRampY = v32 + v30
                    dispatch = if not a1._aim.SetActuatorState then 210 else 209
                end
            elseif dispatch < 218 then
                if dispatch < 213 then
                    if dispatch < 211 then
                        if dispatch < 210 then
                            a1._aim:SetActuatorState(a1._aimRampP, a1._aimRampR)

                            dispatch = 210
                        else
                            function mix(a1, a2, a3) -- Line: 3109
                                local v1 = math.min(a3 or math.abs(a1), 1)

                                if not (0 <= a1 * a2) then
                                    return (math.clamp(a1 + a2 * (1 - v1), -1, 1))
                                end

                                local v2 = a1 + a2 * (1 - v1 * 1)

                                return (math.clamp(math.abs(v2) < (math.abs(a2)) and a2 or v2, -1, 1))
                            end

                            _aimRampP_2 = a1._aimRampP
                            v33 = v17
                            dispatch = if v33 then 212 else 211
                        end
                    elseif dispatch < 212 then
                        v33 = math.abs(v14)
                        dispatch = 212
                    else
                        v26 = math.min(v33, 1)
                        dispatch = if not (0 <= v14 * _aimRampP_2) then 217 else 213
                    end
                elseif dispatch < 215 then
                    if dispatch < 214 then
                        v25 = v14 + _aimRampP_2 * (1 - v26 * 1)
                        v32 = math.abs(_aimRampP_2)
                        dispatch = if not (math.abs(v25) < v32) then 215 else 214
                    else
                        v24 = _aimRampP_2
                        dispatch = if v24 then 216 else 215
                    end
                elseif dispatch < 216 then
                    v24 = v25
                    dispatch = 216
                else
                    X = if dispatch < 217 then
                        math.clamp(v24, -1, 1)
                    else
                        math.clamp(v14 + _aimRampP_2 * (1 - v26), -1, 1)
                    dispatch = 218
                end
            elseif dispatch < 223 then
                if dispatch < 220 then
                    dispatch = if dispatch < 219 then
                        if not (0 < (config.AIM_KEY_ROLL_RATE or 0)) then 222 else 219
                    else
                        if not a1._aim then 222 else 220
                elseif dispatch < 221 then
                    dispatch = if not a1._aim.indiDroveRoll then 222 else 221
                elseif dispatch < 222 then
                    Z_3 = math.clamp(a1._aimRampR or 0, -1, 1)
                    dispatch = 228
                else
                    _aimRampR_2 = a1._aimRampR
                    v32 = math.min(math.abs(v15), 1)
                    dispatch = if not (0 <= v15 * _aimRampR_2) then 227 else 223
                end
            elseif dispatch < 225 then
                if dispatch < 224 then
                    v33 = v15 + _aimRampR_2 * (1 - v32 * 1)
                    v35 = math.abs(_aimRampR_2)
                    dispatch = if not (math.abs(v33) < v35) then 225 else 224
                else
                    v34 = _aimRampR_2
                    dispatch = if v34 then 226 else 225
                end
            elseif dispatch < 226 then
                v34 = v33
                dispatch = 226
            else
                Z_3 = if dispatch < 227 then
                    math.clamp(v34, -1, 1)
                else
                    math.clamp(v15 + _aimRampR_2 * (1 - v32), -1, 1)
                dispatch = 228
            end
        elseif dispatch < 266 then
            if dispatch < 247 then
                if dispatch < 237 then
                    if dispatch < 232 then
                        if dispatch < 230 then
                            if dispatch < 229 then
                                _aimRampY = a1._aimRampY
                                v32 = math.min(math.abs(v16), 1)
                                dispatch = if not (0 <= v16 * _aimRampY) then 233 else 229
                            else
                                v33 = v16 + _aimRampY * (1 - v32 * 1)
                                v35 = math.abs(_aimRampY)
                                dispatch = if not (math.abs(v33) < v35) then 231 else 230
                            end
                        elseif dispatch < 231 then
                            v34 = _aimRampY
                            dispatch = if v34 then 232 else 231
                        else
                            v34 = v33
                            dispatch = 232
                        end
                    elseif dispatch < 234 then
                        Y_2 = if dispatch < 233 then
                            math.clamp(v34, -1, 1)
                        else
                            math.clamp(v16 + _aimRampY * (1 - v32), -1, 1)
                        dispatch = 234
                    elseif dispatch < 235 then
                        dispatch = if not _yoke then 236 else 235
                    else
                        v22 = dispatch < 236
                        dispatch = 237
                    end
                elseif dispatch < 242 then
                    if dispatch < 239 then
                        if dispatch < 238 then
                            a1._yokeWasOn = v22
                            dispatch = if not _yoke then 240 else 238
                        else
                            dispatch = if config.YOKE_LAW == "direct" then 240 else 239
                        end
                    elseif dispatch < 240 then
                        _yokeStickR = a1._yokeStickR
                        dispatch = if _yokeStickR then 241 else 240
                    elseif dispatch < 241 then
                        _yokeStickR = Z_3
                        dispatch = 241
                    else
                        dispatch = if not _yoke then 243 else 242
                    end
                elseif dispatch < 244 then
                    if dispatch < 243 then
                        v22 = true
                        dispatch = if (math.abs(_yokeStickR)) < 0.05 then 247 else 243
                    else
                        v22 = not _yoke
                        dispatch = if not v22 then 247 else 244
                    end
                elseif dispatch < 245 then
                    dispatch = if (math.abs(v15)) < 0.02 then 246 else 245
                else
                    v22 = not (dispatch < 246)
                    dispatch = 247
                end
            elseif dispatch < 256 then
                if dispatch < 251 then
                    if dispatch < 249 then
                        if dispatch < 248 then
                            a1._envRollReleased = v22
                            a1:_updateTrim(a8)

                            v11 = X + a1._trim.p
                            v12 = Z_3 + a1._trim.r
                            v13 = Y_2 + a1._trim.y
                            dispatch = if not a1._lawOwnsNow then 250 else 248
                        else
                            dispatch = if not v19 then 250 else 249
                        end
                    elseif dispatch < 250 then
                        dispatch = if not _yoke then 259 else 250
                    else
                        _airVelWorld_3 = a1._airVelWorld
                        dispatch = if _airVelWorld_3 then 252 else 251
                    end
                elseif dispatch < 253 then
                    if dispatch < 252 then
                        _airVelWorld_3 = a2.AssemblyLinearVelocity
                        dispatch = 252
                    else
                        v28 = CFrame_2:VectorToObjectSpace(_airVelWorld_3)
                        _envRollReleased = a1._envRollReleased
                        dispatch = if not _envRollReleased then 256 else 253
                    end
                elseif dispatch < 254 then
                    dispatch = if (math.abs(a1._trim.r)) < 0.02 then 255 else 254
                else
                    _envRollReleased = not (dispatch < 255)
                    dispatch = 256
                end
            elseif dispatch < 261 then
                if dispatch < 258 then
                    if dispatch < 257 then
                        v30 = v19
                        dispatch = if not v30 then 258 else 257
                    else
                        v30 = not _yoke
                        dispatch = 258
                    end
                elseif dispatch < 259 then
                    v22, v23 = a1:_envelopeProtect(CFrame_2, a8, v11, v12, v28, _envRollReleased, v30)
                    v11 = v22
                    v12 = v23
                    dispatch = 259
                elseif dispatch < 260 then
                    a1._cmd = {
                        p = math.clamp(v11, a1._trim.p - v8, a1._trim.p + v8),
                        r = math.clamp(v12, a1._trim.r - v9, a1._trim.r + v9),
                        y = math.clamp(v13, a1._trim.y - v10, a1._trim.y + v10),
                    }
                    p_2 = a1._trim.p
                    r_3 = a1._trim.r
                    y_2 = a1._trim.y
                    v11 = math.clamp(v11, p_2 - v8, p_2 + v8)
                    v12 = math.clamp(v12, r_3 - v9, r_3 + v9)
                    v13 = math.clamp(v13, y_2 - v10, y_2 + v10)
                    v24 = config.PITCH_CLAMP or 1
                    v23 = config.ROLL_CLAMP or 1
                    v22 = config.YAW_CLAMP or 1
                    v11 = math.clamp(v11 * v7, -v24, v24)
                    v12 = math.clamp(v12 * v5, -v23, v23)
                    v13 = math.clamp(v13 * v2, -v22, v22)
                    TURN_SPEED_PITCH = config.TURN_SPEED_PITCH
                    dispatch = if TURN_SPEED_PITCH then 261 else 260
                else
                    TURN_SPEED_PITCH = math.deg(config.NDI_PITCH_RATE or 2.5)
                    dispatch = 261
                end
            elseif dispatch < 263 then
                if dispatch < 262 then
                    TURN_SPEED_ROLL = config.TURN_SPEED_ROLL
                    dispatch = if TURN_SPEED_ROLL then 263 else 262
                else
                    TURN_SPEED_ROLL = math.deg(config.NDI_ROLL_RATE or 4)
                    dispatch = 263
                end
            elseif dispatch < 264 then
                TURN_SPEED_YAW = config.TURN_SPEED_YAW
                dispatch = if TURN_SPEED_YAW then 265 else 264
            elseif dispatch < 265 then
                TURN_SPEED_YAW = math.deg(config.NDI_YAW_RATE or 2.2)
                dispatch = 265
            else
                TURN_ACCEL_PITCH = config.TURN_ACCEL_PITCH
                dispatch = if TURN_ACCEL_PITCH then 267 else 266
            end
        elseif dispatch < 285 then
            if dispatch < 275 then
                if dispatch < 270 then
                    if dispatch < 268 then
                        if dispatch < 267 then
                            TURN_ACCEL_PITCH = TURN_SPEED_PITCH * 3
                            dispatch = 267
                        else
                            TURN_ACCEL_ROLL = config.TURN_ACCEL_ROLL
                            dispatch = if TURN_ACCEL_ROLL then 269 else 268
                        end
                    elseif dispatch < 269 then
                        TURN_ACCEL_ROLL = TURN_SPEED_ROLL * 3
                        dispatch = 269
                    else
                        TURN_ACCEL_YAW = config.TURN_ACCEL_YAW
                        dispatch = if TURN_ACCEL_YAW then 271 else 270
                    end
                elseif dispatch < 272 then
                    if dispatch < 271 then
                        TURN_ACCEL_YAW = TURN_SPEED_YAW * 3
                        dispatch = 271
                    else
                        v10 = sampleCurve(config.STEERING_CURVE, (math.max(0, -(CFrame_2:VectorToObjectSpace(a2.AssemblyLinearVelocity)).Z)))
                        v14 = TURN_SPEED_PITCH * v10
                        v24 = TURN_SPEED_ROLL * v10
                        v23 = TURN_SPEED_YAW * v10
                        v22 = CFrame_2:VectorToObjectSpace(a2.AssemblyLinearVelocity)
                        dispatch = if not a1._airVelWorld then 273 else 272
                    end
                elseif dispatch < 273 then
                    v9 = CFrame_2:VectorToObjectSpace(a1._airVelWorld)
                    dispatch = if v9 then 274 else 273
                elseif dispatch < 274 then
                    v9 = v22
                    dispatch = 274
                else
                    dispatch = if (config.FLIGHT_MODEL or "moments") ~= "moments" then 296 else 275
                end
            elseif dispatch < 280 then
                if dispatch < 277 then
                    if dispatch < 276 then
                        v8 = a1:_measureLoad(a2, CFrame_2)
                        dispatch = if config.G_LIMIT_FROM_FORCE == false then 281 else 276
                    else
                        dispatch = if a1._grounded then 281 else 277
                    end
                elseif dispatch < 278 then
                    v7 = a2:FindFirstChild("AeroForce")
                    AssemblyMass = a2.AssemblyMass
                    dispatch = if not v7 then 281 else 278
                else
                    dispatch = if dispatch < 279 then
                        if not v7:IsA("VectorForce") then 281 else 279
                    else
                        if not (AssemblyMass > 0) then 281 else 280
                end
            elseif dispatch < 282 then
                if dispatch < 281 then
                    v8 = (v7.Force:Dot(CFrame_2.UpVector))
                        / (AssemblyMass * math.max(workspace.Gravity, 0.001))
                    dispatch = 281
                else
                    v25 = v11
                    v26 = v8
                    dispatch = if not a1._lawOwnsNow then 284 else 282
                end
            elseif dispatch < 283 then
                dispatch = if not v19 then 284 else 283
            elseif dispatch < 284 then
                dispatch = if not _yoke then 285 else 284
            else
                v27, v28 = a1:_gLimitPitch(v11, v8)
                v25 = v27
                v26 = v28
                dispatch = 285
            end
        elseif dispatch < 295 then
            if dispatch < 290 then
                if dispatch < 287 then
                    if dispatch < 286 then
                        v25 = math.clamp(v25, -1, 1)
                        v8 = math.clamp(v12, -1, 1)
                        v4 = math.clamp(v13, -1, 1)

                        a1:_applyMoments(a2, a3, v9, a9, v25, v8, v4, a5)

                        dispatch = if not a1._shadowAero then 287 else 286
                    else
                        a1._shadowAero(Moments.apply(a1, a2, a3, v9, a9, v25, v8, v4, a5, true))

                        dispatch = 287
                    end
                elseif dispatch < 288 then
                    dispatch = if not a1._dbg then 289 else 288
                elseif dispatch < 289 then
                    a1._dbg.gNow = v26
                    dispatch = 289
                else
                    dispatch = if not a7.pitch then 291 else 290
                end
            elseif dispatch < 292 then
                if dispatch < 291 then
                    a7.pitch.Torque = Vector3.new(0, 0, 0)
                    dispatch = 291
                else
                    dispatch = if not a7.roll then 293 else 292
                end
            elseif dispatch < 293 then
                a7.roll.Torque = Vector3.new(0, 0, 0)
                dispatch = 293
            elseif dispatch < 294 then
                dispatch = if not a7.yaw then 295 else 294
            else
                a7.yaw.Torque = Vector3.new(0, 0, 0)
                dispatch = 295
            end
        elseif dispatch < 300 then
            if dispatch < 297 then
                if dispatch < 296 then
                    debug.profileend()
                    return v25, v4, v8
                else
                    v9 = a1:_gLimiter(Vector3.new(v11, v13, v12), Vector3.new(math.rad(v14), math.rad(v23), (math.rad(v24))), v22)
                    v22 = v11 * v14 * v9
                    v19 = v12 * v24 * v9
                    v24 = v13 * v23 * v9
                    v23 = a3 * 57.29577951308232
                    v18 = a1:_calcSteering(a8, v23.X, v22, TURN_ACCEL_PITCH * v10)
                    v22 = a1:_calcSteering(a8, v23.Z, v19, TURN_ACCEL_ROLL * v10)
                    v19 = a1:_calcSteering(a8, v23.Y, v24, TURN_ACCEL_YAW * v10)
                    a2.AssemblyAngularVelocity = a2.AssemblyAngularVelocity
                        + (CFrame_2:VectorToWorldSpace((Vector3.new(math.rad(v18), math.rad(v19), (math.rad(v22))))))
                    v24 = a3.Magnitude * a3.Magnitude
                    dispatch = if not (v24 > 0.0001) then 298 else 297
                end
            elseif dispatch < 298 then
                Unit = a3.Unit
                a2.AssemblyAngularVelocity = a2.AssemblyAngularVelocity
                    + CFrame_2:VectorToWorldSpace(Vector3.new(-Unit.X * v24 * (config.ANGULAR_DRAG_PITCH or 0.5), -Unit.Y * v24 * (config.ANGULAR_DRAG_YAW or 0.3), -Unit.Z * v24 * (config.ANGULAR_DRAG_ROLL or 0.2)) * a8)
                dispatch = 298
            elseif dispatch < 299 then
                dispatch = if not a7.pitch then 300 else 299
            else
                a7.pitch.Torque = Vector3.new(0, 0, 0)
                dispatch = 300
            end
        elseif dispatch < 302 then
            if dispatch < 301 then
                dispatch = if not a7.roll then 302 else 301
            else
                a7.roll.Torque = Vector3.new(0, 0, 0)
                dispatch = 302
            end
        elseif dispatch < 303 then
            dispatch = if not a7.yaw then 304 else 303
        else
            if not (dispatch < 304) then
                v24 = math.clamp(v11 * v9, -1, 1)
                v19 = math.clamp(v13 * v9, -1, 1)
                v18 = math.clamp(v12 * v9, -1, 1)

                debug.profileend()

                return v24, v19, v18
            end

            a7.yaw.Torque = Vector3.new(0, 0, 0)
            dispatch = 304
        end
    end
end

return u53