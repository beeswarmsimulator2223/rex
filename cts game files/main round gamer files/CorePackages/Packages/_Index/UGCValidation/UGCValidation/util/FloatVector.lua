-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.FloatVector
-- Decompile time: 5.22 ms

local u0 = {}

function u0.new(...) -- Line: 12; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.data = {}
    local data = {...}

    if #data == 1 then
        local v2 = data[1]

        if typeof(v2) == "table" then
            v2 = data[1]
            data = if (getmetatable(v2)) ~= u0 then data[1] else data[1].data
        end
    end

    for i, j in data do
        if typeof(j) == "number" then
            table.insert(v1.data, j)
        else
            error("arg to FloatVector.new() not a number")
        end
    end

    return v1
end

function u0.getSize(a1) -- Line: 37
    return #a1.data
end

function u0.checkCompatible(a1, a2) -- Line: 41; upvalues: u0 (val)
    if (typeof(a1)) == typeof(u0) and (typeof(a2)) == typeof(u0) then
        if #a1.data == #a2.data then
            return true
        end

        error("operating on vectors of different dimension")

        return false
    end

    error("vector operation on non-vector type")

    return false
end

function u0.__index(a1, a2) -- Line: 54; upvalues: u0 (val)
    if typeof(a2) == "number" then
        return a1.data[a2]
    end

    return u0[a2]
end

function u0.__newindex(a1, a2, a3) -- Line: 62
    if typeof(a2) == "number" then
        a1.data[a2] = a3
        return
    end

    rawset(a1, a2, a3)
end

function u0.__add(a1, a2) -- Line: 71; upvalues: u0 (val)
    u0.checkCompatible(a1, a2)

    local v1 = {}
    local v2 = #a1.data

    for i = 1, v2 do
        table.insert(v1, a1.data[i] + a2.data[i])
    end

    return u0.new(v1)
end

function u0.__sub(a1, a2) -- Line: 80; upvalues: u0 (val)
    u0.checkCompatible(a1, a2)

    local v1 = {}
    local v2 = #a1.data

    for i = 1, v2 do
        table.insert(v1, a1.data[i] - a2.data[i])
    end

    return u0.new(v1)
end

function u0.__mul(a1, a2) -- Line: 89; upvalues: u0 (val)
    local v1 = typeof(a1)

    if v1 == typeof(u0) and typeof(a2) == "number" then
        v1 = {}

        for i, j in a1.data do
            table.insert(v1, j * a2)
        end

        return u0.new(v1)
    end

    u0.checkCompatible(a1, a2)

    v1 = {}
    local v2 = #a1.data

    for k = 1, v2 do
        table.insert(v1, a1.data[k] * a2.data[k])
    end

    return u0.new(v1)
end

function u0.__div(a1, a2) -- Line: 106; upvalues: u0 (val)
    local v1 = typeof(a1)

    if v1 == typeof(u0) and typeof(a2) == "number" then
        v1 = {}

        for i, j in a1.data do
            table.insert(v1, j / a2)
        end

        return u0.new(v1)
    end

    u0.checkCompatible(a1, a2)

    v1 = {}
    local v2 = #a1.data

    for k = 1, v2 do
        table.insert(v1, a1.data[k] / a2.data[k])
    end

    return u0.new(v1)
end

function u0.dot(a1, a2) -- Line: 123; upvalues: u0 (val)
    u0.checkCompatible(a1, a2)

    local v1 = 0
    local v2 = #a1.data

    for i = 1, v2 do
        v1 = v1 + a1.data[i] * a2.data[i]
    end

    return v1
end

function u0.cross(a1, a2) -- Line: 133; upvalues: u0 (val)
    u0.checkCompatible(a1, a2)

    if #a1.data == 3 and #a2.data == 3 then
        return u0.new(a1.data[2] * a2.data[3] - a1.data[3] * a2.data[2], a1.data[3] * a2.data[1] - a1.data[1] * a2.data[3], a1.data[1] * a2.data[2] - a1.data[2] * a2.data[1])
    end

    error("cross product is only defined for two 3 dimensional vectors")

    return nil
end

function u0.magnitude(a1) -- Line: 146
    local v1 = 0

    for i, j in a1.data do
        v1 = v1 + j ^ 2
    end

    return (math.sqrt(v1))
end

function u0.fuzzyEq(a1, a2, a3) -- Line: 154; upvalues: u0 (val); types: a1: table, a3: number
    if not u0.checkCompatible(a1, a2) then
        return false
    end

    local v1 = #a1.data

    for i = 1, v1 do
        if (a3 or 1e-05) < math.abs(a1.data[i] - a2.data[i]) then
            return false
        end
    end

    return true
end

return u0