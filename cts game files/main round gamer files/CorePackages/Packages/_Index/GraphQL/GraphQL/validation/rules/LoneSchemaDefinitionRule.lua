-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.LoneSchemaDefinitionRule
-- Decompile time: 1.83 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local isNillish_2 = require(Parent.luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish

return {
    LoneSchemaDefinitionRule = function(a1) -- Line: 24; upvalues: isNillish (val), isNotNillish (val), GraphQLError (val)
        local v1 = a1:getSchema()
        local astNode = nil

        if v1 then
            astNode = v1.astNode

            if isNillish(astNode) then
                astNode = v1:getQueryType()
            end

            if isNillish(astNode) then
                astNode = v1:getMutationType()
            end

            if isNillish(astNode) then
                astNode = v1:getSubscriptionType()
            end
        end

        local u31 = 0

        return {
            SchemaDefinition = function(a1_2, a2)
                -- Line: 42
                -- upvalues: isNotNillish (upval), astNode (ref), a1 (val), GraphQLError (upval), u31 (ref)
                if isNotNillish(astNode) then
                    a1:reportError((GraphQLError.new("Cannot define a new schema within a schema extension.", a2)))
                    return
                end

                if u31 > 0 then
                    a1:reportError((GraphQLError.new("Must provide only one schema definition.", a2)))
                end

                u31 = u31 + 1
            end,
        }
    end,
}