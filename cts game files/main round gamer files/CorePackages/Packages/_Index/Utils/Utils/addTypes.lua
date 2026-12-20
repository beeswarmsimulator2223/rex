-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.addTypes
-- Decompile time: 3.12 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLSchema = GraphQL.GraphQLSchema
local isNamedType = GraphQL.isNamedType
local isDirective = GraphQL.isDirective
local getObjectTypeFromTypeMap = require(script.Parent.getObjectTypeFromTypeMap).getObjectTypeFromTypeMap
local rewireTypes = (require(script.Parent.rewire)).rewireTypes
local Map = LuauPolyfill.Map

function v1.addTypes(a1, a2)
    -- Line: 61
    -- upvalues: Map (val), Boolean (val), isNamedType (val), isDirective (val), rewireTypes (val), Object (val)
    -- upvalues: GraphQLSchema (val), getObjectTypeFromTypeMap (val)
    local name_2
    local v1 = a1:toConfig()
    local v2 = Map.new()

    for i, j in v1.types do
        v2:set(j.name, j)
    end

    local v3 = {}

    for k, n in v1.directives do
        name_2 = n.name
        v3[tostring(name_2)] = n
    end

    for m, i5 in a2 do
        if Boolean.toJSBoolean(isNamedType(i5)) then
            v2:set(i5.name, i5)
        elseif Boolean.toJSBoolean(isDirective(i5)) then
            v3[i5.name] = i5
        end
    end

    local v4 = rewireTypes(v2, (Object.values(v3)))
    local typeMap = v4.typeMap

    return GraphQLSchema.new(
        Object.assign(
            {},
            v1,
            {
                query = getObjectTypeFromTypeMap(typeMap, a1:getQueryType()),
                mutation = getObjectTypeFromTypeMap(typeMap, a1:getMutationType()),
                subscription = getObjectTypeFromTypeMap(typeMap, a1:getSubscriptionType()),
                types = typeMap:values(),
                directives = v4.directives,
            }
        )
    )
end

return v1