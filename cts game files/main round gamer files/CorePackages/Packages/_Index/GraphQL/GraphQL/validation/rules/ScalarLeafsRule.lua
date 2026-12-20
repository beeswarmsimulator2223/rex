-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.ScalarLeafsRule
-- Decompile time: 2.22 ms

local Parent = script.Parent.Parent.Parent
local jsutils = Parent.jsutils
local inspect = require(jsutils.inspect).inspect
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local definition = require(Parent.type.definition)
local getNamedType = definition.getNamedType
local isLeafType = definition.isLeafType

return {
    ScalarLeafsRule = function(a1) -- Line: 25; upvalues: isLeafType (val), getNamedType (val), inspect (val), GraphQLError (val)
        return {
            Field = function(a1_2, a2)
                -- Line: 27
                -- upvalues: a1 (val), isLeafType (upval), getNamedType (upval), inspect (upval), GraphQLError (upval)
                local v1 = a1:getType()
                local selectionSet = a2.selectionSet

                if v1 then
                    local v2

                    if not isLeafType(getNamedType(v1)) then
                        if not selectionSet then
                            local value_2 = a2.name.value
                            v2 = inspect(v1)

                            a1:reportError((GraphQLError.new(("Field \"%s\" of type \"%s\" must have a selection of subfields. Did you mean \"%s { ... }\"?"):format(value_2, v2, value_2), a2)))
                        end
                    elseif selectionSet then
                        local value = a2.name.value
                        v2 = inspect(v1)

                        a1:reportError((GraphQLError.new(("Field \"%s\" must not have a selection since type \"%s\" has no subfields."):format(value, v2), selectionSet)))
                    end
                end
            end,
        }
    end,
}