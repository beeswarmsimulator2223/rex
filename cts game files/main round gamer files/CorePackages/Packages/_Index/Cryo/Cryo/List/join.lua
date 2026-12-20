-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.join
-- Decompile time: 0.85 ms

local None = require(script.Parent.Parent.None)
return function(...) -- Line: 6; upvalues: None (val)
    local v1, v2, v3
    local v4 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)
        v2 = #v4
        v3 = #v1

        for j = 1, v3 do
            if v1[j] ~= None then
                v4[v2 + j] = v1[j]
            else
                v2 = v2 - 1
            end
        end
    end

    return v4
end