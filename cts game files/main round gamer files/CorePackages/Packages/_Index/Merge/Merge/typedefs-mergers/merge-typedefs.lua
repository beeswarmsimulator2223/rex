-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["merge-typedefs"]
-- Decompile time: 8.09 ms

local visitTypeSources
local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local v1 = {}

require(script.Parent["merge-typedefs_types"])

local mergeGraphQLTypes = nil
local GraphQL = require(Parent.GraphQL)
local parse = GraphQL.parse
local Kind = GraphQL.Kind
local isSchema = GraphQL.isSchema
local isDefinitionNode = GraphQL.isDefinitionNode
local utils = require(script.Parent.utils)
local defaultStringComparator = utils.defaultStringComparator
local isSourceTypes = utils.isSourceTypes
local isStringTypes = utils.isStringTypes
local v2 = require(script.Parent["merge-nodes"])
local mergeGraphQLNodes = v2.mergeGraphQLNodes
local schemaDefSymbol = v2.schemaDefSymbol
local Utils = require(Parent.Utils)
local getDocumentNodeFromSchema = Utils.getDocumentNodeFromSchema
local isDocumentNode = Utils.isDocumentNode
local resetComments = Utils.resetComments
local printWithComments = Utils.printWithComments
local DEFAULT_OPERATION_TYPE_NAME_MAP = (require(script.Parent["schema-def"])).DEFAULT_OPERATION_TYPE_NAME_MAP

function v1.mergeTypeDefs(a1, a2)
    -- Line: 159
    -- upvalues: resetComments (val), Kind (val), mergeGraphQLTypes (ref), Object (val), printWithComments (val)
    resetComments()

    local v1 = {
        kind = Kind.DOCUMENT,
        definitions = mergeGraphQLTypes(
            a1,
            Object.assign(
                {},
                {
                    useSchemaDefinition = true,
                    forceSchemaDefinition = false,
                    throwOnConflict = false,
                    commentDescriptions = false,
                },
                a2
            )
        ),
    }
    local v2 = if not a2 then
        v1
    else
        if not a2.commentDescriptions then v1 else printWithComments(v1)

    resetComments()

    return v2
end

function visitTypeSources(a1, a2, a3, a4)
    -- Line: 188
    -- upvalues: Set (val), Boolean (val), visitTypeSources (val), Array (val), isSchema (val)
    -- upvalues: getDocumentNodeFromSchema (val), isStringTypes (val), isSourceTypes (val), parse (val)
    -- upvalues: isDefinitionNode (val), isDocumentNode (val), Error (val)
    local v1 = if a3 == nil then {} else a3
    local v2 = if a4 == nil then Set.new() else a4
    local toJSBoolean = Boolean.toJSBoolean
    local v3 = if not Boolean.toJSBoolean(a1) then
        a1
    else
        not Boolean.toJSBoolean(v2:has(a1))

    if toJSBoolean(v3) then
        v2:add(a1)

        if typeof(a1) == "function" then
            visitTypeSources(a1(), a2, v1, v2)
            return v1
        end

        if Boolean.toJSBoolean(Array.isArray(a1)) then
            for i, j in a1 do
                visitTypeSources(j, a2, v1, v2)
            end

            return v1
        end

        if Boolean.toJSBoolean(isSchema(a1)) then
            visitTypeSources((getDocumentNodeFromSchema(a1, a2)).definitions, a2, v1, v2)
            return v1
        end

        local toJSBoolean_2 = Boolean.toJSBoolean
        local v4 = isStringTypes(a1)

        if toJSBoolean_2(Boolean.toJSBoolean(v4) and v4 or isSourceTypes(a1)) then
            visitTypeSources((parse(a1, a2)).definitions, a2, v1, v2)
            return v1
        end

        local toJSBoolean_3 = Boolean.toJSBoolean
        v3 = false

        if typeof(a1) == "table" then
            v3 = isDefinitionNode(a1)
        end

        if toJSBoolean_3(v3) then
            table.insert(v1, a1)
            return v1
        end

        if isDocumentNode(a1) then
            visitTypeSources(a1.definitions, a2, v1, v2)
            return v1
        end

        error(Error.new(("typeDefs must contain only strings, documents, schemas, or functions, got %s"):format((tostring((typeof(a1)))))))
    end

    return v1
end

function mergeGraphQLTypes(a1, a2)
    -- Line: 262
    -- upvalues: resetComments (val), visitTypeSources (val), mergeGraphQLNodes (val), Boolean (val)
    -- upvalues: schemaDefSymbol (val), Kind (val), DEFAULT_OPERATION_TYPE_NAME_MAP (val), Array (val)
    -- upvalues: defaultStringComparator (val)
    local v1
    resetComments()

    local v2 = mergeGraphQLNodes(visitTypeSources(a1, a2), a2)

    if a2 and Boolean.toJSBoolean(a2.useSchemaDefinition) then
        local v3

        if not Boolean.toJSBoolean(v2:get(schemaDefSymbol)) then
            v1 = {kind = Kind.SCHEMA_DEFINITION}
            v1.operationTypes = {}
        else
            v1 = v2:get(schemaDefSymbol)

            if not v1 then
                v1 = {kind = Kind.SCHEMA_DEFINITION}
                v1.operationTypes = {}
            end
        end

        local operationTypes = v1.operationTypes

        for i in DEFAULT_OPERATION_TYPE_NAME_MAP do
            if not Boolean.toJSBoolean(
                (Array.find(
                    operationTypes,
                    function(a1) -- Line: 288; upvalues: i (val)
                        return a1.operation == i
                    end
                ))
            ) then
                v3 = v2:get(DEFAULT_OPERATION_TYPE_NAME_MAP[(tostring(i))])

                if v3 ~= nil and v3.name ~= nil then
                    table.insert(
                        operationTypes,
                        {
                            kind = Kind.OPERATION_TYPE_DEFINITION,
                            type = {kind = Kind.NAMED_TYPE, name = v3.name},
                            operation = i,
                        }
                    )
                end
            end
        end

        if typeof(v1) == "table"
            and typeof(v1.operationTypes) == "table"
            and #v1.operationTypes > 0 then
            v2:set(schemaDefSymbol, v1)
        end
    end

    if a2 and Boolean.toJSBoolean(a2.forceSchemaDefinition) then
        if typeof((v2:get(schemaDefSymbol))) ~= "table"
            or typeof((v2:get(schemaDefSymbol)).operationTypes) ~= "table"
            or not (#v2:get(schemaDefSymbol).operationTypes > 0) then
            v2:set(
                schemaDefSymbol,
                {
                    kind = Kind.SCHEMA_DEFINITION,
                    operationTypes = {
                        {
                            operation = "query",
                            kind = Kind.OPERATION_TYPE_DEFINITION,
                            type = {
                                kind = Kind.NAMED_TYPE,
                                name = {value = "Query", kind = Kind.NAME},
                            },
                        },
                    },
                }
            )
        end
    end

    v1 = v2:values()

    if a2 and Boolean.toJSBoolean(a2.sort) then
        local sort = if typeof(a2.sort) ~= "function" then defaultStringComparator else a2.sort
        Array.sort(
            v1,
            function(a1, a2) -- Line: 392; upvalues: sort (val)
                return sort(if typeof(a1.name) ~= "table" then nil else a1.name.value, if typeof(a2.name) ~= "table" then nil else a2.name.value)
            end
        )
    end

    return v1
end

v1.mergeGraphQLTypes = mergeGraphQLTypes

return v1