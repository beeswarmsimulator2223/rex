-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.union
-- Decompile time: 0.59 ms

return function(a1, a2) -- Line: 2
    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end