-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.equals
-- Decompile time: 0.77 ms

local equalObjects = require(script.Parent.Parent.equalObjects)
return function(...) -- Line: 4; upvalues: equalObjects (val)
    local v1, v2, v3

    if equalObjects(...) then
        return true
    end

    local v4 = select("#", ...)

    for i = 1, v4 do
        v1 = select(i, ...)

        for j = 1, v4 do
            if j ~= i then
                v2 = select(j, ...)
                v3 = #v1

                for k = 1, v3 do
                    if v1[k] ~= v2[k] then
                        return false
                    end
                end
            end
        end
    end

    return true
end