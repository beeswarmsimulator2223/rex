-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.Extents
-- Decompile time: 4.26 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 14; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.min = Vector3.new((1 / 0), (1 / 0), (1 / 0))
    v1.max = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

    return v1
end

function u0.fromMinMax(a1, a2) -- Line: 22; upvalues: u0 (val); types: a1: vector, a2: vector
    local v1
    local v2 = u0.new()
    local v3 = {X = a1.X, Y = a1.Y, Z = a1.Z}
    local v4 = {X = a2.X, Y = a2.Y, Z = a2.Z}

    for i, j in {"X", "Y", "Z"} do
        if v4[j] ~= (-1 / 0) and v3[j] ~= (1 / 0) then
            v1 = v3[j]

            if v4[j] < v1 then
                v1 = v3[j]
                v3[j] = v4[j]
                v4[j] = v1
            end
        end
    end

    v2.min = Vector3.new(v3.X, v3.Y, v3.Z)
    v2.max = Vector3.new(v4.X, v4.Y, v4.Z)

    return v2
end

function u0.unionExtents(a1, a2) -- Line: 42; upvalues: u0 (val)
    local v1 = u0.new()
    v1.min = a1.min:Min(a2.min)
    v1.max = a1.max:Max(a2.max)

    return v1
end

function u0.intersectExtents(a1, a2) -- Line: 49; upvalues: u0 (val)
    local v1, v2
    local v3 = {X = (1 / 0), Y = (1 / 0), Z = (1 / 0)}
    local v4 = {X = (-1 / 0), Y = (-1 / 0), Z = (-1 / 0)}

    for i, j in {"X", "Y", "Z"} do
        v2 = a1.max[j]

        if not (v2 < a1.min[j]) then
            v2 = a2.max[j]

            if not (v2 < a2.min[j]) then
                v2 = math.max(a1.min[j], a2.min[j])
                v1 = math.min(a1.max[j], a2.max[j])

                if v2 <= v1 then
                    v3[j] = v2
                    v4[j] = v1
                end
            end
        end
    end

    local v5 = u0.new()
    v5.min = Vector3.new(v3.X, v3.Y, v3.Z)
    v5.max = Vector3.new(v4.X, v4.Y, v4.Z)

    return v5
end

function u0.expandToInclude(a1, a2) -- Line: 72; upvalues: u0 (val); types: a1: table, a2: vector
    local v1 = u0.new()
    v1.min = a1.min:Min(a2)
    v1.max = a1.max:Max(a2)

    return v1
end

function u0:isValid() -- Line: 79
    for i, j in {"X", "Y", "Z"} do
        if self.max[j] < self.min[j] then
            return false
        end
    end

    return true
end

function u0.size(a1) -- Line: 88
    if a1:isValid() then
        return a1.max - a1.min
    end

    return nil
end

function u0.center(a1) -- Line: 95
    if a1:isValid() then
        return (a1.max + a1.min) / 2
    end

    return nil
end

return u0