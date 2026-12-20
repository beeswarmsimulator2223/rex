-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.predicates
-- Decompile time: 3.34 ms

local Kind = require(script.Parent.kinds).Kind
local isExecutableDefinitionNode = nil
local isTypeSystemDefinitionNode = nil
local isTypeDefinitionNode = nil
local isTypeSystemExtensionNode = nil
local isTypeExtensionNode = nil

function isExecutableDefinitionNode(a1) -- Line: 26; upvalues: Kind (val)
    local v1 = true

    if a1.kind ~= Kind.OPERATION_DEFINITION then
        v1 = a1.kind == Kind.FRAGMENT_DEFINITION
    end

    return v1
end

function isTypeSystemDefinitionNode(a1) -- Line: 54; upvalues: Kind (val), isTypeDefinitionNode (ref)
    local v1 = true

    if a1.kind ~= Kind.SCHEMA_DEFINITION then
        v1 = isTypeDefinitionNode(a1) or a1.kind == Kind.DIRECTIVE_DEFINITION
    end

    return v1
end

function isTypeDefinitionNode(a1) -- Line: 60; upvalues: Kind (val)
    local v1 = true

    if a1.kind ~= Kind.SCALAR_TYPE_DEFINITION then
        v1 = true

        if a1.kind ~= Kind.OBJECT_TYPE_DEFINITION then
            v1 = true

            if a1.kind ~= Kind.INTERFACE_TYPE_DEFINITION then
                v1 = true

                if a1.kind ~= Kind.UNION_TYPE_DEFINITION then
                    v1 = true

                    if a1.kind ~= Kind.ENUM_TYPE_DEFINITION then
                        v1 = a1.kind == Kind.INPUT_OBJECT_TYPE_DEFINITION
                    end
                end
            end
        end
    end

    return v1
end

function isTypeSystemExtensionNode(a1) -- Line: 69; upvalues: Kind (val), isTypeExtensionNode (ref)
    local v1 = true

    if a1.kind ~= Kind.SCHEMA_EXTENSION then
        v1 = isTypeExtensionNode(a1)
    end

    return v1
end

function isTypeExtensionNode(a1) -- Line: 73; upvalues: Kind (val)
    local v1 = true

    if a1.kind ~= Kind.SCALAR_TYPE_EXTENSION then
        v1 = true

        if a1.kind ~= Kind.OBJECT_TYPE_EXTENSION then
            v1 = true

            if a1.kind ~= Kind.INTERFACE_TYPE_EXTENSION then
                v1 = true

                if a1.kind ~= Kind.UNION_TYPE_EXTENSION then
                    v1 = true

                    if a1.kind ~= Kind.ENUM_TYPE_EXTENSION then
                        v1 = a1.kind == Kind.INPUT_OBJECT_TYPE_EXTENSION
                    end
                end
            end
        end
    end

    return v1
end

return {
    isDefinitionNode = function(a1)
        -- Line: 20
        -- upvalues: isExecutableDefinitionNode (ref), isTypeSystemDefinitionNode (ref), isTypeSystemExtensionNode (ref)
        return isExecutableDefinitionNode(a1)
            or isTypeSystemDefinitionNode(a1) or isTypeSystemExtensionNode(a1)
    end,
    isExecutableDefinitionNode = isExecutableDefinitionNode,
    isSelectionNode = function(a1) -- Line: 30; upvalues: Kind (val)
        local v1 = true

        if a1.kind ~= Kind.FIELD then
            v1 = true

            if a1.kind ~= Kind.FRAGMENT_SPREAD then
                v1 = a1.kind == Kind.INLINE_FRAGMENT
            end
        end

        return v1
    end,
    isValueNode = function(a1) -- Line: 36; upvalues: Kind (val)
        local v1 = true

        if a1.kind ~= Kind.VARIABLE then
            v1 = true

            if a1.kind ~= Kind.INT then
                v1 = true

                if a1.kind ~= Kind.FLOAT then
                    v1 = true

                    if a1.kind ~= Kind.STRING then
                        v1 = true

                        if a1.kind ~= Kind.BOOLEAN then
                            v1 = true

                            if a1.kind ~= Kind.NULL then
                                v1 = true

                                if a1.kind ~= Kind.ENUM then
                                    v1 = true

                                    if a1.kind ~= Kind.LIST then
                                        v1 = a1.kind == Kind.OBJECT
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return v1
    end,
    isTypeNode = function(a1) -- Line: 48; upvalues: Kind (val)
        local v1 = true

        if a1.kind ~= Kind.NAMED_TYPE then
            v1 = true

            if a1.kind ~= Kind.LIST_TYPE then
                v1 = a1.kind == Kind.NON_NULL_TYPE
            end
        end

        return v1
    end,
    isTypeSystemDefinitionNode = isTypeSystemDefinitionNode,
    isTypeDefinitionNode = isTypeDefinitionNode,
    isTypeSystemExtensionNode = isTypeSystemExtensionNode,
    isTypeExtensionNode = isTypeExtensionNode,
}