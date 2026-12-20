-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["print-schema-with-directives"]
-- Decompile time: 31.56 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local print = GraphQL.print
local Kind = GraphQL.Kind
local isSpecifiedScalarType = GraphQL.isSpecifiedScalarType
local isIntrospectionType = GraphQL.isIntrospectionType
local isSpecifiedDirective = GraphQL.isSpecifiedDirective
local astFromValue = GraphQL.astFromValue
local GraphQLDeprecatedDirective = GraphQL.GraphQLDeprecatedDirective
local isObjectType = GraphQL.isObjectType
local isInterfaceType = GraphQL.isInterfaceType
local isUnionType = GraphQL.isUnionType
local isInputObjectType = GraphQL.isInputObjectType
local isEnumType = GraphQL.isEnumType
local isScalarType = GraphQL.isScalarType

require(script.Parent.types)

local astFromType = require(script.Parent.astFromType).astFromType
local getDirectivesInExtensions = require(script.Parent["get-directives"]).getDirectivesInExtensions
local astFromValueUntyped = require(script.Parent.astFromValueUntyped).astFromValueUntyped
local isSome = require(script.Parent.helpers).isSome
local getRootTypeMap = (require(script.Parent.rootTypes)).getRootTypeMap
local astFromSchema = nil
local astFromDirective = nil
local makeDirectiveNode = nil
local getDirectiveNodes = nil
local astFromObjectType = nil
local makeDirectiveNodes = nil
local astFromEnumValue = nil
local makeDeprecatedDirective = nil
local astFromInterfaceType = nil
local astFromUnionType = nil
local astFromInputObjectType = nil
local astFromEnumType = nil
local astFromScalarType = nil
local astFromArg = nil
local astFromField = nil
local astFromInputField = nil
local NULL = GraphQL.NULL

local function getDocumentNodeFromSchema(a1, a2)
    -- Line: 160
    -- upvalues: astFromSchema (ref), Boolean (val), isSpecifiedDirective (val), astFromDirective (ref)
    -- upvalues: isSpecifiedScalarType (val), isIntrospectionType (val), isObjectType (val), astFromObjectType (ref)
    -- upvalues: isInterfaceType (val), astFromInterfaceType (ref), isUnionType (val), astFromUnionType (ref)
    -- upvalues: isInputObjectType (val), astFromInputObjectType (ref), isEnumType (val), astFromEnumType (ref)
    -- upvalues: isScalarType (val), astFromScalarType (ref), Error (val), Kind (val)
    local v1, v2, v3
    local pathToDirectivesInExtensions = (if a2 == nil then {} else a2).pathToDirectivesInExtensions
    local v4 = a1:getTypeMap()
    local v5 = astFromSchema(a1, pathToDirectivesInExtensions)
    local v6 = if v5 == nil then {} else {v5}

    for i, j in (a1:getDirectives()) do
        if not Boolean.toJSBoolean(isSpecifiedDirective(j)) then
            table.insert(v6, (astFromDirective(j, a1, pathToDirectivesInExtensions)))
        end
    end

    for k, n in v4 do
        v1 = v4:get(n[1])
        v2 = isSpecifiedScalarType(v1)
        v3 = isIntrospectionType(v1)

        if not v2 and not v3 then
            if Boolean.toJSBoolean(isObjectType(v1)) then
                table.insert(v6, (astFromObjectType(v1, a1, pathToDirectivesInExtensions)))
            elseif Boolean.toJSBoolean(isInterfaceType(v1)) then
                table.insert(v6, (astFromInterfaceType(v1, a1, pathToDirectivesInExtensions)))
            elseif Boolean.toJSBoolean(isUnionType(v1)) then
                table.insert(v6, (astFromUnionType(v1, a1, pathToDirectivesInExtensions)))
            elseif Boolean.toJSBoolean(isInputObjectType(v1)) then
                table.insert(v6, (astFromInputObjectType(v1, a1, pathToDirectivesInExtensions)))
            elseif Boolean.toJSBoolean(isEnumType(v1)) then
                table.insert(v6, (astFromEnumType(v1, a1, pathToDirectivesInExtensions)))
            elseif not Boolean.toJSBoolean(isScalarType(v1)) then
                error(Error.new(("Unknown type %s."):format((tostring(v1)))))
            else
                table.insert(v6, (astFromScalarType(v1, a1, pathToDirectivesInExtensions)))
            end
        end
    end

    return {kind = Kind.DOCUMENT, definitions = v6}
