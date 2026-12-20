-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Aero.Moments
-- Decompile time: 100.77 ms

local u7 = game:GetService("RunService"):IsStudio()
local u8 = {}
local u9 = {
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
u8.DERIV = u9
local u10 = {pitch = "Elevator", roll = "Ailerons", yaw = "Rudder"}

local function deriv(a1, a2, a3) -- Line: 33; upvalues: u7 (val), u9 (val)
    if a3 and u7 then
        local Attribute = workspace:GetAttribute("Deriv_" .. a2)

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    return a1[a2] or u9[a2]
end

local function state(a1, a2) -- Line: 41
    if not a2 then
        return a1
    end

    local _momShadow = a1._momShadow

    if not _momShadow then
        a1._momShadow = {}
    end

    return _momShadow
end

local function dbgOf(a1) -- Line: 51
    local _dbg = a1._dbg

    if not _dbg then
        a1._dbg = {}
    end

    return _dbg
end

local function refGeometry(a1) -- Line: 60
    local v1 = a1.WING_AREA or 200
    local v2 = a1.WING_ASPECT_RATIO or 6
    local WING_SPAN = a1.WING_SPAN or math.sqrt((math.max(v2, 0.01)) * v1)
    local WING_CHORD = a1.WING_CHORD or v1 / math.max(WING_SPAN, 0.01)

    return v1, WING_SPAN, WING_CHORD
end

local function machMult(a1, a2) -- Line: 68
    local v1 = a1 or 0
    local v2 = math.min(a2 or 0.72, 1)

    if v1 <= v2 then
        return 1
    end

    return 1 - math.clamp((v1 - v2) / (1.05 - v2), 0, 1) * 0.55
end

local function cmAlpha(a1) -- Line: 75
    local config = a1.config

    if a1._tailplaneModelled then
        return config.CM_ALPHA_RESIDUAL or 0
    end

    return config.CM_ALPHA or 0
end

local function cmQ(a1) -- Line: 84
    local config = a1.config

    if a1._tailplaneModelled then
        return config.CM_Q_RESIDUAL or -2
    end

    return config.CM_Q or 0
end

local function clBeta(a1) -- Line: 91; upvalues: u7 (val), u9 (val)
    if 0.008726646259971648 < (math.abs(a1._wingDihedral or 0)) then
        return a1.config.CL_BETA_RESIDUAL or 0
    end

    local config = a1.config

    if u7 then
        local Attribute = workspace:GetAttribute("Deriv_CL_BETA")

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    return config.CL_BETA or u9.CL_BETA
end

local function clR(a1) -- Line: 97; upvalues: u7 (val), u9 (val)
    if a1._wingRateFlow then
        return a1.config.CL_R_RESIDUAL or 0
    end

    local config = a1.config

    if u7 then
        local Attribute = workspace:GetAttribute("Deriv_CL_R")

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    return config.CL_R or u9.CL_R
end

function u8.inertia(a1, a2) -- Line: 103
    if a1._inertiaCache then
        return a1._inertiaCache
    end

    local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
    local v1 = 0
    local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent

    if Parent then
        local err, success

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("BasePart") then
                success, err = pcall(function() -- Line: 110; upvalues: v (val)
                    return v:GetMass()
                end)

                if success and err and err > 0 then
                    v1 = v1 + err * (v.Position - AssemblyCenterOfMass).Magnitude ^ 2
                end
            end
        end
    end

    a1._inertiaCache = v1 > 0 and not (v1 == (1 / 0)) and v1 or nil

    return a1._inertiaCache
end

function u8.inertiaAxes(a1, a2) -- Line: 122
    local Attribute, Density, Size, err, success, v1, v2, v3, v4, v5, v6, v7
    local Parent = a2:FindFirstAncestorWhichIsA("Model") or a2.Parent
    local AssemblyMass = a2.AssemblyMass
    local v8 = false

    if a1.config ~= nil then
        v8 = a1.config.INERTIA_ASSEMBLY == true
    end

    if a1._inertiaAxesCache
        and a1._inertiaAxesMass == AssemblyMass
        and a1._inertiaAxesWhole == v8 then
        return a1._inertiaAxesCache
    end

    local CFrame = a2.CFrame
    local AssemblyCenterOfMass = a2.AssemblyCenterOfMass
    local v9 = 0
    local v10 = 0
    local v11 = 0
    local v12 = 0
    local ConnectedParts = if not v8 then
        if not Parent then {} else Parent:GetDescendants()
    else
        a2:GetConnectedParts(true)
    local v13 = a1

    for i, v in ipairs(ConnectedParts) do
        if v:IsA("BasePart") and not v.Massless then
            success, err = pcall(function() -- Line: 134; upvalues: v (val)
                return v:GetMass()
            end)

            if success and err and err > 0 then
                v1 = CFrame:VectorToObjectSpace(v.Position - AssemblyCenterOfMass)
                Size = v.Size
                v2 = CFrame:VectorToObjectSpace(v.CFrame.RightVector)
                v3 = CFrame:VectorToObjectSpace(v.CFrame.UpVector)
                v4 = CFrame:VectorToObjectSpace(v.CFrame.LookVector)

                if v:GetAttribute("payload") == nil then
                    if not Parent or v:IsDescendantOf(Parent) then
                        Attribute = v:GetAttribute("auth_density")
                        Density = v.CurrentPhysicalProperties.Density
                        v7 = Attribute and Density > 0 and err * Attribute / Density or err
                        v12 = v12 + v7 * (v1.Y * v1.Y + v1.Z * v1.Z)
                        v12 = v12
                            + v7
                                * ((Size.Y * Size.Y + Size.Z * Size.Z) * v2.X
                                    * v2.X
                                    + (Size.X * Size.X + Size.Z * Size.Z)
                                        * v3.X
                                        * v3.X
                                    + (Size.X * Size.X + Size.Y * Size.Y)
                                        * v4.X
                                        * v4.X)
                                / 12
                    end
                end

                v9 = v9 + err * (v1.Y * v1.Y + v1.Z * v1.Z)
                v10 = v10 + err * (v1.X * v1.X + v1.Z * v1.Z)
                v11 = v11 + err * (v1.X * v1.X + v1.Y * v1.Y)
                v1 = err * (Size.Y * Size.Y + Size.Z * Size.Z) / 12
                v5 = err * (Size.X * Size.X + Size.Z * Size.Z) / 12
                v6 = err * (Size.X * Size.X + Size.Y * Size.Y) / 12
                v9 = v9
                    + (v1 * v2.X * v2.X + v5 * v3.X * v3.X
                        + v6 * v4.X * v4.X)
                v10 = v10
                    + (v1 * v2.Y * v2.Y + v5 * v3.Y * v3.Y
                        + v6 * v4.Y * v4.Y)
                v11 = v11
                    + (v1 * v2.Z * v2.Z + v5 * v3.Z * v3.Z
                        + v6 * v4.Z * v4.Z)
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

function u8.surfaceAuthority(a1) -- Line: 171; upvalues: u10 (val)
    local Attribute_2, Attribute_3, _ailHost, part, v1, v2
    local _surfGroups = a1._surfGroups

    if not _surfGroups then
        local Attribute, Size, _pairs, parts, v3, v4, v5
        _surfGroups = {}

        for k, v in pairs(u10) do
            v5 = {total = 0, parts = {}}
            _pairs = pairs

            for k2, i in _pairs(
                a1.heliModules and a1.heliModules[v] or {}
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

        a1._surfGroups = _surfGroups
    end

    local v6 = {}

    for k3, j in pairs(_surfGroups) do
        v2 = 0
        _ailHost = not (k3 ~= "roll") and a1._ailHost or nil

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

function u8.blowdown(a1, a2) -- Line: 215
    local config = a1.config
    local _stallSpeedMS = a1._stallSpeedMS

    if config.CS_BLOWDOWN ~= false and _stallSpeedMS and _stallSpeedMS > 1 and a2 and a2 > 1 then
        local v1 = _stallSpeedMS * math.sqrt((math.max(config.G_LIMIT_PITCH or 6, 1)))

        local function bd(a1) -- Line: 219; upvalues: a2 (val)
            local v1 = a1 / a2
            return (math.min(1, v1 * v1))
        end

        local v2 = v1 * (config.CS_BLOWDOWN_ELEV or 1.1) / a2
        local v3 = math.min(1, v2 * v2)
        local v4 = v1 * 1.3 / a2
        local v5 = math.min(1, v4 * v4)
        local v6 = v1 * (config.CS_BLOWDOWN_RUD or 1) / a2

        return v3, v5, (math.min(1, v6 * v6))
    end

    return 1, 1, 1
end

function u8.authority(a1, a2, a3) -- Line: 233; upvalues: u8 (val)
    local config = a1.config
    local v1 = u8.surfaceAuthority(a1)
    local v2 = math.clamp((a2 - (config.CS_MIN_SPEED or 2)) / ((config.CS_FULL_SPEED or 18) - (config.CS_MIN_SPEED or 2)), 0, 1)
    local _ctlFlow = a1._ctlFlow
    local v3 = _ctlFlow
        and (math.clamp(1 - (_ctlFlow.tailSep or 0), 0, 1))
            * math.clamp(_ctlFlow.tailQ or 1, 0, 1)
        or 1
    local v4 = _ctlFlow and math.clamp(1 - (_ctlFlow.ailSep or 0), 0, 1) or 1
    local v5 = _ctlFlow
        and (math.clamp(1 - (_ctlFlow.finSep or 0), 0, 1))
            * math.clamp(_ctlFlow.finQ or 1, 0, 1)
        or 1
    local v6, v7, v8 = u8.blowdown(a1, a2)

    if not a3 then
        a1._surfAuth = v1

        if a1._dbg then
            a1._dbg.surf = v1
        end

        a1._bd = {elev = v6, ail = v7, rud = v8}
    end

    return {
        elev = v1.pitch * v2 * v3,
        ail = v1.roll * v4 * v2 * (a1._rollAuthScale or 1),
        rud = v1.yaw * v2 * v5,
        spd = v2,
        elevFlow = v3,
        ailFlow = v4,
        finFlow = v5,
        bdElev = v6,
        bdAil = v7,
        bdRud = v8,
    }
end

function u8.caps(a1, a2, a3, a4, a5) -- Line: 258
    local config = a1.config
    local _trim = a1._trim
    local v1 = math.clamp(a2, _trim.p - a5.bdElev, _trim.p + a5.bdElev)
    local v2 = math.clamp(a3, _trim.r - a5.bdAil, _trim.r + a5.bdAil)
    local v3 = math.clamp(a4, _trim.y - a5.bdRud, _trim.y + a5.bdRud)
    local v4 = config.PITCH_CLAMP or 1
    local v5 = config.ROLL_CLAMP or 1
    local v6 = config.YAW_CLAMP or 1

    return (math.clamp(v1 * a5.elev, -v4, v4)), (math.clamp(v2 * a5.ail, -v5, v5)),
        (math.clamp(v3 * a5.rud, -v6, v6))
end

local function newEst() -- Line: 269
    return {num = 0, den = 0, on = false, k = 0}
end

local function dampingUnstable(a1, a2, a3, a4, a5) -- Line: 273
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

local function implicitAxis(a1, a2, a3, a4, a5) -- Line: 290; upvalues: dampingUnstable (val)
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

local function getAeroTorque(a1) -- Line: 299
    local AeroTorque = a1:FindFirstChild("AeroTorque")

    if AeroTorque and AeroTorque:IsA("Torque") then
        return AeroTorque
    end

    local AeroAttachment = a1:FindFirstChild("AeroAttachment")

    if not AeroAttachment then
        AeroAttachment = Instance.new("Attachment")
        AeroAttachment.Name = "AeroAttachment"
        AeroAttachment.Parent = a1
    end

    local Torque = Instance.new("Torque")
    Torque.Name = "AeroTorque"
    Torque.RelativeTo = Enum.ActuatorRelativeTo.World
    Torque.Attachment0 = AeroAttachment
    Torque.Parent = a1

    return Torque
end

function u8.write(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 318
    -- upvalues: u8 (val), dampingUnstable (val), getAeroTorque (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local config = a1.config

    if a7 then
        local _momShadow = a1._momShadow

        if not _momShadow then
            a1._momShadow = {}
        end

        v9 = _momShadow
    else
        v9 = a1
    end

    local v10 = a6 or Vector3.new(0, 0, 0)
    local v11 = config.INERTIA_PITCH or 1
    local v12 = config.INERTIA_YAW or 1
    local v13 = config.INERTIA_ROLL or 1

    if v11 ~= 1 or v12 ~= 1 or v13 ~= 1 then
        v1 = Vector3.new(math.max(v11, 0.01), math.max(v12, 0.01), (math.max(v13, 0.01)))
        a3 = a3 / v1
        v10 = v10 / v1
    end

    if a4 and a5 and a5 > 0 then
        v1 = u8.inertiaAxes(a1, a2)

        if v1 then
            local _dampK = v9._dampK

            if not _dampK then
                v9._dampK = {
                    {num = 0, den = 0, on = false, k = 0},
                    {num = 0, den = 0, on = false, k = 0},
                    {num = 0, den = 0, on = false, k = 0},
                }
            end

            v3 = a3 - v10
            v6 = _dampK[1]
            local X = v3.X
            local X_2 = a4.X
            local pitch = v1.pitch

            if pitch <= 0 or not dampingUnstable(v6, X, X_2, pitch, a5) then
                v5 = X
            elseif not (0 <= X * X_2) then
                local v14 = pitch * math.abs(X_2) / a5
                v5 = if not (math.abs(X) <= v14) then X > 0 and v14 or -v14 else X
            else
                v5 = X
            end

            v7 = _dampK[2]
            local Y = v3.Y
            local Y_2 = a4.Y
            local yaw = v1.yaw

            if yaw <= 0 or not dampingUnstable(v7, Y, Y_2, yaw, a5) then
                v6 = Y
            elseif not (0 <= Y * Y_2) then
                local v15 = yaw * math.abs(Y_2) / a5
                v6 = if not (math.abs(Y) <= v15) then Y > 0 and v15 or -v15 else Y
            else
                v6 = Y
            end

            v8 = _dampK[3]
            local Z = v3.Z
            local Z_2 = a4.Z
            local roll = v1.roll

            if roll <= 0 or not dampingUnstable(v8, Z, Z_2, roll, a5) then
                v7 = Z
            elseif not (0 <= Z * Z_2) then
                local v16 = roll * math.abs(Z_2) / a5
                v7 = if not (math.abs(Z) <= v16) then Z > 0 and v16 or -v16 else Z
            else
                v7 = Z
            end

            a3 = Vector3.new(v5, v6, v7) + v10
        end
    end

    v9._gyroCorr = Vector3.new(0, 0, 0)

    if a4 and config.GYRO_CORRECTION ~= false then
        if v11 ~= v12 or v12 ~= v13 then
            v1 = u8.inertiaAxes(a1, a2)

            if v1 then
                v2 = math.max(v11, 0.01)
                v3 = math.max(v12, 0.01)
                v4 = math.max(v13, 0.01)
                v5 = Vector3.new(v1.pitch * a4.X, v1.yaw * a4.Y, v1.roll * a4.Z)
                v6 = Vector3.new(v2 * v1.pitch * a4.X, v3 * v1.yaw * a4.Y, v4 * v1.roll * a4.Z)
                v7 = a4:Cross(v5)
                v8 = a4:Cross(v6)
                v6 = v7 - Vector3.new(v8.X / v2, v8.Y / v3, v8.Z / v4)
                a3 = a3 + v6
                v9._gyroCorr = v6
            end
        end
    end

    local u422 = false

    if not config.MOMENT_CLAMP then
        v13 = u8.inertiaAxes(a1, a2)

        if v13 then
            local u411 = config.MAX_ANG_ACCEL or 8

            local function capped(a1, a2) -- Line: 373; upvalues: u411 (val), u422 (ref)
                local v1 = u411 * a2

                if not (v1 < math.abs(a1)) then
                    return a1
                end

                u422 = true

                return math.sign(a1) * v1
            end

            local X_3 = v10.X
            v6 = u411 * v13.pitch

            if not (v6 < math.abs(X_3)) then
                v3 = X_3
            else
                u422 = true
                v3 = math.sign(X_3) * v6
            end

            local Y_3 = v10.Y
            v7 = u411 * v13.yaw

            if not (v7 < math.abs(Y_3)) then
                v4 = Y_3
            else
                u422 = true
                v4 = math.sign(Y_3) * v7
            end

            local Z_6 = v10.Z
            v8 = u411 * (v13.roll * (config.MAX_ANG_ACCEL_ROLL or 20) / u411)

            if not (v8 < math.abs(Z_6)) then
                v5 = Z_6
            else
                u422 = true
                v5 = math.sign(Z_6) * v8
            end

            a3 = a3 + (Vector3.new(v3, v4, v5) - v10)
        end
    elseif config.MOMENT_CLAMP < a3.Magnitude then
        a3 = a3.Unit * config.MOMENT_CLAMP
        u422 = true
    end

    if not a7 then
        v2 = getAeroTorque(a2)
        v2.Torque = a2.CFrame:VectorToWorldSpace(a3)
    end

    v3 = u422

    return a3, v3
end

function u8.apply(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 396; upvalues: u7 (val), u9 (val), u8 (val)
    local CL_AIL, CL_BETA, CL_P, CL_R, CM_0, CM_ELEV, CN_BETA, CN_BETA_FIN, CN_R, CN_RUD, v1, v2, v3
    local config = a1.config

    if a10 then
        local _momShadow = a1._momShadow

        if not _momShadow then
            a1._momShadow = {}
        end

        v1 = _momShadow
    else
        v1 = a1
    end

    local function d(a1) -- Line: 398; upvalues: config (val), u7 (upval), u9 (upval)
        if u7 then
            local Attribute = workspace:GetAttribute("Deriv_" .. a1)

            if type(Attribute) == "number" then
                return Attribute
            end
        end

        return config[a1] or u9[a1]
    end

    local v4 = config.WING_AREA or 200
    local v5 = config.WING_ASPECT_RATIO or 6
    local WING_SPAN = config.WING_SPAN or math.sqrt((math.max(v5, 0.01)) * v4)
    local v6 = v4
    local v7 = WING_SPAN
    local WING_CHORD = config.WING_CHORD or v4 / math.max(WING_SPAN, 0.01)
    v4 = a1._externalMoment or Vector3.new(0, 0, 0)
    local Magnitude = a4.Magnitude

    if Magnitude < 1 then
        v2, v3 = u8.write(a1, a2, v4, a3, a1._dt, nil, a10)
        local _dbg = v1._dbg

        if not _dbg then
            v1._dbg = {}
        end

        _dbg.alpha = 0
        _dbg.beta = 0
        _dbg.qbar = 0
        _dbg.Cm = 0
        _dbg.Cn = 0
        _dbg.Cl = 0
        _dbg.deriv = Vector3.new(0, 0, 0)
        _dbg.geo = v4
        _dbg.total = v2
        _dbg.clamped = v3
        _dbg.dampK = v1._dampK
        _dbg.inertiaAxes = u8.inertiaAxes(a1, a2)
        v1._momPow = nil

        return v2, v3, _dbg
    end

    v2 = math.atan2(-a4.Y, -a4.Z)
    v3 = math.atan2(a4.X, -a4.Z)
    local X_2 = a3.X
    local Y = a3.Y
    local Z_3 = a3.Z
    local u122 = math.max(Magnitude, config.RATE_REF_MIN_SPEED or 30)
    local u124 = config.RATE_HAT_CLAMP or 0.5

    local function hat(a1, a2) -- Line: 421; upvalues: u122 (val), u124 (val)
        return (math.clamp(a1 * a2 / (u122 * 2), -u124, u124))
    end

    local v8 = math.clamp(X_2 * WING_CHORD / (u122 * 2), -u124, u124)
    local v9 = math.clamp(Y * v7 / (u122 * 2), -u124, u124)
    local v10 = math.clamp(Z_3 * v7 / (u122 * 2), -u124, u124)
    local _ctlFlow = a1._ctlFlow
    local STALL_STATIC_MULT = _ctlFlow
        and _ctlFlow.wingSep ~= nil and math.clamp(1 - _ctlFlow.wingSep, 0, 1)
        or (if not a9 then 1 else config.STALL_STATIC_MULT or 0.25)
    local v11 = config.INCIDENCE_CLAMP or 0.45
    local v12 = math.clamp(math.sin(v2), -v11, v11)
    local v13 = math.clamp(math.sin(v3), -v11, v11)
    local v14 = 0
    local v15 = 0

    if a9 then
        local _stallAngleDeg = a1._stallAngleDeg or config.STALL_ANGLE or 16
        v14 = math.clamp((math.abs((math.deg(v2))) - _stallAngleDeg) / (config.SPIN_FULL_DEPTH or 12), 0, 1)
        local _stallAngleDeg_2 = a1._stallAngleDeg or config.STALL_ANGLE or 15
        v15 = math.clamp((math.abs((math.deg(v2))) - _stallAngleDeg_2) / (config.STALL_BREAK_RANGE or 4), 0, 1)
    end

    if not u7 then
        CL_P = config.CL_P or u9.CL_P
    else
        local Attribute = workspace:GetAttribute("Deriv_CL_P")
        CL_P = if type(Attribute) ~= "number" then config.CL_P or u9.CL_P else Attribute
    end

    local v16 = CL_P * (1 - 2 * ((config.SPIN_AUTOROTATION or 0) * v14))
    local _tailFadeIn = a1._tailFadeIn or 1 - (config.SPIN_TAIL_FADE or 0.75) * v14
    local v17 = -(config.STALL_PITCH_BREAK or 0) * v15 * _tailFadeIn
    local v18 = a1._mach or 0
    local v19 = math.min(a1._machCrit or 0.72, 1)
    local v20 = if not (v18 <= v19) then
        1 - math.clamp((v18 - v19) / (1.05 - v19), 0, 1) * 0.55
    else
        1
    local config_2 = a1.config
    v18 = if not a1._tailplaneModelled then
        config_2.CM_Q or 0
    else
        config_2.CM_Q_RESIDUAL or -2

    if not u7 then
        CM_0 = config.CM_0 or u9.CM_0
    else
        local Attribute_2 = workspace:GetAttribute("Deriv_CM_0")
        CM_0 = if type(Attribute_2) ~= "number" then config.CM_0 or u9.CM_0 else Attribute_2
    end

    local config_3 = a1.config
    v19 = CM_0
        + (if not a1._tailplaneModelled then
            config_3.CM_ALPHA or 0
        else
            config_3.CM_ALPHA_RESIDUAL or 0)
            * v12
            * _tailFadeIn
        + v18 * v8
        + v17

    if not u7 then
        CM_ELEV = config.CM_ELEV or u9.CM_ELEV
    else
        v12 = workspace:GetAttribute("Deriv_CM_ELEV")
        CM_ELEV = if type(v12) ~= "number" then config.CM_ELEV or u9.CM_ELEV else v12
    end

    v17 = CM_ELEV * a6 * v20
    local v21 = math.clamp(1 - ((math.abs((math.asin((math.clamp(v13, -1, 1)))))) / math.rad(config.RUDDER_BETA_LIMIT or 18)) ^ 2, 0, 1)
    local v22 = 1

    if 0 < a8 * v13 then
        v22 = v21
    end

    local finQ = _ctlFlow and _ctlFlow.finQ or _tailFadeIn

    if not u7 then
        CN_R = config.CN_R or u9.CN_R
    else
        local v23 = workspace:GetAttribute("Deriv_CN_R")
        CN_R = if type(v23) ~= "number" then config.CN_R or u9.CN_R else v23
    end

    if not u7 then
        CN_BETA = config.CN_BETA or u9.CN_BETA
    else
        local Attribute_3 = workspace:GetAttribute("Deriv_CN_BETA")
        CN_BETA = if type(Attribute_3) ~= "number" then
            config.CN_BETA or u9.CN_BETA
        else
            Attribute_3
    end

    local v24 = CN_BETA * v13 * STALL_STATIC_MULT

    if not u7 then
        CN_BETA_FIN = config.CN_BETA_FIN or u9.CN_BETA_FIN
    else
        local Attribute_4 = workspace:GetAttribute("Deriv_CN_BETA_FIN")
        CN_BETA_FIN = if type(Attribute_4) ~= "number" then
            config.CN_BETA_FIN or u9.CN_BETA_FIN
        else
            Attribute_4
    end

    local v25 = v24 + CN_BETA_FIN * v13 * finQ + CN_R * v9 * finQ

    if not u7 then
        CN_RUD = config.CN_RUD or u9.CN_RUD
    else
        local Attribute_5 = workspace:GetAttribute("Deriv_CN_RUD")
        CN_RUD = if type(Attribute_5) ~= "number" then
            config.CN_RUD or u9.CN_RUD
        else
            Attribute_5
    end

    local v26 = CN_RUD * a8 * v22 * v20

    if not a1._wingRateFlow then
        local config_4 = a1.config

        if not u7 then
            CL_R = config_4.CL_R or u9.CL_R
        else
            local Attribute_6 = workspace:GetAttribute("Deriv_CL_R")
            CL_R = if type(Attribute_6) ~= "number" then
                config_4.CL_R or u9.CL_R
            else
                Attribute_6
        end
    else
        CL_R = a1.config.CL_R_RESIDUAL or 0
    end

    if not (0.008726646259971648 < (math.abs(a1._wingDihedral or 0))) then
        local config_5 = a1.config

        if not u7 then
            CL_BETA = config_5.CL_BETA or u9.CL_BETA
        else
            local Attribute_7 = workspace:GetAttribute("Deriv_CL_BETA")
            CL_BETA = if type(Attribute_7) ~= "number" then
                config_5.CL_BETA or u9.CL_BETA
            else
                Attribute_7
        end
    else
        CL_BETA = a1.config.CL_BETA_RESIDUAL or 0
    end

    local v27 = CL_BETA * v13 * STALL_STATIC_MULT + v16 * v10 * 0.25
        + CL_R * v9 * STALL_STATIC_MULT
    local v28 = 0

    if a1._hasSpoilers then
        local CL_SPOILERON

        if not u7 then
            CL_SPOILERON = config.CL_SPOILERON or u9.CL_SPOILERON
        else
            local Attribute_8 = workspace:GetAttribute("Deriv_CL_SPOILERON")
            CL_SPOILERON = if type(Attribute_8) ~= "number" then
                config.CL_SPOILERON or u9.CL_SPOILERON
            else
                Attribute_8
        end

        v28 = CL_SPOILERON * math.clamp(a7 * (config.SPOILERON_GAIN or 0), -1, 1) * v20
    end

    if not u7 then
        CL_AIL = config.CL_AIL or u9.CL_AIL
    else
        local Attribute_9 = workspace:GetAttribute("Deriv_CL_AIL")
        CL_AIL = if type(Attribute_9) ~= "number" then
            config.CL_AIL or u9.CL_AIL
        else
            Attribute_9
    end

    local v29 = CL_AIL * a7 * v20 + v28
    local v30 = 0.5 * (a5 or 1) * Magnitude * Magnitude * v6 * (config.MOMENT_SCALE or 1)
    local v31 = 0.5 * (a5 or 1) * (a1._washDV2 or 0) * v6 * (config.MOMENT_SCALE or 1)
    v6 = v30 + v31 * 0.35
    local v32 = v30 + v31 * 0.55
    local v33 = v30 + v31 * 0.05
    local v34 = Vector3.new((v19 * v30 + v17 * v6) * WING_CHORD, (v25 * v30 + v26 * v32) * v7, (v27 * v30 + v29 * v33) * v7)
    local v35 = Vector3.new(v17 * v6 * WING_CHORD, v26 * v32 * v7, v29 * v33 * v7)
    local v36, v37 = u8.write(a1, a2, v34 + v4, a3, a1._dt, v35, a10)
    local _dbg_2 = v1._dbg

    if not _dbg_2 then
        v1._dbg = {}
    end

    _dbg_2.alpha = v2
    _dbg_2.beta = v3
    _dbg_2.qbar = v30
    local v38 = v19 + v17
    local v39 = v25 + v26
    local v40 = v27 + v29
    _dbg_2.Cm = v38
    _dbg_2.Cn = v39
    _dbg_2.Cl = v40
    _dbg_2.wash = v30 > 1e-06 and v31 * 0.35 / v30 or 0
    _dbg_2.mach = a1._mach or 0
    _dbg_2.deriv = v34
    _dbg_2.geo = v4
    _dbg_2.total = v36
    _dbg_2.trim = a1._trim
    _dbg_2.clamped = v37
    _dbg_2.dampK = v1._dampK
    _dbg_2.gyroCorr = v1._gyroCorr
    _dbg_2.inertiaAxes = u8.inertiaAxes(a1, a2)
    _dbg_2.spin = v14
    _dbg_2.breakDepth = v15
    _dbg_2.rudFade = v22
    _dbg_2.ctlMoment = v35
    _dbg_2.ctlSpoilRoll = v28 * v33 * v7
    local _momPow = v1._momPow or {}
    v1._momPow = _momPow
    _momPow.speed = Magnitude
    _momPow.Vref = u122
    _momPow.hatMax = u124
    _momPow.qHat = v8
    _momPow.rHat = v9
    _momPow.pHat = v10
    _momPow.qbar = v30
    _momPow.qbarElev = v6
    _momPow.qbarRud = v32
    _momPow.qbarAil = v33
    _momPow.machCtl = v20
    _momPow.chord = WING_CHORD
    _momPow.span = v7
    _momPow.betaEff = v13
    _momPow.fadeInto = v21
    _momPow.finQ = finQ
    _momPow.staticMult = STALL_STATIC_MULT
    _momPow.cmQ = v18
    _momPow.cnR = CN_R
    _momPow.clR = CL_R
    _momPow.clpEff = v16

    return v36, v37, _dbg_2
end

function u8.effectiveness(a1, a2, a3, a4) -- Line: 514; upvalues: u8 (val), u9 (val)
    local config = a1.config
    local v1 = config.WING_AREA or 200
    local v2 = config.WING_ASPECT_RATIO or 6
    local WING_SPAN = config.WING_SPAN or math.sqrt((math.max(v2, 0.01)) * v1)
    local v3 = v1
    local v4 = WING_SPAN
    local WING_CHORD = config.WING_CHORD or v1 / math.max(WING_SPAN, 0.01)
    v1 = u8.inertiaAxes(a1, a2)
    v2 = math.max(v1 and v1.pitch or u8.inertia(a1, a2) or 1, 0.001)
    local v5 = math.max(v1 and v1.roll or u8.inertia(a1, a2) or 1, 0.001)
    local v6 = math.max(v1 and v1.yaw or u8.inertia(a1, a2) or 1, 0.001)
    local v7 = 0.5 * (a3 or 1) * a4 * a4 * v3 * (config.MOMENT_SCALE or 1)
    local INDI_G_TRIM_PITCH = config.INDI_G_TRIM_PITCH or config.INDI_G_TRIM or 1
    local INDI_G_TRIM_ROLL = config.INDI_G_TRIM_ROLL or config.INDI_G_TRIM or 1
    local INDI_G_TRIM_YAW = config.INDI_G_TRIM_YAW or config.INDI_G_TRIM or 1

    local function d(a1) -- Line: 525; upvalues: config (val), u9 (upval)
        return config[a1] or u9[a1]
    end

    local v8 = a1._mach or 0
    local v9 = math.min(a1._machCrit or 0.72, 1)
    local v10 = if not (v8 <= v9) then
        1 - math.clamp((v8 - v9) / (1.05 - v9), 0, 1) * 0.55
    else
        1
    v8 = 0.5 * (a3 or 1) * (a1._washDV2 or 0) * v3 * (config.MOMENT_SCALE or 1)
    v3 = math.max(v7, 1e-06)
    v9 = 0

    if a1._hasSpoilers then
        v9 = (math.abs(config.CL_SPOILERON or u9.CL_SPOILERON))
            * math.min(config.SPOILERON_GAIN or 0, 1)
    end

    local _surfAuth = a1._surfAuth or {pitch = 1, roll = 1, yaw = 1}
    local v11 = 1
    local _ctlFlow = a1._ctlFlow

    if _ctlFlow then
        v11 = math.max((math.clamp(1 - (_ctlFlow.finSep or 0), 0, 1)) * math.clamp(_ctlFlow.finQ or 1, 0, 1), 0.02)
    end

    local v12 = {
        pitch = (math.abs(config.CM_ELEV or u9.CM_ELEV)) * (v7 + v8 * 0.35) * WING_CHORD
            / (math.max(config.INERTIA_PITCH or 1, 0.01) * v2)
            * INDI_G_TRIM_PITCH
            * v10
            * math.max(_surfAuth.pitch, 0.02),
    }
    v12.roll = ((math.abs(config.CL_AIL or u9.CL_AIL))
        * math.max(_surfAuth.roll, 0.02)
        + v9)
        * (v7 + v8 * 0.05)
        * v4
        / (math.max(config.INERTIA_ROLL or 1, 0.01) * v5)
        * INDI_G_TRIM_ROLL
        * v10
    v12.yaw = (math.abs(config.CN_RUD or u9.CN_RUD)) * (v7 + v8 * 0.55) * v4
        / (math.max(config.INERTIA_YAW or 1, 0.01) * v6)
        * INDI_G_TRIM_YAW
        * v10
        * math.max(_surfAuth.yaw, 0.02)
        * v11
    v12.washPitch = (v7 + v8 * 0.35) / v3
    v12.washRoll = (v7 + v8 * 0.05) / v3
    v9 = (math.abs(config.CN_RUD or u9.CN_RUD)) * (v7 + v8 * 0.55) * v4 * v10
        * math.max(_surfAuth.yaw, 0.02)
        * v11
    local v13 = _ctlFlow
        and _ctlFlow.rateYaw
            and v9 > 1e-06 and math.clamp(-_ctlFlow.rateYaw / v9, -0.3, 0.3)
        or 0
    v12.rateYawRudder = v13
    local AIM_PITCH_REF_INERTIA = config.AIM_PITCH_REF_INERTIA or v1 and v1.pitchRef or v2
    v12.pitchInertiaRatio = v2 / math.max(AIM_PITCH_REF_INERTIA, 0.001)
    v12.pitchPhys = v12.pitch / math.max(INDI_G_TRIM_PITCH, 1e-06)
    v12.rollPhys = v12.roll / math.max(INDI_G_TRIM_ROLL, 1e-06)
    v12.yawPhys = v12.yaw / math.max(INDI_G_TRIM_YAW, 1e-06)

    return v12
end

function u8.power(a1, a2, a3, a4) -- Line: 567; upvalues: u8 (val), u7 (val), u9 (val)
    local CL_AIL, CM_ELEV, CN_RUD, v1
    local config = a1.config

    if a4 then
        local _momShadow = a1._momShadow

        if not _momShadow then
            a1._momShadow = {}
        end

        v1 = _momShadow
    else
        v1 = a1
    end

    local _momPow = v1._momPow
    local v2 = {
        pitch = 0,
        roll = 0,
        yaw = 0,
        pitchAcc = 0,
        rollAcc = 0,
        yawAcc = 0,
        yawIntoSlip = 1,
        slip = 0,
        pitchLimit = 1,
        rollLimit = 1,
        yawLimit = 1,
        dampPitch = 0,
        dampRoll = 0,
        dampYaw = 0,
        dampRollYaw = 0,
        dampPitchAcc = 0,
        dampRollAcc = 0,
        dampYawAcc = 0,
    }

    if not _momPow then
        return v2
    end

    local v3 = a2 or a1.model
    local authority = u8.authority
    local v4 = a3 or _momPow.speed / (config.STUDS_PER_METER or 3.57)
    local v5 = authority(a1, v4, true)

    local function d(a1) -- Line: 578; upvalues: config (val), u7 (upval), u9 (upval)
        if u7 then
            local Attribute = workspace:GetAttribute("Deriv_" .. a1)

            if type(Attribute) == "number" then
                return Attribute
            end
        end

        return config[a1] or u9[a1]
    end

    if not a1._hasSpoilers then
        v4 = 0
    else
        local CL_SPOILERON

        if not u7 then
            CL_SPOILERON = config.CL_SPOILERON or u9.CL_SPOILERON
        else
            local Attribute = workspace:GetAttribute("Deriv_CL_SPOILERON")
            CL_SPOILERON = if type(Attribute) ~= "number" then
                config.CL_SPOILERON or u9.CL_SPOILERON
            else
                Attribute
        end

        v4 = CL_SPOILERON * (config.SPOILERON_GAIN or 0) or 0
    end

    if not u7 then
        CM_ELEV = config.CM_ELEV or u9.CM_ELEV
    else
        local Attribute_2 = workspace:GetAttribute("Deriv_CM_ELEV")
        CM_ELEV = if type(Attribute_2) ~= "number" then
            config.CM_ELEV or u9.CM_ELEV
        else
            Attribute_2
    end

    v2.pitch = CM_ELEV * _momPow.machCtl * _momPow.qbarElev * _momPow.chord
        * v5.elev

    if not u7 then
        CL_AIL = config.CL_AIL or u9.CL_AIL
    else
        local Attribute_3 = workspace:GetAttribute("Deriv_CL_AIL")
        CL_AIL = if type(Attribute_3) ~= "number" then
            config.CL_AIL or u9.CL_AIL
        else
            Attribute_3
    end

    v2.roll = (CL_AIL + v4) * _momPow.machCtl * _momPow.qbarAil * _momPow.span
        * v5.ail

    if not u7 then
        CN_RUD = config.CN_RUD or u9.CN_RUD
    else
        v4 = workspace:GetAttribute("Deriv_CN_RUD")
        CN_RUD = if type(v4) ~= "number" then config.CN_RUD or u9.CN_RUD else v4
    end

    v2.yaw = CN_RUD * _momPow.machCtl * _momPow.qbarRud * _momPow.span * v5.rud
    local fadeInto = _momPow.fadeInto
    local v6 = math.sign(_momPow.betaEff)
    v2.yawIntoSlip = fadeInto
    v2.slip = v6
    local bdElev = v5.bdElev
    local bdAil = v5.bdAil
    local bdRud = v5.bdRud
    v2.pitchLimit = bdElev
    v2.rollLimit = bdAil
    v2.yawLimit = bdRud
    local v7 = 1 / (2 * _momPow.Vref)

    local function live(a1) -- Line: 586; upvalues: _momPow (val)
        if (math.abs(a1)) < _momPow.hatMax then
            return 1
        end

        return 0
    end

    v6 = _momPow.cmQ * _momPow.qbar * _momPow.chord * _momPow.chord * v7
    v2.dampPitch = v6 * (if not ((math.abs(_momPow.qHat)) < _momPow.hatMax) then 0 else 1)
    v6 = _momPow.clpEff * 0.25 * _momPow.qbar * _momPow.span * _momPow.span * v7
    v2.dampRoll = v6 * (if not ((math.abs(_momPow.pHat)) < _momPow.hatMax) then 0 else 1)
    v6 = _momPow.cnR * _momPow.finQ * _momPow.qbar * _momPow.span
        * _momPow.span
        * v7
    v2.dampYaw = v6 * (if not ((math.abs(_momPow.rHat)) < _momPow.hatMax) then 0 else 1)
    v6 = _momPow.clR * _momPow.staticMult * _momPow.qbar * _momPow.span
        * _momPow.span
        * v7
    v2.dampRollYaw = v6 * (if not ((math.abs(_momPow.rHat)) < _momPow.hatMax) then 0 else 1)
    v7 = u8.inertiaAxes(a1, v3)
    local v8 = math.max(config.INERTIA_PITCH or 1, 0.01)
    local pitch = v7 and v7.pitch or u8.inertia(a1, v3) or 1
    v5 = v8 * math.max(pitch, 0.001)
    v6 = math.max(config.INERTIA_ROLL or 1, 0.01)
    local roll = v7 and v7.roll or u8.inertia(a1, v3) or 1
    v8 = v6 * math.max(roll, 0.001)
    local v9 = math.max(config.INERTIA_YAW or 1, 0.01)
    local yaw = v7 and v7.yaw or u8.inertia(a1, v3) or 1
    v6 = v9 * math.max(yaw, 0.001)
    v9 = v2.pitch / v5
    local v10 = v2.roll / v8
    local v11 = v2.yaw / v6
    v2.pitchAcc = v9
    v2.rollAcc = v10
    v2.yawAcc = v11
    v9 = v2.dampPitch / v5
    v10 = v2.dampRoll / v8
    v11 = v2.dampYaw / v6
    v2.dampPitchAcc = v9
    v2.dampRollAcc = v10
    v2.dampYawAcc = v11

    return v2
end

return u8