-- Script path: game:GetService("ReplicatedStorage").PlaneHi.ILS
-- Decompile time: 35.34 ms

local u0 = {}
u0.__index = u0
local u1 = {L = "R", R = "L", C = "C"}

local function flatten(a1) -- Line: 108
    local v1 = Vector3.new(a1.X, 0, a1.Z)
    local Magnitude = v1.Magnitude

    return Magnitude > 0.0001 and v1 / Magnitude or nil
end

local function runwayNumber(a1) -- Line: 119
    local v1 = math.floor(((math.deg((math.atan2(a1.X, -a1.Z)))) + 360) % 360 / 10 + 0.5)

    if v1 == 0 then
        v1 = 36
    end

    return string.format("%02d", v1)
end

local function readMarker(a1) -- Line: 147; upvalues: u1 (val)
    local LookVector = a1.CFrame.LookVector
    local v1 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local Magnitude = v1.Magnitude
    local v2 = Magnitude > 0.0001 and v1 / Magnitude or nil

    if not v2 then
        return nil
    end

    local Z_3 = tonumber((a1:GetAttribute("length_studs"))) or a1.Size.Z
    local v3 = Z_3 * 0.5
    local Position = a1.Position
    local Attribute_2 = a1:GetAttribute("side")
    local v4 = u1[Attribute_2] and Attribute_2 or nil
    local Attribute_3 = a1:GetAttribute("pattern")
    local v5 = if Attribute_3 == "L" then
        Attribute_3 or nil
    else
        not (Attribute_3 ~= "R") and Attribute_3 or nil
    local v6 = {
        part = a1,
        halfWidth = a1.Size.X * 0.5,
        length = v3 * 2,
        gsDeg = a1:GetAttribute("glideslope_deg") or 3,
        locFull = a1:GetAttribute("loc_full_deg") or 2.5,
        gsFull = a1:GetAttribute("gs_full_deg") or 0.7,
        range = a1:GetAttribute("range_studs") or 12000,
        gates = a1:GetAttribute("gates") == true,
        patternAltM = a1:GetAttribute("pattern_alt_m") or 150,
    }

    local function endAt(a1, a2, a3, a4) -- Line: 174
        local v1 = {cf = CFrame.lookAt(a1, a1 + a2)}
        local v2 = math.floor(((math.deg((math.atan2(a2.X, -a2.Z)))) + 360) % 360 / 10 + 0.5)

        if v2 == 0 then
            v2 = 36
        end

        v1.number = string.format("%02d", v2)
        v1.side = a3
        v1.traffic = a4

        return v1
    end

    local v7 = {}
    local v8 = Position - v2 * v3
    local v9 = {cf = CFrame.lookAt(v8, v8 + v2)}
    local v10 = math.floor(((math.deg((math.atan2(v2.X, -v2.Z)))) + 360) % 360 / 10 + 0.5)

    if v10 == 0 then
        v10 = 36
    end

    v9.number = string.format("%02d", v10)
    v9.side = v4
    v9.traffic = v5
    local v11 = Position + v2 * v3
    local v12 = -v2
    local v13 = v4 and u1[v4]
    local v14 = v5 and u1[v5]
    v8 = {cf = CFrame.lookAt(v11, v11 + v12)}
    local v15 = math.floor(((math.deg((math.atan2(v12.X, -v12.Z)))) + 360) % 360 / 10 + 0.5)

    if v15 == 0 then
        v15 = 36
    end

    v8.number = string.format("%02d", v15)
    v8.side = v13
    v8.traffic = v14
    v7[1] = v9
    v7[2] = v8
    v6.ends = v7

    return v6
end

function u0.new(a1) -- Line: 190; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1._spm = a1 or 3.57
    v1.runways = {}
    v1._rw = nil
    v1._end = nil
    v1.dev = {}

    v1:Rescan()

    return v1
end

function u0:Rescan() -- Line: 202; upvalues: readMarker (val)
    local v1
    table.clear(self.runways)

    for i, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Name == "ILS" then
            v1 = readMarker(v)

            if v1 then
                table.insert(self.runways, v1)
            end
        end
    end

    return #self.runways
end

function u0.IsOnRunway(a1, a2, a3) -- Line: 233
    local v1, v2
    local v3 = a3 or 0

    for i, v in ipairs(a1.runways) do
        if v.part and v.part:GetAttribute("active") == false then
            continue
        end

        v2 = v.ends[1].cf:PointToObjectSpace(a2)
        v1 = -v2.Z

        if (math.abs(v2.X)) <= v.halfWidth + v3
            and -v3 <= v1
            and v1 <= v.length + v3 then
            return v
        end
    end

    return nil
end

