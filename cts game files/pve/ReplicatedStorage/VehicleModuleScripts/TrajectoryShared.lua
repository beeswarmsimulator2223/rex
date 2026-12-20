-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.TrajectoryShared
-- Decompile time: 232.09 ms

local CollectionService = game:GetService("CollectionService")
game:GetService("Lighting")

local u10 = {}
local u12 = RaycastParams.new()
local u14 = RaycastParams.new()
local u16 = RaycastParams.new()
u16.IgnoreWater = true
local u19 = RaycastParams.new()
local u21 = RaycastParams.new()

function u10.segmentRay(a1, a2, a3, a4) -- Line: 17; upvalues: CollectionService (val), u12 (val)
    debug.profilebegin("segmentRay")

    if a4 then
        for k, v in pairs(CollectionService:GetTagged("SmokeObj")) do
            table.insert(a3, v)
        end
    end

    u12.ExcludeInstances = a3
    local v1 = workspace:Raycast(a1, a2 - a1, u12)

    debug.profileend()

    if v1 then
        return v1.Instance, v1.Position
    end

    return nil, a2
end

function u10.segmentRay2(a1, a2, a3, a4) -- Line: 33; upvalues: u14 (val)
    debug.profilebegin("segmentRay2")

    if a4 then
        for i = #a3, 1, -1 do
            if a3[i]:HasTag("SmokeObj") then
                table.remove(a3, i)
            end
        end
    end

    if #a3 == 0 then
        debug.profileend()
        return nil, a2
    end

    u14.IncludeInstances = a3
    local v1 = workspace:Raycast(a1, a2 - a1, u14)

    debug.profileend()

    if v1 then
        return v1.Instance, v1.Position
    end

    return nil, a2
end

function u10.calcAngle3Pts(a1, a2, a3) -- Line: 55
    debug.profilebegin("calcAngle3Pts")

    local v1 = math.acos(((a2 - a1).Unit:Dot((a3 - a2).Unit)))
    debug.profileend()

    return v1
end

function u10.findPerpendicularPoint(a1, a2, a3) -- Line: 67
    debug.profilebegin("findPerpendicularPoint")

    local v1 = a2 - a1
    local Magnitude = v1.Magnitude

    if not (Magnitude <= 0) and Magnitude == Magnitude then
        local v2 = a3 - a1
        local Unit = v1.Unit
        local v3 = a1 + Unit * (math.clamp(v2:Dot(Unit), 0, Magnitude))

        debug.profileend()

        return v3
    end

    debug.profileend()

    return a1
end

function u10.findPointOnLine(a1, a2, a3, a4) -- Line: 86
    debug.profilebegin("findPointOnLine")

    local v1 = a2 - a1
    local Unit = v1.Unit
    local v2 = a1 + Unit * v1:Dot(a3 - a1) / v1.Magnitude + Unit * a4
    local v3 = (v2 - a1):Dot(Unit)

    if not (v3 < 0) and not (v1.Magnitude < v3) then
        debug.profileend()
        return v2
    end

    debug.profileend()

    return nil
end

function u10.raySphereIntersection(a1, a2, a3, a4) -- Line: 101
    debug.profilebegin("raySphereIntersection")

    local v1 = a1 - a3
    local v2 = a2:Dot(a2)
    local v3 = 2 * v1:Dot(a2)
    local v4 = (v1:Dot(v1)) - a4 ^ 2
    v1 = v3 ^ 2 - 4 * v2 * v4

    if v1 < 0 then
        debug.profileend()
        return nil
    end

    v4 = (-v3 - math.sqrt(v1)) / (2 * v2)

    if v4 >= 0 then
        debug.profileend()
        return a1 + v4 * a2
    end

    debug.profileend()

    return nil
end

function u10.visualiseRay(a1, a2) -- Line: 123
    debug.profilebegin("visualiseRay")

    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Adornee = workspace.Terrain
    ConeHandleAdornment.CFrame = a1
    ConeHandleAdornment.Height = a2
    ConeHandleAdornment.Color3 = Color3.new()
    ConeHandleAdornment.Radius = 0.5
    ConeHandleAdornment.Transparency = 0.5
    ConeHandleAdornment.Parent = workspace.Projectiles

    debug.profileend()

    return ConeHandleAdornment
end

function u10.AngleBetween(a1, a2) -- Line: 137
    debug.profilebegin("AngleBetween")

    local v1 = math.acos((math.clamp(a1:Dot(a2), -1, 1)))
    debug.profileend()

    return v1
end

function u10.getPosatTime(a1, a2, a3, a4, a5, a6) -- Line: 144
    debug.profilebegin("getPosatTime")

    local v1 = a3 * a5 * a2 * 3.57 + Vector3.new(0, -a6, 0) * 0.5 * a2 ^ 2
        + a4 * a2
    local v2 = a1 + v1
    local Unit = v1.Unit

    debug.profileend()

    return v2, Unit, nil, nil, a5
end

function u10.GetVelocityAtTime(a1, a2, a3, a4, a5) -- Line: 153
    debug.profilebegin("GetVelocityAtTime")

    local v1 = a4 * 3.57 * a2 + a3 + Vector3.new(0, -a5 * a1 ^ 2, 0) / 2 * a1
    debug.profileend()

    return v1
end

function u10.GetVelocityAtTimeATGM(a1, a2, a3, a4, a5, a6, a7) -- Line: 160
    debug.profilebegin("GetVelocityAtTimeATGM")

    local v1 = (a4 - (a7:GetAttribute("speedreduction") or 0)) * 3.57 * a2 + a3
    debug.profileend()

    return v1
end

function u10.pidMultiplier(a1, a2, a3, a4) -- Line: 167
    debug.profilebegin("pidMultiplier")

    if a4 <= a2 then
        debug.profileend()
        return 1
    end

    local v1 = a2 / (a4 / 2)

    if v1 > 1 then
        v1 = 2 - v1
    end

    local v2 = 1 + (a3 - 1) * v1
    debug.profileend()

    return v2 * a1.X
end

function u10.sqRtKeepSign(a1) -- Line: 183
    debug.profilebegin("sqRtKeepSign")

    local v1 = (math.sign(a1)) * math.abs(a1) ^ 0.3333333333333333
    debug.profileend()

    return v1
end

function u10.calculateGForces(a1, a2, a3, a4) -- Line: 190
    debug.profilebegin("calculateGForces")

    local v1 = a3
        * ((math.acos((math.clamp(-a2.LookVector.Z, -1, 1))))
            / (math.max(a4, 0.0001)))
    debug.profileend()

    return v1 / 9.81
end

function u10.hasLineOfSight(a1, a2, a3, a4) -- Line: 199; upvalues: u16 (val)
    debug.profilebegin("hasLineOfSight")

    local Unit = (a2 - a1).Unit
    local Magnitude = (a2 - a1).Magnitude
    local v1 = {workspace.VehiclesSim}

    if a3 then
        table.insert(v1, a3)
    end

    if a4 then
        for i, v in ipairs(a4) do
            table.insert(v1, v)
        end
    end

    u16.ExcludeInstances = v1
    v1 = workspace:Raycast(a1, Unit * Magnitude, u16)
    local Instance_2 = v1 and v1.Instance
    local Position = v1 and v1.Position or a1 + Unit * Magnitude

    if Instance_2 and (Position - a1).Magnitude < Magnitude then
        debug.profileend()
        return false
    end

    debug.profileend()

    return true
end

function u10.isInCone(a1, a2, a3, a4) -- Line: 225
    debug.profilebegin("isInCone")

    local v1 = (a3 - a1).Unit:Dot(a2)

    if v1 <= 0 then
        debug.profileend()
        return false
    end

    v1 = math.deg((math.acos(v1)))
    debug.profileend()

    return v1 <= a4, v1
end

function u10.getAimStandIn(a1, a2, a3) -- Line: 239
    local v1 = a1:FindFirstChild(a2)

    if v1 then
        v1.CFrame = CFrame.new(a3)
        return v1
    end

    local Part = Instance.new("Part")
    Part.Name = a2
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(a3)
    Part.Parent = a1

    return Part
end

function u10.getLaunchAimPart(a1) -- Line: 258; upvalues: u10 (val)
    local Attribute = a1:GetAttribute("LaunchAim_X")

    if not Attribute then
        return nil
    end

    return u10.getAimStandIn(a1, "LaunchAim", (Vector3.new(Attribute, a1:GetAttribute("LaunchAim_Y") or 0, (a1:GetAttribute("LaunchAim_Z")) or 0)))
end

function u10.aimVelocity(a1, a2) -- Line: 268
    return a2 and a2.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
end

function u10.getIOGAimPart(a1) -- Line: 272
    local IOGAim = a1:FindFirstChild("IOGAim")
    local v1 = a1:GetAttribute("IOG_Y") or 0
    local Attribute = a1:GetAttribute("IOG_Z")
    local v2 = Vector3.new(a1:GetAttribute("IOG_X") or 0, v1, Attribute or 0)

    if IOGAim then
        IOGAim.CFrame = CFrame.new(v2)
        return IOGAim
    end

    local v3 = Instance.new("Part")
    v3.Name = "IOGAim"
    v3.Anchored = true
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.Transparency = 1
    v3.Size = Vector3.new(1, 1, 1)
    v3.CFrame = CFrame.new(v2)
    v3.Parent = a1

    return v3
end

