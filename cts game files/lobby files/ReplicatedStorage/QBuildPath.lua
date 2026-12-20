-- Script path: game:GetService("ReplicatedStorage").QBuildPath
-- Decompile time: 44.06 ms

local u0 = {
    STEP = 5,
    RISE = 2.5,
    SNAP_RADIUS = 14,
    PAIR_TURN = 4,
    WIDTH_MIN = 5,
    WIDTH_MAX = 100,
    BEND_MAX = 200,
    LIFT_MAX = 100,
    TURN_MAX = 90,
    PIECES = {
        platform = {len = 5, wid = 5, rise = 0},
        ramp = {len = 5, wid = 5, rise = 2.5},
        largeplatform = {len = 10, wid = 10, rise = 0},
        largeramp = {len = 10, wid = 10, rise = 2.5},
        largerramp = {len = 10, wid = 10, rise = 5},
    },
}

local function num(a1, a2, a3, a4) -- Line: 19
    local v1 = tonumber(a1)

    if v1 == nil or v1 ~= v1 then
        v1 = a2
    end

    return (math.clamp(v1, a3, a4))
end

function u0.options(a1) -- Line: 27; upvalues: u0 (val)
    local v1 = not (type(a1) ~= "table") and a1 or {}
    local v2 = {small = v1.small ~= false}
    v2.snap = v1.snap ~= false
    v2.curve = v1.curve == true
    local bendLR = v1.bendLR
    local v3 = -u0.BEND_MAX
    local BEND_MAX = u0.BEND_MAX
    local v4 = tonumber(bendLR)

    if v4 == nil or v4 ~= v4 then
        v4 = 0
    end

    v2.bendLR = math.clamp(v4, v3, BEND_MAX)
    local bendUD = v1.bendUD
    v3 = -u0.LIFT_MAX
    local LIFT_MAX = u0.LIFT_MAX
    v4 = tonumber(bendUD)

    if v4 == nil or v4 ~= v4 then
        v4 = 0
    end

    v2.bendUD = math.clamp(v4, v3, LIFT_MAX)
    local turnA = v1.turnA
    v3 = -u0.TURN_MAX
    local TURN_MAX = u0.TURN_MAX
    v4 = tonumber(turnA)

    if v4 == nil or v4 ~= v4 then
        v4 = 0
    end

    v2.turnA = math.clamp(v4, v3, TURN_MAX)
    local turnB = v1.turnB
    v3 = -u0.TURN_MAX
    local TURN_MAX_2 = u0.TURN_MAX
    v4 = tonumber(turnB)

    if v4 == nil or v4 ~= v4 then
        v4 = 0
    end

    v2.turnB = math.clamp(v4, v3, TURN_MAX_2)
    local v5 = if not v2.small then 10 else 5
    local width = v1.width
    local WIDTH_MIN = u0.WIDTH_MIN
    local WIDTH_MAX = u0.WIDTH_MAX
    v3 = tonumber(width)

    if v3 == nil or v3 ~= v3 then
        v3 = 10
    end

    v2.width = math.max(v5, (math.ceil((math.clamp(v3, WIDTH_MIN, WIDTH_MAX)) / v5 - 1e-06)) * v5)

    return v2
end

function u0.folders() -- Line: 48
    local v1
    local v2 = {}

    for i, v in ipairs({"breakables", "DestructibleObjects"}) do
        v1 = workspace:FindFirstChild(v)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function horizontal(a1) -- Line: 60
    local v1 = Vector3.new(a1.X, 0, a1.Z)
    return 0.0001 < v1.Magnitude and v1.Unit or nil
end

local function yaw(a1, a2) -- Line: 66
    if a2 == 0 then
        return a1
    end

    return (CFrame.Angles(0, -math.rad(a2), 0)):VectorToWorldSpace(a1)
end

