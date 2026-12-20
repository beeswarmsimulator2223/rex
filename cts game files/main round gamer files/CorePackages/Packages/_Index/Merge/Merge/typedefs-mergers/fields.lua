-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].fields
-- Decompile time: 9.04 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local v1 = {}

require(script.Parent["merge-typedefs_types"])
require(Parent.GraphQL)

local utils = require(script.Parent.utils)
local extractType = utils.extractType
local isWrappingTypeNode = utils.isWrappingTypeNode
local isListTypeNode = utils.isListTypeNode
local isNonNullTypeNode = utils.isNonNullTypeNode
local printTypeNode = utils.printTypeNode
local mergeDirectives = require(script.Parent.directives).mergeDirectives
local compareNodes = require(Parent.Utils).compareNodes
local mergeArguments = (require(script.Parent.arguments)).mergeArguments
local preventConflicts = nil
local safeChangeForFieldType = nil

local function fieldAlreadyExists(a1, a2, a3)
    -- Line: 48
    -- upvalues: Array (val), Boolean (val), extractType (val), Error (val)
    local v1 = Array.find(
        a1,
        function(a1) -- Line: 51; upvalues: a2 (val)
            return a1.name.value == a2.name.value
        end
    )

    if v1 then
        if not a3 or not Boolean.toJSBoolean(a3.ignoreFieldConflicts) then
            local v2 = extractType(v1.type)
            local v3 = extractType(a2.type)

            if v2.name.value ~= v3.name.value then
                error(Error.new(("Field \"%s\" already defined with a different type. Declared as \"%s\", but you tried to override with \"%s\""):format(tostring(a2.name.value), tostring(v2.name.value), (tostring(v3.name.value)))))
            end
        end
    end

    return not not Boolean.toJSBoolean(v1)
end

function v1.mergeFields(a1, a2, a3, a4)
    -- Line: 83
    -- upvalues: Array (val), Boolean (val), fieldAlreadyExists (val), preventConflicts (ref), isNonNullTypeNode (val)
    -- upvalues: mergeArguments (val), mergeDirectives (val), compareNodes (val)
    -- types: a1: table
    local v1
    local v2 = {}

    if a3 ~= nil then
        v2 = Array.concat(v2, a3)
    end

    if a2 == nil then
        v1 = a4
    else
        local description, toJSBoolean, v3, v4
        local v5 = nil
        local v6 = nil
        v1 = a4

        for i, j in a2, v5, v6 do
            if not Boolean.toJSBoolean((fieldAlreadyExists(v2, j, v1))) then
                table.insert(v2, j)
            else
                v3 = Array.find(
                    v2,
                    function(a1) -- Line: 115; upvalues: j (val)
                        return a1.name.value == j.name.value
                    end
                )

                if not v1 or not Boolean.toJSBoolean(v1.ignoreFieldConflicts) then
                    if not v1 or not Boolean.toJSBoolean(v1.throwOnConflict) then
                        preventConflicts(a1, v3, j, true)
                    else
                        preventConflicts(a1, v3, j, false)
                    end

                    toJSBoolean = Boolean.toJSBoolean
                    v4 = isNonNullTypeNode(j.type)

                    if toJSBoolean(if not Boolean.toJSBoolean(v4) then v4 else not Boolean.toJSBoolean(isNonNullTypeNode(v3.type))) then
                        v3.type = j.type
                    end
                end

                v3.arguments = mergeArguments(
                    if not Boolean.toJSBoolean(j.arguments) then {} else j.arguments,
                    if not Boolean.toJSBoolean(v3.arguments) then {} else v3.arguments,
                    v1
                )
                v3.directives = mergeDirectives(j.directives, v3.directives, v1)
                description = if not Boolean.toJSBoolean(j.description) then
                    v3.description
                else
                    j.description
                v3.description = description
            end
        end
    end

    if v1 and Boolean.toJSBoolean(v1.sort) then
        Array.sort(v2, compareNodes)
    end

    if v1 and v1.exclusions then
        local exclusions = v1.exclusions
        return Array.filter(
            v2,
            function(a1_2) -- Line: 183; upvalues: Boolean (upval), Array (upval), exclusions (val), a1 (val)
                return not Boolean.toJSBoolean(Array.includes(exclusions, ("%s.%s"):format(tostring(a1.name.value), (tostring(a1_2.name.value)))))
            end
        )
    end

    return v2
end

function preventConflicts(a1, a2, a3, a4)
    -- Line: 194
    -- upvalues: printTypeNode (val), Boolean (val), safeChangeForFieldType (ref), Error (val)
    -- types: a1: table, a4: boolean?
    local v1 = if a4 == nil then false else a4
    local v2 = printTypeNode(a2.type)
    local v3 = printTypeNode(a3.type)

    if v2 ~= v3
        and not Boolean.toJSBoolean(safeChangeForFieldType(a2.type, a3.type, v1)) then
        error(Error.new(("Field '%s.%s' changed type from '%s' to '%s'"):format(tostring(a1.name.value), tostring(a2.name.value), tostring(v2), (tostring(v3)))))
    end
end

function safeChangeForFieldType(a1, a2, a3)
    -- Line: 223
    -- upvalues: Boolean (val), isWrappingTypeNode (val), isNonNullTypeNode (val), safeChangeForFieldType (ref)
    -- upvalues: isListTypeNode (val)
    -- types: a3: boolean?
    local v1 = if a3 == nil then false else a3

    if not Boolean.toJSBoolean(isWrappingTypeNode(a1))
        and not Boolean.toJSBoolean(isWrappingTypeNode(a2)) then
        if typeof(a1) == "table" and #a1 == 0 and typeof(a2) == "table" and #a2 == 0 then
            return true
        end

        return (tostring(a1)) == tostring(a2)
    end

    if Boolean.toJSBoolean(isNonNullTypeNode(a2)) then
        return safeChangeForFieldType(if not Boolean.toJSBoolean(isNonNullTypeNode(a1)) then a1 else a1.type, a2.type)
    end

    if Boolean.toJSBoolean(isNonNullTypeNode(a1)) then
        return safeChangeForFieldType(a2, a1, v1)
    end

    if Boolean.toJSBoolean(isListTypeNode(a1)) then
        return isListTypeNode(a2) and safeChangeForFieldType(a1.type, a2.type)
            or isNonNullTypeNode(a2) and safeChangeForFieldType(a1, a2.type)
    end

    return false
end

return v1