function u10.resolveVehicleAimPart(a1) -- Line: 296
    local Parent = a1

    while Parent do
        if Parent == workspace or Parent.Parent == workspace.Vehicles then
            break
        end

        Parent = Parent.Parent
    end

    if Parent and Parent.Parent == workspace.Vehicles then
        local TurretStr = Parent:FindFirstChild("TurretStr")
        local Turret = Parent:FindFirstChild("Turret")
        local v1 = TurretStr and Turret and Turret:FindFirstChild(TurretStr.Value)

        return v1 and v1.PrimaryPart
            or Parent.PrimaryPart or Parent:FindFirstChild("HullNode")
    end

    return nil
end

function u10.calculateIRCMEffect(a1, a2, a3, a4, a5, a6) -- Line: 312; upvalues: u10 (val)
    local Attribute, LookVector, v1, v2, v3, v4, v5
    debug.profilebegin("calculateIRCMEffect")

    if a6[a3] then
        debug.profileend()
        return 0
    end

    local v6 = 0
    local v7 = false

    for i, v in ipairs(a4) do
        Attribute = v:GetAttribute("MaxRange")

        if u10.hasLineOfSight(v.Position, a5.Position, v) then
            LookVector = v.CFrame.LookVector
            v2, v3 = u10.isInCone(v.Position, LookVector, a1, v:GetAttribute("ConeAngle"))

            if v2 then
                v7 = true
                v1 = (a1 - v.Position).Magnitude / 3.57

                if v1 <= Attribute then
                    v4 = 1 - v3 / v:GetAttribute("ConeAngle")
                    v5 = math.max(0, 1 - (math.deg((math.acos((math.clamp(a2:Dot((v.Position - a1).Unit), -1, 1)))))) / 90)
                    v6 = v6
                        + math.min((v:GetAttribute("Power")) / v1 ^ 2 * 15 * ((v:GetAttribute("Health")) / (v:GetAttribute("TotalHealth"))) ^ 2 * v4 * v5, 1)
                end
            end
        end
    end

    if v6 > 0.8 then
        a6[a3] = true
        debug.profileend()

        return 0
    end

    if not v7 and v6 > 0 then
        debug.profileend()
        return (math.max(0, 1 - v6 * 1.5))
    end

    debug.profileend()

    return (math.max(0, 1 - v6))
end

u10.LOFT_DIVE_START = 0.5
u10.LOFT_DIVE_G_FRAC = 0.85
u10.LOFT_CEILING_FULL_RANGE = 1333
u10.LOFT_DIRECT_BLEND_RANGE = 150
u10.LOFT_AIR_LAUNCH_ANGLE = 2
u10.G_FULL_SPEED_FRAC = 0.6666666666666666
u10.MAX_TURN_RATE_DEG = 240
u10.PITCHOVER_EXIT_DEG = 4
u10.PITCHOVER_MAX_HOLD = 1.5
u10.PITCHOVER_TIP_EARLY = 0.85

function u10.pitchOverHoldCap(a1, a2) -- Line: 387; upvalues: u10 (val)
    local Attribute = a1:GetAttribute("PivotRate")
        or a1:GetAttribute("MaxTurnRate") or u10.MAX_TURN_RATE_DEG
    return u10.PITCHOVER_MAX_HOLD
        + (a1:GetAttribute("LoftHeight") or 0) / math.max(a2 or 1, 1) * 1.5
        + 100 / math.max(Attribute, 10)
end

function u10.pitchOverEject(a1, a2, a3, a4) -- Line: 395; upvalues: u10 (val)
    if not a1:GetAttribute("PitchOver") then
        return a2, a3
    end

    local v1 = a1:GetAttribute("LoftHeight") or 0
    local Y = 0

    if a4 and 0.0001 < a4.Magnitude then
        Y = a4.Unit.Y
    end

    if not (v1 <= 0) and not (Y < 0.5) then
        local Gravity = workspace.Gravity
        local v2 = v1 * 3.57
        v1 = math.sqrt(2 * Gravity * v2)
        v2 = v1 / Y / 3.57
        local PITCHOVER_TIP_EARLY = u10.PITCHOVER_TIP_EARLY
        local v3 = v2 * 3.57 * math.sqrt((math.max(1 - Y * Y, 0)))
        local v4 = v1 * (1 - PITCHOVER_TIP_EARLY)

        if a1:GetAttribute("PO_SEED") == nil then
            a1:SetAttribute("PO_SEED", (math.sqrt(v3 * v3 + v4 * v4)) / 3.57)
        end

        return v2, v1 / Gravity * PITCHOVER_TIP_EARLY
    end

    return a2, a3
end

u10.GUIDANCE_DAMP = 1
u10.SIM_DT = 0.016666666666666666
u10.SIM_MAX_STEPS_PER_FRAME = 8
u10.SIM_CLOCK_REBASE_TICKS = 6

function u10.simTickAt(a1) -- Line: 428; upvalues: u10 (val)
    return (math.floor((a1 or 0) / u10.SIM_DT))
end

function u10.unguidedDrift(a1, a2, a3) -- Line: 432
    return (a1 or 0) * a3, (a2 or 0) * a3
end

u10.APN_TGO_FLOOR = 0.2
u10.LOFT_ATTRS_TEMPLATE_ONLY = {LoftHeight = true}
u10.APN_TARGET_ACCEL_WINDOW = 0.1
u10.APN_TARGET_ACCEL_TAU = 0.15
u10.APN_TARGET_ACCEL_MAXG = 3
u10.PURSUIT_GAIN = 4
u10.PURSUIT_DAMP = 0.6
u10.ALT_KP = 3
u10.ALT_MAX_SIN = 0.966
u10.TERMINAL_RADIUS_FRAC = 0.7
u10.TERMINAL_DECEL_TRIGGER = 4
u10.TERMINAL_MIN_FRAC = 0.15
u10.TERMINAL_DECEL_MAX_DIST = 400
u10.TERMINAL_DECEL_MIN_DIST_PER_SPEED = 0.35
u10.TERMINAL_VDAMP_FRAC = 0
u10.TERMINAL_VERT_MAXG = 5
u10.TERMINAL_VG_MIN_SPEED = 400
u10.DIRECT_ATTACK_MIN_SPEED = 0
u10.DIRECT_ATTACK_LOFT = 10
u10.PN_NAV = 3
u10.PN_TAPER_DIST = 30
u10.OBSTRUCTION_IGNORE_DIST = 400
u10.MAX_LEAD_TIME = 6
u10.TERMINAL_DIVE_FACTOR = 2

function u10.speedScaledMaxG(a1, a2, a3, a4) -- Line: 479; upvalues: u10 (val)
    if not (a3 <= 0) and not (a1 <= 0) then
        local G_FULL_SPEED_FRAC = a4 or u10.G_FULL_SPEED_FRAC
        local v1 = (math.clamp(a2 / a3, 0, 1)) / math.max(G_FULL_SPEED_FRAC, 0.001)

        return (math.min(a1, (math.max(a1 * math.clamp(v1 * v1, 0, 1), a2 / 10))))
    end

    return a1
end

u10.DET_PROBE_TIMES = {0.5, 1, 2, 3, 5, 8, 12, 16}

function u10.detLaunch(a1, a2, a3, a4, a5, a6, a7) -- Line: 491
    if not workspace:GetAttribute("ATGM_DetProbe") then
        return
    end

    local v1 = a3 or Vector3.new(0, 0, 0)
    local v2 = a4 or Vector3.new(0, 0, 0)
    local v3 = a5 or Vector3.new(0, 0, 0)

    print(string.format("[LCH %s %-7s] o=(%.3f,%.3f,%.3f) sd=(%.5f,%.5f,%.5f) mv=(%.4f,%.4f,%.4f) |mv|=%.3f lv=%.3f at=%.3f", tostring(a2 or "?"), a1, v1.X, v1.Y, v1.Z, v2.X, v2.Y, v2.Z, v3.X, v3.Y, v3.Z, v3.Magnitude, a6 or 0, a7 or 0))
end

