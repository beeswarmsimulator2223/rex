-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.ProvidedRequiredArgumentsRule
-- Decompile time: 6.39 ms

local Parent_2 = script.Parent.Parent.Parent
local jsutils = Parent_2.jsutils
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local inspect = require(jsutils.inspect).inspect
local keyMap = require(jsutils.keyMap).keyMap
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local Kind = require(language.kinds).Kind
local print = require(language.printer).print
local definition = require(Parent_2.type.definition)
local isType = definition.isType
local isRequiredArgument = definition.isRequiredArgument
local specifiedDirectives = (require(Parent_2.type.directives)).specifiedDirectives
local u44 = {}

function u44.ProvidedRequiredArgumentsRule(a1)
    -- Line: 36
    -- upvalues: Object (val), u44 (val), keyMap (val), isRequiredArgument (val), inspect (val), GraphQLError (val)
    return Object.assign(
        {},
        u44.ProvidedRequiredArgumentsOnDirectivesRule(a1),
        {
            Field = {
                leave = function(a1_2, a2)
                    -- Line: 40
                    -- upvalues: a1 (val), keyMap (upval), isRequiredArgument (upval), inspect (upval)
                    -- upvalues: GraphQLError (upval)
                    local v1
                    local v2 = a1:getFieldDef()

                    if not v2 then
                        return false
                    end

                    local arguments = a2.arguments or {}
                    local v3 = keyMap(
                        arguments,
                        function(a1) -- Line: 48
                            return a1.name.value
                        end
                    )

                    for i, v in ipairs(v2.args) do
                        if not v3[v.name] and isRequiredArgument(v) then
                            v1 = inspect(v.type)
                            a1:reportError((GraphQLError.new(("Field \"%s\" argument \"%s\" of type \"%s\" is required, but it was not provided."):format(v2.name, v.name, v1), a2)))
                        end
                    end
                end,
            },
        }
    )
end

function u44.ProvidedRequiredArgumentsOnDirectivesRule(a1)
    -- Line: 74
    -- upvalues: specifiedDirectives (val), keyMap (val), Array (val), isRequiredArgument (val), Kind (val)
    -- upvalues: Object (val), isType (val), inspect (val), print (val), GraphQLError (val)
    local arguments
    local u62 = {}
    local v1 = a1:getSchema()
    local v2 = specifiedDirectives

    if v1 then
        v2 = v1:getDirectives()
    end

    for i, v in ipairs(v2) do
        u62[v.name] = (keyMap(
            Array.filter(v.args, isRequiredArgument),
            function(a1) -- Line: 85
                return a1.name
            end
        ))
    end

    for i2, i3 in ipairs((a1:getDocument()).definitions) do
        if i3.kind == Kind.DIRECTIVE_DEFINITION then
            arguments = i3.arguments or {}
            u62[i3.name.value] = (keyMap(
                Array.filter(arguments, isRequiredArgumentNode),
                function(a1) -- Line: 99
                    return a1.name.value
                end
            ))
        end
    end

    return {
        Directive = {
            leave = function(a1_2, a2)
                -- Line: 109
                -- upvalues: u62 (val), keyMap (upval), Object (upval), isType (upval), inspect (upval), print (upval)
                -- upvalues: a1 (val), GraphQLError (upval)
                local value = a2.name.value
                local v1 = u62[value]

                if v1 then
                    local type, v2
                    local arguments = a2.arguments or {}
                    local v3 = keyMap(
                        arguments,
                        function(a1) -- Line: 116
                            return a1.name.value
                        end
                    )

                    for i, v in ipairs(Object.keys(v1)) do
                        if not v3[v] then
                            type = v1[v].type
                            v2 = isType(type) and inspect(type) or print(type)

                            a1:reportError((GraphQLError.new(("Directive \"@%s\" argument \"%s\" of type \"%s\" is required, but it was not provided."):format(value, v, v2), a2)))
                        end
                    end
                end
            end,
        },
    }
end

function isRequiredArgumentNode(a1) -- Line: 141; upvalues: Kind (val)
    local v1 = false

    if a1.type.kind == Kind.NON_NULL_TYPE then
        v1 = a1.defaultValue == nil
    end

    return v1
end

return u44