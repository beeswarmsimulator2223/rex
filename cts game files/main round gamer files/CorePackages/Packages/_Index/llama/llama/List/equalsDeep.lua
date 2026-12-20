-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.equalsDeep
-- Decompile time: 1.14 ms

local equalsDeepOneWay
local equalObjects = require(script.Parent.Parent.equalObjects)

function equalsDeepOneWay(a1, a2) -- Line: 4; upvalues: equalsDeepOneWay (val)
    if type(a1) == "table" and type(a2) == "table" then
        local v1 = #a1

        for i = 1, v1 do
            if not equalsDeepOneWay(a1[i], a2[i]) then
                return false
            end
        end

        return true
    end

    if a1 ~= a2 then
        return false
    end

    return true
end

return function(...) -- Line: 20; upvalues: equalObjects (val), equalsDeepOneWay (val)
    local v1

    if equalObjects(...) then
        return true
    end

    local v2 = select("#", ...)

    for i = 1, v2 do
        v1 = select(i, ...)

        for j = 1, v2 do
            if j ~= i and not equalsDeepOneWay(v1, (select(j, ...))) then
                return false
            end
        end
    end

    return true
end