-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Wings
-- Decompile time: 248.47 ms

local u0 = {}
local Fuselage = require(script.Parent:WaitForChild("Fuselage"))
u0.__index = u0

local function sampleLiftCurve(a1, a2) -- Line: 11
    if a1 and not (#a1 < 2) then
        local v1, v2, v3

        if a2 <= a1[1].aoa then
            return a1[1].cl
        end

        if a1[#a1].aoa <= a2 then
            return a1[#a1].cl
        end

        local v4 = #a1 - 1
        local v5, v6 = a1, a2

        for i = 1, v4 do
            v1 = v5[i]
            v2 = v5[i + 1]

            if v1.aoa <= v6 and v6 <= v2.aoa then
                v3 = (v6 - v1.aoa) / (v2.aoa - v1.aoa)
                return v1.cl + (v2.cl - v1.cl) * v3
            end
        end

        return 0
    end

    return 0
end

local function sampleSpeedCurve(a1, a2) -- Line: 34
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

local AeroLaws = require(script.Parent:WaitForChild("AeroLaws"))

function u0.new(a1, a2, a3) -- Line: 81; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.liftPower = a2.LIFT_POWER
    v1.rudderPower = a2.RUDDER_POWER or 0
    v1.inducedDragFactor = a2.WING_INDUCED_DRAG_FACTOR
    v1.parasiteDragBase = a2.WING_PARASITE_DRAG
    v1.wingArea = a2.WING_AREA
    v1.groundEffectHeight = a2.WING_GROUND_EFFECT_HEIGHT
    v1.groundEffectBonus = a2.WING_GROUND_EFFECT_BONUS
    v1.stallAngle = a2.STALL_ANGLE
    v1.stallRecoveryAngle = a2.STALL_RECOVERY_ANGLE
    v1.studsPerMeter = a2.STUDS_PER_METER or 3.57
    v1.mpsToKnots = a2.METERS_PER_SECOND_TO_KNOTS or 1.94384
    v1._destroyed = {left = false, right = false}
    v1._flaps = 0
    v1._stalled = false
    v1._stallDepth = 0
    v1._rollMoment = 0
    v1._gustSplit = 0
    local WING_CHORD = a2.WING_CHORD

    if not WING_CHORD then
        local v2 = a2.WING_AREA or 200
        local WING_SPAN = a2.WING_SPAN
            or math.sqrt((a2.WING_ASPECT_RATIO or 6) * (a2.WING_AREA or 200))
        WING_CHORD = v2 / math.max(WING_SPAN, 0.01)
    end

    v1._cRef = WING_CHORD
    v1:_deriveStallFromCurve()
    v1:_deriveLiftSlope()
    v1:_buildPolars()
    v1:_measureDihedral()
    v1:_buildPanels()
    v1:_buildFin()
    v1:_buildTailplane()
    v1:_buildAeroLaws()

    v1.stallWarning = nil
    v1.stallFlashTime = 0

    v1:_setupTouchDetection()

    return v1
end

function u0:_deriveLiftSlope() -- Line: 168; upvalues: sampleLiftCurve (val)
    local v1, v2
    local PROFILES = self.config.PROFILES and self.config.PROFILES.LIFT_CURVE

    if not PROFILES then
        v1 = 0
        v2 = 0.20791169081775934
    else
        v1 = sampleLiftCurve(PROFILES, 0)
        v2 = sampleLiftCurve(PROFILES, 6)
    end

    local v3 = (v2 - v1) / 0.10471975511965978
    self.liftSlope = v3 > 0.5 and v3 or 6.283185307179586
end

function u0:_deriveStallFromCurve() -- Line: 184
    local PROFILES = self.config.PROFILES and self.config.PROFILES.LIFT_CURVE
    local v1 = self.config.STALL_HYSTERESIS or 4

    if PROFILES and #PROFILES >= 2 then
        local aoa = nil
        local cl = (-1 / 0)

        for i, v in ipairs(PROFILES) do
            if v.aoa and v.cl and 0 < v.aoa and cl < v.cl then
                cl = v.cl
                aoa = v.aoa
            end
        end

        if aoa then
            local STALL_ANGLE = self.config.STALL_ANGLE

            if STALL_ANGLE and 1 < (math.abs(STALL_ANGLE - aoa)) then
                warn(("[PlaneHi] STALL_ANGLE %.1f disagrees with the lift curve, which peaks at %.1f (CL %.2f). Using the curve -- the curve IS the aerodynamics."):format(STALL_ANGLE, aoa, cl))
            end

            self.stallAngle = aoa
            self.stallRecoveryAngle = aoa - v1

            return
        end
    end

    self.stallAngle = self.config.STALL_ANGLE or 16
    self.stallRecoveryAngle = math.min(self.config.STALL_RECOVERY_ANGLE or self.stallAngle - v1, self.stallAngle - v1)
end

function u0:_measureDihedral() -- Line: 234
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

    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = self

    for k, v in pairs(heliModules) do
        X = v6.model.CFrame:PointToObjectSpace(v.Position).X
        v1 = math.abs(X)

        if v1 > 0.1 then
            v1 = v6.model.CFrame:VectorToObjectSpace(v.CFrame.RightVector)

            if X >= 0 ~= (0 <= v1.X) then
                v1 = -v1
            end

            v2 = v2 + math.asin((math.clamp(v1.Y, -1, 1)))
            v3 = v3 + 1
            v4 = v4
                + math.asin((math.clamp((v6.model.CFrame:VectorToObjectSpace(-v.CFrame.LookVector)).Y, -1, 1)))
            v5 = v5 + 1
        end
    end

    if v3 > 0 then
        v6.dihedral = v2 / v3
    end

    v6._incMeasured = v5 > 0 and v4 / v5 or 0
    local _incMeasured = config.WING_INCIDENCE_DEG and math.rad(config.WING_INCIDENCE_DEG)
        or v6._incMeasured
    v6.incidence = _incMeasured
end

function u0.GetIncidence(a1) -- Line: 284
    return a1.incidence or 0
end

function u0.GetDihedral(a1) -- Line: 288
    return a1.dihedral or 0
end

function u0.GetRollMoment(a1) -- Line: 294
    return a1._rollMoment or 0
end

function u0.GetMinPanelMult(a1) -- Line: 306
    return a1._minPanelMult or 1, a1._minPanelX or 0
end

function u0.GetLiftCentroid(a1) -- Line: 318
    return a1._liftCX or 0, a1._liftDZ or 0
end

function u0.GetDragYawMoment(a1) -- Line: 325
    return a1._yawMoment or 0
end

function u0.GetPanelLift(a1) -- Line: 332
    return a1._panelLiftL or Vector3.new(0, 0, 0), a1._panelLiftR or Vector3.new(0, 0, 0)
end

local function planformArea(a1) -- Line: 361
    local Size = a1.Size
    return (math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z))
end

local function droopTravelDeg(a1) -- Line: 374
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

local function followsFlapLever(a1) -- Line: 391
    local Attribute = a1:GetAttribute("Steps")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = Attribute:match("%d") ~= nil
    end

    return v1
end

local function spanChordAxes(a1, a2) -- Line: 396
    local v1
    local CFrame = a2.CFrame
    local v2 = {
        {
            u = Vector3.new(1, 0, 0),
            d = a1:VectorToObjectSpace(CFrame.RightVector),
            len = a2.Size.X,
        },
        {
            u = Vector3.new(0, 1, 0),
            d = a1:VectorToObjectSpace(CFrame.UpVector),
            len = a2.Size.Y,
        },
        {
            u = Vector3.new(0, 0, 1),
            d = a1:VectorToObjectSpace(CFrame.LookVector),
            len = a2.Size.Z,
        },
    }
    local v3 = 1
    local v4 = math.abs(v2[2].d.X)

    if math.abs(v2[v3].d.X) < v4 then
        v3 = 2
    end

    v4 = math.abs(v2[3].d.X)

    if math.abs(v2[v3].d.X) < v4 then
        v3 = 3
    end

    v4 = nil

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

function u0:_buildPanels() -- Line: 414; upvalues: spanChordAxes (val), droopTravelDeg (val)
    local Attribute_3, Attribute_4, Size_2, flapParts_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, w, x_5, zRest, z_3
    local config = self.config
    local CFrame = self.model.CFrame
    local heliModules = self.heliModules and self.heliModules.Wings
    local v16 = {}
    local v17 = {}

    if not heliModules then
        v1 = self
    else
        local Attribute, d

        for k, v in pairs(heliModules) do
            v2 = CFrame:PointToObjectSpace(v.Position)
            v3 = math.abs(v2.X)

            if v3 > 0.1 then
                v3, v4 = spanChordAxes(CFrame, v)
                d = v3.d

                if 0 <= v2.X ~= (0 <= d.X) then
                    d = -d
                end

                v7 = math.asin((math.clamp((CFrame:VectorToObjectSpace(-v.CFrame.LookVector)).Y, -1, 1)))
                v6 = {
                    destroyed = false,
                    part = v,
                    x = v2.X,
                    twist = v7 - (self._incMeasured or 0),
                    y = v2.Y,
                    z = v2.Z,
                }
                v6.side = if not (v2.X < 0) then "right" else "left"
                v8 = config.DIHEDRAL_DEG and math.rad(config.DIHEDRAL_DEG)
                    or math.asin((math.clamp(d.Y, -1, 1)))
                v6.dihedral = v8
                v6.area = v3.len * v4.len
                v6.halfWidth = 0.5 * v3.len * math.abs(d.X)
                v6.spanU = v3.u
                v6.chordU = v4.u
                Attribute = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
                v6.ref = Attribute

                table.insert(v16, v6)

                v17[v] = v6
            end
        end
    end

    if #v16 == 0 then
        local v18 = config.WING_SPAN_STATION or 11.5

        for i, i2 in ipairs({-1, 1}) do
            table.insert(
                v16,
                {
                    z = 0,
                    area = 1,
                    destroyed = false,
                    x = i2 * v18,
                    side = if not (i2 < 0) then "right" else "left",
                    dihedral = v1.dihedral or 0,
                    halfWidth = v18,
                }
            )
        end
    end

    local heliModules_2 = v1.heliModules and v1.heliModules.Ailerons
    local v19 = {}

    for i3, j in ipairs(v16) do
        j.ailParts = {}
    end

    if heliModules_2 then
        local X_3

        for k2, k3 in pairs(heliModules_2) do
            X_3 = CFrame:PointToObjectSpace(k3.Position).X
            v5 = nil
            v6 = nil

            for i4, n in ipairs(v16) do
                v12 = X_3 < 0

                if v12 == (n.x < 0) then
                    v12 = (math.abs((math.abs(X_3)) - (math.abs(n.x))))
                        - n.halfWidth

                    if not v6 or v12 < v6 then
                        v5 = n
                        v6 = v12
                    end
                end
            end

            if v5 then
                table.insert(v5.ailParts, k3)

                v19[k3] = v5
            end
        end
    end

    for i5, m in ipairs(v16) do
        v4 = #m.ailParts > 0
        m.hasAileron = v4
    end

    local heliModules_3 = v1.heliModules and v1.heliModules.Flap

    for i6, i52 in ipairs(v16) do
        i52.flapParts = {}
    end

    local v20 = 0
    local v21 = 0
    local v22 = 0

    if heliModules_3 then
        local Attribute_2, Size, X_4, flapParts, v23

        for k4, i62 in pairs(heliModules_3) do
            X_4 = CFrame:PointToObjectSpace(i62.Position).X
            v8 = nil
            v9 = nil

            for i7, i72 in ipairs(v16) do
                v23 = X_4 < 0

                if v23 == (i72.x < 0) then
                    v23 = (math.abs((math.abs(X_4)) - (math.abs(i72.x))))
                        - i72.halfWidth

                    if not v9 or v23 < v9 then
                        v8 = i72
                        v9 = v23
                    end
                end
            end

            if v8 then
                flapParts = v8.flapParts
                v12 = {part = i62}
                Attribute_2 = i62:GetAttribute("TotalHealth") or i62:GetAttribute("Health")
                v12.ref = Attribute_2

                table.insert(flapParts, v12)

                Size = i62.Size
                v21 = v21
                    + (math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z))
                        * droopTravelDeg(i62)
            end
        end
    end

    for i8, i82 in ipairs(v16) do
        for i9, i92 in ipairs(i82.ailParts) do
            v15 = i92:GetAttribute("Steps")
            v12 = false

            if type(v15) == "string" then
                v12 = v15:match("%d") ~= nil
            end

            if v12 then
                flapParts_2 = i82.flapParts
                v14 = {part = i92}
                Attribute_4 = i92:GetAttribute("TotalHealth") or i92:GetAttribute("Health")
                v14.ref = Attribute_4

                table.insert(flapParts_2, v14)

                Size_2 = i92.Size
                v22 = v22
                    + (math.max(Size_2.X * Size_2.Y, Size_2.Y * Size_2.Z, Size_2.X * Size_2.Z))
                        * droopTravelDeg(i92)
            end
        end
    end

    v1._flapGain = v21 > 0 and v22 > 0 and v22 / v21 + 1 or 1
    v2 = (1 / 0)
    v3 = (-1 / 0)

    local function addPiece(a1, a2, a3) -- Line: 571; upvalues: CFrame (val)
        local Size = a2.Size
        local v1 = CFrame:PointToObjectSpace(a2.Position)

        table.insert(
            a1.pieces,
            {
                part = a2,
                ref = a3,
                x = v1.X,
                z = v1.Z,
                area = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z),
            }
        )
    end

    for i10, i102 in ipairs(v16) do
        i102.pieces = {}

        if not i102.part then
            x_5 = i102.x
            z_3 = i102.z
            i102.xRest = x_5
            i102.zRest = z_3
            v2 = math.min(v2, i102.z)
            v3 = math.max(v3, i102.z)
        else
            table.insert(
                i102.pieces,
                {
                    part = i102.part,
                    ref = i102.ref,
                    area = i102.area,
                    x = i102.x,
                    z = i102.z,
                }
            )

            for i11, i112 in ipairs(i102.ailParts) do
                Attribute_3 = i112:GetAttribute("TotalHealth") or i112:GetAttribute("Health")
                addPiece(i102, i112, Attribute_3)
            end

            for i12, i122 in ipairs(i102.flapParts) do
                addPiece(i102, i122.part, i122.ref)
            end

            v9 = 0
            v10 = 0
            v11 = 0

            for i13, i132 in ipairs(i102.pieces) do
                v9 = v9 + i132.area
                v10 = v10 + i132.area * i132.x
                v11 = v11 + i132.area * i132.z
                v2 = math.min(v2, i132.z)
                v3 = math.max(v3, i132.z)
            end

            v12 = v10 / v9
            v13 = v11 / v9
            i102.area = v9
            i102.xRest = v12
            i102.zRest = v13
        end
    end

    v22 = 0

    for i14, i142 in ipairs(v16) do
        v22 = v22 + i142.area
    end

    v4 = 0
    v5 = 0
    v6 = 0

    for i15, i152 in ipairs(v16) do
        v12 = v22 > 0 and i152.area / v22 or 1 / #v16
        i152.w = v12
        v4 = v4 + i152.w * math.abs(i152.x)
        v5 = v5 + i152.w * i152.zRest
        v6 = math.max(v6, (math.abs(i152.x)) + (i152.halfWidth or 0))

        if #i152.flapParts > 0 then
            v20 = v20 + i152.w
        end
    end

    v1._flappedShare = v20
    v1._ailHost = v19
    v1._zRef = v5
    v1._zLo = v2
    v1._zHi = v3
    v1._xTip = v6
    v7 = 0
    v8 = 0
    v9 = 0

    for i16, i162 in ipairs(v16) do
        if i162.y then
            v7 = v7 + i162.w * i162.y
            w = i162.w
            zRest = i162.zRest or i162.z
            v8 = v8 + w * zRest
            v9 = v9 + i162.w
        end
    end

    v1._wingY = v9 > 0 and v7 / v9 or 0
    v1._wingZ = v9 > 0 and v8 / v9 or 0
    local _cRef = v1._cRef or config.WING_CHORD or math.max(v3 - v2, 0.5)
    v1._chord = _cRef
    v10 = 0
    v11 = 0

    for i17, i172 in ipairs(v16) do
        if i172.part then
            v10 = v10 + CFrame:PointToObjectSpace((i172.part:GetPivot()).Position).Z
            v11 = v11 + 1
        end
    end

    local _wingZ = v11 > 0 and v10 / v11 or v1._wingZ
    v1._wingPartZ = _wingZ
    v1._panels = v16
    v1._panelByPart = v17
    v1._spanStation = v4 > 0 and v4 or config.WING_SPAN_STATION or 11.5

    v1:_buildSpanInfluence()