function u10.detProbe(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 506; upvalues: u10 (val)
    if typeof(a2) ~= "Instance" or not workspace:GetAttribute("ATGM_DetProbe") then
        return
    end

    local v1 = a2:GetAttribute("_detIdx") or 0
    local DET_PROBE_TIMES = u10.DET_PROBE_TIMES
    local v2 = nil

    while v1 < #DET_PROBE_TIMES do
        if not (DET_PROBE_TIMES[v1 + 1] <= (a3 or 0)) then
            break
        end

        v1 = v1 + 1
        v2 = DET_PROBE_TIMES[v1]
    end

    if not v2 then
        return
    end

    a2:SetAttribute("_detIdx", v1)

    local _print = print
    local format = string.format
    local v3 = tostring(a2:GetAttribute("uid") or a2:GetAttribute("uniqueid") or "?")
    local X_2 = a4.X
    local Y = a4.Y
    local Z = a4.Z
    local X = a5.X
    local Y_2 = a5.Y
    local Z_2 = a5.Z
    local v4 = a2:GetAttribute("APN_RX") or 0
    local v5 = a2:GetAttribute("APN_RY") or 0
    local v6 = a7 or 1
    local v7 = if not a8 then "Y" else "N"
    local v8 = if not a9 then "N" else "Y"
    local v9 = if not a10 then "N" else "Y"
    local v10 = a2:GetAttribute("LOFT_DBG") or 0
    local v11 = a11 and a4.Y - a11 or 0

    _print(format("[DET %s %-7s T=%.1f] p=(%.3f,%.3f,%.3f) d=(%.5f,%.5f,%.5f) v=%.2f sr=%.2f rx=%.6f ry=%.6f ctrl=%.2f steer=%s ao=%s lock=%s loft=%.1f dY=%.1f", v3, a1, v2, X_2, Y, Z, X, Y_2, Z_2, a6 or 0, a2:GetAttribute("speedreduction") or 0, v4, v5, v6, v7, v8, v9, v10, v11))
end

u10.DEBUG_MISSILE = false

function u10.dbgMissile(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12) -- Line: 544; upvalues: u10 (val)
    if u10.DEBUG_MISSILE and typeof(a2) == "Instance" then
        local v1 = math.floor((a4 or 0) / 0.1)

        if v1 <= (a2:GetAttribute("_dbgTick") or -1) then
            return
        end

        a2:SetAttribute("_dbgTick", v1)

        if not a3 then
            if a2:GetAttribute("LoftHeight") then end
        elseif not a3:GetAttribute("LoftHeight") and a2:GetAttribute("LoftHeight") then
        end

        a2:GetAttribute("MaxG")

        if a6 and a6 > 0 then
            v1 = (a5 or 0) / a6
        end

        v1 = a8 or Vector3.new(0, 1, 0)
        math.deg((math.asin((math.clamp(v1.Y, -1, 1)))))

        local Position = a10 and a10.Position

        if Position and Position.Y then end

        if Position then
            local Magnitude = Vector3.new(Position.X - a9.X, 0, Position.Z - a9.Z).Magnitude
        end

        if Position then
            local v2 = Vector3.new(Position.X - a9.X, 0, Position.Z - a9.Z)
            local v3 = Vector3.new(v1.X, 0, v1.Z)

            if 0.0001 < v3.Magnitude then
                local Unit = v3.Unit
                v2:Dot((Vector3.new(-Unit.Z, 0, Unit.X)))
            end
        end

        a2:GetAttribute("Nav")
        a2:GetAttribute("PN_DBG")
        a2:GetAttribute("ALT_DBG")
        a2:GetAttribute("AIM_OFF")
    end
end

function u10.computeLoftAimPoint(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 575; upvalues: u10 (val)
    debug.profilebegin("computeLoftAimPoint")

    if a4 and not (a4 < 0) then
        local v1
        local v2 = a8 or a3
        local v3 = Vector3.new(v2.X - a2.X, 0, v2.Z - a2.Z)
        local Magnitude = v3.Magnitude

        if Magnitude < 1 then
            debug.profileend()
            return a3
        end

        local v4 = v3 / Magnitude
        local Magnitude_2 = Vector3.new(a2.X - a1.X, 0, a2.Z - a1.Z).Magnitude
        local v5 = Magnitude_2 + Magnitude

        if v5 ~= v5 then
            debug.profileend()
            return a3
        end

        local u43 = 1 - u10.LOFT_DIVE_START

        local function maxDiveApex(a1) -- Line: 600; upvalues: a6 (val), a7 (val), u43 (val)
            if a6 and a7 and a6 > 0 and a7 > 0 then
                return 0.5 * a7 * (u43 * a1) ^ 2 / (a6 * a6)
            end

            return a1 / 20
        end

        local v6 = a5 or v5
        local v7 = if not a6 or not a7 or not (a6 > 0) or not (a7 > 0) then
            v6 / 20
        else
            0.5 * a7 * (u43 * v6) ^ 2 / (a6 * a6)
        v6 = if not a6 or not a7 or not (a6 > 0) or not (a7 > 0) then
            v5 / 20
        else
            0.5 * a7 * (u43 * v5) ^ 2 / (a6 * a6)
        local v8 = math.min(a4 * math.clamp((a5 or v5) / math.max(u10.LOFT_CEILING_FULL_RANGE * 3.57, 0.001), 0, 1) * 3.57, v7, v6)

        if v8 <= 0.5 then
            debug.profileend()
            return a3
        end

        local v9 = math.max(150, (a6 or 0) * 0.6)
        v9 = math.clamp(Magnitude_2 + (math.clamp(Magnitude * 0.2, 25, v9)), 0, v5)
        local v10 = v9 / v5
        local LOFT_DIVE_START = u10.LOFT_DIVE_START

        if not (v10 < LOFT_DIVE_START) then
            local v11 = (v10 - LOFT_DIVE_START) / u43
            v1 = v8 * (1 - v11 * v11)
        else
            v3 = v10 / LOFT_DIVE_START
            v1 = v8 * v3 * v3 * (3 - 2 * v3)
        end

        v8 = a1.Y + (v2.Y - a1.Y) * v10 + v1
        v1 = v2 - v4 * math.max(v5 - v9, 0)
        v9 = Vector3.new(v1.X, v8, v1.Z)
        v1 = u10.LOFT_DIRECT_BLEND_RANGE * 3.57
        v8 = 1

        if v1 > 0 then
            v10 = math.clamp((a5 or v5) / v1, 0, 1)
            v8 = v10 * v10 * (3 - v10 * 2)
        end

        debug.profileend()

        return a3:Lerp(v9, v8)
    end

    debug.profileend()

    return a3
end

function u10.atgmAPNStep(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 649
    -- upvalues: u10 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = a15:GetAttribute("LoftHeight") or 0
    local v11 = a2

    a15:SetAttribute("LOFT_DBG", 0)

    if v10 > 0 and not a15:GetAttribute("PP_DECEL") then
        local Attribute = a15:GetAttribute("LOFT_ORIGIN")

        if not Attribute then
            a15:SetAttribute("LOFT_ORIGIN", a1)
            a15:SetAttribute("LOFT_R0", (Vector3.new(a2.X - a1.X, 0, a2.Z - a1.Z)).Magnitude)

            v1 = a2 - a1
            local Magnitude_2 = (Vector3.new(v1.X, 0, v1.Z)).Magnitude
            local Y = v1.Y

            a15:SetAttribute("LOFT_SKIP", (math.max(Magnitude_2, 0.001)) * math.tan((math.rad(u10.LOFT_AIR_LAUNCH_ANGLE))) < Y)
        end

        v1 = a15:GetAttribute("LOFT_R0") or 0
        v2 = nil
        v3 = nil

        if a6 and a6 > 0 then
            v4 = a6 * 3.57
            v5 = math.max(a7 or 2, 0.001)
            v2 = math.min(0.5 * v4 * v5 <= v1 and v4 or math.sqrt((math.max(2 * v1 * v4 / v5, 0))), v4)
            v3 = workspace.Gravity * math.max(a8 or 4, 0.5) * u10.LOFT_DIVE_G_FRAC
        end

        v4 = a2

        if 1 < a3.Magnitude then
            v4 = a2
                + a3
                    * math.min((a2 - a1).Magnitude / math.max((a6 or 0) * 3.57, 1), u10.MAX_LEAD_TIME)
        end

        if not a15:GetAttribute("LOFT_SKIP") then
            v11 = u10.computeLoftAimPoint(Attribute, a1, a2, v10, v1, v2, v3, v4)
            a15:SetAttribute("ALT_DBG", v11.Y)
            a15:SetAttribute("LOFT_DBG", v11.Y - a2.Y)
        end
    end

    v10 = a2 - a1
    local Magnitude_4 = v10.Magnitude
    v1 = a15:GetAttribute("APN_MIN_R") or Magnitude_4

    if Magnitude_4 < v1 then
        a15:SetAttribute("APN_MIN_R", Magnitude_4)
    end

    v2 = 1

    if v1 < Magnitude_4 - 5 and a10 > 0.25 then
        if not ((a4:Dot(v10)) <= 0) then
            a15:SetAttribute("APN_MIN_R", Magnitude_4)
        else
            v2 = -1
        end
    end

    v1 = a11 * math.clamp(1 - a10 / 2, 0, 1)
    v5 = v11 - a1
    local Magnitude_5 = v5.Magnitude
    local v12 = a15:GetAttribute("Nav") or 3
    local v13 = a3 - (a4 * (a5 * 3.57) + v1)
    local v14 = a15:GetAttribute("GuidanceMode") == "TPN"
    local v15 = Vector3.new(0, 0, 0)

    if not v14 then
        v8 = a15:GetAttribute("APN_TA_Y") or 0
        local Attribute_2 = a15:GetAttribute("APN_TA_Z")
        v15 = Vector3.new(a15:GetAttribute("APN_TA_X") or 0, v8, Attribute_2 or 0)
        v6 = (a15:GetAttribute("APN_TV_DT") or 0) + a9

        if not (u10.APN_TARGET_ACCEL_WINDOW <= v6) then
            a15:SetAttribute("APN_TV_DT", v6)
        else
            local Attribute_3 = a15:GetAttribute("APN_TV_X") or a3.X
            local Attribute_4 = a15:GetAttribute("APN_TV_Y") or a3.Y
            local Attribute_5 = a15:GetAttribute("APN_TV_Z") or a3.Z
            v8 = (a3 - Vector3.new(Attribute_3, Attribute_4, Attribute_5)) / v6
            v7 = 1 - (math.exp(-v6 / u10.APN_TARGET_ACCEL_TAU))
            v15 = v15 + (v8 - v15) * v7
            local Gravity = workspace.Gravity
            local Attribute_6 = a15:GetAttribute("TargetAccelMaxG") or u10.APN_TARGET_ACCEL_MAXG
            v8 = Gravity * Attribute_6
            local Magnitude_6 = v15.Magnitude

            if v8 < Magnitude_6 and Magnitude_6 > 0.0001 then
                v15 = v15 * (v8 / Magnitude_6)
            end

            a15:SetAttribute("APN_TV_X", a3.X)
            a15:SetAttribute("APN_TV_Y", a3.Y)
            a15:SetAttribute("APN_TV_Z", a3.Z)
            a15:SetAttribute("APN_TV_DT", 0)
            a15:SetAttribute("APN_TA_X", v15.X)
            a15:SetAttribute("APN_TA_Y", v15.Y)
            a15:SetAttribute("APN_TA_Z", v15.Z)
        end
    end

    v14 = Magnitude_5 > 0.001 and v5 / Magnitude_5 or a4
    v4 = v15 - v14 * v15:Dot(v14)
    v15 = -v13:Dot(v14)

    if not (v15 > 0) then
        v3 = (v10 - a4 * a4:Dot(v10)) * (workspace.Gravity * a8)
            / math.max(Magnitude_4, 1)
        a15:SetAttribute("PN_DBG", 0)
    else
        local Attribute_7 = a15:GetAttribute("TgoFloor") or u10.APN_TGO_FLOOR
        v7 = math.max(Magnitude_5 / v15, Attribute_7)
        v6 = v5 + v13 * v7 + v4 * (v7 * 0.5 * v7)
        v6 = v6 - v14 * v6:Dot(v14)

        a15:SetAttribute("PN_DBG", (v6 * (v12 / (v7 * v7))).Magnitude)
    end

    v4 = false
    v5 = nil
    local v16 = nil

    if a15:GetAttribute("PitchOver") and not a15:GetAttribute("PO_DONE") and v2 > 0 then
        v1 = false
        local v17 = a15:GetAttribute("LoftHeight") or 0

        if v17 > 0
            and not a15:GetAttribute("LOFT_SKIP")
            and not a15:GetAttribute("PO_PIVOTING")
            and 0.05 < a4.Y
            and a10 < u10.pitchOverHoldCap(a15, a5) then
            v10 = a15:GetAttribute("LOFT_ORIGIN")
            local Attribute_8 = a15:GetAttribute("GravLaunchAlt") or v10 and v10.Y or a1.Y

            if a1.Y < Attribute_8 + v17 * 3.57 - 5 then
                v1 = true
                v3 = Vector3.new(0, 0, 0)
            end
        end

        v17 = v11 - a1
        local Magnitude_8 = v17.Magnitude

        if not v1 and Magnitude_8 > 0.001 then
            if not a15:GetAttribute("PO_PIVOTING") then
                a15:SetAttribute("PO_PIVOTING", true)
                a15:SetAttribute("PO_PIVOT_T", a10)
            end

            local Unit = v17 / Magnitude_8

            if not a15:GetAttribute("LOFT_SKIP") and Unit.Y < 0 then
                v13 = Vector3.new(Unit.X, 0, Unit.Z)

                if 0.0001 < v13.Magnitude then
                    Unit = v13.Unit
                end
            end

            v13 = a4:Dot(Unit)
            v7 = math.clamp(v13, -1, 1)

            if (math.deg((math.acos(v7)))) <= u10.PITCHOVER_EXIT_DEG then
                a15:SetAttribute("PO_DONE", true)
                a15:SetAttribute("APN_RX", 0)
                a15:SetAttribute("APN_RY", 0)
                a15:SetAttribute("PO_T", a10)
            elseif not (a7 <= a10) then
                v4 = true
                v6 = Unit - a4 * v13

                if 0.0001 < v6.Magnitude then
                    v3 = v6.Unit * (workspace.Gravity * math.max(a8, 1) * 10)
                end

                local Attribute_9 = a15:GetAttribute("PivotRate")
                    or a15:GetAttribute("MaxTurnRate") or u10.MAX_TURN_RATE_DEG
                v8 = math.clamp((a10 - (a15:GetAttribute("PO_PIVOT_T") or a10)) / 0.25, 0, 1)
                v9 = math.max(v8 * v8 * (3 - v8 * 2), 0.05)
                v9 = math.rad(Attribute_9) * a9 * v9
                v8 = math.min(v9, (math.acos((math.clamp(v13, -1, 1)))))
                v7 = a4:Cross(Unit)

                if 1e-05 < v7.Magnitude and v8 > 1e-05 then
                    v6 = (CFrame.fromAxisAngle(v7.Unit, v8)):VectorToWorldSpace(a4)
                    v9 = (CFrame.lookAt(Vector3.new(0, 0, 0), a4)):VectorToObjectSpace(v6)
                    v16 = math.asin((math.clamp(v9.Y / math.max(math.cos(-math.asin((math.clamp(v9.X, -1, 1)))), 0.0001), -1, 1)))
                end
            else
                a15:SetAttribute("PO_DONE", true)
                a15:SetAttribute("APN_RX", 0)
                a15:SetAttribute("APN_RY", 0)
                a15:SetAttribute("PO_T", a10)
            end
        end
    end

    v11 = a10 < a7 and a15:GetAttribute("TVCG") or 0
    v12 = v4 and a8 or u10.speedScaledMaxG(a8, a5, a6)
    v14 = workspace.Gravity * (v12 + v11)
    v12 = a4 * v3:Dot(a4)
    v11 = v3 - v12
    local Magnitude_9 = v11.Magnitude

    if v14 < Magnitude_9 then
        v11 = v11 * (v14 / Magnitude_9)
        Magnitude_9 = v14
    end

    v3 = v12 + v11
    v14 = a15:GetAttribute("BleedK") or 1

    if v14 > 0 and Magnitude_9 > 0 then
        v11 = v14 * (Magnitude_9 / workspace.Gravity) * a9
        v12 = a6 * 0.8

        a15:SetAttribute("speedreduction", (math.min((a15:GetAttribute("speedreduction") or 0) + v11, v12)))
    end

    v12 = a5 * 3.57

    if a15:GetAttribute("PP_DECEL") then
        v12 = math.max(v12, a6 * 3.57)
    end

    v14 = 1 / math.max(v12, 0.01)
    v13, v15 = u10.unguidedDrift(a12, a13, a9)

    if not (v2 <= 0) then
        v8 = CFrame.lookAt(Vector3.new(0, 0, 0), a4):VectorToObjectSpace(v3)
        v12 = Vector3.new(v8.X, v8.Y, 0)
        v6 = -v12.X * v14 * a9 * a14 + (1 - a14) * v13
        v7 = v12.Y * v14 * a9 * a14 + (1 - a14) * v15
    else
        v6 = (1 - a14) * v13
        v7 = (1 - a14) * v15
    end

    if v4 and v5 then
        v6 = v5
        v7 = v16
    end

    v15 = math.max(a9, 0.0001)
    local MAX_TURN_RATE_DEG = a15:GetAttribute("MaxTurnRate") or u10.MAX_TURN_RATE_DEG

    if v4 then
        MAX_TURN_RATE_DEG = a15:GetAttribute("PivotRate") or MAX_TURN_RATE_DEG
    end

    v14 = math.rad(MAX_TURN_RATE_DEG)
    v13 = v6 / v15
    v16 = v7 / v15
    v5 = math.sqrt(v13 * v13 + v16 * v16)

    if v14 < v5 then
        v3 = v14 / v5
        v13 = v13 * v3
        v16 = v16 * v3
    end

    v14 = if not v4 then a15:GetAttribute("TurnLag") or 0.1 else 0
    v8 = v13
    v9 = v16

    if v14 > 0 then
        v5 = 1 - math.exp(-v15 / v14)
        v4 = a15:GetAttribute("APN_RX") or 0
        local v18 = a15:GetAttribute("APN_RY") or 0
        v8 = v4 + (v13 - v4) * v5
        v9 = v18 + (v16 - v18) * v5
    end

    v6 = v8 * v15
    v7 = v9 * v15

    a15:SetAttribute("APN_RX", v8)
    a15:SetAttribute("APN_RY", v9)

    return v6, v7, v2
end

function u10.calculateTVLockQuality(a1, a2, a3, a4) -- Line: 950
    local v1, v2, v3, v4
    local v5 = math.clamp(((a1:GetAttribute("Sensitivity")) or 8) / 16, 0, 1)
    local v6 = game:GetService("Lighting")
    local Attribute_2 = v6:GetAttribute("ClockTime") or v6.ClockTime
    local v7 = 0

    if Attribute_2 >= 6.5 and Attribute_2 <= 17.5 then
        v7 = math.sin(3.141592653589793 * ((Attribute_2 - 6.5) / 11))
    end

    if v7 <= 0 then
        return 0
    end

    local v8 = v6:FindFirstChildOfClass("Atmosphere")
    local Density = if not v8 then 0 else v8:GetAttribute("Density") or v8.Density or 0
    v8 = (if not v8 then 0 else v8:GetAttribute("Haze") or v8.Haze or 0) / 2.3
    v8 = math.clamp(Density + math.clamp(v8, 0, 1) * 0.4, 0, 1)

    if not (v8 <= 0.001) then
        local Magnitude = nil

        if a3 and a2 then
            local success, err = pcall(function() -- Line: 983; upvalues: a2 (val)
                if a2:IsA("Model") then
                    return (a2:GetBoundingBox()).Position
                end

                if a2:IsA("BasePart") then
                    return a2.Position
                end
            end)

            if success and err then
                Magnitude = (err - a3).Magnitude
            end
        end

        v4 = math.clamp(1 - (Magnitude or 715) / (270 / v8 * (v5 * 0.4 + 1) * 3.57), 0, 1)
    else
        v4 = 1
    end

    v8 = 1

    if a2 then
        local success_2, err_2 = pcall(function() -- Line: 1004; upvalues: a2 (val)
            if a2:IsA("Model") then
                local BoundingBox_2
                _, BoundingBox_2 = a2:GetBoundingBox()

                return BoundingBox_2
            end

            if a2:IsA("BasePart") then
                return a2.Size
            end
        end)

        if success_2 and err_2 then
            v1 = math.min(err_2.Magnitude / 3.57 / 4, 1)
            local v9 = v1 * v1
            v1 = v5 * 0.15
            v8 = math.clamp(v1 + (1 - v1) * v9, 0, 1)
        end
    end

    local v10 = 1
    local Magnitude_3 = 0

    if not a2 then
        if a2 and a2:IsA("Model") and a2.PrimaryPart then
            Magnitude_3 = a2.PrimaryPart.AssemblyLinearVelocity.Magnitude
        end
    elseif a2:IsA("BasePart") then
        Magnitude_3 = a2.AssemblyLinearVelocity.Magnitude
    elseif a2 and a2:IsA("Model") and a2.PrimaryPart then
        Magnitude_3 = a2.PrimaryPart.AssemblyLinearVelocity.Magnitude
    end

    if Magnitude_3 > 0 then
        v1 = Magnitude_3 / ((v5 * 1.5 + 1) * 30)
        v10 = math.clamp(1 - v1 * v1, 0, 1)
    end

    local v11 = 1

    if a3 and a2 then
        local success_3, err_3, v12 = pcall(function() -- Line: 1038; upvalues: a2 (val)
            if a2:IsA("Model") then
                local BoundingBox, BoundingBox_2 = a2:GetBoundingBox()
                return BoundingBox_2, BoundingBox.Position
            end

            if a2:IsA("BasePart") then
                return a2.Size, a2.Position
            end
        end)

        if success_3 and err_3 and v12 then
            v2 = err_3.Magnitude / 3.57
            v3 = (v12 - a3).Magnitude / 3.57
            local v13 = v2 * 1666 * (v5 * 0.4 + 1)

            if v13 * 1.5 <= v3 then
                v11 = 0
            elseif v13 < v3 then
                v2 = (v3 - v13) / (v13 * 0.5)
                v11 = math.clamp(1 - v2 * v2, 0, 1)
            end
        end
    end

    v5 = 1

    if a3 and a4 then
        local SUN = workspace:FindFirstChild("SUN")

        if SUN and SUN:IsA("BasePart") then
            v1 = SUN.Position - a3
            local Magnitude_4 = v1.Magnitude

            if Magnitude_4 > 1 then
                v2 = math.deg((math.acos((math.clamp(a4:Dot(v1 / Magnitude_4), -1, 1)))))

                if v2 <= 15 then
                    v5 = 0
                elseif v2 < 25 then
                    v3 = (v2 - 15) / 10
                    v5 = v3 * v3
                end
            end
        end
    end

    return (math.clamp(v7 * v4 * v8 * v10 * v5 * v11, 0, 1))
end

function u10.calculateTVLockQualityIntegrated(a1, a2, a3, a4) -- Line: 1085; upvalues: u10 (val)
    local v1 = u10.calculateTVLockQuality(a1, a2, a3, a4)
    local v2 = tick()
    local v3 = a1:GetAttribute("TV_LockAge") or 0
    local v4 = math.clamp(v2 - (a1:GetAttribute("TV_LockAgeStamp") or v2), 0, 0.2)
    v3 = if not (v1 >= 0.05) then
        math.max(v3 - v4 * 2, 0)
    else
        math.min(v3 + v4, 0.5)

    a1:SetAttribute("TV_LockAge", v3)
    a1:SetAttribute("TV_LockAgeStamp", v2)

    return v1 * math.clamp(v3 / 0.5, 0, 1)
end

function u10.applyMissileVisuals(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 1110
    if a1 and a1.Parent then
        if not a9 or a2.Magnitude < 0.0001 then
            return
        end

        local v1 = a10 or 0.016666666666666666
        local v2 = a1:GetAttribute("LeanGain") or 20
        local v3 = a1:GetAttribute("LeanSmooth") or 0.15
        local v4 = a1:GetAttribute("WobbleAmp") or 0.01
        local v5 = a1:GetAttribute("WobbleFreq") or 4
        local v6 = math.rad((a1:GetAttribute("TVCFxAngle")) or 20)
        local v7 = a1:GetAttribute("BodyLiftGain") or 0.12

        if a9.seekerResolved == nil then
            local SeekerHead = a1:FindFirstChild("SeekerHead", true)
                or a1:FindFirstChild("Seeker", true) or a1:FindFirstChild("NoseAttachment", true)

            if not SeekerHead then
                if SeekerHead and SeekerHead:IsA("BasePart") then
                    a9.seekerPart = SeekerHead
                end
            elseif SeekerHead:IsA("Attachment") then
                a9.seekerAttach = SeekerHead
            elseif SeekerHead and SeekerHead:IsA("BasePart") then
                a9.seekerPart = SeekerHead
            end

            a9.seekerResolved = true
        end

        local Attribute_2 = a1:GetAttribute("PitchOver") and not a1:GetAttribute("PO_DONE")
        local v8 = if not Attribute_2 then math.clamp((a4 or 0) * v2, -0.35, 0.35) else 0
        local v9 = if not Attribute_2 then math.clamp((a5 or 0) * v2, -0.35, 0.35) else 0
        local v10 = math.clamp(v1 / math.max(v3, 0.01), 0, 1)
        a9.leanX = (a9.leanX or 0) + (v8 - (a9.leanX or 0)) * v10
        a9.leanY = (a9.leanY or 0) + (v9 - (a9.leanY or 0)) * v10
        v9 = v7 * (math.clamp(a2.Unit.Y, -1, 1) * 0.7 + 0.3)
        local v11 = math.clamp(v1 / math.max(a1:GetAttribute("BodyLiftSmooth") or 0.3, 0.01), 0, 1)
        a9.bodyLiftAoA = (a9.bodyLiftAoA or 0) + (v9 - (a9.bodyLiftAoA or 0)) * v11
        v9 = math.sin(a7 * v5) * v4
        v8 = math.cos(a7 * v5 * 1.3) * v4
        v10 = Vector3.new(0, 0, 0)
        local CFrame_2 = a1:IsA("Model") and a1:GetPivot() or a1.CFrame

        if a9.seekerAttach then
            v10 = CFrame_2:PointToObjectSpace(a9.seekerAttach.WorldPosition)
        elseif a9.seekerPart then
            v10 = CFrame_2:PointToObjectSpace(a9.seekerPart.Position)
        end

        local Unit_2 = a2.Unit
        local visDir = a9.visDir

        if visDir then
            v4 = 1 - math.exp(-v1 / 0.05)
            v2 = math.acos((math.clamp(visDir:Dot(Unit_2), -1, 1)))

            if v2 > 0.0001 then
                v3 = visDir:Cross(Unit_2)
                Unit_2 = if not (1e-06 < v3.Magnitude) then
                    visDir
                else
                    (CFrame.fromAxisAngle(v3.Unit, v2 * v4)):VectorToWorldSpace(visDir)
            end
        end

        a9.visDir = Unit_2
        local visUp = a9.visUp

        if not visUp then
            local Pivot = a1:IsA("Model") and a1:GetPivot() or a1.CFrame
            visUp = Pivot.UpVector
        end

        if 0.999 < (math.abs((Unit_2:Dot(visUp)))) then
            visUp = if not ((math.abs(Unit_2.Y)) < 0.9) then
                Vector3.new(0, 0, 1)
            else
                Vector3.new(0, 1, 0)
        end

        v11 = CFrame.lookAt(a3, a3 + Unit_2, visUp)
        a9.visUp = v11.UpVector
        local v12 = a9.leanY + v8 + a9.bodyLiftAoA
        v8 = v11 * CFrame.new(v10)
            * CFrame.Angles(v12, a9.leanX + v9, a6 or 0)
            * CFrame.new(-v10)

        if not a1:IsA("Model") then
            a1.CFrame = v8
        else
            a1:PivotTo(v8)
        end

        v11 = a8

        if not v11 or v11 <= 0 then
            v11 = a1:GetAttribute("AccelTime") or 2
        end

        v9 = a7 < v11
        v11 = 0 < (a1:GetAttribute("TVCG") or 0)

        if v6 > 0 and v11 then
            v8 = a1:FindFirstChild("FxAttach", true)

            if v8 and v8:IsA("Attachment") then
                if a9.fxRest == nil then
                    a9.fxRest = v8.CFrame
                end

                if not v9 then
                    v8.CFrame = a9.fxRest
                    local Effector = v8:FindFirstChild("Effector")

                    if Effector and Effector:IsA("BasePart") and a9.effRest then
                        Effector.CFrame = a9.effRest
                    end
                else
                    v10 = math.clamp((a9.leanX or 0) / 0.25, -1, 1)
                    v5 = -math.clamp((a9.leanY or 0) / 0.25, -1, 1) * v6
                    v12 = -v10 * v6
                    v10 = (math.random() * 2 - 1) * 0.01
                    v8.CFrame = a9.fxRest * CFrame.Angles(v5 + v10, v12 + v10, 0)
                    v10 = v8:FindFirstChild("Effector")

                    if v10 and v10:IsA("BasePart") then
                        if a9.effRest == nil then
                            a9.effRest = v10.CFrame
                        end

                        v10.CFrame = a9.effRest
                            * CFrame.new(0, 0, (math.sin(a7 * 8 * 3.141592653589793)) * 1)
                    end
                end
            end
        end
    end
end

function u10.getPosatTimeATGM(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26)
    -- Line: 1249
    -- upvalues: u10 (val)
    local Attribute_10, Attribute_6, CFrame_3, Position, Y_2, atgmAPNStep, unguidedDrift_2, v1, v2, v3, v4, v5, v6,
        v7, v8, v9
    debug.profilebegin("getPosatTimeATGM")

    local Attribute = a21:GetAttribute("AccelTime") or math.sqrt(a5) / 8
    local v10 = a21:GetAttribute("MaxG") or 4
    local v11 = true
    local v12 = u10.pidMultiplier(a16, a12, 1, 1)
    a10.Gains.kP = v12
    a11.Gains.kP = v12
    local v13 = (math.sqrt(v12)) / a16.X * a16.Z
    a10.Gains.kD = v13
    a11.Gains.kD = v13

    if a21:GetAttribute("DragEnabled") and a2 >= 3 and Attribute < a12 then
        if a21:GetAttribute("speedreduction") then
            local Attribute_2 = a21:GetAttribute("speedreduction")

            if a5 * 0.8 <= Attribute_2 then
                v11 = false
            end
        end

        if v11 then
            a21:SetAttribute("speedreduction", (a21:GetAttribute("speedreduction") or 0) + 0.0125 * a8 * 60)
        end
    end

    local v14 = a5 - (a21:GetAttribute("speedreduction") or 0)
    v13 = a12

    if a21:GetAttribute("PitchOver") then
        v13 = math.max(a12 - (a21:GetAttribute("PO_T") or math.min(a12, (u10.pitchOverHoldCap(a21, a17)))), 0)
    end

    local Y = a21:GetAttribute("GravLaunchAlt") or a1.Y
    local v15 = workspace.Gravity / 3.57
    local v16 = (Y - a7.Y) / 3.57
    local v17 = math.max(v14, 1)
    v17 = math.clamp(v15 * v16 / v17, -v14 * 0.8, v14 * 1.5)

    a21:SetAttribute("SpeedGravityAccum", v17)

    local v18 = math.max(v14 * math.clamp(v13 / math.max(Attribute, 0.01) + (a21:GetAttribute("PO_SEED") or a17) / v14, 0, 1) + v17, 0)
    v17 = a21:GetAttribute("Cd") or 0

    if v17 > 0 then
        v18 = math.max(v18 - v17 / 1000000 * v18 * v18 * a8, 0)
    end

    local v19 = if not a13 then
        a13
    else
        if not a13:HasTag("SmokeObj") then
            a13
        else
            if not a21:GetAttribute("IgnoreSmoke") then a13 else nil

    if a21:GetAttribute("RadarCue") or a21:GetAttribute("Homing") then
        v19 = nil
    end

    v17 = a18

    if not v17 and a21:GetAttribute("IOG_X") then
        v17 = u10.getIOGAimPart(a21)
    end

    if a21:GetAttribute("GoneDumb") then
        v17 = nil
    end

    if v19 and v17 and not v19:HasTag("SmokeObj") then
        v19 = nil
    end

    v15 = a21:GetAttribute("SeekerType")

    if v19 and v17 then
        if v15 == "ARH" or v15 == "ARM" or v15 == "SARH" then
            v19 = nil
        end
    end

    if not v19 then
        if a21:GetAttribute("HasLoS") == false then
            a21:SetAttribute("HasLoS", true)
        end

        if v17 then
            Position = (v17.CFrame * (if a19 then a19 else CFrame.new())).Position
            v13 = u10.aimVelocity(a21, v17)
            atgmAPNStep = u10.atgmAPNStep
            Attribute_6 = a26 or a21:GetAttribute("YAdd")
            v4, v5 = atgmAPNStep(a7, Position, v13, a3, v18, v14, Attribute, v10, a8, a12, a4, a25 or a21:GetAttribute("XAdd"), Attribute_6, a22, a21)
            v1 = v4
            v2 = v5
        else
            if a21:GetAttribute("ir") then
                unguidedDrift_2 = u10.unguidedDrift
                Attribute_10 = a26 or a21:GetAttribute("YAdd")
                v4, v5 = unguidedDrift_2(a25 or a21:GetAttribute("XAdd"), Attribute_10, a8)
                v1 = v4
                v2 = v5
            else
                CFrame.new(a7, a7 + a3)

                CFrame_3 = a21:GetAttribute("ir") and a21.CFrame
                    or shared.gunBrick.CFrame:ToObjectSpace((CFrame.new(a7))).Position
                        / 300
                v6 = math.clamp(-a10:Calculate(0, u10.sqRtKeepSign(CFrame_3.X), a8) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v12, 0.1 * v12)
                    * a22
                v8 = 1 - a22
                v5 = v6 + v8 * (a25 or a21:GetAttribute("XAdd") or 1)
                v7 = math.clamp((a11:Calculate(0, u10.sqRtKeepSign(CFrame_3.Y), a8)) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v12, 0.1 * v12)
                    * a22
                v9 = 1 - a22
                v6 = v7 + v9 * (a26 or a21:GetAttribute("YAdd") or 1)
                v4 = u10.calculateGForces(CFrame.Angles(a23, a24, 0), CFrame.Angles(v5, v6, 0), v18, a8)

                if not (v10 < v4) then
                    v1 = v5
                    v2 = v6
                else
                    v7 = v10 / v4
                    v1 = v5 * v7
                    v2 = v6 * v7
                end
            end

            v3 = a19
        end
    elseif not a21:GetAttribute("ir") or v19:HasTag("SmokeObj") then
        local unguidedDrift = u10.unguidedDrift
        local Attribute_4 = a26 or a21:GetAttribute("YAdd")
        v4, v5 = unguidedDrift(a25 or a21:GetAttribute("XAdd"), Attribute_4, a8)
        v1 = v4
        v2 = v5

        a21:SetAttribute("HasLoS", false)

        v3 = a19
    else
        if a21:GetAttribute("HasLoS") == false then
            a21:SetAttribute("HasLoS", true)
        end

        if v17 then
            Position = (v17.CFrame * (if a19 then a19 else CFrame.new())).Position
            v13 = u10.aimVelocity(a21, v17)
            atgmAPNStep = u10.atgmAPNStep
            Attribute_6 = a26 or a21:GetAttribute("YAdd")
            v4, v5 = atgmAPNStep(a7, Position, v13, a3, v18, v14, Attribute, v10, a8, a12, a4, a25 or a21:GetAttribute("XAdd"), Attribute_6, a22, a21)
            v1 = v4
            v2 = v5
        else
            if a21:GetAttribute("ir") then
                unguidedDrift_2 = u10.unguidedDrift
                Attribute_10 = a26 or a21:GetAttribute("YAdd")
                v4, v5 = unguidedDrift_2(a25 or a21:GetAttribute("XAdd"), Attribute_10, a8)
                v1 = v4
                v2 = v5
            else
                CFrame.new(a7, a7 + a3)

                CFrame_3 = a21:GetAttribute("ir") and a21.CFrame
                    or shared.gunBrick.CFrame:ToObjectSpace((CFrame.new(a7))).Position
                        / 300
                v6 = math.clamp(-a10:Calculate(0, u10.sqRtKeepSign(CFrame_3.X), a8) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v12, 0.1 * v12)
                    * a22
                v8 = 1 - a22
                v5 = v6 + v8 * (a25 or a21:GetAttribute("XAdd") or 1)
                v7 = math.clamp((a11:Calculate(0, u10.sqRtKeepSign(CFrame_3.Y), a8)) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v12, 0.1 * v12)
                    * a22
                v9 = 1 - a22
                v6 = v7 + v9 * (a26 or a21:GetAttribute("YAdd") or 1)
                v4 = u10.calculateGForces(CFrame.Angles(a23, a24, 0), CFrame.Angles(v5, v6, 0), v18, a8)

                if not (v10 < v4) then
                    v1 = v5
                    v2 = v6
                else
                    v7 = v10 / v4
                    v1 = v5 * v7
                    v2 = v6 * v7
                end
            end

            v3 = a19
        end
    end

    local LookVector = ((CFrame.lookAt(Vector3.new(), a3)) * CFrame.Angles(v2 or 0, v1 or 0, 0)).LookVector
    v4 = math.acos((math.clamp(a3:Dot(LookVector), -1, 1)))
    local v20 = v18 * 3.57
    v4 = v20 * (v4 / math.max(a8, 0.0001))

    a21:SetAttribute("APN_G", v4 / workspace.Gravity)
    a21:SetAttribute("APN_Accel", v4 / 3.57)
    u10.dbgMissile("Shared", a21, a20, a12, v18, v14, v10, LookVector, a7, a18, v1, v2)

    local detProbe = u10.detProbe
    local v21 = false

    if v19 ~= nil then
        v21 = not a21:GetAttribute("ir") or v19:HasTag("SmokeObj")
    end

    local v22 = a18 ~= nil

    if not v17 then
        Y_2 = nil
    else
        local CFrame_5 = v17.CFrame
        Y_2 = (CFrame_5 * (v3 or CFrame.new())).Position.Y or nil
    end

    detProbe("shared", a21, a12, a7, LookVector, v18, a22, v21, v17 ~= nil, v22, Y_2)

    v4 = Vector3.new(0, 0, 0)

    if a21:GetAttribute("PitchOver") then
        v17 = a21:GetAttribute("PO_T")
        v12 = v17 or a12
        v10 = v17 and math.clamp(1 - (a12 - v17) / 0.5, 0, 1) or 1

        if v10 > 0 then
            v4 = Vector3.new(0, -workspace.Gravity * v12 * v10, 0)
        end
    end

    v4 = CFrame.new(a7 + (v20 * LookVector + v4 + a4 * math.clamp(1 - a12 / 2, 0, 1)) * a8, a7)
    debug.profileend()

    return v4.Position, v1, v2, LookVector, v18, v1, v2
end

function u10.getPosatTimeHybrid(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26)
    -- Line: 1418
    -- upvalues: u10 (val)
    local v1
    debug.profilebegin("getPosatTimeHybrid")

    local LaunchVelocity = a19:FindFirstChild("LaunchVelocity")
    local Value = LaunchVelocity and LaunchVelocity.Value or 0
    local v2 = a19:FindFirstChild("ActivationTime")
    local v3, v4 = u10.pitchOverEject(a18, Value, v2 and v2.Value or 0, a3)
    local v5 = v3
    local v6 = v4
    v2 = a18:GetAttribute("AccelTime") or math.sqrt(a5) / 8

    if a2 <= v6 then
        local Unit

        if a19.Name == "ATGM" then
            a6 = workspace.Gravity
        end

        v3 = u10.getPosatTime(a1, a2, a3, a4, v5, a6)
        v4 = a3 * v5 * 3.57 + Vector3.new(0, -a6 * a2, 0)

        if a18:GetAttribute("PO_SEED") ~= nil then
            Unit = if not (0.001 < v4.Magnitude) then a3 else v4.Unit
        else
            v1 = v5 * 3.57
            Unit = if not (a6 * v6 * 1.5 <= v1) then
                a3
            else
                if not (0.001 < v4.Magnitude) then a3 else v4.Unit
        end

        debug.profileend()

        return v3, nil, nil, Unit, v5, a23, a24
    end

    v3 = a12 - v6
    local Attribute = a18:GetAttribute("PO_T")
    v1 = false

    if v3 - (Attribute or 0) <= v2 then
        v1 = not a18:GetAttribute("PitchOver") or Attribute ~= nil
    end

    if a18:FindFirstChild("Smoke") and a18:FindFirstChild("Attachment") then
        if v1 then
            a18.Attachment.Fire:Emit((math.clamp(math.floor(a2 * 10 - 2), 0, 5)))
            a18.Attachment.Shock:Emit((math.clamp(math.floor(a2 * 10 - 2), 0, 5)))
        end

        debug.profileend()

        return u10.getPosatTimeATGM(a1, a2, a17, a4, a5, a6, a7, a8, a9, a10, a11, a12 - v6, a13, a14, a15, a16, v5, a20, a21, a19, a18, a22, a23, a24, a25, a26)
    end

    debug.profileend()

    return false
end

function u10.tdcmDisabled(a1, a2) -- Line: 1477
    if workspace:GetAttribute("TDCM_" .. a1) ~= false then
        return false
    end

    local Parent = a2

    while Parent do
        if Parent == workspace then
            break
        end

        if Parent:IsA("Model") and Parent.Name:match("^ChassisBOT%d+$") then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

function u10.checkAPS(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 1490
    -- upvalues: u10 (val), u19 (val)
    debug.profilebegin("checkAPS")

    if u10.tdcmDisabled("APS", a8) then
        debug.profileend()
        return false, nil, "tdcm_disabled"
    end

    local RefRadar = a1:FindFirstChild("RefRadar")
    local APS = a1:FindFirstChild("APS")

    if not APS then
        debug.profileend()
        return false, nil, "no_aps_part"
    end

    if not RefRadar then
        debug.profileend()
        return false, nil, "no_refradar"
    end

    local Value = RefRadar.Value

    if not Value then
        debug.profileend()
        return false, nil, "refradar_unset"
    end

    local v1 = APS:GetAttribute("Health")
    local Attribute = APS:GetAttribute("TotalHealth")
    local Attribute_2 = Value:GetAttribute("Health")
    local Attribute_3 = Value:GetAttribute("TotalHealth")

    if v1
        and Attribute
        and Attribute_2
        and Attribute_3
        and not (Attribute <= 0)
        and not (Attribute_3 <= 0) then
        if v1 <= 0 then
            debug.profileend()
            return false, nil, "aps_destroyed"
        end

        if Attribute_2 <= 0 then
            debug.profileend()
            return false, nil, "radar_destroyed"
        end

        local v2 = a1:GetAttribute("Cooldown") or 5
        local v3 = a1:GetAttribute("LastFiredTime") or 0
        local v4 = a1:GetAttribute("Charges") or 0
        local Attribute_4 = a1:GetAttribute("ReactionTime")

        if not Attribute_4 then
            debug.profileend()
            return false, nil, "no_reactiontime_attr"
        end

        if v4 <= 0 then
            debug.profileend()
            return false, nil, "no_charges"
        end

        if workspace:GetServerTimeNow() - v3 < v2 then
            debug.profileend()
            return false, nil, "cooldown"
        end

        if not (Attribute_4 / (math.max(v1, 0) / Attribute) ^ 2 < a2) then
            debug.profileend()
            return false, nil, "reaction_wait"
        end

        local Attribute_5 = a1:GetAttribute("MaxVelocity")
        v4 = a1:GetAttribute("MinVelocity") or 0
        v3 = a1:GetAttribute("ProtectionRadius")
        local v5 = a1:GetAttribute("HzLimit")
        v2 = a1:GetAttribute("VtLimit")

        if Attribute_5 and v3 and v5 and v2 and not (Attribute_5 <= 0) then
            if a3 < a4 then
                debug.profileend()
                return false, nil, "caliber_below_min"
            end

            if a6 < v4 then
                debug.profileend()
                return false, nil, "shell_too_slow"
            end

            if Attribute_5 < a6 then
                debug.profileend()
                return false, nil, "shell_too_fast"
            end

            v3 = v3 * (math.max(Attribute_2, 0) / Attribute_3) ^ 2 * 3.57
            v4 = a1:GetAttribute("CanDetectAirburst")
            local Position = APS.Position
            local v6 = (Attribute_5 - a6) / Attribute_5 * v3
            u19.IncludeInstances = {a8}
            local v7 = workspace:Raycast(a5, a7.Unit * v3, u19)
            local Instance_2 = v7 and v7.Instance
            local Position_2 = v7 and v7.Position or a5 + a7.Unit * v3
            v7 = false
            local Magnitude = (u10.findPerpendicularPoint(a5, Position_2, Position) - Position).Magnitude

            if v4 and a12 > 0 then
                v7 = Magnitude < a12 * 3.57
            end

            if a11.Name == "ATGM" and not v7 then
                v7 = Magnitude < math.max(a12, 6) * 3.57
            end

            if not v4 and not v7 then
                v7 = Magnitude < math.max(a12, 3) * 3.57
            end

            v6 = math.clamp((a9 - Position).Magnitude, 0, v3) - v6

            if a15 then
                a15.actualRad = v6
                a15.radiusScaled = v3
                a15.centerDist = (a5 - Position).Magnitude
                a15.abc = Magnitude
                a15.airburst = v7
                a15.predict = Instance_2 and Instance_2.Name or nil
                local Direction = a13.Direction
                v4 = Position - a13.Origin
                local v8 = Direction:Dot(Direction)

                if not (v8 > 0) then
                    a15.rayPerp = v4.Magnitude
                    a15.rayAhead = false
                else
                    local v9 = v4:Dot(Direction) / v8
                    a15.rayPerp = (v4 - Direction * v9).Magnitude
                    a15.rayAhead = v9 >= 0
                end
            end

            if v6 <= 0 then
                debug.profileend()
                return false, nil, "outside_envelope"
            end

            local v10 = u10.raySphereIntersection(a13.Origin, a13.Direction, Position, (math.min(v6, v3)))
            local Position_3 = not (typeof(a10) ~= "Instance") and a10.Position or a5

            if not v10 then
                debug.profileend()
                return false, nil, "no_sphere_intersect"
            end

            if not Instance_2 and not v7 then
                debug.profileend()
                return false, nil, "no_track"
            end

            if not u10.hasLineOfSight(Position, Position_3, a1, a14) then
                debug.profileend()
                return false, nil, "no_los"
            end

            v6 = APS

            if a1:GetAttribute("CurrentHzAngle") then
                v6 = a1:FindFirstChild("APSRef") or a1:FindFirstChild("APSRefServer") or APS
            end

            local Position_4 = (v6:GetPivot()):ToObjectSpace((CFrame.new(v10))).Position
            v6 = math.atan2(Position_4.X, Position_4.Z)
            local v11 = math.asin(Position_4.Y / Position_4.Magnitude)
            v3 = math.deg(v6) - 180

            if v3 < v5.X then
                v3 = v3 + 360
            end

            v6 = math.deg(v11)

            if v5.X <= v3 and v3 <= v5.Y and v2.X <= v6 and v6 <= v2.Y then
                debug.profileend()
                return true, {linePt = v10, azimuthDeg = v3, elevationDeg = v6}
            end

            debug.profileend()

            return false, nil, "outside_arc"
        end

        debug.profileend()

        return false, nil, "envelope_attrs_missing"
    end

    debug.profileend()

    return false, nil, "health_attrs_missing"
end

local u112 = setmetatable(
    {},
    {__mode = "k"}
)
local u116 = setmetatable(
    {},
    {__mode = "k"}
)

function u10.collectProxyTargets(a1) -- Line: 1672; upvalues: u112 (val)
    local Vehicles, v1, v2
    local v3 = a1 and a1[1]
    local v4 = v3 and u112[v3]

    if v4 and os.clock() - v4.t < 0.3 then
        return v4.targets
    end

    v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        Vehicles = workspace.Vehicles

        if j:IsDescendantOf(Vehicles) then
            if j:GetAttribute("heli") then
                if j:FindFirstChild("Yohonky") and j.Yohonky.Value then
                    table.insert(v4, j.Yohonky.Value)
                end
            elseif not j:GetAttribute("plane") then
                if j
                    and j:FindFirstChild("Turret")
                    and j:FindFirstChild("Hull")
                    and j:FindFirstChild("TurretStr")
                    and j:FindFirstChild("HullStr") then
                    v1 = j.Turret:FindFirstChild(j.TurretStr.Value)
                    v2 = j.Hull:FindFirstChild(j.HullStr.Value)

                    if v1 and v2 and j:FindFirstChild("Yohonky") and j.Yohonky.Value then
                        table.insert(v4, j.Yohonky.Value)
                    end
                end
            elseif j:FindFirstChild("Yohonky") and j.Yohonky.Value then
                table.insert(v4, j.Yohonky.Value)
            end
        end
    end

    for k, v in pairs(workspace.Drones:GetChildren()) do
        if v:IsA("Model") and v.PrimaryPart and v:FindFirstChild("Yohonky") then
            table.insert(v4, v.Yohonky.Value)
        end
    end

    if v3 then
        u112[v3] = {t = os.clock(), targets = v4}
    end

    return v4
end

function u10.collectAPSSystems(a1, a2, a3) -- Line: 1711; upvalues: u116 (val)
    local Children, Children_2, HullNode, _next

    if a2 < a3 then
        return {}, {}
    end

    local v1 = a1 and a1[1]
    local v2 = v1 and u116[v1]

    if v2 and os.clock() - v2.t < 0.3 then
        return v2.APS, v2.tanks
    end

    v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if not j:GetAttribute("Dead") then
            HullNode = j:FindFirstChild("HullNode")

            if HullNode and HullNode:GetAttribute("waaa") == "happy" then
                _next = next
                Children, Children_2 = j:GetChildren()

                for k, v in _next, Children, Children_2 do
                    if v:IsA("ObjectValue") and v.Name == "zonky" then
                        table.insert(v2, v.Value)
                        table.insert(v3, j)
                    end
                end
            end
        end
    end

    if v1 then
        u116[v1] = {t = os.clock(), APS = v2, tanks = v3}
    end

    return v2, v3
end

function u10.collectIRCM(a1, a2) -- Line: 1743; upvalues: u10 (val)
    local Tagged, Tagged_2, _next_2
    local v1 = {}
    local _next = next
    local v2 = nil

    for k, v in _next, a1, v2 do
        if not u10.tdcmDisabled("IRCM", v) then
            _next_2 = next
            Tagged, Tagged_2 = a2:GetTagged("IRCM")

            for k2, i in _next_2, Tagged, Tagged_2 do
                if i:IsDescendantOf(v) then
                    table.insert(v1, i)
                end
            end
        end
    end

    return v1
end

function u10.checkProxyFuse(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 1758; upvalues: u10 (val), u21 (val)
    debug.profilebegin("checkProxyFuse")

    if not (a4 <= 0) and not (a5 <= a6 * 3.57) then
        local Instance_2, v1, v2, v3, v4
        local _next = next
        local v5 = nil
        local v6, v7, v8, v9, v10, v11 = a2, a1, a4, a9, a7, a8

        for k, v in _next, a3, v5 do
            v1 = u10.findPerpendicularPoint(v6, v7, v.WorldPosition)

            if (v1 - v.WorldPosition).Magnitude < v8 * 3.57 * 2 then
                v2 = u10.calcAngle3Pts(v6, v7, v.WorldPosition)

                if not v9
                    and v2 >= 1.5707963267948966
                    and (v1 - v.WorldPosition).Magnitude < v8 * 3.57 then
                    if v10:GetAttribute("TopAttack") ~= true then
                        debug.profileend()
                        return true, v1, v
                    else
                        v3 = table.clone(v11)
                        table.insert(v3, workspace.Drones)

                        u21.IncludeInstances = v3
                        v3 = workspace:Raycast(v1, Vector3.new(0, -v8 * 3.57, 0), u21)
                        Instance_2 = v3 and v3.Instance

                        if not v3 or not v3.Position then
                            v4 = v1 + Vector3.new(0, -v8 * 3.57, 0)
                        end

                        if Instance_2 then
                            debug.profileend()
                            return true, v1, v
                        end
                    end
                end
            end
        end

        debug.profileend()

        return false, nil
    end

    debug.profileend()

    return false, nil
end

local u121 = {"heatsource", "radarsource", "apssource"}

function u10.stripSensorTags(a1) -- Line: 1796; upvalues: u121 (val)
    for i, v in ipairs(a1:GetDescendants()) do
        for i2, i3 in ipairs(u121) do
            if v:HasTag(i3) then
                v:RemoveTag(i3)
            end
        end
    end
end

u10.INTERCEPT_HP_PER_MM = 0.5
u10.INTERCEPT_DMG_PER_MM = 3
local u128 = {t = 0}

function u10.collectMissileTargets(a1) -- Line: 1811; upvalues: u128 (val)
    local v1
    local v2 = os.clock()

    if u128.list and u128.team == a1 and v2 - u128.t < 0.25 then
        return u128.list
    end

    local v3 = {}
    local Projectiles = workspace:FindFirstChild("Projectiles")

    if not Projectiles then
        v1 = a1
    else
        local Attribute, Attribute_2

        for i, v in ipairs(Projectiles:GetChildren()) do
            if v:IsA("BasePart") and v:GetAttribute("isatgm") and not v:GetAttribute("InterceptDead") then
                Attribute = v:GetAttribute("uid") or v:GetAttribute("uniqueid")
                Attribute_2 = v:GetAttribute("ownerTeam")

                if Attribute and Attribute_2 and Attribute_2 ~= a1 then
                    table.insert(v3, v)
                end
            end
        end
    end

    u128.t = v2
    u128.team = v1
    u128.list = v3

    return v3
end

local u133 = setmetatable(
    {},
    {__mode = "k"}
)
local u134 = {"X", "Y", "Z"}

local function missileDisplacement(a1, a2) -- Line: 1838; upvalues: u133 (val)
    local v1 = os.clock()
    local v2 = u133[a1]

    if not v2 then
        u133[a1] = {pos = a2, prev = a2, t = v1}
        return (Vector3.new(0, 0, 0))
    end

    if 0.002 < v1 - v2.t then
        v2.prev = v2.pos
        v2.pos = a2
        v2.t = v1
    end

    return v2.pos - v2.prev
end

local function segmentHitsPart(a1, a2, a3) -- Line: 1851; upvalues: u134 (val)
    local v1, v2, v3, v4, v5, v6
    local CFrame_2 = a3.CFrame
    local v7 = a3.Size * 0.5
    local v8 = CFrame_2:PointToObjectSpace(a1)
    local v9 = CFrame_2:PointToObjectSpace(a2)
    local v10 = 0
    local v11 = 1

    for i, v in ipairs(u134) do
        v1 = v8[v]
        v2 = v9[v]
        v3 = v7[v]
        v6 = v2 - v1

        if (math.abs(v6)) < 1e-06 then
            if not (v1 < -v3) and not (v3 < v1) then
                continue
            end

            return nil
        end

        v2 = (-v3 - v1) / v6
        v4 = (v3 - v1) / v6

        if v4 < v2 then
            v5 = v4
            v4 = v2
            v2 = v5
        end

        if v10 < v2 then
            v10 = v2
        end

        if v4 < v11 then
            v11 = v4
        end

        if v11 < v10 then
            return nil
        end
    end

    return v10
end

function u10.checkIntercept(a1, a2, a3, a4, a5)
    -- Line: 1884
    -- upvalues: missileDisplacement (val), u10 (val), segmentHitsPart (val)
    local Attribute, Attribute_2, Position, v1, v2
    local v3 = a4 and a4 > 0
    local v4, v5, v6, v7 = a5, a1, a2, a4

    for i, v in ipairs(a3) do
        if v ~= v4 and v.Parent and not v:GetAttribute("InterceptDead") then
            Position = v.Position
            v1 = missileDisplacement(v, Position)

            if not v3 then
                v2 = segmentHitsPart(v5 + v1, v6, v)

                if v2 then
                    Attribute_2 = v:GetAttribute("uid") or v:GetAttribute("uniqueid")

                    if Attribute_2 then
                        return Attribute_2, (v5:Lerp(v6, v2)), v
                    end
                end
            else
                v2 = u10.findPerpendicularPoint(v5, v6, Position)

                if (v2 - Position).Magnitude < v7 * 3.57
                    and 1.5707963267948966 <= (u10.calcAngle3Pts(v5, v6, Position)) then
                    Attribute = v:GetAttribute("uid") or v:GetAttribute("uniqueid")

                    if Attribute then
                        return Attribute, v2, v
                    end
                end
            end
        end
    end

    return nil
end

function u10.interceptHitSpark(a1) -- Line: 1917
    if a1 and a1.Parent then
        local v1

        for i, v in ipairs({"Shock", "Fire", "Flare"}) do
            v1 = a1:FindFirstChild(v, true)

            if v1 and v1:IsA("ParticleEmitter") then
                v1:Emit(6)
            end
        end
    end
end

local u142 = {}

function u10.interceptPop(a1, a2, a3) -- Line: 1930; upvalues: u142 (val)
    if a3 then
        local v1 = os.clock()

        for k, v in pairs(u142) do
            if 5 < v1 - v then
                u142[k] = nil
            end
        end

        if u142[a3] then
            return
        end

        u142[a3] = v1
    end

    local Position = a2

    if a1 then
        local v2

        if a1.Parent then
            Position = a1.Position
        end

        a1:SetAttribute("InterceptDead", true)

        for i, i2 in ipairs({"RocketMotor", "BoostMotor"}) do
            v2 = a1:FindFirstChild(i2)

            if v2 and v2:IsA("Sound") then
                v2:Stop()
            end
        end
    end

    if typeof(Position) ~= "Vector3" then
        return
    end

    local Explosion = Instance.new("Explosion")
    Explosion.BlastPressure = 0
    Explosion.BlastRadius = 0
    Explosion.DestroyJointRadiusPercent = 0
    Explosion.ExplosionType = Enum.ExplosionType.NoCraters
    Explosion.Position = Position
    Explosion.Parent = workspace
end

return u10