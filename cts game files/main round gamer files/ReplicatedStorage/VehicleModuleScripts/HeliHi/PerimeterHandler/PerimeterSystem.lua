-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.PerimeterHandler.PerimeterSystem
-- Decompile time: 15.74 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val)
    local Position
    local v1 = setmetatable(
        {},
        u0
    )
    local v2 = #a1
    v1.x = table.create(v2)
    v1.z = table.create(v2)

    for i = 1, v2 do
        Position = a1[i].Position
        v1.x[i] = Position.X
        v1.z[i] = Position.Z
    end

    v1.count = v2

    return v1
end

function u0:isInside(a2, a3) -- Line: 18
    local v1, v2, v3, v4, v5
    local v6 = false
    local count_2 = self.count
    local x = self.x
    local z = self.z
    local v7 = a3

    for i = 1, self.count do
        v1 = x[i]
        v2 = z[i]
        v3 = x[count_2]
        v4 = z[count_2]

        if v7 < v2 ~= (v7 < v4) then
            v5 = (v3 - v1) * (v7 - v2)

            if v8 < v5 / (v4 - v2) + v1 then
                v6 = not v6
            end
        end

        count_2 = i
    end

    return v6
end

function u0:centroid() -- Line: 33
    local v1
    local x = self.x
    local z = self.z
    local count = self.count

    if count == 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = count

    for i = 1, count do
        v1 = x[v5] * z[i] - x[i] * z[v5]
        v2 = v2 + v1
        v3 = v3 + (x[v5] + x[i]) * v1
        v4 = v4 + (z[v5] + z[i]) * v1
        v5 = i
    end

    if (math.abs(v2)) > 1e-06 then
        v5 = 1 / (v2 * 3)
        return (Vector3.new(v3 * v5, 0, v4 * v5))
    end

    local v6 = 0
    local v7 = 0

    for j = 1, count do
        v6 = v6 + x[j]
        v7 = v7 + z[j]
    end

    return (Vector3.new(v6 / count, 0, v7 / count))
end

function u0:closestBoundaryPoint(a2, a3) -- Line: 63
    local v1, v2, v3, v4, v5, v6
    local x = self.x
    local z = self.z
    local count = self.count
    local v7 = a2
    local v8 = a3
    local v9 = (1 / 0)
    local v10, v11 = a2, a3

    for i = 1, count do
        v1 = i % count + 1
        v2 = x[i]
        v3 = z[i]
        v4 = x[v1] - v2
        v5 = z[v1] - v3
        v1 = v4 * v4 + v5 * v5
        v6 = 0

        if v1 > 1e-08 then
            v6 = math.clamp(((v10 - v2) * v4 + (v11 - v3) * v5) / v1, 0, 1)
        end

        v1 = v2 + v6 * v4
        v4 = v3 + v6 * v5
        v6 = v10 - v1
        v5 = v11 - v4
        v3 = v6 * v6 + v5 * v5

        if v3 < v9 then
            v9 = v3
            v7 = v1
            v8 = v4
        end
    end

    return (Vector3.new(v7, 0, v8))
end

function u0.findSafePointInside(a1, a2, a3, a4) -- Line: 96
    local v1 = a1:centroid()
    local v2 = a1:closestBoundaryPoint(a2, a3)
    local v3 = v1.X - v2.X
    local v4 = v1.Z - v2.Z
    local v5 = math.sqrt(v3 * v3 + v4 * v4)

    if v5 > 0.0001 then
        local v6, v7, v8
        v3 = v3 / v5
        v4 = v4 / v5

        for i = 1, 8 do
            v6 = (a4 or 20) * i

            if v5 <= v6 then
                break
            end

            v7 = v2.X + v3 * v6
            v8 = v2.Z + v4 * v6

            if a1:isInside(v7, v8) then
                return (Vector3.new(v7, 0, v8)), v1
            end
        end
    end

    return v1, v1
end

return u0