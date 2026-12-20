-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Object.keys
-- Decompile time: 1.66 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Parent_3 = Parent_2.Parent.Parent
local Set = require(Parent.Set)

require(Parent_3.ES7Types)

local InstanceOf = require(Parent_3.InstanceOf)

return function(a1) -- Line: 26; upvalues: InstanceOf (val), Set (val)
    if a1 == nil then
        error("cannot extract keys from a nil value")
    end

    local v1 = typeof(a1)
    local v2 = nil

    if v1 == "table" then
        v2 = {}

        if InstanceOf(a1, Set) then
            return v2
        end

        for k in pairs(a1) do
            table.insert(v2, k)
        end

        return v2
    end

    if v1 == "string" then
        local v3 = a1:len()
        v2 = table.create(v3)

        for i = 1, v3 do
            v2[i] = (tostring(i))
        end
    end

    return v2
end