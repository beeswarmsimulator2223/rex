-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.rootTypes
-- Decompile time: 2.09 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local v1 = {}

require(Parent.GraphQL)

local memoize1 = require(script.Parent.memoize).memoize1
local u21 = nil
local u22 = nil

function v1.getDefinedRootType(a1, a2) -- Line: 32; upvalues: u21 (ref), Error (val)
    local v1 = u21(a1):get(a2)

    if v1 == nil then
        error(Error.new(("Root type for operation \"%s\" not defined by the given schema."):format((tostring(a2)))))
    end

    return v1
end

local function setToArray(a1) -- Line: 47
    local u1 = {}
    a1:forEach(function(a1) -- Line: 49; upvalues: u1 (val)
        table.insert(u1, a1)
    end)

    return u1
end

v1.getRootTypeNames = memoize1(function(a1) -- Line: 55; upvalues: u22 (ref), Set (val), Array (val)
    local v1 = u22(a1)
    local new = Set.new
    local map = Array.map
    local concat = Array.concat
    local u11 = {}

    v1:forEach(function(a1) -- Line: 49; upvalues: u11 (val)
        table.insert(u11, a1)
    end)

    return new(
        map(
            concat(
                {},
                u11
            ),
            function(a1) -- Line: 59
                return a1.name
            end
        )
    )
end)
u22 = memoize1(function(a1) -- Line: 67; upvalues: u21 (ref), Set (val)
    return Set.new((u21(a1)):values())
end)
v1.getRootTypes = u22
u21 = memoize1(function(a1) -- Line: 75; upvalues: Map (val), Boolean (val)
    local v1 = Map.new()
    local v2 = a1:getQueryType()

    if Boolean.toJSBoolean(v2) then
        v1:set("query", v2)
    end

    local v3 = a1:getMutationType()

    if Boolean.toJSBoolean(v3) then
        v1:set("mutation", v3)
    end

    local v4 = a1:getSubscriptionType()

    if Boolean.toJSBoolean(v4) then
        v1:set("subscription", v4)
    end

    return v1
end)
v1.getRootTypeMap = u21

return v1