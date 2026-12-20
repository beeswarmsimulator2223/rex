-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache.inmemory.helpers
-- Decompile time: 3.17 ms

local selectionSetMatchesResult
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = require(Parent.LuauPolyfill).Array
local LuauRegExp = require(Parent.LuauRegExp)

require(Parent.GraphQL)
require(script.Parent.types)

local utilities = require(Parent_2.utilities)
local isReference = utilities.isReference
local isField = utilities.isField
local DeepMerger = utilities.DeepMerger
local resultKeyNameFromFieldf = utilities.resultKeyNameFromFieldf
local shouldInclude = utilities.shouldInclude
local isNonNullObject = utilities.isNonNullObject
local v1 = {}
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
v1.hasOwn = hasOwnProperty

function v1.getTypenameFromStoreObject(a1, a2) -- Line: 41; upvalues: isReference (val)
    if isReference(a2) then
        return (a1:get(a2.__ref, "__typename"))
    end

    if a2 then
        return a2.__typename
    end

    return nil
end

v1.TypeOrFieldNameRegExp = LuauRegExp("^[_a-zA-Z][_0-9a-zA-Z]*", "i")
local u39 = {}

function v1.fieldNameFromStoreName(a1) -- Line: 64; upvalues: u39 (val); types: a1: string
    if u39[a1] then
        return u39[a1]
    end

    local v1 = string.match(a1, "^[_a-zA-Z][_0-9a-zA-Z]*") or a1
    u39[a1] = v1

    return v1
end

function selectionSetMatchesResult(a1, a2, a3)
    -- Line: 76
    -- upvalues: isNonNullObject (val), Array (val), selectionSetMatchesResult (val), isField (val), shouldInclude (val)
    -- upvalues: resultKeyNameFromFieldf (val), hasOwnProperty (val)
    -- types: a2: table, a3: table?
    if not isNonNullObject(a2) then
        return false
    end

    if Array.isArray(a2) then
        return Array.every(
            a2,
            function(a1_2) -- Line: 84; upvalues: selectionSetMatchesResult (upval), a1 (val), a3 (val)
                return selectionSetMatchesResult(a1, a1_2, a3)
            end
        )
    end

    return Array.every(
        a1.selections,
        function(a1)
            -- Line: 88
            -- upvalues: isField (upval), shouldInclude (upval), a3 (val), resultKeyNameFromFieldf (upval)
            -- upvalues: hasOwnProperty (upval), a2 (val), selectionSetMatchesResult (upval)
            if isField(a1) and shouldInclude(a1, a3) then
                local v1 = resultKeyNameFromFieldf(a1)
                return hasOwnProperty(a2, v1)
                    and (not a1.selectionSet
                        or selectionSetMatchesResult(a1.selectionSet, a2[v1], a3))
            end

            return true
        end
    )
end

v1.selectionSetMatchesResult = selectionSetMatchesResult

function v1.storeValueIsStoreObject(a1) -- Line: 116; upvalues: isNonNullObject (val), isReference (val), Array (val)
    return isNonNullObject(a1) and not isReference(a1) and not Array.isArray(a1)
end

function v1.makeProcessedFieldsMerger() -- Line: 121; upvalues: DeepMerger (val)
    return DeepMerger.new()
end

return v1