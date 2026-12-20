-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.PossibleFragmentSpreadsRule
-- Decompile time: 3.61 ms

local Parent = script.Parent.Parent.Parent
local inspect = require(Parent.jsutils.inspect).inspect
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local isCompositeType = require(Parent.type.definition).isCompositeType
local utilities = Parent.utilities
local typeFromAST = require(utilities.typeFromAST).typeFromAST
local doTypesOverlap = (require(utilities.typeComparators)).doTypesOverlap
local v1 = {}
local getFragmentType = nil

function v1.PossibleFragmentSpreadsRule(a1)
    -- Line: 31
    -- upvalues: isCompositeType (val), doTypesOverlap (val), inspect (val), GraphQLError (val), getFragmentType (ref)
    return {
        InlineFragment = function(a1_2, a2)
            -- Line: 33
            -- upvalues: a1 (val), isCompositeType (upval), doTypesOverlap (upval), inspect (upval)
            -- upvalues: GraphQLError (upval)
            local v1 = a1:getType()
            local v2 = a1:getParentType()

            if isCompositeType(v1) and isCompositeType(v2) then
                local v3 = doTypesOverlap
                local v4 = a1:getSchema()

                if not v3(v4, v1, v2) then
                    v3 = inspect(v2)
                    v4 = inspect(v1)

                    a1:reportError((GraphQLError.new(("Fragment cannot be spread here as objects of type \"%s\" can never be of type \"%s\"."):format(v3, v4), a2)))
                end
            end
        end,
        FragmentSpread = function(a1_2, a2)
            -- Line: 54
            -- upvalues: getFragmentType (upval), a1 (val), doTypesOverlap (upval), inspect (upval)
            -- upvalues: GraphQLError (upval)
            local value = a2.name.value
            local v1 = getFragmentType(a1, value)
            local v2 = a1:getParentType()

            if v1 and v2 then
                local v3 = doTypesOverlap
                local v4 = a1:getSchema()

                if not v3(v4, v1, v2) then
                    v3 = inspect(v2)
                    v4 = inspect(v1)

                    a1:reportError((GraphQLError.new(("Fragment \"%s\" cannot be spread here as objects of type \"%s\" can never be of type \"%s\"."):format(value, v3, v4), a2)))
                end
            end
        end,
    }
end

function getFragmentType(a1, a2) -- Line: 78; upvalues: typeFromAST (val), isCompositeType (val); types: a2: string
    local v1 = a1:getFragment(a2)

    if v1 then
        local v2 = typeFromAST(a1:getSchema(), v1.typeCondition)

        if isCompositeType(v2) then
            return v2
        end
    end

    return nil
end

return v1