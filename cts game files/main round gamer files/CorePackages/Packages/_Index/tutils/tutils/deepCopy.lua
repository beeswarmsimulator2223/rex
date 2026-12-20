-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.deepCopy
-- Decompile time: 0.85 ms

local deepCopy

function deepCopy(a1, a2) -- Line: 9; upvalues: deepCopy (val)
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    if a2 and a2[a1] then
        return a2[a1]
    end

    local v2 = a2 or {}
    local v3 = getmetatable(a1)
    local v4 = setmetatable(
        {},
        v3
    )
    v2[a1] = v4

    for k, v in pairs(a1) do
        v1 = deepCopy(k, v2)
        v4[v1] = (deepCopy(v, v2))
    end

    return v4
end

return deepCopy