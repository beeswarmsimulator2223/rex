-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Set.add
-- Decompile time: 0.84 ms

return function(a1, ...) -- Line: 2
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = true
    end

    for i = 1, (select("#", ...)) do
        v1[(select(i, ...))] = true
    end

    return v1
end