-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.buildASTSchema
-- Decompile time: 3.89 ms

local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local devAssert = (require(script.Parent.Parent.jsutils.devAssert)).devAssert

require(script.Parent.Parent.language.source)
require(script.Parent.Parent.language.ast)

local parser = require(script.Parent.Parent.language.parser)
local Kind = (require(script.Parent.Parent.language.kinds)).Kind
local parse = parser.parse
local assertValidSDL = require(script.Parent.Parent.validation.validate).assertValidSDL
local GraphQLSchema = (require(script.Parent.Parent.type.schema)).GraphQLSchema
local specifiedDirectives = (require(script.Parent.Parent.type.directives)).specifiedDirectives
local extendSchemaImpl = (require(script.Parent.extendSchema)).extendSchemaImpl

local function u76(a1, a2)
    -- Line: 44
    -- upvalues: devAssert (val), Kind (val), assertValidSDL (val), extendSchemaImpl (val), specifiedDirectives (val)
    -- upvalues: Array (val), GraphQLSchema (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1.kind == Kind.DOCUMENT
    end

    devAssert(v1, "Must provide valid Document AST.")

    if a2 ~= nil and not a2.assumeValid and not a2.assumeValidSDL then
        assertValidSDL(a1)
    end

    v1 = extendSchemaImpl(
        {assumeValid = false, types = {}, directives = {}, extensionASTNodes = {}},
        a1,
        a2
    )

    if v1.astNode == nil then
        for i, v in ipairs(v1.types) do
            if v.name == "Query" then
                v1.query = v
            elseif v.name == "Mutation" then
                v1.mutation = v
            elseif v.name == "Subscription" then
                v1.subscription = v
            end
        end
    end

    local directives = v1.directives

    for i2, i3 in ipairs(specifiedDirectives) do
        if Array.every(
            directives,
            function(a1) -- Line: 86; upvalues: i3 (val)
                local v1

                if a1.name ~= i3.name then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end
        ) then
            table.insert(directives, i3)
        end
    end

    return GraphQLSchema.new(v1)
end

return {
    buildASTSchema = u76,
    buildSchema = function(a1, a2) -- Line: 97; upvalues: parse (val), u76 (val)
        return u76(
            parse(
                a1,
                {
                    noLocation = if not a2 then nil else a2.noLocation,
                    experimentalFragmentVariables = if not a2 then nil else a2.experimentalFragmentVariables,
                }
            ),
            {
                assumeValidSDL = if not a2 then nil else a2.assumeValidSDL,
                assumeValid = if not a2 then nil else a2.assumeValid,
            }
        )
    end,
    parse = parse,
}