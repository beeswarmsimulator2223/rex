-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.zipAll
-- Decompile time: 1.12 ms

local None = require(script.Parent.Parent.None)
return function(...) -- Line: 4; upvalues: None (val)
    local v1
    local v2 = {}
    local v3 = select("#", ...)
    local v4 = #select(1, ...)

    for i = 2, v3 do
        v1 = #select(i, ...)

        if v4 < v1 then
            v4 = v1
        end
    end

    for j = 1, v4 do
        v2[j] = {}

        for k = 1, v3 do
            if select(k, ...)[j] ~= nil then
                v2[j][k] = select(k, ...)[j]
            else
                v2[j][k] = None
            end
        end
    end

    return v2
end