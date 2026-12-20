-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.visitResult
-- Decompile time: 14.46 ms

local visitData
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local v1 = {}
local getOperationASTFromRequest = require(script.Parent.getOperationASTFromRequest).getOperationASTFromRequest
local GraphQL = require(Parent.GraphQL)
local Kind = GraphQL.Kind
local isListType = GraphQL.isListType
local getNullableType = GraphQL.getNullableType
local isAbstractType = GraphQL.isAbstractType
local isObjectType = GraphQL.isObjectType
local TypeNameMetaFieldDef = GraphQL.TypeNameMetaFieldDef
local SchemaMetaFieldDef = GraphQL.SchemaMetaFieldDef
local collectFields_2 = require(script.Parent.collectFields)
local collectFields = collectFields_2.collectFields
local collectSubFields = collectFields_2.collectSubFields

require(script.Parent.Interfaces)
require(script.Parent.types)

local NULL = GraphQL.NULL
local visitRoot = nil
local visitErrorsByType = nil
local visitObjectValue = nil
local sortErrorsByPathSegment = nil
local updateObject = nil
local addPathSegmentInfo = nil
local visitFieldValue = nil

function visitData(a1, a2, a3)
    -- Line: 101
    -- upvalues: Boolean (val), Array (val), visitData (val)
    -- types: a2: function?, a3: function?
    if Boolean.toJSBoolean(Array.isArray(a1)) then
        return Array.map(
            a1,
            function(a1) -- Line: 103; upvalues: visitData (upval), a2 (val), a3 (val)
                return visitData(a1, a2, a3)
            end
        )
    end

    if typeof(a1) ~= "table" then
        return a1
    end

    local v1 = if a2 == nil then a1 else a2(a1)

    if v1 ~= nil then
        local v2

        for i in v1 do
            v2 = v1[tostring(i)]
            v1[i] = (visitData(v2, a2, a3))
        end
    end

    if a3 ~= nil then
        return (a3(v1))
    end

    return v1
end

v1.visitData = visitData

function v1.visitErrors(a1, a2) -- Line: 128; upvalues: Array (val); types: a2: function
    return Array.map(
        a1,
        function(a1) -- Line: 132; upvalues: a2 (val)
            return a2(a1)
        end
    )
end

function v1.visitResult(a1, a2, a3, a4, a5)
    -- Line: 137
    -- upvalues: Array (val), Kind (val), Boolean (val), Map (val), Set (val), getOperationASTFromRequest (val)
    -- upvalues: visitRoot (ref), visitErrorsByType (ref)
    -- types: a4: table?
    local v1 = Array.reduce(
        a2.document.definitions,
        function(a1, a2) -- Line: 144; upvalues: Kind (upval)
            if a2.kind == Kind.FRAGMENT_DEFINITION then
                local value = a2.name.value
                a1[tostring(value)] = a2
            end

            return a1
        end,
        {}
    )
    local variables = if not Boolean.toJSBoolean(a2.variables) then {} else a2.variables
    local v2 = {segmentInfoMap = Map.new(), unpathedErrors = Set.new()}
    local data = a1.data
    local errors = a1.errors
    local v3 = false

    if errors ~= nil then
        v3 = a5 ~= nil
    end

    local v4 = getOperationASTFromRequest(a2)

    if data ~= nil and v4 ~= nil then
        a1.data = visitRoot(data, v4, a3, v1, variables, a4, if not Boolean.toJSBoolean(v3) then nil else errors, v2)
    end

    local toJSBoolean = Boolean.toJSBoolean
    local v5 = false

    if errors ~= nil then
        v5 = a5
    end

    if toJSBoolean(v5) then
        a1.errors = visitErrorsByType(errors, a5, v2)
    end

    return a1
end

