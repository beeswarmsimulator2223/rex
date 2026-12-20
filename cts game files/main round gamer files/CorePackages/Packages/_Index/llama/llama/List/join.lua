-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.join
-- Decompile time: 1.20 ms

local None = require(script.Parent.Parent.None)
return function(...) -- Line: 4; upvalues: None (val)
    local v1, v2
    local v3 = {}
    local v4 = 1

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 then
            v2 = #v1

            for j = 1, v2 do
                if v1[j] ~= None then
                    v3[v4] = v1[j]
                    v4 = v4 + 1
                end
            end
        end
    end

    return v3
end