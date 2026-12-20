-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Aero.Wing
-- Decompile time: 215.12 ms

local AeroLaws = require(script.Parent.Parent:WaitForChild("AeroLaws"))
local Fuselage = require(script.Parent.Parent:WaitForChild("Fuselage"))
local u18 = {}
u18.__index = u18
local u26 = game:GetService("RunService"):IsStudio()
local u32 = Color3.fromRGB(255, 50, 50)
local u37 = Color3.fromRGB(255, 176, 0)
local u38 = {["Vertical Stabiliser"] = true, ["Vertical Stabilizer"] = true, Rudder = true}
local u42 = {Elevator = true, ["Horizontal Stabiliser"] = true, ["Horizontal Stabilizer"] = true}
local u46 = {
    ["Horizontal Stabiliser"] = true,
    ["Horizontal Stabilizer"] = true,
    Tailplane = true,
    Stabilator = true,
    Elevator = true,
}

local function sample(a1, a2, a3, a4, a5) -- Line: 38
    if a1 and not (#a1 < 2) then
        local v1, v2

        if a2 <= a1[1][a3] then
            return a1[1][a4]
        end

        if a1[#a1][a3] <= a2 then
            return a1[#a1][a4]
        end

        local v3 = #a1 - 1
        local v4, v5, v6, v7 = a1, a3, a2, a4

        for i = 1, v3 do
            v1 = v4[i]
            v2 = v4[i + 1]

            if v1[v5] <= v6 and v6 <= v2[v5] then
                return v1[v7]
                    + (v2[v7] - v1[v7]) * ((v6 - v1[v5]) / (v2[v5] - v1[v5]))
            end
        end

        return a5
    end

    return a5
end

local function sampleLiftCurve(a1, a2) -- Line: 50; upvalues: sample (val)
    return (sample(a1, a2, "aoa", "cl", 0))
end

local function plateCpFrac(a1) -- Line: 53
    return 0.5 - 0.175 * (1 - math.min(a1, 1.5707963267948966) * 2 / 3.141592653589793)
end

local function vortexCpFrac(a1) -- Line: 57
    return (1 - math.cos(3.141592653589793 * (math.clamp((a1 or 0) / 11, 0, 1)))) * 0.2 + 0.25
end

local function newPolar(a1, a2, a3, a4) -- Line: 63; upvalues: sample (val)
    local aoa, aoa_2, u130, u26, u83, v1, v2, v3, v4
    local u10 = math.clamp(a2 or 6, 0, 50) * 0.018 + 1.11

    if not a1 or not (#a1 >= 2) then
        v4 = a4 or 16
        aoa = -v4
        aoa_2 = v4

        function u26(a1) -- Line: 72; upvalues: a3 (val)
            return a3((math.rad(a1)))
        end
    else
        aoa = a1[1].aoa
        aoa_2 = a1[#a1].aoa

        function u26(a1_2) -- Line: 68; upvalues: a1 (val), sample (upval)
            return (sample(a1, a1_2, "aoa", "cl", 0))
        end
    end

    v4 = u26(0)
    local u39 = (u26(6) - v4) / 0.10471975511965978

    if u39 <= 0.5 then
        u39 = 6.283185307179586
    end

    local u43 = -v4 / u39

    local function A2(a1) -- Line: 78; upvalues: u26 (ref), u10 (val)
        local v1 = math.rad(a1)
        local v2 = math.sin(v1)
        local v3 = math.cos(v1)

        if not ((math.abs(v3)) < 0.001) and not ((math.abs(v2)) < 0.001) then
            return ((u26(a1)) - u10 * v2 * v3) * v2 / (v3 * v3)
        end

        return 0
    end

    if not (aoa_2 > 0) or not (aoa_2 < 90) then
        u83 = 0
    else
        local v5 = aoa_2
        v1 = math.rad(v5)
        v2 = math.sin(v1)
        v3 = math.cos(v1)
        u83 = if (math.abs(v3)) < 0.001 then
            0
        else
            if not ((math.abs(v2)) < 0.001) then
                ((u26(v5)) - u10 * v2 * v3) * v2 / (v3 * v3)
            else
                0

        if not u83 then
            u83 = 0
        end
    end

    if not (aoa < 0) or not (aoa > -90) then
        u130 = 0
    else
        v1 = aoa
        v2 = math.rad(v1)
        v3 = math.sin(v2)
        local v6 = math.cos(v2)
        u130 = if (math.abs(v6)) < 0.001 then
            0
        else
            if not ((math.abs(v3)) < 0.001) then
                ((u26(v1)) - u10 * v3 * v6) * v3 / (v6 * v6)
            else
                0

        if not u130 then
            u130 = 0
        end
    end

    local function cl(a1) -- Line: 87; upvalues: aoa (ref), aoa_2 (ref), u26 (ref), u10 (val), u83 (val), u130 (val)
        local v1 = (math.deg(a1) + 180) % 360 - 180

        if aoa <= v1 and v1 <= aoa_2 then
            return u26(v1)
        end

        local v2 = math.rad(v1)

        if (math.abs(v1)) >= 90 then
            return u10 * 0.5 * math.sin(2 * v2)
        end

        local v3 = math.sin(v2)
        local v4 = u10 * 0.5 * math.sin(2 * v2)

        return v4 + (aoa_2 < v1 and u83 or u130) * math.cos(v2) ^ 2 / v3
    end

    local function attachedOf(a1, a2) -- Line: 96; upvalues: u39 (ref), u43 (val)
        local v1 = u39 * math.sin(a1 - u43)

        if 0 < a2 * v1 then
            local v2 = math.abs(a2)

            if math.abs(v1) < v2 then
                return a2
            end
        end

        return v1
    end

    local u176 = {cdMax = u10, slope = u39, a0 = u43}

    function u176.plate(a1) -- Line: 86; upvalues: u10 (val)
        return u10 * 0.5 * math.sin(2 * a1)
    end

    u176.cl = cl

    function u176.attached(a1) -- Line: 102; upvalues: cl (val), u39 (ref), u43 (val)
        local v1 = cl(a1)
        local v2 = u39 * math.sin(a1 - u43)

        if 0 < v1 * v2 then
            local v3 = math.abs(v1)

            if math.abs(v2) < v3 then
                return v1
            end
        end

        return v2
    end

    function u176.sep(a1) -- Line: 104; upvalues: cl (val), u39 (ref), u43 (val), u10 (val)
        local v1

        if (math.abs(((math.deg(a1)) + 180) % 360 - 180)) >= 90 then
            return 1
        end

        local v2 = cl(a1)
        local v3 = u39 * math.sin(a1 - u43)

        if not (0 < v2 * v3) then
            v1 = v3
        else
            local v4 = math.abs(v2)
            v1 = if not (math.abs(v3) < v4) then v3 else v2
        end

        local v5 = u10 * 0.5 * math.sin(2 * a1)

        if not (v2 * v1 <= 0) then
            v3 = math.abs(v2)

            if not (math.abs(v1) <= v3) and not ((math.abs(v1)) <= math.abs(v5)) then
                return (math.clamp((v1 - v2) / (v1 - v5), 0, 1))
            end
        end

        return 0
    end

    function u176.sectionAt(a1, a2, a3) -- Line: 113; upvalues: u176 (val), u10 (val)
        local v1 = u176.attached(a1)
        local v2 = u10 * 0.5 * math.sin(2 * a2)
        local v3 = math.sin(a2)

        return (1 - a3) * v1 + a3 * v2, (1 - a3) * v1, a3 * u10 * v3 * v3, a3 * u10 * v3
    end

    return u176
end

local function machMap(a1, a2, a3, a4) -- Line: 122
    if a3 == 1 and a4 == 1 then
        return a2, a2
    end

    if (math.abs(a2)) >= 1.5707963267948966 then
        return a2, a2
    end

    local v1 = math.cos(a2)
    local v2 = v1 * v1
    v1 = a2 - a1.a0

    return a1.a0 + v1 * (1 + (a3 - 1) * v2), a1.a0 + v1 * (1 + (a3 / a4 - 1) * v2)
end

local function liftForce(a1, a2, a3, a4, a5, a6) -- Line: 132
    local v1 = a1 - a3 * a1:Dot(a3)
    local v2 = v1.Magnitude * v1.Magnitude

    if not (v2 < 0.01) and not (v1.Magnitude < 0.001) then
        local v3 = a3:Cross(v1.Unit)

        if v3.Magnitude < 0.001 then
            return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
        end

        local v4 = v3.Unit * (v2 * a2 * a4)
        v3 = a6 or a2
        local v5 = -v1.Unit * (v2 * v3 * v3 * a5)

        return v4 + v5, v4, v5
    end

    return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
end

local function plateDrag(a1, a2, a3, a4, a5) -- Line: 145
    local Magnitude = a1.Magnitude

    if not (a3 <= 0) and not (Magnitude < 0.001) then
        local v1 = math.sin(a2)
        return -a1.Unit * (Magnitude * Magnitude * a5 * v1 * v1 * a3 * a4)
    end

    return (Vector3.new(0, 0, 0))
end

local function surfaceForce(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 154; upvalues: liftForce (val)
    local v1, v2, v3, v4, v5

    if a4 ~= 1 or a5 ~= 1 then
        v1 = math.abs(a3)

        if not (v1 >= 1.5707963267948966) then
            v1 = math.cos(a3)
            v2 = v1 * v1
            v1 = a3 - a1.a0
            v4 = a1.a0 + v1 * (1 + (a4 - 1) * v2)
            v5 = a1.a0 + v1 * (1 + (a4 / a5 - 1) * v2)
        else
            v4 = a3
            v5 = a3
        end
    else
        v4 = a3
        v5 = a3
    end

    v1 = a1.sep(v5)
    v2, v3 = a1.sectionAt(v4, a3, v1)
    local v6, v7, v8 = liftForce(a2, v2, a6, a7, a8, v3)
    local cdMax = a1.cdMax
    local Magnitude = a2.Magnitude

    if v1 <= 0 then
        v3 = Vector3.new(0, 0, 0)
    elseif not (Magnitude < 0.001) then
        v5 = math.sin(a3)
        v3 = -a2.Unit * (Magnitude * Magnitude * cdMax * v5 * v5 * v1 * a7)
    else
        v3 = Vector3.new(0, 0, 0)
    end

    return v6 + v3, v7, v8 + v3, v1
end

local function planformArea(a1) -- Line: 163
    local Size = a1.Size
    return (math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z))
end

local function refOf(a1) -- Line: 167
    return a1:GetAttribute("TotalHealth") or a1:GetAttribute("Health")
end

local function droopTravelDeg(a1) -- Line: 170
    local v1 = tonumber((a1:GetAttribute("Deflection")))

    if v1 and v1 > 0 then
        return v1
    end

    local v2 = a1:GetAttribute("Steps")
    local v3 = 0

    if type(v2) == "string" then
        for i in v2:gmatch("[^,%s]+") do
            v1 = tonumber(i)

            if v1 and v3 < v1 then
                v3 = v1
            end
        end
    end

    return v3
end

local function followsFlapLever(a1) -- Line: 182
    local Attribute = a1:GetAttribute("Steps")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = Attribute:match("%d") ~= nil
    end

    return v1
end

local function spanChordAxes(a1, a2) -- Line: 188
    local v1
    local CFrame = a2.CFrame
    local Size = a2.Size
    local v2 = {
        {
            u = Vector3.new(1, 0, 0),
            d = a1:VectorToObjectSpace(CFrame.RightVector),
            len = Size.X,
        },
        {
            u = Vector3.new(0, 1, 0),
            d = a1:VectorToObjectSpace(CFrame.UpVector),
            len = Size.Y,
        },
        {
            u = Vector3.new(0, 0, 1),
            d = a1:VectorToObjectSpace(CFrame.LookVector),
            len = Size.Z,
        },
    }
    local v3 = 1
    local v4 = nil
    local v5 = math.abs(v2[2].d.X)

    if math.abs(v2[v3].d.X) < v5 then
        v3 = 2
    end

    v5 = math.abs(v2[3].d.X)

    if math.abs(v2[v3].d.X) < v5 then
        v3 = 3
    end

    for i = 1, 3 do
        if i ~= v3 then
            if not v4 then
                v4 = i
            else
                v1 = math.abs(v2[i].d.Z)

                if math.abs(v2[v4].d.Z) < v1 then
                    v4 = i
                end
            end
        end
    end

    return v2[v3], v2[v4]
end

local function nearestPanel(a1, a2) -- Line: 204
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a2

    for i, v in ipairs(a1) do
        v1 = v4 < 0

        if v1 == (v.x < 0) then
            v1 = (math.abs((math.abs(v4)) - (math.abs(v.x)))) - v.halfWidth

            if not v3 or v1 < v3 then
                v2 = v
                v3 = v1
            end
        end
    end

    return v2
end

local function collectParts(a1, a2, a3, a4) -- Line: 216
    local Attribute, Position, Size, v1, v2
    local v3 = {}
    local v4 = 0
    local v5 = Vector3.new(0, 0, 0)

    if not a1 then
        return v3, v4, v5
    end

    local v6, v7, v8 = a3, a2, a4

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v6[v.Name] then
            Size = v.Size
            v1 = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z)
            v2 = {part = v, area = v1}
            Attribute = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
            v2.ref = Attribute
            v2.restBody = v7:ToObjectSpace(v.CFrame)

            table.insert(v3, v2)

            v4 = v4 + v1
            Position = if not v8 then v.Position else v:GetPivot().Position
            v5 = v5 + v7:PointToObjectSpace(Position) * v1
        end
    end

    return v3, v4, v5
end

local function partHealth(a1, a2) -- Line: 231
    if not a1.Parent then
        return 0
    end

    local Attribute = a1:GetAttribute("Health")

    if Attribute == nil then
        return 1
    end

    if Attribute <= 0 then
        return 0
    end

    local v1 = a1:GetAttribute("TotalHealth") or a2

    if v1 and not (v1 <= 0) then
        return math.clamp(Attribute / v1, 0, 1) ^ 2
    end

    return 1
end

local function areaHealth(a1, a2, a3) -- Line: 240
    if a1 and not ((a2 or 0) <= 0) then
        local Attribute, area, part, ref, v1, v2
        local v3 = 0

        for i, v in ipairs(a1) do
            area = v.area
            part = v.part
            ref = v.ref

            if part.Parent then
                Attribute = part:GetAttribute("Health")

                if Attribute == nil then
                    v1 = 1
                elseif not (Attribute <= 0) then
                    v2 = part:GetAttribute("TotalHealth") or ref
                    v1 = if not v2 then
                        1
                    else
                        if not (v2 <= 0) then math.clamp(Attribute / v2, 0, 1) ^ 2 else 1
                else
                    v1 = 0
                end
            else
                v1 = 0
            end

            v3 = v3 + area * v1
        end

        return v3 / a2
    end

    return a3
end

function u18.new(a1, a2, a3, a4) -- Line: 249; upvalues: u18 (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1._shadow = (a4 and a4.shadow) == true
    local LIFT_POWER = a2.LIFT_POWER
    local RUDDER_POWER = a2.RUDDER_POWER
    v1.liftPower = LIFT_POWER
    v1.rudderPower = RUDDER_POWER or 0
    local WING_INDUCED_DRAG_FACTOR = a2.WING_INDUCED_DRAG_FACTOR
    local WING_PARASITE_DRAG = a2.WING_PARASITE_DRAG
    v1.inducedDragFactor = WING_INDUCED_DRAG_FACTOR
    v1.parasiteDragBase = WING_PARASITE_DRAG
    v1.wingArea = a2.WING_AREA
    local WING_GROUND_EFFECT_HEIGHT = a2.WING_GROUND_EFFECT_HEIGHT
    local WING_GROUND_EFFECT_BONUS = a2.WING_GROUND_EFFECT_BONUS
    v1.groundEffectHeight = WING_GROUND_EFFECT_HEIGHT
    v1.groundEffectBonus = WING_GROUND_EFFECT_BONUS
    local STALL_ANGLE = a2.STALL_ANGLE
    local STALL_RECOVERY_ANGLE = a2.STALL_RECOVERY_ANGLE
    v1.stallAngle = STALL_ANGLE
    v1.stallRecoveryAngle = STALL_RECOVERY_ANGLE
    v1.studsPerMeter = a2.STUDS_PER_METER or 3.57
    v1._destroyed = {left = false, right = false}
    v1._flaps = 0
    v1._stalled = false
    v1._rollMoment = 0
    v1._gustSplit = 0
    v1._clMaxBy = {}
    v1._clMaxN = 0
    v1._clGuess = {}
    v1._ind = {}
    v1._wg = {}
    local WING_CHORD = a2.WING_CHORD

    if not WING_CHORD then
        local v2 = a2.WING_AREA or 200
        local WING_SPAN = a2.WING_SPAN
            or math.sqrt((a2.WING_ASPECT_RATIO or 6) * (a2.WING_AREA or 200))
        WING_CHORD = v2 / math.max(WING_SPAN, 0.01)
    end

    v1._cRef = WING_CHORD
    v1:_deriveStall()
    v1:_buildPolars()
    v1:_measureDihedral()
    v1:_buildPanels()
    v1:_buildTailSurfaces()
    v1:_buildAeroLaws()

    v1.stallFlashTime = 0
    v1:_setupTouchDetection()

    return v1
end

function u18:_deriveStall() -- Line: 277; upvalues: sample (val)
    local v1, v2
    local config = self.config
    local PROFILES = config.PROFILES and config.PROFILES.LIFT_CURVE
    local v3 = config.STALL_HYSTERESIS or 4
    local aoa = nil
    local cl = (-1 / 0)

    if PROFILES and #PROFILES >= 2 then
        for i, v in ipairs(PROFILES) do
            if v.aoa and v.cl and 0 < v.aoa and cl < v.cl then
                cl = v.cl
                aoa = v.aoa
            end
        end
    end

    if not aoa then
        self.stallAngle = config.STALL_ANGLE or 16
        self.stallRecoveryAngle = math.min(config.STALL_RECOVERY_ANGLE or self.stallAngle - v3, self.stallAngle - v3)
    else
        local STALL_ANGLE = config.STALL_ANGLE

        if STALL_ANGLE and 1 < (math.abs(STALL_ANGLE - aoa)) and not self._shadow then
            warn(("[PlaneHi] STALL_ANGLE %.1f disagrees with the lift curve, which peaks at %.1f (CL %.2f). Using the curve."):format(STALL_ANGLE, aoa, cl))
        end

        v2 = aoa - v3
        self.stallAngle = aoa
        self.stallRecoveryAngle = v2
    end

    if not PROFILES then
        v1 = 0
        v2 = 0.20791169081775934
    else
        v1 = sample(PROFILES, 0, "aoa", "cl", 0)
        v2 = sample(PROFILES, 6, "aoa", "cl", 0)
    end

    local v4 = (v2 - v1) / 0.10471975511965978
    self.liftSlope = v4 > 0.5 and v4 or 6.283185307179586
end

function u18:_buildPolars() -- Line: 308; upvalues: newPolar (val)
    local config = self.config
    local PROFILES = config.PROFILES
    local stallAngle = self.stallAngle

    if not stallAngle then
        stallAngle = config.STALL_ANGLE

        if not stallAngle then
            stallAngle = 16
        end
    end

    local function analyticFin(a1) -- Line: 316
        return math.sin(2 * a1) * 0.8
    end

    self._wingPolar = newPolar(
        PROFILES and PROFILES.LIFT_CURVE,
        config.WING_ASPECT_RATIO or 6,
        function(a1) -- Line: 312; upvalues: stallAngle (val)
            local v1 = (math.abs((math.deg(a1)))) / stallAngle
            return (math.sin(2 * a1)) * (1 - v1 ^ 3 * 0.15)
        end,
        stallAngle
    )
    self._finPolar = newPolar(PROFILES and PROFILES.RUDDER_LIFT_CURVE, config.RUDDER_ASPECT_RATIO or 3, analyticFin, 30)
    self._tailPolar = newPolar(PROFILES and (PROFILES.TAIL_LIFT_CURVE or PROFILES.LIFT_CURVE), config.TAIL_ASPECT_RATIO or 4, analyticFin, 30)
end

function u18:_measureDihedral() -- Line: 324
    local X, v1
    local config = self.config

    if config.DIHEDRAL_DEG then
        self.dihedral = math.rad(config.DIHEDRAL_DEG)
        return
    end

    local heliModules = self.heliModules and self.heliModules.Wings
    self.dihedral = 0

    if not heliModules then
        return
    end

    local CFrame = self.model.CFrame
    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = self

    for k, v in pairs(heliModules) do
        X = CFrame:PointToObjectSpace(v.Position).X
        v1 = math.abs(X)

        if v1 > 0.1 then
            v1 = CFrame:VectorToObjectSpace(v.CFrame.RightVector)

            if X >= 0 ~= (0 <= v1.X) then
                v1 = -v1
            end

            v2 = v2 + math.asin((math.clamp(v1.Y, -1, 1)))
            v3 = v3 + 1
            v4 = v4
                + math.asin((math.clamp((CFrame:VectorToObjectSpace(-v.CFrame.LookVector)).Y, -1, 1)))
        end
    end

    if v3 > 0 then
        v5.dihedral = v2 / v3
    end

    v5._incMeasured = v3 > 0 and v4 / v3 or 0
    local _incMeasured = config.WING_INCIDENCE_DEG and math.rad(config.WING_INCIDENCE_DEG)
        or v5._incMeasured
    v5.incidence = _incMeasured
end

function u18:_buildPanels() -- Line: 348; upvalues: spanChordAxes (val), nearestPanel (val), droopTravelDeg (val)
    local Attribute, Attribute_2, Attribute_3, Attribute_4, Size, Size_2, add, d, flapParts, flapParts_2, v1, v2, v3,
        v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, w_2, x_3, zRest, z_3
    local config = self.config
    local CFrame = self.model.CFrame
    local heliModules = self.heliModules
    local Wings = heliModules and heliModules.Wings
    local v14 = {}
    local v15 = {}
    local _pairs = pairs
    local v16 = self

    for k, v in _pairs(
        Wings or {}
    ) do
        v1 = CFrame:PointToObjectSpace(v.Position)
        v2 = math.abs(v1.X)

        if v2 > 0.1 then
            v2, v3 = spanChordAxes(CFrame, v)
            d = v2.d

            if 0 <= v1.X ~= (0 <= d.X) then
                d = -d
            end

            v5 = CFrame:VectorToObjectSpace(-v.CFrame.LookVector)
            v6 = {
                destroyed = false,
                part = v,
                x = v1.X,
                y = v1.Y,
                z = v1.Z,
            }
            v6.side = if not (v1.X < 0) then "right" else "left"
            v6.twist = (math.asin((math.clamp(v5.Y, -1, 1)))) - (v16._incMeasured or 0)
            v7 = config.DIHEDRAL_DEG and math.rad(config.DIHEDRAL_DEG)
                or math.asin((math.clamp(d.Y, -1, 1)))
            v6.dihedral = v7
            v6.area = v2.len * v3.len
            v6.halfWidth = 0.5 * v2.len * math.abs(d.X)
            v6.spanU = v2.u
            v6.chordU = v3.u
            Attribute_4 = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
            v6.ref = Attribute_4

            table.insert(v14, v6)

            v15[v] = v6
        end
    end

    if #v14 == 0 then
        local v17 = config.WING_SPAN_STATION or 11.5

        for i, i2 in ipairs({-1, 1}) do
            table.insert(
                v14,
                {
                    z = 0,
                    area = 1,
                    destroyed = false,
                    x = i2 * v17,
                    side = if not (i2 < 0) then "right" else "left",
                    dihedral = v16.dihedral or 0,
                    halfWidth = v17,
                }
            )
        end
    end

    for i3, j in ipairs(v14) do
        j.ailParts = {}
        j.flapParts = {}
        j.pieces = {}
    end

    local v18 = {}
    local v19 = 0
    local v20 = 0
    local _pairs_2 = pairs

    for k2, k3 in _pairs_2(
        heliModules and heliModules.Ailerons or {}
    ) do
        v4 = nearestPanel(v14, CFrame:PointToObjectSpace(k3.Position).X)

        if v4 then
            table.insert(v4.ailParts, k3)

            v18[k3] = v4
        end
    end

    local _pairs_3 = pairs

    for k4, n in _pairs_3(
        heliModules and heliModules.Flap or {}
    ) do
        v4 = nearestPanel(v14, CFrame:PointToObjectSpace(n.Position).X)

        if v4 then
            flapParts_2 = v4.flapParts
            v7 = {part = n}
            Attribute_3 = n:GetAttribute("TotalHealth") or n:GetAttribute("Health")
            v7.ref = Attribute_3

            table.insert(flapParts_2, v7)

            Size_2 = n.Size
            v19 = v19
                + (math.max(Size_2.X * Size_2.Y, Size_2.Y * Size_2.Z, Size_2.X * Size_2.Z))
                    * droopTravelDeg(n)
        end
    end

    for i4, m in ipairs(v14) do
        v4 = #m.ailParts > 0
        m.hasAileron = v4

        for i5, i52 in ipairs(m.ailParts) do
            v13 = i52:GetAttribute("Steps")
            v9 = false

            if type(v13) == "string" then
                v9 = v13:match("%d") ~= nil
            end

            if v9 then
                flapParts = m.flapParts
                v11 = {part = i52}
                Attribute_2 = i52:GetAttribute("TotalHealth") or i52:GetAttribute("Health")
                v11.ref = Attribute_2

                table.insert(flapParts, v11)

                Size = i52.Size
                v20 = v20
                    + (math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z))
                        * droopTravelDeg(i52)
            end
        end
    end

    v16._flapGain = v19 > 0 and v20 > 0 and v20 / v19 + 1 or 1
    local v21 = (1 / 0)
    local v22 = (-1 / 0)

    for i6, i62 in ipairs(v14) do
        if not i62.part then
            x_3 = i62.x
            z_3 = i62.z
            i62.xRest = x_3
            i62.zRest = z_3
            v21 = math.min(v21, i62.z)
            v22 = math.max(v22, i62.z)
        else
            local pieces = i62.pieces
            table.insert(
                pieces,
                {
                    part = i62.part,
                    ref = i62.ref,
                    area = i62.area,
                    x = i62.x,
                    z = i62.z,
                }
            )

            function add(a1, a2) -- Line: 409; upvalues: CFrame (val), pieces (val)
                local v1 = CFrame:PointToObjectSpace(a1.Position)
                local v2 = {part = a1, ref = a2, x = v1.X, z = v1.Z}
                local Size = a1.Size
                v2.area = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z)

                table.insert(pieces, v2)
            end

            for i7, i72 in ipairs(i62.ailParts) do
                Attribute = i72:GetAttribute("TotalHealth") or i72:GetAttribute("Health")
                add(i72, Attribute)
            end

            for i8, i82 in ipairs(i62.flapParts) do
                add(i82.part, i82.ref)
            end

            v6 = 0
            v7 = 0
            v8 = 0

            for i9, i92 in ipairs(pieces) do
                v6 = v6 + i92.area
                v7 = v7 + i92.area * i92.x
                v8 = v8 + i92.area * i92.z
                v21 = math.min(v21, i92.z)
                v22 = math.max(v22, i92.z)
            end

            v9 = v7 / v6
            v10 = v8 / v6
            i62.area = v6
            i62.xRest = v9
            i62.zRest = v10
        end
    end

    v1 = 0

    for i10, i102 in ipairs(v14) do
        v1 = v1 + i102.area
    end

    v2 = 0
    v3 = 0
    v4 = 0
    v5 = 0
    v6 = 0
    v7 = 0
    v8 = 0

    for i11, i112 in ipairs(v14) do
        v12 = v1 > 0 and i112.area / v1 or 1 / #v14
        i112.w = v12
        v2 = v2 + i112.w * math.abs(i112.x)
        v3 = v3 + i112.w * i112.zRest
        v4 = math.max(v4, (math.abs(i112.x)) + (i112.halfWidth or 0))

        if #i112.flapParts > 0 then
            v5 = v5 + i112.w
        end

        if i112.y then
            v6 = v6 + i112.w * i112.y
            w_2 = i112.w
            zRest = i112.zRest or i112.z
            v7 = v7 + w_2 * zRest
            v8 = v8 + i112.w
        end
    end

    v16._flappedShare = v5
    v16._ailHost = v18
    v16._zRef = v3
    v16._zLo = v21
    v16._zHi = v22
    v16._xTip = v4
    v16._wingY = v8 > 0 and v6 / v8 or 0
    v16._wingZ = v8 > 0 and v7 / v8 or 0
    v16._chord = v16._cRef
    v9 = 0
    v10 = 0

    for i12, i122 in ipairs(v14) do
        if i122.part then
            v9 = v9 + CFrame:PointToObjectSpace((i122.part:GetPivot()).Position).Z
            v10 = v10 + 1
        end
    end

    local _wingZ = v10 > 0 and v9 / v10 or v16._wingZ
    v16._wingPartZ = _wingZ
    v16._panels = v14
    v16._panelByPart = v15
    v16._spanStation = v2 > 0 and v2 or config.WING_SPAN_STATION or 11.5

    v16:_buildSpanInfluence()
end

function u18:_buildSpanInfluence() -- Line: 455
    self._spanK = nil
    local _panels = self._panels or {}
    local v1 = self.wingArea or 0
    local v2 = #_panels

    if not (v2 < 2) and not (v1 <= 0) then
        local P, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, w
        local v13 = {}

        for i, v in ipairs(_panels) do
            v3 = math.max(v.halfWidth or 0, 0.001)
            w = v.w or 1 / v2
            v4 = w * v1 / (v3 * 2)
            v5 = (v.z or 0) - 0.25 * v4
            v6 = {
                xl = v.x - v3,
                xr = v.x + v3,
                zb = v5,
                c = v4,
                P = Vector3.new(v.x, 0, v5),
            }
            v13[i] = v6
        end

        local function seg(a1, a2, a3) -- Line: 468
            local v1 = a1 - a2
            local v2 = a1 - a3
            local v3 = v1:Cross(v2)
            local v4 = v3:Dot(v3)
            local Magnitude = v1.Magnitude
            local Magnitude_2 = v2.Magnitude

            if not (v4 < 1e-08) and not (Magnitude < 1e-06) and not (Magnitude_2 < 1e-06) then
                return v3.Y * (a3 - a2):Dot(v1 / Magnitude - v2 / Magnitude_2)
                    / (12.566370614359172 * v4)
            end

            return 0
        end

        local v14 = {}

        for i2 = 1, v2 do
            v14[i2] = {}
            P = v13[i2].P

            for j = 1, v2 do
                v5 = v13[j]
                v6 = Vector3.new(v5.xl, 0, v5.zb)
                v7 = Vector3.new(v5.xr, 0, v5.zb)
                v8 = Vector3.new(v5.xl, 0, v5.zb + 10000)
                v9 = Vector3.new(v5.xr, 0, v5.zb + 10000)
                v10 = v14[i2]
                v11 = 0.5 * v5.c
                v12 = (seg(P, v8, v6)) + seg(P, v6, v7)
                v10[j] = v11 * (v12 + seg(P, v7, v9))
            end
        end

        self._spanK = v14
    end
end

function u18:_buildTailSurfaces() -- Line: 491; upvalues: collectParts (val), u38 (val), u42 (val), u46 (val)
    local v1, v2, v3
    local Parent = self.model:FindFirstAncestorWhichIsA("Model") or self.model.Parent
    local CFrame = self.model.CFrame
    local v4, v5, v6 = collectParts(Parent, CFrame, u38, true)

    if #v4 == 0 then
        v1, v2, v3 = collectParts(Parent, CFrame, u42, true)
        v5 = v2
        v6 = v3

        if #v1 > 0 and not self._shadow then
            warn("[PlaneHi] no Vertical Stabiliser/Rudder parts -- fin taken from the tail surfaces")
        end
    end

    self._finParts = v4
    self._finArea = v5
    self._finStation = v5 > 0 and v6 / v5 or nil
    v1 = false

    if #v4 > 0 then
        v1 = not u38[v4[1].part.Name]
    end

    self._finFromTail = v1
    v1, v2, v3 = collectParts(Parent, CFrame, u46, false)
    v5 = v2
    self._tailParts = v1
    self._tailArea = v5
    self._tailStation = v5 > 0 and v3 / v5 or nil
end

function u18:_buildAeroLaws() -- Line: 510; upvalues: AeroLaws (val)
    local v1
    local config = self.config
    local studsPerMeter = self.studsPerMeter
    local v2 = config.WING_SWEEP_DEG or 0
    local v3 = config.WING_THICKNESS or 0.12
    local v4 = config.WING_KORN or 0.87
    local v5 = (self.wingArea or 200) / (studsPerMeter * studsPerMeter)

    if type(config.WAVE_DRAG_DQ_M2) ~= "number" or not (v5 > 0) then
        local v6 = (self.parasiteDragBase or 0) * (self.wingArea or 0)
            / math.max(self.liftPower or 0, 1e-09)

        if v6 <= 0 then
            v6 = 0.01
        end

        v1 = AeroLaws.LEGACY_WAVE_PEAK_CD0 * v6 * 0.75
    else
        v1 = config.WAVE_DRAG_DQ_M2 / v5
    end

    self._law = AeroLaws.geometry({
        AR = config.WING_ASPECT_RATIO or 6,
        sweepDeg = v2,
        tc = v3,
        korn = v4,
        cdwPeak = v1,
    })
    self._lawTail = AeroLaws.geometry({
        AR = config.TAIL_ASPECT_RATIO or 4,
        sweepDeg = config.TAIL_SWEEP_DEG or v2,
        tc = v3,
        korn = v4,
    })
    self._lawFin = AeroLaws.geometry({
        AR = config.RUDDER_ASPECT_RATIO or 3,
        sweepDeg = config.FIN_SWEEP_DEG or v2,
        tc = v3,
        korn = v4,
    })
    self._chordM = (self._cRef or 1) / studsPerMeter

    if type(config.REYNOLDS_REF) ~= "number" then
        local REYNOLDS_REF_SPEED_MS = config.REYNOLDS_REF_SPEED_MS
            or not (type(config.VNE_KNOTS) ~= "number") and 0.6 * config.VNE_KNOTS * 0.514444
                or 60
        self._reRef = AeroLaws.reynolds(1.225, REYNOLDS_REF_SPEED_MS, self._chordM, 288.15)
        self._machRef = REYNOLDS_REF_SPEED_MS / 340.29
    else
        local REYNOLDS_REF_2 = config.REYNOLDS_REF
        local REYNOLDS_REF_MACH = config.REYNOLDS_REF_MACH
        self._reRef = REYNOLDS_REF_2
        self._machRef = REYNOLDS_REF_MACH or 0
    end

    self._cfRef = AeroLaws.skinFriction(self._reRef, self._machRef)
    self._cfRatio = 1

    self:SetMach(self._mach or 0)
end

function u18:_setupTouchDetection() -- Line: 539; upvalues: Fuselage (val)
    self._touchConns = {}
    local heliModules = self.heliModules and self.heliModules.Wings

    if not self._shadow and heliModules then
        local u12 = (self.config.WING_STRIKE_SPEED or 7) * self.studsPerMeter

        for k, v in pairs(heliModules) do
            table.insert(
                self._touchConns,
                (v.Touched:Connect(function(a1)
                    -- Line: 545
                    -- upvalues: self (val), Fuselage (upval), v (val), u12 (val)
                    if a1:IsDescendantOf(self.model.Parent) then
                        return
                    end

                    if self.model.Parent and self.model.Parent:GetAttribute("nodamage") then
                        return
                    end

                    if not Fuselage.isWorldSolid(a1)
                        or (Fuselage.closingSpeed(v, a1, self.model:GetVelocityAtPosition(v.Position)))
                            < u12 then
                        return
                    end

                    local _panelByPart = self._panelByPart and self._panelByPart[v]

                    if not _panelByPart then
                        if self:_destroySide((self:_sideKey(v))) then
                            game.ReplicatedStorage.damageown:FireServer(v, 0)
                        end

                        return
                    end

                    if _panelByPart.destroyed then
                        return
                    end

                    _panelByPart.destroyed = true
                    self:_refreshSides()
                    game.ReplicatedStorage.damageown:FireServer(v, 0)
                end))
            )
        end
    end
end

function u18:Destroy() -- Line: 564
    local _ipairs = ipairs
    local _touchConns = self._touchConns or {}

    for i, v in _ipairs(_touchConns) do
        v:Disconnect()
    end

    self._touchConns = {}

    if self.stallWarning then
        local Parent = self.stallWarning.Parent

        if not Parent then
            self.stallWarning:Destroy()
        else
            Parent:Destroy()
        end

        self.stallWarning = nil
    end
end

function u18.SetFlaps(a1, a2) -- Line: 576
    a1._flaps = math.clamp(a2 or 0, 0, 1)
end

function u18.SetSpoilers(a1, a2) -- Line: 577
    a1._spoilers = math.clamp(a2 or 0, 0, 1)
end

function u18.SetAirbrake(a1, a2) -- Line: 578
    a1._airbrake = math.clamp(a2 or 0, 0, 1)
end

function u18.SetGearDeploy(a1, a2) -- Line: 579
    a1._gearDeploy = math.clamp(a2 or 1, 0, 1)
end

function u18.SetAileron(a1, a2) -- Line: 580
    a1._aileron = math.clamp(a2 or 0, -1, 1)
end

function u18.SetGustAlphaSplit(a1, a2) -- Line: 581
    a1._gustSplit = a2 or 0
end

function u18.SetIce(a1, a2) -- Line: 582
    a1._ice = math.clamp(a2 or 0, 0, 1)
end

function u18.SetAirTemp(a1, a2) -- Line: 583
    a1._airTK = a2
end

function u18.SetTailPower(a1, a2) -- Line: 584
    a1._tailPowerSolved = a2
end

function u18.SetStationFlow(a1, a2, a3, a4, a5) -- Line: 585
    a1._finArm = a2
    a1._finWindDelta = a3
    a1._tailArm = a4
    a1._tailWindDelta = a5
end

function u18:_suctionScale(a2) -- Line: 592; upvalues: AeroLaws (val)
    local config = self.config
    return (AeroLaws.inducedK(config.WING_ASPECT_RATIO or 6, self.inducedDragFactor or 1.25, self.liftSlope, self._law.sweepDeg, AeroLaws.suctionShare(config, a2)))
        / self._kInd
end

function u18:SetMach(a2) -- Line: 598; upvalues: AeroLaws (val)
    local v1 = a2 or 0
    self._mach = v1
    local _law = self._law
    local v2 = AeroLaws.liftSlopeRatio(_law, v1)
    local v3 = AeroLaws.shockCLmaxFactor(_law, v1)
    self._kW = v2
    self._fW = v3
    v2 = AeroLaws.liftSlopeRatio(self._lawTail, v1)
    v3 = AeroLaws.shockCLmaxFactor(self._lawTail, v1)
    self._kT = v2
    self._fT = v3
    v2 = AeroLaws.liftSlopeRatio(self._lawFin, v1)
    v3 = AeroLaws.shockCLmaxFactor(self._lawFin, v1)
    self._kF = v2
    self._fF = v3
    self._kInd = AeroLaws.inducedK(self.config.WING_ASPECT_RATIO or 6, self.inducedDragFactor or 1.25, self.liftSlope, _law.sweepDeg, AeroLaws.suctionShare(self.config, 0))
    v3 = false

    if type(self.config.WING_LE_SUCTION) == "number" then
        v3 = type(self.config.WING_LE_SUCTION_CL) == "table"
    end

    self._suctionByLift = v3
    self._idMachMult = AeroLaws.inducedMult(_law, v1, self._kInd, self.liftSlope)
end

function u18.GetIncidence(a1) -- Line: 615
    return a1.incidence or 0
end

function u18.GetDihedral(a1) -- Line: 616
    return a1.dihedral or 0
end

function u18.GetRollMoment(a1) -- Line: 617
    return a1._rollMoment or 0
end

function u18.GetMinPanelMult(a1) -- Line: 618
    return a1._minPanelMult or 1, a1._minPanelX or 0
end

function u18.GetLiftCentroid(a1) -- Line: 619
    return a1._liftCX or 0, a1._liftDZ or 0
end

function u18.GetDragYawMoment(a1) -- Line: 620
    return a1._yawMoment or 0
end

function u18.GetRateYawMoment(a1) -- Line: 621
    return a1._rateYawMoment or 0
end

function u18.GetPanelLift(a1) -- Line: 622
    return a1._panelLiftL or Vector3.new(0, 0, 0), a1._panelLiftR or Vector3.new(0, 0, 0)
end

function u18.GetSeparatedCPShift(a1) -- Line: 623
    return a1._cpShift or 0
end

function u18:GetTailFade() -- Line: 624
    return self._tailFade or 1
end

function u18.GetFinFade(a1) -- Line: 625
    return a1._finFade or 1
end

function u18.GetTailShielding(a1) -- Line: 626
    return a1._tailShield or 0
end

function u18.GetPanels(a1) -- Line: 627
    return a1._panels or {}
end

function u18:GetSpanStation() -- Line: 628
    return self._spanStation or self.config.WING_SPAN_STATION or 11.5
end

function u18.GetTailStation(a1) -- Line: 629
    return a1._tailStation
end

function u18.GetFinStation(a1) -- Line: 630
    return a1._finStation
end

function u18.GetFlaps(a1) -- Line: 631
    return a1._flaps
end

function u18.GetSpoilers(a1) -- Line: 632
    return a1._spoilers or 0
end

function u18.GetAirbrake(a1) -- Line: 633
    return a1._airbrake or 0
end

function u18.GetGustAlphaSplit(a1) -- Line: 634
    return a1._gustSplit or 0
end

function u18.GetMach(a1) -- Line: 635
    return a1._mach or 0
end

function u18.GetFlutter(a1) -- Line: 636
    return a1._flutter or 0
end

function u18.GetFrictionRatio(a1) -- Line: 637
    return a1._cfRatio or 1
end

function u18.GetReynolds(a1) -- Line: 638
    return a1._re or 0
end

function u18.GetWaveCD(a1) -- Line: 639
    return a1._waveCD or 0
end

function u18.GetTransonic(a1) -- Line: 640; upvalues: AeroLaws (val)
    return AeroLaws.transonic(a1._law, a1._mach or 0)
end

function u18.GetMachCrit(a1) -- Line: 641
    return a1._law.mcr0
end

function u18.GetMachACShift(a1) -- Line: 642; upvalues: AeroLaws (val)
    return AeroLaws.acShift(a1._law, a1._mach or 0)
end

function u18.IsStalled(a1) -- Line: 643
    return a1._stalled
end

function u18.CalculateDrag(a1) -- Line: 644
    return (Vector3.new(0, 0, 0))
end

function u18:_flapK() -- Line: 645
    return self._flapGain or 1
end

function u18:GetEffectiveStallAngle() -- Line: 646
    return self.stallAngle - (self._flaps or 0) * (self.config.FLAPS_STALL_SHIFT or 4)
end

function u18.GetControlFlow(a1) -- Line: 648
    return {
        tailSep = a1:HasTailplane() and a1._tailSep or 0,
        tailQ = a1._tailFade or 1,
        ailSep = a1._ailSep or 0,
        wingSep = a1._wingSep or 0,
        finQ = a1._finFade or 1,
        finSep = a1._finSep or 0,
        maxSep = a1._maxSep or 0,
        rateYaw = a1._rateYawMoment or 0,
    }
end

function u18.GetTailSurfaceFlow(a1) -- Line: 656
    local v1 = {}
    local v2 = {
        on = a1:HasTailplane(),
        alpha = a1._tailAlpha or 0,
        sep = a1._tailSep or 0,
        lift = a1._tailLift or Vector3.new(0, 0, 0),
    }
    local _tailParts = a1._tailParts or {}
    v2.parts = _tailParts
    v1.tail = v2
    v2 = {}
    local v3 = false

    if 0 < a1.rudderPower then
        v3 = not a1._finFromTail
    end

    v2.on = v3
    v2.alpha = a1._finBeta or 0
    v2.sep = a1._finSep or 0
    v2.lift = a1._finLift or Vector3.new(0, 0, 0)
    local _finParts = a1._finParts or {}
    v2.parts = _finParts
    v1.fin = v2

    return v1
end

function u18.GetForceSplit(a1) -- Line: 665
    local v1 = a1._parasiteBody or Vector3.new(0, 0, 0)
    return {
        finLift = a1._finLift or Vector3.new(0, 0, 0),
        finDrag = a1._finDrag or Vector3.new(0, 0, 0),
        tailLift = a1._tailLift or Vector3.new(0, 0, 0),
        tailDrag = a1._tailDrag or Vector3.new(0, 0, 0),
        parasite = v1,
        spoilerDrag = v1 * (a1._spoilerDragShare or 0),
        spoilerLiftMult = a1:_spoilerLiftMult(),
        profile = v1 * (a1._profileDragShare or 0),
        gearDrag = v1 * (a1._gearDragShare or 0),
    }
end

function u18:_panelMult(a2) -- Line: 678
    if not a2.destroyed and not self._destroyed[a2.side] then
        local v1, v2

        if a2.pieces then
            v1 = #a2.pieces

            if v1 > 0 then
                local Attribute, area, part, ref, v3, v4, v5
                v1 = 0
                v2 = 0
                local v6 = 0
                local v7 = a2

                for i, v in ipairs(a2.pieces) do
                    area = v.area
                    part = v.part
                    ref = v.ref

                    if part.Parent then
                        Attribute = part:GetAttribute("Health")

                        if Attribute == nil then
                            v4 = 1
                        elseif not (Attribute <= 0) then
                            v5 = part:GetAttribute("TotalHealth") or ref
                            v4 = if not v5 then
                                1
                            else
                                if not (v5 <= 0) then math.clamp(Attribute / v5, 0, 1) ^ 2 else 1
                        else
                            v4 = 0
                        end
                    else
                        v4 = 0
                    end

                    v3 = area * v4
                    v1 = v1 + v3
                    v2 = v2 + v3 * v.x
                    v6 = v6 + v3 * v.z
                end

                if v1 <= 0 then
                    return 0, v7.xRest, v7.zRest
                end

                return v1 / v7.area, v2 / v1, v6 / v1
            end
        end

        v1, v2 = self:_getSideHealth()

        return (not (a2.side ~= "left") and v1 or v2) ^ 2, a2.x, a2.z
    end

    local xRest = a2.xRest or a2.x
    local zRest = a2.zRest or a2.z

    return 0, xRest, zRest
end

function u18:_panelFlapK(a2) -- Line: 694
    local Attribute, part, ref, v1, v2
    local v3 = self._flappedShare or 0

    if v3 <= 0 then
        return 1
    end

    local flapParts = a2.flapParts or {}
    local v4 = #flapParts

    if v4 == 0 then
        return 0
    end

    local v5 = 0

    for i, v in ipairs(a2.flapParts) do
        part = v.part
        ref = v.ref

        if part.Parent then
            Attribute = part:GetAttribute("Health")

            if Attribute == nil then
                v1 = 1
            elseif not (Attribute <= 0) then
                v2 = part:GetAttribute("TotalHealth") or ref
                v1 = if not v2 then
                    1
                else
                    if not (v2 <= 0) then math.clamp(Attribute / v2, 0, 1) ^ 2 else 1
            else
                v1 = 0
            end
        else
            v1 = 0
        end

        v5 = v5 + v1
    end

    return v5 / v4 / v3
end

function u18._aileronAlive(a1, a2) -- Line: 704
    local Attribute
    local _ipairs = ipairs
    local ailParts = a2.ailParts or {}

    for i, v in _ipairs(ailParts) do
        Attribute = v:GetAttribute("Health")

        if v.Parent then
            if Attribute ~= nil and not (Attribute > 0) then
                continue
            end

            return true
        end
    end

    return false
end

function u18:_finMult() -- Line: 712; upvalues: areaHealth (val)
    return (areaHealth(self._finParts, self._finArea, 1))
end

function u18:_tailMult() -- Line: 713; upvalues: areaHealth (val)
    return (areaHealth(self._tailParts, self._tailArea, 0))
end

function u18:IsSideDestroyed(a2) -- Line: 714
    return self._destroyed[a2] == true
end

function u18:IsDestroyed() -- Line: 715
    return self._destroyed.left and self._destroyed.right
end

function u18:_sideKey(a2) -- Line: 716
    if self.model.CFrame:PointToObjectSpace(a2.Position).X < 0 then
        return "left"
    end

    return "right"
end

function u18.GetAileronHostAlive(a1, a2) -- Line: 718
    local _ailHost = a1._ailHost and a1._ailHost[a2]

    if not _ailHost then
        return 1
    end

    if not _ailHost.destroyed and not a1._destroyed[_ailHost.side] then
        return 1
    end

    return 0
end

function u18:_refreshSides() -- Line: 725
    local _ipairs_2, _panels, v1, v2
    local _ipairs = ipairs
    local v3 = self

    for i, v in _ipairs({"left", "right"}) do
        v1 = false
        v2 = false
        _ipairs_2 = ipairs
        _panels = v3._panels or {}

        for i2, i3 in _ipairs_2(_panels) do
            if i3.side == v then
                v1 = true

                if not i3.destroyed then
                    v2 = true
                end
            end
        end

        if v1 then
            v3._destroyed[v] = not v2
        end
    end
end

function u18:_pollPanelDestruction() -- Line: 739
    local Attribute, v1
    local v2 = false
    local _ipairs = ipairs
    local _panels = self._panels or {}
    local v3 = self

    for i, v in _ipairs(_panels) do
        if not v.part then
            v2 = true
        else
            Attribute = v.part:GetAttribute("Health")

            if Attribute == nil then
                v1 = not v.part.Parent
            else
                v1 = true

                if not (Attribute <= 0) then
                    v1 = not v.part.Parent
                end
            end

            v.destroyed = v1
        end
    end

    if v2 then
        local v4, v5 = v3:_getSideHealth()

        if not (v4 <= 0) then
            v3:_recoverSide("left")
        else
            v3:_destroySide("left")
        end

        if not (v5 <= 0) then
            v3:_recoverSide("right")
        else
            v3:_destroySide("right")
        end
    end

    v3:_refreshSides()
end

function u18:_destroySide(a2) -- Line: 757
    if self._destroyed[a2] then
        return false
    end

    self._destroyed[a2] = true
    local _ipairs = ipairs
    local _panels = self._panels or {}

    for i, v in _ipairs(_panels) do
        if v.side == a2 then
            v.destroyed = true
        end
    end

    return true
end

function u18:_recoverSide(a2) -- Line: 764
    if not self._destroyed[a2] then
        return
    end

    self._destroyed[a2] = false
    local _ipairs = ipairs
    local _panels = self._panels or {}

    for i, v in _ipairs(_panels) do
        if v.side == a2 and not v.part then
            v.destroyed = false
        end
    end
end

function u18:_getSideHealth() -- Line: 771
    local Attribute, v1
    local heliModules = self.heliModules and self.heliModules.Wings

    if not heliModules then
        return 1, 1
    end

    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = 0

    for k, v in pairs(heliModules) do
        v1 = v:GetAttribute("Health")
        Attribute = v:GetAttribute("TotalHealth")

        if v1 and Attribute and Attribute > 0 then
            if not (self.model.CFrame:PointToObjectSpace(v.Position).X < 0) then
                v4 = v4 + v1
                v5 = v5 + Attribute
            else
                v2 = v2 + v1
                v3 = v3 + Attribute
            end
        end
    end

    return v3 > 0 and v2 / v3 or 1, v5 > 0 and v4 / v5 or 1
end

function u18.GetAsymmetry(a1) -- Line: 788
    local v1, v2 = a1:_getSideHealth()
    return v2 - v1
end

function u18:_flushDamage(a2, a3) -- Line: 794
    local Attribute, v1, v2

    if self._shadow then
        return
    end

    local damageown = game.ReplicatedStorage:FindFirstChild("damageown")

    if not damageown then
        return
    end

    for k, v in pairs(a2) do
        v2 = v:GetAttribute("Health")
        Attribute = v:GetAttribute("TotalHealth")

        if v2 and Attribute and v2 > 0 then
            v1 = math.max(0, v2 - Attribute * a3)
            damageown:FireServer(v, v1)
        end
    end
end

function u18.ApplyOverstress(a1, a2, a3, a4, a5) -- Line: 805
    if a2 and a5 and not (a5 <= 0) then
        local heliModules = a1.heliModules and a1.heliModules.Wings

        if not heliModules then
            return
        end

        a1._nFilt = (a1._nFilt or 1) + (a2 - (a1._nFilt or 1)) * math.min(a5 * 4, 1)
        local _nFilt = a1._nFilt
        local v1 = 0

        if not a3 or not (a3 > 0) then
            if a4 and a4 < 0 and _nFilt < a4 * 1.1 then
                v1 = (a4 * 1.1 - _nFilt) / math.max(-a4 * 0.3999999999999999, 0.001)
            end
        elseif a3 * 1.1 < _nFilt then
            v1 = (_nFilt - a3 * 1.1) / math.max(a3 * 0.3999999999999999, 0.001)
        elseif a4 and a4 < 0 and _nFilt < a4 * 1.1 then
            v1 = (a4 * 1.1 - _nFilt) / math.max(-a4 * 0.3999999999999999, 0.001)
        end

        if v1 <= 0 then
            return
        end

        v1 = math.min(v1, 1.5)
        a1._osAccum = (a1._osAccum or 0) + v1 * 1.2 * v1 * a5
        a1._osTimer = (a1._osTimer or 0) + a5

        if 0.4 <= a1._osTimer or 0.2 <= a1._osAccum then
            a1:_flushDamage(heliModules, a1._osAccum)

            a1._osAccum = 0
            a1._osTimer = 0
        end
    end
end

function u18.ApplyOverspeed(a1, a2, a3) -- Line: 828
    if a2 and a3 and not (a3 <= 0) then
        a1._vFilt = (a1._vFilt or a2)
            + (a2 - (a1._vFilt or a2)) * math.min(a3 * 8, 1)
        local _vFilt = a1._vFilt

        if _vFilt <= 1 then
            a1._flutter = 0
            return 0
        end

        local v1 = math.clamp((_vFilt - 1) / 0.3500000000000001, 0, 1)
        a1._flutter = v1
        local heliModules = a1.heliModules and a1.heliModules.Wings

        if heliModules and not (_vFilt <= 1.05) then
            local v2 = math.min((_vFilt - 1.05) / 0.30000000000000004, 1.5)
            a1._fsAccum = (a1._fsAccum or 0) + v2 * 1.5 * v2 * a3
            a1._fsTimer = (a1._fsTimer or 0) + a3

            if 0.4 <= a1._fsTimer or 0.2 <= a1._fsAccum then
                a1:_flushDamage(heliModules, a1._fsAccum)

                a1._fsAccum = 0
                a1._fsTimer = 0
            end

            return v1
        end

        return v1
    end

    return 0
end

function u18:_tailAeroArea() -- Line: 849
    local TAIL_AREA = self.config.TAIL_AREA

    if type(TAIL_AREA) == "number" and TAIL_AREA > 0 and 0 < (self._tailArea or 0) then
        return TAIL_AREA
    end

    return self._tailArea or 0
end

function u18.GetTailArea(a1) -- Line: 854
    return a1:_tailAeroArea()
end

function u18:HasTailplane() -- Line: 855
    local v1 = false

    if 0 < (self._tailArea or 0) then
        v1 = self._tailStation ~= nil
    end

    return v1
end

function u18:_tailPower() -- Line: 858
    local config = self.config

    if config.TAIL_POWER then
        return config.TAIL_POWER
    end

    if self._tailPowerSolved then
        return self._tailPowerSolved
    end

    local v1 = self:_tailAeroArea()

    if v1 <= 0 then
        return 0
    end

    return self.liftPower * v1 / math.max(self.wingArea, 0.01)
end

function u18.GetNeutralPoint(a1, a2) -- Line: 867
    local liftPower = a1.liftPower

    if not (liftPower <= 0) and a1:HasTailplane() then
        local v1 = (a1:_tailPower()) * a1:_tailMult() * (1 - a1:_dEpsdAlpha())

        if v1 <= 0 then
            return a2
        end

        return (a2 * liftPower + a1._tailStation.Z * v1) / (liftPower + v1)
    end

    return a2
end

function u18.TailPowerForNeutralPoint(a1, a2, a3) -- Line: 876
    if not a1:HasTailplane() then
        return nil
    end

    local liftPower = a1.liftPower
    local Z = a1._tailStation.Z

    if not (liftPower <= 0) and not (Z <= a3) then
        local v1 = 1 - a1:_dEpsdAlpha()
        local v2 = liftPower * (a3 - a2) / (Z - a3) / v1

        if v2 == v2 and v2 ~= (1 / 0) then
            local v3 = (a1.config.TAIL_POWER_FLOOR or 1) * liftPower * a1:_tailAeroArea()
                / math.max(a1.wingArea, 0.01)

            if v2 < v3 then
                local v4 = v3 * v1
                a2 = (a3 * (liftPower + v4) - Z * v4) / liftPower
            end

            return v2, a2
        end

        return nil
    end

    return nil
end

function u18.GetTailVolume(a1, a2) -- Line: 892
    if not a1:HasTailplane() then
        return nil
    end

    local wingArea = a1.wingArea
    local WING_CHORD = a1.config.WING_CHORD
        or wingArea / math.max(a1.config.WING_SPAN or 1, 0.01)
    local v1 = math.abs(a1._tailStation.Z - (a2 or 0))

    if not (wingArea <= 0) and not (WING_CHORD <= 0) then
        return a1:_tailAeroArea() / wingArea * (v1 / WING_CHORD), v1
    end

    return nil
end

function u18:_vortexSemiSpan() -- Line: 903
    local WING_SPAN = self.config.WING_SPAN or 2 * (self._xTip or 0)
    return 3.141592653589793 * WING_SPAN / 8
end

function u18:_wingAcZ() -- Line: 904
    local _wingPartZ = self._wingPartZ or self._wingZ or 0
    return _wingPartZ - 0.25 * (self._chord or 1)
end

function u18:_horseshoeBracket(a2, a3, a4) -- Line: 907
    local v1 = self:_vortexSemiSpan()

    if v1 <= 0 then
        return 0
    end

    local v2 = math.cos(a4)
    local v3 = math.sin(a4)
    local v4 = a2 * v2 + a3 * v3
    local v5 = a3 * v2 - a2 * v3
    v3 = v4 * v4 + v5 * v5
    v2 = math.sqrt(v3 + v1 * v1)
    local v6 = v3 > 1e-06 and 2 * v1 * v4 / (v3 * v2) or 0

    return v6 + 2 * v1 / (v1 * v1 + v5 * v5) * (1 + v4 / v2)
end

function u18:_dEpsdAlpha() -- Line: 918
    local TAIL_DOWNWASH = self.config.TAIL_DOWNWASH

    if type(TAIL_DOWNWASH) == "number" then
        return TAIL_DOWNWASH
    end

    local _tailStation = self._tailStation
    local v1 = self:_vortexSemiSpan()

    if _tailStation and not (v1 <= 0) then
        local v2 = _tailStation.Z - self:_wingAcZ()
        local v3 = _tailStation.Y - (self._wingY or 0)

        return (self.liftSlope or 6.283185307179586) * (self.wingArea or 0)
            / (50.26548245743669 * v1)
            * self:_horseshoeBracket(v2, v3, 0)
    end

    return 0.35
end

function u18:_downwashAt(a2, a3, a4) -- Line: 927
    local v1 = self:_vortexSemiSpan()

    if a2 and not (v1 <= 0) then
        local v2 = a2.Z - self:_wingAcZ()
        local v3 = a2.Y - (self._wingY or 0)

        if v2 <= 0 then
            return 0
        end

        local v4 = (self.wingArea or 0) / (50.26548245743669 * v1)
        v1 = 1
        local TAIL_DOWNWASH = self.config.TAIL_DOWNWASH

        if type(TAIL_DOWNWASH) == "number" and self._tailStation then
            local _tailStation = self._tailStation
            local v5 = self:_horseshoeBracket(_tailStation.Z - self:_wingAcZ(), _tailStation.Y - (self._wingY or 0), 0)
            local v6 = (self.liftSlope or 6.283185307179586) * v4 * v5

            if v6 > 1e-06 then
                v1 = TAIL_DOWNWASH / v6
            end
        end

        return a4 * v4 * self:_horseshoeBracket(v2, v3, a3) * v1
    end

    return 0
end

function u18:_wakeQ(a2, a3, a4, a5, a6) -- Line: 945
    local v1 = self._chord or 1
    local Z = a2.Z
    local _wingPartZ = self._wingPartZ or self._wingZ or 0
    local v2 = Z - (_wingPartZ + 0.5 * v1)
    local v3 = a3 - a4

    if not (v2 <= 0) then
        local v4 = math.abs(v3)

        if not (v4 > 1.4) then
            v4 = math.cos(v3)
            local v5 = v2 / v4
            v3 = math.abs(a2.Y - ((self._wingY or 0) + v2 * (math.tan(v3))))
                * v4
            local v6 = math.max(a5 or 0, 0) * v1
            v4 = 0.5 * v1 * math.abs((math.sin(a3))) * (a6 or 0)
            v2 = math.sqrt(v4 * v4 + 0.32489999999999997 * v5 * v6)

            if v2 < 0.0001 then
                return 1, 0
            end

            v4 = v3 / v2

            if v4 >= 1 then
                return 1, 0
            end

            v3 = (1 - v4 ^ 1.5) ^ 2
            v4 = 1 - math.min(math.sqrt(v6 / v5) * 0.98, 1) * v3

            return v4 * v4, v3
        end
    end

    return 1, 0
end

function u18:_updateTailFade(a2, a3, a4, a5, a6, a7) -- Line: 966
    self._epsTail = 0
    self._tailFade = 1
    self._tailShield = 0
    self._finFade = 1
    local _tailStation = self._tailStation

    if _tailStation then
        local v1, v2, v3
        local v4 = self:_downwashAt(_tailStation, a2, a3 or 0)
        local _epsLag = self._epsLag

        if _epsLag == nil or not a6 or not (a6 > 0) then
            v3 = v4
        else
            v1 = (math.max(_tailStation.Z - self:_wingAcZ(), 0))
                / math.max(a7 or 0, 1)
            v3 = _epsLag
                + (v4 - _epsLag) * (1 - math.exp(-a6 / (math.max(v1, 0.001))))
        end

        self._epsLag = v3
        self._epsTail = v3
        v1, v2 = self:_wakeQ(_tailStation, a2, v3, a4, a5)
        self._tailFade = v1
        self._tailShield = v2
    end

    local _finStation = self._finStation

    if _finStation then
        self._finFade = self:_wakeQ(_finStation, a2, self:_downwashAt(_finStation, a2, a3 or 0), a4, a5)
    end

    return self._tailFade
end

function u18:_spoilerLiftMult() -- Line: 990
    return (math.clamp(1 - (self.config.SPOILER_LIFT_LOSS or 0.75) * (self._spoilers or 0) ^ (self.config.SPOILER_LIFT_EXP or 2), 0.05, 1))
end

function u18:_sectionCL(a2, a3, a4, a5, a6) -- Line: 996
    local v1, v2, v3, v4, v5, v6
    local config = self.config
    local _wingPolar = self._wingPolar
    local v7 = a5 or self._flaps or 0
    local v8 = config.PROFILES
        and config.PROFILES.LIFT_CURVE
            and v7 * (config.FLAPS_LIFT_BONUS or 0.45) * self:_flapK()
        or 0
    local v9 = a2
    local v10 = a2

    if not a6 then
        v3 = self._kW or 1
        v4 = self._fW or 1

        if v3 ~= 1 or v4 ~= 1 then
            v5 = math.abs(a2)

            if not (v5 >= 1.5707963267948966) then
                v5 = math.cos(a2)
                v6 = v5 * v5
                v5 = a2 - _wingPolar.a0
                v1 = _wingPolar.a0 + v5 * (1 + (v3 - 1) * v6)
                v2 = _wingPolar.a0 + v5 * (1 + (v3 / v4 - 1) * v6)
            else
                v1 = a2
                v2 = a2
            end
        else
            v1 = a2
            v2 = a2
        end

        v9 = v1
        v10 = v2
    end

    v1 = a3 or _wingPolar.sep(v10)
    v2 = a4

    if v2 == nil then
        v2 = v8 ~= 0
            and _wingPolar.sep(v10 + math.rad(v7 * (config.FLAPS_STALL_SHIFT or 4)))
            or v1
    end

    v3, v4, v5, v6 = _wingPolar.sectionAt(v9, a2, v1)
    v1 = (1 - v2) * v8

    return v3 + v1, v4 + v1, v5, v6
end

function u18:_latch(a2) -- Line: 1011
    local v1, v2
    local _wingPolar = self._wingPolar
    local v3 = self._kW or 1
    local v4 = self._fW or 1

    if v3 ~= 1 or v4 ~= 1 then
        local v5 = math.abs(a2)

        if not (v5 >= 1.5707963267948966) then
            v5 = math.cos(a2)
            local v6 = v5 * v5
            v5 = a2 - _wingPolar.a0
            v1 = _wingPolar.a0 + v5 * (1 + (v3 - 1) * v6)
            v2 = _wingPolar.a0 + v5 * (1 + (v3 / v4 - 1) * v6)
        else
            v2 = a2
        end
    else
        v2 = a2
    end

    v1 = math.abs((math.deg(v2)))
    v2 = (self._flaps or 0) * (self.config.FLAPS_STALL_SHIFT or 4)
    local v7 = self.stallAngle - v2
    v3 = self.stallRecoveryAngle - v2

    if not self._stalled then
        if v7 <= v1 then
            self._stalled = true
        end
    elseif v1 < v3 then
        self._stalled = false
    end

    self._stallRatio = v7 > 0 and v1 / v7 or 0
end

function u18:_wingCL(a2, a3, a4) -- Line: 1025
    local v1 = (self:_spoilerLiftMult())
        * (1 - (self.config.ICE_LIFT_LOSS or 0.3) * (self._ice or 0))
    self:_latch(a2)

    local v2, v3, v4, v5 = self:_sectionCL(a2, a3, a4, self._flaps or 0)

    return v2 * v1, v3 * v1, v4, v5
end

function u18:_lagSeparation(a2, a3, a4, a5) -- Line: 1033
    if a2 ~= nil and a4 and not (a4 <= 0) then
        local v1 = math.max(self._chord or 2, 0.1)
        local v2 = math.max(a5 or 0, 1)

        if a2 <= a3 then
            return (math.min(a3, a2 + v2 / (v1 * 1.5) * a4))
        end

        return (math.max(a3, a2 - v2 / (v1 * 15) * a4))
    end

    return a3
end

function u18._wagner(a1, a2, a3, a4) -- Line: 1041
    local wPrev = a2.wPrev
    a2.wPrev = a3

    if a4 and wPrev ~= nil then
        local v1 = (a3 - wPrev + 3.141592653589793) % 6.283185307179586 - 3.141592653589793

        if 0.35 < (math.abs(v1)) then
            a2.wX = 0
            a2.wY = 0

            return 0
        end

        a2.wX = (a2.wX or 0) * a4.e1 + 0.165 * v1 * a4.h1
        a2.wY = (a2.wY or 0) * a4.e2 + 0.335 * v1 * a4.h2

        return a2.wX + a2.wY
    end

    a2.wX = 0
    a2.wY = 0

    return 0
end

function u18:_stallVortex(a2, a3, a4, a5) -- Line: 1053
    if not a5 then
        a2.vCn = 0
        a2.vTau = 0
        a2.vCv = nil

        return 0
    end

    local v1 = self._wingPolar.attached(a3)
    local v2 = (a2.sep or 0) * v1
    local v3 = v2 - (a2.vCv or v2)
    a2.vCv = v2
    local v4 = a2.vTau or 0
    local v5 = math.abs((math.deg(a4)))
    v4 = if not (self:GetEffectiveStallAngle() <= v5) then 0 else v4 + a5.dsV
    a2.vTau = v4
    v5 = a2.vCn or 0

    if not (v4 > 0) or not (v4 <= 11) or not (0 < v3 * v2) then
        local evFast = if v4 > 11 then
            a5.evFast or a5.ev
        else
            v4 <= 0 and a5.evFast or a5.ev
        v5 = v5 * evFast
    else
        v5 = v5 * a5.ev + v3 * a5.evh
    end

    v4 = math.abs(v1)
    v5 = math.clamp(v5, -v4, v4)
    a2.vCn = v5

    return v5
end

function u18:_applySpanInduced(a2) -- Line: 1075
    local _spanK = self._spanK
    local _panels = self._panels

    if _spanK and #_spanK == #_panels then
        local _ind, v1, v2
        local v3 = 0
        local v4 = 0

        for i, v in ipairs(_panels) do
            v1 = 0
            v2 = #_panels

            for i2 = 1, v2 do
                v1 = v1 + _spanK[i][i2] * (a2[i2] or 0)
            end

            self._ind[i] = v1
            v2 = (v.w or 0) * (v.multNow or 1)
            v3 = v3 + v2 * v1
            v4 = v4 + v2
        end

        v3 = v4 > 0 and v3 / v4 or 0

        for i3, j in ipairs(_panels) do
            v2 = _ind[i3] - v3
            j.dInd = math.clamp(v2, -0.1, 0.1)
        end

        return
    end

    for i4, k in ipairs(_panels) do
        k.dInd = 0
    end
end

function u18:GetCLMax(a2, a3) -- Line: 1094
    local v1, v2, v3
    local v4 = math.clamp(a2 or self._flaps or 0, 0, 1)
    local v5 = self._clMaxBy[v4]

    if v5 then
        v2, v1 = a3, self
    else
        local v6
        v5 = (-1 / 0)
        v3 = (self.stallAngle or 16) + 2
        v1 = self

        for i = 0, v3, 0.25 do
            v6 = v1:_sectionCL(math.rad(i), nil, nil, v4, true)

            if v5 < v6 then
                v5 = v6
            end
        end

        if v4 == v4 then
            if 64 <= v1._clMaxN then
                table.clear(v1._clMaxBy)

                v1._clMaxN = 0
            end

            v1._clMaxBy[v4] = v5
            v1._clMaxN = v1._clMaxN + 1
        end
    end

    v3 = if not v2 then v1:_spoilerLiftMult() else 1
    local v7 = v5 * (v1._fW or 1) * v3

    return v7
        * (if not v2 then 1 - (v1.config.ICE_LIFT_LOSS or 0.3) * (v1._ice or 0) else 1)
end

function u18.GetStallSpeed(a1, a2, a3, a4, a5, a6, a7) -- Line: 1114
    local CLMax = a1:GetCLMax(a6, a7)
    local v1 = (a1.liftPower or 0) * (a4 or 1)

    if not (CLMax <= 0) and not (v1 <= 0) and a2 and not (a2 <= 0) then
        local v2 = math.max(a5 or 1, 0.01) * a2
        return (math.sqrt(v2 * (a3 or workspace.Gravity) / (CLMax * v1)))
            / a1.studsPerMeter
    end

    return nil
end

function u18:_groundEffectDragMult(a2) -- Line: 1123
    local WING_SPAN = self.config.WING_SPAN

    if WING_SPAN and not (WING_SPAN <= 0) and a2 then
        local v1 = (math.max(a2, WING_SPAN * 0.02) * 16 / WING_SPAN) ^ 2
        return v1 / (1 + v1)
    end

    return 1
end

function u18:_groundEffectMult(a2) -- Line: 1131
    local WING_SPAN = self.config.WING_SPAN

    if WING_SPAN and WING_SPAN > 0 and a2 then
        return 1 + self.groundEffectBonus * (1 - self:_groundEffectDragMult(a2))
    end

    if self.groundEffectHeight <= a2 then
        return 1
    end

    local v1 = a2 / self.groundEffectHeight

    return 1 + self.groundEffectBonus * (1 - v1 * v1)
end

function u18:_parasiteDrag(a2, a3) -- Line: 1142; upvalues: sample (val), AeroLaws (val)
    local config = self.config
    local studsPerMeter = self.studsPerMeter
    self._spoilerDragShare = 0

    if a2.Magnitude < 0.5 then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = sample(config.PROFILES and config.PROFILES.DRAG_CURVE, a2.Magnitude / studsPerMeter, "speed", "mult", 1)
    local v2 = a2.Magnitude * a2.Magnitude
    local v3 = self.parasiteDragBase * v2 * self.wingArea * a3 * v1
    v1 = AeroLaws.reynolds(1.225 * (a3 or 1), a2.Magnitude / studsPerMeter, self._chordM or 1, self._airTK or 288.15)
    self._re = v1
    local v4 = math.clamp((AeroLaws.skinFriction(v1, self._mach or 0)) / (self._cfRef or 0.003), 0.5, 2)
    self._cfRatio = v4
    v1 = type(config.SPOILER_CD) == "number"
        and not (type(config.WING_CD0) ~= "number")
            and 0 < config.WING_CD0 and config.SPOILER_CD / config.WING_CD0
        or config.SPOILER_DRAG or 2
    local v5 = (self._spoilers or 0) * v1
    v1 = (self._flaps or 0) * (config.FLAPS_DRAG or 1.2) * self:_flapK()
    local v6 = v4 + v1 + v5 + (self._ice or 0) * (config.ICE_DRAG or 0.9)
        + (self._airbrake or 0) * (config.AIRBRAKE_DRAG or 1.6)
    v3 = v3 * v6
    self._spoilerDragShare = v5 / v6
    v5 = 1 - 0.25 * (1 - (self._gearDeploy or 1))
    v3 = v3 * v5
    self._gearDragShare = 0.25 * (self._gearDeploy or 1) / math.max(v5, 1e-06)
    self._profileDragShare = (v4 + v1) / v6 * (0.75 / math.max(v5, 1e-06))
    v6 = AeroLaws.waveDragCD(self._law, self._mach or 0, self._clWing or 0)
    self._waveCD = v6

    if v6 > 0 then
        v5 = v3
        v3 = v3 + v6 * (self.liftPower or 0) * a3 * v2
        v1 = v3 > 0 and v5 / v3 or 1
        self._spoilerDragShare = self._spoilerDragShare * v1
        self._gearDragShare = self._gearDragShare * v1
        self._profileDragShare = self._profileDragShare * v1 + (1 - v1)
    end

    return -a2.Unit * v3
end

function u18:_clearPanelLift() -- Line: 1181
    self._panelLiftL = Vector3.new(0, 0, 0)
    self._panelLiftR = Vector3.new(0, 0, 0)
    self._liftCX = 0
    self._liftDZ = 0
    local _ipairs = ipairs
    local _panels = self._panels or {}

    for i, v in _ipairs(_panels) do
        v.lift = Vector3.new(0, 0, 0)
        v.liftVec = Vector3.new(0, 0, 0)
        v.dragVec = Vector3.new(0, 0, 0)
        v.damageDrag = Vector3.new(0, 0, 0)
        v.plateVec = Vector3.new(0, 0, 0)
        v.sep = 0
        v.alphaEff = 0
        v.sepF = 0
        v.cdPlate = 0
        v.cnPlate = 0
        v.dInd = 0
        v.wPrev = nil
        v.wX = 0
        v.wY = 0
        v.vCn = 0
        v.vTau = 0
        v.vCv = nil
        v.flow = nil
    end

    self._finLift = Vector3.new(0, 0, 0)
    self._finDrag = Vector3.new(0, 0, 0)
    self._tailLift = Vector3.new(0, 0, 0)
    self._tailDrag = Vector3.new(0, 0, 0)
    self._parasiteBody = Vector3.new(0, 0, 0)
    self._ailSep = 0
    self._tailAlpha = 0
    self._finBeta = 0
    self._finSep = 0
    self._tailSep = 0
    self._wingSep = 0
    self._cpShift = 0
    self._finFade = 1
    self._epsTail = 0
    self._epsLag = nil
    self._clWing = 0
    self._rateYawMoment = 0
end

function u18:CalculateResultant(a2, a3, a4, a5, a6, a7)
    -- Line: 1197
    -- upvalues: liftForce (val), u26 (val), surfaceForce (val)
    local config = self.config
    local studsPerMeter = self.studsPerMeter
    local v1 = self:IsDestroyed()

    if not v1 then
        local v2 = a2.Magnitude / studsPerMeter

        if not (v2 < (config.MIN_AERO_SPEED or 2.2)) then
            local Magnitude_2, aBase, cl, cl0, clc0, hasAileron, sep, sepF, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32,
                v33, v34, v35, v36, v37, xLNow, x_3, zLNow
            v1 = a3:VectorToObjectSpace(a2)
            v2 = math.atan2(-v1.Y, -v1.Z)
            local v38 = math.atan2(v1.X, -v1.Z)
            local v39 = self:_groundEffectMult(a5)
            local v40 = 0 < self.groundEffectBonus and (v39 - 1) / self.groundEffectBonus or 0
            local v41 = (config.GROUND_EFFECT_ANNUNCIATE or 0.05) <= v40

            self:_pollPanelDestruction()

            v40 = self.liftPower * v39 * a4
            local _kInd = self._kInd
                or self.inducedDragFactor / (3.141592653589793 * (config.WING_ASPECT_RATIO or 6))
            v39 = _kInd * self.liftPower * a4 * (self._idMachMult or 1)
                * self:_groundEffectDragMult(a5)
            local AssemblyAngularVelocity = self.model.AssemblyAngularVelocity
            local v42 = 0.0001 < AssemblyAngularVelocity.Magnitude
                and a3:VectorToObjectSpace(AssemblyAngularVelocity)
                or nil
            local Z_3 = 0
            local Y = 0

            if v42 then
                Z_3 = v42.Z
                Y = v42.Y
            end

            local v43 = self._gustSplit or 0
            local v44 = math.max(self:GetSpanStation(), 0.001)
            local v45 = self.incidence or 0
            local v46 = v2 + v45
            local v47 = self._flaps or 0
            local v48 = (self._aileron or 0) * (config.AIL_ALPHA_MAX or 0.05)
            local v49 = config.PROFILES
                and config.PROFILES.LIFT_CURVE
                    and v47 * (config.FLAPS_LIFT_BONUS or 0.45) * self:_flapK()
                or 0
            local _wingPolar = self._wingPolar
            local v50 = math.rad(v47 * (config.FLAPS_STALL_SHIFT or 4))
            local v51 = self._kW or 1
            local v52 = self._fW or 1
            local _panels = self._panels
            local _clGuess = self._clGuess

            for i, v in ipairs(_panels) do
                x_3 = v.x
                v8 = v1 + Vector3.new(0, Z_3 * x_3, -Y * x_3)
                v.flow = v8
                v11 = (math.atan2(-v8.Y, -v8.Z) + v45 - v46 + 3.141592653589793)
                    % 6.283185307179586
                    - 3.141592653589793
                    + v43 * (-x_3 / v44)
                v.dAlpha = v11 + (v.twist or 0)
                v.aBase = v46 + v.dAlpha
                v10, v11, v12 = self:_panelMult(v)
                v.multNow = v10
                v.xLNow = v11
                v.zLNow = v12
                cl = _wingPolar.cl
                aBase = v.aBase

                if v51 ~= 1 or v52 ~= 1 then
                    v14 = math.abs(aBase)

                    if not (v14 >= 1.5707963267948966) then
                        v9 = math.cos(aBase)
                        v8 = v9 * v9
                        v9 = aBase - _wingPolar.a0
                        v12 = _wingPolar.a0 + v9 * (1 + (v51 - 1) * v8)
                        v14 = _wingPolar.a0 + v9 * (1 + (v51 / v52 - 1) * v8)
                    else
                        v12 = aBase
                    end
                else
                    v12 = aBase
                end

                v11 = cl(v12)
                _clGuess[i] = v11 * v.multNow
            end

            local _wg = nil

            if a7 and a7 > 0 then
                v44 = v1.Magnitude * a7 / (math.max(self._chord or 2, 0.1) * 0.5)
                v43 = self._mach or 0
                local v53 = v44 * math.clamp(math.abs(1 - v43 * v43), 0.2, 3)
                _wg = self._wg
                _wg.dsV = v44
                v5 = math.exp(-0.0455 * v53)
                v6 = math.exp(-0.02275 * v53)
                _wg.e1 = v5
                _wg.h1 = v6
                v5 = math.exp(-0.3 * v53)
                v6 = math.exp(-0.15 * v53)
                _wg.e2 = v5
                _wg.h2 = v6
                v5 = math.exp(-v44 / 6)
                v6 = math.exp(-0.5 * v44 / 6)
                v7 = math.exp(-2 * v44 / 6)
                _wg.ev = v5
                _wg.evh = v6
                _wg.evFast = v7
            end

            self:_applySpanInduced(_clGuess)

            v5 = 0
            v6 = 0
            v7 = 0

            for i2, i3 in ipairs(_panels) do
                v3 = i3.aBase + (i3.dInd or 0)
                hasAileron = i3.hasAileron and self:_aileronAlive(i3)
                v12 = if not hasAileron then 0 else i3.x < 0 and -v48 or v48 or 0
                i3.ail = v12
                i3.alphaEff = v3 + i3.ail
                i3.stallDeg = self:GetEffectiveStallAngle()
                v45 = self:_wagner(i3, v3, _wg)
                v12 = i3.alphaEff - v45
                v13 = v3 - v45
                i3.alphaCirc = v12

                if v51 ~= 1 then
                    if not (1.5707963267948966 <= (math.abs(v12))) then
                        v3 = math.cos(v12)
                        v45 = v3 * v3
                        v3 = v12 - _wingPolar.a0
                        v14 = _wingPolar.a0 + v3 * (1 + (v51 - 1) * v45)
                        v15 = _wingPolar.a0 + v3 * (1 + (v51 / v52 - 1) * v45)
                    else
                        v14 = v12
                        v15 = v12
                    end
                elseif v52 == 1 then
                    v14 = v12
                    v15 = v12
                elseif not (1.5707963267948966 <= (math.abs(v12))) then
                    v3 = math.cos(v12)
                    v45 = v3 * v3
                    v3 = v12 - _wingPolar.a0
                    v14 = _wingPolar.a0 + v3 * (1 + (v51 - 1) * v45)
                    v15 = _wingPolar.a0 + v3 * (1 + (v51 / v52 - 1) * v45)
                else
                    v14 = v12
                    v15 = v12
                end

                Magnitude_2 = i3.flow.Magnitude
                sep = i3.sep
                v20 = _wingPolar.sep(v15)
                i3.sep = self:_lagSeparation(sep, v20, a7, Magnitude_2)
                sepF = i3.sepF
                v20 = _wingPolar.sep(v15 + v50)
                i3.sepF = self:_lagSeparation(sepF, v20, a7, Magnitude_2)
                v16 = 0

                if v49 > 0 then
                    v16 = (self:_panelFlapK(i3) - 1) * (1 - i3.sepF) * v49
                end

                v17, v18, v19, v20 = self:_wingCL(v13, i3.sep, i3.sepF)
                v21 = v17 + v16
                v22 = v18 + v16
                i3.cl0 = v21
                i3.clc0 = v22

                if i3.ail ~= 0 then
                    v21, v22, v23, v24 = self:_wingCL(v12, i3.sep, i3.sepF)
                    v25 = v21 + v16
                    v26 = v22 + v16
                    i3.cl = v25
                    i3.clc = v26
                    i3.cdPlate = v23
                    i3.cnPlate = v24
                else
                    cl0 = i3.cl0
                    clc0 = i3.clc0
                    i3.cl = cl0
                    i3.clc = clc0
                    i3.cdPlate = v19
                    i3.cnPlate = v20
                end

                v20 = self:_stallVortex(i3, v14, v15, _wg)

                if v20 ~= 0 then
                    v21 = math.cos(v12)
                    v22 = math.sin(v12)
                    v23 = i3.cl + v20 * v21
                    v24 = i3.cl0 + v20 * v21
                    i3.cl = v23
                    i3.cl0 = v24
                    i3.cdPlate = (i3.cdPlate or 0) + v20 * v22
                end

                if hasAileron then
                    v5 = v5 + (i3.sep or 0)
                    v6 = v6 + 1
                end

                if 0 < (i3.multNow or 0) then
                    v7 = math.max(v7, i3.sep or 0)
                end
            end

            self._ailSep = v6 > 0 and v5 / v6 or 0
            self._maxSep = v7

            self:_latch(v46)

            if a2.Magnitude / studsPerMeter < (config.STALL_MIN_AIRSPEED or 8) then
                self._stalled = false
                self._stallRatio = 0
            end

            local v54 = Vector3.new(0, 0, 0)
            v8 = Vector3.new(0, 0, 0)
            v9 = Vector3.new(0, 0, 0)
            v10 = 0
            v11 = 0
            v12 = 0
            v13 = 0
            v14 = 0
            v15 = 0
            v16 = 0
            v17 = 0
            v7 = 0.001 < -v1.Z and 1 / -v1.Z or 0
            v6 = self._chord or 1
            v18 = 1
            local x_2 = 0
            v20 = 0
            v21 = 0
            v22 = 0
            v23 = 0
            v24 = 0

            for i4, j in ipairs(_panels) do
                v29 = j.multNow or 0
                xLNow = j.xLNow or j.x
                zLNow = j.zLNow or j.z

                if v29 > 0 then
                    v20 = math.max(v20, (math.abs(j.x)) + (j.halfWidth or 0))
                end

                if v29 < v18 then
                    v18 = v29
                    x_2 = j.x
                end

                v5 = if not (j.x < 0) then 1 else -1
                v4 = Vector3.new(math.cos(j.dihedral), v5 * math.sin(j.dihedral), 0)
                v32 = v40 * j.w * v29
                v33 = v39 * j.w * v29

                if self._suctionByLift then
                    v33 = v33 * self:_suctionScale(j.clc)
                end

                v52 = j.flow or v1
                v34, v35, v36 = liftForce(v52, j.cl, v4, v32, v33, j.clc)
                v12 = v12 + -xLNow * v35.Y * (v52.Y - v1.Y) * v7
                v51 = v52.Magnitude * v52.Magnitude
                v50 = 0.001 < v52.Magnitude
                    and -v52.Unit * (v51 * (j.cdPlate or 0) * v32)
                    or Vector3.new(0, 0, 0)
                v34 = v34 + v50
                j.liftVec = v35
                j.dragVec = v36
                j.plateVec = v50
                v36 = not (j.ail ~= 0) and v34
                    or liftForce(v52, j.cl0, v4, v32, v33, j.clc0) + v50
                j.lift = v34
                v16 = v16
                    + v32 * v51 * (j.cnPlate or 0)
                        * (0.5
                            - 0.175
                                * (1
                                    - math.min(math.abs(j.alphaEff or 0), 1.5707963267948966)
                                        * 2
                                        / 3.141592653589793)
                            - 0.25)
                        * v6
                v16 = v16
                    + v32 * v51 * (j.vCn or 0)
                        * ((1
                            - math.cos(3.141592653589793 * (math.clamp((j.vTau or 0) / 11, 0, 1))))
                            * 0.2
                            + 0.25
                            - 0.25)
                        * v6
                v17 = v17 + v34.Y
                v54 = v54 + v34

                if not (v5 < 0) then
                    v9 = v9 + v34
                else
                    v8 = v8 + v34
                end

                v10 = v10 + xLNow * v36.Y
                v11 = v11 + -xLNow * v34.Z
                v13 = v13 + v36.Y
                v14 = v14 + math.abs(v36.Y)
                v15 = v15 + zLNow * v36.Y
                j.damageDrag = Vector3.new(0, 0, 0)

                if v29 > 0 and v29 < 1 and 0.001 < v52.Magnitude then
                    v36 = -v52.Unit
                        * (v52.Magnitude ^ 2 * 0.08 * (1 - v29) * v40 * j.w)
                    v54 = v54 + v36
                    v11 = v11 + -xLNow * v36.Z
                    j.damageDrag = v36
                end

                v34 = (j.w or 0) * (j.multNow or 0)
                v21 = v21 + v34 * (j.cl or 0)
                v22 = v22 + v34 * (j.cdPlate or 0)
                v23 = v23 + v34 * (j.sep or 0)
                v24 = v24 + v34
            end

            self._rollMoment = v10
            self._minPanelMult = v18
            self._minPanelX = x_2
            v25 = 1e-06 < (math.abs(v17)) and math.clamp(v16 / v17, 0, 0.25 * v6) or 0
            self._cpShift = v25
            v25 = math.abs(v13)

            if not (v14 * 0.05 < v25) or not (1e-06 < (math.abs(v13))) then
                self._liftCX = 0
                self._liftDZ = 0
            else
                local _xTip = v20 > 0 and v20 or self._xTip or (1 / 0)
                self._liftCX = math.clamp(v10 / v13, -_xTip, _xTip)
                self._liftDZ = (math.clamp(v15 / v13, self._zLo or (-1 / 0), self._zHi or (1 / 0)))
                    - (self._zRef or 0)
            end

            v20 = config.SPIN_DRAG_YAW_GAIN or 1
            v25 = v11 * v20
            v26 = v12 * v20
            self._yawMoment = v25
            self._rateYawMoment = v26

            if (self:IsSideDestroyed("left")) ~= self:IsSideDestroyed("right") then
                self._rollMoment = self._rollMoment * (config.WING_LOSS_ROLL_BOOST or 1)
            end

            self._panelLiftL = v8
            self._panelLiftR = v9
            v20 = v24 > 0 and v23 / v24 or 0
            v23 = (not (type(config.WING_CD0) ~= "number") and config.WING_CD0 or 0.01)
                + (v24 > 0 and v22 / v24 or 0)
            self._wingSep = v20
            self._clWing = v24 > 0 and v21 / v24 or 0

            self:_updateTailFade(v2, v21, v23, v20, a7, v1.Magnitude)

            local inducedDragFactor = self.inducedDragFactor
            v25 = Vector3.new(0, 0, 0)
            v26 = Vector3.new(0, 0, 0)
            self._finLift = Vector3.new(0, 0, 0)
            self._finDrag = Vector3.new(0, 0, 0)
            self._tailLift = Vector3.new(0, 0, 0)
            self._tailDrag = Vector3.new(0, 0, 0)

            if 0 < self.rudderPower then
                local v55
                v23 = v1

                if self._finArm and v42 then
                    v23 = v23 + v42:Cross(self._finArm)
                end

                if self._finWindDelta then
                    v23 = v23 + a3:VectorToObjectSpace(self._finWindDelta)
                end

                v22 = v38 * (1 - (config.FIN_SIDEWASH or 0.15))
                    + (math.atan2(v23.X, -v23.Z) - v38)
                self._finBeta = v22
                v21 = (self:_finMult()) * (self._finFade or 1)

                if u26 then
                    v20 = workspace:GetAttribute("TestFinScale")

                    if type(v20) == "number" then
                        v21 = v21 * v20
                    end
                end

                local _finPolar = self._finPolar
                v30 = self._kF or 1
                v31 = self._fF or 1
                v33 = self.rudderPower * v21 * a4
                v37 = inducedDragFactor / (3.141592653589793 * (config.RUDDER_ASPECT_RATIO or 3))
                v27, v55, v28, v29 = surfaceForce(_finPolar, v23, v22, v30, v31, Vector3.new(0, 1, 0), v33, v37 * self.rudderPower * v21 * a4)
                self._finLift = v55
                self._finDrag = v28
                self._finSep = v29
                v25 = v27
            end

            if self:HasTailplane() then
                v18 = v1

                if self._tailArm and v42 then
                    v18 = v18 + v42:Cross(self._tailArm)
                end

                if self._tailWindDelta then
                    v18 = v18 + a3:VectorToObjectSpace(self._tailWindDelta)
                end

                v27 = math.atan2(-v18.Y, -v18.Z)
                v17 = v2 - (self._epsTail or 0) + (v27 - v2)
                    + math.rad(config.TAIL_INCIDENCE or 0)
                self._tailAlpha = v17
                v28 = (self:_tailMult()) * self:GetTailFade()
                v29 = self:_tailPower()
                local _tailPolar = self._tailPolar
                v34 = self._kT or 1
                v35 = self._fT or 1
                v37 = v29 * v28 * a4
                v30, v31, v32, v33 = surfaceForce(_tailPolar, v18, v17, v34, v35, Vector3.new(1, 0, 0), v37, inducedDragFactor / (3.141592653589793 * (config.TAIL_ASPECT_RATIO or 4)) * v29 * v28 * a4)
                self._tailLift = v31
                self._tailDrag = v32
                self._tailSep = v33
                v26 = v30
            end

            v24 = a3:VectorToWorldSpace(v54 + v25 + v26)
            v16 = self:_parasiteDrag(a2, a4)
            self._parasiteBody = a3:VectorToObjectSpace(v16)

            return v24 + v16, v41, v54, v25, v26
        end
    end

    if not v1 then
        self._stalled = false
    end

    self._tailFade = 1
    self._rollMoment = 0
    self._yawMoment = 0

    self:_clearPanelLift()

    return Vector3.new(0, 0, 0), false, Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
end

local function profiled(...) -- Line: 1411
    debug.profileend()
    return ...
end

function u18.CalculateLift(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 1417; upvalues: profiled (val)
    debug.profilebegin("Plane.Wing")
    return profiled(a1:CalculateResultant(a3:VectorToWorldSpace(a2), a3, a6, a7, nil, a8))
end

function u18:IsStallWarning() -- Line: 1426
    local v1 = self.config.STALL_WARN_FRACTION or 0.8
    local v2 = not self._wow and self._stallRatio or 0

    if self._stalled then
        self._stallWarn = true
    elseif not self._stallWarn then
        self._stallWarn = v1 <= v2
    else
        self._stallWarn = v1 - (self.config.STALL_WARN_RELEASE or 0.05) <= v2
    end

    return self._stallWarn
end

function u18.UpdateStallWarning(a1, a2, a3) -- Line: 1440; upvalues: u32 (val), u37 (val)
    local v1
    a1._wow = a3 == true

    if not a1:IsStallWarning() then
        if a1.stallWarning then
            a1.stallWarning.Parent:Destroy()

            a1.stallWarning = nil
        end

        a1.stallFlashTime = 0

        return
    end

    a1.stallFlashTime = a1.stallFlashTime + a2

    if a1._shadow then
        return
    end

    if not a1.stallWarning then
        local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
        local StallWarning = PlayerGui:FindFirstChild("StallWarning")

        if StallWarning then
            StallWarning:Destroy()
        end

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "StallWarning"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.Parent = PlayerGui
        local v2 = Instance.new("TextLabel")
        v1 = UDim2.new(0, 200, 0, 50)
        local v3 = UDim2.new(0.5, -100, 0.3, 0)
        v2.Size = v1
        v2.Position = v3
        v2.BackgroundTransparency = 1
        v2.Text = "STALL"
        v2.TextColor3 = u32
        local GothamBold = Enum.Font.GothamBold
        v2.TextSize = 36
        v2.Font = GothamBold
        v2.TextStrokeTransparency = 0.5
        v2.Parent = ScreenGui
        a1.stallWarning = v2
    end

    local _stalled = a1._stalled
    v1 = _stalled and u32 or u37
    a1.stallWarning.TextColor3 = v1
    a1.stallWarning.Visible = math.floor(a1.stallFlashTime * (if not _stalled then 2 else 4)) % 2
        == 0
end

return u18