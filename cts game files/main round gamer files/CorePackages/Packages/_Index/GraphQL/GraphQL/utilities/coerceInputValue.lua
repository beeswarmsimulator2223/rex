-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.coerceInputValue
-- Decompile time: 9.12 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local jsutils = Parent_2.jsutils
local luaUtils = Parent_2.luaUtils
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local didYouMean = require(jsutils.didYouMean).didYouMean
local isObjectLike = require(jsutils.isObjectLike).isObjectLike
local suggestionList = require(jsutils.suggestionList).suggestionList
local printPathArray = require(jsutils.printPathArray).printPathArray
local addPath = (require(jsutils.Path)).addPath
local instanceOf = require(jsutils.instanceOf)
local null = require(luaUtils.null)
local isNillish_2 = require(luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish
local pathToArray = require(jsutils.Path).pathToArray
local isIteratableObject = require(jsutils.isIteratableObject).isIteratableObject
local GraphQLError = (require(Parent_2.error.GraphQLError)).GraphQLError
local definition = require(Parent_2.type.definition)
local isLeafType = definition.isLeafType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local coerceInputValueImpl = nil
local defaultOnError = nil

function defaultOnError(a1, a2, a3) -- Line: 60; upvalues: inspect (val), printPathArray (val)
    local v1 = "Invalid value " .. inspect(a2)

    if #a1 > 0 then
        v1 = v1 .. " at \"value" .. (printPathArray(a1)) .. "\""
    end

    a3.message = v1 .. ": " .. a3.message
    error(a3)
end

function coerceInputValueImpl(a1, a2, a3, a4)
    -- Line: 69
    -- upvalues: isNonNullType (val), isNotNillish (val), coerceInputValueImpl (ref), pathToArray (val)
    -- upvalues: GraphQLError (val), inspect (val), isNillish (val), null (val), isListType (val)
    -- upvalues: isIteratableObject (val), Array (val), addPath (val), isInputObjectType (val), isObjectLike (val)
    -- upvalues: Object (val), suggestionList (val), didYouMean (val), isLeafType (val), instanceOf (val)
    -- upvalues: invariant (val)
    -- types: a3: function
    local name, new_2, v1, v2, v3, v4, v5

    if isNonNullType(a2) then
        if isNotNillish(a1) then
            return coerceInputValueImpl(a1, a2.ofType, a3, a4)
        end

        a3(pathToArray(a4), a1, GraphQLError.new("Expected non-nullable type \"" .. (inspect(a2)) .. "\" not to be null."))

        return
    end

    if isNillish(a1) then
        return null
    end

    if isListType(a2) then
        local ofType = a2.ofType

        if isIteratableObject(a1) then
            return Array.from(
                a1,
                function(a1, a2)
                    -- Line: 97
                    -- upvalues: addPath (upval), a4 (val), coerceInputValueImpl (upval), ofType (val), a3 (val)
                    return coerceInputValueImpl(a1, ofType, a3, (addPath(a4, a2, nil)))
                end
            )
        end

        return {coerceInputValueImpl(a1, ofType, a3, a4)}
    end

    if not isInputObjectType(a2) then
        if isLeafType(a2) then
            local success, err = pcall(a2.parseValue, a2, a1)

            if success then
                v5 = err

                if v5 == nil then
                    a3(pathToArray(a4), a1, GraphQLError.new(("Expected type \"%s\"."):format(a2.name)))
                end

                return v5
            end

            if instanceOf(err, GraphQLError) then
                a3(pathToArray(a4), a1, err)
                return
            end

            a3(pathToArray(a4), a1, GraphQLError.new("Expected type \"" .. a2.name .. "\". " .. err.message, nil, nil, nil, nil, err))

            return
        end

        invariant(false, "Unexpected input type: " .. inspect(a2))

        return
    end

    if not isObjectLike(a1) then
        a3(pathToArray(a4), a1, GraphQLError.new("Expected type \"" .. a2.name .. "\" to be an object."))
        return
    end

    v5 = {}
    local v6 = a2:getFields()

    for i, v in ipairs(v6:values()) do
        v1 = a1[v.name]

        if v1 ~= nil then
            v5[v.name] = (coerceInputValueImpl(v1, v.type, a3, addPath(a4, v.name, a2.name)))
        elseif v.defaultValue ~= nil then
            v5[v.name] = v.defaultValue
        elseif isNonNullType(v.type) then
            v2 = inspect(v.type)
            a3(pathToArray(a4), a1, GraphQLError.new("Field \"" .. v.name .. "\" of required type \"" .. v2 .. "\" was not provided."))
        end
    end

    for i2, i3 in ipairs(Object.keys(a1)) do
        if not v6:get(i3) then
            v1 = suggestionList(i3, a2:getFields():keys())
            v3 = pathToArray(a4)
            new_2 = GraphQLError.new
            name = a2.name
            v4 = didYouMean(v1)

            a3(v3, a1, new_2(("Field \"%s\" is not defined by type \"%s\".%s"):format(i3, name, v4)))
        end
    end

    return v5
end

return {
    coerceInputValue = function(a1, a2, a3)
        -- Line: 55
        -- upvalues: defaultOnError (ref), coerceInputValueImpl (ref)
        -- types: a3: function?
        return coerceInputValueImpl(a1, a2, if not a3 then defaultOnError else a3)
    end,
}