local function facesOf(a1, a2) -- Line: 72; upvalues: u0 (val)
    local v1
    local Pivot = a1:GetPivot()
    local Y = Pivot.Position.Y
    local u7 = {}

    local function add(a1_2, a2, a3) -- Line: 77; upvalues: Pivot (val), u7 (val), a1 (val)
        local v1 = Pivot:VectorToWorldSpace(a1_2)
        local v2 = Vector3.new(v1.X, 0, v1.Z)
        local Unit = 0.0001 < v2.Magnitude and v2.Unit or nil

        if not Unit then
            return
        end

        v1 = Pivot.Position + Pivot:VectorToWorldSpace(a1_2) * a2
        table.insert(
            u7,
            {pos = Vector3.new(v1.X, a3, v1.Z), normal = Unit, model = a1}
        )
    end

    if a2.rise ~= 0 then
        v1 = a2.len / 2
        add(Vector3.new(-1, -0, -0), v1, Y)

        v1 = a2.len / 2
        add(Vector3.new(1, 0, 0), v1, Y + a2.rise)

        return u7
    end

    v1 = a2.len / 2
    add(Vector3.new(1, 0, 0), v1, Y + u0.RISE)

    v1 = a2.len / 2
    add(Vector3.new(-1, -0, -0), v1, Y + u0.RISE)

    v1 = a2.wid / 2
    add(Vector3.new(0, 0, 1), v1, Y + u0.RISE)

    v1 = a2.wid / 2
    add(Vector3.new(-0, -0, -1), v1, Y + u0.RISE)

    return u7
end

function u0.snap(a1, a2, a3, a4) -- Line: 100; upvalues: u0 (val), facesOf (val)
    local v1, v2, v3, v4
    local v5 = nil
    local v6 = (1 / 0)
    local v7 = u0.SNAP_RADIUS + 8
    local v8, v9, v10 = a1, a4, a2

    for i, v in ipairs(a3) do
        for i2, i3 in ipairs(v:GetChildren()) do
            v1 = i3:IsA("Model") and u0.PIECES[i3.Name]

            if v1 and i3:FindFirstChild("creator") then
                if v9 == nil then
                    v2 = i3:GetPivot().Position - v8

                    if math.abs(v2.X) <= v7
                        and math.abs(v2.Z) <= v7
                        and (math.abs(v2.Y)) <= 15 then
                        for i4, j in ipairs((facesOf(i3, v1))) do
                            v3 = j.pos - v8
                            v4 = (Vector3.new(v3.X, 0, v3.Z)).Magnitude
                                + math.abs(v3.Y) * 0.5

                            if v10 and (j.normal:Dot(v10)) < 0 then
                                v4 = v4 + 10
                            end

                            if v4 <= u0.SNAP_RADIUS and v4 < v6 then
                                v5 = j
                                v6 = v4
                            end
                        end
                    end
                elseif i3:GetAttribute("QBuildRun") ~= v9 then
                    v2 = i3:GetPivot().Position - v8

                    if math.abs(v2.X) <= v7
                        and math.abs(v2.Z) <= v7
                        and (math.abs(v2.Y)) <= 15 then
                        for i5, k in ipairs((facesOf(i3, v1))) do
                            v3 = k.pos - v8
                            v4 = (Vector3.new(v3.X, 0, v3.Z)).Magnitude
                                + math.abs(v3.Y) * 0.5

                            if v10 and (k.normal:Dot(v10)) < 0 then
                                v4 = v4 + 10
                            end

                            if v4 <= u0.SNAP_RADIUS and v4 < v6 then
                                v5 = k
                                v6 = v4
                            end
                        end
                    end
                end
            end
        end
    end

    return v5
end

