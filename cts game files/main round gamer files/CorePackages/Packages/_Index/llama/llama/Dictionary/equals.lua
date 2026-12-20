-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.equals
-- Decompile time: 0.83 ms

local equalObjects = require(script.Parent.Parent.equalObjects)
return function(...) -- Line: 4; upvalues: equalObjects (val)
    local v1, v2

    if equalObjects(...) then
        return true
    end

    local v3 = select("#", ...)

    for i = 1, v3 do
        v1 = select(i, ...)

        for j = 1, v3 do
            if j ~= i then
                v2 = select(j, ...)

                for k, v in pairs(v1) do
                    if v ~= v2[k] then
                        return false
                    end
                end
            end
        end
    end

    return true
end