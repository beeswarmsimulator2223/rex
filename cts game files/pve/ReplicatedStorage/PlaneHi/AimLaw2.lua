-- Script path: game:GetService("ReplicatedStorage").PlaneHi.AimLaw2
-- Decompile time: 118.16 ms

local u0 = {
    DEFAULTS = {
        P2_POINT_TAU = 0.25,
        P2_STOP_MARGIN = 1.3,
        P2_TURN_TAU = 0.4,
        P2_REACH_DEG = 3,
        P2_ROLL_SHARE = 0.6,
        P2_ROLL_K = 4,
        P2_N_K = 5,
        P2_FF_BANK_SMOOTH = 0.25,
        P2_FF_BANK_DEAD = 1,
        P2_RUN_MIN = 1.5,
        P2_BANK_SMOOTH = 0.05,
        P2_SOFT_DEG = 3,
        P2_LEAD = 0.1,
        P2_PUSH_SIDE = 30,
        P2_PUSH_DEG = 25,
        P2_PUSH_BANK = 35,
    },
}

local function smoothstep(a1, a2, a3) -- Line: 52
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function shedTurn(a1) -- Line: 58; types: a1: number
    local v1 = math.sqrt((math.max(a1 * a1 - 1, 0)))
    return a1 * v1 - math.log(a1 + v1)
end

local function rollTo(a1, a2) -- Line: 63; types: a1: userdata, a2: vector
    local v1 = a1:VectorToObjectSpace(a2)
    return (math.atan2(-v1.X, v1.Y))
end

local function k(a1, a2) -- Line: 69; upvalues: u0 (val)
    local v1 = a1:_k(a2)

    if v1 == nil then
        v1 = u0.DEFAULTS[a2]
    end

    return v1
end

function u0.worldMoved(a1, a2) -- Line: 77
    local v1
    local _p2 = a1._p2

    if not _p2 then
        return
    end

    for i, j in {"aimPrev", "ff", "ffPath", "aSmooth", "upWant"} do
        if _p2[j] then
            v1 = _p2[j]
            _p2[j] = (a2:VectorToWorldSpace(v1))
        end
    end
end

