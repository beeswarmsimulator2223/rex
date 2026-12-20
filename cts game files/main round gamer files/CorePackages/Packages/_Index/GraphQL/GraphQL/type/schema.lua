-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.schema
-- Decompile time: 11.10 ms

local Parent_2 = script.Parent.Parent
local luaUtils = Parent_2.luaUtils
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local isNillish_2 = require(luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish

require(luaUtils.null)

local jsutils = Parent_2.jsutils
local inspect = require(jsutils.inspect).inspect
local toObjMap = require(jsutils.toObjMap).toObjMap
local devAssert = require(jsutils.devAssert).devAssert
local instanceOf = require(jsutils.instanceOf)
local isObjectLike = require(jsutils.isObjectLike).isObjectLike
local __Schema = (require(script.Parent.introspection)).__Schema

require(Parent_2.language.ast)
require(Parent_2.error.GraphQLError)

local directives = require(script.Parent.directives)
local isDirective = directives.isDirective
local specifiedDirectives = directives.specifiedDirectives

require(jsutils.ObjMap)

local definition = require(script.Parent.definition)
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isInputObjectType = definition.isInputObjectType
local getNamedType = definition.getNamedType
local u74 = nil
local collectReferencedTypes = nil
u74 = {}
u74.__index = u74

function u74.new(a1)
    -- Line: 200
    -- upvalues: u74 (ref), devAssert (val), isObjectLike (val), Array (val), inspect (val), toObjMap (val)
    -- upvalues: specifiedDirectives (val), Set (val), collectReferencedTypes (ref), isNotNillish (val)
    -- upvalues: isDirective (val), __Schema (val), Map (val), isNillish (val), Error (val), isInterfaceType (val)
    -- upvalues: isObjectType (val)
    local name, v1
    local v2 = u74
    local v3 = setmetatable(
        {},
        v2
    )
    v3.__validationErrors = nil

    if a1.assumeValid == true then
        v3.__validationErrors = {}
    end

    devAssert(isObjectLike(a1), "Must provide configuration object.")
    devAssert(not a1.types or Array.isArray(a1.types), ("\"types\" must be Array if provided but got: %s."):format((inspect(a1.types))))
    devAssert(not a1.directives or Array.isArray(a1.directives), "\"directives\" must be Array if provided but got: " .. ("%s."):format((inspect(a1.directives))))

    v3.description = a1.description
    v3.extensions = if not a1.extensions then nil else toObjMap(a1.extensions)
    v3.astNode = a1.astNode
    v3.extensionASTNodes = a1.extensionASTNodes
    v3._queryType = a1.query
    v3._mutationType = a1.mutation
    v3._subscriptionType = a1.subscription
    local directives_2 = a1.directives or specifiedDirectives
    v3._directives = directives_2
    local v4 = Set.new()
    local _ipairs = ipairs
    local types_2 = a1.types or {}

    for i, v in _ipairs(types_2) do
        v4:add(v)
    end

    if a1.types ~= nil then
        for i2, i3 in ipairs(a1.types) do
            v4:delete(i3)
            collectReferencedTypes(i3, v4)
        end
    end

    if isNotNillish(v3._queryType) then
        collectReferencedTypes(v3._queryType, v4)
    end

    if isNotNillish(v3._mutationType) then
        collectReferencedTypes(v3._mutationType, v4)
    end

    if isNotNillish(v3._subscriptionType) then
        collectReferencedTypes(v3._subscriptionType, v4)
    end

    for i4, j in ipairs(v3._directives) do
        if isDirective(j) then
            for i5, k in ipairs(j.args) do
                collectReferencedTypes(k.type, v4)
            end
        end
    end

    collectReferencedTypes(__Schema, v4)

    v3._typeMap = Map.new()
    v3._subTypeMap = Map.new()
    v3._implementationsMap = Map.new()
    local v5 = nil
    local v6 = nil

    for n, m in v4, v5, v6 do
        if not isNillish(m) then
            name = if typeof(m) ~= "table" then tostring(m) else m.name
            devAssert(name and name ~= "", "One of the provided types for building the Schema is missing a name.")

            if v3._typeMap:has(name) then
                error(Error.new(("Schema must contain uniquely named types but contains multiple types named \"%s\"."):format(name)))
            end

            v3._typeMap:set(name, m)

            if isInterfaceType(m) then
                for i7, i62 in ipairs(m:getInterfaces()) do
                    if isInterfaceType(i62) then
                        v1 = v3._implementationsMap:get(i62.name)

                        if v1 == nil then
                            v3._implementationsMap:set(
                                i62.name,
                                {objects = {}, interfaces = {}}
                            )
                        end

                        table.insert(v1.interfaces, m)
                    end
                end
            elseif isObjectType(m) then
                for i6, i52 in ipairs(m:getInterfaces()) do
                    if isInterfaceType(i52) then
                        v1 = v3._implementationsMap:get(i52.name)

                        if v1 == nil then
                            v3._implementationsMap:set(
                                i52.name,
                                {objects = {}, interfaces = {}}
                            )
                        end

                        table.insert(v1.objects, m)
                    end
                end
            end
        end
    end

    return v3
end

function u74:getQueryType() -- Line: 349
    return self._queryType
end

function u74:getMutationType() -- Line: 353
    return self._mutationType
end

function u74:getSubscriptionType() -- Line: 357
    return self._subscriptionType
end

function u74:getTypeMap() -- Line: 361
    return self._typeMap
end

function u74.getType(a1, a2) -- Line: 365; types: a1: table, a2: string
    return a1:getTypeMap()[a2]
end

function u74.getPossibleTypes(a1, a2) -- Line: 369; upvalues: isUnionType (val)
    if isUnionType(a2) then
        return a2:getTypes()
    end

    return a1:getImplementations(a2).objects
end

function u74:getImplementations(a2) -- Line: 378
    return self._implementationsMap:get(a2.name) or {objects = {}, interfaces = {}}
end

function u74.isSubType(a1, a2, a3) -- Line: 388; upvalues: isUnionType (val)
    local v1 = a1._subTypeMap[a2.name]

    if v1 == nil then
        v1 = {}

        if not isUnionType(a2) then
            local v2 = a1:getImplementations(a2)

            for i, v in ipairs(v2.objects) do
                v1[v.name] = true
            end

            for i2, i3 in ipairs(v2.interfaces) do
                v1[i3.name] = true
            end
        else
            for i4, j in ipairs(a2:getTypes()) do
                v1[j.name] = true
            end
        end

        a1._subTypeMap:set(a2.name, v1)
    end

    return v1[a3.name] ~= nil
end

function u74:getDirectives() -- Line: 417
    return self._directives
end

function u74.getDirective(a1, a2) -- Line: 421; upvalues: Array (val)
    return Array.find(
        a1:getDirectives(),
        function(a1) -- Line: 422; upvalues: a2 (val)
            return a1.name == a2
        end
    )
end

function u74.toConfig(a1) -- Line: 427; upvalues: Array (val)
    local v1 = {
        description = a1.description,
        query = a1:getQueryType(),
        mutation = a1:getMutationType(),
        subscription = a1:getSubscriptionType(),
        types = a1:getTypeMap():values(),
        directives = Array.slice(a1:getDirectives()),
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
    local extensionASTNodes = a1.extensionASTNodes or {}
    v1.extensionASTNodes = extensionASTNodes
    v1.assumeValid = a1.__validationErrors ~= nil

    return v1
end

function u74.__tostring(a1) -- Line: 443
    return "GraphQLSchema"
end

function collectReferencedTypes(a1, a2)
    -- Line: 485
    -- upvalues: getNamedType (val), isUnionType (val), collectReferencedTypes (ref), isObjectType (val)
    -- upvalues: isInterfaceType (val), isInputObjectType (val)
    local v1 = getNamedType(a1)

    if a2:has(v1) then
        return a2
    end

    a2:add(v1)

    if isUnionType(v1) then
        for i6, n in ipairs(v1:getTypes()) do
            collectReferencedTypes(n, a2)
        end

        return a2
    end

    if not isObjectType(v1) and not isInterfaceType(v1) then
        if isInputObjectType(v1) then
            for i, v in ipairs(v1:getFields():values()) do
                collectReferencedTypes(v.type, a2)
            end
        end

        return a2
    end

    for i2, i3 in ipairs(v1:getInterfaces()) do
        collectReferencedTypes(i3, a2)
    end

    for i4, j in ipairs(v1:getFields():values()) do
        collectReferencedTypes(j.type, a2)

        for i5, k in ipairs(j.args) do
            collectReferencedTypes(k.type, a2)
        end
    end

    return a2
end

return {
    isSchema = function(a1) -- Line: 74; upvalues: instanceOf (val), u74 (ref)
        return instanceOf(a1, u74)
    end,
    assertSchema = function(a1) -- Line: 78; upvalues: instanceOf (val), u74 (ref), Error (val), inspect (val)
        if not instanceOf(a1, u74) then
            error(Error.new(("Expected %s to be a GraphQL schema."):format((inspect(a1)))))
        end

        return a1
    end,
    GraphQLSchema = u74,
}