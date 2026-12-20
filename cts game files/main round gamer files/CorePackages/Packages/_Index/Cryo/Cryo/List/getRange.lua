-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.getRange
-- Decompile time: 0.88 ms

return function(a1, a2, a3) -- Line: 5
    assert(a2 <= a3, "startIndex must be less than or equal to endIndex")

    local v1 = {}
    local v2 = 1

    for i = (math.max(1, a2)), (math.min(#a1, a3)) do
        v1[v2] = a1[i]
        v2 = v2 + 1
    end

    return v1
end