end

v1.getDocumentNodeFromSchema = getDocumentNodeFromSchema

function v1.printSchemaWithDirectives(a1, a2) -- Line: 244; upvalues: getDocumentNodeFromSchema (val), print (val)
    return print(
        (getDocumentNodeFromSchema(
            a1,
            if a2 == nil then {} else a2
        ))
    )
end

function astFromSchema(a1, a2)
    -- Line: 252
    -- upvalues: Map (val), Object (val), Boolean (val), getRootTypeMap (val), astFromType (val), Kind (val)
    -- upvalues: Array (val), isSome (val), getDirectiveNodes (ref)
    local v1, v2, v3, v4
    local v5 = Map.new({
        {"query", Object.None},
        {"mutation", Object.None},
        {"subscription", Object.None},
    })
    local v6 = {}

    if a1.astNode ~= nil then
        table.insert(v6, a1.astNode)
    end

    if a1.extensionASTNodes ~= nil then
        for i, j in a1.extensionASTNodes do
            table.insert(v6, j)
        end
    end

    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for k, n in v6, v7, v8 do
        if Boolean.toJSBoolean(n.operationTypes) then
            for m, i5 in n.operationTypes do
                v5:set(i5.operation, i5)
            end
        end
    end

    local v11 = getRootTypeMap(v9)
    v8 = nil
    local v12 = nil

    for i6, i7 in v5, v8, v12 do
        v1, v2 = table.unpack(i7, 1, 2)
        v3 = v11:get(v1)

        if v3 ~= nil then
            v4 = astFromType(v3)

            if v2 == nil or v2 == Object.None then
                v5:set(
                    v1,
                    {kind = Kind.OPERATION_TYPE_DEFINITION, operation = v1, type = v4}
                )
            else
                v2.type = v4
            end
        end
    end

    v7 = Array.filter(
        Array.concat(
            {},
            v5:values()
        ),
        isSome
    )
    v8 = getDirectiveNodes(v9, v9, v10)

    if not Boolean.toJSBoolean(#v7) and not Boolean.toJSBoolean(#v8) then
        return nil
    end

    v12 = {}
    local SCHEMA_DEFINITION = if v7 == nil then Kind.SCHEMA_EXTENSION else Kind.SCHEMA_DEFINITION
    v12.kind = SCHEMA_DEFINITION
    v12.operationTypes = v7
    v12.directives = v8
    local toJSBoolean = Boolean.toJSBoolean
    local description = if typeof(v9.astNode) ~= "table" then nil else v9.astNode.description
    v12.description = if not toJSBoolean(if description == nil then v9.description ~= nil else description) then
        nil
    else
        {block = true, kind = Kind.STRING, value = v9.description}

    return v12
end

v1.astFromSchema = astFromSchema

function astFromDirective(a1, a2, a3) -- Line: 355; upvalues: Kind (val), Boolean (val), Array (val), astFromArg (ref)
    local DIRECTIVE_DEFINITION = Kind.DIRECTIVE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description
    local v1 = if description ~= nil then
        description
    else
        if not Boolean.toJSBoolean(a1.description) then
            nil
        else
            {kind = Kind.STRING, value = a1.description}
    local v2 = {kind = Kind.NAME, value = a1.name}
    local v3 = if typeof(a1.args) ~= "table" then
        nil
    else
        Array.map(
            a1.args,
            function(a1) -- Line: 379; upvalues: astFromArg (upval), a2 (val), a3 (val)
                return astFromArg(a1, a2, a3)
            end
        )
    local isRepeatable = a1.isRepeatable
    local v4 = if typeof(a1.locations) ~= "table" then
        nil
    else
        Array.map(
            a1.locations,
            function(a1) -- Line: 390; upvalues: Kind (upval)
                return {kind = Kind.NAME, value = a1}
            end
        )

    return {
        kind = DIRECTIVE_DEFINITION,
        description = v1,
        name = v2,
        arguments = v3,
        repeatable = isRepeatable,
        locations = Boolean.toJSBoolean(v4) and v4 or {},
    }
end

v1.astFromDirective = astFromDirective

function getDirectiveNodes(a1, a2, a3)
    -- Line: 418
    -- upvalues: getDirectivesInExtensions (val), Array (val), Object (val), makeDirectiveNodes (ref), Boolean (val)
    local v1 = getDirectivesInExtensions(a1, a3)
    local v2 = {}

    if a1.astNode ~= nil then
        table.insert(v2, a1.astNode)
    end

    if Array.indexOf(Object.keys(a1), "extensionASTNodes") ~= -1
        and a1.extensionASTNodes ~= nil then
        v2 = Array.concat(v2, a1.extensionASTNodes)
    end

    if v1 ~= nil then
        return (makeDirectiveNodes(a2, v1))
    end

    local v3 = {}

    for i, j in v2 do
        if Boolean.toJSBoolean(j.directives) then
            v3 = Array.concat(v3, j.directives)
        end
    end

    return v3
end

v1.getDirectiveNodes = getDirectiveNodes

local function getDeprecatableDirectiveNodes(a1, a2, a3)
    -- Line: 471
    -- upvalues: getDirectivesInExtensions (val), makeDirectiveNodes (ref), Array (val), makeDeprecatedDirective (ref)
    local v1 = {}
    local v2 = nil
    local v3 = getDirectivesInExtensions(a1, a3)
    local directives = if v3 == nil then
        if typeof(a1.astNode) ~= "table" then nil else a1.astNode.directives
    else
        makeDirectiveNodes(a2, v3)

    if directives ~= nil then
        v1 = Array.filter(
            directives,
            function(a1) -- Line: 493
                return a1.name.value ~= "deprecated"
            end
        )

        if a1.deprecationReason ~= nil then
            v2 = if typeof(
                (Array.filter(
                    directives,
                    function(a1) -- Line: 500
                        return a1.name.value == "deprecated"
                    end
                ))
            )
                ~= "table" then
                nil
            else
                Array.filter(
                    directives,
                    function(a1) -- Line: 504
                        return a1.name.value == "deprecated"
                    end
                )[1]
        end
    end

    if a1.deprecationReason ~= nil and v2 == nil then
        v2 = makeDeprecatedDirective(a1.deprecationReason)
    end

    if v2 == nil then
        return v1
    end

    return (Array.concat(
        {v2},
        v1
    ))
end

v1.getDeprecatableDirectiveNodes = getDeprecatableDirectiveNodes

function astFromArg(a1, a2, a3)
    -- Line: 528
    -- upvalues: Kind (val), Boolean (val), astFromType (val), astFromValue (val), getDeprecatableDirectiveNodes (val)
    local INPUT_VALUE_DEFINITION = Kind.INPUT_VALUE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = INPUT_VALUE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        type = astFromType(a1.type),
        defaultValue = if a1.defaultValue == nil then nil else astFromValue(a1.defaultValue, a1.type),
        directives = getDeprecatableDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromArg = astFromArg

function astFromObjectType(a1, a2, a3)
    -- Line: 566
    -- upvalues: Kind (val), Boolean (val), Array (val), astFromField (ref), Object (val), astFromType (val)
    -- upvalues: getDirectiveNodes (ref)
    local OBJECT_TYPE_DEFINITION = Kind.OBJECT_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = OBJECT_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        fields = Array.map(
            a1:getFields():values(),
            function(a1) -- Line: 592; upvalues: astFromField (upval), a2 (val), a3 (val)
                return astFromField(a1, a2, a3)
            end
        ),
        interfaces = Array.map(
            Object.values(a1:getInterfaces()),
            function(a1) -- Line: 596; upvalues: astFromType (upval)
                return (astFromType(a1))
            end
        ),
        directives = getDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromObjectType = astFromObjectType

function astFromInterfaceType(a1, a2, a3)
    -- Line: 605
    -- upvalues: Kind (val), Boolean (val), Array (val), astFromField (ref), getDirectiveNodes (ref), Object (val)
    -- upvalues: astFromType (val)
    local INTERFACE_TYPE_DEFINITION = Kind.INTERFACE_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description
    local v1 = {
        kind = INTERFACE_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        fields = Array.map(
            a1:getFields():values(),
            function(a1) -- Line: 631; upvalues: astFromField (upval), a2 (val), a3 (val)
                return astFromField(a1, a2, a3)
            end
        ),
        directives = getDirectiveNodes(a1, a2, a3),
    }

    if a1.getInterfaces ~= nil then
        v1.interfaces = Array.map(
            Object.values(a1:getInterfaces()),
            function(a1) -- Line: 643; upvalues: astFromType (upval)
                return (astFromType(a1))
            end
        )
    end

    return v1
end

v1.astFromInterfaceType = astFromInterfaceType

function astFromUnionType(a1, a2, a3)
    -- Line: 653
    -- upvalues: Kind (val), Boolean (val), getDirectiveNodes (ref), Array (val), astFromType (val)
    local UNION_TYPE_DEFINITION = Kind.UNION_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = UNION_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        directives = getDirectiveNodes(a1, a2, a3),
        types = Array.map(
            a1:getTypes(),
            function(a1) -- Line: 680; upvalues: astFromType (upval)
                return (astFromType(a1))
            end
        ),
    }