function visitErrorsByType(a1, a2, a3) -- Line: 190; upvalues: Array (val), Boolean (val); types: a3: table
    local segmentInfoMap = a3.segmentInfoMap
    local unpathedErrors = a3.unpathedErrors
    local __unpathed = a2.__unpathed

    return Array.map(
        a1,
        function(a1)
            -- Line: 202
            -- upvalues: segmentInfoMap (val), Array (upval), a2 (val), Boolean (upval), __unpathed (val)
            -- upvalues: unpathedErrors (val)
            local v1 = segmentInfoMap:get(a1)
            local v2 = if v1 ~= nil then
                Array.reduce(
                    Array.reverse(
                        Array.concat(
                            {},
                            v1
                        )
                    ),
                    function(a1, a2_2) -- Line: 222; upvalues: a2 (upval)
                        local name = a2_2.type.name
                        local v1 = a2[name]

                        if v1 == nil then
                            return a1
                        end

                        local v2 = v1[tostring(a2_2.fieldName)]

                        if v2 == nil then
                            return a1
                        end

                        return (v2(a1, a2_2.pathIndex))
                    end,
                    a1
                )
            else
                a1
            local toJSBoolean = Boolean.toJSBoolean

            if toJSBoolean(if not Boolean.toJSBoolean(__unpathed) then __unpathed else unpathedErrors:has(a1)) then
                return __unpathed(v2)
            end

            return v2
        end
    )
end

local function getOperationRootType(a1, a2) -- Line: 250
    local operation = a2.operation

    if operation == "query" then
        return a1:getQueryType()
    end

    if operation == "mutation" then
        return a1:getMutationType()
    end

    if operation == "subscription" then
        return a1:getSubscriptionType()
    end

    return nil
end

