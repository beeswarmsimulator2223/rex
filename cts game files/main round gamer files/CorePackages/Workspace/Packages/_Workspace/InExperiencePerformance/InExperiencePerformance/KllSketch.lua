-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperiencePerformance.InExperiencePerformance.KllSketch
-- Decompile time: 4.27 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 20; upvalues: u0 (val); types: a1: number
    return (setmetatable(
        {
            levels = {table.create(a1)},
            weightedSketch = {totalWeight = 0, cached = false, weightTuples = {}},
            maxSize = if a1 % 2 ~= 0 then a1 - 1 else a1,
        },
        u0
    ))
end

function u0.insert(a1, a2) -- Line: 36; types: a1: table, a2: number
    a1.weightedSketch.cached = false
    local levels = a1.levels

    table.insert(levels[1], a2)

    for i, j in levels do
        if a1.maxSize <= #j then
            compressWeightedKll(levels, i)
        end
    end
end

function compressWeightedKll(self, a2) -- Line: 51; types: self: table, a2: number
    local v1 = self[a2]
    table.sort(v1)

    local v2 = table.create(#v1 // 2)
    local v3 = #v1

    for i = 1, v3, 2 do
        table.insert(v2, v1[(math.random(2)) - 1 + i])
    end

    if a2 ~= #self then
        table.move(v2, 1, #v2, #self[a2 + 1] + 1, self[a2 + 1])
    else
        table.insert(self, v2)
    end

    table.clear(self[a2])
end

function u0:generateWeightedSketch() -- Line: 77
    local v1 = {}
    local v2 = 1
    local v3 = 0
    local v4 = nil
    local v5 = nil

    for i, j in self.levels, v4, v5 do
        for k, n in j do
            table.insert(
                v1,
                {value = n, weight = v2}
            )

            v3 = v3 + v2
        end

        v2 = v2 * 2
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 94
            return a1.value < a2.value
        end
    )

    self.weightedSketch = {cached = true, weightTuples = v1, totalWeight = v3}
end

function u0.getPercentile(a1, a2) -- Line: 106; types: a1: table, a2: number
    if not a1.weightedSketch.cached then
        a1:generateWeightedSketch()
    end

    local v1 = #a1.weightedSketch.weightTuples

    if v1 > 0 then
        v1 = math.floor(a2 / 100 * a1.weightedSketch.totalWeight)
        local v2 = 0

        for i, j in a1.weightedSketch.weightTuples do
            v2 = v2 + j.weight

            if v1 <= v2 then
                return j.value
            end
        end
    end

    return 0
end

return u0