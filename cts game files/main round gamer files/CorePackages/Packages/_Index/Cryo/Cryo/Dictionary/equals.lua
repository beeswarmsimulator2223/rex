-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.equals
-- Decompile time: 1.60 ms

local equalObjects = require(script.Parent.Parent.equalObjects)

local function compare(a1, a2) -- Line: 3
    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a1 do
            if a2[i] ~= j then
                return false
            end
        end

        for k, n in a2 do
            if a1[k] ~= n then
                return false
            end
        end

        return true
    end

    return a1 == a2
end

return function(...) -- Line: 23; upvalues: equalObjects (val), compare (val)
    if equalObjects(...) then
        return true
    end

    local v1 = select("#", ...)
    local v2 = select(1, ...)

    for i = 2, v1 do
        if not compare(v2, (select(i, ...))) then
            return false
        end
    end

    return true
end