local function scoreEnd(a1, a2, a3, a4) -- Line: 262
    local v1 = a2.cf:PointToObjectSpace(a3)

    if not (v1.Z <= 0) and not (a1.range < v1.Z) then
        local v2 = a2.cf:VectorToObjectSpace(a4)
        local v3 = math.deg((math.atan2(v2.X, -v2.Z)))

        if 90 < (math.abs(v3)) then
            return nil
        end

        return v1.Z + math.rad((math.abs(v3))) * 3400, v1, v3
    end

    return nil
end

function u0:_select(a2, a3) -- Line: 273; upvalues: scoreEnd (val)
    local v1, v2, v3
    local v4 = (1 / 0)
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil

    for i, v in ipairs(self.runways) do
        for i2, i3 in ipairs(v.ends) do
            v1, v2, v3 = scoreEnd(v, i3, v9, v10)

            if v1 and v1 < v4 then
                v4 = v1
                v5 = v
                v6 = i3
                v7 = v2
                v8 = v3
            end
        end
    end

    return v5, v6, v7, v8
end

function u0:_patternFallback(a2, a3) -- Line: 293
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7, v8 = a2, a3

    for i, v in ipairs(self.runways) do
        if v.ends[1].traffic then
            v1 = (v.ends[1].cf.Position + v.ends[2].cf.Position) * 0.5

            if Vector2.new(v7.X - v1.X, v7.Z - v1.Z).Magnitude
                <= v.range then
                for i2, i3 in ipairs(v.ends) do
                    v2 = i3.cf:VectorToObjectSpace(v8)
                    v3 = math.abs((math.atan2(v2.X, -v2.Z)))

                    if not v6 or v3 < v6 then
                        v4 = v
                        v5 = i3
                        v6 = v3
                    end
                end
            end
        end
    end

    if v5 then
        return v4, v5, v5.cf:PointToObjectSpace(v7)
    end
end

function u0.Update(a1, a2) -- Line: 315
    local _rw, v1, v2, v3, v4, v5
    debug.profilebegin("Plane.ILS:Update")

    local LookVector = a2.LookVector
    local v6 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local Magnitude = v6.Magnitude
    local v7 = Magnitude > 0.0001 and v6 / Magnitude or nil

    if not v7 then
        debug.profileend()
        return
    end

    _rw, v6, v2, v3 = a1:_select(a2.Position, v7)
    local _end = a1._end

    if _end and _end.traffic then
        v4 = _end.cf:PointToObjectSpace(a2.Position)

        if Vector2.new(v4.X, v4.Z).Magnitude <= a1._rw.range then
            if not _rw or _rw == a1._rw and v6 ~= _end and 30 < (math.abs(v3)) then
                _rw = a1._rw
                v6 = _end
                v2 = v4
            end
        end
    end

    if not _rw then
        v4, v5, v1 = a1:_patternFallback(a2.Position, v7)
        _rw = v4
        v6 = v5
        v2 = v1
    end

    if not _rw then
        a1._rw = nil
        a1._end = nil

        table.clear(a1.dev)
        debug.profileend()

        return
    end

    a1._rw = _rw
    a1._end = v6
    local Z_2 = v2.Z
    local X_2 = v2.X
    local Y = v2.Y
    local v8 = math.deg((math.atan2(X_2, (math.max(Z_2, 1)))))
    v3 = (math.deg((math.atan2(math.max(Y, 0), (math.max(Z_2, 1))))))
        - _rw.gsDeg
    v5 = false

    if Y > 8 then
        v5 = Z_2 > 1
    end

    v1 = v8 / _rw.locFull
    v8 = v5 and v3 / _rw.gsFull or 0
    local dev_2 = a1.dev
    dev_2.number = v6.number
    dev_2.side = v6.side
    dev_2.gsUsable = v5
    dev_2.locDots = math.clamp(v1, -2, 2)
    dev_2.gsDots = math.clamp(v8, -2, 2)
    dev_2.locPegged = 2 <= (math.abs(v1))
    dev_2.gsPegged = v5 and 2 <= (math.abs(v8))
    dev_2.gates = _rw.gates
    dev_2.distance = Z_2

    debug.profileend()
end

function u0.GetDev(a1) -- Line: 386
    return a1.dev
end

function u0.IsActive(a1) -- Line: 387
    return a1._rw ~= nil
end

function u0.GetRunwayCount(a1) -- Line: 388
    return #a1.runways
end

function u0.GetHalfWidth(a1) -- Line: 389
    return a1._rw and a1._rw.halfWidth
end

function u0.GetFinalLength(a1) -- Line: 390
    return 1500 * a1._spm
end

function u0.GetApproach(a1) -- Line: 397
    return a1._rw, a1._end
end

function u0.GateAt(a1, a2) -- Line: 406
    local _rw = a1._rw
    return a2 * math.tan((math.rad(_rw.gsDeg))),
        (math.max(a2 * math.tan((math.rad(_rw.locFull))), _rw.halfWidth)),
        (math.max(a2 * math.tan((math.rad(_rw.gsFull))), 5))
