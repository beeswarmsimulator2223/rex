-- Script path: game:GetService("ReplicatedStorage").LowPassFilter
-- Decompile time: 7.58 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.CutoffFrequency = a1 or 5
    v1.LastOutput = a2 or 0
    v1.FirstRun = true

    return v1
end

function u0:Apply(a2, a3) -- Line: 14
    if self.FirstRun then
        self.LastOutput = a2
        self.FirstRun = false

        return a2
    end

    local v1 = math.clamp(a3 / (1 / (6.283185307179586 * self.CutoffFrequency) + a3), 0, 1)
    local v2 = v1 * a2 + (1 - v1) * self.LastOutput
    self.LastOutput = v2

    return v2
end

function u0.Reset(a1, a2) -- Line: 34
    a1.LastOutput = a2 or 0
    a1.FirstRun = true
end

function u0.newVector3(a1, a2) -- Line: 39; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    local v2 = a2 or Vector3.new(0, 0, 0)
    v1.xFilter = u0.new(a1, v2.X)
    v1.yFilter = u0.new(a1, v2.Y)
    v1.zFilter = u0.new(a1, v2.Z)

    return v1
end

function u0.ApplyVector3(a1, a2, a3) -- Line: 51
    return (Vector3.new(a1.xFilter:Apply(a2.X, a3), a1.yFilter:Apply(a2.Y, a3), (a1.zFilter:Apply(a2.Z, a3))))
end

return u0