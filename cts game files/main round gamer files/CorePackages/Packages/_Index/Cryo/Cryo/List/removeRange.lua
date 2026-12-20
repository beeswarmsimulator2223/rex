-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.removeRange
-- Decompile time: 1.41 ms

return function(a1, a2, a3) -- Line: 4
    assert(a2 <= a3, "startIndex must be less than or equal to endIndex")

    local v1 = {}
    local v2 = 1

    for i = 1, (math.min(#a1, a2 - 1)) do
        v1[v2] = a1[i]
        v2 = v2 + 1
    end

    local v3 = a3 + 1
    local v4 = #a1

    for j = v3, v4 do
        v1[v2] = a1[j]
        v2 = v2 + 1
    end

    return v1
end