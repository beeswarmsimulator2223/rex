-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.toSet
-- Decompile time: 0.41 ms

return function(a1) -- Line: 6
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[a1[i]] = true
    end

    return v1
end