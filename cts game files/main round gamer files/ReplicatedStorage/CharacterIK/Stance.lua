-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Stance
-- Decompile time: 366.27 ms

game:GetService("Workspace")

local Skeleton = require(script.Parent.Skeleton)
local Legs = require(script.Parent.Legs)
local Rig = require(script.Parent.Rig)
local Space = require(script.Parent.Space)
local Secondary = require(script.Parent.Secondary)
local u30 = {}
u30.__index = u30
local u31 = {0.7, 0.4, 0}
u30.KNEEL_KNEE = 0.17

local function damp(a1, a2, a3, a4) -- Line: 81
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function smoothstep(a1, a2, a3) -- Line: 85
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function tiltFor(a1) -- Line: 90; types: a1: vector
    if 0.9999 <= a1.Y then
        return CFrame.identity
    end

    local v1 = Vector3.new(0, 1, 0):Cross(a1)

    if v1.Magnitude < 1e-06 then
        return CFrame.identity
    end

    return CFrame.fromAxisAngle(v1.Unit, (math.min(math.acos((math.clamp(a1.Y, -1, 1))), 0.6981317007977318)))
end

local function pivotOffset(a1, a2) -- Line: 102; types: a2: number
    if (math.abs(a2)) < 0.0001 then
        return (Vector3.new(0, 0, 0))
    end

    local heel = a2 > 0 and a1.heel or a1.ball
    local v1 = -heel

    return CFrame.Angles(a2, 0, 0) * v1 - v1
end

function u30.new(a1, a2, a3, a4)
    -- Line: 111
    -- upvalues: u30 (val), Rig (val), Space (val), Skeleton (val), Secondary (val), Legs (val)
    -- types: a1: userdata, a2: userdata, a4: number?
    local err, success, v1, v2
    local v3 = setmetatable(
        {},
        u30
    )
    v3.model = a1
    v3.root = a2
    v3.rig = a3 or Rig.get(a1)
    local rig = v3.rig
    v3.space = Space.new(a4 or 1)
    v3.skel = Skeleton.new(a2, v3.space.k)
    v3.rootBone = v3.skel:bone(rig.Root)
    v3.riders = {}

    for i, j in v3.skel.list do
        if j.parent == nil and j ~= v3.rootBone then
            table.insert(v3.riders, j)
        end
    end

    local skel_2 = v3.skel
    local rootBone = skel_2:bone(rig.Body and rig.Body.pelvis or "") or v3.rootBone
    v3.riderBase = rootBone
    v3.secondary = Secondary.new(v3.skel, rig)
    v3.legs = {}
    v3.feet = {}

    for k, n in rig.Legs do
        v1 = Legs.new(v3.skel, n, rig.SoleNormal[k])
        Legs.aim(v1, rig.KneeOut)

        v3.legs[k] = v1
        v2 = {n = Vector3.new(0, 1, 0)}
        v3.feet[k] = v2
    end

    v3.arms = {}
    local v4 = nil
    local v5 = nil

    for m, i5 in rig.Arms, v4, v5 do
        success, err = pcall(
            Legs.new,
            v3.skel,
            {thigh = i5.upper, shin = i5.fore, foot = i5.hand},
            nil
        )

        if success then
            v2 = rig.ArmTwist and math.rad(rig.ArmTwist) or nil
            err.maxTwist = v2
            v3.arms[m] = err
        end
    end

    local L = v3.legs.L or v3.legs.R
    v3.floorY = L.foot.P.Y - rig.AnkleHeight
    v3.lower = 0
    v3.lowerV = 0
    v3.raise = 0
    v3.probes = true
    local v6 = RaycastParams.new()
    v6.FilterType = Enum.RaycastFilterType.Exclude
    v6.FilterDescendantsInstances = {a1}
    v6.IgnoreWater = true
    v6.RespectCanCollide = true
    v3.params = v6

    return v3
end

function u30.aimKnees(a1, a2) -- Line: 163; upvalues: Legs (val); types: a1: table, a2: number?
    for i, j in a1.legs do
        Legs.aim(j, a2)
    end
end

function u30:probe(a2, a3) -- Line: 169; types: self: table, a2: userdata, a3: vector
    local v1 = self.space:raycast(a2:PointToWorldSpace((Vector3.new(a3.X, self.floorY + 2.6, a3.Z))), a2:VectorToWorldSpace((Vector3.new(0, -5.599999904632568, 0))), self.params)

    if not v1 then
        return nil
    end

    local v2 = v1.Instance:FindFirstAncestorOfClass("Model")

    if v2 and v2:FindFirstChildOfClass("Humanoid") then
        return nil
    end

    return (a2:PointToObjectSpace(v1.Position)).Y, a2:VectorToObjectSpace(v1.Normal)
end

function u30:footprint(a2, a3, a4) -- Line: 184; types: self: table, a2: userdata, a3: vector, a4: vector
    local v1, v2, v3
    local heelProbe = self.rig.heelProbe
    local toeProbe = self.rig.toeProbe
    local floorY = self.floorY

    local function usable(a1) -- Line: 187; upvalues: floorY (val)
        local v1 = false

        if a1 ~= nil then
            v1 = false

            if a1 <= floorY + 1 then
                v1 = floorY - 0.7 <= a1
            end
        end

        return v1
    end

    local v4, v5 = self:probe(a2, a3 + a4 * heelProbe)
    local v6, v7 = self:probe(a2, a3)
    local v8, v9 = self:probe(a2, a3 + a4 * toeProbe)
    local v10 = false

    if v6 ~= nil then
        v10 = false

        if v6 <= floorY + 1 then
            v10 = floorY - 0.7 <= v6
        end
    end

    if not v10 then
        v3 = false

        if v4 ~= nil then
            v3 = false

            if v4 <= floorY + 1 then
                v3 = floorY - 0.7 <= v4
            end
        end

        v10 = v3 and v4 or nil
        v3 = false

        if v8 ~= nil then
            v3 = false

            if v8 <= floorY + 1 then
                v3 = floorY - 0.7 <= v8
            end
        end

        v2 = v3 and v8 or nil
        v1 = if not v10 or not v2 then
            v10 or v2
        else
            (math.abs(v10 - floorY)) <= math.abs(v2 - floorY) and v10 or v2
    else
        v1 = v6
    end

    if not v1 then
        return nil
    end

    local v11 = not v4

    if not v11 then
        v11 = not v8

        if not v11 then
            v11 = true

            if not (v4 < v1 - 0.15) then
                v11 = v8 < v1 - 0.15
            end
        end
    end

    v10 = not v4 or v4 < v1 - 0.15
    v2 = not v8 or v8 < v1 - 0.15
    v3 = nil
    local v12 = nil

    if not v2 then
        if v10 and not v2 then
            v3 = "heel"
        end
    elseif not v10 then
        local v13
        v12 = 0

        for i, j in {0.25, 0.5, 0.75} do
            v13 = self:probe(a2, a3 + a4 * (toeProbe * j))

            if v13 and v1 - 0.15 <= v13 then
                v12 = toeProbe * j
                continue
            end

            if v4
                and v6
                and v8
                and v1 == v6
                and (math.abs(v6 - (v4 + (v8 - v4) * -heelProbe / (toeProbe - heelProbe))))
                    <= 0.08 then
                v10 = Vector3.new(0, 0, 0)

                for k, n in {v5, v7, v9} do
                    if 0.55 <= n.Y then
                        v10 = v10 + n
                    end
                end

                return v1, 0.001 < v10.Magnitude and v10.Unit or Vector3.new(0, 1, 0), false, nil, nil
            end

            return v1,
                v1 == v6
                    and v7
                        and 0.55 <= v7.Y
                            and (math.abs((v4 or v1) - v1)) < 0.15
                                and (math.abs((v8 or v1) - v1)) < 0.15 and v7
                    or Vector3.new(0, 1, 0), v11, "toe", v12
        end
    elseif v10 and not v2 then
        v3 = "heel"
    end

    if v4
        and v6
        and v8
        and v1 == v6
        and (math.abs(v6 - (v4 + (v8 - v4) * -heelProbe / (toeProbe - heelProbe)))) <= 0.08 then
        v10 = Vector3.new(0, 0, 0)

        for m, i5 in {v5, v7, v9} do
            if 0.55 <= i5.Y then
                v10 = v10 + i5
            end
        end

        return v1, 0.001 < v10.Magnitude and v10.Unit or Vector3.new(0, 1, 0), false, nil, nil
    end

    return v1,
        v1 == v6
            and v7
                and 0.55 <= v7.Y
                    and (math.abs((v4 or v1) - v1)) < 0.15
                        and (math.abs((v8 or v1) - v1)) < 0.15 and v7
            or Vector3.new(0, 1, 0), v11, v3, v12
