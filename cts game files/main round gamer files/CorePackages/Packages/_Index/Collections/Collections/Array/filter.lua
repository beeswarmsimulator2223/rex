-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.filter
-- Decompile time: 2.33 ms

local __DEV__ = _G.__DEV__
local Parent_3 = script.Parent.Parent.Parent

require(Parent_3.ES7Types)

return function(a1, a2, a3) -- Line: 27; upvalues: __DEV__ (val); types: a2: function
    local v1

    if __DEV__ then
        if typeof(a1) ~= "table" then
            error(string.format("Array.filter called on %s", (typeof(a1))))
        end

        if typeof(a2) ~= "function" then
            error("callback is not a function")
        end
    end

    local v2 = #a1
    local v3 = {}
    local v4 = 1

    if a3 == nil then
        for j = 1, v2 do
            v1 = a1[j]

            if v1 ~= nil and a2(v1, j, a1) then
                v3[v4] = v1
                v4 = v4 + 1
            end
        end

        return v3
    end

    for i = 1, v2 do
        v1 = a1[i]

        if v1 ~= nil and a2(a3, v1, i, a1) then
            v3[v4] = v1
            v4 = v4 + 1
        end
    end

    return v3
end