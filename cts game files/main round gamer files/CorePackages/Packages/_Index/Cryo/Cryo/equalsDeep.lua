-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.equalsDeep
-- Decompile time: 1.39 ms

local compareDeep
local equalObjects = require(script.Parent.equalObjects)

function compareDeep(a1, a2) -- Line: 4; upvalues: compareDeep (val)
    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a1 do
            if not compareDeep(a2[i], j) then
                return false
            end
        end

        for k, n in a2 do
            if not compareDeep(a1[k], n) then
                return false
            end
        end

        return true
    end

    return a1 == a2
end

return function(...) -- Line: 24; upvalues: equalObjects (val), compareDeep (val)
    if equalObjects(...) then
        return true
    end

    local v1 = select("#", ...)
    local v2 = select(1, ...)

    for i = 2, v1 do
        if not compareDeep(v2, (select(i, ...))) then
            return false
        end
    end

    return true
end