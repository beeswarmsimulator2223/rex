-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.KnownDirectivesRule
-- Decompile time: 5.79 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = require(Parent.LuauPolyfill).Array
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local jsutils = Parent_2.jsutils
local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local Kind = require(language.kinds).Kind
local DirectiveLocation = require(language.directiveLocation).DirectiveLocation
local specifiedDirectives = require(Parent_2.type.directives).specifiedDirectives
local v1 = {}
local getDirectiveLocationForASTPath = nil
local getDirectiveLocationForOperation = nil

function v1.KnownDirectivesRule(a1)
    -- Line: 35
    -- upvalues: specifiedDirectives (val), Kind (val), Array (val), GraphQLError (val)
    -- upvalues: getDirectiveLocationForASTPath (ref)
    local u1 = {}
    local v1 = a1:getSchema()
    local v2 = specifiedDirectives

    if v1 then
        v2 = v1:getDirectives()
    end

    for i, v in ipairs(v2) do
        u1[v.name] = v.locations
    end

    for i2, i3 in ipairs((a1:getDocument()).definitions) do
        if i3.kind == Kind.DIRECTIVE_DEFINITION then
            u1[i3.name.value] = (Array.map(
                i3.locations,
                function(a1) -- Line: 50
                    return a1.value
                end
            ))
        end
    end

    return {
        Directive = function(a1_2, a2, a3, a4, a5, a6)
            -- Line: 57
            -- upvalues: u1 (val), a1 (val), GraphQLError (upval), getDirectiveLocationForASTPath (upval), Array (upval)
            local value = a2.name.value
            local v1 = u1[value]

            if not v1 then
                a1:reportError((GraphQLError.new(("Unknown directive \"@%s\"."):format(value), a2)))
                return
            end

            local v2 = getDirectiveLocationForASTPath(a6)

            if v2 and Array.indexOf(v1, v2) == -1 then
                a1:reportError((GraphQLError.new(("Directive \"@%s\" may not be used on %s."):format(value, v2), a2)))
            end
        end,
    }
end

function getDirectiveLocationForASTPath(a1)
    -- Line: 83
    -- upvalues: invariant (val), Array (val), Kind (val), getDirectiveLocationForOperation (ref)
    -- upvalues: DirectiveLocation (val)
    local v1 = a1[#a1]
    invariant(not Array.isArray(v1))

    local kind = v1.kind

    if kind == Kind.OPERATION_DEFINITION then
        return getDirectiveLocationForOperation(v1.operation)
    end

    if kind == Kind.FIELD then
        return DirectiveLocation.FIELD
    end

    if kind == Kind.FRAGMENT_SPREAD then
        return DirectiveLocation.FRAGMENT_SPREAD
    end

    if kind == Kind.INLINE_FRAGMENT then
        return DirectiveLocation.INLINE_FRAGMENT
    end

    if kind == Kind.FRAGMENT_DEFINITION then
        return DirectiveLocation.FRAGMENT_DEFINITION
    end

    if kind == Kind.VARIABLE_DEFINITION then
        return DirectiveLocation.VARIABLE_DEFINITION
    end

    if kind ~= Kind.SCHEMA_DEFINITION and kind ~= Kind.SCHEMA_EXTENSION then
        if kind ~= Kind.SCALAR_TYPE_DEFINITION and kind ~= Kind.SCALAR_TYPE_EXTENSION then
            if kind ~= Kind.OBJECT_TYPE_DEFINITION and kind ~= Kind.OBJECT_TYPE_EXTENSION then
                if kind == Kind.FIELD_DEFINITION then
                    return DirectiveLocation.FIELD_DEFINITION
                end

                if kind ~= Kind.INTERFACE_TYPE_DEFINITION and kind ~= Kind.INTERFACE_TYPE_EXTENSION then
                    if kind ~= Kind.UNION_TYPE_DEFINITION and kind ~= Kind.UNION_TYPE_EXTENSION then
                        if kind ~= Kind.ENUM_TYPE_DEFINITION and kind ~= Kind.ENUM_TYPE_EXTENSION then
                            if kind == Kind.ENUM_VALUE_DEFINITION then
                                return DirectiveLocation.ENUM_VALUE
                            end

                            if kind ~= Kind.INPUT_OBJECT_TYPE_DEFINITION
                                and kind ~= Kind.INPUT_OBJECT_TYPE_EXTENSION then
                                if kind == Kind.INPUT_VALUE_DEFINITION then
                                    return not (a1[#a1 - 2].kind
                                        ~= Kind.INPUT_OBJECT_TYPE_DEFINITION)
                                        and DirectiveLocation.INPUT_FIELD_DEFINITION
                                        or DirectiveLocation.ARGUMENT_DEFINITION
                                end

                                return nil
                            end

                            return DirectiveLocation.INPUT_OBJECT
                        end

                        return DirectiveLocation.ENUM
                    end

                    return DirectiveLocation.UNION
                end

                return DirectiveLocation.INTERFACE
            end

            return DirectiveLocation.OBJECT
        end

        return DirectiveLocation.SCALAR
    end

    return DirectiveLocation.SCHEMA
end

function getDirectiveLocationForOperation(a1)
    -- Line: 146
    -- upvalues: DirectiveLocation (val), invariant (val), inspect (val)
    if a1 == "query" then
        return DirectiveLocation.QUERY
    end

    if a1 == "mutation" then
        return DirectiveLocation.MUTATION
    end

    if a1 == "subscription" then
        return DirectiveLocation.SUBSCRIPTION
    end

    invariant(false, "Unexpected operation: " .. inspect(a1))

    return nil
end

return v1