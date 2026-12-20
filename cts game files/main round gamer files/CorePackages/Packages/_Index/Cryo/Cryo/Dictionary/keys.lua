-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.keys
-- Decompile time: 0.45 ms

return function(a1) -- Line: 4
    local v1 = {}
    local v2 = 1

    for k in pairs(a1) do
        v1[v2] = k
        v2 = v2 + 1
    end

    return v1
end