end

function u0:_clearPanelLift() -- Line: 654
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
    end

    self._finLift = Vector3.new(0, 0, 0)
    self._finDrag = Vector3.new(0, 0, 0)
    self._tailLift = Vector3.new(0, 0, 0)
    self._tailDrag = Vector3.new(0, 0, 0)
    self._parasiteBody = Vector3.new(0, 0, 0)
    self._ailSep = 0
    self._tailAlpha = 0
    self._finBeta = 0
    self._tailSep = 0
    self._wingSep = 0
    self._cpShift = 0
    self._finFade = 1
    self._epsTail = 0
    self._finSep = 0
    self._epsLag = nil
    self._clWing = 0
    self._rateYawMoment = 0
    local _ipairs_2 = ipairs
    local _panels_2 = self._panels or {}

    for i2, i3 in _ipairs_2(_panels_2) do
        i3.wPrev = nil
        i3.wX = 0
        i3.wY = 0
        i3.vCn = 0
        i3.vTau = 0
        i3.vCv = nil
        i3.flow = nil
    end
end

local u43 = game:GetService("RunService"):IsStudio()
local u44 = {["Vertical Stabiliser"] = true, ["Vertical Stabilizer"] = true, Rudder = true}
local u48 = {Elevator = true, ["Horizontal Stabiliser"] = true, ["Horizontal Stabilizer"] = true}
local u52 = {
    ["Horizontal Stabiliser"] = true,
    ["Horizontal Stabilizer"] = true,
    Tailplane = true,
    Stabilator = true,
    Elevator = true,
}

function u0:_buildTailplane() -- Line: 752; upvalues: u52 (val)
    local v1
    local Parent = self.model:FindFirstAncestorWhichIsA("Model") or self.model.Parent
    local CFrame = self.model.CFrame
    local v2 = {}
    local v3 = 0
    local v4 = Vector3.new(0, 0, 0)

    if not Parent then
        v1 = self
    else
        local Attribute, Size, v5, v6
        v1 = self

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("BasePart") and u52[v.Name] then
                Size = v.Size
                v5 = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z)
                v6 = {part = v, area = v5}
                Attribute = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
                v6.ref = Attribute
                v6.restBody = CFrame:ToObjectSpace(v.CFrame)

                table.insert(v2, v6)

                v3 = v3 + v5
                v4 = v4 + CFrame:PointToObjectSpace(v.Position) * v5
            end
        end
    end

    v1._tailParts = v2
    v1._tailArea = v3
    v1._tailStation = v3 > 0 and v4 / v3 or nil
end

function u0.GetTailStation(a1) -- Line: 779
    return a1._tailStation
end

function u0:_tailAeroArea() -- Line: 789
    local TAIL_AREA = self.config.TAIL_AREA

    if type(TAIL_AREA) == "number" and TAIL_AREA > 0 and 0 < (self._tailArea or 0) then
        return TAIL_AREA
    end

    return self._tailArea or 0
end

function u0.GetTailArea(a1) -- Line: 795
    return a1:_tailAeroArea()
end