end

v1.astFromUnionType = astFromUnionType

function astFromInputObjectType(a1, a2, a3)
    -- Line: 688
    -- upvalues: Kind (val), Boolean (val), Array (val), astFromInputField (ref), getDirectiveNodes (ref)
    local INPUT_OBJECT_TYPE_DEFINITION = Kind.INPUT_OBJECT_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = INPUT_OBJECT_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        fields = Array.map(
            a1:getFields():values(),
            function(a1) -- Line: 714; upvalues: astFromInputField (upval), a2 (val), a3 (val)
                return astFromInputField(a1, a2, a3)
            end
        ),
        directives = getDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromInputObjectType = astFromInputObjectType

function astFromEnumType(a1, a2, a3)
    -- Line: 725
    -- upvalues: Kind (val), Boolean (val), Array (val), Object (val), astFromEnumValue (ref), getDirectiveNodes (ref)
    local ENUM_TYPE_DEFINITION = Kind.ENUM_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = ENUM_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        values = Array.map(
            Object.values(a1:getValues()),
            function(a1) -- Line: 749; upvalues: astFromEnumValue (upval), a2 (val), a3 (val)
                return astFromEnumValue(a1, a2, a3)
            end
        ),
        directives = getDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromEnumType = astFromEnumType

function astFromScalarType(a1, a2, a3)
    -- Line: 759
    -- upvalues: getDirectivesInExtensions (val), Boolean (val), makeDirectiveNodes (ref), Array (val)
    -- upvalues: makeDirectiveNode (ref), Kind (val)
    local v1 = getDirectivesInExtensions(a1, a3)
    local directives = if not Boolean.toJSBoolean(v1) then
        (if typeof(a1.astNode) ~= "table" then nil else a1.astNode.directives) or {}
    else
        makeDirectiveNodes(a2, v1)
    local specifiedByUrl = Boolean.toJSBoolean(a1.specifiedByUrl) and a1.specifiedByUrl
        or a1.specifiedByURL
    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(
        if not Boolean.toJSBoolean(specifiedByUrl) then
            specifiedByUrl
        else
            not Boolean.toJSBoolean(
                Array.some(
                    directives,
                    function(a1) -- Line: 787
                        return a1.name.value == "specifiedBy"
                    end
                )
            )
    ) then
        table.insert(
            directives,
            (makeDirectiveNode(
                "specifiedBy",
                {url = specifiedByUrl}
            ))
        )
    end

    local SCALAR_TYPE_DEFINITION = Kind.SCALAR_TYPE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = SCALAR_TYPE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        directives = directives,
    }
