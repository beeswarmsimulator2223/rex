-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.directives
-- Decompile time: 6.52 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local coerceToMap = LuauPolyfill.coerceToMap

require(Parent_2.jsutils.ObjMap)
require(script.Parent.Parent.jsutils.ObjMap)

local inspect = require(script.Parent.Parent.jsutils.inspect).inspect
local toObjMap = require(script.Parent.Parent.jsutils.toObjMap).toObjMap
local devAssert = require(script.Parent.Parent.jsutils.devAssert).devAssert
local instanceOf = require(script.Parent.Parent.jsutils.instanceOf)
local isObjectLike = require(script.Parent.Parent.jsutils.isObjectLike).isObjectLike

require(script.Parent.Parent.language.ast)

local DirectiveLocation = require(script.Parent.Parent.language.directiveLocation).DirectiveLocation
local definition = require(script.Parent.definition)
local scalars = require(script.Parent.scalars)
local GraphQLString = scalars.GraphQLString
local GraphQLBoolean = scalars.GraphQLBoolean
local argsToArgsConfig = definition.argsToArgsConfig
local GraphQLNonNull = definition.GraphQLNonNull
local u91 = nil

function isDirective(a1) -- Line: 53; upvalues: instanceOf (val), u91 (ref)
    return instanceOf(a1, u91)
end

function assertDirective(a1) -- Line: 57; upvalues: Error (val), inspect (val)
    if not isDirective(a1) then
        error(Error.new(("Expected %s to be a GraphQL directive."):format((inspect(a1)))))
    end

    return a1
end

u91 = {}
u91.__index = u91

function u91.new(a1)
    -- Line: 87
    -- upvalues: toObjMap (val), devAssert (val), Array (val), isObjectLike (val), instanceOf (val), Map (val)
    -- upvalues: coerceToMap (val), u91 (ref)
    -- types: a1: table
    local v1
    local v2 = {name = a1.name, description = a1.description, locations = a1.locations}
    v2.isRepeatable = not not a1.isRepeatable
    local extensions = a1.extensions and toObjMap(a1.extensions)
    v2.extensions = extensions
    v2.astNode = a1.astNode

    devAssert(a1.name, "Directive must be named.")
    devAssert(Array.isArray(a1.locations), ("@%s locations must be an Array."):format(a1.name))

    local args = if not a1.args then {} else a1.args

    if not isObjectLike(args) then
        v1 = instanceOf(args, Map)
    else
        local v3 = Array.isArray(args) and next(args) ~= nil
        v1 = not v3 or instanceOf(args, Map)
    end

    devAssert(v1, ("@%s args must be an object with argument names as keys."):format(a1.name))

    v2.args = Array.map(
        coerceToMap(args):entries(),
        function(a1) -- Line: 112; upvalues: toObjMap (upval)
            local v1 = a1[1]
            local v2 = a1[2]
            local v3 = {
                name = v1,
                description = v2.description,
                type = v2.type,
                defaultValue = v2.defaultValue,
                deprecationReason = v2.deprecationReason,
            }
            local extensions = v2.extensions and toObjMap(v2.extensions)
            v3.extensions = extensions
            v3.astNode = v2.astNode

            return v3
        end
    )

    return (setmetatable(v2, u91))
end

function u91.toConfig(a1) -- Line: 129; upvalues: argsToArgsConfig (val)
    return {
        name = a1.name,
        description = a1.description,
        locations = a1.locations,
        args = argsToArgsConfig(a1.args),
        isRepeatable = a1.isRepeatable,
        extensions = a1.extensions,
        astNode = a1.astNode,
    }
end

function u91.__tostring(a1) -- Line: 141
    return a1:toString()
end

function u91:toString() -- Line: 145
    return "@" .. self.name
end

function u91.toJSON(a1) -- Line: 149
    return a1:toString()
end

local v1 = u91.new({
    name = "include",
    description = "Directs the executor to include this field or fragment only when the `if` argument is true.",
    locations = {
        DirectiveLocation.FIELD,
        DirectiveLocation.FRAGMENT_SPREAD,
        DirectiveLocation.INLINE_FRAGMENT,
    },
    args = Map.new({
        {
            "if",
            {description = "Included when true.", type = GraphQLNonNull.new(GraphQLBoolean)},
        },
    }),
})
local v2 = u91.new({
    name = "skip",
    description = "Directs the executor to skip this field or fragment when the `if` argument is true.",
    locations = {
        DirectiveLocation.FIELD,
        DirectiveLocation.FRAGMENT_SPREAD,
        DirectiveLocation.INLINE_FRAGMENT,
    },
    args = Map.new({{"if", {description = "Skipped when true.", type = GraphQLNonNull.new(GraphQLBoolean)}}}),
})
local v3 = u91.new({
    name = "deprecated",
    description = "Marks an element of a GraphQL schema as no longer supported.",
    locations = {
        DirectiveLocation.FIELD_DEFINITION,
        DirectiveLocation.ARGUMENT_DEFINITION,
        DirectiveLocation.INPUT_FIELD_DEFINITION,
        DirectiveLocation.ENUM_VALUE,
    },
    args = Map.new({
        {
            "reason",
            {
                description = "Explains why this element was deprecated, usually also including a suggestion for how to access supported similar data. Formatted using the Markdown syntax, as specified by [CommonMark](https://commonmark.org/).",
                defaultValue = "No longer supported",
                type = GraphQLString,
            },
        },
    }),
})
local v4 = u91.new({
    name = "specifiedBy",
    description = "Exposes a URL that specifies the behaviour of this scalar.",
    locations = {DirectiveLocation.SCALAR},
    args = Map.new({
        {
            "url",
            {
                description = "The URL that specifies the behaviour of this scalar.",
                type = GraphQLNonNull.new(GraphQLString),
            },
        },
    }),
})
local u166 = Object.freeze({v1, v2, v3, v4})

return {
    DEFAULT_DEPRECATION_REASON = "No longer supported",
    isDirective = isDirective,
    assertDirective = assertDirective,
    GraphQLDirective = u91,
    GraphQLIncludeDirective = v1,
    GraphQLSkipDirective = v2,
    GraphQLDeprecatedDirective = v3,
    GraphQLSpecifiedByDirective = v4,
    specifiedDirectives = u166,
    isSpecifiedDirective = function(a1) -- Line: 277; upvalues: Array (val), u166 (val); types: a1: table
        return Array.some(
            u166,
            function(a1_2) -- Line: 278; upvalues: a1 (val)
                return a1_2.name == a1.name
            end
        )
    end,
}