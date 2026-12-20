-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.ValuesOfCorrectTypeRule
-- Decompile time: 7.47 ms

local Parent = script.Parent.Parent.Parent
local language = Parent.language
local jsutils = Parent.jsutils
local instanceOf = require(jsutils.instanceOf)
local keyMap = require(jsutils.keyMap).keyMap
local inspect = require(jsutils.inspect).inspect
local didYouMean = require(jsutils.didYouMean).didYouMean
local suggestionList = require(jsutils.suggestionList).suggestionList
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local print = require(language.printer).print
local definition = require(Parent.type.definition)
local isLeafType = definition.isLeafType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local isRequiredInputField = definition.isRequiredInputField
local getNullableType = definition.getNullableType
local getNamedType = definition.getNamedType
local v1 = {}
local isValidValueNode = nil

function v1.ValuesOfCorrectTypeRule(a1)
    -- Line: 41
    -- upvalues: getNullableType (val), isListType (val), isValidValueNode (ref), getNamedType (val)
    -- upvalues: isInputObjectType (val), keyMap (val), isRequiredInputField (val), inspect (val), GraphQLError (val)
    -- upvalues: suggestionList (val), didYouMean (val), isNonNullType (val), print (val)
    return {
        ListValue = function(a1_2, a2)
            -- Line: 43
            -- upvalues: getNullableType (upval), a1 (val), isListType (upval), isValidValueNode (upval)
            local v1 = getNullableType(a1:getParentInputType())

            if isListType(v1) then
                return
            end

            isValidValueNode(a1, a2)

            return false
        end,
        ObjectValue = function(a1_2, a2)
            -- Line: 53
            -- upvalues: getNamedType (upval), a1 (val), isInputObjectType (upval), isValidValueNode (upval)
            -- upvalues: keyMap (upval), isRequiredInputField (upval), inspect (upval), GraphQLError (upval)
            local v1
            local v2 = getNamedType(a1:getInputType())

            if not isInputObjectType(v2) then
                isValidValueNode(a1, a2)
                return false
            end

            local v3 = keyMap(
                a2.fields,
                function(a1) -- Line: 60
                    return a1.name.value
                end
            )

            for i, v in ipairs(v2:getFields():values()) do
                if not v3[v.name] and isRequiredInputField(v) then
                    v1 = inspect(v.type)
                    a1:reportError((GraphQLError.new(("Field \"%s.%s\" of required type \"%s\" was not provided."):format(v2.name, v.name, v1), a2)))
                end
            end
        end,
        ObjectField = function(a1_2, a2)
            -- Line: 82
            -- upvalues: getNamedType (upval), a1 (val), isInputObjectType (upval), suggestionList (upval)
            -- upvalues: GraphQLError (upval), didYouMean (upval)
            local v1 = getNamedType(a1:getParentInputType())

            if not a1:getInputType() and isInputObjectType(v1) then
                local v2 = suggestionList(a2.name.value, v1:getFields():keys())
                a1:reportError((GraphQLError.new((("Field \"%s\" is not defined by type \"%s\"."):format(a2.name.value, v1.name)) .. didYouMean(v2), a2)))
            end
        end,
        NullValue = function(a1_2, a2)
            -- Line: 102
            -- upvalues: a1 (val), isNonNullType (upval), GraphQLError (upval), inspect (upval), print (upval)
            local v1 = a1:getInputType()

            if isNonNullType(v1) then
                a1:reportError((GraphQLError.new(("Expected value of type \"%s\", found %s."):format(inspect(v1), (print(a2))), a2)))
            end
        end,
        EnumValue = function(a1_2, a2) -- Line: 116; upvalues: isValidValueNode (upval), a1 (val)
            return isValidValueNode(a1, a2)
        end,
        IntValue = function(a1_2, a2) -- Line: 119; upvalues: isValidValueNode (upval), a1 (val)
            return isValidValueNode(a1, a2)
        end,
        FloatValue = function(a1_2, a2) -- Line: 122; upvalues: isValidValueNode (upval), a1 (val)
            return isValidValueNode(a1, a2)
        end,
        StringValue = function(a1_2, a2) -- Line: 125; upvalues: isValidValueNode (upval), a1 (val)
            return isValidValueNode(a1, a2)
        end,
        BooleanValue = function(a1_2, a2) -- Line: 128; upvalues: isValidValueNode (upval), a1 (val)
            return isValidValueNode(a1, a2)
        end,
    }
end

function isValidValueNode(a1, a2)
    -- Line: 138
    -- upvalues: getNamedType (val), isLeafType (val), inspect (val), GraphQLError (val), print (val), instanceOf (val)
    local u4 = a1:getInputType()

    if not u4 then
        return
    end

    local u7 = getNamedType(u4)

    if isLeafType(u7) then
        xpcall(
            function()
                -- Line: 160
                -- upvalues: u7 (val), a2 (val), inspect (upval), u4 (val), a1 (val), GraphQLError (upval)
                -- upvalues: print (upval)
                if u7:parseLiteral(a2, nil) == nil then
                    local v1 = inspect(u4)
                    a1:reportError((GraphQLError.new(("Expected value of type \"%s\", found %s."):format(v1, (print(a2))), a2)))
                end
            end,
            function(a1_2)
                -- Line: 173
                -- upvalues: inspect (upval), u4 (val), instanceOf (upval), GraphQLError (upval), a1 (val)
                -- upvalues: print (upval), a2 (val)
                local v1 = inspect(u4)

                if instanceOf(a1_2, GraphQLError) then
                    a1:reportError(a1_2)
                    return
                end

                a1:reportError((GraphQLError.new((("Expected value of type \"%s\", found %s; "):format(v1, (print(a2)))) .. a1_2.message, a2, nil, nil, nil, a1_2)))
            end
        )
        return
    end

    local v1 = inspect(u4)
    a1:reportError((GraphQLError.new(("Expected value of type \"%s\", found %s."):format(v1, (print(a2))), a2)))
end

return v1