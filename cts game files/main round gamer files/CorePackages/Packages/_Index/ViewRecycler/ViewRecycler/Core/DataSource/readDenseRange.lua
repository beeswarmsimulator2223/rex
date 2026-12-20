-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.readDenseRange
-- Decompile time: 0.89 ms

return function(a1, a2, a3, a4) -- Line: 1; types: a1: number, a2: function, a3: number, a4: number
    local v1 = math.max(1, a3)
    local v2 = math.max(0, (math.min(a1, a4)) - v1 + 1)
    local v3 = table.create(v2)

    for i = 1, v2 do
        v3[i] = (a2(v1 + i - 1))
    end

    return v3
end