function u0.update(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 89
    -- upvalues: u0 (val)
    -- types: a2: vector, a4: vector, a5: number
    local Unit_8, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
    local _p2 = a1._p2

    if not _p2 then
        a1._p2 = {
            ff = Vector3.new(0, 0, 0),
            ffPath = Vector3.new(0, 0, 0),
            pushing = false,
            rollSign = 0,
            yawI = 0,
        }
    end

    local config = a1.config
    local _dbg = a1._dbg
    local CFrame_2 = a3.CFrame
    local LookVector = CFrame_2.LookVector
    local UpVector = CFrame_2.UpVector
    local v21 = a7 or {}
    local v22 = a1.config.STUDS_PER_METER or 1
    local airVel = a1.airVel or a3.AssemblyLinearVelocity
    local v23 = airVel / v22
    local v24 = math.max(v23.Magnitude, 1)
    local v25 = CFrame_2:VectorToObjectSpace(v23)
    local v26 = math.atan2(-v25.Y, (math.max(-v25.Z, 0.001)))
    local v27 = math.atan2(v25.X, (math.max(-v25.Z, 0.001)))
    local Unit = if not (1 < v23.Magnitude) then LookVector else v23.Unit
    local X_2 = a4.X
    local Y = a4.Y
    local Z = a4.Z
    local v28 = 1
    local AeroForce = a3:FindFirstChild("AeroForce")
    local AssemblyMass = a3.AssemblyMass

    if AeroForce and AeroForce:IsA("VectorForce") and AssemblyMass > 0 then
        v28 = (AeroForce.Force:Dot(UpVector)) / (AssemblyMass * 9.81 * v22)
    end

    local Y_2 = UpVector.Y

    if _p2.aimPrev then
        local v29 = _p2.aimPrev:Cross(a2)
        local Magnitude_2 = v29.Magnitude
        v5 = if not (Magnitude_2 > 1e-07) then
            Vector3.new(0, 0, 0)
        else
            v29.Unit * (math.asin((math.min(Magnitude_2, 1))) / a5)
        v4 = a1:_k("AIM_FF_MOST")

        if v4 < v5.Magnitude then
            v5 = v5.Unit * v4
        end

        _p2.ff = _p2.ff:Lerp(v5, 1 - (math.exp(-a5 / (math.max(a1:_k("AIM_FF_SMOOTH"), 0.001)))))
        local ffPath = _p2.ffPath
        local P2_FF_BANK_SMOOTH = a1:_k("P2_FF_BANK_SMOOTH")

        if P2_FF_BANK_SMOOTH == nil then
            P2_FF_BANK_SMOOTH = u0.DEFAULTS.P2_FF_BANK_SMOOTH
        end

        _p2.ffPath = ffPath:Lerp(v5, 1 - (math.exp(-a5 / (math.max(P2_FF_BANK_SMOOTH, 0.001)))))
    end

    _p2.aimPrev = a2
    local ff_2 = if not a1.aimFrozen then _p2.ff else Vector3.new(0, 0, 0)
    v4 = math.rad((a1:_k("AIM_FF_DEAD")))

    if v4 > 0 then
        v6 = v4 * 2
        v8 = math.clamp((ff_2.Magnitude - v4) / (v6 - v4), 0, 1)
        ff_2 = ff_2 * (v8 * v8 * (3 - v8 * 2))
    end

    v4 = Vector3.new(0, 0, 0)
    local ffPath_2 = _p2.ffPath
    local P2_FF_BANK_DEAD = a1:_k("P2_FF_BANK_DEAD")

    if P2_FF_BANK_DEAD == nil then
        P2_FF_BANK_DEAD = u0.DEFAULTS.P2_FF_BANK_DEAD
    end

    v6 = math.rad(P2_FF_BANK_DEAD)

    if not a1.aimFrozen and 1e-05 < ffPath_2.Magnitude then
        v8 = v6 * 2
        v10 = math.clamp((ffPath_2.Magnitude - v6) / (v8 - v6), 0, 1)
        v4 = ffPath_2 * (v10 * v10 * (3 - v10 * 2))
    end

    v6 = a1:_k("AIM_FF_BANK_RUN_FULL")

    if v6 > 0 then
        local ff_3 = _p2.ff
        v8 = false
        local Magnitude_3 = ffPath_2.Magnitude
        local P2_RUN_MIN = a1:_k("P2_RUN_MIN")

        if P2_RUN_MIN == nil then
            P2_RUN_MIN = u0.DEFAULTS.P2_RUN_MIN
        end

        if math.rad(P2_RUN_MIN) < Magnitude_3 then
            v8 = true

            if not (ff_3.Magnitude < 0.0001) then
                v8 = 0 < (ff_3.Unit:Dot(ffPath_2.Unit))
            end
        end

        v9 = if not v8 then
            math.max((_p2.ffRun or 0) - a5 * 2, 0)
        else
            (_p2.ffRun or 0) + a5
        _p2.ffRun = v9
        v10 = a1:_k("AIM_FF_BANK_RUN_IN")
        v8 = math.clamp((_p2.ffRun - v10) / (v6 - v10), 0, 1)
        v4 = v4 * (v8 * v8 * (3 - v8 * 2))
    end

    v4 = v4 - Unit * v4:Dot(Unit)
    v5 = a1:_k("AIM_INPUT_SMOOTH")

    if not (v5 > 0) or a1.aimFrozen then
        _p2.aSmooth = nil
        v2 = a2
    else
        _p2.aSmooth = if not _p2.aSmooth then
            a2
        else
            _p2.aSmooth:Lerp(a2, 1 - (math.exp(-a5 / v5))).Unit
        local aSmooth_2 = _p2.aSmooth
        v7 = ff_2 * v5

        if 1e-06 < v7.Magnitude then
            aSmooth_2 = (CFrame.fromAxisAngle(v7.Unit, v7.Magnitude)):VectorToWorldSpace(aSmooth_2)
        end

        v2 = aSmooth_2
    end

    v5 = config.G_LIMIT_PITCH or 7
    v6 = math.max(config.G_LIMIT_NEG or -3, (a1:_k("AIM_NEG_G")))
    v7 = math.rad(a1.stallAngleDeg or config.STALL_ANGLE or 15)
    v8 = math.min(v7 - math.rad((a1:_k("AIM_ALPHA_MARGIN"))), v7 * a1:_k("AIM_ALPHA_SHARE"), (math.rad((a1:_k("AIM_ALPHA_LIMIT_DEG")))))

    if a1.limitOff then
        v8 = 1.5533430342749532
    end

    v7 = -v8 * 0.6
    v9 = (math.max(math.abs(v28), 0.3))
        / math.max(math.abs(v26 + 0.026179938779914945), 0.03490658503988659)
    _p2.perA = (_p2.perA or v9)
        + (v9 - (_p2.perA or v9)) * (1 - math.exp(-a5 / 0.3))
    v9 = math.max(_p2.perA, 2)
    v10 = math.clamp(v9 * (v8 + 0.026179938779914945), 1.05, v5)
    local v30 = v10 * 9.81 / v24
    local v31 = v21.rollLimit or 1
    local v32 = v21.pitchLimit or 1
    local v33 = math.rad((a1:_k("AIM_ROLL_RATE")))

    if config.ROLL_PB2V and config.WING_SPAN_M and a6 then
        v33 = math.min(v33, (a1:_k("AIM_ROLL_AVAIL")) * config.ROLL_PB2V * 2 * a6 / config.WING_SPAN_M * v31)
    end

    v33 = math.max(v33, 0.17453292519943295)
    local rollPhys = v21.rollPhys or v21.roll or 2
    local P2_ROLL_SHARE = a1:_k("P2_ROLL_SHARE")

    if P2_ROLL_SHARE == nil then
        P2_ROLL_SHARE = u0.DEFAULTS.P2_ROLL_SHARE
    end

    local v34 = math.max(rollPhys * v31 * P2_ROLL_SHARE, 0.3)
    local v35 = math.max((v21.pitchPhys or v21.pitch or 1) * v32, 0.05)
    local v36 = math.max(1 / math.max(config.CS_MAX_SLEW or 6, 0.2), 0.16666666666666666)
    local v37 = math.acos((math.clamp(1 / v10, -1, 1)))
    local v38 = v37 / v33
    local v39 = if not (v33 / v34 < v38) then
        math.sqrt(v37 / v34) * 2
    else
        v37 / v33 + v33 / v34
    local v40 = math.sqrt((v10 - 1) / v9 / v35) * 2
    local P2_STOP_MARGIN = a1:_k("P2_STOP_MARGIN")

    if P2_STOP_MARGIN == nil then
        P2_STOP_MARGIN = u0.DEFAULTS.P2_STOP_MARGIN
    end

    local v41 = (math.max(v39, v40) + v36) * P2_STOP_MARGIN
    local v42 = math.max((v10 - 1) / ((v40 + v36) * P2_STOP_MARGIN), 0.5)
    local v43 = math.max(v37 / ((v39 + v36) * P2_STOP_MARGIN), 0.08726646259971647)
    v39 = math.acos((math.clamp(LookVector:Dot(v2), -1, 1)))
    v38 = LookVector:Cross(v2)
    local Unit_6 = if not (0.0001 < v38.Magnitude) then
        if not (v39 > 1) then Vector3.new(0, 0, 0) else CFrame_2.RightVector
    else
        v38.Unit
    v40 = math.max(v39 - math.rad((a1:_k("AIM_DEADZONE_DEG"))), 0)
    local v44 = v2
    local v45 = math.clamp(1 / v9 - 0.026179938779914945, 0, v8)
    local v46 = v2:Cross((Vector3.new(0, 1, 0)))

    if 0.001 < v46.Magnitude then
        v44 = (CFrame.fromAxisAngle(v46.Unit, -v45)):VectorToWorldSpace(v2)
    end

    v45 = math.acos((math.clamp(Unit:Dot(v44), -1, 1)))
    v46 = Unit:Cross(v44)
    local Unit_7 = if not (1e-05 < v46.Magnitude) then
        if not (v45 > 1) then Vector3.new(0, 0, 0) else CFrame_2.RightVector
    else
        v46.Unit
    local v47 = v28 * 9.81 * UpVector - Vector3.new(0, 9.8100004196167, 0)
    v47 = v47 - Unit * (v47:Dot(Unit))
    local v48 = (Unit:Cross(v47) / v24 - v4):Dot(Unit_7)
    local P2_LEAD = a1:_k("P2_LEAD")

    if P2_LEAD == nil then
        P2_LEAD = u0.DEFAULTS.P2_LEAD
    end

    v44 = math.max(v45 - math.max(v48, 0) * P2_LEAD, 0)
    local v49 = v24 / 9.81
    local v50 = math.exp((math.min(v44 * v49 * v43, 6)))
    local v51 = v49 * 2 * v42 * v44
    v49 = v10
    local v52 = math.sqrt((math.max(v10 * v10 - 1, 0)))

    if not (v51 < v10 * v52 - math.log(v10 + v52)) then
        v1 = a1
    else
        v13 = 1
        v52 = v10

        for i = 1, 14 do
            v15 = (v13 + v52) / 2
            v17 = math.sqrt((math.max(v15 * v15 - 1, 0)))

            if not (v51 < v15 * v17 - math.log(v15 + v17)) then
                v13 = v15
            else
                v52 = v15
            end
        end

        v49 = (v13 + v52) / 2
    end

    v48 = math.min(v10, v50, v49)
    local v53 = v44 * v44
    local P2_TURN_TAU = v1:_k("P2_TURN_TAU")

    if P2_TURN_TAU == nil then
        P2_TURN_TAU = u0.DEFAULTS.P2_TURN_TAU
    end

    v15 = math.max(P2_TURN_TAU, 0.05)
    local P2_SOFT_DEG = v1:_k("P2_SOFT_DEG")

    if P2_SOFT_DEG == nil then
        P2_SOFT_DEG = u0.DEFAULTS.P2_SOFT_DEG
    end

    local v54 = v53 / (v15 * (v44 + (math.rad(P2_SOFT_DEG)) + 1e-06))
    v47 = math.min(math.sqrt((math.max(v48 * v48 - 1, 0))) * 9.81 / v24, v54)
    v44 = Vector3.new(0, 9.8100004196167, 0)
    v44 = v44 - Unit * v44:Dot(Unit)
    v49 = Unit_7 * v47 + v4

    if v30 < v49.Magnitude then
        v49 = v49.Unit * v30
    end

    v46 = v49:Cross(v23)
    v49 = v44 + v46
    v49 = v49 - Unit * v49:Dot(Unit)
    v44 = math.min(v49.Magnitude / 9.81, v10)
    v50 = UpVector - Unit * UpVector:Dot(Unit)
    v13 = false

    if not (v49.Magnitude < 0.3) then
        local Unit_9 = v49.Unit
        v54 = if not _p2.pushing then 0 else 5
        v53 = false
        v14 = v49:Dot(v50)

        if v14 < 0 then
            v53 = false
            v14 = v49:Dot(UpVector) / 9.81

            if v6 - (if not _p2.pushing then 0.2 else 0.6) < v14 then
                v53 = false
                local Y_3 = UpVector.Y
                local P2_PUSH_BANK = v1:_k("P2_PUSH_BANK")

                if P2_PUSH_BANK == nil then
                    P2_PUSH_BANK = u0.DEFAULTS.P2_PUSH_BANK
                end

                v17 = P2_PUSH_BANK + v54 * 2

                if math.cos((math.rad(v17))) < Y_3 then
                    v53 = false
                    v14 = math.deg(v39)
                    local P2_PUSH_DEG = v1:_k("P2_PUSH_DEG")

                    if P2_PUSH_DEG == nil then
                        P2_PUSH_DEG = u0.DEFAULTS.P2_PUSH_DEG
                    end

                    if v14 < P2_PUSH_DEG + v54 then
                        v53 = false
                        v17 = CFrame_2:VectorToObjectSpace(-Unit_9)
                        v14 = math.abs((math.atan2(-v17.X, v17.Y)))
                        v17 = CFrame_2:VectorToObjectSpace(Unit_9)

                        if v14 < math.abs((math.atan2(-v17.X, v17.Y))) then
                            v17 = CFrame_2:VectorToObjectSpace(-Unit_9)
                            v14 = math.abs((math.atan2(-v17.X, v17.Y)))
                            local P2_PUSH_SIDE = v1:_k("P2_PUSH_SIDE")

                            if P2_PUSH_SIDE == nil then
                                P2_PUSH_SIDE = u0.DEFAULTS.P2_PUSH_SIDE
                            end

                            v53 = v14 < math.rad(P2_PUSH_SIDE + v54)
                        end
                    end
                end
            end
        end

        Unit_8 = if not v53 then Unit_9 else -Unit_9
    else
        Unit_8 = if not (0.001 < v50.Magnitude) then UpVector else v50.Unit
    end

    _p2.pushing = v13

    if v1.aimCarried then
        v50 = (v4:Cross(v23)) + Vector3.new(0, 9.8100004196167, 0)
        v50 = v50 - Unit * v50:Dot(Unit)

        if 0.3 < v50.Magnitude then
            Unit_8 = v50.Unit
        end
    end

    v53 = -v11
    local P2_BANK_SMOOTH = v1:_k("P2_BANK_SMOOTH")

    if P2_BANK_SMOOTH == nil then
        P2_BANK_SMOOTH = u0.DEFAULTS.P2_BANK_SMOOTH
    end

    v23 = 1 - math.exp(v53 / (math.max(P2_BANK_SMOOTH, 0.001)))
    _p2.upWant = if not _p2.upWant then Unit_8 else _p2.upWant:Lerp(Unit_8, v23)

    if _p2.upWant.Magnitude < 0.001 then
        _p2.upWant = Unit_8
    end

    v54 = CFrame_2:VectorToObjectSpace(_p2.upWant.Unit)
    v23 = math.atan2(-v54.X, v54.Y)

    if 2.6179938779914944 < (math.abs(v23))
        and _p2.rollSign ~= 0
        and (math.sign(v23)) ~= _p2.rollSign then
        v23 = v23 + _p2.rollSign * 2 * 3.141592653589793
    end

    _p2.rollSign = if not (0.3490658503988659 < (math.abs(v23))) then 0 else math.sign(v23)
    v54 = v23
        - Z / (math.max(math.cos(v26), 0.3))
            * ((v1:_k("AIM_ROLL_LAG")) + (v1:_k("AIM_ACT_LEAD_R")) * v1:_actLag())

    if (math.sign(v54)) ~= math.sign(v23) then
        v54 = 0
    end

    v52 = math.abs(v54)
    v53 = v33
        * math.clamp(1 - ((math.abs(v26)) - math.rad((v1:_k("AIM_ROLL_FREE_ALPHA")))) * 0.75 / math.rad((v1:_k("AIM_ROLL_SLOW_ALPHA")) - (v1:_k("AIM_ROLL_FREE_ALPHA"))), 0.25, 1)
    v15 = math.sign(v23)
    local v55 = math.sqrt(v34 * 2 * v52)
    local P2_ROLL_K = v1:_k("P2_ROLL_K")

    if P2_ROLL_K == nil then
        P2_ROLL_K = u0.DEFAULTS.P2_ROLL_K
    end

    v14 = v15 * math.min(v53, v55, P2_ROLL_K * v52)
    v52 = os.clock()
    v15 = v1._keyRoll or 0

    if 0.02 < (math.abs(v15)) then
        v14 = v15 * math.min(v1:_k("AIM_KEY_ROLL_RATE"), v33)
        v1._keyHeld = true
    elseif v1._keyHeld then
        v1._keyHeld = false
        v1._stopUntil = v52 + v1:_k("AIM_ROLL_RELEASE_STOP")
        _p2.upWant = nil
    end

    if v52 < (v1._stopUntil or 0) then
        v14 = 0
        _p2.upWant = nil
    end

    v1._rollReleasedAt = if not (v52 < (v1._stopUntil or 0)) then nil else v1._stopUntil
    v15 = v14 * math.cos(v26)
    v14 = (math.clamp(Z, -4, 4)) * math.tan((math.clamp(v26, -0.5, 0.5)))
    v52 = v49:Dot(UpVector) / 9.81

    if not v13 then
        v52 = math.max(v52, 0)
        v49 = v46 - Unit * v46:Dot(Unit)

        if 0.5 < v49.Magnitude then
            v16 = Unit:Cross(v49.Unit)
            v17 = UpVector:Dot(v16)
            v55 = math.abs(v17)

            if v55 > 0.05 then
                v55 = v16.Y / v17
                v18 = (math.min(v52, (math.max(v55, (math.min(v52, (math.max(Y_2, 0))))))))
                    - v52
                v20 = math.clamp((math.abs(v23) - 0.08726646259971647) / 0.2617993877991494, 0, 1)
                v52 = v52 + v18 * (v20 * v20 * (3 - v20 * 2))
                _dbg.nLine = v55
            end
        end
    else
        v52 = math.max(v52, v6)
    end

    v52 = math.clamp(v52, v6, v10)
    v46 = (v28 * 9.81 - 9.81 * Y_2) / v24
    v17 = (v52 * 9.81 - 9.81 * Y_2) / v24
    local P2_N_K = v1:_k("P2_N_K")

    if P2_N_K == nil then
        P2_N_K = u0.DEFAULTS.P2_N_K
    end

    v16 = v17 + P2_N_K * (v52 - v28) / v9
    v9 = (v1.stallSpeedMS or 60) * math.sqrt((math.max(v5, 1)))
    local P2_POINT_TAU = v1:_k("P2_POINT_TAU")

    if P2_POINT_TAU == nil then
        P2_POINT_TAU = u0.DEFAULTS.P2_POINT_TAU
    end

    v17 = P2_POINT_TAU / math.clamp((v12 or v9) / v9, v1:_k("AIM_BW_LEAST"), 1)
    v9 = ff_2

    if 0.0001 < ff_2.Magnitude then
        v55 = (Unit_6 * v39):Dot(ff_2.Unit)
        v9 = ff_2
            * math.clamp((v1:_k("AIM_FF_CATCH_FLOOR")) + v55 / math.rad((v1:_k("AIM_FF_CATCH"))), 0, 1)
    end

    v55 = v3.AssemblyAngularVelocity - v9
    v55 = v55 - LookVector * (v55:Dot(LookVector))
    v55 = CFrame_2:VectorToObjectSpace((Unit_6 * v40 - v55 * ((v1:_k("AIM_POINT_LAG")) + (v1:_k("AIM_ACT_LEAD_P")) * (v1:_actLag()))) / v17 + v9)
    v40 = v16
    v16 = v1:_k("AIM_LIMIT_K")
    v38 = (X_2 - v46) * v1:_k("AIM_LIMIT_LEAD")
    local v56 = math.max(v38, 0)
    local v57 = math.min(v38, 0)
    v38 = (math.max(math.abs(v28), 0.3))
        / math.max(math.abs(v26), 0.03490658503988659)
    v9 = math.min(v46 + v16 * (v8 - v26 - v56), v46 + v16 * ((v5 - v28) / v38 - v56))
    v56 = math.max(v46 + v16 * (v7 - v26 - v57), v46 + v16 * ((v6 - v28) / v38 - v57))
    v57 = v1:_k("AIM_LIMIT_BRAKE")

    if v57 > 0 then
        local v58 = math.max(v35 * v57, 0.05)
        v18 = v1.indiPitch._u or 0
        v19 = X_2 - v46
        local v59 = (math.min(v8 - v26, (v5 - v28) / v38))
            - (math.max(v19, 0)) * math.max(v18, 0) * v36
        v20 = (math.min(v26 - v7, (v28 - v6) / v38))
            - (math.max(-v19, 0)) * math.max(-v18, 0) * v36
        v9 = math.min(v9, v46 + math.sqrt(v58 * 2 * (math.max(v59, 0))) + v16 * (math.min(v59, 0)))
        v56 = math.max(v56, v46 - math.sqrt(v58 * 2 * (math.max(v20, 0))) - v16 * (math.min(v20, 0)))
    end

    if v9 < v56 then
        v56 = v9
    end

    v40 = math.clamp(v40, v56, v9)

    if not v13 then
        v40 = math.max(v40, (math.min((0 - 9.81 * Y_2) / v24, v9)))
    end

    _dbg.qHi = v9
    _dbg.qLo = v56
    v57 = v1:_k("AIM_FINE_G_FULL")
    v18 = v1:_k("AIM_FINE_G_NONE")
    v36 = math.clamp((math.abs(v28) - v57) / (v18 - v57), 0, 1)
    v46 = 1 - v36 * v36 * (3 - v36 * 2)

    if v1.aimFrozen then
        v46 = 0
    end

    v35 = v28 * 9.81 * UpVector - Vector3.new(0, 9.8100004196167, 0)
    v35 = v35 - Unit * (v35:Dot(Unit))
    local Y_8 = CFrame_2:VectorToObjectSpace((Unit:Cross(v35)) / v24).Y
    local Y_9 = v55.Y
    local P2_REACH_DEG = v1:_k("P2_REACH_DEG")

    if P2_REACH_DEG == nil then
        P2_REACH_DEG = u0.DEFAULTS.P2_REACH_DEG
    end

    v55 = math.rad(P2_REACH_DEG) / v17
    v56 = math.clamp(Y_9, -v55, v55)
    v56 = Y_8 + v14 + v46 * v56
    v17 = v56 - (v1:_k("AIM_BETA_K")) * (1 - 0.6 * v46) * v27
    local P2_REACH_DEG_2 = v1:_k("P2_REACH_DEG")

    if P2_REACH_DEG_2 == nil then
        P2_REACH_DEG_2 = u0.DEFAULTS.P2_REACH_DEG
    end

    v14 = math.rad(P2_REACH_DEG_2)
    v35 = math.abs(v27) - v14

    if v35 > 0 then
        v17 = v17 - math.sign(v27) * v35 * 6
    end

    v8 = v1.indiPitch:Step(v40, X_2, v21.pitch or 1, v11, v32)
    v32 = v1.indiRoll:Step(v15, Z, v21.roll or 1, v11, v31)
    v31 = math.max(v21.yawPhys or v21.yaw or 1, 0.05)
    v7 = CFrame_2:VectorToObjectSpace(v2)
    v6 = math.atan2(-v7.X, -v7.Z)

    if not (v46 > 0.3) then
        _p2.yawI = _p2.yawI * math.exp(-v11 / 0.4)
    else
        _p2.yawI = _p2.yawI * math.exp(-v11 / (v1:_k("AIM_FINE_I_LEAK")))
        _p2.yawI = math.clamp(_p2.yawI + v1:_k("AIM_FINE_I") * v6 * v46 * v11, -v1:_k("AIM_FINE_I_MOST"), (v1:_k("AIM_FINE_I_MOST")))
    end

    v5 = math.clamp((v1:_k("AIM_YAW_K")) * (v17 - Y) / v31 + _p2.yawI, -1, 1)
    v31 = v1:_k("AIM_YAW_FF")

    if v31 ~= 0 and v21.rudPerRate then
        v5 = math.clamp(v5 + v31 * v21.rudPerRate * v17, -1, 1)
    end

    if v21.yawLimit then
        v5 = math.clamp(v5, -v21.yawLimit, v21.yawLimit)
        _p2.yawI = math.clamp(_p2.yawI, -v21.yawLimit, v21.yawLimit)
    end

    if 0.05 < (math.abs(v1.pilotYaw or 0)) then
        v1.indiYaw:SetActuator(0)

        v5 = 0
    end

    v1.indiDrovePitch = true
    v1.indiDroveRoll = true
    _dbg.law2 = 1
    _dbg.off = math.deg(v39)
    _dbg.theta = math.deg(v45)
    _dbg.nPlan = v48
    _dbg.gShed = v42
    _dbg.pRoll = v43
    _dbg.bankErr = v23
    v48 = CFrame_2:VectorToObjectSpace(Unit_8)
    _dbg.bankWant = math.atan2(-v48.X, v48.Y)
    _dbg.bankNow = math.atan2(-CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0))).X, (CFrame_2:VectorToObjectSpace((Vector3.new(0, 1, 0)))).Y)
    _dbg.nAsk = v44
    _dbg.nNeed = v44
    _dbg.nAlong = v52
    _dbg.nNow = v28
    _dbg.nAvail = v10
    _dbg.wPlan = v47
    _dbg.wMax = v30
    _dbg.tStop = v41
    _dbg.pMax = v33
    _dbg.pAcc = v34
    _dbg.pMostA = v53
    _dbg.ahead = v54
    _dbg.alpha = math.deg(v26)
    _dbg.beta = math.deg(v27)
    _dbg.qCmd = v40
    _dbg.q = X_2
    _dbg.pCmd = v15
    _dbg.p = Z
    _dbg.rCmd = v17
    _dbg.r = Y
    _dbg.pushing = if not v13 then 0 else 1
    _dbg.fine = v46
    _dbg.ff = ff_2.Magnitude
    _dbg.ffBank = v4.Magnitude
    _dbg.dPitch = v8
    _dbg.dRoll = v32
    _dbg.dYaw = v5
    v56 = v21.pitch or 0
    v57 = v21.roll or 0
    v19 = v21.yaw
    _dbg.effP = v56
    _dbg.effR = v57
    _dbg.effY = v19 or 0

    if v8 == v8 and v32 == v32 and v5 == v5 then
        return v8, v32, (math.clamp(v5, -1, 1))
    end

    v1:Reset()

    return 0, 0, 0
end

return u0