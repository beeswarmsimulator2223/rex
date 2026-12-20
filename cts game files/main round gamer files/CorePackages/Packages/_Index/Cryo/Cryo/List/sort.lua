-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.sort
-- Decompile time: 0.74 ms

return function(a1, a2) -- Line: 6
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = a1[i]
    end

    table.sort(v1, a2)

    return v1
end