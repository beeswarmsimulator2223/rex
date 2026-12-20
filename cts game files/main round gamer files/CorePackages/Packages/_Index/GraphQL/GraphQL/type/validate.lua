-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.validate
-- Decompile time: 29.70 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local isNotNillish = require(Parent_2.luaUtils.isNillish).isNotNillish
local inspect = require(script.Parent.Parent.jsutils.inspect).inspect
local GraphQLError = (require(script.Parent.Parent.error.GraphQLError)).GraphQLError
local locatedError = require(script.Parent.Parent.error).locatedError

require(Parent_2.language.ast)

local isValidNameError = require(Parent_2.utilities.assertValidName).isValidNameError
local typeComparators = require(script.Parent.Parent.utilities.typeComparators)
local isEqualType = typeComparators.isEqualType
local isTypeSubTypeOf = typeComparators.isTypeSubTypeOf
local assertSchema = (require(script.Parent.schema)).assertSchema
local definition = require(script.Parent.definition)
local isIntrospectionType = require(script.Parent.introspection).isIntrospectionType
local directives = require(script.Parent.directives)
local isDirective = directives.isDirective
local GraphQLDeprecatedDirective = directives.GraphQLDeprecatedDirective
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local isNamedType = definition.isNamedType
local isNonNullType = definition.isNonNullType
local isInputType = definition.isInputType
local isOutputType = definition.isOutputType
local isRequiredArgument = definition.isRequiredArgument
local isRequiredInputField = definition.isRequiredInputField
local u91 = nil
local validateRootTypes = nil
local validateDirectives = nil
local getOperationTypeNode = nil
local getAllSubNodes = nil
local getAllNodes = nil
local getAllImplementsInterfaceNodes = nil
local getDeprecatedDirectiveNode = nil
local getUnionMemberTypeNodes = nil
local validateEnumValues = nil
local validateName = nil
local validateFields = nil
local validateTypeImplementsAncestors = nil
local validateTypes = nil
local validateTypeImplementsInterface = nil
local validateInterfaces = nil

local function u107(a1)
    -- Line: 78
    -- upvalues: assertSchema (val), u91 (ref), validateRootTypes (ref), validateDirectives (ref), validateTypes (ref)
    assertSchema(a1)

    if a1.__validationErrors ~= nil then
        return a1.__validationErrors
    end

    local v1 = u91.new(a1)
    validateRootTypes(v1)
    validateDirectives(v1)
    validateTypes(v1)

    local v2 = v1:getErrors()
    a1.__validationErrors = v2

    return v2
end

u91 = {}
u91.__index = u91

function u91.new(a1) -- Line: 132; upvalues: u91 (ref)
    local v1 = u91
    local v2 = setmetatable(
        {},
        v1
    )
    v2._errors = {}
    v2.schema = a1

    return v2
end

function u91:reportError(a2, a3)
    -- Line: 141
    -- upvalues: Array (val), Boolean (val), GraphQLError (val)
    -- types: self: table, a2: string
    self:addError((GraphQLError.new(a2, if not Array.isArray(a3) then a3 else Array.filter(a3, Boolean.toJSBoolean))))
end

function u91:addError(a2) -- Line: 150
    table.insert(self._errors, a2)
end

function u91:getErrors() -- Line: 154
    return self._errors
end

function validateRootTypes(a1)
    -- Line: 158
    -- upvalues: isNotNillish (val), isObjectType (val), getOperationTypeNode (ref), inspect (val)
    -- types: a1: table
    local v1, v2
    local schema = a1.schema
    local v3 = schema:getQueryType()

    if not isNotNillish(v3) then
        a1:reportError("Query root type must be provided.", schema.astNode)
    elseif not isObjectType(v3) then
        v1 = getOperationTypeNode(schema, "query")
        a1:reportError(("Query root type must be Object type, it cannot be %s."):format((inspect(v3))), if not v1 then v3.astNode else v1)
    end

    v1 = schema:getMutationType()

    if isNotNillish(v1) and not isObjectType(v1) then
        v2 = getOperationTypeNode(schema, "mutation")
        local astNode_3 = if not v2 then v1.astNode else v2

        a1:reportError("Mutation root type must be Object type if provided, it cannot be " .. ("%s."):format((inspect(v1))), astNode_3)
    end

    v2 = schema:getSubscriptionType()

    if isNotNillish(v2) and not isObjectType(v2) then
        local v4 = getOperationTypeNode(schema, "subscription")
        local astNode_4 = if not v4 then v2.astNode else v4

        a1:reportError("Subscription root type must be Object type if provided, it cannot be " .. ("%s."):format((inspect(v2))), astNode_4)
    end
