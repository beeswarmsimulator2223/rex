-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.custom.NoDeprecatedCustomRule
-- Decompile time: 4.30 ms

local Parent = script.Parent.Parent.Parent.Parent
local invariant = require(Parent.jsutils.invariant).invariant
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local definition = require(Parent.type.definition)
local getNamedType = definition.getNamedType
local isInputObjectType = definition.isInputObjectType

return {
    NoDeprecatedCustomRule = function(a1)
        -- Line: 28
        -- upvalues: invariant (val), GraphQLError (val), getNamedType (val), isInputObjectType (val)
        return {
            Field = function(a1_2, a2) -- Line: 30; upvalues: a1 (val), invariant (upval), GraphQLError (upval)
                local v1 = a1:getFieldDef()
                local deprecationReason = v1 and v1.deprecationReason

                if v1 and deprecationReason ~= nil then
                    local v2 = a1:getParentType()
                    invariant(v2 ~= nil)
                    a1:reportError((GraphQLError.new(("The field %s.%s is deprecated. %s"):format(v2.name, v1.name, deprecationReason), a2)))
                end
            end,
            Argument = function(a1_2, a2) -- Line: 48; upvalues: a1 (val), GraphQLError (upval), invariant (upval)
                local v1 = a1:getArgument()
                local deprecationReason = v1 and v1.deprecationReason

                if v1 and deprecationReason ~= nil then
                    local v2 = a1:getDirective()

                    if v2 ~= nil then
                        a1:reportError((GraphQLError.new(("Directive \"@%s\" argument \"%s\" is deprecated. %s"):format(v2.name, v1.name, deprecationReason), a2)))
                        return
                    end

                    local v3 = a1:getParentType()
                    local v4 = a1:getFieldDef()
                    local v5 = invariant
                    local v6 = false

                    if v3 ~= nil then
                        v6 = v4 ~= nil
                    end

                    v5(v6)
                    a1:reportError((GraphQLError.new(("Field \"%s.%s\" argument \"%s\" is deprecated. %s"):format(v3.name, v4.name, v1.name, deprecationReason), a2)))
                end
            end,
            ObjectField = function(a1_2, a2)
                -- Line: 82
                -- upvalues: getNamedType (upval), a1 (val), isInputObjectType (upval), GraphQLError (upval)
                local v1 = getNamedType(a1:getParentInputType())

                if isInputObjectType(v1) then
                    local v2 = (v1:getFields()):get(a2.name.value)
                    local deprecationReason = v2 and v2.deprecationReason

                    if deprecationReason ~= nil then
                        a1:reportError((GraphQLError.new(("The input field %s.%s is deprecated. %s"):format(v1.name, v2.name, deprecationReason), a2)))
                    end
                end
            end,
            EnumValue = function(a1_2, a2)
                -- Line: 103
                -- upvalues: a1 (val), getNamedType (upval), invariant (upval), GraphQLError (upval)
                local v1 = a1:getEnumValue()
                local deprecationReason = v1 and v1.deprecationReason

                if v1 and deprecationReason ~= nil then
                    local v2 = getNamedType(a1:getInputType())
                    invariant(v2 ~= nil)
                    a1:reportError((GraphQLError.new(("The enum value \"%s.%s\" is deprecated. %s"):format(v2.name, v1.name, deprecationReason), a2)))
                end
            end,
        }
    end,
}