end

function u30:wallGuard(a2, a3) -- Line: 251; upvalues: u31 (val); types: self: table, a2: userdata, a3: number?
    local v1, v2
    local skel = self.skel
    local _guard = self._guard

    if not _guard then
        local v3
        _guard = {
            k = 1,
            push = Vector3.new(0, 0, 0),
            chain = {},
            orig = {},
            points = {},
        }

        if self.rootBone then
            table.insert(_guard.chain, self.rootBone)
        end

        local Body = self.rig.Body
        local v4 = {"spine1", "spine2", "chest", "neck", "head"}
        v1 = nil
        v2 = nil

        for i, j in v4, v1, v2 do
            v3 = Body[j] and skel:bone(Body[j])

            if v3 then
                table.insert(_guard.chain, v3)
            end
        end

        v1 = nil
        v2 = nil

        for k2, n in self.rig.GuardPoints, v1, v2 do
            v3 = Body[n[1]] and skel:bone(Body[n[1]])

            if v3 then
                table.insert(
                    _guard.points,
                    {d = v3, off = n[2]}
                )
            end
        end

        self._guard = _guard
    end

    if #_guard.points == 0 then
        return (Vector3.new(0, 0, 0))
    end

    for m, i5 in _guard.chain do
        _guard.orig[m] = (skel:get(i5))
    end

    local function apply(a1) -- Line: 280; upvalues: _guard (ref), skel (val)
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in _guard.chain, v2, v3 do
            v1 = v4 >= 1 and _guard.orig[i]
                or CFrame.identity:Lerp(_guard.orig[i], v4)
            skel:set(j, v1)
        end
    end

    local function depth(a1) -- Line: 286; upvalues: apply (val), _guard (ref), skel (val), a2 (val), self (val)
        local v1, v2, v3, v4
        apply(a1)

        local v5 = 0
        local Unit_2 = nil

        for i, j in _guard.points do
            v3 = skel:fk(j.d)
            v4 = v3.Pc + v3.G * j.off
            v3 = Vector3.new(v4.X, 0, v4.Z)
            v1 = v3.Magnitude + 0.06

            if v1 > 0.001 then
                v2 = self.space:raycast(a2:PointToWorldSpace((Vector3.new(0, v4.Y, 0))), a2:VectorToWorldSpace(v3.Unit * v1), self.params)

                if v2 and v5 < v1 - v2.Distance then
                    v5 = v1 - v2.Distance
                    Unit_2 = v3.Unit
                end
            end
        end

        return v5, Unit_2
    end

    v1 = 1
    v2 = Vector3.new(0, 0, 0)
    local v5 = depth(1)

    if v5 > 0 then
        v1 = 0
        v5 = u31
        local v6 = nil

        for i6, i7 in v5, v6 do
            if i7 > 0 and depth(i7) == 0 then
                v1 = i7
                break
            end
        end

        if v1 == 0 then
            v5, v6 = depth(0)

            if v5 > 0 and v6 then
                v2 = -v6 * math.min(v5, 0.5)
            end
        end
    end

    if not a3 or not (_guard.k < v1) then
        v5 = v1
    else
        local k = _guard.k
        v5 = k + (v1 - k) * (1 - math.exp(-3 * a3)) or v1
    end

    _guard.k = v5
    v5 = a3
        and v2.Magnitude < _guard.push.Magnitude
            and _guard.push:Lerp(v2, 1 - (math.exp(-3 * a3)))
        or v2
    _guard.push = v5

    apply(_guard.k)

    self.wallK = _guard.k

    return _guard.push
end

function u30:segHit(a2, a3, a4, a5) -- Line: 330; types: self: table, a2: userdata, a3: vector, a4: vector, a5: number
    local v1 = a4 - a3
    local Magnitude = v1.Magnitude

    if Magnitude < 0.001 then
        return nil
    end

    local v2 = Magnitude + a5
    local v3 = self.space:raycast(a2:PointToWorldSpace(a3), a2:VectorToWorldSpace(v1 / Magnitude * v2), self.params)

    if not v3 then
        return nil
    end

    local v4 = v3.Instance:FindFirstAncestorOfClass("Model")

    if v4 and v4:FindFirstChildOfClass("Humanoid") then
        return nil
    end

    return v2 - v3.Distance, a2:VectorToObjectSpace(v3.Normal)
end

local function ease(a1, a2, a3) -- Line: 350
    if a3 and not (a1.Magnitude <= a2.Magnitude) then
        return a1:Lerp(a2, 1 - (math.exp(-6 * a3)))
    end

    return a2
end

local function approach(a1, a2, a3, a4) -- Line: 359; upvalues: ease (val)
    if a3 and not (a2.Magnitude < a1.Magnitude) then
        local v1 = a2 - a1
        local v2 = a4 * a3

        return v2 < v1.Magnitude and a1 + v1.Unit * v2 or a2
    end

    return ease(a1, a2, a3)
end

function u30:kneelLeg(a2, a3, a4, a5) -- Line: 372; upvalues: u30 (val); types: self: table, a5: vector
    local v1
    local h = a4.h or self.floorY
    local v2 = a3.yawRot * Vector3.new(0, 0, 1)
    local v3 = a3.yawRot * Vector3.new(1, 0, 0)
    local v4 = v3 * (if not (0 <= a2.thigh.P.X) then -1 else 1)
    local l1 = a2.l1
    local l2 = a2.l2
    local v5 = h + u30.KNEEL_KNEE
    local v6 = a5.Y - v5

    if not (l1 <= v6) then
        local v7 = math.sqrt(l1 * l1 - v6 * v6)
        local v8 = math.min(0.04, v7)
        v1 = (Vector3.new(a5.X, v5, a5.Z)) + v4 * v8
            + v2 * math.sqrt(v7 * v7 - v8 * v8)
    else
        v1 = Vector3.new(a5.X, a5.Y - l1, a5.Z)
    end

    v6 = a3.yawRot * CFrame.Angles(-1.5009831567151235, 0, 0)
    local Y = (v6 * -self.rig.ball).Y

    if a2.toe then
        Y = math.max(Y, a2.toe.P.Y - self.floorY - (v6 * (a2.toe.P - a2.foot.P)).Y)
    end

    v3 = math.clamp((h + Y - v1.Y) / l2, -0.6, 0.9)
    v5 = v1 + (v2 * math.sqrt(1 - v3 * v3) + Vector3.new(0, 1, 0) * v3) * l2
    local kneel = a3.kneel
    v3 = v1 - (a5 + v5) * 0.5
    a3.ankle = a3.ankle:Lerp(v5, kneel)
    a3.rot = a3.rot:Lerp(v6, kneel)

    if 0.001 < v3.Magnitude then
        a3.pole = a3.pole:Lerp(v3.Unit, kneel)
    end

    a3.pitch = a3.pitch + (-1.5009831567151235 - a3.pitch) * kneel
    a3.toeMax = 0.8726646259971648 + 0.34906585039886584 * kneel
end

