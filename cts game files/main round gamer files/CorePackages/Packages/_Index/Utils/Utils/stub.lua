-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.stub
-- Decompile time: 2.78 ms

local createStub
local Parent = script.Parent.Parent

require(Parent.LuauPolyfill)

local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLObjectType = GraphQL.GraphQLObjectType
local GraphQLInterfaceType = GraphQL.GraphQLInterfaceType
local GraphQLInputObjectType = GraphQL.GraphQLInputObjectType
local GraphQLString = GraphQL.GraphQLString
local GraphQLInt = GraphQL.GraphQLInt
local GraphQLFloat = GraphQL.GraphQLFloat
local GraphQLBoolean = GraphQL.GraphQLBoolean
local GraphQLID = GraphQL.GraphQLID
local Kind = GraphQL.Kind
local GraphQLList = GraphQL.GraphQLList
local GraphQLNonNull = GraphQL.GraphQLNonNull

local function createNamedStub(a1, a2)
    -- Line: 68
    -- upvalues: GraphQLObjectType (val), GraphQLInterfaceType (val), GraphQLInputObjectType (val), GraphQLString (val)
    -- types: a1: string
    return (if a2 ~= "object" then if a2 ~= "interface" then GraphQLInputObjectType else GraphQLInterfaceType else GraphQLObjectType).new({name = a1, fields = {_fake = {type = GraphQLString}}})
end

v1.createNamedStub = createNamedStub

function createStub(a1, a2)
    -- Line: 96
    -- upvalues: Kind (val), GraphQLList (val), createStub (val), GraphQLNonNull (val), createNamedStub (val)
    local kind = a1.kind

    if kind == Kind.LIST_TYPE then
        return GraphQLList.new(createStub(a1.type, a2))
    end

    if kind == Kind.NON_NULL_TYPE then
        return GraphQLNonNull.new(createStub(a1.type, a2))
    end

    if a2 == "output" then
        return createNamedStub(a1.name.value, "object")
    end

    return createNamedStub(a1.name.value, "input")
end

v1.createStub = createStub

function v1.isNamedStub(a1) -- Line: 125
    if a1.getFields ~= nil then
        local v1 = a1:getFields()

        for i, j in v1 do
            return v1[tostring((table.unpack(j)))].name == "_fake"
        end
    end

    return false
end

function v1.getBuiltInForStub(a1)
    -- Line: 149
    -- upvalues: GraphQLInt (val), GraphQLFloat (val), GraphQLString (val), GraphQLBoolean (val), GraphQLID (val)
    local name = a1.name

    if name == GraphQLInt.name then
        return GraphQLInt
    end

    if name == GraphQLFloat.name then
        return GraphQLFloat
    end

    if name == GraphQLString.name then
        return GraphQLString
    end

    if name == GraphQLBoolean.name then
        return GraphQLBoolean
    end

    if name == GraphQLID.name then
        return GraphQLID
    end

    return a1
end

return v1