function u0.plan(a1, a2, a3, a4) -- Line: 131; upvalues: u0 (val)
    local v1 = a1

    if typeof(v1) == "Vector3" then
        v1 = a2

        if typeof(v1) == "Vector3" then
            local Unit, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
            local v15 = u0.options(a3)
            v1 = u0.folders()
            local v16 = a2 - a1
            local v17 = Vector3.new(v16.X, 0, v16.Z)

            if not (0.0001 < v17.Magnitude) then
                Unit = nil
            else
                Unit = v17.Unit

                if not Unit then
                    Unit = nil
                end
            end

            if not Unit then
                return nil, "Points A and B are on top of each other"
            end

            v16 = nil
            v17 = nil

            if v15.snap then
                v16 = u0.snap(a1, Unit, v1, a4)
                v17 = u0.snap(a2, -Unit, v1, a4)

                if v16 then
                    a1 = v16.pos
                end

                if v17 then
                    a2 = v17.pos
                end

                v2 = a2 - a1
                local v18 = Vector3.new(v2.X, 0, v2.Z)
                Unit = 0.0001 < v18.Magnitude and v18.Unit or nil

                if not Unit then
                    return nil, "Points A and B snapped onto the same spot"
                end
            end

            local Magnitude = Vector3.new(a2.X - a1.X, 0, a2.Z - a1.Z).Magnitude

            if Magnitude < u0.STEP * 0.5 then
                return nil, "Points A and B are too close together"
            end

            local v19 = Unit
            v2 = Unit
            local bendLR = 0
            local bendUD = 0

            if v15.curve then
                local normal = v16 and v16.normal or Unit
                local turnA = v15.turnA
                v19 = if turnA ~= 0 then
                    (CFrame.Angles(0, -math.rad(turnA), 0)):VectorToWorldSpace(normal)
                else
                    normal
                local v20 = v17 and -v17.normal or Unit
                local turnB = v15.turnB
                v2 = if turnB ~= 0 then
                    (CFrame.Angles(0, -math.rad(turnB), 0)):VectorToWorldSpace(v20)
                else
                    v20
                bendLR = v15.bendLR
                bendUD = v15.bendUD
            end

            local u180 = Unit:Cross((Vector3.new(0, 1, 0)))
            local u193 = Vector3.new(a1.X, 0, a1.Z)
            local u205 = Vector3.new(a2.X, 0, a2.Z)
            local u218 = v19 * Magnitude
            local u221 = v2 * Magnitude

            local function bump(a1) -- Line: 173
                return 16 * a1 * a1 * (1 - a1) * (1 - a1)
            end

            local function at(a1)
                -- Line: 175
                -- upvalues: u193 (val), u218 (val), u205 (val), u221 (val), u180 (val), bendLR (ref)
                local v1 = a1 * a1
                local v2 = a1 * a1 * a1

                return u193 * (2 * v2 - 3 * v1 + 1) + u218 * (v2 - 2 * v1 + a1)
                    + u205 * (-2 * v2 + 3 * v1)
                    + u221 * (v2 - v1)
                    + u180 * (bendLR * (16 * a1 * a1 * (1 - a1) * (1 - a1)))
            end

            local function heightAt(a1_2) -- Line: 183; upvalues: a1 (ref), a2 (ref), bendUD (ref)
                return a1.Y + (a2.Y - a1.Y) * a1_2
                    + bendUD * (16 * a1_2 * a1_2 * (1 - a1_2) * (1 - a1_2))
            end

            local u233 = math.clamp(math.ceil(Magnitude * 2), 32, 20000)
            local u234 = {}
            u234[1] = u193 * 1 + u218 * 0 + u205 * 0 + u221 * 0 + u180 * (bendLR * 0)
            local u246 = {0}

            for i = 1, u233 do
                u234[i + 1] = (at(i / u233))
                v3 = i + 1
                u246[v3] = u246[i] + (u234[i + 1] - u234[i]).Magnitude
            end

            local u1043 = u246[u233 + 1]

            local function sample(a1)
                -- Line: 197
                -- upvalues: u234 (val), Unit (ref), u1043 (val), u233 (val), u246 (val)
                local v1, v2

                if a1 <= 0 then
                    v1 = u234[2] - u234[1]
                    v2 = Vector3.new(v1.X, 0, v1.Z)
                    local Unit_2 = 0.0001 < v2.Magnitude and v2.Unit or nil or Unit

                    return u234[1] + Unit_2 * a1, Unit_2, 0
                end

                if u1043 <= a1 then
                    v1 = u234[u233 + 1] - u234[u233]
                    v2 = Vector3.new(v1.X, 0, v1.Z)
                    local Unit_3 = 0.0001 < v2.Magnitude and v2.Unit or nil or Unit

                    return u234[u233 + 1] + Unit_3 * (a1 - u1043), Unit_3, 1
                end

                local v3 = 1
                v1 = u233

                while v3 < v1 do
                    v2 = (v3 + v1) // 2

                    if not (u246[v2 + 1] < a1) then
                        v1 = v2
                    else
                        v3 = v2 + 1
                    end
                end

                v1 = (a1 - u246[v3]) / math.max(u246[v3 + 1] - u246[v3], 1e-06)
                local v4 = u234[v3 + 1] - u234[v3]
                local v5 = Vector3.new(v4.X, 0, v4.Z)
                local Unit_4 = 0.0001 < v5.Magnitude and v5.Unit or nil or Unit

                return (u234[v3]:Lerp(u234[v3 + 1], v1)), Unit_4, (v3 - 1 + v1) / u233
            end

            local STEP = v15.small and u0.STEP or u0.STEP * 2

            local function curvature(a1) -- Line: 224; upvalues: sample (val)
                local v1, v2
                _, v1 = sample(a1 - 1)
                _, v2 = sample(a1 + 1)

                return math.acos((math.clamp(v1:Dot(v2), -1, 1))) / 2
            end

            v3 = {}
            local v21 = 0
            local v22 = v15.width / 2

            repeat
                if not (v21 < u1043 - 0.05) then
                    if #v3 ~= 0 then
                        break
                    end
                end

                if not v15.curve then
                    v4 = 0
                else
                    v5 = v21 + STEP / 2
                    _, v6 = sample(v5 - 1)
                    _, v7 = sample(v5 + 1)
                    v4 = math.acos((math.clamp(v6:Dot(v7), -1, 1))) / 2 or 0
                end

                v5 = STEP * math.clamp(1 - v4 * v22, 0.5, 1)
                table.insert(v3, v5)

                v21 = v21 + v5
            until #v3 > 20000

            v22 = #v3

            if not v16 or not v17 then
                v4 = if not v16 then v17 and u1043 - v21 or (u1043 - v21) / 2 else 0
            else
                local v23 = u1043 / v21

                for j = 1, v22 do
                    v3[j] = v3[j] * v23
                end

                v4 = 0
            end

            v21 = if not v15.small then 2 else 1
            local Y = a1.Y
            local v24 = false
            local v25 = {}
            v6 = v4

            for k = 1, v22 do
                v4 = v6 + v3[k]
                _, _, v9 = sample(v4)
                v13 = a1.Y + (a2.Y - a1.Y) * v9
                v14 = 16 * v9 * v9 * (1 - v9)
                v8 = math.round((v13 + bendUD * (v14 * (1 - v9)) - Y) / u0.RISE)

                if v21 < math.abs(v8) then
                    v24 = true
                    v8 = v8 < 0 and -v21 or v21
                end

                v10, v11 = sample((v6 + v4) / 2)
                v12 = {
                    pos = v10,
                    tan = v11,
                    gain = v8 * u0.RISE,
                    deck = Y,
                    sEnd = v4,
                }
                v25[k] = v12
                Y = Y + v8 * u0.RISE
                v6 = v4
            end

            v6 = math.floor(v15.width / 5 + 0.5)
            v5 = {}
            local v26 = v6 - 1

            for n = 0, v26 do
                v5[n + 1] = (n - (v6 - 1) / 2) * 5
            end

            local u1017 = {}

            local function emit(a1, a2, a3, a4, a5) -- Line: 287; upvalues: u0 (upval), u1017 (val)
                local v1, v2

                if a4 == 0 then
                    v1 = a5 - u0.RISE
                    v2 = a3
                elseif not (a4 > 0) then
                    v1 = a5 + a4
                    v2 = -a3
                else
                    v1 = a5
                    v2 = a3
                end

                table.insert(
                    u1017,
                    {
                        name = a1,
                        cf = CFrame.fromMatrix(Vector3.new(a2.X, v1, a2.Z), v2, (Vector3.new(0, 1, 0))),
                    }
                )
            end

            local function largeName(a1) -- Line: 304; upvalues: u0 (upval)
                local v1 = math.abs(a1)

                if v1 < 0.001 then
                    return "largeplatform"
                end

                if v1 <= u0.RISE + 0.001 then
                    return "largeramp"
                end

                return "largerramp"
            end

            local function smallName(a1) -- Line: 310
                if a1 == 0 then
                    return "platform"
                end

                return "ramp"
            end

            local function rightOf(a1) -- Line: 314
                return a1:Cross((Vector3.new(0, 1, 0)))
            end

            if v15.small then
                local v27, v28
                local v29 = 1

                while v29 <= v22 do
                    v27 = v25[v29]
                    v8 = v25[v29 + 1]
                    v9 = false

                    if v8 ~= nil then
                        v9 = false

                        if 0 <= v27.gain * v8.gain then
                            v9 = (math.deg((math.acos((math.clamp(v27.tan:Dot(v8.tan), -1, 1))))))
                                <= u0.PAIR_TURN
                        end
                    end

                    if not v9 then
                        v10 = v27.tan:Cross((Vector3.new(0, 1, 0)))

                        for m = 1, v6 do
                            emit(if v27.gain ~= 0 then "ramp" else "platform", v27.pos + v10 * v5[m], v27.tan, v27.gain, v27.deck)
                        end

                        v29 = v29 + 1
                    else
                        v10, v11 = sample(v27.sEnd)
                        v12 = v11:Cross((Vector3.new(0, 1, 0)))
                        v28 = v27.gain + v8.gain
                        v13 = 1

                        while v13 + 1 <= v6 do
                            v14 = math.abs(v28)
                            emit(if not (v14 < 0.001) then if not (v14 <= u0.RISE + 0.001) then "largerramp" else "largeramp" else "largeplatform", v10 + v12 * ((v5[v13] + v5[v13 + 1]) / 2), v11, v28, v27.deck)

                            v13 = v13 + 2
                        end

                        if v13 == v6 then
                            emit(if v27.gain ~= 0 then "ramp" else "platform", v27.pos + v27.tan:Cross((Vector3.new(0, 1, 0))) * v5[v6], v27.tan, v27.gain, v27.deck)
                            emit(if v8.gain ~= 0 then "ramp" else "platform", v8.pos + v8.tan:Cross((Vector3.new(0, 1, 0))) * v5[v6], v8.tan, v8.gain, v8.deck)
                        end

                        v29 = v29 + 2
                    end
                end
            else
                local v30

                for i2, v in ipairs(v25) do
                    v11 = v.tan:Cross((Vector3.new(0, 1, 0)))
                    v12 = v6 - 1

                    for i5 = 1, v12, 2 do
                        v30 = math.abs(v.gain)
                        emit(if not (v30 < 0.001) then if not (v30 <= u0.RISE + 0.001) then "largerramp" else "largeramp" else "largeplatform", v.pos + v11 * ((v5[i5] + v5[i5 + 1]) / 2), v.tan, v.gain, v.deck)
                    end
                end
            end

            return {
                pieces = u1017,
                count = #u1017,
                length = u1043,
                a = a1,
                b = a2,
                snapA = v16 ~= nil,
                snapB = v17 ~= nil,
                opts = v15,
                note = if not v24 then nil else "target height was too steep, clamped to the ramps' grade",
            }
        end
    end

    return nil, "Set both point A and point B first"
end

return u0