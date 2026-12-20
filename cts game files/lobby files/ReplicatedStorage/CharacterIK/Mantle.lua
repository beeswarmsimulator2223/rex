-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Mantle
-- Decompile time: 125.57 ms

local blended
local u0 = {}
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local Space = require(script.Parent.Space)
local new = Vector3.new
u0.MIN_H = 1.15
u0.MAX_H = 8.2
u0.LOW_MAX = 3.9
u0.LADDER_NEAR = 0.9

local function clamp01(a1) -- Line: 60
    return (math.clamp(a1, 0, 1))
end

local function smoothstep(a1, a2, a3) -- Line: 64
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - 2 * v1)
end

local function smoother(a1) -- Line: 69
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
end

local function yawOf(a1) -- Line: 74; types: a1: vector
    return (math.atan2(-a1.X, -a1.Z))
end

local function flat(a1) -- Line: 78; upvalues: new (val); types: a1: vector
    local v1 = new(a1.X, 0, a1.Z)
    return 0.0001 < v1.Magnitude and v1.Unit or nil
end

local function isCharacter(a1) -- Line: 83; types: a1: userdata
    local v1 = a1:FindFirstAncestorOfClass("Model")
    local v2 = false

    if v1 ~= nil then
        v2 = v1:FindFirstChildOfClass("Humanoid") ~= nil
    end

    return v2
end