end

v1.astFromScalarType = astFromScalarType

function astFromField(a1, a2, a3)
    -- Line: 817
    -- upvalues: Kind (val), Boolean (val), Array (val), astFromArg (ref), astFromType (val)
    -- upvalues: getDeprecatableDirectiveNodes (val)
    local FIELD_DEFINITION = Kind.FIELD_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = FIELD_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        arguments = Array.map(
            a1.args,
            function(a1) -- Line: 838; upvalues: astFromArg (upval), a2 (val), a3 (val)
                return astFromArg(a1, a2, a3)
            end
        ),
        type = astFromType(a1.type),
        directives = getDeprecatableDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromField = astFromField

function astFromInputField(a1, a2, a3)
    -- Line: 849
    -- upvalues: Kind (val), Boolean (val), astFromType (val), getDeprecatableDirectiveNodes (val), astFromValue (val)
    -- upvalues: NULL (val)
    local INPUT_VALUE_DEFINITION = Kind.INPUT_VALUE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description
    local v1 = if description ~= nil then
        description
    else
        if not Boolean.toJSBoolean(a1.description) then
            nil
        else
            {block = true, kind = Kind.STRING, value = a1.description}
    local v2 = {kind = Kind.NAME, value = a1.name}
    local v3 = astFromType(a1.type)
    local v4 = getDeprecatableDirectiveNodes(a1, a2, a3)
    local v5 = astFromValue(a1.defaultValue, a1.type)

    return {
        kind = INPUT_VALUE_DEFINITION,
        description = v1,
        name = v2,
        type = v3,
        directives = v4,
        defaultValue = if v5 == nil then nil else if v5 == NULL then nil else v5,
    }
