-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.KnownTypeNamesRule
-- Decompile time: 9.17 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local jsutils = Parent_2.jsutils
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local didYouMean = require(jsutils.didYouMean).didYouMean
local suggestionList = require(jsutils.suggestionList).suggestionList
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local predicates = require(language.predicates)
local isTypeDefinitionNode = predicates.isTypeDefinitionNode
local isTypeSystemDefinitionNode = predicates.isTypeSystemDefinitionNode
local isTypeSystemExtensionNode = predicates.isTypeSystemExtensionNode
local type = Parent_2.type
local specifiedScalarTypes = (require(type.scalars)).specifiedScalarTypes
local introspectionTypes = (require(type.introspection)).introspectionTypes
local v1 = {}
local u42 = nil
local isStandardTypeName = nil
local isSDLNode = nil

function v1.KnownTypeNamesRule(a1)
    -- Line: 43
    -- upvalues: Map (val), isTypeDefinitionNode (val), Array (val), Object (val), isSDLNode (ref)
    -- upvalues: isStandardTypeName (ref), suggestionList (val), u42 (ref), GraphQLError (val), didYouMean (val)
    local v1 = a1:getSchema()
    local u10 = Map.new()

    if v1 then
        u10 = v1:getTypeMap()
    end

    local u11 = {}

    for i, v in ipairs(a1:getDocument().definitions) do
        if isTypeDefinitionNode(v) then
            u11[v.name.value] = true
        end
    end

    local u40 = Array.concat(u10:keys(), Object.keys(u11))

    return {
        NamedType = function(a1_2, a2, a3, a4, a5, a6)
            -- Line: 65
            -- upvalues: u10 (ref), u11 (val), isSDLNode (upval), isStandardTypeName (upval), suggestionList (upval)
            -- upvalues: Array (upval), u42 (upval), u40 (val), a1 (val), GraphQLError (upval), didYouMean (upval)
            local value = a2.name.value

            if not u10:get(value) and not u11[value] then
                local v1 = a6[3] or a4
                local v2 = false

                if v1 ~= nil then
                    v2 = isSDLNode(v1)
                end

                if v2 and isStandardTypeName(value) then
                    return
                end

                local v3 = suggestionList(value, v2 and Array.concat(u42, u40) or u40)
                a1:reportError((GraphQLError.new((("Unknown type \"%s\"."):format(value)) .. didYouMean(v3), a2)))
            end
        end,
    }
end

u42 = (Array.map(
    Array.concat(specifiedScalarTypes, introspectionTypes),
    function(a1) -- Line: 93
        return a1.name
    end
))

function isStandardTypeName(a1) -- Line: 98; upvalues: Array (val), u42 (ref); types: a1: string
    return Array.indexOf(u42, a1) ~= -1
end

function isSDLNode(a1)
    -- Line: 102
    -- upvalues: Array (val), isTypeSystemDefinitionNode (val), isTypeSystemExtensionNode (val)
    return not Array.isArray(a1)
        and (isTypeSystemDefinitionNode(a1) or isTypeSystemExtensionNode(a1))
end

return v1