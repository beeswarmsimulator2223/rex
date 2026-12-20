-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["schema-def"]
-- Decompile time: 3.96 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind
local mergeDirectives = require(script.Parent.directives).mergeDirectives

require(script.Parent["merge-typedefs_types"])

local u26 = {query = "Query", mutation = "Mutation", subscription = "Subscription"}
v1.DEFAULT_OPERATION_TYPE_NAME_MAP = u26

local function mergeOperationTypes(a1, a2) -- Line: 37; upvalues: u26 (val), Array (val), Boolean (val)
    local v1, v2
    local v3 = if a1 == nil then {} else a1
    local v4 = if a2 == nil then {} else a2
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in u26, v6, v7 do
        v1 = Array.find(
            v3,
            function(a1) -- Line: 50; upvalues: j (val)
                return a1.operation == j
            end
        )
        v2 = Boolean.toJSBoolean(v1) and v1
            or Array.find(
                v4,
                function(a1) -- Line: 54; upvalues: j (val)
                    return a1.operation == j
                end
            )

        if v2 then
            table.insert(v5, v2)
        end
    end

    return v5
end

function v1.mergeSchemaDefs(a1, a2, a3)
    -- Line: 66
    -- upvalues: Boolean (val), Kind (val), mergeDirectives (val), mergeOperationTypes (val), Object (val)
    if not Boolean.toJSBoolean(a2) then
        if a3 and Boolean.toJSBoolean(a3.convertExtensions) then
            return (Object.assign(
                {},
                a1,
                {kind = Kind.SCHEMA_DEFINITION}
            ))
        end

        return a1
    end

    local v1 = {}
    local SCHEMA_EXTENSION = if a1.kind == Kind.SCHEMA_DEFINITION then
        Kind.SCHEMA_DEFINITION
    else
        if a2.kind ~= Kind.SCHEMA_DEFINITION then
            Kind.SCHEMA_EXTENSION
        else
            Kind.SCHEMA_DEFINITION
    v1.kind = SCHEMA_EXTENSION
    local description = Boolean.toJSBoolean(a1.description) and a1.description
        or a2.description
    v1.description = description
    v1.directives = mergeDirectives(a1.directives, a2.directives, a3)
    v1.operationTypes = mergeOperationTypes(a1.operationTypes, a2.operationTypes)

    return v1
end

return v1