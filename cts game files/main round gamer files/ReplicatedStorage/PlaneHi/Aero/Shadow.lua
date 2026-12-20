-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Aero.Shadow
-- Decompile time: 10.20 ms

local differ
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local u10 = {REPORT_EVERY = 5, FLOOR = 0.001}
local u13 = {}
local u14 = {}

function differ(a1, a2) -- Line: 17; upvalues: u10 (val), differ (val)
    local v1
    local v2 = typeof(a1)

    if v2 ~= typeof(a2) then
        return 1, (1 / 0)
    end

    if v2 == "number" then
        if a1 == a1 and a2 == a2 then
            v1 = math.abs(a1 - a2)
            return v1 / math.max(math.abs(a1), math.abs(a2), u10.FLOOR), v1
        end

        return if a1 ~= a1 ~= (a2 ~= a2) then 1 else 0, 0
    end

    if v2 == "Vector3" then
        local Magnitude = (a1 - a2).Magnitude
        return Magnitude / math.max(a1.Magnitude, a2.Magnitude, u10.FLOOR), Magnitude
    end

    if v2 ~= "boolean" and v2 ~= "string" and v2 ~= "nil" then
        local v3, v4

        if v2 == "CFrame" then
            v1 = (a1.Position - a2.Position).Magnitude
                + (a1.LookVector - a2.LookVector).Magnitude
                + (a1.UpVector - a2.UpVector).Magnitude
            return (math.min(v1, 1)), v1
        end

        if v2 ~= "table" then
            return 0, 0
        end

        v1 = 0
        local v5 = 0
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            if typeof(j) ~= "table" and typeof(j) ~= "Instance" then
                v3, v4 = differ(j, a2[i])

                if v1 < v3 then
                    v1 = v3
                end

                if v5 < v4 then
                    v5 = v4
                end
            end
        end

        return v1, v5
    end

    return if a1 ~= a2 then 1 else 0, 0
end

u10.differ = differ