end

function getOperationTypeNode(a1, a2) -- Line: 197; upvalues: getAllSubNodes (ref)
    for i, v in ipairs(
        (getAllSubNodes(
            a1,
            function(a1) -- Line: 198
                return a1.operationTypes
            end
        ))
    ) do
        if v.operation == a2 then
            return v.type
        end
    end

    return nil
end

function validateDirectives(a1)
    -- Line: 211
    -- upvalues: isDirective (val), inspect (val), validateName (ref), isInputType (val), isRequiredArgument (val)
    -- upvalues: isNotNillish (val), getDeprecatedDirectiveNode (ref)
    -- types: a1: table
    local v1 = a1

    for i, v in ipairs(a1.schema:getDirectives()) do
        if isDirective(v) then
            validateName(v1, v)

            for i2, i3 in ipairs(v.args) do
                validateName(v1, i3)

                if not isInputType(i3.type) then
                    v1:reportError((("The type of @%s(%s:) must be Input Type "):format(v.name, i3.name)) .. ("but got: %s."):format((inspect(i3.type))), i3.astNode)
                end

                if isRequiredArgument(i3) and isNotNillish(i3.deprecationReason) then
                    v1:reportError(
                        ("Required argument @%s(%s:) cannot be deprecated."):format(v.name, i3.name),
                        {
                            getDeprecatedDirectiveNode(i3.astNode),
                            if i3.astNode == nil then nil else i3.astNode.type,
                        }
                    )
                end
            end
        else
            v1:reportError(("Expected directive but got: %s."):format((inspect(v))), if not v then nil else v.astNode)
        end
    end
end

function validateName(a1, a2)
    -- Line: 255
    -- upvalues: isValidNameError (val), locatedError (val)
    -- types: a1: table, a2: table
    local name
    local astNode = nil

    if typeof(a2) ~= "table" then
        name = tostring(a2)
    else
        name = a2.name
        astNode = a2.astNode
    end

    local v1 = isValidNameError(name)

    if v1 then
        a1:addError((locatedError(v1, astNode)))
    end
end

function validateTypes(a1)
    -- Line: 276
    -- upvalues: isNamedType (val), inspect (val), isIntrospectionType (val), validateName (ref), isObjectType (val)
    -- upvalues: validateFields (ref), validateInterfaces (ref), isInterfaceType (val), isUnionType (val)
    -- upvalues: isEnumType (val), validateEnumValues (ref), isInputObjectType (val)
    -- types: a1: table
    local astNode, v1
    local v2 = createInputObjectCircularRefsValidator(a1)

    for i, v in ipairs((a1.schema:getTypeMap()):values()) do
        astNode = nil

        if typeof(v) == "table" then
            astNode = v.astNode
        end

        if isNamedType(v) then
            if not isIntrospectionType(v) then
                validateName(v3, v)
            end

            if isObjectType(v) or isInterfaceType(v) then
                validateFields(v3, v)
                validateInterfaces(v3, v)
            elseif isUnionType(v) then
                validateUnionMembers(v3, v)
            elseif isEnumType(v) then
                validateEnumValues(v3, v)
            elseif isInputObjectType(v) then
                validateInputFields(v3, v)
                v2(v)
            end
        else
            v1 = ("Expected GraphQL named type but got: %s."):format((inspect(v)))
            v3:reportError(v1, astNode)
        end
    end
end

