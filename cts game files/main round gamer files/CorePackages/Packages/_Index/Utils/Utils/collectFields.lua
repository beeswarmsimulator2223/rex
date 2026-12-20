-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.collectFields
-- Decompile time: 4.05 ms

local collectFields
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local v1 = {}
local memoize5 = (require(script.Parent.memoize)).memoize5
local GraphQL = require(Parent.GraphQL)
local Kind = GraphQL.Kind
local getDirectiveValues = GraphQL.getDirectiveValues
local GraphQLSkipDirective = GraphQL.GraphQLSkipDirective
local GraphQLIncludeDirective = GraphQL.GraphQLIncludeDirective
local isAbstractType = GraphQL.isAbstractType
local typeFromAST = GraphQL.typeFromAST
local shouldIncludeNode = nil
local getFieldEntryKey = nil
local doesFragmentConditionMatch = nil

function collectFields(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 52
    -- upvalues: Kind (val), Boolean (val), shouldIncludeNode (ref), getFieldEntryKey (ref)
    -- upvalues: doesFragmentConditionMatch (ref), collectFields (val)
    -- types: a2: table, a3: table
    local kind, v1, v2, value

    for i, j in a5.selections do
        kind = j.kind

        if kind ~= Kind.FIELD then
            if kind ~= Kind.INLINE_FRAGMENT then
                if kind == Kind.FRAGMENT_SPREAD then
                    value = j.name.value

                    if not a7:has(value) and shouldIncludeNode(a3, j) then
                        a7:add(value)

                        v2 = a2[tostring(value)]

                        if Boolean.toJSBoolean(v2)
                            and Boolean.toJSBoolean(doesFragmentConditionMatch(a1, v2, a4)) then
                            collectFields(a1, a2, a3, a4, v2.selectionSet, a6, a7)
                        end
                    end
                end
            elseif shouldIncludeNode(a3, j) and doesFragmentConditionMatch(a1, j, a4) then
                collectFields(a1, a2, a3, a4, j.selectionSet, a6, a7)
            end
        elseif Boolean.toJSBoolean(shouldIncludeNode(a3, j)) then
            v1 = getFieldEntryKey(j)
            v2 = a6:get(v1)

            if v2 == nil then
                a6:set(
                    v1,
                    {j}
                )
            else
                table.insert(v2, j)
            end
        end
    end

    return a6
end

v1.collectFields = collectFields

function shouldIncludeNode(a1, a2)
    -- Line: 164
    -- upvalues: getDirectiveValues (val), GraphQLSkipDirective (val), GraphQLIncludeDirective (val)
    -- types: a1: table
    local v1 = getDirectiveValues(GraphQLSkipDirective, a2, a1)

    if (if typeof(v1) ~= "table" then nil else v1["if"]) == true then
        return false
    end

    local v2 = getDirectiveValues(GraphQLIncludeDirective, a2, a1)

    if (if typeof(v2) ~= "table" then nil else v2["if"]) == false then
        return false
    end

    return true
end

function doesFragmentConditionMatch(a1, a2, a3)
    -- Line: 184
    -- upvalues: Boolean (val), typeFromAST (val), isAbstractType (val), Array (val)
    local typeCondition = a2.typeCondition

    if not Boolean.toJSBoolean(typeCondition) then
        return true
    end

    local v1 = typeFromAST(a1, typeCondition)

    if v1 == a3 then
        return true
    end

    if Boolean.toJSBoolean(isAbstractType(v1)) then
        return Array.includes(a1:getPossibleTypes(v1), a3)
    end

    return false
end

function getFieldEntryKey(a1) -- Line: 218
    if a1.alias then
        return a1.alias.value
    end

    return a1.name.value
end

v1.collectSubFields = memoize5(function(a1, a2, a3, a4, a5)
    -- Line: 226
    -- upvalues: Map (val), Set (val), collectFields (val)
    -- types: a2: table, a3: table
    local v1 = Map.new()
    local v2 = Set.new()

    for i, j in a5 do
        if j.selectionSet then
            collectFields(a1, a2, a3, a4, j.selectionSet, v1, v2)
        end
    end

    return v1
end)

return v1