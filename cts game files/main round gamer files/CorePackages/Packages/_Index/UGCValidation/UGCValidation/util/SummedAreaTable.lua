-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.SummedAreaTable
-- Decompile time: 11.54 ms

local u0 = {}
u0.__index = u0

function u0:ReadPixel(a2, a3) -- Line: 21; types: a2: number, a3: number
    if not (self.size.X <= a2)
        and not (self.size.Y <= a3)
        and not (a2 < 0)
        and not (a3 < 0) then
        local v1 = (a2 + a3 * self.size.X) * 4
        return Color3.fromRGB(buffer.readu8(self.buffer, v1), buffer.readu8(self.buffer, v1 + 1), (buffer.readu8(self.buffer, v1 + 2)))
    end

    return Color3.fromRGB(0, 0, 0)
end

function u0.new(a1) -- Line: 35; upvalues: u0 (val); types: a1: userdata
    local v1 = setmetatable(
        {},
        u0
    )
    v1.buffer = a1:ReadPixelsBuffer(Vector2.new(0, 0), a1.Size)
    v1.size = a1.Size

    return v1
end

local u3 = {}
u3.__index = u3

function u3.new(a1, a2) -- Line: 51; upvalues: u3 (val); types: a1: userdata, a2: function
    local v1 = setmetatable(
        {},
        u3
    )
    v1.size = a1
    v1.calculateWeightFromColor3 = a2
    v1.buffer = buffer.create(a1.X * a1.Y * 4)

    return v1
end

function u3:ReadValue(a2, a3) -- Line: 60; types: a2: number, a3: number
    if not (a2 < 0) and not (a3 < 0) then
        return (buffer.readu32(self.buffer, ((math.min(a2, self.size.X - 1)) + (math.min(a3, self.size.Y - 1)) * self.size.X) * 4))
    end

    return 0
end

function u3:WriteValue(a2, a3, a4) -- Line: 71; types: a2: number, a3: number
    local v1 = false

    if a2 < self.size.X then
        v1 = false

        if a3 < self.size.Y then
            v1 = false

            if a2 >= 0 then
                v1 = a3 >= 0
            end
        end
    end

    assert(v1)

    local v2 = a2 + a3 * self.size.X
    local buffer_2 = self.buffer
    local v3 = v2 * 4

    buffer.writeu32(buffer_2, v3, a4)
end

function u3.BuildSummedAreaTable(a1, a2) -- Line: 78; upvalues: u0 (val); types: a2: userdata
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = u0.new(a2)

    assert(v8.size == a1.size)

    local v9 = a1.size.Y - 1
    local v10 = a1

    for i = 0, v9 do
        v6 = v10.size.X - 1

        for j = 0, v6 do
            v7 = v10.calculateWeightFromColor3(v8:ReadPixel(j, i))
            v1 = v10:ReadValue(j - 1, i)
            v5 = i - 1
            v2 = v10:ReadValue(j, v5)
            v3 = v10:ReadValue(j - 1, i - 1)
            v4 = v7 + v1 + v2 - v3

            v10:WriteValue(j, i, v4)
        end
    end
end

function u3:GetAreaDensity(a2, a3) -- Line: 96; types: a2: userdata, a3: userdata
    local v1 = a2 - Vector2.one
    local v2 = a2 + a3 - Vector2.one
    local v3 = Vector2.new(v2.X, v1.Y)
    local v4 = Vector2.new(v1.X, v2.Y)

    return (self:ReadValue(v2.X, v2.Y)) - self:ReadValue(v3.X, v3.Y)
        - self:ReadValue(v4.X, v4.Y)
        + self:ReadValue(v1.X, v1.Y)
end

function u3.GetAreaDensityContinuous(a1, a2, a3) -- Line: 115; types: a1: table, a2: userdata, a3: userdata
    local v1, v2
    local v3 = 0
    local v4 = a2 + a3
    local v5 = a2:Ceil()
    local v6 = v4:Floor()
    local v7 = v6 - v5

    if 0 < v7.X and 0 < v7.Y then
        v3 = v3 + a1:GetAreaDensity(v5, v7)
    end

    local v8 = v5 - a2
    local v9 = v4 - v6

    if 0 < v7.Y then
        v1 = Vector2.new(1, v7.Y)
        v2 = math.floor(a2.X)

        if not (v2 < math.floor(v4.X)) then
            v2 = v4.X - a2.X
            v3 = v3 + a1:GetAreaDensity(v5 + (Vector2.new(-1, 0)), v1) * v2
        else
            v2 = v5 + Vector2.new(-1, 0)
            local X_3 = v8.X
            v3 = v3 + a1:GetAreaDensity(v2, v1) * X_3
            v2 = v5 + (Vector2.new(v7.X, 0))
            local X_5 = v9.X
            v3 = v3 + a1:GetAreaDensity(v2, v1) * X_5
        end
    end

    if 0 < v7.X then
        v1 = Vector2.new(v7.X, 1)
        v2 = math.floor(a2.Y)

        if not (v2 < math.floor(v4.Y)) then
            v2 = v4.Y - a2.Y
            v3 = v3 + a1:GetAreaDensity(v5 + (Vector2.new(0, -1)), v1) * v2
        else
            v2 = v5 + Vector2.new(0, -1)
            local Y_3 = v8.Y
            v3 = v3 + a1:GetAreaDensity(v2, v1) * Y_3
            v2 = v5 + (Vector2.new(0, v7.Y))
            local Y_5 = v9.Y
            v3 = v3 + a1:GetAreaDensity(v2, v1) * Y_5
        end
    end

    v1 = (math.min(v5.X, v4.X)) - a2.X
    v2 = (math.min(v5.Y, v4.Y)) - a2.Y
    v3 = v3 + a1:GetAreaDensity(a2:Floor(), (Vector2.new(1, 1))) * v1 * v2

    if (math.floor(a2.X)) < math.floor(v4.X) then
        local X_10 = v9.X
        v3 = v3
            + a1:GetAreaDensity(Vector2.new(v4.X, a2.Y):Floor(), (Vector2.new(1, 1)))
                * X_10
                * v2

        if (math.floor(a2.Y)) < math.floor(v4.Y) then
            v3 = v3
                + (a1:GetAreaDensity(v4:Floor(), (Vector2.new(1, 1)))) * v9.X * v9.Y
        end
    end

    if (math.floor(a2.Y)) < math.floor(v4.Y) then
        local Y_12 = v9.Y
        v3 = v3
            + a1:GetAreaDensity(Vector2.new(a2.X, v4.Y):Floor(), (Vector2.new(1, 1)))
                * v1
                * Y_12
    end

    return v3
end

return u3