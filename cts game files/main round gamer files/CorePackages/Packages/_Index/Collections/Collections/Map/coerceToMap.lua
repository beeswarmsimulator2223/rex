-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Map.coerceToMap
-- Decompile time: 0.98 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Map = require(Parent_3.Map)
local Object = require(Parent.Object)
local InstanceOf = require(Parent_2.InstanceOf)

require(Parent_2.ES7Types)

return function(a1) -- Line: 27; upvalues: InstanceOf (val), Map (val), Object (val)
    return InstanceOf(a1, Map) and a1 or Map.new(Object.entries(a1))
end