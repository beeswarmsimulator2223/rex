-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Object.values
-- Decompile time: 1.45 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 23
    if a1 == nil then
        error("cannot extract values from a nil value")
    end

    local v1 = typeof(a1)
    local v2 = nil

    if v1 == "table" then
        v2 = {}

        for k, v in pairs(a1) do
            table.insert(v2, v)
        end

        return v2
    end

    if v1 == "string" then
        local v3 = a1:len()
        v2 = table.create(v3)

        for i = 1, v3 do
            v2[i] = (a1:sub(i, i))
        end
    end

    return v2
end