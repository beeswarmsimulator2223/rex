-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Climb
-- Decompile time: 140.02 ms

local u0 = {}
local Space = require(script.Parent.Space)
local Mantle = script.Parent:FindFirstChild("Mantle")
local u15 = Mantle

if u15 then
    u15 = require(Mantle)
end

local new = Vector3.new
local u17 = {HR = "FL", FL = "HL", HL = "FR", FR = "HR"}
local u18 = {FR = "HL", HL = "FL", FL = "HR", HR = "FR"}
local u19 = {HL = "HR", HR = "HL", FL = "FR", FR = "FL"}

local function smoothstep(a1, a2, a3) -- Line: 71
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function damp(a1, a2, a3, a4) -- Line: 76
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function faceHit(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: Space (val)
    -- types: a1: vector, a2: vector, a3: number, a4: userdata
    local v1 = Space.cast(a1, a2 * a3, a4)

    if v1 and (math.abs(v1.Normal.Y)) < 0.6 then
        return v1
    end

    return nil
end

local function scanRungs(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 91
    -- upvalues: Space (val), new (val)
    -- types: a1: vector, a2: vector, a3: number, a4: number, a5: number, a6: number, a7: userdata, a8: number
    local Distance, v1
    local v2 = {}
    local v3 = nil
    local v4 = a3
    local v5, v6, v7, v8, v9, v10, v11 = a4, a1, a2, a6, a7, a8, a5

    while v4 <= v5 do
        v1 = Space.cast(new(v6.X, v4, v6.Z), v7 * v8, v9)
        Distance = v1 and v1.Distance or (1 / 0)

        if v3 and v3 < (1 / 0) and v3 + v10 * 0.12 < Distance then
            table.insert(v2, v4 - v11 * 0.5)
        end

        v3 = Distance
        v4 = v4 + v11
    end

    return v2
end

function u0.ahead(a1, a2, a3, a4)
    -- Line: 110
    -- upvalues: Space (val), scanRungs (val)
    -- types: a1: userdata, a2: vector, a3: userdata, a4: number
    local Position = a1.Position
    local v1 = Space.cast(Position, a2 * (a4 * 2.6), a3)
    local v2 = if not v1 then
        nil
    else
        if not ((math.abs(v1.Normal.Y)) < 0.6) then nil else v1

    if v2 and v2.Instance:IsA("TrussPart") then
        return true
    end

    return #scanRungs(Position, a2, Position.Y - a4 * 2.2, Position.Y + a4 * 2.4, a4 * 0.15, a4 * 2.6, a3, a4)
        >= 2
end

function u0.face(a1, a2, a3)
    -- Line: 122
    -- upvalues: new (val), Space (val)
    -- types: a1: userdata, a2: userdata, a3: number
    local LookVector = a1.CFrame.LookVector
    local v1 = new(LookVector.X, 0, LookVector.Z)

    if v1.Magnitude < 0.001 then
        return nil
    end

    local v2 = Space.cast(a1.Position, v1.Unit * (a3 * 2.6), a2)
    local v3 = if not v2 then
        nil
    else
        if not ((math.abs(v2.Normal.Y)) < 0.6) then nil else v2

    if not v3 then
        v2 = Space.cast(a1.Position + new(0, a3 * 1.2, 0), v1.Unit * (a3 * 2.6), a2)
        v3 = if not v2 then
            nil
        else
            if not ((math.abs(v2.Normal.Y)) < 0.6) then nil else v2
    end

    if not v3 then
        return nil
    end

    v1 = new(v3.Normal.X, 0, v3.Normal.Z)

    return 0.001 < v1.Magnitude and -v1.Unit or nil
end

function u0.guess(a1, a2, a3) -- Line: 139; upvalues: new (val), u0 (val); types: a2: boolean, a3: number
    local root = a1.root
    local v1 = root.AssemblyLinearVelocity / a1.k
    local v2 = not a2

    if v2 then
        v2 = false

        if (math.abs(v1.Y)) < 6 then
            v2 = false

            if new(v1.X, 0, v1.Z).Magnitude < 2 then
                v2 = u0.face(root, a1.stance.params, a1.k) ~= nil
            end
        end
    end

    a1.climbGuess = v2 and (a1.climbGuess or 0) + a3 or 0

    return 0.15 <= a1.climbGuess
end

local function within(a1, a2, a3) -- Line: 149
    local v1 = {}

    for i, j in a1 do
        if a2 <= j and j <= a3 then
            table.insert(v1, j)
        end
    end

    return v1
end

local function nextRung(a1, a2, a3, a4) -- Line: 160
    local v1 = nil
    local v2 = nil
    local v3 = nil
    local v4, v5, v6 = a2, a1, a4

    for i, j in a3, v2, v3 do
        if not (v4 > 0) or not (v5.y + 0.05 * v6 < j) then
            if v4 < 0 and j < v5.y - 0.05 * v6 then
                if not v1 or v1 < j then
                    v1 = j
                end
            end
        elseif not v1 or j < v1 then
            v1 = j
        elseif v4 < 0 and j < v5.y - 0.05 * v6 then
            if not v1 or v1 < j then
                v1 = j
            end
        end
    end

    return v1
end

local function settle(a1, a2, a3, a4, a5, a6) -- Line: 173; upvalues: within (val)
    local v1 = within(a6, a4, a5)
    table.sort(v1)

    local v2 = (a4 + a5) / 2
    local v3 = v1[#v1] or a5
    local v4 = v1[#v1 - 1] or v1[1] and v3 or a4

    if #v1 == 0 then
        v3 = v2
        v4 = v2
    end

    local v5 = a1.holds[a2]
    local v6 = a1.holds[a3]
    local holds = a1.holds
    local v7 = {y = v3}
    v7.t = if not v5 then 1 else if not v5.at then 1 else 0
    v7.from = v5 and v5.at
    holds[a2] = v7
    local holds_2 = a1.holds
    v7 = {y = v4}
    v7.t = if not v6 then 1 else if not v6.at then 1 else 0
    v7.from = v6 and v6.at
    holds_2[a3] = v7
end

local function onFace(a1, a2, a3, a4, a5, a6)
    -- Line: 189
    -- upvalues: new (val), Space (val)
    -- types: a2: vector, a3: number, a4: number, a5: userdata, a6: number
    local v1 = (new(a2.X, a3, a2.Z)) + a1.side * a4
    local v2 = Space.cast(v1, a1.into * 2.6 * a6, a5)

    if v2 then
        return v2.Position
    end

    return v1 + a1.into * ((a1.point - v1):Dot(a1.into))
end

function u0.stop(a1) -- Line: 200
    a1.climb = nil
    a1.climbW = 0

    for i, j in a1.out do
        j.air = 0
    end
end

function u0:update(a2, a3)
    -- Line: 209
    -- upvalues: new (val), Space (val), scanRungs (val), u15 (val), settle (val), u17 (val), u18 (val), u19 (val)
    -- upvalues: nextRung (val), onFace (val)
    -- types: a2: number, a3: userdata
    local at_3, err, humanoid, success, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17,
        v18, v19, v20, v21, v22, v23, v24
    local space = self.space
    local k = self.k
    local root = self.root
    local params = self.stance.params
    local Position = root.Position
    local climb = self.climb

    if not climb then
        climb = {
            dir = 1,
            w = 1,
            pull = 0,
            sag = 0,
            sway = 0,
            close = 0,
            turn = "HR",
            since = 1,
            holds = {},
            rungs = {},
            handRungs = {},
            spacing = 1 * k,
        }
        self.climb = climb
    end

    self.moving = false
    self.locoW = 0
    local w_2 = climb.w
    local v25 = 1 - w_2
    local v26 = -10 * a2
    climb.w = w_2 + v25 * (1 - math.exp(v26))
    local w = climb.w
    local LookVector = root.CFrame.LookVector
    local v27 = new(LookVector.X, 0, LookVector.Z)
    v27 = 0.001 < v27.Magnitude and v27.Unit or Vector3.new(0, 0, -1)
    local v28 = Space.cast(Position, v27 * (2.6 * k), params)
    local v29 = if not v28 then
        nil
    else
        if not ((math.abs(v28.Normal.Y)) < 0.6) then nil else v28

    if not v29 then
        v26 = Space.cast(Position + (new(0, 1.2 * k, 0)), v27 * (2.6 * k), params)
        v29 = if not v26 then
            nil
        else
            if not ((math.abs(v26.Normal.Y)) < 0.6) then nil else v26
    end

    if v29 then
        v25 = new(v29.Normal.X, 0, v29.Normal.Z)
        v3 = 0.001 < v25.Magnitude and -v25.Unit or v27
        climb.into = v3
        climb.point = v29.Position
        climb.truss = v29.Instance:IsA("TrussPart")
    elseif not climb.into then
        v25 = Position + v27 * k
        climb.into = v27
        climb.point = v25
    end

    climb.side = climb.into:Cross((Vector3.new(0, 1, 0))).Unit

    if not climb.scanY then
        climb.scanY = Position.Y
        v27 = climb.truss and {}
            or scanRungs(Position, climb.into, Position.Y - 4 * k, Position.Y + 4 * k, 0.1 * k, 2.6 * k, params, k)

        if #v27 < 2 then
            v25 = climb.truss
                and v29 and v29.Instance.Position.Y - v29.Instance.Size.Y / 2
                or 0
            v3 = 1 * k
            v28 = v25 + math.floor((Position.Y - 4 * k - v25) / v3) * v3

            while v28 <= Position.Y + 4 * k do
                table.insert(
                    {},
                    v28
                )

                v28 = v28 + v3
            end
        end

        climb.rungs = v27
        v25 = {}
        v3 = #v27

        for i = 2, v3 do
            table.insert(v25, v27[i] - v27[i - 1])
        end

        table.sort(v25)

        v28 = v25[math.ceil(#v25 / 2)] or 1 * k
        v26 = 0.4 * k
        v4 = 3 * k
        climb.spacing = math.clamp(v28, v26, v4)
        climb.top = nil

        if u15 then
            humanoid = self.humanoid
            v3 = humanoid and humanoid.HipHeight + root.Size.Y / 2 or 3 * k
            success, err = pcall(u15.find, root, climb.into, params, k, v3, "reach")
            climb.top = success and err or nil
        end

        v3 = {}
        v26 = nil
        v4 = nil
        v1, v2, v5 = self, a2, a3

        for j, k2 in v27, v26, v4 do
            if not climb.top or k2 < climb.top.top - 0.25 * k then
                table.insert(v3, k2)
            end
        end

        if climb.top then
            table.insert(v3, climb.top.top)
        end

        climb.handRungs = v3
    else
        v25 = math.abs(Position.Y - climb.scanY)

        if 1.5 * k < v25 then
            climb.scanY = Position.Y
            v27 = climb.truss and {}
                or scanRungs(Position, climb.into, Position.Y - 4 * k, Position.Y + 4 * k, 0.1 * k, 2.6 * k, params, k)

            if #v27 < 2 then
                v25 = climb.truss
                    and v29
                        and v29.Instance.Position.Y - v29.Instance.Size.Y / 2
                    or 0
                v3 = 1 * k
                v28 = v25 + math.floor((Position.Y - 4 * k - v25) / v3) * v3

                while v28 <= Position.Y + 4 * k do
                    table.insert(
                        {},
                        v28
                    )

                    v28 = v28 + v3
                end
            end

            climb.rungs = v27
            v25 = {}
            v3 = #v27

            for n = 2, v3 do
                table.insert(v25, v27[n] - v27[n - 1])
            end

            table.sort(v25)

            v28 = v25[math.ceil(#v25 / 2)] or 1 * k
            v26 = 0.4 * k
            v4 = 3 * k
            climb.spacing = math.clamp(v28, v26, v4)
            climb.top = nil

            if u15 then
                humanoid = self.humanoid
                v3 = humanoid and humanoid.HipHeight + root.Size.Y / 2 or 3 * k
                success, err = pcall(u15.find, root, climb.into, params, k, v3, "reach")
                climb.top = success and err or nil
            end

            v3 = {}
            v26 = nil
            v4 = nil
            v1, v2, v5 = self, a2, a3

            for m, i5 in v27, v26, v4 do
                if not climb.top or i5 < climb.top.top - 0.25 * k then
                    table.insert(v3, i5)
                end
            end

            if climb.top then
                table.insert(v3, climb.top.top)
            end

            climb.handRungs = v3
        end
    end

    v29 = root.AssemblyLinearVelocity.Y / k

    if v29 > 0.2 then
        climb.dir = 1
    elseif v29 < -0.2 then
        climb.dir = -1
    end

    local stance = v1.stance
    local L = stance.arms.L or stance.arms.R
    local Y_5 = L.thigh.P.Y
    local L_2 = stance.legs.L or stance.legs.R
    local Y_6 = L_2.thigh.P.Y
    v4 = L_2.l1 + L_2.l2
    local AnkleHeight = v1.rig.AnkleHeight
    local gap = climb.gap or 1.15 + climb.close
    local v30 = gap - climb.close
    local v31 = math.max(v30 + L.thigh.P.Z - 0.1, 0.2)
    local v32 = math.sqrt((math.max((0.92 * (L.l1 + L.l2)) ^ 2 - v31 * v31, 0)))
    v31 = math.max(v30 + L_2.thigh.P.Z - 0.3, 0.1)
    v30 = math.sqrt((math.max((0.9 * v4) ^ 2 - v31 * v31, 0)))
    local u989 = Position.Y + (Y_5 + -0.15) * k
    local u996 = Position.Y + (Y_5 + math.min(1.3, v32)) * k
    local u982 = Position.Y + (Y_6 - math.min(v4 * 0.8, v30) - AnkleHeight) * k
    local u974 = Position.Y + (Y_6 - v4 * 0.32 - AnkleHeight) * k
    local holds = climb.holds

    local function lost(a1, a2, a3, a4) -- Line: 304; upvalues: holds (val), k (val)
        local v1 = not holds[a1]

        if not v1 then
            v1 = not holds[a2]

            if not v1 then
                v1 = true
                local v2 = math.max(holds[a1].y, holds[a2].y)

                if not (v2 < a3 - 1.5 * k) then
                    v2 = math.min(holds[a1].y, holds[a2].y)
                    v1 = a4 + 1.5 * k < v2
                end
            end
        end

        return v1
    end

    local v33 = not holds.HL

    if not v33 then
        v33 = not holds.HR

        if not v33 then
            v33 = true
            v6 = math.max(holds.HL.y, holds.HR.y)

            if not (v6 < u989 - 1.5 * k) then
                v6 = math.min(holds.HL.y, holds.HR.y)
                v33 = u996 + 1.5 * k < v6
            end
        end
    end

    if v33 then
        settle(climb, "HL", "HR", u989, u996, climb.handRungs)
    end

    v33 = not holds.FR

    if not v33 then
        v33 = not holds.FL

        if not v33 then
            v33 = true
            v6 = math.max(holds.FR.y, holds.FL.y)

            if not (v6 < u982 - 1.5 * k) then
                v6 = math.min(holds.FR.y, holds.FL.y)
                v33 = u974 + 1.5 * k < v6
            end
        end
    end

    if v33 then
        settle(climb, "FR", "FL", u982, u974, climb.rungs)
    end

    local dir = climb.dir
    v26 = dir > 0 and u17 or u18
    climb.since = climb.since + v2

    local function reach(a1) -- Line: 317; upvalues: u989 (val), u996 (val), climb (ref), u982 (val), u974 (val)
        if a1 ~= "HL" and a1 ~= "HR" then
            return u982, u974, climb.rungs
        end

        return u989, u996, climb.handRungs
    end

    local function go(a1, a2) -- Line: 323; upvalues: holds (val), climb (ref)
        local v1 = holds[a1]
        v1.from = v1.at
        v1.y = a2
        v1.t = 0
        climb.since = 0
    end

    local function ready(a1) -- Line: 328; upvalues: holds (val), u19 (upval)
        local v1 = false

        if 1 <= holds[a1].t then
            local t = holds[u19[a1]].t
            v1 = (if a1 == "HL" then 0.6 else if a1 ~= "HR" then 0.7 else 0.6) <= t
        end

        return v1
    end

    if 0.05 < (math.abs(v29)) then
        local rungs_2, t_2, y_9
        v6 = nil
        v7 = nil

        for i6, i7 in holds, v6, v7 do
            if i6 == "HL" then
                v10 = u989
                v11 = u996
                rungs_2 = climb.handRungs
            elseif i6 ~= "HR" then
                v10 = u982
                v11 = u974
                rungs_2 = climb.rungs
            else
                v10 = u989
                v11 = u996
                rungs_2 = climb.handRungs
            end

            if not (dir > 0) then
                v13 = false

                if dir < 0 then
                    y_9 = i7.y
                    v13 = v11 + 0.5 * climb.spacing < y_9
                end
            else
                v13 = true

                if not (i7.y < v10 - 0.5 * climb.spacing) then
                    v13 = false

                    if dir < 0 then
                        y_9 = i7.y
                        v13 = v11 + 0.5 * climb.spacing < y_9
                    end
                end
            end

            v11 = v13

            if v11 then
                v11 = false

                if 1 <= holds[i6].t then
                    t_2 = holds[u19[i6]].t
                    v11 = (if i6 == "HL" then 0.6 else if i6 ~= "HR" then 0.7 else 0.6) <= t_2
                end

                if v11 then
                    v11 = nextRung(i7, dir, rungs_2, k)
                end
            end

            if v11 then
                v13 = holds[i6]
                v13.from = v13.at
                v13.y = v11
                v13.t = 0
                climb.since = 0
            end
        end

        local turn = v26[climb.turn] and climb.turn or "HR"

        if 0.1 <= climb.since then
            v6 = false

            if 1 <= holds[turn].t then
                local t = holds[u19[turn]].t
                v6 = (if turn == "HL" then 0.6 else if turn ~= "HR" then 0.7 else 0.6) <= t
            end

            if v6 then
                local rungs

                if turn == "HL" then
                    v6 = u989
                    v7 = u996
                    rungs = climb.handRungs
                elseif turn ~= "HR" then
                    v6 = u982
                    v7 = u974
                    rungs = climb.rungs
                else
                    v6 = u989
                    v7 = u996
                    rungs = climb.handRungs
                end

                v9 = nextRung(holds[turn], dir, rungs, k)

                if not v9 then
                    climb.turn = v26[turn]
                elseif not (dir > 0) then
                    if dir < 0 and v6 <= v9 then
                        v8 = holds[turn]
                        v8.from = v8.at
                        v8.y = v9
                        v8.t = 0
                        climb.since = 0
                        climb.turn = v26[turn]
                    end
                elseif v9 <= v7 or dir < 0 and v6 <= v9 then
                    v8 = holds[turn]
                    v8.from = v8.at
                    v8.y = v9
                    v8.t = 0
                    climb.since = 0
                    climb.turn = v26[turn]
                end
            end
        end
    end

    v33 = 0
    v6 = 0
    v4 = (1 / 0)
    local top_3 = climb.top
    v8 = nil
    v9 = nil

    for i8, i9 in holds, v8, v9 do
        v28 = true

        if i8 ~= "HL" then
            v28 = i8 == "HR"
        end

        v3 = if i8 == "HL" then -1 else if i8 ~= "FL" then 1 else -1
        v25 = v28

        if v25 then
            v25 = false

            if top_3 ~= nil then
                v25 = (math.abs(i9.y - top_3.top)) < 0.02 * k
            end
        end

        if i9.onTop ~= nil and v25 ~= i9.onTop and i9.at then
            i9.from = i9.at
            i9.t = 0
        end

        i9.onTop = v25
        v13 = nil

        if not v25 then
            v19 = if not v28 then 0.06 else 0.05
            v17 = i9.y - v19 * k
            v18 = v3 * (if not v28 then 0.24 else 0.42) * k
            v14 = onFace(climb, Position, v17, v18, params, k)
            v4 = math.min(v4, ((v14 - Position):Dot(climb.into)))
            v18 = if not v28 then 0.3 else 0.1
            v12 = v14 - climb.into * v18 * k
            v12 = if not v28 then
                new(v12.X, i9.y + AnkleHeight * k, v12.Z)
            else
                v12 + Vector3.new(0, 0.019999999552965164, 0) * k
        else
            v29 = top_3.edge
                + top_3.into:Cross((Vector3.new(0, 1, 0))).Unit * (v3 * 0.42 * k)
            v12 = v29 + top_3.into * (0.14 * k) + Vector3.new(0, 1, 0) * (0.07 * k)
            v13 = v29 + Vector3.new(0, 1, 0) * (0.45 * k) - top_3.into * (0.25 * k)
        end

        if not (i9.t < 1) then
            i9.at = v12
        else
            v18 = if not v28 then 0.26 else 0.32
            v15 = i9.t + v2 / v18
            i9.t = math.min(v15, 1)
            v25 = i9.t * i9.t * i9.t * (i9.t * (i9.t * 6 - 15) + 10)
            v14 = i9.from or v12
            v15 = math.sin(3.141592653589793 * i9.t)

            if not v13 then
                v17 = v14:Lerp(v12, v25)
                v21 = if not v28 then 0.2 else 0.28
                i9.at = v17 - climb.into * v21 * k * v15

                if not v28 then
                    at_3 = i9.at
                    v20 = 0.12 * k
                    v22 = 3.141592653589793 * v25
                    i9.at = at_3 + Vector3.new(0, 1, 0) * (v20 * math.sin(v22) * v25)
                end
            else
                v16 = 1 - v25
                v18 = v14 * (v16 * v16) + v13 * (2 * v16 * v25)
                i9.at = v18 + v12 * (v25 * v25)
            end

            if not v28 and v33 < v15 then
                v33 = v15
                v6 = v3
            end
        end
    end

    local sag = climb.sag
    v11 = v33 - sag
    v14 = -10 * v2
    climb.sag = sag + v11 * (1 - math.exp(v14))
    local sway = climb.sway
    v11 = -v6 * v33 - sway
    v14 = -6 * v2
    climb.sway = sway + v11 * (1 - math.exp(v14))

    if v4 < (1 / 0) then
        local gap_2 = climb.gap or v4 / k
        v11 = v4 / k - gap_2
        v14 = -6 * v2
        climb.gap = gap_2 + v11 * (1 - math.exp(v14))
    end

    local close = climb.close
    v11 = (math.clamp((climb.gap or 1.15) - 1.15, 0, 0.45)) - close
    v14 = -6 * v2
    climb.close = close + v11 * (1 - math.exp(v14))
    local rot = v1.rot

    table.clear(rot)

    local bones = v1.bones

    local function q(a1, a2, a3, a4) -- Line: 418; upvalues: rot (val), w (val)
        if a1 then
            rot[a1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(a2 * 0.017453292519943295, a3 * 0.017453292519943295, a4 * 0.017453292519943295), w))
        end
    end

    local pull = climb.pull
    v11 = (if not (holds.HR.y < holds.HL.y) then -1 else 1) - pull
    v14 = -5 * v2
    climb.pull = pull + v11 * (1 - math.exp(v14))
    local pull_2 = climb.pull
    local rootBone = v1.rootBone
    v8 = pull_2 * 2

    if rootBone then
        rot[rootBone] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(-0.05235987755982989, 0, v8 * 0.017453292519943295), w))
    end

    local pelvis = bones.pelvis
    v8 = -pull_2 * 3

    if pelvis then
        rot[pelvis] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0, 0, v8 * 0.017453292519943295), w))
    end

    local spine1 = bones.spine1

    if spine1 then
        rot[spine1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(-0.03490658503988659, 0, 0), w))
    end

    local spine2 = bones.spine2

    if spine2 then
        rot[spine2] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(-0.03490658503988659, 0, 0), w))
    end

    local chest = bones.chest
    v8 = -pull_2 * 2

    if chest then
        rot[chest] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0.03490658503988659, 0, v8 * 0.017453292519943295), w))
    end

    v4 = if not (0 < climb.dir) then -18 else 14
    v8 = climb.look or 0
    v10 = v4 - v8
    v13 = -3 * v2
    climb.look = v8 + v10 * (1 - math.exp(v13))
    local neck = bones.neck
    v8 = climb.look * 0.5

    if neck then
        rot[neck] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v8 * 0.017453292519943295, 0, 0), w))
    end

    local head = bones.head
    v8 = climb.look * 0.5

    if head then
        rot[head] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v8 * 0.017453292519943295, 0, 0), w))
    end

    local pose = v1.pose or {}
    v1.pose = pose
    v1.pose.rot = rot
    v1.pose.moves = v1:eyesUpdate(v2)
    v1.pose.offset = new(climb.sway * 0.05, -climb.sag * 0.07, -climb.close)
    local armsOut = v1.armsOut

    table.clear(armsOut)

    local v34 = top_3 and v5:VectorToObjectSpace(top_3.into)
    v7 = {"L", "R"}
    v8 = nil
    v9 = nil

    for i10, i11 in v7, v8, v9 do
        v4 = holds["H" .. i11]
        v24 = v5:PointToObjectSpace((space:p(v4.at)))
        v23 = new((if i11 ~= "L" then 1 else -1) * 0.35, -1, 0.5)
        v12 = nil

        if v4.onTop and v34 then
            v12 = CFrame.Angles(0, not (i11 ~= "R") and math.atan2(-v34.Z, v34.X) or math.atan2(v34.Z, -v34.X), 0)
        end

        v13 = {onWall = true, weight = w, target = v24}
        v13.pole = v4.onTop and new(v26 * 0.7, -0.4, 0.7) or v23
        v13.rot = v12
        armsOut[i11] = v13
    end

    v1.pose.arms = armsOut
    v8 = nil
    v9 = nil

    for i12, i13 in v1.out, v8, v9 do
        v33 = holds["F" .. i12]
        v34 = if i12 ~= "L" then 1 else -1
        v12 = v5:PointToObjectSpace((space:p(v33.at)))
        i13.air = w
        i13.airAnkle = v12
        v14 = v33.t < 1 and math.sin(3.141592653589793 * v33.t) * -20 or -4
        i13.airPitch = v14 * 0.017453292519943295
        i13.yaw = v34 * 14 * 0.017453292519943295
        i13.pos = new(v12.X, 0, v12.Z)
        i13.lift = 0
        i13.plant = 0
        i13.swing = nil
        i13.land = nil
        i13.pitch = 0
        i13.still = false
        v12 = v1.feet[i12]
        v12.lock = nil
        v12.step = nil
        v12.cyc = nil
        v12.aimAt = nil
    end

    stance:update(v2, v1.out, v1.pose)
end

return u0