function visitRoot(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 269
    -- upvalues: collectFields (val), Map (val), Set (val), visitObjectValue (ref)
    -- types: a4: table, a5: table, a8: table
    local v1
    local operation = a2.operation

    return visitObjectValue(a1, v1, collectFields(a3, a4, a5, if operation ~= "query" then if operation ~= "mutation" then if operation ~= "subscription" then nil else a3:getSubscriptionType() else a3:getMutationType() else a3:getQueryType(), a2.selectionSet, Map.new(), Set.new()), a3, a4, a5, a6, 1, a7, a8)
end

function visitObjectValue(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 308
    -- upvalues: sortErrorsByPathSegment (ref), TypeNameMetaFieldDef (val), SchemaMetaFieldDef (val)
    -- upvalues: addPathSegmentInfo (ref), visitFieldValue (ref), updateObject (ref)
    -- types: a1: table, a5: table, a6: table, a8: number, a10: table
    local type, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, value
    local v14 = a2:getFields()
    local v15 = if typeof(a7) ~= "table" then nil else a7[a2.name]
    local __enter = if typeof(v15) ~= "table" then nil else v15.__enter
    local v16 = if __enter == nil then a1 else __enter(a1)
    local errorMap = nil

    if a9 ~= nil then
        local v17 = sortErrorsByPathSegment(a9, a8)
        errorMap = v17.errorMap

        for i, j in v17.unpathedErrors do
            a10.unpathedErrors:add(j)
        end
    end

    local v18 = nil
    local v19 = nil

    for k, n in a3, v18, v19 do
        v3, v4 = table.unpack(n, 1, 2)
        value = v4[1].name.value
        type = if typeof((v14:get(value))) ~= "table" then nil else v14:get(value).type

        if type == nil then
            if value == "__typename" then
                type = TypeNameMetaFieldDef.type
            elseif value == "__schema" then
                type = SchemaMetaFieldDef.type
            end
        end

        v5 = v12 + 1
        v6 = nil

        if errorMap then
            v6 = errorMap[tostring(v3)]

            if v6 ~= nil then
                errorMap[(tostring(v3))] = nil
            end

            addPathSegmentInfo(v2, value, v5, v6, v13)
        end

        v7 = visitFieldValue(v1[tostring(v3)], type, v4, v8, v9, v10, v11, v5, v6, v13)
        updateObject(v16, v3, v7, v15, value)
    end

    local __typename = v16.__typename

    if __typename ~= nil then
        updateObject(v16, "__typename", __typename, v15, "__typename")
    end

    if errorMap then
        v19 = nil
        local v20 = nil

        for m in errorMap, v19, v20 do
            for i5, i6 in errorMap[m] do
                v13.unpathedErrors:add(i6)
            end
        end
    end

    local __leave = if typeof(v15) ~= "table" then nil else v15.__leave

    if __leave ~= nil then
        return (__leave(v16))
    end

    return v16
end

function updateObject(a1, a2, a3, a4, a5) -- Line: 438; types: a1: table, a2: string, a5: string
    if a4 == nil then
        a1[tostring(a2)] = a3
        return
    end

    local v1 = a4[a5]

    if v1 == nil then
        a1[tostring(a2)] = a3
        return
    end

    local v2 = v1(a3)

    if v2 == nil then
        a1[(tostring(a2))] = nil
        return
    end

    a1[tostring(a2)] = v2
end

local function visitListValue(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 469
    -- upvalues: Array (val), visitFieldValue (ref)
    -- types: a5: table, a6: table, a8: number, a10: table
    return Array.map(
        a1,
        function(a1)
            -- Line: 481
            -- upvalues: visitFieldValue (upval), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val), a7 (val), a8 (val)
            -- upvalues: a9 (val), a10 (val)
            return visitFieldValue(a1, a2, a3, a4, a5, a6, a7, a8 + 1, a9, a10)
        end
    )
end

function visitFieldValue(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 498
    -- upvalues: NULL (val), getNullableType (val), Boolean (val), isListType (val), visitListValue (val)
    -- upvalues: isAbstractType (val), collectSubFields (val), visitObjectValue (ref), isObjectType (val)
    -- types: a5: table, a6: table, a8: number, a10: table
    local v1 = if a9 == nil then {} else a9

    if a1 ~= nil and a1 ~= NULL then
        local v2
        local v3 = getNullableType(a2)

        if Boolean.toJSBoolean(isListType(v3)) then
            return visitListValue(a1, v3.ofType, a3, a4, a5, a6, a7, a8, v1, a10)
        end

        if Boolean.toJSBoolean(isAbstractType(v3)) then
            v2 = a4:getType(a1.__typename)
            return visitObjectValue(a1, v2, collectSubFields(a4, a5, a6, v2, a3), a4, a5, a6, a7, a8, v1, a10)
        end

        if Boolean.toJSBoolean(isObjectType(v3)) then
            return visitObjectValue(a1, v3, collectSubFields(a4, a5, a6, v3, a3), a4, a5, a6, a7, a8, v1, a10)
        end

        if (if typeof(a7) ~= "table" then nil else a7[v3.name]) == nil then
            return a1
        end

        local v4 = v2(a1)

        if v4 == nil then
            return a1
        end

        return v4
    end

    return a1
end

function sortErrorsByPathSegment(a1, a2)
    -- Line: 589
    -- upvalues: Set (val), Array (val), Object (val)
    -- types: a2: number
    local v1
    local v2 = {}
    local v3 = Set.new()
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = if typeof(j.path) ~= "table" then nil else j.path[a2]

        if v1 == nil then
            v3:add(j)
        elseif Array.indexOf(Object.keys(v2), (tostring(v1))) == -1 then
            v2[(tostring(v1))] = {j}
        else
            table.insert(v2[tostring(v1)], j)
        end
    end

    return {errorMap = v2, unpathedErrors = v3}
end

function addPathSegmentInfo(a1, a2, a3, a4, a5) -- Line: 614; types: a2: string, a3: number, a5: table
    local v1, v2

    for i, j in if a4 == nil then {} else a4 do
        v1 = {type = a1, fieldName = a2, pathIndex = a3}
        v2 = a5.segmentInfoMap:get(j)

        if v2 ~= nil then
            table.insert(v2, v1)
        else
            a5.segmentInfoMap:set(
                j,
                {v1}
            )
        end
    end
end

return v1