-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.foldRight
-- Decompile time: 0.64 ms

return function(a1, a2, a3) -- Line: 4
    local v1 = a3

    for i = #a1, 1, -1 do
        v1 = a2(v1, a1[i], i)
    end

    return v1
end