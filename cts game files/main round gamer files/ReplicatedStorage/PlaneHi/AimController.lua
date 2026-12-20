-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AimController
-- Decompile time: 422.83 ms

local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")

local function isTyping() -- Line: 8; upvalues: UserInputService (val), TextChatService (val)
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

local FlightMode = require(script.Parent.FlightMode)
local INDI = require(script.Parent.INDI)
local u21 = {}
u21.__index = u21
local u22 = {}
u22.__index = u22

function u22.new(a1) -- Line: 187; upvalues: u22 (val)
    return (setmetatable(
        {
            i = 0,
            kp = a1.kp or 0,
            ki = a1.ki or 0,
            kd = a1.kd or 0,
            iLimit = a1.iLimit or 0.25,
            leak = a1.leak or 0,
        },
        u22
    ))
end

function u22:Reset() -- Line: 199
    self.i = 0
    self.prevMeas = nil
end

function u22:Step(a2, a3, a4, a5) -- Line: 207
    if a4 <= 0 then
        return 0
    end

    local v1 = a2 - a3

    if 0 < self.ki then
        if not a5 then
            self.i = self.i + v1 * a4
        end

        if 0 < self.leak then
            self.i = self.i - self.i * math.min(self.leak * a4, 1)
        end

        if self.i * v1 < 0 then
            self.i = self.i * math.max(1 - (self.crossBleed or 5) * a4, 0)
        end

        self.i = math.clamp(self.i, -self.iLimit, self.iLimit)
    end

    local v2 = 0

    if self.prevMeas and a4 > 0 then
        v2 = -(a3 - self.prevMeas) / a4
    end

    self.prevMeas = a3

    return self.kp * v1 + self.ki * self.i + self.kd * v2
end

local function sqrtApproach(a1, a2, a3) -- Line: 267
    if a2 <= 0 then
        return 0
    end

    if a3 <= 0 then
        return a2 * a1
    end

    local v1 = a3 / (a2 * a2)
    local v2 = math.abs(a1)

    if v2 <= v1 then
        return a2 * a1
    end

    local v3 = math.sqrt(2 * a3 * (v2 - v1 * 0.5))

    return a1 >= 0 and v3 or -v3
end

local function wrapPi(a1) -- Line: 282
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function groundRotation(a1, a2, a3, a4, a5, a6) -- Line: 335
    local stallSpeedMS = a1.stallSpeedMS
    local v1 = 1

    if stallSpeedMS and stallSpeedMS > 0 then
        v1 = math.clamp(((a5 or 0) / stallSpeedMS - 1) / math.max((a6 or 1.15) - 1, 0.01), 0, 1)
    end

    local v2 = math.clamp(a2 / 0.10471975511965978, -1, 1)

    if v2 > 0 then
        v2 = v2 * math.max(0.25, v1)
    end

    local v3 = math.clamp(a2 / 0.05235987755982989, 0, 1) * 0.05235987755982989
    local v4 = a1._rotTrim or 0
    v4 = if not (v1 > 0) or not (a2 > -0.05235987755982989) then
        v4 - v4 * math.min(2.5 * a4, 1)
    else
        v4 + v1 * 1 * math.clamp((v3 - a3) / 0.05235987755982989, -4, 1) * a4
    v4 = math.clamp(v4, -math.max(v2, 0), (math.max(1 - v2, 0)))
    a1._rotTrim = v4

    return (math.clamp(v2 + v4 + (v1 > 0 and v3 < a3 and -11.459155902616464 * (a3 - v3) or 0), math.min(v2, 0), 1))
end

function u21.new(a1) -- Line: 363; upvalues: u21 (val), FlightMode (val)
    local v1 = setmetatable(
        {},
        u21
    )
    v1.config = a1
    v1.mode = FlightMode.clamp(a1.FLIGHT_MODE_DEFAULT)

    v1:_build()

    return v1
end

function u21:_build() -- Line: 373; upvalues: u22 (val), INDI (val)
    local config = self.config
    self.ratePitch = u22.new({
        kp = config.AIM_PITCH_KP or 0.85,
        ki = config.AIM_PITCH_KI or 0.35,
        kd = config.AIM_PITCH_KD or 0.02,
        iLimit = config.AIM_I_LIMIT or 0.25,
        leak = config.AIM_I_LEAK or 0.6,
    })
    self.rateRoll = u22.new({
        kp = config.AIM_ROLL_KP or 0.55,
        ki = config.AIM_ROLL_KI or 0.2,
        kd = config.AIM_ROLL_KD or 0.015,
        iLimit = config.AIM_I_LIMIT or 0.25,
        leak = config.AIM_I_LEAK or 0.6,
    })
    self.attPitch = u22.new({ki = 0, kp = config.AIM_ATT_PITCH_P or 3, kd = config.AIM_ATT_PITCH_D or 0.1})
    self.classicPitch = u22.new({kp = 8.5, ki = 8.5, kd = 0.27, iLimit = 0.12})
    self.classicPitch.crossBleed = 0
    self.attRoll = u22.new({ki = 0, kp = config.AIM_ATT_ROLL_P or 4, kd = config.AIM_ATT_ROLL_D or 0.05})
    self.indiPitch = INDI.new(config, "pitch")
    self.indiRoll = INDI.new(config, "roll")
    self.attPitchFBW = u22.new({
        ki = 0,
        kp = config.AIM_ATT_PITCH_P_FBW or 5,
        kd = config.AIM_ATT_PITCH_D_FBW or 0.02,
    })
    self.attRollFBW = u22.new({
        ki = 0,
        kp = config.AIM_ATT_ROLL_P_FBW or 6.5,
        kd = config.AIM_ATT_ROLL_D_FBW or 0.01,
    })
end

function u21:Reset() -- Line: 417
    self.ratePitch:Reset()
    self.rateRoll:Reset()
    self.attPitch:Reset()
    self.attRoll:Reset()
    self.attPitchFBW:Reset()
    self.attRollFBW:Reset()
    self.indiPitch:Reset()
    self.indiRoll:Reset()
    self.classicPitch:Reset()

    self._rotTrim = 0
    self._altRef = nil
    self._psiLP = nil
    self._ydLP = nil
    self._slipLP = nil
    self._betaTrim = nil
    self._rollCommit = nil
    self._elevErrPrev = nil
    self._elevRateF = 0
    self._bankErrPrev = nil
    self._bankRateF = 0
    self._pathErrF = nil
