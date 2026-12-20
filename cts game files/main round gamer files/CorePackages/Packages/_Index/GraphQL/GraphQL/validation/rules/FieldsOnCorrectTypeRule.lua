-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.FieldsOnCorrectTypeRule
-- Decompile time: 4.64 ms

local Parent_2 = script.Parent.Parent.Parent
local jsutils = Parent_2.jsutils
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local didYouMean = require(jsutils.didYouMean).didYouMean
local suggestionList = require(jsutils.suggestionList).suggestionList
local naturalCompare = require(jsutils.naturalCompare).naturalCompare
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local definition = require(Parent_2.type.definition)
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isAbstractType = definition.isAbstractType
local getSuggestedFieldNames = nil
local getSuggestedTypeNames = nil
local v1 = {
    FieldsOnCorrectTypeRule = function(a1)
        -- Line: 36
        -- upvalues: didYouMean (val), getSuggestedTypeNames (ref), getSuggestedFieldNames (ref), GraphQLError (val)
        return {
            Field = function(a1_2, a2)
                -- Line: 38
                -- upvalues: a1 (val), didYouMean (upval), getSuggestedTypeNames (upval), getSuggestedFieldNames (upval)
                -- upvalues: GraphQLError (upval)
                local v1 = a1:getParentType()

                if v1 and not a1:getFieldDef() then
                    local v2 = a1:getSchema()
                    local value = a2.name.value
                    local v3 = didYouMean("to use an inline fragment on", getSuggestedTypeNames(v2, v1, value))

                    if v3 == "" then
                        v3 = didYouMean(getSuggestedFieldNames(v1, value))
                    end

                    a1:reportError((GraphQLError.new((("Cannot query field \"%s\" on type \"%s\"."):format(value, v1.name)) .. v3, a2)))
                end
            end,
        }
    end,
}

function getSuggestedTypeNames(a1, a2, a3)
    -- Line: 77
    -- upvalues: isAbstractType (val), Array (val), isInterfaceType (val), naturalCompare (val)
    if not isAbstractType(a2) then
        return {}
    end

    local v1 = {}
    local u85 = {}
    local v2 = a3

    for i, v in ipairs(a1:getPossibleTypes(a2)) do
        if v:getFields():get(v2) then
            v1[v] = true
            u85[v.name] = 1

            for i2, i3 in ipairs(v:getInterfaces()) do
                if i3:getFields():get(v2) then
                    v1[i3] = true
                    u85[i3.name] = (u85[i3.name] or 0) + 1
                end
            end
        end
    end

    local v3 = {}

    for k, j in pairs(v1) do
        table.insert(v3, k)
    end

    Array.sort(
        v3,
        function(a1_2, a2)
            -- Line: 114
            -- upvalues: u85 (val), isInterfaceType (upval), a1 (val), naturalCompare (upval)
            local v1 = u85[a2.name] - u85[a1_2.name]

            if v1 ~= 0 then
                return v1
            end

            if isInterfaceType(a1_2) and a1:isSubType(a1_2, a2) then
                return -1
            end

            if isInterfaceType(a2) and a1:isSubType(a2, a1_2) then
                return 1
            end

            return naturalCompare(a1_2.name, a2.name)
        end
    )

    return Array.map(
        v3,
        function(a1) -- Line: 131
            return a1.name
        end
    )
end

function getSuggestedFieldNames(a1, a2)
    -- Line: 140
    -- upvalues: isObjectType (val), isInterfaceType (val), suggestionList (val)
    if not isObjectType(a1) and not isInterfaceType(a1) then
        return {}
    end

    return suggestionList(a2, (a1:getFields():keys()))
end

return v1