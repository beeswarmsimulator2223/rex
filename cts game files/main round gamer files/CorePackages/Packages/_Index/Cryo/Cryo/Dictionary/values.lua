-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.values
-- Decompile time: 0.61 ms

return function(a1) -- Line: 5
    local v1 = {}
    local v2 = 1

    for k, v in pairs(a1) do
        v1[v2] = v
        v2 = v2 + 1
    end

    return v1
end