end

function u21.SetActuatorState(a1, a2, a3) -- Line: 440
    a1.indiPitch:SetActuator(a2)
    a1.indiRoll:SetActuator(a3)
end

function u21.BleedIntegral(a1, a2, a3, a4) -- Line: 452
    if not (a2 <= 0) and not (a3 <= 0) then
        local v1 = 1 - math.min(a2 * 8 * a3, 1)
        a1.ratePitch.i = a1.ratePitch.i * v1
        a1.rateRoll.i = a1.rateRoll.i * v1

        if a4 and a4 > 0.05 then
            a1._altRef = nil
        end
    end
end

function u21.Update(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 481
    -- upvalues: FlightMode (val), groundRotation (val), UserInputService (val), TextChatService (val)
    debug.profilebegin("Plane.AimController:Update")

    if a2 and not (a5 <= 0) then
        local u6077, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
            v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42,
            v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53
        local config = a1.config
        local CFrame = a3.CFrame
        local LookVector = a2.LookVector
        local LookVector_2 = CFrame.LookVector

        if not (a1.aimCarried == true) then
            v2 = (math.asin((math.clamp(LookVector.Y, -1, 1))))
                - math.asin((math.clamp(LookVector_2.Y, -1, 1)))
            v3 = 0
            v4 = Vector3.new(LookVector.X, 0, LookVector.Z)
            v5 = Vector3.new(LookVector_2.X, 0, LookVector_2.Z)

            if 0.001 < v4.Magnitude and 0.001 < v5.Magnitude then
                v6 = math.min(v4.Magnitude, v5.Magnitude)
                local Unit = v4.Unit
                local Unit_2 = v5.Unit
                v3 = math.atan2(-Unit_2:Cross(Unit).Y, (math.clamp(Unit_2:Dot(Unit), -1, 1)))
                    * v6
            end
        else
            v4 = CFrame:VectorToObjectSpace(LookVector)
            v2 = math.atan2(v4.Y, -v4.Z)
            v3 = math.atan2(v4.X, -v4.Z)
        end

        v4 = math.atan2(CFrame.RightVector.Y, CFrame.UpVector.Y)
        local Unit_3 = CFrame:VectorToObjectSpace(LookVector)

        if 0.0001 < Unit_3.Magnitude then
            Unit_3 = Unit_3.Unit
        end

        v5 = math.acos((math.clamp(-Unit_3.Z, -1, 1)))
        v6 = math.rad(config.AIM_PURSUIT_START_DEG or 30)
        local v54 = math.rad(config.AIM_PURSUIT_FULL_DEG or 75)
        local v55 = math.clamp((v5 - v6) / math.max(v54 - v6, 0.001), 0, 1)
        v54 = -math.atan2(Unit_3.X, Unit_3.Y)
        local v56 = math.clamp((v5 - v6 * 0.5) / math.max(v6 * 0.5, 0.001), 0, 1)
        v55 = math.max(v55, (math.clamp((math.abs(v54) - 1.5707963267948966) / 0.5235987755982988, 0, 1)) * v56)
        local v57 = 0
        local v58 = 0
        v56 = math.sqrt(Unit_3.X * Unit_3.X + Unit_3.Y * Unit_3.Y)

        if v56 > 0.0001 then
            v6 = math.atan2(v56, -Unit_3.Z)
            v58 = v6
            v7 = Unit_3.Y / v56

            if v7 < 0 then
                v7 = v7
                    * math.clamp((math.abs(config.G_LIMIT_NEG or -3)) / math.max(config.G_LIMIT_PITCH or 6, 0.001), 0, 1)
            end

            v57 = v6 * v7
        end

        v7 = math.rad(config.AIM_STEEP_BANK_DEG or 60)
        local v59 = math.cos(v4)
        local v60 = math.clamp(v59 / math.max(math.cos(v7), 0.05), -1, 1)
        local v61 = v2 * (if not v1 then v60 else 1)
        v2 = (1 - v55) * v61 + v55 * v57
        local v62 = math.rad(config.AIM_DEADZONE_DEG or 0.4)
        local v63 = v2
        v2 = (math.sign(v63)) * math.max(math.abs(v63) - v62, 0)
        local v64 = v63 - v2
        v63 = v3

        if math.abs(v3) < v62 then
            v3 = 0
        end

        local v65 = config.AIM_PATH_REF or 1
        local v66 = 0
        local v67 = CFrame:VectorToObjectSpace(a1.airVel or a3.AssemblyLinearVelocity)

        if v65 > 0 and not a1.grounded and 10 < v67.Magnitude then
            local v68 = -v67.Z

            if v68 > 1 then
                v68 = math.clamp(math.atan2(v67.X, -v67.Z), -0.2617993877991494, 0.2617993877991494)
                    * v65
                v66 = v68 * (if not v1 then math.max(math.cos(v4), 0) else 1)
            end
        end

        v67 = a1._slipLP or v66
        local v69 = (v66 - v67) / 0.35
        v67 = v67 + (v66 - v67) * math.min(a5 / 0.35, 1)
        a1._slipLP = v67
        v65 = v63 - v67
        v65 = (math.sign(v65)) * math.max(math.abs(v65) - v62, 0)
        local X_6 = a4.X
        local Y_9 = a4.Y
        local Z_8 = a4.Z
        local GRAVITY = config.GRAVITY or workspace.Gravity
        v63 = (a6 or 0) * (config.STUDS_PER_METER or 3.57)
        local u3509 = "none"
        local u3740 = 1

        local function bindNote(a1, a2) -- Line: 939; upvalues: u3740 (ref), u3509 (ref)
            if a2 == a2 and a2 < u3740 - 0.0001 then
                local v1 = math.max(a2, 0)
                u3509 = a1
                u3740 = v1
            end
        end

        local function bindClamp(a1, a2, a3) -- Line: 964; upvalues: u3740 (ref), u3509 (ref)
            local v1 = math.abs(a2)

            if v1 > 1e-06 then
                v1 = (math.abs(a3)) / math.abs(a2)

                if v1 == v1 and v1 < u3740 - 0.0001 then
                    local v2 = math.max(v1, 0)
                    u3509 = a1
                    u3740 = v2
                end
            end
        end

        local mode = a1.mode or FlightMode.ENVELOPE
        local v70 = FlightMode.indi(mode)

        if v70 then
            v70 = false

            if a8 ~= nil then
                v70 = a8.pitch ~= nil
            end
        end

        local attPitchFBW = v70 and a1.attPitchFBW or a1.attPitch
        local attRollFBW = v70 and a1.attRollFBW or a1.attRoll
        local v71 = math.acos(1 / (math.max((config.G_LIMIT_PITCH or 6) * (config.AIM_G_FRACTION or 1), 1.02)))
        local v72 = config.AIM_BANK_LIMIT_DEG and math.rad(config.AIM_BANK_LIMIT_DEG)
            or 3.141592653589793
        local v73 = 0

        if v70 and config.AIM_BANK_D and 0 < config.AIM_BANK_D then
            local AssemblyAngularVelocity = a3.AssemblyAngularVelocity
            local LookVector_3 = CFrame.LookVector
            v8 = Vector3.new(LookVector_3.X, 0, LookVector_3.Z)
            local Magnitude_3 = v8.Magnitude
            v10 = 0

            if Magnitude_3 > 0.001 then
                v11 = AssemblyAngularVelocity:Cross(LookVector_3)
                v10 = v8:Cross((Vector3.new(v11.X, 0, v11.Z))).Y / Magnitude_3
            end

            v10 = v10 - v69
            v9 = config.AIM_BANK_D_WASHOUT or 1.5
            v8 = a1._psiLP or v10
            v8 = v8 + (v10 - v8) * math.min(a5 / math.max(v9, 0.001), 1)
            a1._psiLP = v8
            v73 = config.AIM_BANK_D * (v10 - v8)
            v9 = config.AIM_BANK_D_GATE_BAND or 0.08

            if v73 * v10 < 0 then
                v73 = v73 * (1 - math.clamp(math.abs(v10) / v9, 0, 1))
            end
        end

        v69 = config.AIM_BANK_P or 2.4
        local v74 = config.AIM_BANK_P_REF_MS or 40

        if a6 and a6 < v74 then
            v69 = v69 * math.clamp((a6 / v74) ^ 2, 0.5, 1)
        end

        local v75 = v72
            + (math.max(math.min(math.rad(config.AIM_PURSUIT_MAX_BANK_DEG or 180), 3.141592653589793), v72)
                - v72)
                * v55
                * v55
        v74 = v75
        v72 = "bankLimit"
        v8 = (math.clamp((math.abs(v65) - 0.05235987755982989) / 0.15707963267948966, 0, 1)) * 0.6
            + 1
        v9 = math.clamp(math.atan(-v69 * v65 * v8 - v73), -v75, v75)
        v8 = (1 - v55) * ((v9 - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
            + v55 * v54
        v10 = 0
        v11 = (1 / 0)
        v69 = math.asin((math.clamp(LookVector.Y, -1, 1)))
        local v76 = math.clamp(v69 / 0.13962634015954636 + 1, 0, 1)

        if config.AIM_ALT_PROTECT ~= false and FlightMode.bankCap(mode) and v63 > 10 then
            v12 = math.rad(config.AIM_ALT_PROTECT_FADE_DEG or 20)
            v10 = math.clamp(1 - (-v69 - 0.17453292519943295) / math.max(v12, 0.001), 0, 1)

            if v10 > 0 then
                v12 = config.G_LIMIT_PITCH or 6
                v13 = (1 / 0)
                local effMass = a1.effMass or a3.AssemblyMass

                if effMass == effMass and effMass < (1 / 0) then
                    v15 = effMass * GRAVITY
                        / math.max(v63 * v63 * (config.LIFT_POWER or 1), 1)
                    v16 = (math.rad(a1.stallAngleDeg or config.STALL_ANGLE or 16))
                        * math.max(config.AIM_ALPHA_LIMIT or 0.75, 0.05)
                    v13 = (config.AIM_LIFT_SLOPE or 4.9) * v16 / math.max(v15, 0.0001)
                end

                v15 = math.min(config.AIM_MAX_PITCH_RATE or 1.1, v12 * GRAVITY / (math.max(v63, 1)))
                    * v63
                    / GRAVITY
                v14 = (v15 + math.sqrt(v15 * v15 + 4)) / 2
                local AIM_ALT_PROTECT_MARGIN = config.AIM_ALT_PROTECT_MARGIN
                v11 = math.clamp(math.acos(1 / (math.max(1.02, (math.min(v12, v13, v14)) * (AIM_ALT_PROTECT_MARGIN or 0.85)))), math.rad(config.AIM_ALT_PROTECT_MIN_BANK_DEG or 30), config.AIM_ALT_PROTECT_MAX_BANK_DEG and math.rad(config.AIM_ALT_PROTECT_MAX_BANK_DEG) or v71)

                if v11 < v75 then
                    v75 = v75 + (v11 - v75) * v10
                    v72 = "altProtect"
                end
            end
        end

        v12 = 0
        v13 = math.clamp((CFrame.UpVector.Y - 0.2) / 0.3, 0, 1)

        if config.AIM_TERRAIN_PROTECT ~= false
            and FlightMode.terrainGuard(mode)
            and a7
            and v63 > 10 then
            v71 = config.AIM_TERRAIN_FLOOR_STUDS or 45
            v12 = math.clamp(1 - (a7 + (math.min(a3.AssemblyLinearVelocity.Y, 0)) * (config.AIM_TERRAIN_PRED_S or 1.6)) / math.max(v71, 1), 0, 1)

            if v12 > 0 then
                v15 = math.rad(config.AIM_TERRAIN_MAX_BANK_DEG or 30)

                if v15 < v75 then
                    v75 = v75 + (v15 - v75) * v12
                    v72 = "terrainGuard"
                end
            end
        end

        a1._ovT = 0

        if config.ENV_SPEED_PROTECT ~= false
            and FlightMode.speedProtect(mode)
            and a1.vneRatio then
            a1._ovT = math.clamp((a1.vneRatio - (config.ENV_VMO_FRACTION or 0.95)) / math.max(config.ENV_OVERSPEED_BAND or 0.08, 0.001), 0, 1)
        end

        if config.ENV_BANK_PROTECT ~= false and FlightMode.bankProtect(mode) and v63 > 10 then
            v14 = math.rad(config.ENV_BANK_NEUTRAL_DEG or 33)
            v16 = v14
                + (math.max(math.rad(config.ENV_BANK_MAX_DEG or 67), v14) - v14)
                    * v55
                    * v55

            if 0 < a1._ovT then
                v16 = math.min(v16, v16 + (0.7853981633974483 - v16) * a1._ovT)
            end

            if v16 < v75 then
                v75 = v16
                v72 = "bankProtect"
            end
        end

        v14 = math.max(1 - v55, v76)
        v76 = (v4 + v8 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        v8 = math.clamp(v76, -v75, v75)
        v15 = (v8 - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        v16 = (math.clamp(v76, -v74, v74) - v4 + 3.141592653589793) % 6.283185307179586
            - 3.141592653589793

        if 2.6179938779914944 < (math.abs(v15)) then
            v74 = a1._rollCommit

            if v74 and v74 * v15 < 0 then
                v15 = v15 + (if not (v15 < 0) then -6.283185307179586 else 6.283185307179586)
            end

            a1._rollCommit = if not (v15 >= 0) then -1 else 1
        elseif (math.abs(v15)) < 2.0943951023931953 then
            a1._rollCommit = nil
        end

        local v77 = a1._bankErrPrev
        a1._bankErrPrev = v15

        if not v77 or not (a5 > 0) or not (a5 < 0.2) then
            a1._bankRateF = 0
        else
            v17 = math.clamp(((v15 - v77 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / a5, -6, 6)
            v18 = a1._bankRateF or 0
            a1._bankRateF = v18 + (v17 - v18) * math.min(a5 / 0.08, 1)
        end

        v77 = math.abs(v76)

        if math.abs(v8) + 0.0001 < v77 then
            v17 = (math.abs(v8)) / math.max(math.abs(v76), 1e-06)

            if v17 == v17 and v17 < u3740 - 0.0001 then
                u3509 = v72
                u3740 = math.max(v17, 0)
            end
        end

        v76 = config.AIM_MAX_PITCH_RATE or 1.1
        v8 = config.AIM_G_FRACTION or 1
        v77 = math.max((config.G_LIMIT_PITCH or 6) * v8, 1.05)
        v17 = v76

        if v63 > 1 then
            v17 = math.min(v17, GRAVITY / v63 * (v77 - 1 / v77))
        end

        v18 = config.AIM_G_FRACTION_NEG
        v8 = math.min((config.G_LIMIT_NEG or -3) * (v18 or v8), -1.05)
        v77 = config.AIM_MAX_PUSH_RATE or v76

        if v63 > 1 then
            v77 = math.min(v77, (math.abs(GRAVITY / v63 * (v8 - 1 / v8))))
        end

        v77 = v77 * (1 - v12)
        v77 = v77 * (1 - (a1._ovT or 0))
        v8 = 0
        v18 = a1.airVel or a3.AssemblyLinearVelocity

        if 1 < v18.Magnitude then
            v19 = CFrame:VectorToObjectSpace(v18)
            v8 = math.atan2(-v19.Y, (math.max(-v19.Z, 0.1)))
        end

        v18 = 1
        v19 = config.AIM_ALPHA_LIMIT or 0.75

        if not FlightMode.stallGuard(mode) then
            v19 = 0
        end

        if v19 > 0 then
            v20 = math.rad(a1.stallAngleDeg or config.STALL_ANGLE or 16)
            v21 = v20 * v19
            v22 = v20 * (config.AIM_ALPHA_FADE or 0.25)
            v23 = math.abs(v8)

            if v21 - v22 < v23 then
                v18 = math.clamp((v21 - math.abs(v8)) / math.max(v22, 0.001), 0, 1)
            end
        end

        v20 = 0
        v21 = 0
        v22 = 0
        v23 = 0

        if v63 > 10 then
            v24 = config.AIM_LEVEL_TURN_COS_FLOOR or 0.25
            v22 = GRAVITY / v63 * math.sin(v4) ^ 2
                / math.max(math.abs(v59), v24)
            v23 = math.clamp(v59 / v24, 0, 1)
        end

        if config.AIM_LEVEL_TURN ~= false and FlightMode.levelTurn(mode) and v23 > 0 then
            v21 = v22 * v23 * v14
            v24 = a1.effMass or a3.AssemblyMass

            if v24 == v24 and v24 < (1 / 0) then
                v25 = math.max(math.abs(v59), config.AIM_LEVEL_TURN_COS_FLOOR or 0.25)
                v26 = v24 * GRAVITY / math.max(v63 * v63 * (config.LIFT_POWER or 1), 1)
                v28 = config.AIM_LIFT_SLOPE
                v2 = v2
                    + v14 * v23
                        * math.clamp(v26 * (1 / v25 - 1) / (v28 or 4.9), 0, (math.rad(config.AIM_TURN_COMP_MAX_DEG or 5)))
            end

            v24 = a3.AssemblyLinearVelocity
            v25 = v24.Magnitude

            if v25 > 10 and v63 > 10 then
                v26 = math.asin((math.clamp(v24.Y / v25, -1, 1)))
                v28 = math.asin((math.clamp(LookVector.Y, -1, 1))) - v26
                v27 = a1._pathErrF or math.abs(v2)
                v27 = v27 + (math.abs(v2) - v27) * math.min(a5 / 1, 1)
                a1._pathErrF = v27
                v26 = math.clamp(1 - v27 / 0.10471975511965978, 0, 1)
                v27 = (v28 >= 0 and v17 or v77) * 0.5
                v21 = v21 + math.clamp(v28 * 1, -v27, v27) * v23 * v26
            end
        end

        v59 = 0

        if v63 > 10 and v57 > 0 then
            v24 = math.max(attPitchFBW.kp, 0.001)
            v59 = math.max(math.min(v24 * v57, v22) - v21, 0) / v24 * (1 - v55)
            v20 = v20 + v59
        end

        if v63 > 10 and v55 > 0 and v57 > 0 and v23 > 0 then
            v24 = math.max(attPitchFBW.kp, 0.001)
            v25 = GRAVITY / v63 * 0.5 / v24
            v26 = math.max(0, (v22 * v23 - v21 - v24 * v59) / (v24 * v55) + (math.clamp(v61, -v25, v25)))
            v27 = math.max(math.clamp((math.asin((math.clamp(LookVector.Y, -1, 1)))) / 0.4363323129985824, 0, 1), (math.clamp((v58 - 1.5707963267948966) / 0.5235987755982988, 0, 1)))
            v25 = math.max(0, v57 - v26) * v23 * (1 - v27)

            if v25 > 0 then
                v27 = v55 * v57
                v2 = v2 - v55 * v25
                v28 = v27 - v55 * v25
                v29 = math.abs(v27)

                if v29 > 1e-06 then
                    v29 = (math.abs(v28)) / math.abs(v27)

                    if v29 == v29 and v29 < u3740 - 0.0001 then
                        u3509 = "pursuitLevel"
                        u3740 = math.max(v29, 0)
                    end
                end
            end
        end

        v24 = 0
        v25 = 0

        if config.AIM_ALT_HOLD == false or not FlightMode.altHold(mode) or not (v63 > 10) then
            a1._altRef = nil
        else
            v61 = math.asin((math.clamp(LookVector.Y, -1, 1)))
            v58 = math.rad(config.AIM_ALT_HOLD_BAND_DEG or 3)
            v57 = math.rad(config.AIM_ALT_HOLD_BANK_DEG or 8)
            v24 = (math.clamp(1 - math.abs(v61) / v58, 0, 1))
                * math.clamp((math.abs(v4) - v57) / 0.10471975511965978, 0, 1)
                * (1 - v55)
                * v13

            if not (v24 > 0) then
                a1._altRef = nil
            else
                if not a1._altRef then
                    a1._altRef = a3.Position.Y
                end

                v26 = a3.AssemblyLinearVelocity.Y
                v61 = config.AIM_ALT_HOLD_VS_MAX or 30
                v58 = math.clamp((a1._altRef - a3.Position.Y) * (config.AIM_ALT_HOLD_P or 0.5), -v61, v61)
                v61 = math.rad(config.AIM_ALT_HOLD_MAX_DEG or 4)
                v25 = math.clamp((v58 - v26) / v63, -v61, v61) * v24
                v20 = v20 + v25
            end
        end

        if v12 > 0 then
            v20 = v20 + v12 * v12 * v13 * math.rad(config.AIM_TERRAIN_PULL_DEG or 8)
        end

        if 0 < (a1._ovT or 0) then
            v20 = v20 + a1._ovT * v13 * math.rad(config.ENV_OVERSPEED_PULL_DEG or 6)
        end

        v26 = 1

        if v70 and a6 then
            v27 = config.AIM_PITCH_P_REF_MS or 60

            if a6 < v27 then
                v26 = math.clamp((a6 / v27) ^ 2, 0.5, 1)
            end
        end

        v27 = config.AIM_ROLL_PRIORITY or 0.7
        v28 = 1

        if v27 > 0 then
            v29 = math.cos((math.clamp(math.abs(v16), 0, 1.5707963267948966)))
            v28 = 1 - v27 + v27 * v29
        end

        v27 = v28

        if v28 == v28 and v28 < u3740 - 0.0001 then
            u3509 = "rollPriority"
            u3740 = math.max(v28, 0)
        end

        local v78 = a8 and a8.pitchInertiaRatio or 1
        a1._pitchInertiaScale = math.clamp(math.sqrt(v78), 1, 3)
        v29 = attPitchFBW.kp * v26 / a1._pitchInertiaScale

        if not a8 or not a8.pitch or not (0.0001 < a8.pitch) then
            v30 = attPitchFBW:Step(0, -v2, a5, false) * v26 * v27
        else
            v78 = a8.pitch * math.min(1, a8.pitchLimit or 1)
                * (config.INDI_NU_MARGIN or 0.8)
                * 0.6
            v31 = v2 + v64
            v32 = a1._elevErrPrev
            a1._elevErrPrev = v31

            if not v32 or not (a5 > 0) or not (a5 < 0.2) then
                a1._elevRateF = 0
            else
                v33 = math.clamp((v31 - v32) / a5, -3, 3)
                v34 = a1._elevRateF or 0
                a1._elevRateF = v34 + (v33 - v34) * math.min(a5 / 0.08, 1)
            end

            v31 = (a1._elevRateF or 0) * 0.386 * a1._pitchInertiaScale

            if 0 < v31 * v2 then
                v31 = v31 * (1 - math.clamp(math.abs(v2) / 0.03490658503988659, 0, 1))
            end

            v33 = v2 + v31

            if v29 <= 0 then
                v32 = 0
            elseif not (v78 <= 0) then
                v34 = v78 / (v29 * v29)
                v35 = math.abs(v33)

                if not (v35 <= v34) then
                    v36 = math.sqrt(2 * v78 * (v35 - v34 * 0.5))
                    v32 = v33 >= 0 and v36 or -v36
                else
                    v32 = v29 * v33
                end
            else
                v32 = v29 * v33
            end

            v30 = v32 * v27
        end

        v29 = attPitchFBW.kp * v20 * v26
        local v79 = v30 + v29
        v30 = math.clamp(v79, -v77, v17)
        v78 = if not (v30 >= 0) then "Gbudget-push" else "Gbudget-pull"
        v31 = math.abs(v79)

        if v31 > 1e-06 then
            v31 = (math.abs(v30)) / math.abs(v79)

            if v31 == v31 and v31 < u3740 - 0.0001 then
                u3509 = v78
                u3740 = math.max(v31, 0)
            end
        end

        v78 = v76
        v31 = v76

        if FlightMode.gEnvelope(mode) and v63 > 1 then
            v78 = math.min(v76, (config.G_LIMIT_PITCH or 6) * GRAVITY / v63)
            v31 = math.min(v76, (1 - (config.G_LIMIT_NEG or -3)) * GRAVITY / v63)
        end

        v76 = v30 + v21
        v79 = math.clamp(v76, -v31, v78)
        v32 = if not (v79 >= 0) then "Glimit-push" else "Glimit-pull"
        v34 = math.abs(v76)

        if v34 > 1e-06 then
            v34 = (math.abs(v79)) / math.abs(v76)

            if v34 == v34 and v34 < u3740 - 0.0001 then
                u3509 = v32
                u3740 = math.max(v34, 0)
            end
        end

        if v63 > 1 then
            if v79 > 0 then
                v76 = math.max(config.G_LIMIT_PITCH or 6, 1.05)
                v64 = GRAVITY / v63 * (v76 - 1 / v76)

                if v64 < v79 then
                    v33 = math.abs(v79)

                    if v33 > 1e-06 then
                        v33 = (math.abs(v64)) / math.abs(v79)

                        if v33 == v33 and v33 < u3740 - 0.0001 then
                            u3509 = "Gcapability-pull"
                            u3740 = math.max(v33, 0)
                        end
                    end

                    v79 = v64
                end
            elseif v79 < 0 then
                v32 = math.min(config.G_LIMIT_NEG or -3, -1.05)
                v33 = GRAVITY / v63 * (v32 - 1 / v32)

                if v79 < v33 then
                    v35 = math.abs(v79)

                    if v35 > 1e-06 then
                        v35 = (math.abs(v33)) / math.abs(v79)

                        if v35 == v35 and v35 < u3740 - 0.0001 then
                            u3509 = "Gcapability-push"
                            u3740 = math.max(v35, 0)
                        end
                    end

                    v79 = v33
                end
            end
        end

        if v63 > 10 and v79 < 0 then
            v32 = math.clamp(math.abs((math.sin(v4))) / 0.5, 0, 1)

            if v32 > 0 then
                v34 = v79
                    + (math.min(0, GRAVITY / v63 * (0.25 - CFrame.UpVector.Y)) - v79)
                        * v32

                if v79 < v34 then
                    v36 = math.abs(v79)

                    if v36 > 1e-06 then
                        v36 = (math.abs(v34)) / math.abs(v79)

                        if v36 == v36 and v36 < u3740 - 0.0001 then
                            u3509 = "bankedPush"
                            u3740 = math.max(v36, 0)
                        end
                    end

                    v79 = v34
                end
            end
        end

        v32 = false

        if a8 and a8.pitch and 0.0001 < a8.pitch then
            v34 = a8.pitchPhys or a8.pitch
            v33 = v34 * (config.AIM_PITCH_AUTH_TAU or 0.45)
            v34 = math.clamp(v79, -v33, v33)
            v32 = v34 ~= v79
            v36 = math.abs(v79)

            if v36 > 1e-06 then
                v36 = (math.abs(v34)) / math.abs(v79)

                if v36 == v36 and v36 < u3740 - 0.0001 then
                    u3509 = "elevatorAuthority"
                    u3740 = math.max(v36, 0)
                end
            end

            v79 = v34
        end

        if 0 < v8 * v79 then
            v79 = v79 * v18

            if v18 == v18 and v18 < u3740 - 0.0001 then
                u3509 = "alphaGuard"
                u3740 = math.max(v18, 0)
            end
        end

        if config.ENV_ALPHA_PROTECT ~= false and FlightMode.alphaProtect(mode) and v19 > 0 then
            v33 = math.abs(v8)
            v36 = a1.stallAngleDeg or config.STALL_ANGLE or 16
            local v80 = v33 - math.rad(v36) * v19

            if v80 > 0 then
                v33 = -math.sign(v8) * (config.ENV_ALPHA_PROTECT_GAIN or 2) * v80

                if not (v8 > 0) then
                    if v8 < 0 and v79 < v33 then
                        v79 = v33

                        if 0 < u3740 - 0.0001 then
                            u3509 = "alphaProtect"
                            u3740 = 0
                        end
                    end
                elseif v33 < v79 or v8 < 0 and v79 < v33 then
                    v79 = v33

                    if 0 < u3740 - 0.0001 then
                        u3509 = "alphaProtect"
                        u3740 = 0
                    end
                end
            end
        end

        v19 = 1
        v35 = config.AIM_GAIN_REF_SPEED or 28

        if a6 and a6 > 1 then
            v19 = math.clamp((v35 / a6) ^ 2, 0.35, 2.5)
        end

        v35 = a8 and a8.washPitch
        v36 = a8 and a8.washRoll
        v33 = v35 and v35 > 0.001 and v19 / v35 or v19
        v34 = v36 and v36 > 0.001 and v19 / v36 or v19
        v19 = 0.99 <= (math.abs(a1._lastPitch or 0))

        if a1.grounded then
            v35 = groundRotation(a1, v2, X_6, a5, a6, config.VR_FACTOR)
            a1.indiPitch:Reset()
            a1.indiRoll:Reset()
            a1.ratePitch:Reset()
        elseif not v70 then
            a1._rotTrim = 0
            v35 = math.clamp(a1.ratePitch:Step(v79, X_6, a5, v19) * v33, -1, 1)
        else
            a1._rotTrim = 0
            v36 = if not FlightMode.fullAuthority(mode) then nil else config.INDI_AUTH_FBW or 40
            v37 = a1.indiPitch
            v38 = a1.indiRoll
            v37.auth = v36
            v38.auth = v36
            v35 = a1.indiPitch:Step(v79, X_6, a8.pitch or 0, a5, (math.min(1, a8.pitchLimit or 1)))
        end

        if config.MOUSE_AIM_MODE == "classic" then
            v36 = 1 / (1 + v63 * v63 / 100000)
            v37 = math.clamp(2 * Unit_3.Y, -v36, v36)
            v36 = 1 + v63 * v63 / 300000
            v35 = math.clamp(a1.classicPitch:Step(v37, X_6 / v36, a5, v19), -1, 1)
            v79 = v37 * v36
        end

        a1.indiDrovePitch = v70 and not a1.grounded and config.MOUSE_AIM_MODE ~= "classic"
        v66 = if not v70 then
            config.AIM_ROLL_AUTHORITY or 0.6
        else
            config.AIM_ROLL_AUTHORITY_FBW or 0.85

        if a8 and a8.rollLimit then
            v66 = math.min(v66, a8.rollLimit)
        end

        v36 = config.AIM_MAX_ROLL_RATE or 2.8

        if not a8 or not a8.roll or not (0.0001 < a8.roll) then
            v37 = math.clamp(attRollFBW:Step(0, -v15, a5, false), -v36, v36)
        else
            v38 = (a8.roll or 0) * v66 * (config.INDI_NU_MARGIN or 0.8)
            v39 = (a1._bankRateF or 0) * 0.271

            if 0 < v39 * v15 then
                v39 = v39 * (1 - math.clamp(math.abs(v15) / 0.05235987755982989, 0, 1))
            end

            v42 = v15 + v39
            v43 = config.AIM_ATT_ROLL_P_FBW or 2.5

            if v43 <= 0 then
                v41 = 0
            elseif not (v38 <= 0) then
                v44 = v38 / (v43 * v43)
                v45 = math.abs(v42)

                if not (v45 <= v44) then
                    v46 = math.sqrt(2 * v38 * (v45 - v44 * 0.5))
                    v41 = v42 >= 0 and v46 or -v46
                else
                    v41 = v43 * v42
                end
            else
                v41 = v43 * v42
            end

            v37 = math.clamp(v41, -v36, v36)
        end

        v36 = false

        if a8 and a8.roll and 0.0001 < a8.roll then
            local v81 = config.AIM_ROLL_AUTH_TAU or 0.347
            v38 = v81 * math.clamp(117 / math.max(v63, 1), 0.25, 2)
            v40 = a8.rollPhys or a8.roll
            v81 = v40 * math.max(v66, 0.05) * v38
            v38 = math.clamp(v37, -v81, v81)
            v36 = v38 ~= v37
            v37 = v38
        end

        v38 = math.abs(a1._lastRoll or 0)
        v63 = v66 * 0.99 <= v38
        v38 = if not v70 then
            math.clamp(a1.rateRoll:Step(v37, Z_8, a5, v63) * v34, -v66, v66)
        else
            a1.indiRoll:Step(v37, Z_8, a8.roll or 0, a5, v66)
        a1.indiDroveRoll = v70
        v63 = math.max(a6 or 1, 1)
        v41 = math.sin(v4)
        v42 = config.AIM_COORD_GAIN or 0.22
        v39 = v41 * v42 * math.clamp(10 / v63, 0.2, 2)
        v40 = math.clamp(v63 / 15, 0, 1)
        v41 = 0
        v42 = config.AIM_SKID_GAIN or 0.14

        if v42 > 0 then
            v41 = -math.clamp(v3, -1, 1) * v42
                * math.clamp((config.AIM_SKID_REF_SPEED or 30) / v63, 0.3, 1.2)
        end

        v42 = 0
        v63 = math.rad(config.AIM_TOP_RUDDER_ONSET_DEG or 45)
        v43 = math.abs(v4)

        if v63 < v43 then
            v44 = (math.clamp((v43 - v63) / math.max(1.53588974175501 - v63, 0.001), 0, 1))
                * (math.clamp((1.9198621771937625 - v43) / 0.3490658503988659, 0, 1))
            v42 = -math.sin(v4) * (config.AIM_TOP_RUDDER_GAIN or 0.2) * v44 * v14
        end

        v43 = (config.AIM_ARI_GAIN or 0.08) * v38
        v44 = (a8 and a8.rateYawRudder or 0) * (config.AIM_ARI_RATE_GAIN or 1)
        v45 = 0
        v46 = config.AIM_YAW_DAMPER or 1
        local v82 = 0

        if v46 > 0 then
            v47 = math.clamp((1.0471975511965976 - math.abs(v4)) / 0.2617993877991494, 0, 1)
            v48 = a1.airVel or a3.AssemblyLinearVelocity
            v49 = -CFrame:VectorToObjectSpace(v48).Z

            if v47 > 0 and v49 > 10 then
                v48 = math.clamp(CFrame.LookVector.Y, -1, 1)
                v82 = (GRAVITY / v49 * math.sin(v4) * math.sqrt(1 - v48 * v48)
                    + Z_8 * math.tan((math.clamp(v8, -0.35, 0.35))))
                    * v47
            end

            v48 = Y_9 - v82
            v49 = config.AIM_YAW_DAMPER_WASHOUT or 1.2
            v50 = v49 + ((config.AIM_YAW_DAMPER_WASHOUT_COORD or 4) - v49) * v47
            v49 = a1._ydLP or v48
            v49 = v49 + (v48 - v49) * math.min(a5 / math.max(v50, 0.001), 1)
            a1._ydLP = v49
            v50 = a8 and a8.yaw

            if v50 and v50 > 0.001 and not a1.grounded then
                v45 = math.clamp(-v46 * (v48 - v49) / v50, -0.3, 0.3)
            end
        end

        v46 = 0
        v67 = a1.airVel or a3.AssemblyLinearVelocity
        local v83 = CFrame:VectorToObjectSpace(v67)

        if 10 < v83.Magnitude and 1 < -v83.Z then
            v67 = math.atan2(v83.X, -v83.Z)
            local v84 = a1._betaLP or v67
            v84 = v84 + (v67 - v84) * math.min(a5 / 1.5, 1)
            a1._betaLP = v84
            v46 = math.clamp(-(config.AIM_BETA_GAIN or 1.6) * v84, -0.08, 0.08)
        end

        v47 = a1._betaTrim or 0
        v48 = config.AIM_BETA_TRIM or 0.3

        if a1.grounded or v48 <= 0 then
            v47 = 0
        elseif not a1._coordOff then
            v49 = math.abs(a1.pilotYaw or 0)

            if v49 < 0.05 then
                v49 = a1.airVel or a3.AssemblyLinearVelocity
                v50 = CFrame:VectorToObjectSpace(v49)

                if 10 < v50.Magnitude then
                    v51 = -v50.Z

                    if v51 > 1 then
                        v49 = math.clamp((0.7853981633974483 - math.abs(v4)) / 0.2617993877991494, 0, 1)
                            * v40
                        v51 = config.AIM_BETA_TRIM_CAP or 0.15
                        v47 = math.clamp(v47 - v48 * math.clamp(math.atan2(v50.X, -v50.Z), -0.17453292519943295, 0.17453292519943295) * v49 * a5, -v51, v51)
                    end
                end
            end
        end

        a1._betaTrim = v47
        local v85 = false

        if _G.freecam ~= false then
            if not UserInputService:GetFocusedTextBox() then
                v49 = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
                v48 = false

                if v49 ~= nil then
                    v48 = v49.IsFocused == true
                end
            else
                v48 = true
            end

            v85 = not v48 and UserInputService:IsKeyDown(Enum.KeyCode.N)
        end

        if v85 and not a1._coordKeyWasDown then
            a1._coordOff = not a1._coordOff
        end

        a1._coordKeyWasDown = v85
        v48 = if not a1._coordOff then
            v39 * v40 + -v38 * 0.1 * (1 - v40) + v41 + (v43 + v44) * v40 + v42
                + v45 * v40
                + v46
                + v47
        else
            v45 * v40

        if config.MOUSE_AIM_MODE == "stick" then
            v46 = math.rad(config.AIM_STICK_PITCH_DEG or 10)
            v40 = math.rad(config.AIM_STICK_ROLL_DEG or 15)
            u6077 = config.AIM_STICK_CURVE or 1.5

            function v50(a1, a2) -- Line: 3451; upvalues: u6077 (val)
                local v1 = math.clamp(a1 / a2, -1, 1)
                return (math.sign(v1)) * (math.abs(v1)) ^ u6077
            end

            v51 = math.atan2(Unit_3.Y, -Unit_3.Z)
            v52 = math.atan2(Unit_3.X, -Unit_3.Z)
            v53 = math.clamp(v51 / v46, -1, 1)
            v35 = (math.sign(v53)) * math.abs(v53) ^ u6077 * (a1.qFeel or 1)
            v51 = math.clamp(v52 / v40, -1, 1)
            v38 = -((math.sign(v51)) * math.abs(v51) ^ u6077)
            v48 = 0
            v79 = 0
            v37 = 0
            a1.indiDrovePitch = false
            a1.indiDroveRoll = false
            a1._stickLaw = true
        elseif config.MANUAL_STICK == false or not FlightMode.stickLaw(mode) then
            a1._stickLaw = false
        else
            v46 = math.rad(config.AIM_STICK_PITCH_DEG or 10)
            v40 = math.rad(config.AIM_STICK_ROLL_DEG or 15)
            u6077 = config.AIM_STICK_CURVE or 1.5

            function v50(a1, a2) -- Line: 3451; upvalues: u6077 (val)
                local v1 = math.clamp(a1 / a2, -1, 1)
                return (math.sign(v1)) * (math.abs(v1)) ^ u6077
            end

            v51 = math.atan2(Unit_3.Y, -Unit_3.Z)
            v52 = math.atan2(Unit_3.X, -Unit_3.Z)
            v53 = math.clamp(v51 / v46, -1, 1)
            v35 = (math.sign(v53)) * math.abs(v53) ^ u6077 * (a1.qFeel or 1)
            v51 = math.clamp(v52 / v40, -1, 1)
            v38 = -((math.sign(v51)) * math.abs(v51) ^ u6077)
            v48 = 0
            v79 = 0
            v37 = 0
            a1.indiDrovePitch = false
            a1.indiDroveRoll = false
            a1._stickLaw = true
        end

        a1._lastPitch = v35
        a1._lastRoll = v38
        v49 = {}
        v49.aimWorld = LookVector
        v49.elevErr = v2
        v49.azimErr = v3
        v49.azimPath = v65
        v49.rCoord = v82
        v49.betaTrim = v47
        v49.rotTrim = a1._rotTrim
        v49.bind = u3509
        v49.bindRatio = u3740
        v49.elevFF = v20
        v49.ffRate = v29
        v49.authScale = v27
        v49.pitchSched = v26
        v49.limitNow = v75
        v49.limitSrc = v72
        v49.rollCommit = a1._rollCommit
        v49.carried = v1
        v49.offAxis = v5
        v49.aimUp = math.atan2(Unit_3.Y, -Unit_3.Z)
        v49.aimRight = math.atan2(Unit_3.X, -Unit_3.Z)
        v49.pursuitBank = v54
        v49.frozen = a1.aimFrozen
        v49.qAuthClip = v32
        v49.rAuthClip = v36
        v49.errRate = v30
        v49.qff = v21
        v49.cmdPitchRate = v79
        v49.cmdRollRate = v37
        v49.pitchInertiaScale = a1._pitchInertiaScale
        v49.pitchInertiaRatio = a8 and a8.pitchInertiaRatio or nil
        v49.bankNow = v4
        v49.bankCmd = v9
        v49.bankErr = v15
        v49.rollDemand = v16
        v49.psiDamp = v73
        v49.coordYaw = v39
        v49.skid = v41
        v49.ariYaw = v43 + v44
        v49.topRudder = v42
        v50 = a1._coordOff or false
        v49.coordOff = v50
        v49.yawDamp = v45
        v49.pursuit = v55
        v49.horizonAuth = v60
        v49.turnElev = v59
        v49.qLevel = v22
        v49.levelUpright = v23
        v49.altProt = v10
        v49.bankCap = v11
        v49.levelHold = v14
        v49.aimElev = v69
        v49.altHold = v24
        v49.altRef = a1._altRef
        v49.altCorr = v25
        v49.terr = v12
        v49.agl = a7
        v49.upright = v13
        v49.mode = mode
        v49.modeName = FlightMode.name(mode)
        v51 = math.abs(v38)
        v49.rollSat = v66 * 0.99 <= v51
        v49.rollAuth = v66
        v49.indi = v70
        v49.indiP = v70 and a1.indiPitch._dbg or nil
        v49.indiR = v70 and a1.indiRoll._dbg or nil
        v49.alphaNow = v8
        v49.alphaScale = v18
        v49.pullRate = v17
        v49.pushRate = v77
        v49.hardPull = v78
        v49.hardPush = v31
        v49.rollFade = v28
        v49.horizonFade = v7
        v49.qNorm = v33
        v49.qNormR = v34
        v49.satP = v19
        v49.dPitch = v35
        v49.dRoll = v38
        v49.iP = a1.ratePitch.i
        v49.iR = a1.rateRoll.i
        a1._dbg = v49

        debug.profileend()

        return v35, v38, (math.clamp(v48, -1, 1))
    end

    debug.profileend()

    return 0, 0, 0
end

return u21