-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.fixSchemaAst
-- Decompile time: 1.64 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local buildASTSchema = (require(Parent.GraphQL)).buildASTSchema

require(script.Parent.types)

local getDocumentNodeFromSchema = require(script.Parent["print-schema-with-directives"]).getDocumentNodeFromSchema

local function buildFixedSchema(a1, a2)
    -- Line: 24
    -- upvalues: getDocumentNodeFromSchema (val), buildASTSchema (val), Object (val), Boolean (val)
    return buildASTSchema(
        getDocumentNodeFromSchema(a1),
        Object.assign(
            {},
            Boolean.toJSBoolean(a2) and a2 or {}
        )
    )
end

function v1.fixSchemaAst(a1, a2) -- Line: 28; upvalues: Boolean (val), buildFixedSchema (val)
    local v1 = nil

    if not Boolean.toJSBoolean(a1.astNode)
        or not Boolean.toJSBoolean(a1.extensionASTNodes) then
        v1 = buildFixedSchema(a1, a2)
    end

    if not Boolean.toJSBoolean(a1.astNode)
        and v1
        and Boolean.toJSBoolean(v1.astNode) then
        a1.astNode = v1.astNode
    end

    if not Boolean.toJSBoolean(a1.extensionASTNodes)
        and v1
        and Boolean.toJSBoolean(v1.astNode) then
        a1.extensionASTNodes = v1.extensionASTNodes
    end

    return a1
end

return v1