function validateFields(a1, a2)
    -- Line: 329
    -- upvalues: getAllNodes (ref), validateName (ref), isOutputType (val), inspect (val), isInputType (val)
    -- upvalues: isRequiredArgument (val), isNotNillish (val), getDeprecatedDirectiveNode (ref)
    -- types: a1: table
    local name_4, type_2, type_4, v1, v2
    local v3 = a2:getFields():values()

    if #v3 == 0 then
        a1:reportError(("Type %s must define one or more fields."):format(a2.name), (getAllNodes(a2)))
    end

    local v4, v5 = a1, a2

    for i, v in ipairs(v3) do
        validateName(v4, v)

        if not isOutputType(v.type) then
            v1 = ("The type of %s.%s must be Output Type "):format(v5.name, v.name)
            type_2 = if v.astNode == nil then nil else v.astNode.type

            v4:reportError(v1 .. ("but got: %s."):format((inspect(v.type))), type_2)
        end

        for i2, i3 in ipairs(v.args) do
            name_4 = i3.name
            validateName(v4, i3)

            if not isInputType(i3.type) then
                v2 = ("The type of %s.%s(%s:) must be Input "):format(v5.name, v.name, name_4)
                type_4 = if i3.astNode == nil then nil else i3.astNode.type

                v4:reportError(v2 .. ("Type but got: %s."):format((inspect(i3.type))), type_4)
            end

            if isRequiredArgument(i3) and isNotNillish(i3.deprecationReason) then
                v4:reportError(
                    ("Required argument %s.%s(%s:) cannot be deprecated."):format(v5.name, v.name, name_4),
                    {
                        getDeprecatedDirectiveNode(i3.astNode),
                        if i3.astNode == nil then nil else i3.astNode.type,
                    }
                )
            end
        end
    end
end

function validateInterfaces(a1, a2)
    -- Line: 394
    -- upvalues: isInterfaceType (val), inspect (val), getAllImplementsInterfaceNodes (ref)
    -- upvalues: validateTypeImplementsAncestors (ref), validateTypeImplementsInterface (ref)
    -- types: a1: table
    local v1
    local v2 = {}
    local v3, v4 = a2, a1

    for i, v in ipairs(a2:getInterfaces()) do
        if not isInterfaceType(v) then
            v4:reportError((("Type %s must only implement Interface types, "):format((inspect(v3)))) .. ("it cannot implement %s."):format((inspect(v))), (getAllImplementsInterfaceNodes(v3, v)))
        elseif v3 ~= v then
            v1 = if typeof(nil) ~= "table" then tostring(v) else tostring(v.name)

            if not v2[v1] then
                v2[v1] = true
                validateTypeImplementsAncestors(v4, v3, v)
                validateTypeImplementsInterface(v4, v3, v)
            else
                v4:reportError(("Type %s can only implement %s once."):format(v3.name, v.name), (getAllImplementsInterfaceNodes(v3, v)))
            end
        else
            v4:reportError(("Type %s cannot implement itself because it would create a circular reference."):format(v3.name), (getAllImplementsInterfaceNodes(v3, v)))
        end
    end
end

function validateTypeImplementsInterface(a1, a2, a3)
    -- Line: 444
    -- upvalues: Array (val), getAllNodes (ref), isTypeSubTypeOf (val), inspect (val), isEqualType (val)
    -- upvalues: isRequiredArgument (val)
    -- types: a1: table
    local name, v1, v2, v3, v4
    local v5 = a2:getFields()
    local v6, v7, v8 = a3, a2, a1

    for i, v in ipairs(a3:getFields():values()) do
        name = v.name
        v1 = v5:get(name)

        if v1 then
            if not isTypeSubTypeOf(v8.schema, v1.type, v.type) then
                v2 = {
                    if v.astNode == nil then nil else v.astNode.type,
                    if v1.astNode == nil then nil else v1.astNode.type,
                }
                v8:reportError((("Interface field %s.%s expects type "):format(v6.name, name)) .. (("%s but %s.%s "):format(inspect(v.type), v7.name, name)) .. ("is type %s."):format((inspect(v1.type))), v2)
            end

            for i2, i3 in ipairs(v.args) do
                local name_3 = i3.name
                v3 = Array.find(
                    v1.args,
                    function(a1) -- Line: 492; upvalues: name_3 (val)
                        return a1.name == name_3
                    end
                )

                if not v3 then
                    v8:reportError(
                        ("Interface field argument %s.%s(%s:) expected but %s.%s does not provide it."):format(v6.name, name, name_3, v7.name, name),
                        {i3.astNode, v1.astNode}
                    )
                elseif not isEqualType(i3.type, v3.type) then
                    v4 = {
                        if i3.astNode == nil then nil else i3.astNode.type,
                        if v3.astNode == nil then nil else v3.astNode.type,
                    }
                    v8:reportError((("Interface field argument %s.%s(%s:) "):format(v6.name, name, name_3)) .. (("expects type %s but "):format((inspect(i3.type)))) .. (("%s.%s(%s:) is type "):format(v7.name, name, name_3)) .. ("%s."):format((inspect(v3.type))), v4)
                end
            end

            for i4, j in ipairs(v1.args) do
                local name_2 = j.name

                if not Array.find(
                        v.args,
                        function(a1) -- Line: 538; upvalues: name_2 (val)
                            local v1

                            if a1.name == name_2 then
                                v1 = true
                            else
                                v1 = false
                            end

                            return v1
                        end
                    )
                    and isRequiredArgument(j) then
                    v8:reportError(
                        ("Object field %s.%s includes required argument %s that is missing from the Interface field %s.%s."):format(v7.name, name, name_2, v6.name, name),
                        {j.astNode, v.astNode}
                    )
                end
            end
        else
            v8:reportError(
                ("Interface field %s.%s expected but %s does not provide it."):format(v6.name, name, v7.name),
                (Array.concat(
                    {v.astNode},
                    (getAllNodes(v7))
                ))
            )
        end
    end