local function note(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: u13 (val)
    -- types: a1: string, a2: number, a3: number, a4: string?
    local v1 = u13[a1]

    if not v1 then
        u13[a1] = {
            calls = 0,
            worst = 0,
            worstAbs = 0,
            worstAt = 0,
            bad = 0,
            failed = 0,
        }
    end

    v1.calls = v1.calls + 1

    if a4 then
        v1.failed = v1.failed + 1
        v1.err = a4

        return
    end

    if v1.worst < a2 then
        local v2 = os.clock()
        v1.worst = a2
        v1.worstAt = v2
    end

    if v1.worstAbs < a3 then
        v1.worstAbs = a3
    end

    if a2 > 0.001 then
        v1.bad = v1.bad + 1
    end
end

function u10.compare(a1, a2, a3) -- Line: 71; upvalues: differ (val), note (val); types: a1: string
    local v1, v2 = differ(a2, a3)
    note(a1, v1, v2)
end

function u10.wrap(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: differ (val), note (val), u13 (val), u14 (val)
    -- types: a3: string, a4: table?
    local v1 = {
        __index = function(a1_2, a2_2)
            -- Line: 79
            -- upvalues: a1 (val), a2 (val), a4 (val), differ (upval), note (upval), a3 (val), u13 (upval)
            local u3 = a1[a2_2]

            if typeof(u3) ~= "function" then
                return u3
            end

            return function(a1_2, ...)
                -- Line: 84
                -- upvalues: u3 (val), a1 (upval), a2 (upval), a2_2 (val), a4 (upval), differ (upval), note (upval)
                -- upvalues: a3 (upval), u13 (upval)
                local v1, v2
                local v3 = table.pack(u3(a1, ...))
                local v4 = a2[a2_2]

                if typeof(v4) ~= "function" then
                    if typeof(v4) ~= "function" then
                        v1 = a3 .. ":" .. a2_2
                        v2 = u13[v1]

                        if not v2 then
                            u13[v1] = {
                                calls = 0,
                                worst = 0,
                                worstAbs = 0,
                                worstAt = 0,
                                bad = 0,
                                failed = 0,
                            }
                        end

                        v2.calls = v2.calls + 1
                        v2.failed = v2.failed + 1
                        v2.err = "missing in the new one"
                    end
                else
                    local v5, v6

                    if not a4 then
                        v1 = table.pack(pcall(v4, a2, ...))

                        if not v1[1] then
                            note(a3 .. ":" .. a2_2, 0, 0, (tostring(v1[2])))
                        else
                            for i = 1, (math.max(v3.n, v1.n - 1)) do
                                v5, v6 = differ(v3[i], v1[i + 1])
                                note(a3 .. ":" .. a2_2 .. (if i <= 1 then "" else "#" .. i), v5, v6)
                            end
                        end
                    elseif not a4[a2_2] then
                        v1 = table.pack(pcall(v4, a2, ...))

                        if not v1[1] then
                            note(a3 .. ":" .. a2_2, 0, 0, (tostring(v1[2])))
                        else
                            for j = 1, (math.max(v3.n, v1.n - 1)) do
                                v5, v6 = differ(v3[j], v1[j + 1])
                                note(a3 .. ":" .. a2_2 .. (if j <= 1 then "" else "#" .. j), v5, v6)
                            end
                        end
                    elseif typeof(v4) ~= "function" then
                        v1 = a3 .. ":" .. a2_2
                        v2 = u13[v1]

                        if not v2 then
                            u13[v1] = {
                                calls = 0,
                                worst = 0,
                                worstAbs = 0,
                                worstAt = 0,
                                bad = 0,
                                failed = 0,
                            }
                        end

                        v2.calls = v2.calls + 1
                        v2.failed = v2.failed + 1
                        v2.err = "missing in the new one"
                    end
                end

                return table.unpack(v3, 1, v3.n)
            end
        end,
        __newindex = function(a1_2, a2_2, a3) -- Line: 103; upvalues: a1 (val), a2 (val)
            a1[a2_2] = a3
            a2[a2_2] = a3
        end,
    }
    local v2 = setmetatable(
        {},
        v1
    )
    u14[v2] = {old = a1, new = a2}

    return v2
end

function u10.newOf(a1) -- Line: 112; upvalues: u14 (val)
    local v1 = u14[a1]
    return v1 and v1.new
end

function u10.report(a1) -- Line: 118; upvalues: u13 (val); types: a1: number?
    local v1
    local v2 = {}

    for i, j in u13 do
        table.insert(
            v2,
            {k = i, s = j}
        )
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 123
            if 0 < a1.s.failed ~= (0 < a2.s.failed) then
                return 0 < a1.s.failed
            end

            return a2.s.worst < a1.s.worst
        end
    )

    local v3 = {}

    for k2 = 1, (math.min(#v2, a1 or 25)) do
        v1 = v2[k2]

        if not (0 < v1.s.failed) then
            table.insert(v3, (string.format("%s worst %.2g%% (abs %.3g) off in %d/%d", v1.k, v1.s.worst * 100, v1.s.worstAbs, v1.s.bad, v1.s.calls)))
        else
            table.insert(v3, (string.format("%s FAILED %d/%d: %s", v1.k, v1.s.failed, v1.s.calls, (tostring(v1.s.err)))))
        end
    end

    return table.concat(v3, "\n")
end

function u10.reset() -- Line: 139; upvalues: u13 (val)
    table.clear(u13)
end

if RunService:IsStudio() and RunService:IsClient() then
    task.spawn(function() -- Line: 145; upvalues: u10 (val), u13 (val), Players (val)
        local LocalPlayer, v1

        while true do
            task.wait(u10.REPORT_EVERY)

            if next(u13) then
                v1 = u10.report(12)
                LocalPlayer = Players.LocalPlayer

                if LocalPlayer then
                    LocalPlayer:SetAttribute("AeroDiff", v1)
                end
            end
        end
    end)
end

return u10