-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Map.coerceToTable
-- Decompile time: 1.80 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Map = require(Parent_3.Map)
local InstanceOf = require(Parent_2.InstanceOf)
local reduce = require(Parent.Array.reduce)

require(Parent_2.ES7Types)

return function(a1) -- Line: 27; upvalues: InstanceOf (val), Map (val), reduce (val)
    if not InstanceOf(a1, Map) then
        return a1
    end

    return reduce(
        a1:entries(),
        function(a1, a2) -- Line: 33
            a1[a2[1]] = a2[2]
            return a1
        end,
        {}
    )
end