local function curve(a1, a2) -- Line: 91; types: a2: number?
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12 = a2

    for i, j in a1, v10, v11 do
        if #v8 == 0 then
            table.insert(v8, j[1])
            table.insert(v9, j[2])
        else
            v7 = j[1]

            if not (v8[#v8] + 0.0001 < v7) then
                v9[#v9] = j[2]
            else
                table.insert(v8, j[1])
                table.insert(v9, j[2])
            end
        end
    end

    local v13 = #v8
    v10 = {}
    v11 = {}
    local v14 = v13 - 1

    for k = 1, v14 do
        v2 = v9[k + 1] - v9[k]
        v4 = v8[k + 1]
        v10[k] = v2 / (v4 - v8[k])
    end

    v11[1] = 0
    v11[v13] = 0

    if v12 and v13 > 1 and 0 < v12 * v10[1] then
        v11[1] = (math.sign(v10[1]))
            * math.min(math.abs(v12), (math.abs(v10[1])) * 3)
    end

    v14 = v13 - 1

    for n = 2, v14 do
        v1 = v10[n - 1]
        v2 = v10[n]

        if not (v1 * v2 <= 0) then
            v3 = v8[n] - v8[n - 1]
            v4 = v8[n + 1] - v8[n]
            v5 = 2 * v4 + v3
            v6 = v4 + 2 * v3
            v11[n] = (v5 + v6) / (v5 / v1 + v6 / v2)
        else
            v11[n] = 0
        end
    end

    return {t = v8, v = v9, m = v11}
end

local function sample(a1, a2) -- Line: 123; types: a2: number
    local t = a1.t
    local v = a1.v
    local m = a1.m
    local v1 = #t

    if v1 ~= 1 and not (a2 <= t[1]) then
        if t[v1] <= a2 then
            return v[v1]
        end

        v1 = 1

        while t[v1 + 1] < a2 do
            v1 = v1 + 1
        end

        local v2 = t[v1 + 1] - t[v1]
        local v3 = (a2 - t[v1]) / v2
        local v4 = v3 * v3
        local v5 = v4 * v3

        return (2 * v5 - 3 * v4 + 1) * v[v1] + (v5 - 2 * v4 + v3) * v2 * m[v1]
            + (3 * v4 - 2 * v5) * v[v1 + 1]
            + (v5 - v4) * v2 * m[v1 + 1]
    end

    return v[1]
end

local function ledge(a1, a2, a3, a4) -- Line: 147; types: a2: number, a3: number, a4: number
    return a1.o + a1.into * (a2 * a1.k) + a1.side * (a3 * a1.k)
        + Vector3.new(0, 1, 0) * (a4 * a1.k)
end

local function toLedge(a1, a2) -- Line: 151; types: a2: vector
    local v1 = a2 - a1.o
    return (v1:Dot(a1.into)) / a1.k, (v1:Dot(a1.side)) / a1.k, v1.Y / a1.k
end

function u0.plan(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 162
    -- upvalues: curve (val)
    -- types: a1: string, a2: string, a3: vector, a4: vector, a5: vector, a6: vector, a7: number, a8: number
    -- types: a9: number?, a10: number?
    local v1, v2
    local Unit = a5:Cross((Vector3.new(0, 1, 0))).Unit
    local v3 = {
        kind = a1,
        from = a2,
        r0 = a3,
        edge = a4,
        into = a5,
        side = Unit,
        o = a4 + Unit * (a3 - a4):Dot(Unit),
        endP = a6,
        k = a7,
        r = a8,
        wall = a9 or 0,
    }
    local v4 = a3 - v3.o
    local u31 = (v4:Dot(v3.into)) / v3.k
    local v5 = (v4:Dot(v3.side)) / v3.k
    local v6 = v4.Y / v3.k
    v5 = a6 - v3.o
    local v7 = (v5:Dot(v3.into)) / v3.k
    local v8 = (v5:Dot(v3.side)) / v3.k
    local v9 = v5.Y / v3.k
    v8 = a8 - v6
    v3.h = v8
    v3.yE = v9
    v3.zE = v7
    v3.y0 = v6
    local u63 = math.max(a10 or 0, 0)
    v3.v0 = u63
    local u64 = {{0, u31}}
    local u68 = {{0, v6}}
    local u72 = {set = 0}
    local u73 = 0
    local u74 = v6
    local u81 = math.clamp(1 - 0.025 * u63, 0.7, 1)

    local function key(a1, a2, a3, a4)
        -- Line: 187
        -- upvalues: u73 (ref), u81 (val), u64 (val), u68 (val), u72 (val), u74 (ref)
        u73 = u73 + a2 * 1 * u81
        table.insert(
            u64,
            {u73, a3}
        )

        table.insert(
            u68,
            {u73, a4}
        )

        u72[a1] = u73
        u74 = a4
    end

    local u87 = math.clamp(u31, -1, -0.72)
    v3.zIn = u87

    local function stepIn(a1) -- Line: 196; upvalues: u87 (val), u31 (val), u63 (ref), u81 (val)
        local v1 = math.abs(u87 - u31)

        if u63 > 3 then
            return (math.max(a1, v1 * 2 / u63)) / u81
        end

        return a1 + v1 * 0.22
    end

    local v10 = math.clamp((v8 - 1.6) / 1.1999999999999997, 0, 1)
    local v11 = 0.22 * (v10 * v10 * (3 - 2 * v10))

    if a1 == "vault" then
        v2 = math.abs(u87 - u31)
        key("plant", (if not (u63 > 3) then 0.1 + v2 * 0.22 else math.max(0.1, v2 * 2 / u63) / u81) + 0.3 * v11, u87, v6 - v11)

        v1 = math.max(v6 - v11 + 0.3, 1.2)
        key("press", 0.14 + 0.08 * (v1 - (v6 - v11)), -0.3, v1)
        key("over", 0.14, v3.wall * 0.5 + 0.1, (math.max(v1, 1.75)))
        key("clear", 0.16, v3.wall + 0.5, (math.max(1.2, v9 + 0.6)))
        key("land", 0.18, v7 - 0.05, v9 - 0.22)
        key("stop", 0.18, v7, v9)

        local over = u72.over
        local clear = u72.clear
        u72.knee = over
        u72.rise = clear
    else
        if a1 ~= "low" then
            v1 = math.max(-3, v6 + 0.12)

            if a2 == "air" then
                key("catch", 0.14, math.clamp(u31, -0.8, -0.55), (math.max(v6 - 0.15, -3.1)))

                u72.grab = 0
            elseif not (v8 > 5.9) then
                v2 = math.abs(u87 - u31)
                key("set", if not (u63 > 3) then 0.12 + v2 * 0.22 else math.max(0.12, v2 * 2 / u63) / u81, u87, v6 - 0.06)
                key("grab", 0.2, -0.62, v1)

                u72.catch = u72.grab
            else
                v2 = math.abs(u87 - u31)
                key("set", if not (u63 > 3) then 0.12 + v2 * 0.22 else math.max(0.12, v2 * 2 / u63) / u81, u87, v6 - 0.3)
                key("grab", 0.16 + 0.07 * (v1 + 0.1 - (v6 - 0.3)), -0.62, v1 + 0.1)
                key("catch", 0.16, -0.6, v1)
            end

            local v12 = u74
            key("pull", math.max(-0.95 - u74, 0) * 0.14 + 0.22, -0.55, (math.max(-0.95, v12)))
            key("press", 0.3, -0.45, 0.85)
            key("knee", 0.2, 0.1, 1.35)
            key("rise", 0.22, v7 * 0.65, (math.max(1.35, v9 - 0.5)))
        else
            if a2 == "ladder" then
                key("plant", 0.2, u31 + 0.1, (math.max(v6 + 0.25, 0.3)))
                key("press", 0.24, math.max(u31 + 0.7, -0.9), (math.max(u74 + 0.3, 0.85)))
            elseif a2 ~= "air" then
                v2 = math.abs(u87 - u31)
                key("plant", (if not (u63 > 3) then 0.12 + v2 * 0.22 else math.max(0.12, v2 * 2 / u63) / u81) + 0.3 * v11, u87, v6 - v11)

                v1 = math.max(v6 - v11 + 0.25, 0.85)
                key("press", 0.16 + 0.12 * (v1 - (v6 - v11)), -0.55, v1)
            else
                key("plant", 0.08, math.clamp(u31, -0.95, -0.6), v6 - 0.06)
                key("press", math.max(0.85 - u74, 0) * 0.12 + 0.16, -0.5, (math.max(u74 + 0.2, 0.85)))
            end

            key("knee", 0.2, 0.1, (math.max(u74 + 0.1, 1.35)))

            local v13 = u74
            key("rise", 0.22, v7 * 0.65, (math.max(v13, v9 - 0.5)))
        end

        key("stop", 0.2, v7, v9)
    end

    local plant = u72.plant or u72.grab or u72.catch or 0
    u72.plant = plant
    local grab = u72.grab or u72.plant
    u72.grab = grab
    local catch = u72.catch or u72.grab
    u72.catch = catch
    local pull = u72.pull or u72.catch
    u72.pull = pull
    local press = u72.press or u72.pull
    u72.press = press
    local over_2 = u72.over or u72.knee
    u72.over = over_2
    local clear_2 = u72.clear or u72.rise
    u72.clear = clear_2
    local land = u72.land or u72.stop
    u72.land = land
    v3.T = u72
    v1 = curve(u64, not (a2 ~= "ground") and u63 or nil)
    local v14 = curve(u68)
    v3.zc = v1
    v3.yc = v14

    return v3
end

function u0.point(a1, a2) -- Line: 265; upvalues: sample (val); types: a2: number
    local v1 = sample(a1.zc, a2)
    local v2 = sample(a1.yc, a2)

    return a1.o + a1.into * (v1 * a1.k) + a1.side * (0 * a1.k)
        + Vector3.new(0, 1, 0) * (v2 * a1.k)
end

local function clearBox(a1, a2, a3, a4, a5)
    -- Line: 271
    -- upvalues: Workspace (val), new (val), Space (val)
    -- types: a1: vector, a2: number, a3: number, a4: number, a5: userdata
    local v1, v2

    for i, j in Workspace:GetPartBoundsInBox(CFrame.new(a1.X, (a2 + a3) / 2, a1.Z), new(a4 * 2, a3 - a2, a4 * 2), a5) do
        if j.CanCollide then
            v2 = j:FindFirstAncestorOfClass("Model")
            v1 = false

            if v2 ~= nil then
                v1 = v2:FindFirstChildOfClass("Humanoid") ~= nil
            end

            if not v1 and not Space.ignores(j) then
                return false
            end
        end
    end

    return true
end

local validate = nil

function u0.find(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 288
    -- upvalues: new (val), Space (val), validate (ref)
    -- types: a1: userdata, a2: vector, a3: userdata, a4: number, a5: number, a6: string, a7: number?
    local Y, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = new(a2.X, 0, a2.Z)
    local Unit = 0.0001 < v9.Magnitude and v9.Unit or nil

    if not Unit then
        return nil
    end

    local v10 = Unit
    local Position = a1.Position
    local v11 = Position.Y - a5

    if a6 == "ground" then
        v9 = v11 + a4 * 0.95
        v1 = v11 + a4 * 8.7
    elseif a6 == "air" then
        v9 = Position.Y - a4 * 1
        v1 = Position.Y + a4 * 3.4
    elseif a6 ~= "reach" then
        v9 = Position.Y - a4 * 1.2
        v1 = Position.Y + a4 * 1.2
    else
        v9 = Position.Y - a4 * 1.5
        v1 = Position.Y + a4 * 3.3
    end

    local function cast(a1, a2) -- Line: 306; upvalues: Space (upval), a3 (val)
        local v1 = Space.cast(a1, a2, a3)

        if v1 then
            local v2 = v1.Instance:FindFirstAncestorOfClass("Model")
            local v3 = false

            if v2 ~= nil then
                v3 = v2:FindFirstChildOfClass("Humanoid") ~= nil
            end

            if v3 then
                return nil
            end
        end

        return v1
    end

    local v12 = 2.3 + (not (a6 ~= "ground") and math.clamp(a7 or 0, 0, 16) * 0.2 or 0)
    local v13 = nil
    local v14 = v12 + 0.6

    for i = 0.5, v14, 0.2 do
        v2 = Position + v10 * (i * a4)
        v4 = new(v2.X, v1, v2.Z)
        v5 = new(0, v9 - v1, 0)
        v6 = Space.cast(v4, v5, a3)

        if not v6 then
            v3 = v6
        else
            v8 = v6.Instance:FindFirstAncestorOfClass("Model")
            v7 = false

            if v8 ~= nil then
                v7 = v8:FindFirstChildOfClass("Humanoid") ~= nil
            end

            v3 = if not v7 then v6 else nil
        end

        if v3 and 0.7 <= v3.Normal.Y then
            Y = v3.Position.Y

            if a6 == "ground" then
                v5 = Y - v11
                v4 = a4 * 1.15 <= v5
            elseif a6 == "air" then
                v5 = false
                v6 = Y - Position.Y

                if a4 * -0.7 <= v6 then
                    v5 = false
                    v6 = Y - Position.Y

                    if v6 <= a4 * 3.1 then
                        v6 = Y - v11
                        v5 = a4 * 0.6 <= v6
                    end
                end

                v4 = v5
            elseif a6 ~= "reach" then
                v4 = (math.abs(Y - Position.Y)) <= a4 * 0.9
            else
                v5 = false
                v6 = Y - Position.Y

                if a4 * -1.2 <= v6 then
                    v5 = Y - Position.Y <= a4 * 3
                end

                v4 = v5
            end

            if v4 then
                if v13 and (math.abs(Y - v13)) < a4 * 0.05 then
                    continue
                end

                v5 = validate(Position, v11, v10, Y, i * a4, a3, a4, a5, a6, cast, v12)

                if v5 then
                    return v5
                end

                v13 = Y
            end
        end
    end

    return nil
end

function validate(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 345
    -- upvalues: new (val), clearBox (val)
    -- types: a1: vector, a2: number, a3: vector, a4: number, a5: number, a6: userdata, a7: number, a8: number
    -- types: a9: string, a11: number
    local v1 = a4 - a7 * 0.12
    local v2 = a10(new(a1.X, v1, a1.Z), a3 * (a5 + a7 * 0.4))

    if v2 and not (0.5 < (math.abs(v2.Normal.Y))) then
        local v3 = -v2.Normal
        local v4 = new(v3.X, 0, v3.Z)
        local Unit = 0.0001 < v4.Magnitude and v4.Unit or nil

        if Unit then
            v3 = Unit:Dot(a3)

            if not (v3 < 0.35) then
                local v5
                v3 = a10(new(a1.X, v1, a1.Z), Unit * (a11 + 0.8) * a7)

                if v3 then
                    v4 = math.abs(v3.Normal.Y)

                    if v4 <= 0.5 then
                        v4 = -v3.Normal
                        v5 = new(v4.X, 0, v4.Z)
                        local Unit_2 = 0.0001 < v5.Magnitude and v5.Unit or nil

                        if Unit_2 and 0.9 < (Unit_2:Dot(Unit)) then
                            v2 = v3
                            Unit = Unit_2
                        end
                    end
                end

                v3 = (v2.Position - a1):Dot(Unit)

                if not ((a11 + 0.1) * a7 < v3) and not (v3 < a7 * 0.25) then
                    v4 = new(v2.Position.X, a4, v2.Position.Z)
                    v2 = a10(v4 + Unit * (a7 * 0.3) + Vector3.new(0, 1, 0) * (a7 * 0.6), Vector3.new(-0, -1, -0) * (a7 * 1.2))

                    if v2 and not (v2.Normal.Y < 0.7) then
                        v5 = math.abs(v2.Position.Y - a4)

                        if not (a7 * 0.3 < v5) then
                            local Instance = v2.Instance
                            local Magnitude = Instance.AssemblyLinearVelocity.Magnitude

                            if not (a7 * 1 < Magnitude)
                                and not (0.2 < Instance.AssemblyAngularVelocity.Magnitude) then
                                local Y_6, Y_7, Y_8, v6, v7, v8, v9, v10, v11
                                local Y = v2.Position.Y
                                v4 = new(v4.X, Y, v4.Z)
                                v5 = (Y - a2) / a7

                                if a9 == "ground" then
                                    if not (v5 < 1.15) and not (v5 > 8.2) then
                                        v2 = OverlapParams.new()
                                        v2.FilterType = Enum.RaycastFilterType.Exclude
                                        v2.FilterDescendantsInstances = a6.FilterDescendantsInstances
                                        v2.CollisionGroup = a6.CollisionGroup
                                        v2.RespectCanCollide = true
                                        v6 = {
                                            crouch = false,
                                            wall = 0,
                                            edge = v4,
                                            into = Unit,
                                            top = Y,
                                            h = v5,
                                        }
                                        v7 = v4 + Unit * (a7 * 0.95)
                                        v8 = a10(v7 + Vector3.new(0, 1, 0) * (a7 * 0.6), Vector3.new(-0, -1, -0) * (a7 * 1))

                                        if v8
                                            and 0.7 <= v8.Normal.Y
                                            and (math.abs(v8.Position.Y - Y)) < a7 * 0.35 then
                                            Y_6 = v8.Position.Y

                                            if not clearBox(v7, Y_6 + a7 * 0.25, Y_6 + a7 * 5.4, a7 * 0.6, v2) then
                                                if not clearBox(v7, Y_6 + a7 * 0.25, Y_6 + a7 * 3.4, a7 * 0.6, v2) then
                                                    return nil
                                                end

                                                v6.crouch = true
                                            end

                                            v10 = {0.35, 1.4, if not v6.crouch then 2.8 else 2.2}
                                            v11 = nil

                                            for i, j in v10, v11 do
                                                if a10(new(a1.X, Y + j * a7, a1.Z), Unit * (v3 + a7 * 0.95)) then
                                                    return nil
                                                end
                                            end

                                            v6.endP = new(v7.X, Y_6 + a8, v7.Z)

                                            if a9 == "ladder" or a9 == "air" then
                                                v11 = Y - a1.Y
                                                v6.kind = if not (a7 * 1 <= v11) then "low" else "high"
                                            elseif a9 ~= "reach" then
                                                v6.kind = if not (v5 <= 3.9) then "high" else "low"
                                            else
                                                v11 = Y - a1.Y
                                                v6.kind = if not (a7 * 1 <= v11) then "low" else "high"
                                            end

                                            v8 = a1.Y + a7 * 2.4
                                            v7 = math.max(v6.endP.Y, Y + a7 * 3.2) - v8

                                            if v7 > 0
                                                and a10(new(a1.X, v8, a1.Z), Vector3.new(0, 1, 0) * v7) then
                                                return nil
                                            end

                                            return v6
                                        end

                                        if a9 == "ground" and v5 <= 3.6 then
                                            v9 = a7 * 1.7000000000000002
                                            v10 = a10((new(v4.X, Y - a7 * 0.12, v4.Z)) + Unit * v9, -Unit * v9)

                                            if not v10 then
                                                return nil
                                            end

                                            v9 = (v10.Position - v4):Dot(Unit)

                                            if not (a7 * 0.9 < v9) and not (v9 < 0) then
                                                v10 = v4 + Unit * (v9 + a7 * 1.15)
                                                v11 = a10(new(v10.X, Y + a7 * 0.3, v10.Z), Vector3.new(-0, -1, -0) * (Y - a2 + a7 * 1.9))

                                                if v11 and not (v11.Normal.Y < 0.7) then
                                                    Y_7 = v11.Position.Y

                                                    if not (Y - a7 * 1 < Y_7)
                                                        and not (v11.Position.Y < a2 - a7 * 1.6) then
                                                        Y_8 = v11.Position.Y

                                                        if not clearBox(v10, Y_8 + a7 * 0.25, Y_8 + a7 * 5.4, a7 * 0.6, v2) then
                                                            return nil
                                                        end

                                                        for k, n in {0.35, 1.4} do
                                                            if a10(new(a1.X, Y + n * a7, a1.Z), Unit * (v3 + v9 + a7 * 1.15)) then
                                                                return nil
                                                            end
                                                        end

                                                        v6.kind = "vault"
                                                        v6.wall = v9
                                                        v6.endP = new(v10.X, Y_8 + a8, v10.Z)
                                                        v8 = a1.Y + a7 * 2.4
                                                        v7 = math.max(v6.endP.Y, Y + a7 * 3.2)
                                                            - v8

                                                        if v7 > 0
                                                            and a10(new(a1.X, v8, a1.Z), Vector3.new(0, 1, 0) * v7) then
                                                            return nil
                                                        end

                                                        return v6
                                                    end
                                                end

                                                return nil
                                            end

                                            return nil
                                        end

                                        return nil
                                    end

                                    return nil
                                end

                                v2 = OverlapParams.new()
                                v2.FilterType = Enum.RaycastFilterType.Exclude
                                v2.FilterDescendantsInstances = a6.FilterDescendantsInstances
                                v2.CollisionGroup = a6.CollisionGroup
                                v2.RespectCanCollide = true
                                v6 = {crouch = false, wall = 0}
                                v6.edge = v4
                                v6.into = Unit
                                v6.top = Y
                                v6.h = v5
                                v7 = v4 + Unit * (a7 * 0.95)
                                v8 = a10(v7 + Vector3.new(0, 1, 0) * (a7 * 0.6), Vector3.new(-0, -1, -0) * (a7 * 1))

                                if v8
                                    and 0.7 <= v8.Normal.Y
                                    and (math.abs(v8.Position.Y - Y)) < a7 * 0.35 then
                                    Y_6 = v8.Position.Y

                                    if not clearBox(v7, Y_6 + a7 * 0.25, Y_6 + a7 * 5.4, a7 * 0.6, v2) then
                                        if not clearBox(v7, Y_6 + a7 * 0.25, Y_6 + a7 * 3.4, a7 * 0.6, v2) then
                                            return nil
                                        end

                                        v6.crouch = true
                                    end

                                    v10 = {0.35, 1.4, if not v6.crouch then 2.8 else 2.2}
                                    v11 = nil

                                    for m, i5 in v10, v11 do
                                        if a10(new(a1.X, Y + i5 * a7, a1.Z), Unit * (v3 + a7 * 0.95)) then
                                            return nil
                                        end
                                    end

                                    v6.endP = new(v7.X, Y_6 + a8, v7.Z)

                                    if a9 == "ladder" or a9 == "air" then
                                        v11 = Y - a1.Y
                                        v6.kind = if not (a7 * 1 <= v11) then "low" else "high"
                                    elseif a9 ~= "reach" then
                                        v6.kind = if not (v5 <= 3.9) then "high" else "low"
                                    else
                                        v11 = Y - a1.Y
                                        v6.kind = if not (a7 * 1 <= v11) then "low" else "high"
                                    end

                                    v8 = a1.Y + a7 * 2.4
                                    v7 = math.max(v6.endP.Y, Y + a7 * 3.2) - v8

                                    if v7 > 0
                                        and a10(new(a1.X, v8, a1.Z), Vector3.new(0, 1, 0) * v7) then
                                        return nil
                                    end

                                    return v6
                                end

                                if a9 == "ground" and v5 <= 3.6 then
                                    v9 = a7 * 1.7000000000000002
                                    v10 = a10((new(v4.X, Y - a7 * 0.12, v4.Z)) + Unit * v9, -Unit * v9)

                                    if not v10 then
                                        return nil
                                    end

                                    v9 = (v10.Position - v4):Dot(Unit)

                                    if not (a7 * 0.9 < v9) and not (v9 < 0) then
                                        v10 = v4 + Unit * (v9 + a7 * 1.15)
                                        v11 = a10(new(v10.X, Y + a7 * 0.3, v10.Z), Vector3.new(-0, -1, -0) * (Y - a2 + a7 * 1.9))

                                        if v11 and not (v11.Normal.Y < 0.7) then
                                            Y_7 = v11.Position.Y

                                            if not (Y - a7 * 1 < Y_7)
                                                and not (v11.Position.Y < a2 - a7 * 1.6) then
                                                Y_8 = v11.Position.Y

                                                if not clearBox(v10, Y_8 + a7 * 0.25, Y_8 + a7 * 5.4, a7 * 0.6, v2) then
                                                    return nil
                                                end

                                                for i6, i7 in {0.35, 1.4} do
                                                    if a10(new(a1.X, Y + i7 * a7, a1.Z), Unit * (v3 + v9 + a7 * 1.15)) then
                                                        return nil
                                                    end
                                                end

                                                v6.kind = "vault"
                                                v6.wall = v9
                                                v6.endP = new(v10.X, Y_8 + a8, v10.Z)
                                                v8 = a1.Y + a7 * 2.4
                                                v7 = math.max(v6.endP.Y, Y + a7 * 3.2)
                                                    - v8

                                                if v7 > 0
                                                    and a10(new(a1.X, v8, a1.Z), Vector3.new(0, 1, 0) * v7) then
                                                    return nil
                                                end

                                                return v6
                                            end
                                        end

                                        return nil
                                    end

                                    return nil
                                end

                                return nil
                            end

                            return nil
                        end
                    end

                    return nil
                end

                return nil
            end
        end

        return nil
    end

    return nil
end

local u37 = {}
local u38 = {}

function u0.get(a1) -- Line: 458; upvalues: u37 (val); types: a1: userdata
    return u37[a1]
end

function u0.busy(a1) -- Line: 462; upvalues: u37 (val); types: a1: userdata
    return u37[a1] ~= nil
end

local function finish(a1, a2) -- Line: 466; upvalues: u37 (val); types: a2: boolean
    if a1.conn then
        a1.conn:Disconnect()

        a1.conn = nil
    end

    for i, j in a1.collide do
        if i.Parent then
            i.CanCollide = true
        end
    end

    local root = a1.root
    local humanoid = a1.humanoid

    if a2 and root.Parent then
        root.CFrame = (CFrame.new(a1.endP)) * CFrame.Angles(0, a1.yaw1, 0)
        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end

    if humanoid.Parent
        and 0 < humanoid.Health
        and (humanoid:GetState()) == Enum.HumanoidStateType.Physics then
        humanoid:ChangeState(a2 and Enum.HumanoidStateType.Running or Enum.HumanoidStateType.Freefall)
    end

    if u37[a1.model] == a1 then
        u37[a1.model] = nil
    end
end

local function step(a1, a2) -- Line: 490; upvalues: finish (val), u0 (val), Workspace (val); types: a2: number
    local root = a1.root
    local humanoid = a1.humanoid

    if root.Parent
        and humanoid.Parent
        and not (humanoid.Health <= 0)
        and not humanoid.Sit
        and not root.Anchored then
        if (humanoid:GetState()) ~= Enum.HumanoidStateType.Physics then
            humanoid:ChangeState(Enum.HumanoidStateType.Physics)
        end

        local Attribute = a1.model:GetAttribute("IKTestMantleSlow")
        local v1 = a2
            * (not (type(Attribute) ~= "number") and math.clamp(Attribute, 0.01, 4) or 1)
        a1.t = math.min(a1.t + v1, a1.T.stop)

        if a1.T.stop <= a1.t then
            return finish(a1, true)
        end

        local v2 = u0.point(a1, a1.t)
        local v3 = (u0.point(a1, (math.min(a1.t + v1, a1.T.stop))) - v2)
            / math.max(a2, 0.001)
        local v4 = math.clamp((a1.t - 0) / 0.22, 0, 1)
        v1 = v4 * v4 * (3 - 2 * v4)
        local v5 = a1.yaw0
            + ((a1.yaw1 - a1.yaw0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                * v1
        root.CFrame = (CFrame.new(v2)) * CFrame.Angles(0, v5, 0)
        root.AssemblyLinearVelocity = v3
            + Vector3.new(0, 1, 0) * (Workspace.Gravity * a2 * 0.5)
        root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

        return
    end

    return finish(a1, false)
end

function u0.start(a1, a2, a3, a4, a5, a6)
    -- Line: 516
    -- upvalues: u37 (val), finish (val), u0 (val), u38 (val), new (val), RunService (val), step (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a5: number, a6: string
    local v1 = u37[a1]

    if v1 and v1.own then
        finish(v1, false)
    end

    v1 = (a3.HipHeight + a2.Size.Y / 2) / a5
    local v2 = math.max(a2.AssemblyLinearVelocity:Dot(a4.into) / a5, 0)
    local u46 = u0.plan(a4.kind, a6, a2.Position, a4.edge, a4.into, a4.endP, a5, v1, a4.wall / a5, v2)
    u46.model = a1
    u46.root = a2
    u46.humanoid = a3
    u46.own = true
    u46.t = 0
    u46.seq = (u38[a1] or 0) % 255 + 1
    u38[a1] = u46.seq
    local LookVector = a2.CFrame.LookVector
    v1 = new(LookVector.X, 0, LookVector.Z)
    local Unit = 0.0001 < v1.Magnitude and v1.Unit or nil or a4.into
    local v3 = math.atan2(-Unit.X, -Unit.Z)
    local into_3 = a4.into
    local v4 = math.atan2(-into_3.X, -into_3.Z)
    u46.yaw0 = v3
    u46.yaw1 = v4
    u46.collide = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.CanCollide then
            u46.collide[j] = true
            j.CanCollide = false
        end
    end

    a3:ChangeState(Enum.HumanoidStateType.Physics)

    u37[a1] = u46
    u46.conn = RunService.PreSimulation:Connect(function(a1)
        -- Line: 540
        -- upvalues: step (upval), u46 (val), finish (upval)
        local success, err = pcall(step, u46, a1)

        if not success then
            warn("[CharacterIK] mantle: " .. tostring(err))
            finish(u46, false)
        end
    end)

    return u46
end

u0.KINDS = {low = 1, high = 2, vault = 3}
u0.KIND_NAMES = {"low", "high", "vault"}
u0.FROMS = {ground = 1, air = 2, ladder = 3}
u0.FROM_NAMES = {"ground", "air", "ladder"}

function u0.share(a1) -- Line: 559; upvalues: u37 (val); types: a1: userdata
    local v1 = u37[a1]

    if v1 and v1.own then
        local v2 = {
            seq = v1.seq,
            kind = v1.kind,
            from = v1.from,
            r0 = v1.r0,
            edge = v1.edge,
        }
        local into = v1.into
        v2.yaw = math.atan2(-into.X, -into.Z)
        v2.endDist = (v1.endP - v1.edge):Dot(v1.into)
        v2.endDy = v1.endP.Y - v1.edge.Y
        v2.wall = v1.wall * v1.k
        v2.v0 = v1.v0
        v2.t = v1.t

        return v2
    end

    return nil
end

function u0.net(a1, a2) -- Line: 580; upvalues: u37 (val), new (val), u0 (val)
    local model = a1.model
    local v1 = u37[model]

    if v1 and v1.own then
        return
    end

    if not a2 then
        if v1 then
            local ended = v1.ended or os.clock()
            v1.ended = ended
        end

        return
    end

    if v1 and v1.seq == a2.seq then
        v1.heard = os.clock()
        v1.ended = nil

        return
    end

    local v2 = new(-math.sin(a2.yaw), 0, -math.cos(a2.yaw))
    local v3 = a2.edge + v2 * a2.endDist + Vector3.new(0, 1, 0) * a2.endDy
    local humanoid = a1.humanoid
    local k = a1.k
    v1 = u0.plan(a2.kind, a2.from, a2.r0, a2.edge, v2, v3, k, humanoid and (humanoid.HipHeight + a1.root.Size.Y / 2) / k or 3, a2.wall / k, a2.v0)
    local root = a1.root
    v1.model = model
    v1.root = root
    v1.humanoid = humanoid
    local seq = a2.seq
    local v4 = os.clock()
    v1.seq = seq
    v1.t = 0
    v1.heard = v4
    v1.fresh = true
    u37[model] = v1
end

function u0.follow(a1, a2) -- Line: 610; upvalues: u0 (val), u37 (val); types: a2: number
    local Magnitude, v1, v2
    local Position = a1.root.Position
    local t = a1.t
    local stop_2 = math.min(a1.t + 0.6, a1.T.stop)

    if a1.fresh then
        t = 0
        stop_2 = a1.T.stop
        a1.fresh = false
    end

    local t_2 = a1.t
    local v3 = (1 / 0)
    local v4 = math.max(math.ceil((stop_2 - t) / 0.02), 1)
    local v5 = a1

    for i = 0, v4 do
        v2 = t + (stop_2 - t) * i / v4
        Magnitude = (u0.point(v5, v2) - Position).Magnitude

        if Magnitude < v3 then
            t_2 = v2
            v3 = Magnitude
        end
    end

    v5.t = math.max(v5.t, t_2)
    v5.off = 2.5 * v5.k < v3 and (v5.off or 0) + v1 or 0
    v4 = os.clock()
    local t_4 = v5.t

    if not (v5.T.stop - 0.03 <= t_4) and not (0.5 < v5.off) then
        if v5.ended and 0.6 < v4 - v5.ended then
            if u37[v5.model] == v5 then
                u37[v5.model] = nil
            end

            return nil
        end

        if not (3 < v4 - v5.heard) then
            return v5
        end
    end

    if u37[v5.model] == v5 then
        u37[v5.model] = nil
    end

    return nil
end

local function bez(a1, a2, a3, a4) -- Line: 639; types: a1: vector, a2: vector, a3: vector, a4: number
    local v1 = 1 - a4
    return a1 * (v1 * v1) + a2 * (v1 * 2 * a4) + a3 * (a4 * a4)
end

local function limbPlan(a1, a2, a3) -- Line: 646
    local Magnitude, knee_2, lead, over, press_3, rise_3, set, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15, v16, v17, v18, v19, v20
    local T = a1.T
    local k = a1.k
    local AnkleHeight = a3.rig.AnkleHeight
    local u1112 = a1.yE - a1.r
    local v21 = {}

    local function sideX(a1) -- Line: 651
        if a1 == "L" then
            return -1
        end

        return 1
    end

    local function hold(a1, a2) -- Line: 654
        return function() -- Line: 655; upvalues: a1 (val), a2 (val)
            return a1, a2
        end
    end

    local function move(a1, a2, a3, a4, a5, a6, a7) -- Line: 660
        return function(a1_2)
            -- Line: 661
            -- upvalues: a3 (val), a4 (val), a1 (val), a5 (val), a2 (val), a6 (val), a7 (val)
            local v1 = math.clamp((a1_2 - a3) / (math.max(a4 - a3, 0.001)), 0, 1)
            local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
            local v3 = a5 or (a1 + a2) / 2
            local v4 = 1 - v2

            return a1 * (v4 * v4) + v3 * (v4 * 2 * v2) + a2 * (v2 * v2), a6 + (a7 - a6) * v2
        end
    end

    local function dangle(a1_2, a2, a3, a4) -- Line: 667; upvalues: a1 (val)
        return function(a1_3, a2_2) -- Line: 668; upvalues: a3 (val), a2 (val), a1 (upval), a1_2 (val), a4 (val)
            local v1 = a2_2.rz - a3
            local v2 = a2_2.ry - a2
            local v3 = math.min(v1, -0.32) - v1
            local v4 = math.clamp((v2 - 0.1) / 0.5, 0, 1)
            v1 = v1 + v3 * (1 - v4 * v4 * (3 - 2 * v4))
            v3 = a1

            return v3.o + v3.into * (v1 * v3.k) + v3.side * (a1_2 * v3.k)
                + Vector3.new(0, 1, 0) * (v2 * v3.k), a4
        end
    end

    local v22 = nil
    local v23 = nil

    for i, j in a2.foot0, v22, v23 do
        local u301 = (if i ~= "L" then 1 else -1) * 0.26
        v5 = a1.zE + (if not (i == a2.lead) then 0.12 else -0.12)
        v6 = u1112 + AnkleHeight
        local u342 = a1.o + a1.into * (v5 * a1.k)
            + a1.side * (u301 * a1.k)
            + Vector3.new(0, 1, 0) * (v6 * a1.k)
        local u378 = j
        v6 = nil

        if a1.from == "ground" then
            v7 = a1.zIn + (if not v3 then -0.18 else 0.12)
            v8 = a1.y0 - a1.r + AnkleHeight
            u378 = a1.o + a1.into * (v7 * a1.k) + a1.side * (u301 * a1.k)
                + Vector3.new(0, 1, 0) * (v8 * a1.k)
            set = not (a1.kind ~= "high") and T.set or T.plant
            Magnitude = (u378 - j).Magnitude
            v8 = 0.5 * k < Magnitude

            if not v3 then
                u411 = 0.06
            else
                local u411 = 0
            end

            local u417 = math.max(set * 0.85, 0.12)

            if not v8 then
                u433 = nil
            else
                local u433 = (j + u378) / 2 + Vector3.new(0, 1, 0) * (0.45 * k)

                if not u433 then
                    u433 = nil
                end
            end

            local u434 = 0
            local u435 = 0

            function v6(a1)
                -- Line: 661
                -- upvalues: u411 (val), u417 (val), j (val), u433 (val), u378 (val), u434 (val), u435 (val)
                local v1 = math.clamp((a1 - u411) / (math.max(u417 - u411, 0.001)), 0, 1)
                local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                local v3 = u433 or (j + u378) / 2
                local v4 = 1 - v2

                return j * (v4 * v4) + v3 * (v4 * 2 * v2) + u378 * (v2 * v2), u434 + (u435 - u434) * v2
            end
        end

        local u484 = a1.o + a1.into * (0.42 * a1.k)
            + a1.side * (u301 * a1.k)
            + Vector3.new(0, 1, 0) * (AnkleHeight * a1.k)
        v9 = (if i ~= "L" then 1 else -1) * 0.2
        local u517 = a1.o + a1.into * (-0.95 * a1.k)
            + a1.side * (v9 * a1.k)
            + Vector3.new(0, 1, 0) * (0.22 * a1.k)
        v9 = {}

        if a1.kind ~= "vault" then
            if not (a1.from == "air") then
                v13 = {}
                v15 = v6

                if not v15 then
                    local u669 = 0

                    function v15() -- Line: 655; upvalues: u378 (val), u669 (val)
                        return u378, u669
                    end
                end

                v13[1] = 0
                v13[2] = v15
            else
                v13 = {}
                local u655 = 0
                local u656 = 2.5
                local u657 = -0.6108652381980153
                v13[1] = 0

                v13[2] = function(a1_2, a2)
                    -- Line: 668
                    -- upvalues: u655 (val), u656 (val), a1 (val), u301 (val), u657 (val)
                    local v1 = a2.rz - u655
                    local v2 = a2.ry - u656
                    local v3 = math.min(v1, -0.32) - v1
                    local v4 = math.clamp((v2 - 0.1) / 0.5, 0, 1)
                    v1 = v1 + v3 * (1 - v4 * v4 * (3 - 2 * v4))

                    return a1.o + a1.into * (v1 * a1.k)
                        + a1.side * (u301 * a1.k)
                        + Vector3.new(0, 1, 0) * (v2 * a1.k), u657
                end
            end

            table.insert(v9, v13)

            if a1.kind == "high" then
                if not v10 then
                    v13 = {}
                    v14 = math.max(T.grab - 0.08, T.set)
                    local u693 = 0
                    local u694 = 2.5
                    local u695 = -0.6108652381980153
                    v13[1] = v14

                    v13[2] = function(a1_2, a2)
                        -- Line: 668
                        -- upvalues: u693 (val), u694 (val), a1 (val), u301 (val), u695 (val)
                        local v1 = a2.rz - u693
                        local v2 = a2.ry - u694
                        local v3 = math.min(v1, -0.32) - v1
                        local v4 = math.clamp((v2 - 0.1) / 0.5, 0, 1)
                        v1 = v1 + v3 * (1 - v4 * v4 * (3 - 2 * v4))

                        return a1.o + a1.into * (v1 * a1.k)
                            + a1.side * (u301 * a1.k)
                            + Vector3.new(0, 1, 0) * (v2 * a1.k), u695
                    end

                    table.insert(v9, v13)
                end

                if v3 then
                    table.insert(
                        v9,
                        {
                            T.catch,
                            function(a1_2, a2) -- Line: 728; upvalues: a1 (val), u301 (val)
                                local v1 = math.min(a2.ry - 1.6, -0.6)
                                return a1.o + a1.into * (-0.42 * a1.k)
                                    + a1.side * (u301 * a1.k)
                                    + Vector3.new(0, 1, 0) * (v1 * a1.k), 0.17453292519943295
                            end,
                        }
                    )
                end
            end

            v10 = false

            if a1.kind == "low" then
                v10 = false

                if a1.h <= 2.5 then
                    v10 = a1.from == "ground"
                end
            end

            if not v3 then
                if a1.kind ~= "high" then
                    v13 = {}
                    v14 = T.press - 0.04
                    local u972 = 0.25
                    local u973 = 2.3
                    local u974 = -0.5235987755982988
                    v13[1] = v14

                    v13[2] = function(a1_2, a2)
                        -- Line: 668
                        -- upvalues: u972 (val), u973 (val), a1 (val), u301 (val), u974 (val)
                        local v1 = a2.rz - u972
                        local v2 = a2.ry - u973
                        local v3 = math.min(v1, -0.32) - v1
                        local v4 = math.clamp((v2 - 0.1) / 0.5, 0, 1)
                        v1 = v1 + v3 * (1 - v4 * v4 * (3 - 2 * v4))

                        return a1.o + a1.into * (v1 * a1.k)
                            + a1.side * (u301 * a1.k)
                            + Vector3.new(0, 1, 0) * (v2 * a1.k), u974
                    end

                    table.insert(v9, v13)
                end

                local u986 = T.knee + 0.3 * (T.rise - T.knee)
                table.insert(
                    v9,
                    {
                        u986,
                        function(a1_2, a2)
                            -- Line: 754
                            -- upvalues: u986 (val), T (val), a1 (val), u301 (val), u342 (val)
                            local v1 = math.clamp((a1_2 - u986) / (math.max(T.stop - 0.04 - u986, 0.001)), 0, 1)
                            local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                            local v3 = math.min(a2.rz - 0.25, -0.32)
                            local v4 = a2.ry - 2.3
                            v1 = a1.o + a1.into * (v3 * a1.k)
                                + a1.side * (u301 * a1.k)
                                + Vector3.new(0, 1, 0) * (v4 * a1.k)
                            v3 = a1.o + a1.into * (-0.15 * a1.k)
                                + a1.side * (u301 * a1.k)
                                + Vector3.new(0, 1, 0) * (0.9 * a1.k)
                            v4 = 1 - v2

                            return v1 * (v4 * v4) + v3 * (v4 * 2 * v2) + u342 * (v2 * v2),
                                -0.5235987755982988 * (1 - v2)
                        end,
                    }
                )
            else
                if not v10 then
                    if a1.kind ~= "high" then
                        pull = T.plant * 0.6
                    else
                        local pull = T.pull

                        if not pull then
                            pull = T.plant * 0.6
                        end
                    end

                    if a1.kind ~= "high" then
                        u808 = u378
                    else
                        local u808 = a1.o + a1.into * (-0.42 * a1.k)
                            + a1.side * (u301 * a1.k)
                            + Vector3.new(0, 1, 0) * (-0.9 * a1.k)

                        if not u808 then
                            u808 = u378
                        end
                    end

                    v15 = {}
                    local press_2 = T.press
                    local u839 = a1.o + a1.into * (-0.85 * a1.k)
                        + a1.side * (u301 * a1.k)
                        + Vector3.new(0, 1, 0) * (-0.35 * a1.k)
                    local u840 = 0
                    local u841 = -0.9599310885968813
                    v15[1] = pull

                    v15[2] = function(a1)
                        -- Line: 661
                        -- upvalues: pull (val), press_2 (val), u808 (val), u839 (val), u517 (val), u840 (val)
                        -- upvalues: u841 (val)
                        local v1 = math.clamp((a1 - pull) / (math.max(press_2 - pull, 0.001)), 0, 1)
                        local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                        local v3 = u839 or (u808 + u517) / 2
                        local v4 = 1 - v2

                        return u808 * (v4 * v4) + v3 * (v4 * 2 * v2) + u517 * (v2 * v2),
                            u840 + (u841 - u840) * v2
                    end

                    table.insert(v9, v15)

                    v15 = {}
                    press_3 = T.press
                    local u863 = -0.9599310885968813
                    v15[1] = press_3

                    v15[2] = function() -- Line: 655; upvalues: u517 (val), u863 (val)
                        return u517, u863
                    end

                    table.insert(v9, v15)

                    v15 = {}
                    knee_2 = T.knee
                    local knee = T.knee
                    local rise = T.rise
                    local u889 = a1.o + a1.into * (-0.2 * a1.k)
                        + a1.side * (u301 * a1.k)
                        + Vector3.new(0, 1, 0) * (0.75 * a1.k)
                    local u890 = -0.9599310885968813
                    local u891 = 0
                    v15[1] = knee_2

                    v15[2] = function(a1)
                        -- Line: 661
                        -- upvalues: knee (val), rise (val), u517 (val), u889 (val), u484 (val), u890 (val), u891 (val)
                        local v1 = math.clamp((a1 - knee) / (math.max(rise - knee, 0.001)), 0, 1)
                        local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                        local v3 = u889 or (u517 + u484) / 2
                        local v4 = 1 - v2

                        return u517 * (v4 * v4) + v3 * (v4 * 2 * v2) + u484 * (v2 * v2),
                            u890 + (u891 - u890) * v2
                    end

                    table.insert(v9, v15)
                else
                    local u732 = T.plant * 0.75
                    v14 = {}
                    local press = T.press
                    local u756 = a1.o + a1.into * (-0.35 * a1.k)
                        + a1.side * (u301 * a1.k)
                        + Vector3.new(0, 1, 0) * (0.55 * a1.k)
                    local u757 = 0
                    local u758 = 0
                    v14[1] = u732

                    v14[2] = function(a1)
                        -- Line: 661
                        -- upvalues: u732 (val), press (val), u378 (val), u756 (val), u484 (val), u757 (val), u758 (val)
                        local v1 = math.clamp((a1 - u732) / (math.max(press - u732, 0.001)), 0, 1)
                        local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                        local v3 = u756 or (u378 + u484) / 2
                        local v4 = 1 - v2

                        return u378 * (v4 * v4) + v3 * (v4 * 2 * v2) + u484 * (v2 * v2),
                            u757 + (u758 - u757) * v2
                    end

                    table.insert(v9, v14)
                end

                v13 = {}
                rise_3 = T.rise
                local rise_2 = T.rise
                local u905 = T.stop - 0.04
                v17 = (0.42 + a1.zE) / 2
                v18 = AnkleHeight + 0.25
                v19 = a1.o + a1.into * (v17 * a1.k)
                    + a1.side * (u301 * a1.k)
                v20 = v18 * a1.k
                local u939 = v19 + Vector3.new(0, 1, 0) * v20
                local u940 = 0
                local u941 = 0
                v13[1] = rise_3

                v13[2] = function(a1)
                    -- Line: 661
                    -- upvalues: rise_2 (val), u905 (val), u484 (val), u939 (val), u342 (val), u940 (val), u941 (val)
                    local v1 = math.clamp((a1 - rise_2) / (math.max(u905 - rise_2, 0.001)), 0, 1)
                    local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                    local v3 = u939 or (u484 + u342) / 2
                    local v4 = 1 - v2

                    return u484 * (v4 * v4) + v3 * (v4 * 2 * v2) + u342 * (v2 * v2),
                        u940 + (u941 - u940) * v2
                end

                table.insert(v9, v13)
            end
        else
            if not v3 then
                u526 = 0.04
            else
                local u526 = 0
            end

            v12 = a1.zE + (if not v3 then -0.1 else 0.1)
            v13 = u1112 + AnkleHeight
            local u569 = a1.o + a1.into * (v12 * a1.k)
                + a1.side * (u301 * a1.k)
                + Vector3.new(0, 1, 0) * (v13 * a1.k)
            v14 = {}
            v16 = v6

            if not v16 then
                local u577 = 0

                function v16() -- Line: 655; upvalues: u378 (val), u577 (val)
                    return u378, u577
                end
            end

            v14[1] = 0
            v14[2] = v16

            table.insert(v9, v14)

            table.insert(
                v9,
                {
                    T.plant * 0.85 + u526,
                    function(a1_2, a2) -- Line: 697; upvalues: a1 (val), u301 (val)
                        local v1 = a2.rz + 0.1
                        local v2 = a2.ry - 1.25
                        local v3 = math.clamp((v1 - -0.9) / 0.6000000000000001, 0, 1)
                        local v4 = v3 * v3 * (3 - 2 * v3)
                        local v5 = a1.wall + 0.3
                        local v6 = a1.wall + 0.9
                        local v7 = math.clamp((v1 - v5) / (v6 - v5), 0, 1)
                        local v8 = v4 * (1 - v7 * v7 * (3 - 2 * v7))
                        v2 = v2 + (math.max(0.35 - v2, 0)) * v8
                        local v9 = u301 * 0.8

                        return a1.o + a1.into * (v1 * a1.k)
                            + a1.side * (v9 * a1.k)
                            + Vector3.new(0, 1, 0) * (v2 * a1.k), -0.5235987755982988
                    end,
                }
            )

            local u622 = a1.zE + (if not v3 then -0.1 else 0.1)
            table.insert(
                v9,
                {
                    T.clear + u526,
                    function(a1_2, a2)
                        -- Line: 707
                        -- upvalues: T (val), u526 (val), u622 (val), a1 (val), AnkleHeight (val), u1112 (val)
                        -- upvalues: u301 (val)
                        local v1 = math.clamp((a1_2 - T.clear - u526) / (math.max(T.land - T.clear, 0.001)), 0, 1)
                        local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
                        v1 = a2.rz + 0.1 + (u622 - a2.rz - 0.1) * v2
                        local v3 = math.max(a2.ry - (1.25 + (a1.r - AnkleHeight - 1.35) * v2), u1112 + AnkleHeight)
                        local v4 = u301 * (0.8 + 0.2 * v2)

                        return a1.o + a1.into * (v1 * a1.k)
                            + a1.side * (v4 * a1.k)
                            + Vector3.new(0, 1, 0) * (v3 * a1.k), -0.5235987755982988 * (1 - v2)
                    end,
                }
            )

            v15 = {}
            v16 = T.land + u526
            local u642 = 0
            v15[1] = v16

            v15[2] = function() -- Line: 655; upvalues: u569 (val), u642 (val)
                return u569, u642
            end

            table.insert(v9, v15)
        end

        v21["F" .. i] = v9
    end

    v22 = nil
    v23 = nil

    for k2, n in a2.hand0, v22, v23 do
        v1 = if k2 ~= "L" then 1 else -1
        v2 = k2 == lead
        v4 = v1 * 0.42
        local u68 = a1.o + a1.into * (0.14 * a1.k) + a1.side * (v4 * a1.k)
            + Vector3.new(0, 1, 0) * (0.07 * a1.k)
        local u90 = (if a1.kind ~= "high" then
            if a1.from ~= "air" then T.plant else 0.12
        else
            if a1.from ~= "air" then T.grab else 0.12)
            + (if not v2 then 0.05 else 0)
        over = not (a1.kind ~= "vault") and T.over
            or T.knee + 0.4 * (T.rise - T.knee)
        local u115 = over + (if not v2 then 0 else 0.06)
        v2 = {}
        v9 = n - a1.o
        v6 = (v9:Dot(a1.into)) / a1.k
        v7 = (v9:Dot(a1.side)) / a1.k

        if not (v9.Y / a1.k < -0.1) then
            u171 = nil
        else
            v9 = v1 * 0.42
            local u171 = a1.o + a1.into * (-0.25 * a1.k)
                + a1.side * (v9 * a1.k)
                + Vector3.new(0, 1, 0) * (0.45 * a1.k)

            if not u171 then
                u171 = nil
            end
        end

        v11 = {}
        local u174 = 0
        local u175 = 0
        local u176 = 0
        v11[1] = 0

        v11[2] = function(a1)
            -- Line: 661
            -- upvalues: u174 (val), u90 (val), n (val), u171 (val), u68 (val), u175 (val), u176 (val)
            local v1 = math.clamp((a1 - u174) / (math.max(u90 - u174, 0.001)), 0, 1)
            local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
            local v3 = u171 or (n + u68) / 2
            local v4 = 1 - v2

            return n * (v4 * v4) + v3 * (v4 * 2 * v2) + u68 * (v2 * v2), u175 + (u176 - u175) * v2
        end

        table.insert(v2, v11)

        v11 = {}
        local u201 = 0
        v11[1] = u90

        v11[2] = function() -- Line: 655; upvalues: u68 (val), u201 (val)
            return u68, u201
        end

        table.insert(v2, v11)

        table.insert(
            v2,
            {
                u115,
                function(a1_2) -- Line: 785; upvalues: u115 (ref), u68 (val), k (val), a1 (val)
                    local v1 = math.clamp((a1_2 - u115) / 0.25, 0, 1)
                    local v2 = v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)

                    return u68 + Vector3.new(0, 1, 0) * (0.3 * k * v2)
                        - a1.into * (0.1 * k * v2), 0
                end,
            }
        )

        v21["H" .. k2] = {list = v2, release = u115}
    end

    return v21
end

function blended(a1, a2, a3, a4) -- Line: 796; upvalues: blended (val); types: a2: number, a3: number
    local v1, v2 = a1[a2][2](a3, a4)

    if a2 > 1 then
        local v3 = math.clamp((a3 - a1[a2][1]) / 0.14, 0, 1)
        local v4 = v3 * v3 * v3 * (v3 * (v3 * 6 - 15) + 10)

        if v4 < 1 then
            local v5
            v3, v5 = blended(a1, a2 - 1, a3, a4)
            v1 = v3:Lerp(v1, v4)
            v2 = v5 + (v2 - v5) * v4
        end
    end

    return v1, v2
end

local function limbAt(a1, a2, a3) -- Line: 808; upvalues: blended (val); types: a2: number
    local v1 = 1

    while a1[v1 + 1] do
        if not (a1[v1 + 1][1] <= a2) then
            break
        end

        v1 = v1 + 1
    end

    return blended(a1, v1, a2, a3)
end

function u0.stop(a1) -- Line: 817
    a1.mantle = nil

    for i, j in a1.out do
        j.air = 0
    end

    a1.grounded = true
    a1.airTime = 0
    a1.airW = 0
    a1.sinceJump = (1 / 0)
    a1.lastVel = Vector3.new(0, 0, 0)
    a1.lastYaw = nil
    a1.yawU = nil
    a1.yawSpring = nil
end

function u0:update(a2, a3, a4)
    -- Line: 830
    -- upvalues: limbPlan (val), curve (val), sample (val), blended (val), new (val)
    -- types: a2: number, a3: userdata
    local Position, T, list, release, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local space = self.space
    local mantle = self.mantle

    if not mantle then
        mantle = {m = a4, hand0 = {}, foot0 = {}}
        self.mantle = mantle

        for i, j in self.stance.arms do
            mantle.hand0[i] = j.foot.inst.TransformedWorldCFrame.Position
        end

        v10 = (-1 / 0)
        v11 = nil

        for k2, n in self.stance.legs, v11 do
            Position = n.foot.inst.TransformedWorldCFrame.Position
            mantle.foot0[k2] = Position
            v1 = (Position - a4.o):Dot(a4.into)

            if v10 < v1 then
                v10 = v1
                mantle.lead = k2
            end
        end

        mantle.lead = mantle.lead or "R"
        mantle.plans = limbPlan(a4, mantle, self)
        T = a4.T

        if a4.kind == "vault" then
            mantle.lean = curve({
                {0, 0},
                {T.plant, -18},
                {T.press, -36},
                {T.over, -26},
                {T.land, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.plant, -22},
                {T.press, -18},
                {T.over, -8},
                {T.stop, 0},
            }
        elseif a4.kind ~= "low" then
            mantle.lean = curve({
                {0, 0},
                {T.set, -8},
                {T.catch, 4},
                {T.pull, -6},
                {T.press, -38},
                {T.knee, -28},
                {T.rise, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.set, 16},
                {T.catch, 20},
                {T.pull, 8},
                {T.press, -24},
                {T.knee, -16},
                {T.rise, -6},
                {T.stop, 0},
            }
        else
            mantle.lean = curve({
                {0, 0},
                {T.plant, -16},
                {T.press, -38},
                {T.knee, -28},
                {T.rise, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.plant, -18},
                {T.press, -26},
                {T.knee, -16},
                {T.rise, -6},
                {T.stop, 0},
            }
        end

        mantle.look = curve(v11)
    elseif mantle.m ~= a4 then
        mantle = {m = a4, hand0 = {}, foot0 = {}}
        self.mantle = mantle

        for m, i5 in self.stance.arms do
            mantle.hand0[m] = i5.foot.inst.TransformedWorldCFrame.Position
        end

        v10 = (-1 / 0)
        v11 = nil

        for i6, i7 in self.stance.legs, v11 do
            Position = i7.foot.inst.TransformedWorldCFrame.Position
            mantle.foot0[i6] = Position
            v1 = (Position - a4.o):Dot(a4.into)

            if v10 < v1 then
                v10 = v1
                mantle.lead = i6
            end
        end

        mantle.lead = mantle.lead or "R"
        mantle.plans = limbPlan(a4, mantle, self)
        T = a4.T

        if a4.kind == "vault" then
            mantle.lean = curve({
                {0, 0},
                {T.plant, -18},
                {T.press, -36},
                {T.over, -26},
                {T.land, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.plant, -22},
                {T.press, -18},
                {T.over, -8},
                {T.stop, 0},
            }
        elseif a4.kind ~= "low" then
            mantle.lean = curve({
                {0, 0},
                {T.set, -8},
                {T.catch, 4},
                {T.pull, -6},
                {T.press, -38},
                {T.knee, -28},
                {T.rise, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.set, 16},
                {T.catch, 20},
                {T.pull, 8},
                {T.press, -24},
                {T.knee, -16},
                {T.rise, -6},
                {T.stop, 0},
            }
        else
            mantle.lean = curve({
                {0, 0},
                {T.plant, -16},
                {T.press, -38},
                {T.knee, -28},
                {T.rise, -10},
                {T.stop, 0},
            })
            v11 = {
                {0, 0},
                {T.plant, -18},
                {T.press, -26},
                {T.knee, -16},
                {T.rise, -6},
                {T.stop, 0},
            }
        end

        mantle.look = curve(v11)
    end

    local T_2 = a4.T
    local v12 = math.clamp(a4.t, 0, T_2.stop)
    self.moving = false
    self.locoW = 0
    v11 = {}
    v1 = self.root.Position - a4.o
    local v13 = (v1:Dot(a4.into)) / a4.k
    local v14 = (v1:Dot(a4.side)) / a4.k
    local v15 = v1.Y / a4.k
    v11.rz = v13
    v11.rx = v14
    v11.ry = v15
    local rot = self.rot

    table.clear(rot)

    local bones = self.bones

    local function q(a1, a2, a3, a4) -- Line: 873; upvalues: rot (val)
        if a1 then
            rot[a1] = (CFrame.fromEulerAnglesYXZ(a2 * 0.017453292519943295, a3 * 0.017453292519943295, a4 * 0.017453292519943295))
        end
    end

    local v16 = sample(mantle.lean, v12)
    v1 = sample(mantle.look, v12) - v16
    local v17 = (if mantle.lead ~= "L" then -1 else 1) * 8
    local v18 = T_2.press - 0.15
    local press = T_2.press
    local v19 = math.clamp((v12 - v18) / (press - v18), 0, 1)
    local v20 = v17 * (v19 * v19 * (3 - 2 * v19))
    local knee = T_2.knee
    local stop_2 = T_2.stop
    v19 = math.clamp((v12 - knee) / (stop_2 - knee), 0, 1)
    local v21 = v20 * (1 - v19 * v19 * (3 - 2 * v19))
    local rootBone = self.rootBone
    v17 = v16 * 0.45
    local v22 = v21 * 0.5

    if rootBone then
        rot[rootBone] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, v22 * 0.017453292519943295, 0))
    end

    local spine1 = bones.spine1
    v17 = v16 * 0.2
    v22 = -v21 * 0.2

    if spine1 then
        rot[spine1] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, v22 * 0.017453292519943295, 0))
    end

    local spine2 = bones.spine2
    v17 = v16 * 0.2
    v22 = -v21 * 0.2

    if spine2 then
        rot[spine2] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, v22 * 0.017453292519943295, 0))
    end

    local chest = bones.chest
    v17 = v16 * 0.15
    v22 = -v21 * 0.1

    if chest then
        rot[chest] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, v22 * 0.017453292519943295, 0))
    end

    local neck = bones.neck
    v17 = v1 * 0.45

    if neck then
        rot[neck] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0))
    end

    local head = bones.head
    v17 = v1 * 0.55

    if head then
        rot[head] = (CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0))
    end

    v17 = nil
    v22 = nil

    for i8, i9 in self.arms, v17, v22 do
        v21 = if i8 ~= "L" then -1 else 1

        if i9.upper then
            rot[i9.upper] = (CFrame.fromEulerAnglesYXZ(0.3490658503988659, 0, v21 * (self.rig.ArmDown - 6) * 0.017453292519943295))
        end

        if i9.fore then
            rot[i9.fore] = (CFrame.fromEulerAnglesYXZ(0, -v21 * 18 * 0.017453292519943295, 0))
        end
    end

    local pose = self.pose or {}
    self.pose = pose
    self.pose.rot = rot
    self.pose.moves = self:eyesUpdate(a2)
    self.pose.offset = Vector3.new(0, 0, 0)
    local armsOut = self.armsOut

    table.clear(armsOut)

    v16 = a3:VectorToObjectSpace(a4.into)
    local catch = T_2.catch
    local pull = T_2.pull
    v14 = math.clamp((v12 - catch) / (pull - catch), 0, 1)
    v15 = v14 * v14 * (3 - 2 * v14)
    local pull_2 = T_2.pull
    local press_2 = T_2.press
    v18 = math.clamp((v12 - pull_2) / (press_2 - pull_2), 0, 1)
    v20 = v18 * v18 * (3 - 2 * v18)
    v22 = nil
    v18 = nil

    for i10, i11 in self.stance.arms, v22, v18 do
        v2 = mantle.plans["H" .. i10]
        v3 = if i10 ~= "L" then 1 else -1
        list = v2.list
        v6 = 1

        while list[v6 + 1] do
            if not (list[v6 + 1][1] <= v12) then
                break
            end

            v6 = v6 + 1
        end

        v4 = blended(list, v6, v12, v11)
        release = v2.release
        v8 = v2.release + 0.28
        v9 = math.clamp((v12 - release) / (v8 - release), 0, 1)
        v5 = 1 - v9 * v9 * (3 - 2 * v9)

        if v5 > 0.01 then
            v2 = ((new(v3 * 0.7, -0.4, 0.6)):Lerp(new(v3 * 0.6, -0.3, 1), v15)):Lerp(new(v3 * 0.35, 0, 1), v20)
            v6 = not (i10 ~= "R") and math.atan2(-v16.Z, v16.X)
                or math.atan2(v16.Z, -v16.X)
            v7 = {
                onWall = true,
                weight = v5,
                target = a3:PointToObjectSpace((space:p(v4))),
                pole = v2,
                rot = CFrame.Angles(0, v6, 0),
            }
            armsOut[i10] = v7
        end
    end

    self.pose.arms = armsOut
    v22 = T_2.stop - 0.12
    local stop_3 = T_2.stop
    v1 = math.clamp((v12 - v22) / (stop_3 - v22), 0, 1)
    v20 = 1 - v1 * v1 * (3 - 2 * v1)
    v22 = nil
    v18 = nil

    for i12, i13 in self.out, v22, v18 do
        v16 = mantle.plans["F" .. i12]
        v15 = if i12 ~= "L" then 1 else -1
        v10 = 1

        while v16[v10 + 1] do
            if not (v16[v10 + 1][1] <= v12) then
                break
            end

            v10 = v10 + 1
        end

        v4, v5 = blended(v16, v10, v12, v11)
        v16 = a3:PointToObjectSpace((space:p(v4)))
        i13.air = v20
        i13.airAnkle = v16
        i13.airPitch = v5
        i13.yaw = v15 * 6 * 0.017453292519943295
        i13.pos = new(v16.X, 0, v16.Z)
        i13.lift = 0
        i13.plant = 1
        i13.swing = nil
        i13.land = nil
        i13.pitch = 0
        i13.still = false
        i13.kneel = nil
        v3 = self.feet[i12]
        v3.lock = nil
        v3.step = nil
        v3.cyc = nil
        v3.aimAt = nil
    end

    self.stance:update(a2, self.out, self.pose)
end

return u0