function u30.update(a1, a2, a3, a4)
    -- Line: 406
    -- upvalues: tiltFor (val), Legs (val), u30 (val)
    -- types: a1: table, a2: number?
    local G, LookVector, Pc, Pc_2, Pc_3, Unit_3, Y_3, Y_6, _targets, air, along, armDepth, armFix, arms, arms_2,
        arms_3, cache, forearm, h, h_2, hand, hand_2, hipRise, kneeKeep, legs, legs_2, legs_3, legs_4, len, lift,
        limitsByName, moves, offset, over, pitch, plant_2, pole, pos, raise, riderBase, riders, rig, rot, rot_3,
        rot_4, skel, solve, solve_2, solve_3, supported, u3042, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, yaw
    local dispatch = 0

    while true do
        if dispatch < 155 then
            if dispatch < 130 then
                if dispatch < 11 then
                    if dispatch < 5 then
                        if dispatch < 1 then
                            skel = a1.skel
                            u3042 = a1.space:cf(a1.root.CFrame)
                            rig = a1.rig

                            skel:begin()

                            dispatch = if not a4 then 5 else 1
                        elseif dispatch < 2 then
                            dispatch = if not a4.rot then 5 else 2
                        else
                            rot = a4.rot
                            v29 = nil
                            v30 = nil
                            local dispatchExit = nil

                            for i6, i7 in rot, v29, v30 do
                                local dispatch2 = 3

                                while true do
                                    skel:set(i6, i7)
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 5
                        end
                    elseif dispatch < 7 then
                        dispatch = if dispatch < 6 then
                            if not a4 then 10 else 6
                        else
                            if not a4.moves then 10 else 7
                    elseif dispatch < 10 then
                        moves = a4.moves
                        v29 = nil
                        v30 = nil
                        local dispatchExit2 = nil

                        for i8, i9 in moves, v29, v30 do
                            local dispatch3 = 8

                            while true do
                                skel:move(i8, i9)
                                break
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 10
                    else
                        dispatch = if not a4 then 12 else 11
                    end
                elseif dispatch < 15 then
                    if dispatch < 13 then
                        if dispatch < 12 then
                            offset = a4.offset
                            dispatch = if offset then 13 else 12
                        else
                            offset = Vector3.new(0, 0, 0)
                            dispatch = 13
                        end
                    elseif dispatch < 14 then
                        _targets = a1._targets
                        dispatch = if _targets then 15 else 14
                    else
                        _targets = {}
                        dispatch = 15
                    end
                elseif dispatch < 128 then
                    if dispatch < 121 then
                        a1._targets = _targets
                        legs = a1.legs
                        v1 = nil
                        v2 = nil
                        local dispatchExit3 = nil

                        for i10, i11 in legs, v1, v2 do
                            local dispatch4 = 16

                            while true do
                                if dispatch4 < 68 then
                                    if dispatch4 < 42 then
                                        if dispatch4 < 29 then
                                            if dispatch4 < 22 then
                                                if dispatch4 < 19 then
                                                    if dispatch4 < 17 then
                                                        v5 = a3
                                                        dispatch4 = if not v5 then 18 else 17
                                                    elseif dispatch4 < 18 then
                                                        v5 = a3[i10]
                                                        dispatch4 = 18
                                                    else
                                                        v6 = a1.feet[i10]
                                                        dispatch4 = if not v5 then 20 else 19
                                                    end
                                                elseif dispatch4 < 20 then
                                                    pos = v5.pos
                                                    dispatch4 = if pos then 21 else 20
                                                elseif dispatch4 < 21 then
                                                    pos = i11.foot.P
                                                    dispatch4 = 21
                                                else
                                                    dispatch4 = if not v5 then 23 else 22
                                                end
                                            elseif dispatch4 < 25 then
                                                if dispatch4 < 23 then
                                                    yaw = v5.yaw
                                                    dispatch4 = if yaw then 24 else 23
                                                elseif dispatch4 < 24 then
                                                    yaw = 0
                                                    dispatch4 = 24
                                                else
                                                    dispatch4 = if not v5 then 26 else 25
                                                end
                                            elseif dispatch4 < 27 then
                                                if dispatch4 < 26 then
                                                    pitch = v5.pitch
                                                    dispatch4 = if pitch then 27 else 26
                                                else
                                                    pitch = 0
                                                    dispatch4 = 27
                                                end
                                            elseif dispatch4 < 28 then
                                                dispatch4 = if not v5 then 29 else 28
                                            else
                                                lift = v5.lift
                                                dispatch4 = if lift then 30 else 29
                                            end
                                        elseif dispatch4 < 35 then
                                            if dispatch4 < 32 then
                                                if dispatch4 < 30 then
                                                    lift = 0
                                                    dispatch4 = 30
                                                elseif dispatch4 < 31 then
                                                    dispatch4 = if not v5 then 32 else 31
                                                else
                                                    plant_2 = v5.plant
                                                    dispatch4 = if plant_2 then 33 else 32
                                                end
                                            elseif dispatch4 < 33 then
                                                plant_2 = 1
                                                dispatch4 = 33
                                            elseif dispatch4 < 34 then
                                                dispatch4 = if not v5 then 35 else 34
                                            else
                                                air = v5.air
                                                dispatch4 = if air then 36 else 35
                                            end
                                        elseif dispatch4 < 38 then
                                            if dispatch4 < 36 then
                                                air = 0
                                                dispatch4 = 36
                                            elseif dispatch4 < 37 then
                                                v13 = CFrame.Angles(0, yaw, 0)
                                                LookVector = v13.LookVector
                                                Y_6 = nil
                                                v15 = nil
                                                over = nil
                                                v17 = nil
                                                v18 = nil
                                                supported = true
                                                dispatch4 = if not (air < 0.999) then 65 else 37
                                            else
                                                dispatch4 = if not a1.probes then 65 else 38
                                            end
                                        elseif not (dispatch4 < 40) then
                                            dispatch4 = if dispatch4 < 41 then
                                                if not cache then 46 else 41
                                            else
                                                if not (plant_2 >= 0.95) then 46 else 42
                                        elseif dispatch4 < 39 then
                                            v20 = u3042:PointToWorldSpace(pos)
                                            cache = v6.cache
                                            dispatch4 = if not (air > 0.01) then 40 else 39
                                        else
                                            cache = nil
                                            v6.cache = nil
                                            dispatch4 = 40
                                        end
                                    elseif dispatch4 < 55 then
                                        if dispatch4 < 48 then
                                            if dispatch4 < 45 then
                                                dispatch4 = if dispatch4 < 43 then
                                                    if not v5 then 44 else 43
                                                else
                                                    if dispatch4 < 44 then
                                                        if v5.swing then 46 else 44
                                                    else
                                                        if not (Vector3.new(v20.X - cache.x, 0, v20.Z - cache.z).Magnitude
                                                            < 0.06) then
                                                            46
                                                        else
                                                            45
                                            elseif dispatch4 < 46 then
                                                Y_6 = u3042:PointToObjectSpace((Vector3.new(v20.X, cache.h, v20.Z))).Y
                                                v15 = u3042:VectorToObjectSpace(cache.n)
                                                supported = cache.supported
                                                over = cache.over
                                                v17 = cache.hang
                                                v18 = cache.edge
                                                dispatch4 = 65
                                            elseif dispatch4 < 47 then
                                                v22, v23, v24, v25, v26 = a1:footprint(u3042, pos, LookVector)
                                                Y_6 = v22
                                                v15 = v23
                                                over = v24
                                                v17 = v25
                                                v18 = v26
                                                dispatch4 = if Y_6 ~= nil then 48 else 47
                                            else
                                                supported = false
                                                dispatch4 = 49
                                            end
                                        elseif dispatch4 < 51 then
                                            if dispatch4 < 49 then
                                                supported = true
                                                dispatch4 = 49
                                            else
                                                dispatch4 = if dispatch4 < 50 then
                                                    if not v5 then 57 else 50
                                                else
                                                    if not v5.land then 57 else 51
                                            end
                                        elseif dispatch4 < 53 then
                                            dispatch4 = if dispatch4 < 52 then
                                                if not v5.swing then 57 else 52
                                            else
                                                if not Y_6 then 57 else 53
                                        elseif dispatch4 < 54 then
                                            v22 = a1:footprint(u3042, v5.land, LookVector)
                                            dispatch4 = if not v22 then 57 else 54
                                        else
                                            dispatch4 = if not (Y_6 < v22) then 56 else 55
                                        end
                                    elseif dispatch4 < 61 then
                                        if dispatch4 < 58 then
                                            if dispatch4 < 56 then
                                                v24 = v22 - Y_6
                                                v27 = math.clamp((v5.swing - 0) / 0.45, 0, 1)
                                                Y_6 = Y_6 + v24 * (v27 * v27 * (3 - v27 * 2))
                                                dispatch4 = 57
                                            elseif dispatch4 < 57 then
                                                v24 = v22 - Y_6
                                                v27 = math.clamp((v5.swing - 0.55) / 0.44999999999999996, 0, 1)
                                                Y_6 = Y_6 + v24 * (v27 * v27 * (3 - v27 * 2))
                                                dispatch4 = 57
                                            else
                                                dispatch4 = if Y_6 then 59 else 58
                                            end
                                        elseif dispatch4 < 59 then
                                            Y_6 = a1.floorY
                                            dispatch4 = 59
                                        elseif dispatch4 < 60 then
                                            v15 = v15 or Vector3.new(0, 1, 0)
                                            dispatch4 = if not (plant_2 >= 0.95) then 64 else 60
                                        else
                                            dispatch4 = if not v5 then 62 else 61
                                        end
                                    elseif dispatch4 < 64 then
                                        if dispatch4 < 62 then
                                            dispatch4 = if v5.swing then 64 else 62
                                        elseif dispatch4 < 63 then
                                            dispatch4 = if not (air <= 0.01) then 64 else 63
                                        else
                                            v6.cache = {
                                                x = v20.X,
                                                z = v20.Z,
                                                h = (u3042:PointToWorldSpace((Vector3.new(pos.X, Y_6, pos.Z)))).Y,
                                                n = u3042:VectorToWorldSpace(v15),
                                                supported = supported,
                                                over = over,
                                                hang = v17,
                                                edge = v18,
                                            }
                                            dispatch4 = 65
                                        end
                                    elseif dispatch4 < 66 then
                                        if dispatch4 < 65 then
                                            v6.cache = nil
                                            dispatch4 = 65
                                        else
                                            v6.unsupported = not supported
                                            dispatch4 = if not over then 67 else 66
                                        end
                                    else
                                        v20 = dispatch4 < 67
                                        dispatch4 = 68
                                    end
                                elseif dispatch4 < 94 then
                                    if dispatch4 < 81 then
                                        if dispatch4 < 74 then
                                            if dispatch4 < 71 then
                                                if dispatch4 < 69 then
                                                    v6.over = v20
                                                    v6.hang = v17
                                                    v20 = Y_6
                                                    dispatch4 = if v20 then 71 else 69
                                                elseif dispatch4 < 70 then
                                                    v20 = v6.h
                                                    dispatch4 = if v20 then 71 else 70
                                                else
                                                    v20 = a1.floorY
                                                    dispatch4 = 71
                                                end
                                            elseif dispatch4 < 72 then
                                                v14 = v20
                                                v15 = v15 or Vector3.new(0, 1, 0)
                                                dispatch4 = if not v6.h then 80 else 72
                                            elseif dispatch4 < 73 then
                                                dispatch4 = if not a2 then 80 else 73
                                            else
                                                v21 = v6.h
                                                dispatch4 = if not (plant_2 > 0.5) then 75 else 74
                                            end
                                        elseif dispatch4 < 77 then
                                            if dispatch4 < 75 then
                                                v23 = 40
                                                dispatch4 = 76
                                            elseif dispatch4 < 76 then
                                                v23 = 25
                                                dispatch4 = 76
                                            else
                                                v6.h = v21
                                                    + (v14 - v21) * (1 - math.exp(-v23 * a2))
                                                v6.n = v6.n:Lerp(v15, 1 - (math.exp(-14 * a2)))
                                                dispatch4 = if not (0.001 < v6.n.Magnitude) then
                                                    78
                                                else
                                                    77
                                            end
                                        elseif dispatch4 < 79 then
                                            if dispatch4 < 78 then
                                                v20 = v6.n.Unit
                                                dispatch4 = if v20 then 79 else 78
                                            else
                                                v20 = Vector3.new(0, 1, 0)
                                                dispatch4 = 79
                                            end
                                        else
                                            if dispatch4 < 80 then
                                                v6.n = v20
                                            else
                                                v6.h = v14
                                                v6.n = v15
                                            end

                                            dispatch4 = 81
                                        end
                                    elseif dispatch4 < 87 then
                                        if dispatch4 < 84 then
                                            dispatch4 = if dispatch4 < 82 then
                                                if not v5 then 86 else 82
                                            else
                                                if dispatch4 < 83 then
                                                    if not v5.still then 86 else 83
                                                else
                                                    if not supported then 86 else 84
                                        elseif dispatch4 < 85 then
                                            dispatch4 = if not v17 then 86 else 85
                                        else
                                            v16 = if dispatch4 < 86 then 1 else 0
                                            dispatch4 = 87
                                        end
                                    elseif dispatch4 < 90 then
                                        if dispatch4 < 88 then
                                            dispatch4 = if not a2 then 92 else 88
                                        elseif dispatch4 < 89 then
                                            v21 = v6.tip or 0
                                            dispatch4 = if not ((v6.tip or 0) < v16) then 90 else 89
                                        else
                                            v22 = 3.5
                                            dispatch4 = 91
                                        end
                                    elseif dispatch4 < 92 then
                                        if dispatch4 < 91 then
                                            v22 = 6
                                            dispatch4 = 91
                                        else
                                            v20 = v21
                                                + (v16 - v21) * (1 - math.exp(-v22 * a2))
                                            dispatch4 = if v20 then 93 else 92
                                        end
                                    elseif dispatch4 < 93 then
                                        v20 = v16
                                        dispatch4 = 93
                                    else
                                        v6.tip = v20
                                        dispatch4 = if not (v16 > 0) then 98 else 94
                                    end
                                elseif dispatch4 < 107 then
                                    if dispatch4 < 100 then
                                        if dispatch4 < 97 then
                                            if dispatch4 < 95 then
                                                dispatch4 = if v17 ~= "toe" then 96 else 95
                                            elseif dispatch4 < 96 then
                                                v20 = math.clamp(rig.toeRest - (v18 or 0) + 0.03, 0, 0.4)
                                                dispatch4 = if v20 then 97 else 96
                                            else
                                                v20 = 0
                                                dispatch4 = 97
                                            end
                                        elseif dispatch4 < 98 then
                                            v6.tipBack = v20
                                            dispatch4 = 98
                                        elseif dispatch4 < 99 then
                                            dispatch4 = if not (0.001 < v6.tip) then 100 else 99
                                        else
                                            pitch = pitch - 0.5235987755982988 * v6.tip
                                            pos = pos - LookVector * ((v6.tipBack or 0) * v6.tip)
                                            dispatch4 = 100
                                        end
                                    elseif dispatch4 < 103 then
                                        if dispatch4 < 101 then
                                            v18 = tiltFor(v6.n)
                                            v17 = v18 * v13 * CFrame.Angles(pitch, 0, 0)
                                            v20 = Vector3.new(pos.X, v6.h + lift, pos.Z)
                                            v24 = Vector3.new(0, rig.AnkleHeight, 0)
                                            dispatch4 = if not ((math.abs(pitch)) < 0.0001) then
                                                102
                                            else
                                                101
                                        elseif dispatch4 < 102 then
                                            v25 = Vector3.new(0, 0, 0)
                                            dispatch4 = 106
                                        else
                                            dispatch4 = if not (pitch > 0) then 104 else 103
                                        end
                                    elseif dispatch4 < 105 then
                                        if dispatch4 < 104 then
                                            v27 = rig.heel
                                            dispatch4 = if v27 then 105 else 104
                                        else
                                            v27 = rig.ball
                                            dispatch4 = 105
                                        end
                                    elseif dispatch4 < 106 then
                                        v15 = -v27
                                        v25 = CFrame.Angles(pitch, 0, 0) * v15 - v15
                                        dispatch4 = 106
                                    else
                                        v16 = v20 + v18 * (v13 * (v24 + v25))
                                        dispatch4 = if not (air > 0.001) then 109 else 107
                                    end
                                elseif dispatch4 < 113 then
                                    if dispatch4 < 110 then
                                        if dispatch4 < 108 then
                                            dispatch4 = if not v5.airAnkle then 109 else 108
                                        elseif dispatch4 < 109 then
                                            v16 = v16:Lerp(v5.airAnkle, air)
                                            v17 = v17:Lerp(v13 * CFrame.Angles(v5.airPitch or pitch, 0, 0), air)
                                            dispatch4 = 109
                                        else
                                            v18 = _targets[i10]
                                            dispatch4 = if v18 then 111 else 110
                                        end
                                    elseif dispatch4 < 111 then
                                        v18 = {}
                                        dispatch4 = 111
                                    elseif dispatch4 < 112 then
                                        _targets[i10] = v18
                                        v20 = plant_2 * (1 - air)
                                        v18.ankle = v16
                                        v18.rot = v17
                                        v18.plant = v20
                                        v18.pitch = pitch
                                        v18.pole = v13 * i11.pole
                                        dispatch4 = if not v5 then 113 else 112
                                    else
                                        v21 = v5.kneel
                                        dispatch4 = if v21 then 114 else 113
                                    end
                                elseif dispatch4 < 116 then
                                    if dispatch4 < 114 then
                                        v21 = 0
                                        dispatch4 = 114
                                    elseif dispatch4 < 115 then
                                        v20 = v21 * (1 - air)
                                        v18.yawRot = v13
                                        v18.kneel = v20
                                        v18.toeMax = nil
                                        dispatch4 = if not v5 then 117 else 115
                                    else
                                        dispatch4 = if not v5.swing then 117 else 116
                                    end
                                elseif not (dispatch4 < 118) then
                                    if not (dispatch4 < 119) then
                                        v18.plant = 0
                                        v18.pre = 0
                                        break
                                    end

                                    v18.pre = v20

                                    if supported then
                                        break
                                    else
                                        dispatch4 = 119
                                    end
                                elseif dispatch4 < 117 then
                                    v17 = math.clamp((v5.swing - 0.6) / 0.4, 0, 1)
                                    v20 = v17 * v17 * (3 - v17 * 2) * (1 - air)
                                    dispatch4 = if v20 then 118 else 117
                                else
                                    v20 = 0
                                    dispatch4 = 118
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 121
                    else
                        v30 = (1 / 0)
                        legs_2 = a1.legs
                        v2 = nil
                        v3 = nil
                        local dispatchExit4 = nil

                        for i12 in legs_2, v2, v3 do
                            local dispatch5 = 122

                            while true do
                                if not (dispatch5 < 124) then
                                    if not (dispatch5 < 125) then
                                        if not (dispatch5 < 126) then
                                            v30 = 0
                                            break
                                        end

                                        v30 = math.min(v30, h_2 - a1.floorY)
                                        break
                                    end

                                    h_2 = a1.floorY
                                    dispatch5 = 125
                                elseif dispatch5 < 123 then
                                    v6 = _targets[i12]
                                    v7 = a1.feet[i12]
                                    dispatch5 = if not (0.5 < v6.plant) then 126 else 123
                                else
                                    h_2 = v7.h
                                    dispatch5 = if h_2 then 125 else 124
                                end
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 128
                    end
                elseif dispatch < 129 then
                    dispatch = if v30 ~= (1 / 0) then 130 else 129
                else
                    v2 = 0
                    dispatch = 131
                end
            elseif dispatch < 137 then
                if dispatch < 133 then
                    if dispatch < 131 then
                        v2 = v30
                        dispatch = 131
                    elseif dispatch < 132 then
                        v30 = math.clamp(v2, 0, 0.9)
                        dispatch = if not a2 then 136 else 132
                    else
                        raise = a1.raise
                        dispatch = if not (a1.raise < v30) then 134 else 133
                    end
                elseif dispatch < 135 then
                    v4 = if dispatch < 134 then 10 else 6
                    dispatch = 135
                elseif dispatch < 136 then
                    v1 = raise + (v30 - raise) * (1 - math.exp(-v4 * a2))
                    dispatch = if v1 then 137 else 136
                else
                    v1 = v30
                    dispatch = 137
                end
            elseif dispatch < 151 then
                if dispatch < 139 then
                    if dispatch < 138 then
                        a1.raise = v1
                        v28 = offset + Vector3.new(0, a1.raise, 0)
                        dispatch = if not a4 then 139 else 138
                    else
                        hipRise = a4.hipRise
                        dispatch = if hipRise then 140 else 139
                    end
                elseif dispatch < 140 then
                    hipRise = 0
                    dispatch = 140
                else
                    v1 = hipRise
                    legs_3 = a1.legs
                    v3 = nil
                    v4 = nil
                    local dispatchExit5 = nil

                    for i13, i14 in legs_3, v3, v4 do
                        local dispatch6 = 141

                        while true do
                            if dispatch6 < 145 then
                                if dispatch6 < 143 then
                                    if dispatch6 < 142 then
                                        v7 = _targets[i13]
                                        v8 = math.max(v7.plant, v7.pre)

                                        if not (v8 > 0.01) then
                                            break
                                        else
                                            dispatch6 = 142
                                        end
                                    else
                                        v9 = Legs.hip(skel, i14) + v28
                                        v11 = i14.l1 + i14.l2
                                        dispatch6 = if not a4 then 144 else 143
                                    end
                                elseif dispatch6 < 144 then
                                    kneeKeep = a4.kneeKeep
                                    dispatch6 = if kneeKeep then 145 else 144
                                else
                                    kneeKeep = 0.975
                                    dispatch6 = 145
                                end
                            elseif dispatch6 < 147 then
                                if dispatch6 < 146 then
                                    v10 = v11 * kneeKeep
                                    v11 = v7.ankle.X - v9.X
                                    v12 = v7.ankle.Z - v9.Z
                                    v13 = v7.ankle.Y
                                        + math.sqrt((math.max(0, v10 * v10 - v11 * v11 - v12 * v12)))
                                    dispatch6 = if not (0.001 < v7.kneel) then 149 else 146
                                else
                                    h = a1.feet[i13].h
                                    dispatch6 = if h then 148 else 147
                                end
                            elseif dispatch6 < 148 then
                                h = a1.floorY
                                dispatch6 = 148
                            else
                                if not (dispatch6 < 149) then
                                    v1 = math.min(v1, (v13 - v9.Y) * v8 + hipRise * (1 - v8))
                                    break
                                end

                                v13 = v13
                                    + (h + u30.KNEEL_KNEE + i14.l1 * 0.985 - v13)
                                        * v7.kneel
                                dispatch6 = 149
                            end
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 151
                end
            elseif dispatch < 153 then
                if dispatch < 152 then
                    v1 = math.max(v1, -0.55)
                    dispatch = if not a2 then 157 else 152
                else
                    dispatch = if not (v1 < a1.lower) then 154 else 153
                end
            else
                v2 = if dispatch < 154 then 22 else 9
                dispatch = 155
            end
        elseif dispatch < 243 then
            if dispatch < 162 then
                if dispatch < 158 then
                    if dispatch < 156 then
                        a1.lowerV = a1.lowerV
                            + (v2 * v2 * (v1 - a1.lower) - 2 * v2 * a1.lowerV) * a2
                        a1.lower = a1.lower + a1.lowerV * a2
                        dispatch = if not (hipRise < a1.lower) then 158 else 156
                    else
                        if dispatch < 157 then
                            a1.lower = hipRise
                        else
                            a1.lower = v1
                        end

                        a1.lowerV = 0
                        dispatch = 158
                    end
                elseif dispatch < 160 then
                    if dispatch < 159 then
                        v1 = v28 + Vector3.new(0, a1.lower, 0)
                        dispatch = if not a1.rootBone then 161 else 159
                    else
                        dispatch = if not (1e-05 < v1.Magnitude) then 161 else 160
                    end
                elseif dispatch < 161 then
                    skel:move(a1.rootBone, v1)

                    dispatch = 161
                else
                    dispatch = if not a1.probes then 165 else 162
                end
            elseif dispatch < 231 then
                if dispatch < 164 then
                    if dispatch < 163 then
                        v30 = a1:wallGuard(u3042, a2)
                        dispatch = if not a1.rootBone then 165 else 163
                    else
                        dispatch = if not (0.0001 < v30.Magnitude) then 165 else 164
                    end
                elseif dispatch < 165 then
                    skel:move(a1.rootBone, v1 + v30)

                    dispatch = 165
                else
                    legs_4 = a1.legs
                    v3 = nil
                    v4 = nil
                    local dispatchExit6 = nil

                    for i15, i16 in legs_4, v3, v4 do
                        local dispatch7 = 166

                        while true do
                            if dispatch7 < 202 then
                                if dispatch7 < 188 then
                                    if dispatch7 < 181 then
                                        if dispatch7 < 169 then
                                            if dispatch7 < 167 then
                                                v1 = _targets[i15]
                                                v28 = a1.feet[i15]
                                                v7 = Legs.hip(skel, i16)
                                                dispatch7 = if not (0.001 < v1.kneel) then 168 else 167
                                            elseif dispatch7 < 168 then
                                                a1:kneelLeg(i16, v1, v28, v7)

                                                dispatch7 = 168
                                            else
                                                v8 = Vector3.new(0, 0, 0)
                                                dispatch7 = if not a1.probes then 178 else 169
                                            end
                                        elseif not (dispatch7 < 179) then
                                            dispatch7 = if dispatch7 < 180 then
                                                if not (v8.Magnitude < v10.Magnitude) then 184 else 180
                                            else
                                                if not a2 then 182 else 181
                                        elseif dispatch7 < 178 then
                                            v9 = {-rig.Foot.toe, rig.Foot.heel}
                                            v10 = nil
                                            v11 = nil
                                            local dispatchExit7 = nil

                                            for i17, i18 in v9, v10, v11 do
                                                local dispatch8 = 170

                                                while true do
                                                    if dispatch8 < 173 then
                                                        if dispatch8 < 171 then
                                                            v14 = v1.ankle
                                                                + v1.rot
                                                                    * Vector3.new(0, 0.08 - rig.AnkleHeight, i18)
                                                            v16, v17 = a1:segHit(u3042, Vector3.new(0, v14.Y, 0), v14, 0.05)

                                                            if not v16 then
                                                                break
                                                            else
                                                                dispatch8 = 171
                                                            end
                                                        elseif dispatch8 < 172 then
                                                            if not (v16 > 0) then
                                                                break
                                                            else
                                                                dispatch8 = 172
                                                            end
                                                        elseif not ((math.abs(v17.Y)) < 0.5) then
                                                            break
                                                        else
                                                            dispatch8 = 173
                                                        end
                                                    elseif not (dispatch8 < 175) then
                                                        if not (dispatch8 < 176) then
                                                            v8 = v19
                                                            break
                                                        end

                                                        Unit_3 = v18.Unit
                                                        v19 = Unit_3 * v16
                                                            * math.max(-v15.Unit:Dot(Unit_3), 0.2)

                                                        if not (v8.Magnitude < v19.Magnitude) then
                                                            break
                                                        else
                                                            dispatch8 = 176
                                                        end
                                                    elseif dispatch8 < 174 then
                                                        v15 = Vector3.new(v14.X, 0, v14.Z)
                                                        v18 = Vector3.new(v17.X, 0, v17.Z)

                                                        if not (0.001 < v15.Magnitude) then
                                                            break
                                                        else
                                                            dispatch8 = 174
                                                        end
                                                    elseif not (0.001 < v18.Magnitude) then
                                                        break
                                                    else
                                                        dispatch8 = 175
                                                    end
                                                end

                                                if dispatchExit7 then
                                                    break
                                                end
                                            end

                                            if not dispatchExit7 then end

                                            dispatch7 = 178
                                        else
                                            v10 = v28.wallFix or Vector3.new(0, 0, 0)
                                            dispatch7 = if not a2 then 180 else 179
                                        end
                                    elseif dispatch7 < 184 then
                                        if dispatch7 < 182 then
                                            dispatch7 = if not (v10.Magnitude <= v8.Magnitude) then
                                                183
                                            else
                                                182
                                        else
                                            v9 = if dispatch7 < 183 then
                                                v8
                                            else
                                                v10:Lerp(v8, 1 - (math.exp(-6 * a2)))
                                            dispatch7 = 187
                                        end
                                    elseif dispatch7 < 186 then
                                        if dispatch7 < 185 then
                                            v12 = v8 - v10
                                            v13 = 4 * a2
                                            dispatch7 = if not (v13 < v12.Magnitude) then 186 else 185
                                        else
                                            v9 = v10 + v12.Unit * v13
                                            dispatch7 = if v9 then 187 else 186
                                        end
                                    elseif dispatch7 < 187 then
                                        v9 = v8
                                        dispatch7 = 187
                                    else
                                        v28.wallFix = v9
                                        v8 = v1.ankle + v28.wallFix
                                        Y_3 = v8.Y
                                        dispatch7 = if not (v7.Y - 0.45 < Y_3) then 189 else 188
                                    end
                                elseif dispatch7 < 195 then
                                    if dispatch7 < 191 then
                                        if dispatch7 < 189 then
                                            v8 = Vector3.new(v8.X, v7.Y - 0.45, v8.Z)
                                            dispatch7 = 189
                                        elseif dispatch7 < 190 then
                                            solve_2 = Legs.solve
                                            rot_3 = v1.rot
                                            pole = v1.pole
                                            v16 = 1 - v1.plant

                                            solve_2(skel, i16, v8, rot_3, pole, 1, v16, 1 - v1.plant)

                                            dispatch7 = if not a1.probes then 226 else 190
                                        else
                                            Pc_3 = skel:fk(i16.shin).Pc
                                            v10, v11 = a1:segHit(u3042, v7, Pc_3, 0.17)
                                            dispatch7 = if v10 then 192 else 191
                                        end
                                    elseif dispatch7 < 193 then
                                        if dispatch7 < 192 then
                                            v12, v13 = a1:segHit(u3042, Pc_3, v8, 0)
                                            v10 = v12
                                            v11 = v13
                                            dispatch7 = 192
                                        else
                                            v9 = v10
                                            dispatch7 = if not v9 then 198 else 193
                                        end
                                    elseif dispatch7 < 194 then
                                        v9 = false
                                        dispatch7 = if not (v10 > 0) then 198 else 194
                                    else
                                        v9 = v11
                                        dispatch7 = if not v9 then 198 else 195
                                    end
                                elseif dispatch7 < 198 then
                                    if dispatch7 < 196 then
                                        dispatch7 = if (math.abs(v11.Y)) < 0.5 then 197 else 196
                                    else
                                        v9 = not (dispatch7 < 197)
                                        dispatch7 = 198
                                    end
                                elseif dispatch7 < 200 then
                                    dispatch7 = if dispatch7 < 199 then
                                        if not v9 then 201 else 199
                                    else
                                        if not (0.2 < (math.abs(v11.X))) then 201 else 200
                                elseif dispatch7 < 201 then
                                    v12 = (Vector3.new(math.sign(v11.X), 0, 0))
                                        * math.clamp(v10 * 4, 0, 1)
                                        * 0.8
                                    dispatch7 = if v12 then 202 else 201
                                else
                                    v12 = Vector3.new(0, 0, 0)
                                    dispatch7 = 202
                                end
                            elseif dispatch7 < 216 then
                                if dispatch7 < 209 then
                                    if dispatch7 < 205 then
                                        if dispatch7 < 203 then
                                            dispatch7 = if not v9 then 204 else 203
                                        elseif dispatch7 < 204 then
                                            v13 = Vector3.new(v11.X, 0, v11.Z).Unit
                                                * (v10 + 0.02)
                                            dispatch7 = if v13 then 205 else 204
                                        else
                                            v13 = Vector3.new(0, 0, 0)
                                            dispatch7 = 205
                                        end
                                    elseif dispatch7 < 207 then
                                        if dispatch7 < 206 then
                                            v15 = v28.kneeFix or Vector3.new(0, 0, 0)
                                            dispatch7 = if not a2 then 207 else 206
                                        else
                                            dispatch7 = if not (v12.Magnitude < v15.Magnitude) then
                                                211
                                            else
                                                207
                                        end
                                    else
                                        dispatch7 = if dispatch7 < 208 then
                                            if not a2 then 209 else 208
                                        else
                                            if not (v15.Magnitude <= v12.Magnitude) then 210 else 209
                                    end
                                elseif dispatch7 < 212 then
                                    if dispatch7 < 210 then
                                        v14 = v12
                                        dispatch7 = 214
                                    elseif dispatch7 < 211 then
                                        v14 = v15:Lerp(v12, 1 - (math.exp(-6 * a2)))
                                        dispatch7 = 214
                                    else
                                        v11 = v12 - v15
                                        v10 = 6 * a2
                                        dispatch7 = if not (v10 < v11.Magnitude) then 213 else 212
                                    end
                                elseif dispatch7 < 214 then
                                    if dispatch7 < 213 then
                                        v14 = v15 + v11.Unit * v10
                                        dispatch7 = if v14 then 214 else 213
                                    else
                                        v14 = v12
                                        dispatch7 = 214
                                    end
                                elseif dispatch7 < 215 then
                                    v28.kneeFix = v14
                                    v15 = v28.kneeBack or Vector3.new(0, 0, 0)
                                    dispatch7 = if not a2 then 216 else 215
                                else
                                    dispatch7 = if not (v13.Magnitude < v15.Magnitude) then
                                        220
                                    else
                                        216
                                end
                            elseif dispatch7 < 223 then
                                if dispatch7 < 219 then
                                    if dispatch7 < 217 then
                                        dispatch7 = if not a2 then 218 else 217
                                    elseif dispatch7 < 218 then
                                        dispatch7 = if not (v15.Magnitude <= v13.Magnitude) then
                                            219
                                        else
                                            218
                                    else
                                        v14 = v13
                                        dispatch7 = 223
                                    end
                                elseif dispatch7 < 221 then
                                    if dispatch7 < 220 then
                                        v14 = v15:Lerp(v13, 1 - (math.exp(-6 * a2)))
                                        dispatch7 = 223
                                    else
                                        v12 = v13 - v15
                                        v9 = 4 * a2
                                        dispatch7 = if not (v9 < v12.Magnitude) then 222 else 221
                                    end
                                elseif dispatch7 < 222 then
                                    v14 = v15 + v12.Unit * v9
                                    dispatch7 = if v14 then 223 else 222
                                else
                                    v14 = v13
                                    dispatch7 = 223
                                end
                            elseif dispatch7 < 226 then
                                if dispatch7 < 224 then
                                    v28.kneeBack = v14
                                    dispatch7 = if 0.02 < v28.kneeFix.Magnitude then 225 else 224
                                elseif dispatch7 < 225 then
                                    dispatch7 = if not (0.005 < v28.kneeBack.Magnitude) then 226 else 225
                                else
                                    solve_3 = Legs.solve
                                    v17 = v8 + v28.kneeBack
                                    rot_4 = v1.rot
                                    v19 = v1.pole + v28.kneeFix
                                    v21 = 1 - v1.plant

                                    solve_3(skel, i16, v17, rot_4, v19, 1, v21, 1 - v1.plant)

                                    dispatch7 = 226
                                end
                            elseif not (dispatch7 < 228) then
                                if not (dispatch7 < 229) then
                                    skel:set(i16.toe, (CFrame.Angles((math.min(-v1.pitch, v1.toeMax or 0.8726646259971648)) * v1.plant, 0, 0)) * (skel:get(i16.toe)))
                                    break
                                end

                                if not (0.01 < v1.plant) then
                                    break
                                else
                                    dispatch7 = 229
                                end
                            elseif dispatch7 < 227 then
                                if not i16.toe then
                                    break
                                else
                                    dispatch7 = 227
                                end
                            elseif not (v1.pitch < -0.001) then
                                break
                            else
                                dispatch7 = 228
                            end
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    dispatch = 231
                end
            elseif dispatch < 233 then
                dispatch = if dispatch < 232 then
                    if not a4 then 242 else 232
                else
                    if not a4.arms then 242 else 233
            elseif dispatch < 242 then
                arms = a4.arms
                v3 = nil
                v4 = nil
                local dispatchExit8 = nil

                for i19, i20 in arms, v3, v4 do
                    local dispatch9 = 234

                    while true do
                        if not (dispatch9 < 237) then
                            if not (dispatch9 < 239) then
                                if not (dispatch9 < 240) then
                                    Legs.solve(skel, v29, i20.target, i20.rot, i20.pole, i20.weight, 0.3)
                                    break
                                end

                                Legs.solve(skel, v29, v10 + along * len + forearm.out * 0.04, i20.rot, v10 - v8, i20.weight, 0)
                                break
                            end

                            if dispatch9 < 238 then
                                v8 = Legs.hip(skel, v29)
                                v10 = (Vector3.new(forearm.edge.X, forearm.top + 0.09, forearm.edge.Z))
                                    + forearm.along * (forearm.slide or 0)
                                along = forearm.along
                                len = forearm.len
                                dispatch9 = if len then 239 else 238
                            else
                                len = v29.l2 * 0.97
                                dispatch9 = 239
                            end
                        elseif dispatch9 < 235 then
                            v29 = a1.arms[i19]

                            if not v29 then
                                break
                            else
                                dispatch9 = 235
                            end
                        elseif not (dispatch9 < 236) then
                            forearm = i20.forearm
                            dispatch9 = if not forearm then 240 else 237
                        elseif not (0.01 < i20.weight) then
                            break
                        else
                            dispatch9 = 236
                        end
                    end

                    if dispatchExit8 then
                        break
                    end
                end

                if not dispatchExit8 then end

                dispatch = 242
            else
                dispatch = if not a1.probes then 286 else 243
            end
        elseif dispatch < 295 then
            if dispatch < 286 then
                if dispatch < 244 then
                    armFix = a1.armFix
                    dispatch = if armFix then 245 else 244
                elseif dispatch < 245 then
                    armFix = {}
                    dispatch = 245
                else
                    a1.armFix = armFix
                    arms_2 = a1.arms
                    v3 = nil
                    v4 = nil
                    local dispatchExit9 = nil

                    for i21, i22 in arms_2, v3, v4 do
                        local u375
                        local dispatch10 = 246

                        while true do
                            if dispatch10 < 263 then
                                if dispatch10 < 254 then
                                    if dispatch10 < 250 then
                                        if dispatch10 < 248 then
                                            if dispatch10 < 247 then
                                                arms_3 = a4
                                                dispatch10 = if not arms_3 then 249 else 247
                                            else
                                                arms_3 = a4.arms
                                                dispatch10 = if not arms_3 then 249 else 248
                                            end
                                        elseif dispatch10 < 249 then
                                            arms_3 = a4.arms[i21]
                                            dispatch10 = 249
                                        else
                                            v8 = a1.armFix[i21]
                                            dispatch10 = if v8 then 251 else 250
                                        end
                                    elseif not (dispatch10 < 252) then
                                        dispatch10 = if dispatch10 < 253 then
                                            if not arms_3.onWall then 254 else 253
                                        else
                                            if 0.05 < arms_3.weight then 284 else 254
                                    elseif dispatch10 < 251 then
                                        v8 = {hand = Vector3.new(0, 0, 0)}
                                        dispatch10 = 251
                                    else
                                        a1.armFix[i21] = v8
                                        dispatch10 = if not arms_3 then 254 else 252
                                    end
                                elseif dispatch10 < 258 then
                                    if dispatch10 < 256 then
                                        if dispatch10 < 255 then
                                            u375 = Legs.hip(skel, i22)
                                            Pc = skel:fk(i22.shin).Pc
                                            Pc_2 = skel:fk(i22.foot).Pc
                                            armDepth = ((function(u375)
                                                -- upvalues: skel (val), i22 (val), a1 (val), u3042 (val)
                                                return function()
                                                    -- Line: 669
                                                    -- upvalues: skel (val), i22 (val), a1 (val), u3042 (val)
                                                    -- upvalues: u375 (val)
                                                    local Pc = skel:fk(i22.shin).Pc
                                                    local Pc_2 = skel:fk(i22.foot).Pc
                                                    local v1 = Pc_2 + (Pc_2 - Pc).Unit * 0.3
                                                    local v2, v3 = a1:segHit(u3042, u375, Pc, 0.13)
                                                    local v4, v5 = a1:segHit(u3042, Pc, v1, 0.13)

                                                    if v4 then
                                                        if not v2 or v2 < v4 then
                                                            v2 = v4
                                                            v3 = v5
                                                        end
                                                    end

                                                    return v2 and v2 > 0 and v2 or 0, v3
                                                end
                                            end)(u375))
                                            v13, v14 = armDepth()
                                            dispatch10 = if not (v13 > 0) then 256 else 255
                                        else
                                            v15 = v14 * (v13 + 0.03)
                                            dispatch10 = if v15 then 257 else 256
                                        end
                                    elseif dispatch10 < 257 then
                                        v15 = Vector3.new(0, 0, 0)
                                        dispatch10 = 257
                                    else
                                        hand = v8.hand
                                        dispatch10 = if not (hand.Magnitude <= v15.Magnitude) then
                                            263
                                        else
                                            258
                                    end
                                elseif dispatch10 < 260 then
                                    if dispatch10 < 259 then
                                        dispatch10 = if not a2 then 263 else 259
                                    else
                                        v13 = v15 - hand
                                        v16 = 14 * a2
                                        dispatch10 = if not (v16 < v13.Magnitude) then 261 else 260
                                    end
                                elseif dispatch10 < 261 then
                                    v17 = hand + v13.Unit * v16
                                    dispatch10 = if v17 then 262 else 261
                                elseif dispatch10 < 262 then
                                    v17 = v15
                                    dispatch10 = 262
                                else
                                    v8.hand = v17
                                    dispatch10 = 268
                                end
                            elseif dispatch10 < 271 then
                                if dispatch10 < 267 then
                                    if dispatch10 < 265 then
                                        dispatch10 = if dispatch10 < 264 then
                                            if not a2 then 265 else 264
                                        else
                                            if not (hand.Magnitude <= v15.Magnitude) then 266 else 265
                                    else
                                        v16 = if dispatch10 < 266 then
                                            v15
                                        else
                                            hand:Lerp(v15, 1 - (math.exp(-6 * a2)))
                                        dispatch10 = 267
                                    end
                                elseif dispatch10 < 269 then
                                    if dispatch10 < 268 then
                                        v8.hand = v16
                                        dispatch10 = 268
                                    else
                                        dispatch10 = if not (1.6 < v8.hand.Magnitude) then 270 else 269
                                    end
                                elseif dispatch10 < 270 then
                                    v8.hand = v8.hand.Unit * 1.6
                                    dispatch10 = 270
                                elseif not (0.005 < v8.hand.Magnitude) then
                                    break
                                else
                                    dispatch10 = 271
                                end
                            elseif dispatch10 < 275 then
                                if dispatch10 < 273 then
                                    if dispatch10 < 272 then
                                        dispatch10 = if i21 ~= "L" then 273 else 272
                                    else
                                        v17 = -1
                                        dispatch10 = 274
                                    end
                                elseif dispatch10 < 274 then
                                    v17 = 1
                                    dispatch10 = 274
                                else
                                    v15 = Vector3.new(v17 * 0.4, -0.1, 1)
                                    v14 = Pc - (u375 + Pc_2) * 0.5
                                    dispatch10 = if v14.Magnitude < 0.05 then 276 else 275
                                end
                            elseif not (dispatch10 < 277) then
                                if not (dispatch10 < 283) then
                                    if dispatch10 < 284 then
                                        break
                                    end

                                    v8.hand = Vector3.new(0, 0, 0)
                                    break
                                end

                                solve = Legs.solve
                                v19 = Pc_2 + v8.hand

                                solve(skel, i22, v19, nil, v14, 1, 0.3)

                                hand_2 = v8.hand
                                local dispatchExit10 = nil

                                for i23 = 1, 2 do
                                    local dispatch11 = 278

                                    while true do
                                        if not (dispatch11 < 280) then
                                            if not (dispatch11 < 281) then
                                                hand_2 = hand_2.Unit * 1.6
                                                break
                                            end

                                            hand_2 = hand_2 + v20 * (v19 + 0.03)

                                            if not (1.6 < hand_2.Magnitude) then
                                                break
                                            else
                                                dispatch11 = 281
                                            end
                                        elseif dispatch11 < 279 then
                                            v19, v20 = armDepth()

                                            if v19 <= 0 then
                                                dispatchExit10 = 285
                                                break
                                            else
                                                dispatch11 = 279
                                            end
                                        elseif not v20 then
                                            dispatchExit10 = 285
                                            break
                                        else
                                            dispatch11 = 280
                                        end
                                    end

                                    if dispatchExit10 then
                                        break
                                    end

                                    Legs.solve(skel, i22, Pc_2 + hand_2, nil, v14, 1, 0.3)
                                end

                                if dispatchExit10 == 285 then
                                    break
                                else
                                    dispatch10 = 283
                                end
                            elseif dispatch10 < 276 then
                                dispatch10 = if not ((v14.Unit:Dot(v15.Unit)) < 0.1) then 277 else 276
                            else
                                v14 = v15
                                dispatch10 = 277
                            end
                        end

                        if dispatchExit9 then
                            break
                        end
                    end

                    if not dispatchExit9 then end

                    dispatch = 286
                end
            elseif dispatch < 288 then
                if dispatch < 287 then
                    dispatch = if not a1.wantChest then 289 else 287
                else
                    v2 = skel:bone(rig.Body.chest)
                    dispatch = if not v2 then 289 else 288
                end
            elseif dispatch < 289 then
                skel:fk(v2)

                a1.chestXf = (CFrame.new(v2.Pc)) * v2.G * CFrame.new(-v2.P)
                dispatch = 289
            else
                a1.limited = 0
                limitsByName = rig.limitsByName
                v3 = nil
                v4 = nil
                local dispatchExit11 = nil

                for i24, i25 in limitsByName, v3, v4 do
                    local dispatch12 = 290

                    while true do
                        if not (dispatch12 < 292) then
                            if not (dispatch12 < 293) then
                                skel:set(v7, (CFrame.fromAxisAngle(v8, v10)))

                                a1.limited = a1.limited + 1
                                break
                            end

                            v8, v9 = v7.q:ToAxisAngle()
                            v10 = math.rad(i25)

                            if not (v10 < v9) then
                                break
                            else
                                dispatch12 = 293
                            end
                        elseif dispatch12 < 291 then
                            v7 = skel:bone(i24)

                            if not v7 then
                                break
                            else
                                dispatch12 = 291
                            end
                        elseif v7.qFrame ~= skel.frame then
                            break
                        else
                            dispatch12 = 292
                        end
                    end

                    if dispatchExit11 then
                        break
                    end
                end

                dispatch = 295
            end
        elseif dispatch < 301 then
            if dispatch < 297 then
                if dispatch < 296 then
                    riderBase = a1.riderBase
                    dispatch = if not riderBase then 300 else 296
                else
                    dispatch = if not (#a1.riders > 0) then 300 else 297
                end
            elseif dispatch < 300 then
                skel:fk(riderBase)

                v2 = (CFrame.new(riderBase.Pc)) * riderBase.G
                    * CFrame.new(-riderBase.P)
                riders = a1.riders
                v4 = nil
                v5 = nil
                local dispatchExit12 = nil

                for i26, i27 in riders, v4, v5 do
                    local dispatch13 = 298

                    while true do
                        G = riderBase.G
                        skel:set(i27, G)

                        v11 = v2 * i27.P - i27.P
                        skel:move(i27, v11)
                        break
                    end

                    if dispatchExit12 then
                        break
                    end
                end

                if not dispatchExit12 then end

                dispatch = 300
            else
                dispatch = if not a1.secondary then 304 else 301
            end
        elseif dispatch < 303 then
            dispatch = if dispatch < 302 then
                if not a2 then 304 else 302
            else
                if not a1.probes then 304 else 303
        else
            if not (dispatch < 304) then
                skel:write()
                return
            end

            a1.secondary:step(skel, u3042, a2)

            dispatch = 304
        end
    end
end

function u30.destroy(a1) -- Line: 759
    a1.skel:reset()
end

return u30