function u0:_tailMult() -- Line: 801
    if self._tailParts then
        local v1 = self._tailArea or 0

        if not (v1 <= 0) then
            local Attribute, Attribute_2, part
            v1 = 0

            for i, v in ipairs(self._tailParts) do
                part = v.part

                if part.Parent then
                    Attribute = part:GetAttribute("Health")
                    Attribute_2 = part:GetAttribute("TotalHealth") or v.ref

                    if Attribute == nil or not (Attribute <= 0) then
                        v1 = if Attribute == nil or not Attribute_2 then
                            v1 + v.area
                        else
                            if not (Attribute_2 <= 0) then
                                v1
                                    + v.area * math.clamp(Attribute / Attribute_2, 0, 1) ^ 2
                            else
                                v1 + v.area
                    end
                end
            end

            return v1 / self._tailArea
        end
    end

    return 0
end

function u0:_buildFin() -- Line: 821; upvalues: u44 (val), u48 (val)
    local v1
    local Parent = self.model:FindFirstAncestorWhichIsA("Model")

    if not Parent then
        Parent = self.model.Parent
    end

    local CFrame = self.model.CFrame

    local function collect(a1) -- Line: 824; upvalues: Parent (val), CFrame (val)
        local Attribute, Size, v1, v2
        local v3 = {}
        local v4 = 0
        local v5 = Vector3.new(0, 0, 0)

        if not Parent then
            return v3, v4, v5
        end

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("BasePart") and a1[v.Name] then
                Size = v.Size
                v1 = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z)
                v2 = {part = v, area = v1}
                Attribute = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
                v2.ref = Attribute
                v2.restBody = CFrame:ToObjectSpace(v.CFrame)

                table.insert(v3, v2)

                v4 = v4 + v1
                v5 = v5 + CFrame:PointToObjectSpace((v:GetPivot()).Position) * v1
            end
        end

        return v3, v4, v5
    end

    local v2, v3, v4 = collect(u44)

    if #v2 == 0 then
        local v5, v6
        v1, v5, v6 = collect(u48)
        v3 = v5
        v4 = v6

        if #v1 > 0 then
            warn("[PlaneHi] no Vertical Stabiliser/Rudder parts -- fin taken from the tail surfaces")
        end
    end

    self._finParts = v2
    self._finArea = v3
    self._finStation = v3 > 0 and v4 / v3 or nil
    v1 = false

    if #v2 > 0 then
        v1 = not u44[v2[1].part.Name]
    end

    self._finFromTail = v1
end

function u0.GetFinStation(a1) -- Line: 857
    return a1._finStation
end

function u0.SetStationFlow(a1, a2, a3, a4, a5) -- Line: 900
    a1._finArm = a2
    a1._finWindDelta = a3
    a1._tailArm = a4
    a1._tailWindDelta = a5
end

function u0:HasTailplane() -- Line: 911
    local v1 = false

    if 0 < (self._tailArea or 0) then
        v1 = self._tailStation ~= nil
    end

    return v1
end

function u0.GetNeutralPoint(a1, a2) -- Line: 937
    local liftPower = a1.liftPower

    if liftPower <= 0 or not a1:HasTailplane() then
        return a2
    end

    local v1 = 1 - (a1:_dEpsdAlpha())
    local v2 = (a1:_tailPower()) * a1:_tailMult() * v1

    if v2 <= 0 then
        return a2
    end

    return (a2 * liftPower + a1._tailStation.Z * v2) / (liftPower + v2)
end

function u0.TailPowerForNeutralPoint(a1, a2, a3) -- Line: 997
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

function u0.SetTailPower(a1, a2) -- Line: 1017
    a1._tailPowerSolved = a2
end

function u0.GetTailVolume(a1, a2) -- Line: 1026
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

local function viternaCdMax(a1) -- Line: 1081
    return math.clamp(a1 or 6, 0, 50) * 0.018 + 1.11
end

local function plateCpFrac(a1) -- Line: 1090
    return 0.5 - 0.175 * (1 - math.min(a1, 1.5707963267948966) * 2 / 3.141592653589793)
end

