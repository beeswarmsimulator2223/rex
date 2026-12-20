-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.reverse
-- Decompile time: 0.95 ms

return function(a1) -- Line: 5
    local v1 = {}
    local v2 = #a1
    local v3 = v2 + 1

    for i = 1, v2 do
        v1[i] = a1[v3 - i]
    end

    return v1
end