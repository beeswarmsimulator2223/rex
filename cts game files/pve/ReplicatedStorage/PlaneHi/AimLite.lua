-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AimLite
-- Decompile time: 63.47 ms

local FlightMode = require(script.Parent.FlightMode)
local INDI = require(script.Parent.INDI)
local u10 = {}
u10.__index = u10

local function sqrtApproach(a1, a2, a3) -- Line: 41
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

local function wrapPi(a1) -- Line: 51
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

function u10.new(a1) -- Line: 55; upvalues: u10 (val), FlightMode (val), INDI (val)
    local v1 = setmetatable(
        {},
        u10
    )
    v1.config = a1
    v1.mode = FlightMode.clamp(a1.FLIGHT_MODE_DEFAULT)
    v1.indiPitch = INDI.new(a1, "pitch")
    v1.indiRoll = INDI.new(a1, "roll")

    return v1
end

function u10:Reset() -- Line: 64
    self.indiPitch:Reset()
    self.indiRoll:Reset()

    self._psiLP = nil
    self._ydLP = nil
    self._rollCommit = nil
    self._elevErrPrev = nil
    self._elevRateF = 0
end

function u10.SetActuatorState(a1, a2, a3) -- Line: 72
    a1.indiPitch:SetActuator(a2)
    a1.indiRoll:SetActuator(a3)
end

function u10.BleedIntegral(a1) -- Line: 78
end

