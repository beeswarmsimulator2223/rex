-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.renameType
-- Decompile time: 11.09 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLEnumType = GraphQL.GraphQLEnumType
local GraphQLInputObjectType = GraphQL.GraphQLInputObjectType
local GraphQLInterfaceType = GraphQL.GraphQLInterfaceType
local GraphQLObjectType = GraphQL.GraphQLObjectType
local GraphQLScalarType = GraphQL.GraphQLScalarType
local GraphQLUnionType = GraphQL.GraphQLUnionType
local isEnumType = GraphQL.isEnumType
local isInterfaceType = GraphQL.isInterfaceType
local isInputObjectType = GraphQL.isInputObjectType
local isObjectType = GraphQL.isObjectType
local isScalarType = GraphQL.isScalarType
local isUnionType = GraphQL.isUnionType

function v1.renameType(a1, a2)
    -- Line: 52
    -- upvalues: Boolean (val), isObjectType (val), GraphQLObjectType (val), Object (val), Array (val)
    -- upvalues: isInterfaceType (val), GraphQLInterfaceType (val), isUnionType (val), GraphQLUnionType (val)
    -- upvalues: isInputObjectType (val), GraphQLInputObjectType (val), isEnumType (val), GraphQLEnumType (val)
    -- upvalues: isScalarType (val), GraphQLScalarType (val), Error (val)
    -- types: a2: string
    local v1, v2

    if Boolean.toJSBoolean(isObjectType(a1)) then
        local new = GraphQLObjectType.new
        local assign = Object.assign
        v1 = a1:toConfig()
        v2 = {name = a2}
        local astNode = if a1.astNode ~= nil then
            Object.assign(
                {},
                a1.astNode,
                {
                    name = Object.assign(
                        {},
                        a1.astNode.name,
                        {value = a2}
                    ),
                }
            )
        else
            a1.astNode
        v2.astNode = astNode
        local extensionASTNodes = if a1.extensionASTNodes ~= nil then
            Array.map(
                a1.extensionASTNodes,
                function(a1) -- Line: 68; upvalues: Object (upval), a2 (val)
                    return Object.assign(
                        {},
                        a1,
                        {
                            name = Object.assign(
                                {},
                                a1.name,
                                {value = a2}
                            ),
                        }
                    )
                end
            )
        else
            a1.extensionASTNodes
        v2.extensionASTNodes = extensionASTNodes

        return new(
            assign(
                {},
                v1,
                v2
            )
        )
    end

    if Boolean.toJSBoolean(isInterfaceType(a1)) then
        local new_2 = GraphQLInterfaceType.new
        local assign_4 = Object.assign
        v1 = a1:toConfig()
        v2 = {name = a2}
        local astNode_4 = if a1.astNode ~= nil then
            Object.assign(
                {},
                a1.astNode,
                {
                    name = Object.assign(
                        {},
                        a1.astNode.name,
                        {value = a2}
                    ),
                }
            )
        else
            a1.astNode
        v2.astNode = astNode_4
        local extensionASTNodes_3 = if a1.extensionASTNodes ~= nil then
            Array.map(
                a1.extensionASTNodes,
                function(a1) -- Line: 88; upvalues: Object (upval), a2 (val)
                    return Object.assign(
                        {},
                        a1,
                        {
                            name = Object.assign(
                                {},
                                a1.name,
                                {value = a2}
                            ),
                        }
                    )
                end
            )
        else
            a1.extensionASTNodes
        v2.extensionASTNodes = extensionASTNodes_3

        return new_2(
            assign_4(
                {},
                v1,
                v2
            )
        )
    end

    if Boolean.toJSBoolean(isUnionType(a1)) then
        local new_3 = GraphQLUnionType.new
        local assign_7 = Object.assign
        v1 = a1:toConfig()
        v2 = {name = a2}
        local astNode_7 = if a1.astNode ~= nil then
            Object.assign(
                {},
                a1.astNode,
                {
                    name = Object.assign(
                        {},
                        a1.astNode.name,
                        {value = a2}
                    ),
                }
            )
        else
            a1.astNode
        v2.astNode = astNode_7
        local extensionASTNodes_5 = if a1.extensionASTNodes ~= nil then
            Array.map(
                a1.extensionASTNodes,
                function(a1) -- Line: 108; upvalues: Object (upval), a2 (val)
                    return Object.assign(
                        {},
                        a1,
                        {
                            name = Object.assign(
                                {},
                                a1.name,
                                {value = a2}
                            ),
                        }
                    )
                end
            )
        else
            a1.extensionASTNodes
        v2.extensionASTNodes = extensionASTNodes_5

        return new_3(
            assign_7(
                {},
                v1,
                v2
            )
        )
    end

    if Boolean.toJSBoolean(isInputObjectType(a1)) then
        local new_4 = GraphQLInputObjectType.new
        local assign_10 = Object.assign
        v1 = a1:toConfig()
        v2 = {name = a2}
        local astNode_10 = if a1.astNode ~= nil then
            Object.assign(
                {},
                a1.astNode,
                {
                    name = Object.assign(
                        {},
                        a1.astNode.name,
                        {value = a2}
                    ),
                }
            )
        else
            a1.astNode
        v2.astNode = astNode_10
        local extensionASTNodes_7 = if a1.extensionASTNodes ~= nil then
            Array.map(
                a1.extensionASTNodes,
                function(a1) -- Line: 128; upvalues: Object (upval), a2 (val)
                    return Object.assign(
                        {},
                        a1,
                        {
                            name = Object.assign(
                                {},
                                a1.name,
                                {value = a2}
                            ),
                        }
                    )
                end
            )
        else
            a1.extensionASTNodes
        v2.extensionASTNodes = extensionASTNodes_7

        return new_4(
            assign_10(
                {},
                v1,
                v2
            )
        )
    end

    if Boolean.toJSBoolean(isEnumType(a1)) then
        local new_5 = GraphQLEnumType.new
        local assign_13 = Object.assign
        v1 = a1:toConfig()
        v2 = {name = a2}
        local astNode_13 = if a1.astNode ~= nil then
            Object.assign(
                {},
                a1.astNode,
                {
                    name = Object.assign(
                        {},
                        a1.astNode.name,
                        {value = a2}
                    ),
                }
            )
        else
            a1.astNode
        v2.astNode = astNode_13
        local extensionASTNodes_9 = if a1.extensionASTNodes ~= nil then
            Array.map(
                a1.extensionASTNodes,
                function(a1) -- Line: 148; upvalues: Object (upval), a2 (val)
                    return Object.assign(
                        {},
                        a1,
                        {
                            name = Object.assign(
                                {},
                                a1.name,
                                {value = a2}
                            ),
                        }
                    )
                end
            )
        else
            a1.extensionASTNodes
        v2.extensionASTNodes = extensionASTNodes_9

        return new_5(
            assign_13(
                {},
                v1,
                v2
            )
        )
    end

    if not Boolean.toJSBoolean(isScalarType(a1)) then
        error(Error.new(("Unknown type %s."):format((tostring(a1)))))
        return
    end

    local new_6 = GraphQLScalarType.new
    local assign_16 = Object.assign
    v1 = a1:toConfig()
    v2 = {name = a2}
    local astNode_16 = if a1.astNode ~= nil then
        Object.assign(
            {},
            a1.astNode,
            {
                name = Object.assign(
                    {},
                    a1.astNode.name,
                    {value = a2}
                ),
            }
        )
    else
        a1.astNode
    v2.astNode = astNode_16
    local extensionASTNodes_11 = if a1.extensionASTNodes ~= nil then
        Array.map(
            a1.extensionASTNodes,
            function(a1) -- Line: 168; upvalues: Object (upval), a2 (val)
                return Object.assign(
                    {},
                    a1,
                    {
                        name = Object.assign(
                            {},
                            a1.name,
                            {value = a2}
                        ),
                    }
                )
            end
        )
    else
        a1.extensionASTNodes
    v2.extensionASTNodes = extensionASTNodes_11

    return new_6(
        assign_16(
            {},
            v1,
            v2
        )
    )
end

return v1