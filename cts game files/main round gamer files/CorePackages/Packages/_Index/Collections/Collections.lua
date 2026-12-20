-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections
-- Decompile time: 1.26 ms

local Parent = script.Parent
local Array = require(script.Array)
local Map = require(script.Map)
local Object = require(script.Object)
local Set = require(script.Set)
local WeakMap = require(script.WeakMap)
local inspect = require(script.inspect)

require(Parent.ES7Types)

return {
    Array = Array,
    Object = Object,
    Map = Map.Map,
    coerceToMap = Map.coerceToMap,
    coerceToTable = Map.coerceToTable,
    Set = Set,
    WeakMap = WeakMap,
    inspect = inspect,
}