end

function validateTypeImplementsAncestors(a1, a2, a3)
    -- Line: 557
    -- upvalues: Array (val), getAllImplementsInterfaceNodes (ref)
    -- types: a1: table
    local v1 = a2:getInterfaces()
    local v2, v3, v4 = a2, a3, a1

    for i, v in ipairs(a3:getInterfaces()) do
        if Array.indexOf(v1, v) == -1 then
            v4:reportError(if v ~= v2 then ("Type %s must implement %s because it is implemented by %s."):format(v2.name, v.name, v3.name) else ("Type %s cannot implement %s because it would create a circular reference."):format(v2.name, v3.name), (Array.concat(getAllImplementsInterfaceNodes(v3, v), (getAllImplementsInterfaceNodes(v2, v3)))))
        end
    end
end

function validateUnionMembers(a1, a2)
    -- Line: 587
    -- upvalues: getAllNodes (ref), getUnionMemberTypeNodes (ref), isObjectType (val), inspect (val)
    -- types: a1: table
    local v1 = a2:getTypes()

    if #v1 == 0 then
        a1:reportError(("Union type %s must define one or more member types."):format(a2.name), (getAllNodes(a2)))
    end

    local v2 = {}

    for i, v in ipairs(v1) do
        if not v2[tostring(v.name)] then
            v2[(tostring(v.name))] = true

            if not isObjectType(v) then
                a1:reportError((("Union type %s can only include Object types, "):format(a2.name)) .. ("it cannot include %s."):format((inspect(v))), (getUnionMemberTypeNodes(a2, (tostring(v)))))
            end
        else
            a1:reportError(("Union type %s can only include type %s once."):format(a2.name, v.name), (getUnionMemberTypeNodes(a2, v.name)))
        end
    end
end

function validateEnumValues(a1, a2) -- Line: 621; upvalues: getAllNodes (ref), validateName (ref); types: a1: table
    local name
    local v1 = a2:getValues()

    if #v1 == 0 then
        a1:reportError(("Enum type %s must define one or more values."):format(a2.name), (getAllNodes(a2)))
    end

    local v2, v3 = a1, a2

    for i, v in ipairs(v1) do
        name = v.name
        validateName(v2, v)

        if name == "true" or name == "false" or name == "null" then
            v2:reportError(("Enum type %s cannot include value: %s."):format(v3.name, name), v.astNode)
        end
    end
end

function validateInputFields(a1, a2)
    -- Line: 646
    -- upvalues: getAllNodes (ref), validateName (ref), isInputType (val), inspect (val), isRequiredInputField (val)
    -- upvalues: isNotNillish (val), getDeprecatedDirectiveNode (ref)
    -- types: a1: table
    local type_2, v1
    local v2 = a2:getFields():values()

    if #v2 == 0 then
        a1:reportError(("Input Object type %s must define one or more fields."):format(a2.name), (getAllNodes(a2)))
    end

    local v3, v4 = a1, a2

    for i, v in ipairs(v2) do
        validateName(v3, v)

        if not isInputType(v.type) then
            v1 = ("The type of %s.%s must be Input Type "):format(v4.name, v.name)
            type_2 = if v.astNode == nil then nil else v.astNode.type

            v3:reportError(v1 .. ("but got: %s."):format((inspect(v.type))), type_2)
        end

        if isRequiredInputField(v) and isNotNillish(v.deprecationReason) then
            v3:reportError(
                ("Required input field %s.%s cannot be deprecated."):format(v4.name, v.name),
                {
                    getDeprecatedDirectiveNode(v.astNode),
                    if v.astNode == nil then nil else v.astNode.type,
                }
            )
        end
    end
