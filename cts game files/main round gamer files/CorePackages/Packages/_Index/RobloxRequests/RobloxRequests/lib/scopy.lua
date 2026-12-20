-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.scopy
-- Decompile time: 1.08 ms

local deepcopy

function deepcopy(a1) -- Line: 1; upvalues: deepcopy (val)
    local v1

    if (type(a1)) ~= "table" then
        return a1
    end

    local v2 = {}

    for i, j in next, a1 do
        v1 = deepcopy(i)
        v2[v1] = (deepcopy(j))
    end

    local v3 = deepcopy((getmetatable(a1)))
    setmetatable(v2, v3)

    return v2
end

return deepcopy