end

function u0:RunwayPoint(a2, a3, a4) -- Line: 421
    return self._end.cf * Vector3.new(a2, a4 or 0, -a3)
end

function u0.GetOutline(a1) -- Line: 429
    local _rw = a1._rw

    if not _rw then
        return nil
    end

    local _outline = a1._outline

    if not _outline then
        a1._outline = (table.create(4))
    end

    local halfWidth = _rw.halfWidth
    local length = _rw.length
    _outline[1] = (a1:RunwayPoint(-halfWidth, 0))
    _outline[2] = (a1:RunwayPoint(halfWidth, 0))
    _outline[3] = (a1:RunwayPoint(halfWidth, length))
    _outline[4] = (a1:RunwayPoint(-halfWidth, length))

    return _outline
end

function u0.GetPattern(a1) -- Line: 452
    local _rw = a1._rw
    local _end = a1._end

    if _rw and _end and _end.traffic then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16

        if _end.pattern then
            return _end.pattern
        end

        local _spm = a1._spm
        local v17 = if _end.traffic ~= "L" then 1 else -1
        local v18 = _rw.patternAltM * _spm
        local v19 = 1500 * _spm
        local v20 = 1500 * _spm * 0.7071067811865476
        local v21 = math.tan((math.rad(_rw.gsDeg)))
        local v22 = math.min(1500 * _spm, v18 / v21)
        local v23 = v22 * v21
        v21 = _rw.length * 0.5
        local v24 = {
            {v17 * (v19 + v20), v21 + v20, v18},
            {v17 * v19, v21, v18},
            {v17 * v19, -v22, v18},
            {0, -v22, v23},
            {0, 0, 0},
        }
        v23 = 400 * _spm
        local v25 = {v24[1]}
        local v26 = {v24[1]}
        local v27 = #v24 - 1
        local v28 = a1

        for i = 2, v27 do
            v1 = v24[i - 1]
            v2 = v24[i]
            v3 = v24[i + 1]
            v4 = v2[1] - v1[1]
            v5 = v2[2] - v1[2]
            v22 = math.sqrt(v4 * v4 + v5 * v5)
            v4 = v4 / v22
            v5 = v5 / v22
            v6 = v3[1] - v2[1]
            v7 = v3[2] - v2[2]
            v21 = math.sqrt(v6 * v6 + v7 * v7)
            v6 = v6 / v21
            v7 = v7 / v21
            v20 = math.acos((math.clamp(v4 * v6 + v5 * v7, -1, 1)))

            if not (v20 < 0.001) then
                v19 = math.tan(v20 * 0.5)
                v18 = math.min(v23 * v19, v22 * 0.45, v21 * 0.45)
                v17 = v18 / v19
                v19 = v2[3] + (v1[3] - v2[3]) * (v18 / v22)
                v13 = v2[3] + (v3[3] - v2[3]) * (v18 / v21)
                v8 = if not (0 < v4 * v7 - v5 * v6) then -1 else 1
                v9 = v2[1] - v4 * v18
                v10 = v2[2] - v5 * v18
                v11 = v9 - v5 * v8 * v17
                v12 = v10 + v4 * v8 * v17
                v18 = math.atan2(v10 - v12, v9 - v11)
                v10 = math.max(1, (math.ceil((math.deg(v20)) / 15)))

                for j = 0, v10 do
                    v9 = j / v10
                    v14 = v18 + v8 * v20 * v9
                    v15 = {
                        v11 + v17 * math.cos(v14),
                        v12 + v17 * math.sin(v14),
                        v19 + (v13 - v19) * v9,
                    }

                    table.insert(v25, v15)

                    v16 = v10 / 2

                    if j == math.floor(v16) then
                        table.insert(v26, v15)
                    end
                end
            else
                table.insert(v25, v2)
            end
        end

        table.insert(v25, v24[#v24])

        v27 = {}
        local v29 = {}

        for i2, v in ipairs(v25) do
            v7 = v[1]
            v8 = v[2]
            v9 = v[3]
            v27[i2] = (v28:RunwayPoint(v7, v8, v9))
        end

        for i3, k in ipairs(v26) do
            v5 = {
                v28:RunwayPoint(k[1], k[2], k[3]),
                (v28:RunwayPoint(k[1], k[2], 0)),
            }
            v29[i3] = v5
        end

        _end.pattern = {path = v27, posts = v29, altM = _rw.patternAltM}

        return _end.pattern
    end

    return nil
end

function u0.Destroy(a1) -- Line: 530
    table.clear(a1.runways)
    table.clear(a1.dev)

    a1._rw = nil
    a1._end = nil
    a1._outline = nil
end

return u0