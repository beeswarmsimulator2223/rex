-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.omit
-- Decompile time: 0.56 ms

return function(a1, ...) -- Line: 6; types: a1: table
    local v1 = table.clone(a1)

    for i, j in {...} do
        v1[j] = nil
    end

    return v1
end