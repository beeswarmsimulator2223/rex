-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.from
-- Decompile time: 1.46 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Set = require(Parent.Set)
local Map = require(Parent.Map.Map)
local isArray = require(Parent_3.isArray)
local InstanceOf = require(Parent_2.InstanceOf)

require(Parent_2.ES7Types)

local fromString = require(script.fromString)
local fromSet = require(script.fromSet)
local fromMap = require(script.fromMap)
local fromArray = require(script.fromArray)

return function(a1, a2, a3)
    -- Line: 37
    -- upvalues: isArray (val), fromArray (val), InstanceOf (val), Set (val), fromSet (val), Map (val), fromMap (val)
    -- upvalues: fromString (val)
    -- types: a2: function?
    if a1 == nil then
        error("cannot create array from a nil value")
    end

    local v1 = typeof(a1)

    if v1 == "table" and isArray(a1) then
        return (fromArray(a1, a2, a3))
    end

    if InstanceOf(a1, Set) then
        return (fromSet(a1, a2, a3))
    end

    if InstanceOf(a1, Map) then
        return (fromMap(a1, a2, a3))
    end

    if v1 == "string" then
        return (fromString(a1, a2, a3))
    end

    return {}
end