function u10.Update(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 80; upvalues: FlightMode (val)
    debug.profilebegin("Plane.AimLite:Update")

    if a2 and not (a5 <= 0) and a8 and a8.pitch and a8.roll then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
        local config = a1.config
        local CFrame = a3.CFrame
        local mode = a1.mode or FlightMode.ENVELOPE
        local GRAVITY = config.GRAVITY or workspace.Gravity
        local v17 = (a6 or 0) * (config.STUDS_PER_METER or 3.57)
        local X = a4.X
        local Y = a4.Y
        local Z = a4.Z
        local LookVector = a2.LookVector
        local LookVector_2 = CFrame.LookVector
        local v18 = a1.aimCarried == true
        local v19 = 0

        if not v18 then
            v1 = (math.asin((math.clamp(LookVector.Y, -1, 1))))
                - math.asin((math.clamp(LookVector_2.Y, -1, 1)))
            v2 = Vector3.new(LookVector.X, 0, LookVector.Z)
            local v20 = Vector3.new(LookVector_2.X, 0, LookVector_2.Z)

            if 0.001 < v2.Magnitude and 0.001 < v20.Magnitude then
                v3 = math.min(v2.Magnitude, v20.Magnitude)
                local Unit = v2.Unit
                local Unit_2 = v20.Unit
                v19 = math.atan2(-Unit_2:Cross(Unit).Y, (math.clamp(Unit_2:Dot(Unit), -1, 1)))
                    * v3
            end
        else
            v2 = CFrame:VectorToObjectSpace(LookVector)
            v1 = math.atan2(v2.Y, -v2.Z)
            v19 = math.atan2(v2.X, -v2.Z)
        end

        local v21 = math.atan2(CFrame.RightVector.Y, CFrame.UpVector.Y)
        v2 = math.cos(v21)
        local Unit_3 = CFrame:VectorToObjectSpace(LookVector)

        if 0.0001 < Unit_3.Magnitude then
            Unit_3 = Unit_3.Unit
        end

        v3 = math.acos((math.clamp(-Unit_3.Z, -1, 1)))
        local v22 = math.rad(config.AIM_PURSUIT_START_DEG or 30)
        local v23 = math.rad(config.AIM_PURSUIT_FULL_DEG or 75)
        local v24 = math.clamp((v3 - v22) / math.max(v23 - v22, 0.001), 0, 1)
        v23 = -math.atan2(Unit_3.X, Unit_3.Y)
        local v25 = math.clamp((v3 - v22 * 0.5) / math.max(v22 * 0.5, 0.001), 0, 1)
        v24 = math.max(v24, (math.clamp((math.abs(v23) - 1.5707963267948966) / 0.5235987755982988, 0, 1)) * v25)
        local v26 = 0
        v25 = math.sqrt(Unit_3.X ^ 2 + Unit_3.Y ^ 2)

        if v25 > 0.0001 then
            v22 = Unit_3.Y / v25

            if v22 < 0 then
                v22 = v22
                    * math.clamp((math.abs(config.G_LIMIT_NEG or -3)) / math.max(config.G_LIMIT_PITCH or 6, 0.001), 0, 1)
            end

            v26 = (math.atan2(v25, -Unit_3.Z)) * v22
        end

        local v27 = math.clamp(v2 / math.max(math.cos((math.rad(config.AIM_STEEP_BANK_DEG or 60))), 0.05), -1, 1)
        local v28 = v1 * (if not v18 then v27 else 1)
        v1 = (1 - v24) * v28 + v24 * v26
        local _elevErrPrev = a1._elevErrPrev
        a1._elevErrPrev = v1

        if not _elevErrPrev or not (a5 < 0.2) then
            a1._elevRateF = 0
        else
            local v29 = math.clamp((v1 - _elevErrPrev) / a5, -3, 3)
            local v30 = a1._elevRateF or 0
            a1._elevRateF = v30 + (v29 - v30) * math.min(a5 / 0.08, 1)
        end

        local v31 = math.rad(config.AIM_DEADZONE_DEG or 0.4)

        if math.abs(v1) < v31 then
            v1 = 0
        end

        if math.abs(v19) < v31 then
            v19 = 0
        end

        local u1588 = "none"
        local u1647 = 1

        local function bindNote(a1, a2) -- Line: 181; upvalues: u1647 (ref), u1588 (ref)
            if a2 == a2 and a2 < u1647 - 0.0001 then
                local v1 = math.max(a2, 0)
                u1588 = a1
                u1647 = v1
            end
        end

        local function bindClamp(a1, a2, a3) -- Line: 186; upvalues: u1647 (ref), u1588 (ref)
            local v1 = math.abs(a2)

            if v1 > 1e-06 then
                v1 = (math.abs(a3)) / math.abs(a2)

                if v1 == v1 and v1 < u1647 - 0.0001 then
                    local v2 = math.max(v1, 0)
                    u1588 = a1
                    u1647 = v2
                end
            end
        end

        local v32 = 0

        if config.AIM_BANK_D and 0 < config.AIM_BANK_D then
            local LookVector_3 = CFrame.LookVector
            v4 = Vector3.new(LookVector_3.X, 0, LookVector_3.Z)
            v5 = 0

            if 0.001 < v4.Magnitude then
                v6 = a3.AssemblyAngularVelocity:Cross(LookVector_3)
                v5 = v4:Cross((Vector3.new(v6.X, 0, v6.Z))).Y / v4.Magnitude
            end

            v4 = a1._psiLP or v5
            v4 = v4
                + (v5 - v4)
                    * math.min(a5 / math.max(config.AIM_BANK_D_WASHOUT or 1.5, 0.001), 1)
            a1._psiLP = v4
            v32 = config.AIM_BANK_D * (v5 - v4)
        end

        local v33 = config.AIM_BANK_P or 2.4
        v4 = config.AIM_BANK_P_REF_MS or 40

        if a6 and a6 < v4 then
            v33 = v33 * math.clamp((a6 / v4) ^ 2, 0.5, 1)
        end

        v4 = config.AIM_BANK_LIMIT_DEG and math.rad(config.AIM_BANK_LIMIT_DEG)
            or 3.141592653589793
        v6 = v4
            + (math.max(math.min(math.rad(config.AIM_PURSUIT_MAX_BANK_DEG or 180), 3.141592653589793), v4)
                - v4)
                * v24
                * v24
        v5 = (math.clamp((math.abs(v19) - 0.05235987755982989) / 0.15707963267948966, 0, 1)) * 0.6
            + 1
        v4 = math.clamp(math.atan(-v33 * v19 * v5 - v32), -v6, v6)
        v33 = (v21
            + ((1 - v24) * ((v4 - v21 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                + v24 * v23)
            + 3.141592653589793)
            % 6.283185307179586
            - 3.141592653589793
        v5 = math.clamp(v33, -v6, v6)
        local v34 = (v5 - v21 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        local v35 = v34

        if 2.6179938779914944 < (math.abs(v34)) then
            if a1._rollCommit and a1._rollCommit * v34 < 0 then
                v34 = v34 + (if not (v34 < 0) then -6.283185307179586 else 6.283185307179586)
            end

            a1._rollCommit = if not (v34 >= 0) then -1 else 1
        elseif (math.abs(v34)) < 2.0943951023931953 then
            a1._rollCommit = nil
        end

        local v36 = math.abs(v33)

        if math.abs(v5) + 0.0001 < v36 then
            v36 = (math.abs(v5)) / math.max(math.abs(v33), 1e-06)

            if v36 == v36 and v36 < u1647 - 0.0001 then
                u1588 = "bankLimit"
                u1647 = math.max(v36, 0)
            end
        end

        v5 = config.AIM_MAX_PITCH_RATE or 1.1
        v33 = config.AIM_ATT_PITCH_P_FBW or 5
        v36 = v5
        local v37 = (config.G_LIMIT_PITCH or 6) * (config.AIM_G_FRACTION or 0.34)

        if v37 > 0 and v17 > 1 then
            v36 = math.min(v36, v37 * GRAVITY / v17)
        end

        v37 = config.AIM_MAX_PUSH_RATE or v5

        if FlightMode.gEnvelope(mode) and v17 > 1 then
            v37 = math.min(v37, (1 - (config.G_LIMIT_NEG or -3)) * GRAVITY / v17)
        end

        local v38 = config.AIM_LEVEL_TURN_COS_FLOOR or 0.25
        local v39 = 1 - v24
        local v40 = 0
        local v41 = 0
        local v42 = 0
        local v43 = 0

        if v17 > 10 then
            v40 = GRAVITY / v17 * math.sin(v21) ^ 2
                / math.max(math.abs(v2), v38)
            v41 = math.clamp(v2 / v38, 0, 1)
        end

        if v41 > 0 then
            v42 = v40 * v41 * v39
            local effMass = a1.effMass or a3.AssemblyMass

            if effMass == effMass and effMass < (1 / 0) then
                v8 = effMass * GRAVITY
                    / math.max(v17 * v17 * (config.LIFT_POWER or 1), 1)
                v9 = math.max(math.abs(v2), v38)
                v1 = v1
                    + v39 * v41
                        * math.clamp(v8 * (1 / v9 - 1) / (config.AIM_LIFT_SLOPE or 4.9), 0, (math.rad(config.AIM_TURN_COMP_MAX_DEG or 5)))
            end
        end

        v38 = 0

        if v17 > 10 and v26 > 0 then
            v38 = math.max(math.min(v33 * v26, v40) - v42, 0) / v33 * (1 - v24)
            v43 = v43 + v38
        end

        if v17 > 10 and v24 > 0 and v26 > 0 and v41 > 0 then
            v7 = GRAVITY / v17 * 0.5 / v33
            v8 = math.max(0, (v40 * v41 - v42 - v33 * v38) / (v33 * v24) + (math.clamp(v28, -v7, v7)))
            v10 = math.max(math.clamp((math.asin((math.clamp(LookVector.Y, -1, 1)))) / 0.4363323129985824, 0, 1), (math.clamp(-3, 0, 1)))
            v9 = math.max(0, v26 - v8) * v41 * (1 - v10)

            if v9 > 0 then
                v10 = v24 * v26
                v1 = v1 - v24 * v9
                v11 = v10 - v24 * v9
                v12 = math.abs(v10)

                if v12 > 1e-06 then
                    v12 = (math.abs(v11)) / math.abs(v10)

                    if v12 == v12 and v12 < u1647 - 0.0001 then
                        u1588 = "pursuitLevel"
                        u1647 = math.max(v12, 0)
                    end
                end
            end
        end

        v28 = config.AIM_ROLL_PRIORITY or 0.7
        local v44 = 1 - v28
            + v28 * math.cos((math.clamp(math.abs(v35), 0, 1.5707963267948966)))

        if v44 == v44 and v44 < u1647 - 0.0001 then
            u1588 = "rollPriority"
            u1647 = math.max(v44, 0)
        end

        v28 = 1
        v26 = config.AIM_PITCH_P_REF_MS or 60

        if a6 and a6 < v26 then
            v28 = math.clamp((a6 / v26) ^ 2, 0.5, 1)
        end

        v26 = config.INDI_NU_MARGIN or 0.8
        local v45 = a8.pitch * math.min(1, a8.pitchLimit or 1) * v26
        v7 = (a1._elevRateF or 0) * 0.3

        if 0 < v7 * v1 then
            v7 = 0
        end

        v10 = v1 + v7
        v11 = v33 * v28

        if v11 <= 0 then
            v9 = 0
        elseif not (v45 <= 0) then
            v12 = v45 / (v11 * v11)
            v13 = math.abs(v10)

            if not (v13 <= v12) then
                v14 = math.sqrt(2 * v45 * (v13 - v12 * 0.5))
                v9 = v10 >= 0 and v14 or -v14
            else
                v9 = v11 * v10
            end
        else
            v9 = v11 * v10
        end

        v8 = v9 * v44
        v7 = v33 * v43 * v28
        v33 = math.clamp(v8 + v7, -v37, v36)
        v9 = if not (v33 >= 0) then "Gbudget-push" else "Gbudget-pull"
        v10 = v8 + v7
        v11 = math.abs(v10)

        if v11 > 1e-06 then
            v11 = (math.abs(v33)) / math.abs(v10)

            if v11 == v11 and v11 < u1647 - 0.0001 then
                u1588 = v9
                u1647 = math.max(v11, 0)
            end
        end

        v9 = v5
        v10 = v5

        if FlightMode.gEnvelope(mode) and v17 > 1 then
            v9 = math.min(v5, (config.G_LIMIT_PITCH or 6) * GRAVITY / v17)
            v10 = math.min(v5, (1 - (config.G_LIMIT_NEG or -3)) * GRAVITY / v17)
        end

        v8 = v33 + v42
        v5 = math.clamp(v8, -v10, v9)
        v11 = if not (v5 >= 0) then "Glimit-push" else "Glimit-pull"
        v13 = math.abs(v8)

        if v13 > 1e-06 then
            v13 = (math.abs(v5)) / math.abs(v8)

            if v13 == v13 and v13 < u1647 - 0.0001 then
                u1588 = v11
                u1647 = math.max(v13, 0)
            end
        end

        if v17 > 1 and v5 > 0 then
            v8 = math.max(config.G_LIMIT_PITCH or 6, 1.05)
            v45 = GRAVITY / v17 * (v8 - 1 / v8)

            if v45 < v5 then
                v12 = math.abs(v5)

                if v12 > 1e-06 then
                    v12 = (math.abs(v45)) / math.abs(v5)

                    if v12 == v12 and v12 < u1647 - 0.0001 then
                        u1588 = "Gcapability"
                        u1647 = math.max(v12, 0)
                    end
                end

                v5 = v45
            end
        end

        if v17 > 10 and v5 < 0 then
            v11 = math.clamp(math.abs((math.sin(v21))) / 0.5, 0, 1)
            v13 = v5
                + (math.min(0, GRAVITY / v17 * (0.25 - CFrame.UpVector.Y)) - v5)
                    * v11

            if v5 < v13 then
                v15 = math.abs(v5)

                if v15 > 1e-06 then
                    v15 = (math.abs(v13)) / math.abs(v5)

                    if v15 == v15 and v15 < u1647 - 0.0001 then
                        u1588 = "bankedPush"
                        u1647 = math.max(v15, 0)
                    end
                end

                v5 = v13
            end
        end

        local v46 = a8.pitch * (config.AIM_PITCH_AUTH_TAU or 0.6)
        local v47 = math.clamp(v5, -v46, v46)
        v46 = v47 ~= v5
        v12 = math.abs(v5)

        if v12 > 1e-06 then
            v12 = (math.abs(v47)) / math.abs(v5)

            if v12 == v12 and v12 < u1647 - 0.0001 then
                u1588 = "elevatorAuthority"
                u1647 = math.max(v12, 0)
            end
        end

        v5 = v47

        if not a1.grounded then
            v11 = a1.indiPitch:Step(v5, X, a8.pitch, a5, (math.min(1, a8.pitchLimit or 1)))
        else
            v11 = math.clamp(v1 / 0.20943951023931956, -1, 1)
            a1.indiPitch:Reset()
            a1.indiRoll:Reset()
        end

        local v48 = config.AIM_ROLL_AUTHORITY_FBW or 0.85

        if a8.rollLimit then
            v48 = math.min(v48, a8.rollLimit)
        end

        local v49 = config.AIM_MAX_ROLL_RATE or 2.8
        v47 = a8.roll * v48 * v26
        v15 = config.AIM_ATT_ROLL_P_FBW or 2.5

        if v15 <= 0 then
            v13 = 0
        elseif not (v47 <= 0) then
            local v50 = v47 / (v15 * v15)
            v16 = math.abs(v34)

            if not (v16 <= v50) then
                local v51 = math.sqrt(2 * v47 * (v16 - v50 * 0.5))
                v13 = v34 >= 0 and v51 or -v51
            else
                v13 = v15 * v34
            end
        else
            v13 = v15 * v34
        end

        v26 = math.clamp(v13, -v49, v49)
        v49 = (config.AIM_ROLL_AUTH_TAU or 0.55)
            * math.clamp(117 / math.max(v17, 1), 0.25, 2)
        v17 = a8.roll * math.max(v48, 0.05) * v49
        v49 = math.clamp(v26, -v17, v17)
        v17 = v49 ~= v26
        v26 = v49
        v49 = a1.indiRoll:Step(v26, Z, a8.roll, a5, v48)
        local v52 = math.max(a6 or 1, 1)
        v47 = math.clamp(v52 / 15, 0, 1)
        v12 = (math.sin(v21)) * (config.AIM_COORD_GAIN or 0.22)
            * math.clamp(10 / v52, 0.2, 2)
        v52 = (config.AIM_ARI_GAIN or 0.08) * v49
        v13 = 0
        v14 = config.AIM_YAW_DAMPER or 0.6

        if v14 > 0 then
            v15 = a1._ydLP or Y
            v15 = v15
                + (Y - v15)
                    * math.min(a5 / math.max(config.AIM_YAW_DAMPER_WASHOUT or 1.2, 0.001), 1)
            a1._ydLP = v15

            if a8.yaw and 0.001 < a8.yaw and not a1.grounded then
                v13 = math.clamp(-v14 * (Y - v15) / a8.yaw, -0.3, 0.3)
            end
        end

        v15 = {
            elevErr = v1,
            azimErr = v19,
            carried = v18,
            frozen = a1.aimFrozen,
            offAxis = v3,
            pursuit = v24,
            pursuitBank = v23,
            aimUp = math.atan2(Unit_3.Y, -Unit_3.Z),
            aimRight = math.atan2(Unit_3.X, -Unit_3.Z),
            bankNow = v21,
            bankCmd = v4,
            bankErr = v34,
            rollDemand = v35,
            rollCommit = a1._rollCommit,
            psiDamp = v32,
            limitNow = v6,
            limitSrc = "bankLimit",
            bind = u1588,
            bindRatio = u1647,
            elevFF = v43,
            ffRate = v7,
            errRate = v33,
            qff = v42,
            turnElev = v38,
            qLevel = v40,
            levelUpright = v41,
            levelHold = v39,
            horizonAuth = v27,
            pullRate = v36,
            pushRate = v37,
            hardPull = v9,
            hardPush = v10,
            cmdPitchRate = v5,
            cmdRollRate = v26,
            rollFade = v44,
            authScale = v44,
            horizonFade = v25,
            pitchSched = v28,
            qAuthClip = v46,
            rAuthClip = v17,
        }
        v16 = math.abs(v49)
        v15.rollSat = v48 * 0.99 <= v16
        v15.rollAuth = v48
        v15.satP = 0.99 <= (math.abs(v11))
        v15.indi = true
        v15.indiP = a1.indiPitch._dbg
        v15.indiR = a1.indiRoll._dbg
        v15.coordYaw = v12
        v15.ariYaw = v52
        v15.yawDamp = v13
        v15.skid = 0
        v15.topRudder = 0
        v15.alphaScale = 1
        v15.qNorm = 1
        v15.iP = 0
        v15.iR = 0
        v15.dPitch = v11
        v15.dRoll = v49
        v15.mode = mode
        v15.modeName = FlightMode.name(mode)
        a1._dbg = v15

        debug.profileend()

        return v11, v49,
            (math.clamp((v12 + v52 + v13) * v47 + -v49 * 0.1 * (1 - v47), -1, 1))
    end

    debug.profileend()

    return 0, 0, 0
end

return u10