-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.foldLeft
-- Decompile time: 0.54 ms

return function(a1, a2, a3) -- Line: 4
    local v1 = a3
    local v2 = #a1

    for i = 1, v2 do
        v1 = a2(v1, a1[i], i)
    end

    return v1
end