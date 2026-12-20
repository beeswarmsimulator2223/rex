-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.typeFromAST
-- Decompile time: 1.92 ms

local typeFromAST
local Parent = script.Parent.Parent
local inspect = require(Parent.jsutils.inspect).inspect
local invariant = require(Parent.jsutils.invariant).invariant
local language = Parent.language

require(language.ast)

local Kind = require(Parent.language.kinds).Kind
local definition = require(Parent.type.definition)
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local type = Parent.type

require(type.schema)

function typeFromAST(a1, a2)
    -- Line: 33
    -- upvalues: Kind (val), typeFromAST (val), GraphQLList (val), GraphQLNonNull (val), invariant (val), inspect (val)
    local v1

    if a2.kind == Kind.LIST_TYPE then
        v1 = typeFromAST(a1, a2.type)
        return v1 and GraphQLList.new(v1)
    end

    if a2.kind == Kind.NON_NULL_TYPE then
        v1 = typeFromAST(a1, a2.type)
        return v1 and GraphQLNonNull.new(v1)
    end

    if a2.kind == Kind.NAMED_TYPE then
        return a1:getType(a2.name.value)
    end

    invariant(false, "Unexpected type node: " .. inspect(a2))

    return nil
end

return {typeFromAST = typeFromAST}