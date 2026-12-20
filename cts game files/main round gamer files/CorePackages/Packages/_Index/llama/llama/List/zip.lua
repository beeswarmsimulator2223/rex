-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.zip
-- Decompile time: 1.05 ms

return function(...) -- Line: 2
    local v1
    local v2 = {}
    local v3 = select("#", ...)
    local v4 = #select(1, ...)

    for i = 2, v3 do
        v1 = #select(i, ...)

        if v1 < v4 then
            v4 = v1
        end
    end

    for j = 1, v4 do
        v2[j] = {}

        for k = 1, v3 do
            v2[j][k] = select(k, ...)[j]
        end
    end

    return v2
end