-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Surfaces
-- Decompile time: 133.98 ms

local u0 = {}
u0.__index = u0
local u1 = {["Vertical Stabiliser"] = true, ["Vertical Stabilizer"] = true}
local u4 = {
    ["Horizontal Stabiliser"] = true,
    ["Horizontal Stabilizer"] = true,
    Tailplane = true,
    Stabilator = true,
}
local u9 = {{1, 0.55}, {0.6180339887498948, 0.25}, {1.4142135623730951, 0.2}}

local function surfaceChord(a1, a2) -- Line: 178
    local Size = a1.Size
    local v1 = {math.abs(a2.X), math.abs(a2.Y), (math.abs(a2.Z))}
    local v2 = {Size.X, Size.Y, Size.Z}
    local v3 = 0

    if v1[1] < 0.5 then
        v3 = math.max(v3, v2[1])
    end

    if v1[2] < 0.5 then
        v3 = math.max(v3, v2[2])
    end

    if v1[3] < 0.5 then
        v3 = math.max(v3, v2[3])
    end

    if v3 > 0 then
        return v3
    end

    table.sort(v2)

    return v2[2]
end

local function bodyChord(a1, a2) -- Line: 194
    return (math.abs(a1.XVector.Z)) * a2.X
        + (math.abs(a1.YVector.Z)) * a2.Y
        + (math.abs(a1.ZVector.Z)) * a2.Z
end

local function smoothstep01(a1) -- Line: 200
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local u22 = {
    Elevator = true,
    Aileron = true,
    Rudder = true,
    Flap = true,
    Spoiler = true,
    Airbrake = true,
}

local function parseSteps(a1) -- Line: 217
    if type(a1) == "string" and a1 ~= "" then
        local v1
        local v2 = {}

        for i in a1:gmatch("[^,%s]+") do
            v1 = tonumber(i)

            if v1 then
                table.insert(v2, v1)
            end
        end

        if #v2 == 0 then
            return nil
        end

        table.sort(v2)

        return v2
    end

    return nil
end