local function newPolar(a1, a2, a3, a4) -- Line: 1099; upvalues: sampleLiftCurve (val)
    local aoa, aoa_2, u130, u26, u83, v1, v2, v3, v4
    local u10 = math.clamp(a2 or 6, 0, 50) * 0.018 + 1.11

    if not a1 or not (#a1 >= 2) then
        v4 = a4 or 16
        aoa = -v4
        aoa_2 = v4

        function u26(a1) -- Line: 1108; upvalues: a3 (val)
            return a3((math.rad(a1)))
        end
    else
        aoa = a1[1].aoa
        aoa_2 = a1[#a1].aoa

        function u26(a1_2) -- Line: 1104; upvalues: sampleLiftCurve (upval), a1 (val)
            return (sampleLiftCurve(a1, a1_2))
        end
    end

    v4 = u26(0)
    local u39 = (u26(6) - v4) / 0.10471975511965978

    if u39 <= 0.5 then
        u39 = 6.283185307179586
    end

    local u43 = -v4 / u39

    local function A2(a1) -- Line: 1122; upvalues: u26 (ref), u10 (val)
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

    local u131 = {cdMax = u10, slope = u39, a0 = u43}

    function u131.plate(a1) -- Line: 1132; upvalues: u10 (val)
        return 0.5 * u10 * math.sin(2 * a1)
    end

    function u131.cl(a1) -- Line: 1136; upvalues: aoa (ref), aoa_2 (ref), u26 (ref), u131 (val), u83 (val), u130 (val)
        local v1 = (math.deg(a1) + 180) % 360 - 180

        if aoa <= v1 and v1 <= aoa_2 then
            return u26(v1)
        end

        local v2 = math.rad(v1)

        if (math.abs(v1)) >= 90 then
            return u131.plate(v2)
        end

        local v3 = math.sin(v2)
        local v4 = u131.plate(v2)

        return v4 + (aoa_2 < v1 and u83 or u130) * math.cos(v2) ^ 2 / v3
    end

    function u131.attached(a1) -- Line: 1147; upvalues: u39 (ref), u43 (val), u131 (val)
        local v1 = u39 * math.sin(a1 - u43)
        local v2 = u131.cl(a1)

        if 0 < v2 * v1 then
            local v3 = math.abs(v2)

            if math.abs(v1) < v3 then
                return v2
            end
        end

        return v1
    end

    function u131.sep(a1) -- Line: 1156; upvalues: u131 (val)
        if 90 <= (math.abs(((math.deg(a1)) + 180) % 360 - 180)) then
            return 1
        end

        local v1 = u131.attached(a1)
        local v2 = u131.plate(a1)
        local v3 = u131.cl(a1)

        if not (v3 * v1 <= 0) then
            local v4 = math.abs(v3)

            if not (math.abs(v1) <= v4) and not ((math.abs(v1)) <= math.abs(v2)) then
                return (math.clamp((v1 - v3) / (v1 - v2), 0, 1))
            end
        end

        return 0
    end

    function u131.sectionAt(a1, a2, a3) -- Line: 1170; upvalues: u131 (val), u10 (val)
        local v1 = u131.attached(a1)
        local v2 = u131.plate(a2)
        local v3 = math.sin(a2)

        return (1 - a3) * v1 + a3 * v2, (1 - a3) * v1, a3 * u10 * v3 * v3, a3 * u10 * v3
    end

    function u131.section(a1, a2) -- Line: 1175; upvalues: u131 (val)
        return u131.sectionAt(a1, a1, a2)
    end

    return u131
end

local function machMap(a1, a2, a3, a4) -- Line: 1187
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

function u0:_buildPolars() -- Line: 1198; upvalues: newPolar (val)
    local config = self.config
    local PROFILES = config.PROFILES
    local stallAngle = self.stallAngle

    if not stallAngle then
        stallAngle = config.STALL_ANGLE

        if not stallAngle then
            stallAngle = 16
        end
    end

    local function analyticFin(a1) -- Line: 1207
        return math.sin(2 * a1) * 0.8
    end

    self._wingPolar = newPolar(
        PROFILES and PROFILES.LIFT_CURVE,
        config.WING_ASPECT_RATIO or 6,
        function(a1) -- Line: 1203; upvalues: stallAngle (val)
            local v1 = (math.abs((math.deg(a1)))) / stallAngle
            return (math.sin(2 * a1)) * (1 - v1 ^ 3 * 0.15)
        end,
        stallAngle
    )
    self._finPolar = newPolar(PROFILES and PROFILES.RUDDER_LIFT_CURVE, config.RUDDER_ASPECT_RATIO or 3, analyticFin, 30)
    self._tailPolar = newPolar(PROFILES and (PROFILES.TAIL_LIFT_CURVE or PROFILES.LIFT_CURVE), config.TAIL_ASPECT_RATIO or 4, analyticFin, 30)
end

function u0:_vortexSemiSpan() -- Line: 1270
    local WING_SPAN = self.config.WING_SPAN or 2 * (self._xTip or 0)
    return 3.141592653589793 * WING_SPAN / 8
end

function u0:_wingAcZ() -- Line: 1277
    local _wingPartZ = self._wingPartZ or self._wingZ or 0
    return _wingPartZ - 0.25 * (self._chord or 1)
end

function u0:_horseshoeBracket(a2, a3, a4) -- Line: 1283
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

function u0:_dEpsdAlpha() -- Line: 1297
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

function u0:_downwashAt(a2, a3, a4) -- Line: 1309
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

function u0:_wakeQ(a2, a3, a4, a5, a6) -- Line: 1329
    local v1 = self._chord or 1
    local _wingPartZ = self._wingPartZ or self._wingZ or 0
    local v2 = a2.Z - (_wingPartZ + 0.5 * v1)
    local v3 = a3 - a4

    if not (v2 <= 0) then
        local v4 = math.abs(v3)

        if not (v4 > 1.4) then
            v4 = math.cos(v3)
            local v5 = v2 / v4
            v2 = math.abs(a2.Y - ((self._wingY or 0) + v2 * (math.tan(v3))))
                * v4
            local v6 = math.max(a5 or 0, 0) * v1
            v4 = 0.5 * v1 * math.abs((math.sin(a3))) * (a6 or 0)
            v3 = math.sqrt(v4 * v4 + 0.32489999999999997 * v5 * v6)

            if v3 < 0.0001 then
                return 1, 0
            end

            v4 = v2 / v3

            if v4 >= 1 then
                return 1, 0
            end

            v2 = (1 - v4 ^ 1.5) ^ 2
            v4 = 1 - math.min(math.sqrt(v6 / v5) * 0.98, 1) * v2

            return v4 * v4, v2
        end
    end

    return 1, 0
end

function u0:_updateTailFade(a2, a3, a4, a5, a6, a7) -- Line: 1367
    self._epsTail = 0
    self._tailFade = 1
    self._tailShield = 0
    self._finFade = 1

    if not self._wingZ then
        return 1
    end

    local _tailStation = self._tailStation

    if _tailStation then
        local v1, v2, v3
        local v4 = self:_downwashAt(_tailStation, a2, a3 or 0)
        local _epsLag = self._epsLag

        if _epsLag == nil or not a6 or not (a6 > 0) then
            v3 = v4
        else
            v2 = (math.max(_tailStation.Z - self:_wingAcZ(), 0))
                / (math.max(a7 or 0, 1))
            v3 = _epsLag
                + (v4 - _epsLag) * (1 - math.exp(-a6 / (math.max(v2, 0.001))))
        end

        self._epsLag = v3
        self._epsTail = v3
        v1, v2 = self:_wakeQ(_tailStation, a2, self._epsTail, a4, a5)
        self._tailFade = v1
        self._tailShield = v2
    end

    local _finStation = self._finStation

    if _finStation then
        self._finFade = self:_wakeQ(_finStation, a2, self:_downwashAt(_finStation, a2, a3 or 0), a4, a5)
    end

    return self._tailFade
end

function u0.GetFinFade(a1) -- Line: 1394
    return a1._finFade or 1
end

function u0.GetSeparatedCPShift(a1) -- Line: 1403
    return a1._cpShift or 0
end

function u0:_buildSpanInfluence() -- Line: 1436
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

        local function seg(a1, a2, a3) -- Line: 1455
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

function u0:_applySpanInduced(a2) -- Line: 1482
    local _spanK = self._spanK
    local _panels = self._panels

    if _spanK and #_spanK == #_panels then
        local v1, v2
        local v3 = {}
        local v4 = 0
        local v5 = 0

        for i, v in ipairs(_panels) do
            v1 = 0
            v2 = #_panels

            for i2 = 1, v2 do
                v1 = v1 + _spanK[i][i2] * (a2[i2] or 0)
            end

            v3[i] = v1
            v2 = (v.w or 0) * (v.multNow or 1)
            v4 = v4 + v2 * v1
            v5 = v5 + v2
        end

        v4 = v5 > 0 and v4 / v5 or 0

        for i3, j in ipairs(_panels) do
            v2 = v3[i3] - v4
            j.dInd = math.clamp(v2, -0.1, 0.1)
        end

        return
    end

    for i4, k in ipairs(_panels) do
        k.dInd = 0
    end
end

function u0:_lagSeparation(a2, a3, a4, a5) -- Line: 1529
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

function u0._wagner(a1, a2, a3, a4) -- Line: 1572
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

local function vortexCpFrac(a1) -- Line: 1614
    return (1 - math.cos(3.141592653589793 * (math.clamp((a1 or 0) / 11, 0, 1)))) * 0.2 + 0.25
end

function u0:_stallVortex(a2, a3, a4, a5) -- Line: 1619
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

function u0.GetTailShielding(a1) -- Line: 1654
    return a1._tailShield or 0
end

function u0.GetControlFlow(a1) -- Line: 1677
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

function u0.GetRateYawMoment(a1) -- Line: 1711
    return a1._rateYawMoment or 0
end

function u0:GetTailFade() -- Line: 1718
    return self._tailFade or 1
end

function u0:_finMult() -- Line: 1724
    if self._finParts then
        local v1 = self._finArea or 0

        if not (v1 <= 0) then
            local Attribute, Attribute_2, part
            v1 = 0

            for i, v in ipairs(self._finParts) do
                part = v.part

                if part.Parent then
                    Attribute = part:GetAttribute("Health")
                    Attribute_2 = part:GetAttribute("TotalHealth") or v.ref

                    if Attribute == nil or not (Attribute <= 0) then
                        v1 = if Attribute == nil or not Attribute_2 then
                            v1 + v.area
                        else
                            if not (Attribute_2 <= 0) then
                                v1
                                    + v.area * math.clamp(Attribute / Attribute_2, 0, 1) ^ 2
                            else
                                v1 + v.area
                    end
                end
            end

            return v1 / self._finArea
        end
    end

    return 1
end

local function partHealth(a1, a2) -- Line: 1748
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

local function plateDrag(a1, a2, a3, a4, a5) -- Line: 1789
    local Magnitude = a1.Magnitude

    if not (a3 <= 0) and not (Magnitude < 0.001) then
        local v1 = math.sin(a2)
        return -a1.Unit * (Magnitude * Magnitude * a5 * v1 * v1 * a3 * a4)
    end

    return (Vector3.new(0, 0, 0))
end

function u0:_panelFlapK(a2) -- Line: 1800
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

function u0._aileronAlive(a1, a2) -- Line: 1811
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

function u0.GetTailSurfaceFlow(a1) -- Line: 1832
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

function u0.GetForceSplit(a1) -- Line: 1851
    return {
        finLift = a1._finLift or Vector3.new(0, 0, 0),
        finDrag = a1._finDrag or Vector3.new(0, 0, 0),
        tailLift = a1._tailLift or Vector3.new(0, 0, 0),
        tailDrag = a1._tailDrag or Vector3.new(0, 0, 0),
        parasite = a1._parasiteBody or Vector3.new(0, 0, 0),
        spoilerDrag = (a1._parasiteBody or Vector3.new(0, 0, 0)) * (a1._spoilerDragShare or 0),
        spoilerLiftMult = a1:_spoilerLiftMult(),
        profile = (a1._parasiteBody or Vector3.new(0, 0, 0)) * (a1._profileDragShare or 0),
        gearDrag = (a1._parasiteBody or Vector3.new(0, 0, 0)) * (a1._gearDragShare or 0),
    }
end

function u0.GetPanels(a1) -- Line: 1874
    return a1._panels or {}
end

function u0:GetSpanStation() -- Line: 1881
    return self._spanStation or self.config.WING_SPAN_STATION or 11.5
end

function u0:_panelMult(a2) -- Line: 1890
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

function u0.GetAileronHostAlive(a1, a2) -- Line: 1914
    local _ailHost = a1._ailHost and a1._ailHost[a2]

    if not _ailHost then
        return 1
    end

    if not _ailHost.destroyed and not a1._destroyed[_ailHost.side] then
        return 1
    end

    return 0
end

function u0:_refreshSides() -- Line: 1921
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

function u0:_pollPanelDestruction() -- Line: 1936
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
        v3:_checkHealthDestruction(v4, v5)
    end

    v3:_refreshSides()
end

function u0:_sideKey(a2) -- Line: 1965
    if self.model.CFrame:PointToObjectSpace(a2.Position).X < 0 then
        return "left"
    end

    return "right"
end

function u0:_destroySide(a2) -- Line: 1969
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

function u0:IsSideDestroyed(a2) -- Line: 1978
    return self._destroyed[a2] == true
end

function u0:IsDestroyed() -- Line: 1982
    return self._destroyed.left and self._destroyed.right
end

function u0:_setupTouchDetection() -- Line: 1986; upvalues: Fuselage (val)
    self._touchConns = {}

    if self.heliModules and self.heliModules.Wings then
        local u9 = (self.config.WING_STRIKE_SPEED or 7) * self.studsPerMeter

        for k, v in pairs(self.heliModules.Wings) do
            table.insert(
                self._touchConns,
                (v.Touched:Connect(function(a1)
                    -- Line: 1991
                    -- upvalues: self (val), Fuselage (upval), v (val), u9 (val)
                    if a1:IsDescendantOf(self.model.Parent) then
                        return
                    end

                    if self.model.Parent and self.model.Parent:GetAttribute("nodamage") then
                        return
                    end

                    if not Fuselage.isWorldSolid(a1)
                        or (Fuselage.closingSpeed(v, a1, self.model:GetVelocityAtPosition(v.Position)))
                            < u9 then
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

function u0:Destroy() -- Line: 2018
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

function u0:_checkHealthDestruction(a2, a3) -- Line: 2037
    if not (a2 <= 0) then
        self:_recoverSide("left", a2)
    else
        self:_destroySide("left")
    end

    if a3 <= 0 then
        self:_destroySide("right")
        return
    end

    self:_recoverSide("right", a3)
end

function u0:_recoverSide(a2) -- Line: 2042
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

function u0.ApplyOverstress(a1, a2, a3, a4, a5) -- Line: 2076
    if a2 and a5 and not (a5 <= 0) then
        local Attribute, damageown, v1, v2
        local heliModules = a1.heliModules and a1.heliModules.Wings

        if not heliModules then
            return
        end

        a1._nFilt = (a1._nFilt or 1) + (a2 - (a1._nFilt or 1)) * math.min(a5 * 4, 1)
        local _nFilt = a1._nFilt
        local v3 = 0

        if not a3 or not (a3 > 0) then
            if a4 and a4 < 0 and _nFilt < a4 * 1.1 then
                v3 = (a4 * 1.1 - _nFilt) / math.max(-a4 * 0.3999999999999999, 0.001)
            end
        elseif a3 * 1.1 < _nFilt then
            v3 = (_nFilt - a3 * 1.1) / math.max(a3 * 0.3999999999999999, 0.001)
        elseif a4 and a4 < 0 and _nFilt < a4 * 1.1 then
            v3 = (a4 * 1.1 - _nFilt) / math.max(-a4 * 0.3999999999999999, 0.001)
        end

        if v3 <= 0 then
            return
        end

        v3 = math.min(v3, 1.5)
        a1._osAccum = (a1._osAccum or 0) + v3 * 1.2 * v3 * a5
        a1._osTimer = (a1._osTimer or 0) + a5

        if 0.4 <= a1._osTimer then
            damageown = game.ReplicatedStorage:FindFirstChild("damageown")

            if damageown then
                for k, v in pairs(heliModules) do
                    v1 = v:GetAttribute("Health")
                    Attribute = v:GetAttribute("TotalHealth")

                    if v1 and Attribute and v1 > 0 then
                        v2 = math.max(0, v1 - Attribute * a1._osAccum)
                        damageown:FireServer(v, v2)
                    end
                end
            end

            a1._osAccum = 0
            a1._osTimer = 0
        elseif 0.2 <= a1._osAccum then
            damageown = game.ReplicatedStorage:FindFirstChild("damageown")

            if damageown then
                for k2, i in pairs(heliModules) do
                    v1 = i:GetAttribute("Health")
                    Attribute = i:GetAttribute("TotalHealth")

                    if v1 and Attribute and v1 > 0 then
                        v2 = math.max(0, v1 - Attribute * a1._osAccum)
                        damageown:FireServer(i, v2)
                    end
                end
            end

            a1._osAccum = 0
            a1._osTimer = 0
        end
    end
end

function u0.ApplyOverspeed(a1, a2, a3) -- Line: 2151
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
            local Attribute, damageown, v2, v3
            local v4 = math.min((_vFilt - 1.05) / 0.30000000000000004, 1.5)
            a1._fsAccum = (a1._fsAccum or 0) + 1.5 * v4 * v4 * a3
            a1._fsTimer = (a1._fsTimer or 0) + a3

            if 0.4 <= a1._fsTimer then
                damageown = game.ReplicatedStorage:FindFirstChild("damageown")

                if damageown then
                    for k, v in pairs(heliModules) do
                        v2 = v:GetAttribute("Health")
                        Attribute = v:GetAttribute("TotalHealth")

                        if v2 and Attribute and v2 > 0 then
                            v3 = math.max(0, v2 - Attribute * a1._fsAccum)
                            damageown:FireServer(v, v3)
                        end
                    end
                end

                a1._fsAccum = 0
                a1._fsTimer = 0
            elseif 0.2 <= a1._fsAccum then
                damageown = game.ReplicatedStorage:FindFirstChild("damageown")

                if damageown then
                    for k2, i in pairs(heliModules) do
                        v2 = i:GetAttribute("Health")
                        Attribute = i:GetAttribute("TotalHealth")

                        if v2 and Attribute and v2 > 0 then
                            v3 = math.max(0, v2 - Attribute * a1._fsAccum)
                            damageown:FireServer(i, v3)
                        end
                    end
                end

                a1._fsAccum = 0
                a1._fsTimer = 0
            end

            return v1
        end

        return v1
    end

    return 0
end

function u0.GetFlutter(a1) -- Line: 2193
    return a1._flutter or 0
end

function u0:_getSideHealth() -- Line: 2205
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

function u0.SetFlaps(a1, a2) -- Line: 2232
    a1._flaps = math.clamp(a2 or 0, 0, 1)
end

function u0.GetFlaps(a1) -- Line: 2236
    return a1._flaps
end

function u0:_flapK() -- Line: 2257
    return self._flapGain or 1
end

function u0.SetSpoilers(a1, a2) -- Line: 2285
    a1._spoilers = math.clamp(a2 or 0, 0, 1)
end

function u0.SetAirbrake(a1, a2) -- Line: 2289
    a1._airbrake = math.clamp(a2 or 0, 0, 1)
end

function u0.GetSpoilers(a1) -- Line: 2293
    return a1._spoilers or 0
end

function u0.GetAirbrake(a1) -- Line: 2294
    return a1._airbrake or 0
end

function u0.SetGearDeploy(a1, a2) -- Line: 2302
    a1._gearDeploy = math.clamp(a2 or 1, 0, 1)
end

function u0:_spoilerLiftMult() -- Line: 2309
    return (math.clamp(1 - (self.config.SPOILER_LIFT_LOSS or 0.75) * (self._spoilers or 0) ^ (self.config.SPOILER_LIFT_EXP or 2), 0.05, 1))
end

function u0:GetCLMax(a2, a3) -- Line: 2358
    local v1, v2, v3, v4, v5
    local config = self.config
    local v6 = math.clamp(a2 or self._flaps or 0, 0, 1)
    local v7 = self._fW or 1
    local v8 = if not a3 then self:_spoilerLiftMult() else 1
    local v9 = self:_flapK()
    local _clMaxCache = self._clMaxCache

    if not _clMaxCache then
        v4 = (-1 / 0)
        v5 = (self.stallAngle or 16) + 2
        v1 = self

        for i = 0, v5, 0.25 do
            v2 = v1:_sectionCL(math.rad(i), nil, nil, v6, true)

            if v4 < v2 then
                v4 = v2
            end
        end

        v1._clMaxCache = {flaps = v6, fk = v9, cl = v4}
    elseif _clMaxCache.flaps ~= v6 then
        v4 = (-1 / 0)
        v5 = (self.stallAngle or 16) + 2
        v1 = self

        for j = 0, v5, 0.25 do
            v2 = v1:_sectionCL(math.rad(j), nil, nil, v6, true)

            if v4 < v2 then
                v4 = v2
            end
        end

        v1._clMaxCache = {flaps = v6, fk = v9, cl = v4}
    elseif _clMaxCache.fk == v9 then
        v3, v1 = a3, self
    else
        v4 = (-1 / 0)
        v5 = (self.stallAngle or 16) + 2
        v1 = self

        for k = 0, v5, 0.25 do
            v2 = v1:_sectionCL(math.rad(k), nil, nil, v6, true)

            if v4 < v2 then
                v4 = v2
            end
        end

        v1._clMaxCache = {flaps = v6, fk = v9, cl = v4}
    end

    v5 = _clMaxCache.cl * v7 * v8

    return v5 * (if not v3 then 1 - (config.ICE_LIFT_LOSS or 0.3) * (v1._ice or 0) else 1)
end

function u0.GetStallSpeed(a1, a2, a3, a4, a5, a6, a7) -- Line: 2418
    local CLMax = a1:GetCLMax(a6, a7)
    local v1 = (a1.liftPower or 0) * (a4 or 1)

    if not (CLMax <= 0) and not (v1 <= 0) and a2 and not (a2 <= 0) then
        local v2 = math.max(a5 or 1, 0.01) * a2
        return math.sqrt(v2 * (a3 or workspace.Gravity) / (CLMax * v1))
            / a1.studsPerMeter
    end

    return nil
end

function u0:GetEffectiveStallAngle() -- Line: 2427
    return self.stallAngle - (self._flaps or 0) * (self.config.FLAPS_STALL_SHIFT or 4)
end

function u0.SetAileron(a1, a2) -- Line: 2437
    a1._aileron = math.clamp(a2 or 0, -1, 1)
end

function u0.SetGustAlphaSplit(a1, a2) -- Line: 2453
    a1._gustSplit = a2 or 0
end

function u0.GetGustAlphaSplit(a1) -- Line: 2457
    return a1._gustSplit or 0
end

function u0.GetAsymmetry(a1) -- Line: 2461
    local v1, v2 = a1:_getSideHealth()
    return v2 - v1
end

function u0._getHealthPercent(a1) -- Line: 2466
    if a1.heliModules and a1.heliModules.Wings then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(a1.heliModules.Wings) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
                v3 = v3 + 1
            end
        end

        if v3 ~= 0 and v1 ~= 0 then
            return v2 / v1
        end

        return 1
    end

    return 1
end

function u0:_groundEffectMult(a2) -- Line: 2502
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

function u0:_groundEffectDragMult(a2) -- Line: 2533
    local WING_SPAN = self.config.WING_SPAN

    if WING_SPAN and not (WING_SPAN <= 0) and a2 then
        local v1 = (math.max(a2, WING_SPAN * 0.02) * 16 / WING_SPAN) ^ 2
        return v1 / (1 + v1)
    end

    return 1
end

function u0:_buildAeroLaws() -- Line: 2572; upvalues: AeroLaws (val)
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

function u0:_suctionScale(a2) -- Line: 2625; upvalues: AeroLaws (val)
    local config = self.config
    return (AeroLaws.inducedK(config.WING_ASPECT_RATIO or 6, self.inducedDragFactor or 1.25, self.liftSlope, self._law.sweepDeg, AeroLaws.suctionShare(config, a2)))
        / self._kInd
end

function u0:SetMach(a2) -- Line: 2631; upvalues: AeroLaws (val)
    local v1 = a2 or 0
    self._mach = v1
    local _law = self._law

    if not _law then
        return
    end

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

function u0.SetIce(a1, a2) -- Line: 2647
    a1._ice = math.clamp(a2 or 0, 0, 1)
end

function u0.GetMach(a1) -- Line: 2651
    return a1._mach or 0
end

function u0.SetAirTemp(a1, a2) -- Line: 2657
    a1._airTK = a2
end

function u0.GetTransonic(a1) -- Line: 2664; upvalues: AeroLaws (val)
    return a1._law and AeroLaws.transonic(a1._law, a1._mach or 0) or 0
end

function u0.GetMachCrit(a1) -- Line: 2670
    return a1._law and a1._law.mcr0 or 0.72
end

function u0.GetMachACShift(a1) -- Line: 2677; upvalues: AeroLaws (val)
    return a1._law and AeroLaws.acShift(a1._law, a1._mach or 0) or 0
end

function u0.GetFrictionRatio(a1) -- Line: 2683
    return a1._cfRatio or 1
end

function u0.GetReynolds(a1) -- Line: 2689
    return a1._re or 0
end

function u0.GetWaveCD(a1) -- Line: 2693
    return a1._waveCD or 0
end

function u0:_wingMachMap(a2) -- Line: 2698; upvalues: machMap (val)
    return machMap(self._wingPolar, a2, self._kW or 1, self._fW or 1)
end

function u0:_updateStallDepth(a2, a3) -- Line: 2707
    local v1 = self._stalled
        and math.clamp((a2 - a3) / (self.config.STALL_DRAG_RANGE or 10), 0, 1)
        or 0
    self._stallDepth = v1
end

function u0:_getWingCL(a2, a3, a4) -- Line: 2725
    local v1 = (self:_spoilerLiftMult())
        * (1 - (self.config.ICE_LIFT_LOSS or 0.3) * (self._ice or 0))
    local v2, v3, v4, v5 = self:_getWingCLShape(a2, a3, a4)

    return v2 * v1, v3 * v1, v4, v5
end

function u0:_getWingCLShape(a2, a3, a4) -- Line: 2736
    local v1
    _, v1 = self:_wingMachMap(a2)
    local v2 = math.abs((math.deg(v1)))
    v1 = self._flaps or 0
    local v3 = v1 * (self.config.FLAPS_STALL_SHIFT or 4)
    local v4 = self.stallAngle - v3
    local v5 = self.stallRecoveryAngle - v3

    if not self._stalled then
        if v4 <= v2 then
            self._stalled = true
        end
    elseif v2 < v5 then
        self._stalled = false
    end

    self._stallRatio = v4 > 0 and v2 / v4 or 0
    self:_updateStallDepth(v2, v4)

    return self:_sectionCL(a2, a3, a4, v1)
end

function u0:_sectionCL(a2, a3, a4, a5, a6) -- Line: 2775
    local v1, v2
    local config = self.config
    local _wingPolar = self._wingPolar
    local v3 = a5 or self._flaps or 0
    local v4 = config.PROFILES
        and config.PROFILES.LIFT_CURVE
            and v3 * (config.FLAPS_LIFT_BONUS or 0.45) * self:_flapK()
        or 0
    local v5 = a2
    local v6 = a2

    if not a6 then
        v1, v2 = self:_wingMachMap(a2)
        v5 = v1
        v6 = v2
    end

    v1 = a3 or _wingPolar.sep(v6)
    v2 = a4

    if v2 == nil then
        v2 = v4 ~= 0
            and _wingPolar.sep(v6 + math.rad(v3 * (config.FLAPS_STALL_SHIFT or 4)))
            or v1
    end

    local v7, v8, v9, v10 = _wingPolar.sectionAt(v5, a2, v1)
    v1 = (1 - v2) * v4

    return v7 + v1, v8 + v1, v9, v10
end

function u0:_getRudderCL(a2) -- Line: 2795; upvalues: sampleLiftCurve (val)
    local PROFILES = self.config.PROFILES and self.config.PROFILES.RUDDER_LIFT_CURVE

    if PROFILES then
        return (sampleLiftCurve(PROFILES, (math.deg(a2))))
    end

    if 30 < (math.abs((math.deg(a2)))) then
        return math.sin(a2) * 0.3
    end

    return math.sin(2 * a2) * 0.8
end

function u0._getTailCL(a1, a2) -- Line: 2808; upvalues: sampleLiftCurve (val)
    local PROFILES = a1.config.PROFILES
    local TAIL_LIFT_CURVE = PROFILES and (PROFILES.TAIL_LIFT_CURVE or PROFILES.LIFT_CURVE)

    if TAIL_LIFT_CURVE then
        return (sampleLiftCurve(TAIL_LIFT_CURVE, (math.deg(a2))))
    end

    return a1:_getRudderCL(a2)
end

function u0:_tailPower() -- Line: 2837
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

local function projectOnPlane(a1, a2) -- Line: 2862
    return a1 - a2 * a1:Dot(a2)
end

function u0._calcLiftForce(a1, a2, a3, a4, a5, a6, a7) -- Line: 2876
    local v1 = a2 - a4 * a2:Dot(a4)
    local v2 = v1.Magnitude * v1.Magnitude

    if not (v2 < 0.01) and not (v1.Magnitude < 0.001) then
        local v3 = a4:Cross(v1.Unit)

        if v3.Magnitude < 0.001 then
            return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
        end

        local v4 = v3.Unit * (v2 * a3 * a5)
        v3 = a7 or a3
        local v5 = -v1.Unit * (v2 * v3 * v3 * a6)

        return v4 + v5, v4, v5
    end

    return Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
end

function u0:_parasiteDrag(a2, a3, a4) -- Line: 2899; upvalues: sampleSpeedCurve (val), AeroLaws (val)
    self._spoilerDragShare = 0

    if a2.Magnitude < 0.5 then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = sampleSpeedCurve(self.config.PROFILES and self.config.PROFILES.DRAG_CURVE, a2.Magnitude / self.studsPerMeter)
    local v2 = a2.Magnitude * a2.Magnitude
    local v3 = self.parasiteDragBase * v2 * self.wingArea * a3 * v1
    v1 = AeroLaws.reynolds(1.225 * (a3 or 1), a2.Magnitude / self.studsPerMeter, self._chordM or 1, self._airTK or 288.15)
    self._re = v1
    local v4 = math.clamp((AeroLaws.skinFriction(v1, self._mach or 0)) / (self._cfRef or 0.003), 0.5, 2)
    self._cfRatio = v4
    v1 = type(self.config.SPOILER_CD) == "number"
        and not (type(self.config.WING_CD0) ~= "number")
            and 0 < self.config.WING_CD0
                and self.config.SPOILER_CD / self.config.WING_CD0
        or self.config.SPOILER_DRAG or 2
    local v5 = (self._spoilers or 0) * v1
    v1 = (self._flaps or 0) * (self.config.FLAPS_DRAG or 1.2) * self:_flapK()
    local v6 = v4 + v1 + v5 + (self._ice or 0) * (self.config.ICE_DRAG or 0.9)
        + (self._airbrake or 0) * (self.config.AIRBRAKE_DRAG or 1.6)
    v3 = v3 * v6
    self._spoilerDragShare = v5 / v6
    v5 = 1 - 0.25 * (1 - (self._gearDeploy or 1))
    v3 = v3 * v5
    self._gearDragShare = 0.25 * (self._gearDeploy or 1) / math.max(v5, 1e-06)
    self._profileDragShare = (v4 + v1) / v6 * (0.75 / math.max(v5, 1e-06))
    v6 = self._law
        and AeroLaws.waveDragCD(self._law, self._mach or 0, self._clWing or 0)
        or 0
    self._waveCD = v6

    if v6 > 0 then
        v4 = v3
        v3 = v3 + v6 * (self.liftPower or 0) * a3 * v2
        v5 = v3 > 0 and v4 / v3 or 1
        self._spoilerDragShare = self._spoilerDragShare * v5
        self._gearDragShare = self._gearDragShare * v5
        self._profileDragShare = self._profileDragShare * v5 + (1 - v5)
    end

    return -a2.Unit * v3
end

function u0:CalculateResultant(a2, a3, a4, a5, a6, a7) -- Line: 3014; upvalues: u43 (val)
    local Magnitude_4, aBase, cl0_2, cl_2, clc0_2, sepF, sep_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, xLNow, x_3, zLNow

    if self:IsDestroyed() then
        self._tailFade = 1
        self._rollMoment = 0
        self._yawMoment = 0

        self:_clearPanelLift()

        return Vector3.new(0, 0, 0), false, Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
    end

    if a2.Magnitude / self.studsPerMeter < (self.config.MIN_AERO_SPEED or 2.2) then
        self._stalled = false
        self._stallDepth = 0
        self._tailFade = 1
        self._rollMoment = 0
        self._yawMoment = 0

        self:_clearPanelLift()

        return Vector3.new(0, 0, 0), false, Vector3.new(0, 0, 0), (Vector3.new(0, 0, 0))
    end

    local v24 = a3:VectorToObjectSpace(a2)
    local v25 = math.atan2(-v24.Y, -v24.Z)
    local v26 = math.atan2(v24.X, -v24.Z)
    local config = self.config
    local v27 = self:_groundEffectMult(a5)
    local v28 = 0 < self.groundEffectBonus and (v27 - 1) / self.groundEffectBonus or 0
    local v29 = (config.GROUND_EFFECT_ANNUNCIATE or 0.05) <= v28

    self:_pollPanelDestruction()

    v28 = self.liftPower * v27 * a4
    local WING_ASPECT_RATIO = config.WING_ASPECT_RATIO
    local _kInd = self._kInd
        or self.inducedDragFactor / (3.141592653589793 * (WING_ASPECT_RATIO or 6))
    local v30 = _kInd * self.liftPower * a4 * (self._idMachMult or 1)
        * self:_groundEffectDragMult(a5)
    local Z_3 = 0
    local Y = 0
    local AssemblyAngularVelocity = self.model.AssemblyAngularVelocity

    if 0.0001 < AssemblyAngularVelocity.Magnitude then
        v2 = a3:VectorToObjectSpace(AssemblyAngularVelocity)
        Z_3 = v2.Z
        Y = v2.Y
    end

    v2 = self._gustSplit or 0
    local v31 = math.max(self:GetSpanStation(), 0.001)
    local v32 = v25 + (self.incidence or 0)
    local v33 = (self._aileron or 0) * (config.AIL_ALPHA_MAX or 0.05)
    local v34 = config.PROFILES
        and config.PROFILES.LIFT_CURVE
            and (self._flaps or 0) * (config.FLAPS_LIFT_BONUS or 0.45) * self:_flapK()
        or 0
    local _wingPolar = self._wingPolar
    local v35 = math.rad((self._flaps or 0) * (config.FLAPS_STALL_SHIFT or 4))
    local v36 = {}
    local v37 = self._kW or 1
    local v38 = self._fW or 1

    for i, v in ipairs(self._panels) do
        x_3 = v.x
        v4 = v24 + Vector3.new(0, Z_3 * x_3, -Y * x_3)
        v.flow = v4
        v7 = ((math.atan2(-v4.Y, -v4.Z)) + (self.incidence or 0) - v32
            + 3.141592653589793)
            % 6.283185307179586
            - 3.141592653589793
            + v2 * (-x_3 / v31)
        v.dAlpha = v7 + (v.twist or 0)
        v.aBase = v32 + v.dAlpha
        v6, v7, v8 = self:_panelMult(v)
        v.multNow = v6
        v.xLNow = v7
        v.zLNow = v8
        cl_2 = _wingPolar.cl
        aBase = v.aBase

        if v37 ~= 1 or v38 ~= 1 then
            v10 = math.abs(aBase)

            if not (v10 >= 1.5707963267948966) then
                v5 = math.cos(aBase)
                v4 = v5 * v5
                v5 = aBase - _wingPolar.a0
                v8 = _wingPolar.a0 + v5 * (1 + (v37 - 1) * v4)
                v10 = _wingPolar.a0 + v5 * (1 + (v37 / v38 - 1) * v4)
            else
                v8 = aBase
            end
        else
            v8 = aBase
        end

        v7 = cl_2(v8)
        v36[i] = v7 * v.multNow
    end

    local v39 = nil

    if a7 and a7 > 0 then
        v31 = v24.Magnitude * a7 / (math.max(self._chord or 2, 0.1) * 0.5)
        v2 = self._mach or 0
        local v40 = v31 * math.clamp(math.abs(1 - v2 * v2), 0.2, 3)
        v39 = {
            dsV = v31,
            e1 = math.exp(-0.0455 * v40),
            h1 = math.exp(-0.02275 * v40),
            e2 = math.exp(-0.3 * v40),
            h2 = math.exp(-0.15 * v40),
            ev = math.exp(-v31 / 6),
            evh = math.exp(-0.5 * v31 / 6),
            evFast = math.exp(-2 * v31 / 6),
        }
    end

    self:_applySpanInduced(v36)

    for i2, i3 in ipairs(self._panels) do
        v36 = i3.aBase + (i3.dInd or 0)
        v4 = if not i3.hasAileron then
            0
        else
            if not self:_aileronAlive(i3) then 0 else i3.x < 0 and -v33 or v33 or 0
        i3.ail = v4
        i3.alphaEff = v36 + i3.ail
        i3.stallDeg = self:GetEffectiveStallAngle()
        v1 = self:_wagner(i3, v36, v39)
        v4 = i3.alphaEff - v1
        v5 = v36 - v1
        i3.alphaCirc = v4

        if v37 ~= 1 then
            if not (1.5707963267948966 <= (math.abs(v4))) then
                v36 = math.cos(v4)
                v1 = v36 * v36
                v36 = v4 - _wingPolar.a0
                v6 = _wingPolar.a0 + v36 * (1 + (v37 - 1) * v1)
                v7 = _wingPolar.a0 + v36 * (1 + (v37 / v38 - 1) * v1)
            else
                v6 = v4
                v7 = v4
            end
        elseif v38 == 1 then
            v6 = v4
            v7 = v4
        elseif not (1.5707963267948966 <= (math.abs(v4))) then
            v36 = math.cos(v4)
            v1 = v36 * v36
            v36 = v4 - _wingPolar.a0
            v6 = _wingPolar.a0 + v36 * (1 + (v37 - 1) * v1)
            v7 = _wingPolar.a0 + v36 * (1 + (v37 / v38 - 1) * v1)
        else
            v6 = v4
            v7 = v4
        end

        Magnitude_4 = i3.flow.Magnitude
        sep_2 = i3.sep
        v12 = _wingPolar.sep(v7)
        i3.sep = self:_lagSeparation(sep_2, v12, a7, Magnitude_4)
        sepF = i3.sepF
        v12 = _wingPolar.sep(v7 + v35)
        i3.sepF = self:_lagSeparation(sepF, v12, a7, Magnitude_4)
        v8 = 0

        if v34 > 0 then
            v8 = (self:_panelFlapK(i3) - 1) * (1 - i3.sepF) * v34
        end

        v9, v10, v11, v12 = self:_getWingCL(v5, i3.sep, i3.sepF)
        v13 = v9 + v8
        v14 = v10 + v8
        i3.cl0 = v13
        i3.clc0 = v14

        if i3.ail ~= 0 then
            v13, v14, v15, v16 = self:_getWingCL(v4, i3.sep, i3.sepF)
            v17 = v13 + v8
            v18 = v14 + v8
            i3.cl = v17
            i3.clc = v18
            i3.cdPlate = v15
            i3.cnPlate = v16
        else
            cl0_2 = i3.cl0
            clc0_2 = i3.clc0
            i3.cl = cl0_2
            i3.clc = clc0_2
            i3.cdPlate = v11
            i3.cnPlate = v12
        end

        v12 = self:_stallVortex(i3, v6, v7, v39)

        if v12 ~= 0 then
            v13 = math.cos(v4)
            v14 = math.sin(v4)
            v15 = i3.cl + v12 * v13
            v16 = i3.cl0 + v12 * v13
            i3.cl = v15
            i3.cl0 = v16
            i3.cdPlate = (i3.cdPlate or 0) + v12 * v14
        end
    end

    local v41 = 0
    local v42 = 0

    for i4, j in ipairs(self._panels) do
        if j.hasAileron and self:_aileronAlive(j) then
            v41 = v41 + (j.sep or 0)
            v42 = v42 + 1
        end
    end

    self._ailSep = v42 > 0 and v41 / v42 or 0
    v42 = 0

    for i5, k in ipairs(self._panels) do
        if 0 < (k.multNow or 0) then
            v42 = math.max(v42, k.sep or 0)
        end
    end

    self._maxSep = v42
    self:_getWingCL(v32)

    if a2.Magnitude / self.studsPerMeter < (config.STALL_MIN_AIRSPEED or 8) then
        self._stalled = false
        self._stallDepth = 0
        self._stallRatio = 0
    end

    local v43 = Vector3.new(0, 0, 0)
    local v44 = Vector3.new(0, 0, 0)
    local v45 = Vector3.new(0, 0, 0)
    v4 = 0
    v5 = 0
    v42 = 0
    v41 = 0.001 < -v24.Z and 1 / -v24.Z or 0
    v6 = 0
    v7 = 0
    v8 = 0
    v9 = 0
    v10 = 0
    v39 = self._chord or 1
    v11 = 1
    local x_2 = 0
    v38 = 0

    for i6, n in ipairs(self._panels) do
        v18 = n.multNow or 0
        xLNow = n.xLNow or n.x
        zLNow = n.zLNow or n.z

        if v18 > 0 then
            v38 = math.max(v38, (math.abs(n.x)) + (n.halfWidth or 0))
        end

        if v18 < v11 then
            v11 = v18
            x_2 = n.x
        end

        v37 = if not (n.x < 0) then 1 else -1
        v35 = Vector3.new(math.cos(n.dihedral), v37 * math.sin(n.dihedral), 0)
        v19 = v28 * n.w * v18
        v20 = v30 * n.w * v18

        if self._suctionByLift then
            v20 = v20 * self:_suctionScale(n.clc)
        end

        v3 = n.flow or v24
        v21, v22, v23 = self:_calcLiftForce(v3, n.cl, v35, v19, v20, n.clc)
        v42 = v42 + -xLNow * v22.Y * (v3.Y - v24.Y) * v41
        v34 = v3.Magnitude * v3.Magnitude
        v33 = 0.001 < v3.Magnitude and -v3.Unit * (v34 * (n.cdPlate or 0) * v19)
            or Vector3.new(0, 0, 0)
        v21 = v21 + v33
        n.liftVec = v22
        n.dragVec = v23
        n.plateVec = v33
        v23 = not (n.ail ~= 0) and v21
            or self:_calcLiftForce(v3, n.cl0, v35, v19, v20, n.clc0) + v33
        n.lift = v21
        v9 = v9
            + v19 * v34 * (n.cnPlate or 0)
                * (0.5
                    - 0.175
                        * (1
                            - math.min(math.abs(n.alphaEff or 0), 1.5707963267948966) * 2
                                / 3.141592653589793)
                    - 0.25)
                * v39
        v9 = v9
            + v19 * v34 * (n.vCn or 0)
                * ((1
                    - math.cos(3.141592653589793 * (math.clamp((n.vTau or 0) / 11, 0, 1))))
                    * 0.2
                    + 0.25
                    - 0.25)
                * v39
        v10 = v10 + v21.Y
        v43 = v43 + v21

        if not (v37 < 0) then
            v45 = v45 + v21
        else
            v44 = v44 + v21
        end

        v4 = v4 + xLNow * v23.Y
        v5 = v5 + -xLNow * v21.Z
        v6 = v6 + v23.Y
        v7 = v7 + math.abs(v23.Y)
        v8 = v8 + zLNow * v23.Y
        n.damageDrag = Vector3.new(0, 0, 0)

        if v18 > 0 and v18 < 1 and 0.001 < v3.Magnitude then
            v23 = -v3.Unit * (v3.Magnitude ^ 2 * 0.08 * (1 - v18) * v28 * n.w)
            v43 = v43 + v23
            v5 = v5 + -xLNow * v23.Z
            n.damageDrag = v23
        end
    end

    self._rollMoment = v4
    self._minPanelMult = v11
    self._minPanelX = x_2
    v13 = 1e-06 < (math.abs(v10)) and math.clamp(v9 / v10, 0, 0.25 * v39) or 0
    self._cpShift = v13
    v13 = math.abs(v6)

    if not (v7 * 0.05 < v13) or not (1e-06 < (math.abs(v6))) then
        self._liftCX = 0
        self._liftDZ = 0
    else
        local _xTip = v38 > 0 and v38 or self._xTip or (1 / 0)
        self._liftCX = math.clamp(v4 / v6, -_xTip, _xTip)
        self._liftDZ = (math.clamp(v8 / v6, self._zLo or (-1 / 0), self._zHi or (1 / 0)))
            - (self._zRef or 0)
    end

    self._yawMoment = v5 * (config.SPIN_DRAG_YAW_GAIN or 1)
    self._rateYawMoment = v42 * (config.SPIN_DRAG_YAW_GAIN or 1)

    if (self:IsSideDestroyed("left")) ~= self:IsSideDestroyed("right") then
        self._rollMoment = self._rollMoment * (config.WING_LOSS_ROLL_BOOST or 1)
    end

    self._panelLiftL = v44
    self._panelLiftR = v45
    v15 = 0
    v16 = 0
    v17 = 0
    v18 = 0

    for i7, m in ipairs(self._panels) do
        v14 = (m.w or 0) * (m.multNow or 0)
        v15 = v15 + v14 * (m.cl or 0)
        v16 = v16 + v14 * (m.cdPlate or 0)
        v17 = v17 + v14 * (m.sep or 0)
        v18 = v18 + v14
    end

    v13 = v18 > 0 and v17 / v18 or 0
    local WING_CD0_2 = not (type(config.WING_CD0) ~= "number") and config.WING_CD0 or 0.01
    local v46 = v18 > 0 and v16 / v18 or 0
    v17 = WING_CD0_2 + v46
    self._wingSep = v13
    local v47 = v18 > 0 and v15 / v18 or 0
    self._clWing = v47

    self:_updateTailFade(v25, v15, v17, v13, a7, v24.Magnitude)

    v11 = Vector3.new(0, 0, 0)
    self._finLift = Vector3.new(0, 0, 0)
    self._finDrag = Vector3.new(0, 0, 0)
    self._tailLift = Vector3.new(0, 0, 0)
    self._tailDrag = Vector3.new(0, 0, 0)

    if 0 < self.rudderPower then
        v10 = config.RUDDER_ASPECT_RATIO or 3
        v9 = v24

        if self._finArm then
            local AssemblyAngularVelocity_2 = self.model.AssemblyAngularVelocity

            if 0.0001 < AssemblyAngularVelocity_2.Magnitude then
                v9 = v9 + (a3:VectorToObjectSpace(AssemblyAngularVelocity_2)):Cross(self._finArm)
            end
        end

        if self._finWindDelta then
            v9 = v9 + a3:VectorToObjectSpace(self._finWindDelta)
        end

        v7 = math.atan2(v9.X, -v9.Z)
        v5 = v26 * (1 - (config.FIN_SIDEWASH or 0.15)) + (v7 - v26)
        self._finBeta = v5
        local _finPolar = self._finPolar
        v17 = self._kF or 1
        v18 = self._fF or 1

        if v17 ~= 1 then
            if not (1.5707963267948966 <= (math.abs(v5))) then
                v6 = math.cos(v5)
                v4 = v6 * v6
                v6 = v5 - _finPolar.a0
                v15 = _finPolar.a0 + v6 * (1 + (v17 - 1) * v4)
                v16 = _finPolar.a0 + v6 * (1 + (v17 / v18 - 1) * v4)
            else
                v15 = v5
                v16 = v5
            end
        elseif v18 == 1 then
            v15 = v5
            v16 = v5
        elseif not (1.5707963267948966 <= (math.abs(v5))) then
            v6 = math.cos(v5)
            v4 = v6 * v6
            v6 = v5 - _finPolar.a0
            v15 = _finPolar.a0 + v6 * (1 + (v17 - 1) * v4)
            v16 = _finPolar.a0 + v6 * (1 + (v17 / v18 - 1) * v4)
        else
            v15 = v5
            v16 = v5
        end

        v45 = _finPolar.sep(v16)
        self._finSep = v45
        v17, v18 = _finPolar.sectionAt(v15, v5, v45)
        v16 = (self:_finMult()) * (self._finFade or 1)

        if u43 then
            v15 = workspace:GetAttribute("TestFinScale")

            if type(v15) == "number" then
                v16 = v16 * v15
            end
        end

        v22 = self.rudderPower * v16 * a4
        v23 = self.inducedDragFactor / (3.141592653589793 * v10) * self.rudderPower * v16
            * a4
        v47, v46, v19 = self:_calcLiftForce(v9, v17, Vector3.new(0, 1, 0), v22, v23, v18)
        self._finLift = v46
        self._finDrag = v19
        v46 = self.rudderPower * v16 * a4
        local cdMax = _finPolar.cdMax
        local Magnitude_2 = v9.Magnitude

        if v45 <= 0 then
            v18 = Vector3.new(0, 0, 0)
        elseif not (Magnitude_2 < 0.001) then
            v10 = math.sin(v5)
            v18 = -v9.Unit
                * (Magnitude_2 * Magnitude_2 * cdMax * v10 * v10 * v45 * v46)
        else
            v18 = Vector3.new(0, 0, 0)
        end

        v11 = v47 + v18
        self._finDrag = self._finDrag + v18
    end

    v44 = Vector3.new(0, 0, 0)

    if self:HasTailplane() then
        v42 = v24

        if self._tailArm then
            local AssemblyAngularVelocity_3 = self.model.AssemblyAngularVelocity

            if 0.0001 < AssemblyAngularVelocity_3.Magnitude then
                v42 = v42 + (a3:VectorToObjectSpace(AssemblyAngularVelocity_3)):Cross(self._tailArm)
            end
        end

        if self._tailWindDelta then
            v42 = v42 + a3:VectorToObjectSpace(self._tailWindDelta)
        end

        v39 = math.atan2(-v42.Y, -v42.Z)
        v38 = self._epsTail or 0
        v32 = math.rad(config.TAIL_INCIDENCE or 0)
        v30 = v25 - v38 + (v39 - v25) + v32
        self._tailAlpha = v30
        local _tailPolar = self._tailPolar
        v17 = self._kT or 1
        v18 = self._fT or 1

        if v17 ~= 1 then
            if not (1.5707963267948966 <= (math.abs(v30))) then
                v38 = math.cos(v30)
                v32 = v38 * v38
                v38 = v30 - _tailPolar.a0
                v15 = _tailPolar.a0 + v38 * (1 + (v17 - 1) * v32)
                v16 = _tailPolar.a0 + v38 * (1 + (v17 / v18 - 1) * v32)
            else
                v15 = v30
                v16 = v30
            end
        elseif v18 == 1 then
            v15 = v30
            v16 = v30
        elseif not (1.5707963267948966 <= (math.abs(v30))) then
            v38 = math.cos(v30)
            v32 = v38 * v38
            v38 = v30 - _tailPolar.a0
            v15 = _tailPolar.a0 + v38 * (1 + (v17 - 1) * v32)
            v16 = _tailPolar.a0 + v38 * (1 + (v17 / v18 - 1) * v32)
        else
            v15 = v30
            v16 = v30
        end

        v28 = _tailPolar.sep(v16)
        self._tailSep = v28
        v17, v18 = _tailPolar.sectionAt(v15, v30, v28)
        v16 = (self:_tailMult()) * self:GetTailFade()
        local TAIL_ASPECT_RATIO = config.TAIL_ASPECT_RATIO
        v22 = self:_tailPower() * v16 * a4
        v23 = self.inducedDragFactor / (3.141592653589793 * (TAIL_ASPECT_RATIO or 4))
            * self:_tailPower()
            * v16
            * a4
        v47, v46, v19 = self:_calcLiftForce(v42, v17, Vector3.new(1, 0, 0), v22, v23, v18)
        self._tailLift = v46
        self._tailDrag = v19
        v46 = self:_tailPower() * v16 * a4
        local cdMax_2 = _tailPolar.cdMax
        local Magnitude_3 = v42.Magnitude

        if v28 <= 0 then
            v18 = Vector3.new(0, 0, 0)
        elseif not (Magnitude_3 < 0.001) then
            v15 = math.sin(v30)
            v18 = -v42.Unit
                * (Magnitude_3 * Magnitude_3 * cdMax_2 * v15 * v15 * v28 * v46)
        else
            v18 = Vector3.new(0, 0, 0)
        end

        v44 = v47 + v18
        self._tailDrag = self._tailDrag + v18
    end

    local v48 = a3:VectorToWorldSpace(v43 + v11 + v44)
    v26 = self:_parasiteDrag(a2, a4, a6)
    self._parasiteBody = a3:VectorToObjectSpace(v26)

    return v48 + v26, v29, v43, v11, v44
end

local function profiled(...) -- Line: 3824
    debug.profileend()
    return ...
end

function u0.CalculateLift(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 3829; upvalues: profiled (val)
    debug.profilebegin("Plane.Wings")

    local v1 = a3:VectorToWorldSpace(a2)

    return profiled(a1:CalculateResultant(v1, a3, a6, a7, v1.Magnitude / a1.studsPerMeter * a1.mpsToKnots, a8))
end

function u0.CalculateDrag(a1, a2, a3, a4) -- Line: 3839
    return (Vector3.new(0, 0, 0))
end

function u0.IsStalled(a1) -- Line: 3843
    return a1._stalled
end

function u0:IsStallWarning() -- Line: 3852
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

local u172 = Color3.fromRGB(255, 50, 50)
local u177 = Color3.fromRGB(255, 176, 0)

function u0.UpdateStallWarning(a1, a2, a3) -- Line: 3868; upvalues: u172 (val), u177 (val)
    a1._wow = a3 == true

    if not a1:IsStallWarning() then
        if a1.stallWarning then
            a1.stallWarning.Parent:Destroy()

            a1.stallWarning = nil
        end

        a1.stallFlashTime = 0

        return
    end

    if not a1.stallWarning then
        local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
        local v1 = PlayerGui:FindFirstChild("StallWarning")

        if v1 then
            v1:Destroy()
        end

        v1 = Instance.new("ScreenGui")
        v1.Name = "StallWarning"
        v1.ResetOnSpawn = false
        v1.Parent = PlayerGui
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Size = UDim2.new(0, 200, 0, 50)
        TextLabel.Position = UDim2.new(0.5, -100, 0.3, 0)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Text = "STALL"
        TextLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
        TextLabel.TextSize = 36
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextStrokeTransparency = 0.5
        TextLabel.Parent = v1
        a1.stallWarning = TextLabel
    end

    local _stalled = a1._stalled
    a1.stallFlashTime = a1.stallFlashTime + a2
    local v2 = _stalled and u172 or u177
    a1.stallWarning.TextColor3 = v2
    a1.stallWarning.Visible = math.floor(a1.stallFlashTime * (if not _stalled then 2 else 4)) % 2
        == 0
end

return u0