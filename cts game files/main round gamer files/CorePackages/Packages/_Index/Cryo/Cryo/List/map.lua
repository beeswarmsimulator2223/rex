-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.map
-- Decompile time: 0.59 ms

return function(a1, a2) -- Line: 4
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = (a2(a1[i], i))
    end

    return v1
end