local function dragDeviceFullDeg(a1, a2) -- Line: 233
    if a1.deflection and a1.deflection ~= 0 then
        return (math.abs(a1.deflection))
    end

    if a1.steps and #a1.steps >= 2 then
        return a1.steps[#a1.steps]
    end

    return a2
end

function u0.new(a1, a2) -- Line: 239; upvalues: u0 (val), u22 (val), parseSteps (val), u1 (val), u4 (val)
    local Parent_2, Size, Size_2, Track, parentItem, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local v15 = setmetatable(
        {},
        u0
    )
    v15.model = a1
    v15.config = a2
    v15.items = {}
    v15.props = {}
    v15.detached = false
    local Parent = a1:FindFirstAncestorWhichIsA("Model") or a1.Parent

    if not Parent then
        return v15
    end

    for i, v in ipairs(Parent:GetDescendants()) do
        if v:IsA("BasePart") and u22[v.Name] then
            Track = v:FindFirstChild("Track")

            if Track and Track:IsA("Attachment") then
                table.insert(
                    v15.items,
                    {
                        part = v,
                        kind = v.Name,
                        hinge = Track.CFrame.Position,
                        axis = Track.CFrame.RightVector,
                        side = math.sign((a1.CFrame:PointToObjectSpace(v.Position)).X),
                        deflection = tonumber((v:GetAttribute("Deflection"))),
                        steps = parseSteps(v:GetAttribute("Steps")),
                    }
                )
            end
        end
    end

    local v16, v17 = a2, a1

    for i2, i3 in ipairs(Parent:GetDescendants()) do
        if i3:IsA("BasePart") and u1[i3.Name] then
            v14 = v17.CFrame:ToObjectSpace(i3.CFrame)
            v1 = {
                Vector3.new(1, 0, 0),
                Vector3.new(0, 1, 0),
                (Vector3.new(0, 0, 1)),
            }
            v2 = {i3.Size.X, i3.Size.Y, i3.Size.Z}
            v3 = 1
            v4 = -1
            v5 = 3
            v6 = -1

            for j = 1, 3 do
                v9 = v14:VectorToWorldSpace(v1[j])

                if v4 < math.abs(v9.Y) then
                    v3 = j
                    v4 = math.abs(v9.Y)
                end

                if v6 < math.abs(v9.Z) then
                    v5 = j
                    v6 = math.abs(v9.Z)
                end
            end

            if v5 == v3 then
                v5 = v3 % 3 + 1
            end

            v6 = if not (0 <= v14:VectorToWorldSpace(v1[v3]).Y) then -1 else 1
            table.insert(
                v15.items,
                {
                    kind = "Fin",
                    flex = true,
                    side = 0,
                    part = i3,
                    hinge = -v1[v3] * (v6 * 0.5 * v2[v3]),
                    axis = v1[v5],
                }
            )
        end
    end

    local function underProp(a1) -- Line: 319
        local Parent = a1.Parent

        while Parent do
            if Parent:IsA("BasePart") and Parent.Name == "Prop" then
                return true
            end

            Parent = Parent.Parent
        end

        return false
    end

    for i4, k in ipairs(Parent:GetDescendants()) do
        if k:IsA("BasePart") and k.Name == "Prop" and not underProp(k) then
            table.insert(
                v15.props,
                {
                    angle = 0,
                    part = k,
                    children = {},
                    blades = tonumber((k:GetAttribute("Blades"))),
                }
            )
        end
    end

    local v18 = {}

    for i5, n in ipairs(v15.items) do
        v18[n.part] = n
    end

    for i6, m in ipairs(v15.items) do
        Parent_2 = m.part.Parent

        while Parent_2 do
            if Parent_2 == Parent then
                break
            end

            if v18[Parent_2] then
                m.parentItem = v18[Parent_2]
                break
            end

            Parent_2 = Parent_2.Parent
        end
    end

    for i7, i52 in ipairs(Parent:GetDescendants()) do
        if i52:IsA("BasePart") and u4[i52.Name] and not v18[i52] then
            v1 = nil
            v2 = nil

            for i8, i62 in ipairs(v15.items) do
                if i62.flex and not i62.carried then
                    v7 = i62.part.CFrame:PointToObjectSpace(i52.Position)
                    v8 = i62.part.Size * 0.5
                    v10 = ((v7:Dot(-i62.hinge.Unit)) + i62.hinge.Magnitude)
                        / math.max(2 * i62.hinge.Magnitude, 0.001)
                    v9 = math.max((math.abs(v7.X)) - v8.X, 0)
                    v11 = math.max((math.abs(v7.Y)) - v8.Y, 0)
                    v12 = math.max((math.abs(v7.Z)) - v8.Z, 0)
                    v8 = math.sqrt(v9 * v9 + v11 * v11 + v12 * v12)
                    Size_2 = i52.Size

                    if v10 >= 0.4
                        and v8 <= math.max(Size_2.X, Size_2.Y, Size_2.Z) * 0.6 + 1 then
                        if not v2 or v8 < v2 then
                            v1 = i62
                            v2 = v8
                        end
                    end
                end
            end

            if v1 then
                v2 = {
                    flex = true,
                    carried = true,
                    hinge = Vector3.new(0, 0, 0),
                    axis = Vector3.new(1, 0, 0),
                    side = 0,
                    part = i52,
                    kind = i52.Name,
                    parentItem = v1,
                }
                table.insert(v15.items, v2)

                v18[i52] = v2
            end
        end
    end

    for i9, i72 in ipairs(v15.items) do
        if not i72.flex and not i72.parentItem then
            Size = i72.part.Size
            v1 = math.max(Size.X, Size.Y, Size.Z) * 0.6 + 1
            v2 = nil
            v3 = nil

            for i10, i82 in ipairs(v15.items) do
                if i82.flex then
                    v18 = i82.part.CFrame:PointToObjectSpace(i72.part.Position)
                    v8 = i82.part.Size * 0.5
                    v9 = math.max((math.abs(v18.X)) - v8.X, 0)
                    v10 = math.max((math.abs(v18.Y)) - v8.Y, 0)
                    v11 = math.max((math.abs(v18.Z)) - v8.Z, 0)
                    v8 = math.sqrt(v9 * v9 + v10 * v10 + v11 * v11)

                    if v8 <= v1 then
                        if not v3 or v8 < v3 then
                            v2 = i82
                            v3 = v8
                        end
                    end
                end
            end

            if v2 then
                i72.parentItem = v2
            end
        end
    end

    local function depth(a1) -- Line: 408
        local v1 = 0
        local parentItem = a1.parentItem

        while parentItem do
            v1 = v1 + 1
            parentItem = parentItem.parentItem
        end

        return v1
    end

    for i11, i92 in ipairs(v15.items) do
        v3 = 0
        parentItem = i92.parentItem

        while parentItem do
            v3 = v3 + 1
            parentItem = parentItem.parentItem
        end

        i92.depth = v3
    end

    v15._renderOrder = table.clone(v15.items)
    table.sort(
        v15._renderOrder,
        function(a1, a2) -- Line: 415
            return a1.depth < a2.depth
        end
    )

    for i12, i102 in ipairs(v15.items) do
        if i102.steps
            and #i102.steps > 0
            and i102.kind ~= "Spoiler"
            and i102.kind ~= "Airbrake" then
            v15.flapSteps = i102.steps
            break
        end
    end

    for i13, i112 in ipairs(v15.items) do
        if i112.kind == "Spoiler" and i112.steps then
            v1 = #i112.steps

            if v1 > 0 then
                v1 = v16.SURFACE_SPOILER_DEG or 55

                if not ((if not i112.deflection then
                    if not i112.steps then
                        v1
                    else
                        if not (#i112.steps >= 2) then v1 else i112.steps[#i112.steps]
                else
                    if i112.deflection ~= 0 then
                        math.abs(i112.deflection)
                    else
                        if not i112.steps then
                            v1
                        else
                            if not (#i112.steps >= 2) then
                                v1
                            else
                                i112.steps[#i112.steps])
                    > 0) then
                    break
                end

                v15._spoilerFlightFrac = math.clamp(i112.steps[1] / v13, 0, 1)
                break
            end
        end
    end

    for i14, i122 in ipairs(v15.items) do
        if i122.kind == "Spoiler" then
            v15._hasSpoiler = true
        end

        if i122.kind == "Airbrake" then
            v15._hasAirbrake = true
        end

        if i122.kind == "Flap" then
            v15._hasFlap = true
        end
    end

    return v15
end

function u0.GetFlapSteps(a1) -- Line: 452
    return a1.flapSteps
end

function u0.HasFlaps(a1) -- Line: 458
    local v1 = true

    if a1._hasFlap ~= true then
        v1 = a1.flapSteps ~= nil
    end

    return v1
end

function u0.HasSpoilers(a1) -- Line: 464
    return a1._hasSpoiler == true
end

function u0.GetSpoilerFlightFraction(a1) -- Line: 466
    return a1._spoilerFlightFrac
end

function u0.HasAirbrake(a1) -- Line: 467
    return a1._hasAirbrake == true
end

function u0.SetDragDevices(a1, a2, a3) -- Line: 472
    a1._spoiler = math.clamp(a2 or 0, 0, 1)
    a1._airbrake = math.clamp(a3 or 0, 0, 1)
end

function u0.SetBuffetSource(a1, a2, a3) -- Line: 483
    a1._buffetWings = a2
    a1._buffetWeights = a3 or {}
    a1._buffetMapped = false
end

function u0.SetBuffetFlow(a1, a2, a3, a4, a5) -- Line: 496
    a1._qVne = math.max(a2 or 0, 0)
    a1._qStall = math.max(a3 or 0, 0)
    a1._tas = math.max(a4 or 0, 0)
    a1._airframe = a5
end

function u0:_mapBuffetHosts() -- Line: 508; upvalues: surfaceChord (val)
    local _buffetChord, _ipairs, _ipairs_2, ailParts, flapParts, part, restCF, v1, v2, v3
    self._buffetMapped = true
    local _buffetWings = self._buffetWings
    local Panels = _buffetWings and _buffetWings.GetPanels and _buffetWings:GetPanels() or {}
    local CFrame_2 = self.model.CFrame
    local u322 = {}

    for i, v in ipairs(self.items) do
        u322[v.part] = v
    end

    local function relOf(a1) -- Line: 515; upvalues: u322 (val), CFrame_2 (val)
        local v1 = u322[a1]
        return v1 and v1.restCF or CFrame_2:ToObjectSpace(a1.CFrame)
    end

    local v4 = {}

    local function panelChord(a1) -- Line: 524; upvalues: u322 (val), CFrame_2 (val)
        if a1.part and a1.part.Parent then
            local Size_2, Size_3, part_2, restCF_2, restCF_3, v1, v2
            local part = a1.part
            local v3 = u322[part]
            local restCF = v3 and v3.restCF or CFrame_2:ToObjectSpace(part.CFrame)
            local Size = a1.part.Size
            local v4 = (math.abs(restCF.XVector.Z)) * Size.X
                + (math.abs(restCF.YVector.Z)) * Size.Y
                + (math.abs(restCF.ZVector.Z)) * Size.Z
            local v5 = 0
            local _ipairs = ipairs
            local ailParts = a1.ailParts or {}

            for i, v in _ipairs(ailParts) do
                if v.Parent then
                    v1 = u322[v]
                    restCF_3 = v1 and v1.restCF or CFrame_2:ToObjectSpace(v.CFrame)
                    Size_3 = v.Size
                    v5 = math.max(v5, (math.abs(restCF_3.XVector.Z)) * Size_3.X + (math.abs(restCF_3.YVector.Z)) * Size_3.Y + (math.abs(restCF_3.ZVector.Z)) * Size_3.Z)
                end
            end

            local _ipairs_2 = ipairs
            local flapParts = a1.flapParts or {}

            for i2, i3 in _ipairs_2(flapParts) do
                if i3.part and i3.part.Parent then
                    part_2 = i3.part
                    v2 = u322[part_2]
                    restCF_2 = v2 and v2.restCF or CFrame_2:ToObjectSpace(part_2.CFrame)
                    Size_2 = i3.part.Size
                    v5 = math.max(v5, (math.abs(restCF_2.XVector.Z)) * Size_2.X + (math.abs(restCF_2.YVector.Z)) * Size_2.Y + (math.abs(restCF_2.ZVector.Z)) * Size_2.Z)
                end
            end

            return v4 + v5
        end

        return nil
    end

    local v5 = 0
    local v6 = 0

    for i2, i3 in ipairs(Panels) do
        _ipairs = ipairs
        ailParts = i3.ailParts or {}

        for i4, j in _ipairs(ailParts) do
            v4[j] = i3
        end

        _ipairs_2 = ipairs
        flapParts = i3.flapParts or {}

        for i5, k in _ipairs_2(flapParts) do
            if k.part then
                v4[k.part] = i3
            end
        end

        i3._buffetChord = panelChord(i3)

        if i3._buffetChord then
            v1 = i3.w or 1
            v5 = v5 + v1 * i3._buffetChord
            v6 = v6 + v1
        end
    end

    local WING_CHORD = self.config.WING_CHORD or v6 > 0 and v5 / v6 or nil
    self._wingChord = WING_CHORD

    for i6, n in ipairs(self.items) do
        n.chord = surfaceChord(n.part, n.axis)
        v6 = n.chord / 0.3
        n.host = nil

        if n.kind == "Aileron" then
            v5 = v4[n.part]

            if not v5 and n.side ~= 0 then
                part = n.part
                v2 = u322[part]
                restCF = v2 and v2.restCF or CFrame_2:ToObjectSpace(part.CFrame)
                v1 = nil

                for i7, m in ipairs(Panels) do
                    if m.x then
                        v3 = math.sign(m.x)

                        if v3 == n.side then
                            v3 = math.abs(m.x - restCF.Position.X)

                            if not v1 or v3 < v1 then
                                v5 = m
                                v1 = v3
                            end
                        end
                    end
                end
            end

            n.host = v5
            _buffetChord = v5 and v5._buffetChord or self._wingChord or v6
            n.hostChord = _buffetChord
        elseif n.kind == "Flap" then
            v5 = v4[n.part]

            if not v5 and n.side ~= 0 then
                part = n.part
                v2 = u322[part]
                restCF = v2 and v2.restCF or CFrame_2:ToObjectSpace(part.CFrame)
                v1 = nil

                for i8, i52 in ipairs(Panels) do
                    if i52.x then
                        v3 = math.sign(i52.x)

                        if v3 == n.side then
                            v3 = math.abs(i52.x - restCF.Position.X)

                            if not v1 or v3 < v1 then
                                v5 = i52
                                v1 = v3
                            end
                        end
                    end
                end
            end

            n.host = v5
            _buffetChord = v5 and v5._buffetChord or self._wingChord or v6
            n.hostChord = _buffetChord
        elseif n.kind == "Spoiler" then
            v5 = v4[n.part]

            if not v5 and n.side ~= 0 then
                part = n.part
                v2 = u322[part]
                restCF = v2 and v2.restCF or CFrame_2:ToObjectSpace(part.CFrame)
                v1 = nil

                for i9, i62 in ipairs(Panels) do
                    if i62.x then
                        v3 = math.sign(i62.x)

                        if v3 == n.side then
                            v3 = math.abs(i62.x - restCF.Position.X)

                            if not v1 or v3 < v1 then
                                v5 = i62
                                v1 = v3
                            end
                        end
                    end
                end
            end

            n.host = v5
            _buffetChord = v5 and v5._buffetChord or self._wingChord or v6
            n.hostChord = _buffetChord
        end

        n.sectionChord = v6
    end
end

function u0:_updateBuffet(a2) -- Line: 582
    local _buffetWings = self._buffetWings
    local v1 = self._tas or 0

    if _buffetWings and not (v1 <= 0) then
        local host, hostChord, kind, v2, v3, v4, v5, v6, v7, v8

        if not self._buffetMapped then
            self:_mapBuffetHosts()
        end

        local ControlFlow = _buffetWings.GetControlFlow and _buffetWings:GetControlFlow() or nil
        local tailSep = ControlFlow and ControlFlow.tailSep or 0
        local v9 = 0

        if _buffetWings.GetTailShielding then
            v9 = math.clamp((_buffetWings:GetTailShielding() or 0) * (ControlFlow and ControlFlow.wingSep or 1), 0, 1)
        end

        local _buffetWeights = self._buffetWeights or {}
        local v10 = (math.clamp(self._qStall or 0, 0, 1) * 0.017453292519943295
            + math.clamp(self._qVne or 0, 0, 1) * 0.03490658503988659)
            * (self.config.BUFFET_SURFACE_GAIN or 1.5)
        local _wingChord = self._wingChord
        local _airframe = self._airframe
        local v11 = 0
        local v12 = 0

        if _airframe then
            local v13 = _airframe.stall or 0
            local v14 = _airframe.overspeed or 0
            local v15 = _airframe.mach or 0
            v11 = math.min(math.sqrt(v13 * v13 + v14 * v14 + v15 * v15), 1)
                * 0.6
            v12 = math.clamp(_airframe.flutter or 0, 0, 1)
        end

        local v16, v17 = self, a2

        for i, v in ipairs(self.items) do
            kind = v.kind
            v2 = 0
            hostChord = nil

            if v.host then
                host = v.host

                if not host.destroyed then
                    v2 = host.sep or 0
                    hostChord = v.hostChord
                end
            elseif kind ~= "Elevator" then
                if kind == "Rudder" then
                    v2 = v9
                    hostChord = _wingChord or v.sectionChord
                end
            elseif not (tailSep <= v9) then
                v2 = tailSep
                hostChord = v.sectionChord
            else
                v2 = v9
                hostChord = _wingChord or v.sectionChord
            end

            v3 = 0

            if kind == "Spoiler" then
                v3 = (v.deployFrac or 0) * (_buffetWeights.spoiler or 0)
            elseif kind == "Airbrake" then
                v3 = (v16._airbrake or 0) * (_buffetWeights.airbrake or 0)
            elseif kind == "Flap" or v.steps and kind ~= "Spoiler" and kind ~= "Airbrake" then
                v3 = (math.clamp(v17 or 0, 0, 1)) * (_buffetWeights.flap or 0)
            end

            v8 = (v.chord or 0) * math.abs((math.sin(v.angle or 0)))
            v4 = math.min(math.sqrt(v2 * v2 + v3 * v3 + v11 * v11), 1)
            v5 = if not (v2 <= v3) then
                if not (v11 <= v2) then
                    v.hostChord or v.sectionChord or v8
                else
                    hostChord or v8
            else
                if v11 <= v3 then
                    v8
                else
                    if not (v11 <= v2) then
                        v.hostChord or v.sectionChord or v8
                    else
                        hostChord or v8
            v3 = v5 > 0.001 and math.min(0.2 * v1 / v5, 25) or 25
            v5 = v12 * 2

            if v.flex then
                v4 = if not v.carried then v11 * 0.35 else 0
                v5 = if not v.carried then v5 * 0.35 else 0
            end

            v7 = (v4 + v5) * v10
            v.shakeAmp = math.min(v7, 0.15707963267948966)
            v6 = v5 > 0 and v5 / (v4 + v5) or 0
            v.shakePure = v6
            v.shakeHz = v3 + (9 - v3) * v.shakePure
        end

        return
    end

    for i2, i3 in ipairs(self.items) do
        i3.shakeAmp = 0
    end
end

function u0:_shakeSample(a2, a3, a4) -- Line: 685; upvalues: u9 (val)
    local ph_2, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = a2.shakeAmp or 0

    if v9 <= 1e-06 then
        a2._bst = nil
        return 0
    end

    local _rng = self._rng

    if not _rng then
        self._rng = (Random.new())
    end

    local _bst = a2._bst

    if not _bst then
        _bst = {j = 0, ph = {}}
        v7 = #u9

        for i = 1, v7 do
            _bst.ph[i] = _rng:NextNumber() * 2 * 3.141592653589793
        end

        a2._bst = _bst
    end

    if a3 <= 0 then
        return a2.shake or 0
    end

    local parentItem = a2.parentItem

    while parentItem do
        if parentItem.flex and parentItem._bst then
            break
        end

        parentItem = parentItem.parentItem
    end

    if parentItem then
        v8 = v1.shakePure or 0

        if v8 > 0 then
            _bst.ph[1] = parentItem._bst.ph[1]
            v8 = (v1.shakeHz or 0) * u9[1][1]
            _bst.ph[1] = (_bst.ph[1] - 6.283185307179586 * v8 * v5) % 6.283185307179586
        end
    end

    v7 = 0.4 * v10
    v8 = 0
    local v11 = 0
    local v12 = v1.shakePure or 0

    for i2, v in ipairs(u9) do
        v2 = (v1.shakeHz or 0) * v[1]
        ph_2 = _bst.ph
        v6 = _bst.ph[i2]
        ph_2[i2] = (v6 + 6.283185307179586 * v2 * v5) % 6.283185307179586
        v3 = not (i2 ~= 1) and v[2] + (1 - v[2]) * v12 or v[2] * (1 - v12)
        v6 = math.clamp((v2 - 0.75 * v7) / (0.25 * v7), 0, 1)
        v4 = 1 - v6 * v6 * (3 - 2 * v6)
        v8 = v8 + v4 * v3 * math.sin(_bst.ph[i2])
        v11 = v11 + (1 - v4 * v4) * v3 * v3 * 0.5
    end

    if not (v11 > 1e-09) then
        _bst.j = 0
    else
        v12 = 1 - math.exp(-6.283185307179586 * v7 * v5)
        _bst.j = _bst.j + v12 * ((_rng:NextNumber() * 2 - 1) * 1.7320508075688772 - _bst.j)
        v8 = v8 + (math.sqrt(v11)) * _bst.j / math.sqrt(v12 / (2 - v12))
    end

    return (math.clamp(v9 * v8, -v9, v9))
end

function u0:_detach() -- Line: 749
    local Anchored, CanCollide, CanQuery, CanTouch, Parent_2, Size, X, Y, _ipairs, _ipairs_2, _ipairs_3, part, part_5,
        part_6, part_7, part_8, part_9, v1, v2, v3, v4, v5, v6, v7

    if self.detached then
        return
    end

    self.detached = true
    local Parent = self.model:FindFirstAncestorWhichIsA("Model") or self.model.Parent
    local v8 = {}

    if not Parent then
        v1 = self
    else
        local Part0, Part1
        v1 = self

        for i, v in ipairs(Parent:GetDescendants()) do
            if v:IsA("JointInstance") or v:IsA("WeldConstraint") then
                if v.Part0 then
                    Part0 = v.Part0
                    v7 = v8[v.Part0] or {}
                    v8[Part0] = v7

                    table.insert(v8[v.Part0], v)
                end

                if v.Part1 then
                    Part1 = v.Part1
                    v7 = v8[v.Part1] or {}
                    v8[Part1] = v7

                    table.insert(v8[v.Part1], v)
                end
            end
        end
    end

    for i2, i3 in ipairs(v1.props) do
        part_5 = i3.part
        i3.restCF = v1.model.CFrame:ToObjectSpace(part_5.CFrame)
        Size = part_5.Size
        v7 = if not (Size.X < Size.Y) then
            if not (Size.Y < Size.Z) then
                Vector3.new(0, 0, 1)
            else
                Vector3.new(0, 1, 0)
        else
            if not (Size.X < Size.Z) then
                if not (Size.Y < Size.Z) then
                    Vector3.new(0, 0, 1)
                else
                    Vector3.new(0, 1, 0)
            else
                Vector3.new(1, 0, 0)
        i3.axis = v7

        if not i3.blades then
            X = Size.X
            Y = Size.Y

            if i3.axis == Vector3.new(1, 0, 0) then
                X = Size.Y
                Y = Size.Z
            elseif i3.axis == Vector3.new(0, 1, 0) then
                X = Size.X
                Y = Size.Z
            end

            v3 = if not ((math.min(X, Y)) / math.max(X, Y, 0.001) < 0.5) then 3 else 2
            i3.blades = v3
        end

        v2 = math.floor(i3.blades)
        i3.blades = math.max(v2, 1)
        i3.pivot = part_5.PivotOffset.Position
        i3.restPivot = i3.restCF * CFrame.new(i3.pivot)
        i3.pivotInv = CFrame.new(-i3.pivot)
        Anchored = part_5.Anchored
        CanCollide = part_5.CanCollide
        i3.wasAnchored = Anchored
        i3.wasCanCollide = CanCollide
        CanTouch = part_5.CanTouch
        CanQuery = part_5.CanQuery
        i3.wasCanTouch = CanTouch
        i3.wasCanQuery = CanQuery

        for i4, j in ipairs(part_5:GetDescendants()) do
            if j:IsA("BasePart") then
                table.insert(
                    i3.children,
                    {
                        part = j,
                        offset = part_5.CFrame:ToObjectSpace(j.CFrame),
                        wasAnchored = j.Anchored,
                        wasCanCollide = j.CanCollide,
                        wasCanTouch = j.CanTouch,
                        wasCanQuery = j.CanQuery,
                        wasTransparency = j.Transparency,
                        fade = j.Name == "PropFade",
                    }
                )

                if j.Name == "PropFade" then
                    i3.hasFade = true
                end
            end
        end

        i3.wasTransparency = part_5.Transparency
        _ipairs_2 = ipairs
        v2 = v8[part_5] or {}

        for i5, k in _ipairs_2(v2) do
            k:Destroy()
        end

        part_5.Anchored = true
        part_5.CanCollide = false
        part_5.CanTouch = false
        part_5.CanQuery = false

        for i6, n in ipairs(i3.children) do
            _ipairs_3 = ipairs
            v4 = v8[n.part] or {}

            for i7, m in _ipairs_3(v4) do
                m:Destroy()
            end

            part_6 = n.part
            part_7 = n.part
            part_6.Anchored = true
            part_7.CanCollide = false
            part_8 = n.part
            part_9 = n.part
            part_8.CanTouch = false
            part_9.CanQuery = false
        end
    end

    v1._propParts = {}
    v1._propCFs = {}

    for i8, i52 in ipairs(v1.props) do
        table.insert(v1._propParts, i52.part)

        for i9, i62 in ipairs(i52.children) do
            table.insert(v1._propParts, i62.part)
        end
    end

    for i10, i72 in ipairs(v1.items) do
        part = i72.part
        i72.restCF = v1.model.CFrame:ToObjectSpace(part.CFrame)

        if i72.parentItem then
            v2 = v1.model.CFrame:ToObjectSpace(i72.parentItem.part.CFrame):Inverse()
            i72.relCF = v2 * i72.restCF
        end

        if not i72.flex then
            i72.wasAnchored = part.Anchored
            i72.wasCanCollide = part.CanCollide
            i72.wasCanTouch = part.CanTouch
            i72.wasCanQuery = part.CanQuery
            _ipairs = ipairs
            v2 = v8[part] or {}

            for i11, i82 in _ipairs(v2) do
                i82:Destroy()
            end

            part.Anchored = true
            part.CanCollide = false
            part.CanTouch = false
            part.CanQuery = false
        else
            v7 = part:Clone()

            for i12, i92 in ipairs(v7:GetDescendants()) do
                if i92:IsA("BasePart")
                    or i92:IsA("JointInstance")
                    or i92:IsA("Constraint")
                    or i92:IsA("Attachment")
                    or i92:IsA("LuaSourceContainer") then
                    i92:Destroy()
                end
            end

            v7.Name = part.Name .. "_flex"
            v7.Anchored = true
            v7.CanCollide = false
            v7.CanTouch = false
            v7.CanQuery = false
            v7.Massless = true

            v7:ClearAllChildren()

            for i13, i102 in ipairs(part:GetChildren()) do
                if i102:IsA("Decal")
                    or i102:IsA("Texture")
                    or i102:IsA("SpecialMesh")
                    or i102:IsA("DataModelMesh") then
                    i102:Clone().Parent = v7
                end
            end

            v7.Parent = part.Parent
            part.LocalTransparencyModifier = 1
            i72.src = part
            i72.part = v7
            i72.children = {}
            v2 = {}

            for i14, i112 in ipairs(v1.items) do
                v2[i112.part] = true
            end

            for i15, i122 in ipairs(part:GetDescendants()) do
                if i122:IsA("BasePart") and not v2[i122] then
                    v5 = false
                    Parent_2 = i122.Parent

                    while Parent_2 do
                        if Parent_2 == part then
                            break
                        end

                        if v2[Parent_2] then
                            v5 = true
                            break
                        end

                        Parent_2 = Parent_2.Parent
                    end

                    if not v5 then
                        v6 = i122:Clone()

                        for i16, i132 in ipairs(v6:GetDescendants()) do
                            if i132:IsA("BasePart")
                                or i132:IsA("JointInstance")
                                or i132:IsA("Constraint")
                                or i132:IsA("Attachment")
                                or i132:IsA("LuaSourceContainer") then
                                i132:Destroy()
                            end
                        end

                        v6.Name = i122.Name .. "_flex"
                        v6.Anchored = true
                        v6.CanCollide = false
                        v6.CanTouch = false
                        v6.CanQuery = false
                        v6.Massless = true
                        v6.Parent = v7
                        i122.LocalTransparencyModifier = 1

                        table.insert(
                            i72.children,
                            {
                                src = i122,
                                part = v6,
                                offset = part.CFrame:ToObjectSpace(i122.CFrame),
                            }
                        )
                    end
                end
            end
        end
    end
end

function u0:_propDir(a2) -- Line: 928
    local part = a2.part and a2.part:GetAttribute("SpinDirection")

    if type(part) == "number" and part ~= 0 then
        if part > 0 then
            return 1
        end

        return -1
    end

    if 0 <= (self.config.PROP_DIRECTION or 1) then
        return 1
    end

    return -1
end

function u0.GetPropDirection(a1) -- Line: 939
    local v1 = 0
    local v2 = 0
    local _ipairs = ipairs
    local props = a1.props or {}

    for i, v in _ipairs(props) do
        if v.part and v.part.Parent then
            v1 = v1 + 1
            v2 = v2 + a1:_propDir(v)
        end
    end

    return v1 > 0 and v2 / v1 or nil
end

function u0.Render(a1) -- Line: 951
    local _ipairs_2, children, parentItem, part, part_2, v1, v2, v3, v4, v5
    local CFrame_2 = a1.model.CFrame
    local _propParts = a1._propParts
    local _propCFs = a1._propCFs

    if _propParts and #_propParts > 0 then
        v5 = 0

        for i, v in ipairs(a1.props) do
            v1 = CFrame_2 * v.restPivot * CFrame.fromAxisAngle(v.axis, v.angle)
                * v.pivotInv
            v5 = v5 + 1
            _propCFs[v5] = v1

            for i2, i3 in ipairs(v.children) do
                v5 = v5 + 1
                _propCFs[v5] = v1 * i3.offset
            end
        end

        if not pcall(workspace.BulkMoveTo, workspace, _propParts, _propCFs, Enum.BulkMoveMode.FireCFrameChanged) then
            for i4, j in ipairs(_propParts) do
                if j.Parent then
                    j.CFrame = _propCFs[i4]
                end
            end
        end
    end

    local v6 = os.clock()
    local v7 = a1._lastRenderT and math.clamp(v6 - a1._lastRenderT, 0, 0.1) or 0
    a1._lastRenderT = v6

    if v7 > 0 then
        v6 = 1 / v7
        v5 = a1._fps and a1._fps + (v6 - a1._fps) * math.min(1, v7 / 0.5)
            or v6
        a1._fps = v5
    end

    v5 = a1._fps or 60
    local _surfParts = a1._surfParts
    local _surfCFs = a1._surfCFs

    if not _surfParts then
        a1._surfParts = {}
        a1._surfCFs = {}
    end

    local v8 = 0
    local _ipairs = ipairs
    local _renderOrder = a1._renderOrder or a1.items

    for i5, k in _ipairs(_renderOrder) do
        if k.flex and k.src and not k.src.Parent and k.part.Parent then
            k.part:Destroy()
        end

        if k.restCF and k.part.Parent then
            k.shake = a1:_shakeSample(k, v7, v5)
            v2 = (CFrame.new(k.hinge))
                * CFrame.fromAxisAngle(k.axis, (k.angle or 0) + k.shake)
                * CFrame.new(-k.hinge)
            parentItem = k.parentItem

            if not parentItem or not parentItem.poseCF or not k.relCF then
                k.poseCF = k.restCF * v2
            else
                k.poseCF = parentItem.poseCF * k.relCF * v2
            end

            v8 = v8 + 1
            part = k.part
            v3 = CFrame_2 * k.poseCF
            _surfParts[v8] = part
            _surfCFs[v8] = v3
            _ipairs_2 = ipairs
            children = k.children or {}

            for i6, n in _ipairs_2(children) do
                if n.part.Parent then
                    v8 = v8 + 1
                    part_2 = n.part
                    v4 = CFrame_2 * k.poseCF * n.offset
                    _surfParts[v8] = part_2
                    _surfCFs[v8] = v4
                end
            end
        end
    end

    v1 = #_surfParts
    local v9 = v8 + 1

    for m = v1, v9, -1 do
        _surfParts[m] = nil
        _surfCFs[m] = nil
    end

    if v8 > 0
        and not pcall(workspace.BulkMoveTo, workspace, _surfParts, _surfCFs, Enum.BulkMoveMode.FireCFrameChanged) then
        for i52 = 1, v8 do
            if _surfParts[i52].Parent then
                _surfParts[i52].CFrame = _surfCFs[i52]
            end
        end
    end
end

function u0:UpdateProps(a2, a3) -- Line: 1043
    local v1, v2, v3
    self:_detach()

    local function rpmOf(a1) -- Line: 1057; upvalues: a2 (val)
        if type(a2) == "function" then
            return a2(a1.part) or 0
        end

        return a2
    end

    if a2 and a3 and a3 > 0 then
        local v4, v5, v6, v7, v8

        for i, v in ipairs(self.props) do
            v3 = if not (0 <= (self:_propDir(v))) then 1 else -1
            v1 = (self.config.PROP_MAX_RPS or 30)
                * math.clamp(if type(a2) ~= "function" then a2 else a2(v.part) or 0, 0, 1)
                * 2
                * 3.141592653589793
                * v8
            v4 = 6.283185307179586 / v.blades
            v2 = v1

            if v4 * 0.5 <= v1 then
                v5 = (v1 + v4 * 0.5) % v4 - v4 * 0.5
                v6 = 0.06 * v4

                if math.abs(v5) < v6 then
                    v7 = v1 - v5
                    v2 = v7 + (v5 < 0 and -v6 or v6)
                end
            end

            v.angle = (v.angle + v3 * v2) % 6.283185307179586
        end
    end

    if a2 then
        local _fadeF

        for i2, i3 in ipairs(self.props) do
            if i3.hasFade then
                v3 = math.clamp(if type(a2) ~= "function" then a2 else a2(i3.part) or 0, 0, 1)
                    ^ 0.5
                _fadeF = i3._fadeF

                if not _fadeF then
                    i3._fadeF = v3
                    v1 = 1 - v3 * 0.98
                    v2 = i3.wasTransparency or 0
                    i3.part.Transparency = v2 + (math.max(0.8, v2) - v2) * v3

                    for i4, j in ipairs(i3.children) do
                        if j.fade then
                            j.part.Transparency = v1
                        end
                    end
                else
                    v1 = math.abs(v3 - _fadeF)

                    if v1 >= 0.005 then
                        i3._fadeF = v3
                        v1 = 1 - v3 * 0.98
                        v2 = i3.wasTransparency or 0
                        i3.part.Transparency = v2 + (math.max(0.8, v2) - v2) * v3

                        for i5, k in ipairs(i3.children) do
                            if k.fade then
                                k.part.Transparency = v1
                            end
                        end
                    elseif v3 == 0 then
                        if v3 ~= _fadeF then
                            i3._fadeF = v3
                            v1 = 1 - v3 * 0.98
                            v2 = i3.wasTransparency or 0
                            i3.part.Transparency = v2 + (math.max(0.8, v2) - v2) * v3

                            for i6, n in ipairs(i3.children) do
                                if n.fade then
                                    n.part.Transparency = v1
                                end
                            end
                        end
                    elseif v3 == 1 and v3 ~= _fadeF then
                        i3._fadeF = v3
                        v1 = 1 - v3 * 0.98
                        v2 = i3.wasTransparency or 0
                        i3.part.Transparency = v2 + (math.max(0.8, v2) - v2) * v3

                        for i7, m in ipairs(i3.children) do
                            if m.fade then
                                m.part.Transparency = v1
                            end
                        end
                    end
                end
            end
        end
    end
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7) -- Line: 1115
    local v1, v2, v3, v4, v5, v6, v7
    debug.profilebegin("Plane.Surfaces:Update")
    a1:_detach()
    a1:UpdateProps(a6, a7)

    local config = a1.config
    local rad = math.rad
    local v8 = rad(config.SURFACE_ELEVATOR_DEG or 25)
    local v9 = rad(config.SURFACE_AILERON_DEG or 20)
    local v10 = rad(config.SURFACE_RUDDER_DEG or 25)
    local v11 = rad(config.SURFACE_FLAP_DEG or 40)
    local v12, v13, v14, v15, v16 = a5, a1, a2, a3, a4

    for i, v in ipairs(a1.items) do
        v1 = v.deflection and 0 < v.deflection and rad(v.deflection) or nil
        v2 = 0

        if v.kind == "Elevator" then
            v2 = -(v14 or 0) * (v1 or v8)
        elseif v.kind == "Aileron" then
            v2 = (not (v.side == 0) and v.side or 1) * (v15 or 0) * (v1 or v9)
        elseif v.kind == "Rudder" then
            v2 = (v16 or 0) * (v1 or v10)
        elseif v.kind ~= "Flap" then
            if v.kind == "Spoiler" then
                v3 = math.clamp(-(not (v.side == 0) and v.side or 1) * (v15 or 0) * (config.SPOILERON_GAIN or 0), 0, 1)
                v4 = math.clamp((v13._spoiler or 0) + v3, 0, 1)
                v.deployFrac = v4
                v5 = -v4
                v7 = config.SURFACE_SPOILER_DEG or 55
                v2 = v5
                    * rad(if not v.deflection then if not v.steps then v7 else if not (#v.steps >= 2) then v7 else v.steps[#v.steps] else if v.deflection ~= 0 then math.abs(v.deflection) else if not v.steps then v7 else if not (#v.steps >= 2) then v7 else v.steps[#v.steps])
            elseif v.kind == "Airbrake" then
                v3 = v13._airbrake or 0
                v6 = config.SURFACE_AIRBRAKE_DEG or 60
                v2 = v3
                    * rad(if not v.deflection then if not v.steps then v6 else if not (#v.steps >= 2) then v6 else v.steps[#v.steps] else if v.deflection ~= 0 then math.abs(v.deflection) else if not v.steps then v6 else if not (#v.steps >= 2) then v6 else v.steps[#v.steps])
            end
        elseif not v.steps then
            v2 = (v12 or 0) * (v1 or v11)
        elseif v.kind == "Spoiler" then
            v3 = math.clamp(-(not (v.side == 0) and v.side or 1) * (v15 or 0) * (config.SPOILERON_GAIN or 0), 0, 1)
            v4 = math.clamp((v13._spoiler or 0) + v3, 0, 1)
            v.deployFrac = v4
            v5 = -v4
            v7 = config.SURFACE_SPOILER_DEG or 55
            v2 = v5
                * rad(if not v.deflection then if not v.steps then v7 else if not (#v.steps >= 2) then v7 else v.steps[#v.steps] else if v.deflection ~= 0 then math.abs(v.deflection) else if not v.steps then v7 else if not (#v.steps >= 2) then v7 else v.steps[#v.steps])
        elseif v.kind == "Airbrake" then
            v3 = v13._airbrake or 0
            v6 = config.SURFACE_AIRBRAKE_DEG or 60
            v2 = v3
                * rad(if not v.deflection then if not v.steps then v6 else if not (#v.steps >= 2) then v6 else v.steps[#v.steps] else if v.deflection ~= 0 then math.abs(v.deflection) else if not v.steps then v6 else if not (#v.steps >= 2) then v6 else v.steps[#v.steps])
        end

        if v.steps and v.kind ~= "Spoiler" and v.kind ~= "Airbrake" then
            v2 = v2 + (v12 or 0) * (v1 or rad(v.steps[#v.steps]))
        end

        v.angle = v2
    end

    v13:_updateBuffet(v12)
    debug.profileend()
end

function u0:Destroy() -- Line: 1195
    local WeldConstraint, WeldConstraint_2, WeldConstraint_3, _ipairs_2, _ipairs_3, children, children_2, part,
        part_2, part_3, wasTransparency
    local _ipairs = ipairs
    local props = self.props or {}
    local v1 = self

    for i, v in _ipairs(props) do
        part_2 = v.part

        if part_2.Parent and v.restCF then
            part_2.CFrame = v1.model.CFrame * v.restCF
            part_2.Anchored = v.wasAnchored or false
            part_2.CanCollide = v.wasCanCollide
            part_2.CanTouch = v.wasCanTouch
            part_2.CanQuery = v.wasCanQuery

            if v.wasTransparency then
                part_2.Transparency = v.wasTransparency
            end

            WeldConstraint_2 = Instance.new("WeldConstraint")
            WeldConstraint_2.Part0 = v1.model
            WeldConstraint_2.Part1 = part_2
            WeldConstraint_2.Parent = part_2
            _ipairs_3 = ipairs
            children_2 = v.children or {}

            for i2, i3 in _ipairs_3(children_2) do
                part_3 = i3.part

                if part_3.Parent then
                    part_3.CFrame = part_2.CFrame * i3.offset
                    wasTransparency = i3.wasTransparency or part_3.Transparency
                    part_3.Transparency = wasTransparency
                    part_3.Anchored = i3.wasAnchored or false
                    part_3.CanCollide = i3.wasCanCollide
                    part_3.CanTouch = i3.wasCanTouch
                    part_3.CanQuery = i3.wasCanQuery
                    WeldConstraint_3 = Instance.new("WeldConstraint")
                    WeldConstraint_3.Part0 = part_2
                    WeldConstraint_3.Part1 = part_3
                    WeldConstraint_3.Parent = part_3
                end
            end
        end
    end

    v1.props = {}
    v1._propParts = nil
    v1._propCFs = nil

    for i4, j in ipairs(v1.items) do
        if not j.flex then
            part = j.part

            if part.Parent and j.restCF then
                part.CFrame = v1.model.CFrame * j.restCF
                part.Anchored = j.wasAnchored or false
                part.CanCollide = j.wasCanCollide
                part.CanTouch = j.wasCanTouch
                part.CanQuery = j.wasCanQuery
                WeldConstraint = Instance.new("WeldConstraint")
                WeldConstraint.Part0 = v1.model
                WeldConstraint.Part1 = part
                WeldConstraint.Parent = part
            end
        else
            if j.src then
                j.src.LocalTransparencyModifier = 0
            end

            _ipairs_2 = ipairs
            children = j.children or {}

            for i5, k in _ipairs_2(children) do
                if k.src then
                    k.src.LocalTransparencyModifier = 0
                end
            end

            if j.part and j.part.Parent then
                j.part:Destroy()
            end
        end
    end

    v1.items = {}
    v1._renderOrder = {}
end

return u0