end

function createInputObjectCircularRefsValidator(a1)
    -- Line: 688
    -- upvalues: isNonNullType (val), isInputObjectType (val), Array (val)
    -- types: a1: table
    local detectCycleRecursive
    local u1 = {}
    local u2 = {}
    local u3 = {}

    function detectCycleRecursive(a1_2)
        -- Line: 705
        -- upvalues: u1 (val), u3 (val), u2 (val), isNonNullType (upval), isInputObjectType (upval)
        -- upvalues: detectCycleRecursive (val), Array (upval), a1 (val)
        local ofType, v1, v2

        if u1[tostring(a1_2.name)] then
            return
        end

        u1[(tostring(a1_2.name))] = true
        local v3 = tostring(a1_2.name)
        u3[v3] = #u2 + 1

        for i, v in ipairs((a1_2:getFields():values())) do
            if isNonNullType(v.type) and isInputObjectType(v.type.ofType) then
                ofType = v.type.ofType
                v1 = u3[tostring(ofType.name)]

                table.insert(u2, v)

                if v1 ~= nil then
                    v2 = Array.slice(u2, v1)
                    a1:reportError(
                        ("Cannot reference Input Object \"%s\" within itself through a series of non-null fields: \"%s\"."):format(
                            ofType.name,
                            (Array.join(
                                Array.map(
                                    v2,
                                    function(a1) -- Line: 733
                                        return a1.name
                                    end
                                ),
                                "."
                            ))
                        ),
                        (Array.map(
                            v2,
                            function(a1) -- Line: 743
                                return a1.astNode
                            end
                        ))
                    )
                else
                    detectCycleRecursive(ofType)
                end

                table.remove(u2)
            end
        end

        u3[(tostring(a1_2.name))] = nil
    end

    return detectCycleRecursive
end

function getAllNodes(a1) -- Line: 767; upvalues: Array (val); types: a1: table
    local astNode = a1.astNode
    local extensionASTNodes = a1.extensionASTNodes

    if astNode then
        if extensionASTNodes then
            return (Array.concat(
                {astNode},
                extensionASTNodes
            ))
        end

        return {astNode}
    end

    if extensionASTNodes then
        return extensionASTNodes
    end

    return {}
end

function getAllSubNodes(a1, a2)
    -- Line: 777
    -- upvalues: getAllNodes (ref), Array (val)
    -- types: a1: table, a2: function
    local v1
    local v2 = {}

    for i, v in ipairs(getAllNodes(a1)) do
        v1 = a2(v)
        v2 = Array.concat(
            v2,
            if not v1 then {} else v1
        )
    end

    return v2
end

function getAllImplementsInterfaceNodes(a1, a2) -- Line: 793; upvalues: Array (val), getAllSubNodes (ref)
    return Array.filter(
        getAllSubNodes(
            a1,
            function(a1) -- Line: 798
                return a1.interfaces
            end
        ),
        function(a1) -- Line: 801; upvalues: a2 (val)
            return a1.name.value == a2.name
        end
    )
end

function getUnionMemberTypeNodes(a1, a2)
    -- Line: 807
    -- upvalues: Array (val), getAllSubNodes (ref)
    -- types: a2: string
    return Array.filter(
        getAllSubNodes(
            a1,
            function(a1) -- Line: 809
                return a1.types
            end
        ),
        function(a1) -- Line: 812; upvalues: a2 (val)
            return a1.name.value == a2
        end
    )
end

function getDeprecatedDirectiveNode(a1)
    -- Line: 818
    -- upvalues: Array (val), GraphQLDeprecatedDirective (val)
    -- types: a1: table?
    if a1 ~= nil and a1.directives ~= nil then
        return Array.find(
            a1.directives,
            function(a1) -- Line: 823; upvalues: GraphQLDeprecatedDirective (upval)
                return a1.name.value == GraphQLDeprecatedDirective.name
            end
        )
    end
end

return {
    validateSchema = u107,
    assertValidSchema = function(a1) -- Line: 106; upvalues: u107 (val), Error (val), Array (val)
        local v1 = u107(a1)

        if #v1 ~= 0 then
            error(
                Error.new(
                    Array.join(
                        Array.map(
                            v1,
                            function(a1) -- Line: 111
                                return a1.message
                            end
                        ),
                        "\n\n"
                    )
                )
            )
        end
    end,
}