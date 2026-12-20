-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Set.toList
-- Decompile time: 0.77 ms

return function(a1) -- Line: 2
    local v1 = {}
    local v2 = 1

    for k, v in pairs(a1) do
        v1[v2] = k
        v2 = v2 + 1
    end

    return v1
end