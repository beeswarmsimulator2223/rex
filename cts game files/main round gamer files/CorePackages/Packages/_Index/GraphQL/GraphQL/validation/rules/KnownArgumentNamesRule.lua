-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.KnownArgumentNamesRule
-- Decompile time: 5.10 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local jsutils = Parent_2.jsutils
local didYouMean = require(jsutils.didYouMean).didYouMean
local suggestionList = require(jsutils.suggestionList).suggestionList
local Kind = require(language.kinds).Kind
local specifiedDirectives = (require(Parent_2.type.directives)).specifiedDirectives
local u34 = {}

function u34.KnownArgumentNamesRule(a1)
    -- Line: 31
    -- upvalues: Object (val), u34 (val), Array (val), suggestionList (val), GraphQLError (val), didYouMean (val)
    return Object.assign(
        {},
        u34.KnownArgumentNamesOnDirectivesRule(a1),
        {
            Argument = function(a1_2, a2)
                -- Line: 33
                -- upvalues: a1 (val), Array (upval), suggestionList (upval), GraphQLError (upval), didYouMean (upval)
                local v1 = a1:getArgument()
                local v2 = a1:getFieldDef()
                local v3 = a1:getParentType()

                if not v1 and v2 and v3 then
                    local value = a2.name.value
                    local v4 = Array.map(
                        v2.args,
                        function(a1) -- Line: 40
                            return a1.name
                        end
                    )
                    local v5 = suggestionList(value, v4)

                    a1:reportError((GraphQLError.new((("Unknown argument \"%s\" on field \"%s.%s\"."):format(value, v3.name, v2.name)) .. didYouMean(v5), a2)))
                end
            end,
        }
    )
end

function u34.KnownArgumentNamesOnDirectivesRule(a1)
    -- Line: 62
    -- upvalues: specifiedDirectives (val), Array (val), Kind (val), suggestionList (val), GraphQLError (val)
    -- upvalues: didYouMean (val)
    local arguments
    local u58 = {}
    local v1 = a1:getSchema()
    local v2 = specifiedDirectives

    if v1 then
        v2 = v1:getDirectives()
    end

    for i, v in ipairs(v2) do
        u58[v.name] = (Array.map(
            v.args,
            function(a1) -- Line: 71
                return a1.name
            end
        ))
    end

    for i2, i3 in ipairs((a1:getDocument()).definitions) do
        if i3.kind == Kind.DIRECTIVE_DEFINITION then
            arguments = i3.arguments or {}
            u58[i3.name.value] = (Array.map(
                arguments,
                function(a1) -- Line: 82
                    return a1.name.value
                end
            ))
        end
    end

    return {
        Directive = function(a1_2, a2)
            -- Line: 89
            -- upvalues: u58 (val), Array (upval), suggestionList (upval), a1 (val), GraphQLError (upval)
            -- upvalues: didYouMean (upval)
            local value = a2.name.value
            local v1 = u58[value]

            if a2.arguments and v1 then
                local v2, value_2

                for i, v in ipairs(a2.arguments) do
                    value_2 = v.name.value

                    if Array.indexOf(v1, value_2) == -1 then
                        v2 = suggestionList(value_2, v1)
                        a1:reportError((GraphQLError.new((("Unknown argument \"%s\" on directive \"@%s\"."):format(value_2, value)) .. didYouMean(v2), v)))
                    end
                end
            end

            return false
        end,
    }
end

return u34