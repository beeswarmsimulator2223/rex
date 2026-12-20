-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.List.equals
-- Decompile time: 1.75 ms

local equalObjects = require(script.Parent.Parent.equalObjects)

local function compare(a1, a2) -- Line: 3
    if type(a1) == "table" and type(a2) == "table" then
        if #a1 ~= #a2 then
            return false
        end

        local v1 = #a1

        for i = 1, v1 do
            if a1[i] ~= a2[i] then
                return false
            end
        end

        return true
    end

    return a1 == a2
end

return function(...) -- Line: 21; upvalues: equalObjects (val), compare (val)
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