-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Set.union
-- Decompile time: 0.73 ms

return function(...) -- Line: 2
    local v1 = {}

    for i = 1, (select("#", ...)) do
        for k, v in pairs(select(i, ...)) do
            v1[k] = true
        end
    end

    return v1
end