end

v1.astFromInputField = astFromInputField

function astFromEnumValue(a1, a2, a3)
    -- Line: 888
    -- upvalues: Kind (val), Boolean (val), getDeprecatableDirectiveNodes (val)
    local ENUM_VALUE_DEFINITION = Kind.ENUM_VALUE_DEFINITION
    local description = if typeof(a1.astNode) ~= "table" then nil else a1.astNode.description

    return {
        kind = ENUM_VALUE_DEFINITION,
        description = if description ~= nil then
            description
        else
            if not Boolean.toJSBoolean(a1.description) then
                nil
            else
                {block = true, kind = Kind.STRING, value = a1.description},
        name = {kind = Kind.NAME, value = a1.name},
        directives = getDeprecatableDirectiveNodes(a1, a2, a3),
    }
end

v1.astFromEnumValue = astFromEnumValue

function makeDeprecatedDirective(a1)
    -- Line: 916
    -- upvalues: makeDirectiveNode (ref), GraphQLDeprecatedDirective (val)
    -- types: a1: string
    return makeDirectiveNode(
        "deprecated",
        {reason = a1},
        GraphQLDeprecatedDirective
    )
end

v1.makeDeprecatedDirective = makeDeprecatedDirective

function makeDirectiveNode(a1, a2, a3)
    -- Line: 923
    -- upvalues: astFromValue (val), Boolean (val), Kind (val), astFromValueUntyped (val)
    -- types: a1: string, a2: table
    local v1
    local v2 = {}

    if a3 == nil then
        for i in a2 do
            v1 = astFromValueUntyped(a2[tostring(i)])

            if Boolean.toJSBoolean(v1) then
                table.insert(
                    v2,
                    {
                        kind = Kind.ARGUMENT,
                        name = {kind = Kind.NAME, value = i},
                        value = v1,
                    }
                )
            end
        end
    else
        local name, v3

        for j, k in a3.args do
            name = k.name
            v1 = a2[tostring(name)]

            if v1 ~= nil then
                v3 = astFromValue(v1, k.type)

                if Boolean.toJSBoolean(v3) then
                    table.insert(
                        v2,
                        {
                            kind = Kind.ARGUMENT,
                            name = {kind = Kind.NAME, value = name},
                            value = v3,
                        }
                    )
                end
            end
        end
    end

    return {kind = Kind.DIRECTIVE, name = {kind = Kind.NAME, value = a1}, arguments = v2}
end

v1.makeDirectiveNode = makeDirectiveNode

function makeDirectiveNodes(a1, a2) -- Line: 975; upvalues: Array (val), makeDirectiveNode (ref); types: a2: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a1

    for i in a2, v4, v5 do
        v1 = v6[tostring(i)]
        v2 = if typeof(v7) ~= "table" then nil else v7:getDirective(i)

        if not Array.isArray(v1) or #v1 == 0 then
            table.insert(v3, (makeDirectiveNode(i, v1, v2)))
        else
            for j, k in v1 do
                table.insert(v3, (makeDirectiveNode(i, k, v2)))
            end
        end
    end

    return v3
end

v1.makeDirectiveNodes = makeDirectiveNodes

return v1