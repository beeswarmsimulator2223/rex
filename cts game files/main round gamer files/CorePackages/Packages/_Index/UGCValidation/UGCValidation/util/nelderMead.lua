-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.nelderMead
-- Decompile time: 11.27 ms

local Parent_2 = script.Parent.Parent
local FloatVector = require(Parent_2.util.FloatVector)
local u7 = {}
u7.__index = u7

function u7.new(a1, a2, a3)
    -- Line: 24
    -- upvalues: u7 (val), FloatVector (val)
    -- types: a1: table, a2: function, a3: function
    local v1 = setmetatable(
        {},
        u7
    )

    if not a1 or not (#a1 > 0) then
        error("must provide an initial simplex")
    else
        for i, j in a1 do
            if not a1[1]:checkCompatible(j) then
                error("initial simplex has vectors that are not compatible")
            end
        end
    end

    v1.simplex = {}

    for k, n in a1 do
        table.insert(v1.simplex, (FloatVector.new(n)))
    end

    v1.objectFunction = a2
    v1.terminateFunction = a3

    return v1
end

function u7.evaluate(a1) -- Line: 51; upvalues: FloatVector (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local simplex = a1.simplex
    local u2 = {}

    local function v14(a1_2) -- Line: 55; upvalues: u2 (ref), a1 (val)
        local v1 = u2[a1_2]

        if not v1 then
            v1 = a1.objectFunction(a1_2)
            u2[a1_2] = v1
        end

        return v1
    end

    local v15 = 0

    while not a1.terminateFunction(simplex, v15) do
        u2 = {}
        table.sort(
            simplex,
            function(a1_2, a2) -- Line: 68; upvalues: u2 (ref), a1 (val)
                local v1 = u2[a1_2]

                if not v1 then
                    v1 = a1.objectFunction(a1_2)
                    u2[a1_2] = v1
                end

                local v2 = u2[a2]

                if not v2 then
                    v2 = a1.objectFunction(a2)
                    u2[a2] = v2
                end

                return v1 < v2
            end
        )

        v9 = simplex[#simplex]
        v10 = {}

        for i = 1, (simplex[1]:getSize()) do
            table.insert(v10, 0)
        end

        v11 = FloatVector.new(v10)
        v12 = #simplex - 1

        for j = 1, v12 do
            v11 = v11 + simplex[j]
        end

        v12 = v11 / (#simplex - 1) - v9
        v13 = v9 + v12 * 2
        v1 = u2[v13]

        if not v1 then
            v1 = a1.objectFunction(v13)
            u2[v13] = v1
        end

        v3 = simplex[1]
        v2 = u2[v3]

        if not v2 then
            v2 = a1.objectFunction(v3)
            u2[v3] = v2
        end

        if not (v2 < v1) then
            v3 = simplex[1]
            v2 = u2[v3]

            if not v2 then
                v2 = a1.objectFunction(v3)
                u2[v3] = v2
            end

            if not (v1 < v2) then
                v2 = v9 + v12 * 0.5
                v3 = v9 + v12 * 1.5
                v5 = u2[v2]

                if not v5 then
                    v5 = a1.objectFunction(v2)
                    u2[v2] = v5
                end

                v6 = u2[v3]

                if not v6 then
                    v6 = a1.objectFunction(v3)
                    u2[v3] = v6
                end

                v4 = if not (v5 < v6) then v3 else v2
                v5 = u2[v4]

                if not v5 then
                    v5 = a1.objectFunction(v4)
                    u2[v4] = v5
                end

                v7 = simplex[#simplex - 1]
                v6 = u2[v7]

                if not v6 then
                    v6 = a1.objectFunction(v7)
                    u2[v7] = v6
                end

                if not (v5 < v6) then
                    v5 = #simplex

                    for k = 1, v5 do
                        v8 = (simplex[k] - simplex[1]) * 0.8
                        simplex[k] = v8 + simplex[1]
                    end
                else
                    simplex[#simplex] = v4
                end
            else
                v2 = v13 + v12
                v3 = u2[v2]

                if not v3 then
                    v3 = a1.objectFunction(v2)
                    u2[v2] = v3
                end

                if not (v3 < v1) then
                    simplex[#simplex] = v13
                else
                    simplex[#simplex] = v2
                end
            end
        else
            v3 = simplex[#simplex - 1]
            v2 = u2[v3]

            if not v2 then
                v2 = a1.objectFunction(v3)
                u2[v3] = v2
            end

            if not (v1 < v2) then
                v3 = simplex[1]
                v2 = u2[v3]

                if not v2 then
                    v2 = a1.objectFunction(v3)
                    u2[v3] = v2
                end

                if not (v1 < v2) then
                    v2 = v9 + v12 * 0.5
                    v3 = v9 + v12 * 1.5
                    v5 = u2[v2]

                    if not v5 then
                        v5 = a1.objectFunction(v2)
                        u2[v2] = v5
                    end

                    v6 = u2[v3]

                    if not v6 then
                        v6 = a1.objectFunction(v3)
                        u2[v3] = v6
                    end

                    v4 = if not (v5 < v6) then v3 else v2
                    v5 = u2[v4]

                    if not v5 then
                        v5 = a1.objectFunction(v4)
                        u2[v4] = v5
                    end

                    v7 = simplex[#simplex - 1]
                    v6 = u2[v7]

                    if not v6 then
                        v6 = a1.objectFunction(v7)
                        u2[v7] = v6
                    end

                    if not (v5 < v6) then
                        v5 = #simplex

                        for n = 1, v5 do
                            v8 = (simplex[n] - simplex[1]) * 0.8
                            simplex[n] = v8 + simplex[1]
                        end
                    else
                        simplex[#simplex] = v4
                    end
                else
                    v2 = v13 + v12
                    v3 = u2[v2]

                    if not v3 then
                        v3 = a1.objectFunction(v2)
                        u2[v2] = v3
                    end

                    if not (v3 < v1) then
                        simplex[#simplex] = v13
                    else
                        simplex[#simplex] = v2
                    end
                end
            else
                simplex[#simplex] = v13
            end
        end

        v15 = v15 + 1
    end
end

function u7.calculateMaxLengthBetweenVertices(a1) -- Line: 122; types: a1: table
    local v1, v2
    local v3 = 0
    local v4 = #a1 - 1
    local v5 = a1

    for i = 1, v4 do
        v2 = i + 1
        v1 = #v5

        for j = v2, v1 do
            v3 = math.max(v3, ((v5[j] - v5[i]):magnitude()))
        end
    end

    return v3
end

return u7