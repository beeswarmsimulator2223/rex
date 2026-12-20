-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.deepEqual
-- Decompile time: 1.96 ms

local deepEqual

function deepEqual(a1, a2, a3) -- Line: 7; upvalues: deepEqual (val)
    local v1, v2

    if a1 == a2 then
        return true
    end

    local v3 = type(a1)

    if v3 ~= type(a2) or v3 ~= "table" then
        return false
    end

    if not a3 then
        v2 = getmetatable(a1)

        if v2 and v2.__eq then
            return a1 == a2
        end
    end

    v2 = {}

    for k, v in pairs(a1) do
        v1 = a2[k]

        if v1 ~= nil and deepEqual(v, v1, a3) then
            v2[k] = true
            continue
        end

        return false
    end

    for k2, i in pairs(a2) do
        if not v2[k2] then
            return false
        end
    end

    return true
end

return deepEqual