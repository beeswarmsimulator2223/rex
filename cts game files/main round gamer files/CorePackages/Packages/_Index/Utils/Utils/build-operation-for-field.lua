-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["build-operation-for-field"]
-- Decompile time: 21.27 ms

local resolveSelectionSet
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local isObjectType = GraphQL.isObjectType
local getNamedType = GraphQL.getNamedType
local isUnionType = GraphQL.isUnionType
local isNonNullType = GraphQL.isNonNullType
local isScalarType = GraphQL.isScalarType
local isListType = GraphQL.isListType
local isInterfaceType = GraphQL.isInterfaceType
local isEnumType = GraphQL.isEnumType
local Kind = GraphQL.Kind
local rootTypes = require(script.Parent.rootTypes)
local getDefinedRootType = rootTypes.getDefinedRootType
local getRootTypeNames = rootTypes.getRootTypeNames
local buildOperationAndCollectVariables = nil
local resolveVariable = nil
local hasCircularRef = nil
local resolveField = nil
local u34 = {}
local u35 = {}
local u37 = Map.new()

local function addOperationVariable(a1) -- Line: 89; upvalues: u35 (ref)
    table.insert(u35, a1)
end

local function resetOperationVariables() -- Line: 92; upvalues: u35 (ref)
    u35 = {}
end

local function resetFieldMap() -- Line: 95; upvalues: u37 (ref), Map (val)
    u37 = Map.new()
end

function v1.buildOperationNodeForField(a1)
    -- Line: 102
    -- upvalues: u35 (ref), u37 (ref), Map (val), getRootTypeNames (val), buildOperationAndCollectVariables (ref)
    -- upvalues: Boolean (val), Array (val)
    -- types: a1: table
    local schema = a1.schema
    local kind = a1.kind
    local field = a1.field
    local models = a1.models
    local ignore = if a1.ignore ~= nil then a1.ignore else {}
    local depthLimit = a1.depthLimit
    local circularReferenceDepth = a1.circularReferenceDepth
    local argNames = a1.argNames
    local selectedFields = if a1.selectedFields ~= nil then a1.selectedFields else true
    u35 = {}
    u37 = Map.new()
    local v1 = getRootTypeNames(schema)
    local v2 = buildOperationAndCollectVariables
    local v3 = {schema = schema, fieldName = field, kind = kind}
    v3.models = if not Boolean.toJSBoolean(models) then {} else models
    v3.ignore = ignore
    v3.depthLimit = if not Boolean.toJSBoolean(depthLimit) then (1 / 0) else depthLimit
    v3.circularReferenceDepth = Boolean.toJSBoolean(circularReferenceDepth) and circularReferenceDepth
        or 1
    v3.argNames = argNames
    v3.selectedFields = selectedFields
    v3.rootTypeNames = v1
    v2 = v2(v3)
    v2.variableDefinitions = Array.concat(
        {},
        u35
    )
    u35 = {}
    u37 = Map.new()

    return v2
end

function buildOperationAndCollectVariables(a1)
    -- Line: 174
    -- upvalues: getDefinedRootType (val), Array (val), resolveVariable (ref), u35 (ref), Kind (val), resolveField (ref)
    -- types: a1: table
    local schema = a1.schema
    local fieldName = a1.fieldName
    local kind = a1.kind
    local models = a1.models
    local ignore = a1.ignore
    local depthLimit = a1.depthLimit
    local circularReferenceDepth = a1.circularReferenceDepth
    local argNames = a1.argNames
    local selectedFields = a1.selectedFields
    local rootTypeNames = a1.rootTypeNames
    local v1 = getDefinedRootType(schema, kind)
    local v2 = v1:getFields():get(fieldName)
    local v3 = ("%s_%s"):format(tostring(fieldName), (tostring(kind)))

    if v2 and v2.args then
        local name, v4
        local v5 = nil
        local v6 = nil

        for i, j in v2.args, v5, v6 do
            name = j.name

            if not argNames or Array.includes(argNames, name) then
                v4 = resolveVariable(j, name)
                table.insert(u35, v4)
            end
        end
    end

    return {
        kind = Kind.OPERATION_DEFINITION,
        operation = kind,
        name = {kind = Kind.NAME, value = v3},
        variableDefinitions = {},
        selectionSet = {
            kind = Kind.SELECTION_SET,
            selections = {
                resolveField({
                    firstCall = true,
                    depth = 0,
                    type = v1,
                    field = v2,
                    models = models,
                    path = {},
                    ancestors = {},
                    ignore = ignore,
                    depthLimit = depthLimit,
                    circularReferenceDepth = circularReferenceDepth,
                    schema = schema,
                    argNames = argNames,
                    selectedFields = selectedFields,
                    rootTypeNames = rootTypeNames,
                }),
            },
        },
    }
end

function resolveSelectionSet(a1)
    -- Line: 259
    -- upvalues: Boolean (val), isUnionType (val), Kind (val), Array (val), hasCircularRef (ref)
    -- upvalues: resolveSelectionSet (val), u34 (val), isInterfaceType (val), isObjectType (val), getNamedType (val)
    -- upvalues: resolveField (ref), Object (val)
    -- types: a1: table
    local v1
    local parent = a1.parent
    local type = a1.type
    local models = a1.models
    local firstCall = a1.firstCall
    local path = a1.path
    local ancestors = a1.ancestors
    local ignore = a1.ignore
    local depthLimit = a1.depthLimit
    local circularReferenceDepth = a1.circularReferenceDepth
    local schema = a1.schema
    local depth = a1.depth
    local argNames = a1.argNames
    local selectedFields = a1.selectedFields
    local rootTypeNames = a1.rootTypeNames

    if typeof(selectedFields) == "boolean" and depthLimit < depth then
        return
    end

    if Boolean.toJSBoolean(isUnionType(type)) then
        v1 = type:getTypes()
        return {
            kind = Kind.SELECTION_SET,
            selections = Array.filter(
                Array.map(
                    Array.filter(
                        v1,
                        function(a1)
                            -- Line: 305
                            -- upvalues: hasCircularRef (upval), Array (upval), ancestors (val)
                            -- upvalues: circularReferenceDepth (val)
                            return not hasCircularRef(
                                Array.concat(
                                    {},
                                    ancestors,
                                    {a1}
                                ),
                                {depth = circularReferenceDepth}
                            )
                        end
                    ),
                    function(a1)
                        -- Line: 319
                        -- upvalues: Kind (upval), resolveSelectionSet (upval), type (val), models (val), path (val)
                        -- upvalues: ancestors (val), ignore (val), depthLimit (val), circularReferenceDepth (val)
                        -- upvalues: schema (val), depth (val), argNames (val), selectedFields (val)
                        -- upvalues: rootTypeNames (val)
                        return {
                            kind = Kind.INLINE_FRAGMENT,
                            typeCondition = {
                                kind = Kind.NAMED_TYPE,
                                name = {kind = Kind.NAME, value = a1.name},
                            },
                            selectionSet = resolveSelectionSet({
                                parent = type,
                                type = a1,
                                models = models,
                                path = path,
                                ancestors = ancestors,
                                ignore = ignore,
                                depthLimit = depthLimit,
                                circularReferenceDepth = circularReferenceDepth,
                                schema = schema,
                                depth = depth,
                                argNames = argNames,
                                selectedFields = selectedFields,
                                rootTypeNames = rootTypeNames,
                            }),
                        }
                    end
                ),
                function(a1) -- Line: 344; upvalues: u34 (upval)
                    local v1 = false

                    if typeof(a1) == "table" then
                        v1 = false

                        if a1.selectionSet ~= u34 then
                            v1 = false

                            if typeof(a1.selectionSet) == "table" then
                                v1 = false

                                if typeof(a1.selectionSet.selections) == "table" then
                                    v1 = #a1.selectionSet.selections > 0
                                end
                            end
                        end
                    end

                    return v1
                end
            ),
        }
    end

    if Boolean.toJSBoolean(isInterfaceType(type)) then
        v1 = Array.filter(
            schema:getTypeMap():values(),
            function(a1) -- Line: 376; upvalues: isObjectType (upval), Boolean (upval), Array (upval), type (val)
                local v1 = isObjectType(a1)

                if Boolean.toJSBoolean(v1) then
                    return (Array.includes(a1:getInterfaces(), type))
                end

                return v1
            end
        )
        return {
            kind = Kind.SELECTION_SET,
            selections = Array.filter(
                Array.map(
                    Array.filter(
                        v1,
                        function(a1)
                            -- Line: 387
                            -- upvalues: hasCircularRef (upval), Array (upval), ancestors (val)
                            -- upvalues: circularReferenceDepth (val)
                            return not hasCircularRef(
                                Array.concat(
                                    {},
                                    ancestors,
                                    {a1}
                                ),
                                {depth = circularReferenceDepth}
                            )
                        end
                    ),
                    function(a1)
                        -- Line: 401
                        -- upvalues: Kind (upval), resolveSelectionSet (upval), type (val), models (val), path (val)
                        -- upvalues: ancestors (val), ignore (val), depthLimit (val), circularReferenceDepth (val)
                        -- upvalues: schema (val), depth (val), argNames (val), selectedFields (val)
                        -- upvalues: rootTypeNames (val)
                        return {
                            kind = Kind.INLINE_FRAGMENT,
                            typeCondition = {
                                kind = Kind.NAMED_TYPE,
                                name = {kind = Kind.NAME, value = a1.name},
                            },
                            selectionSet = resolveSelectionSet({
                                parent = type,
                                type = a1,
                                models = models,
                                path = path,
                                ancestors = ancestors,
                                ignore = ignore,
                                depthLimit = depthLimit,
                                circularReferenceDepth = circularReferenceDepth,
                                schema = schema,
                                depth = depth,
                                argNames = argNames,
                                selectedFields = selectedFields,
                                rootTypeNames = rootTypeNames,
                            }),
                        }
                    end
                ),
                function(a1) -- Line: 426; upvalues: u34 (upval)
                    if typeof(a1) == "table"
                        and a1.selectionSet ~= u34
                        and typeof(a1.selectionSet) == "table"
                        and typeof(a1.selectionSet.selections) == "table" then
                        return #a1.selectionSet.selections > 0
                    end

                    return false
                end
            ),
        }
    end

    local toJSBoolean = Boolean.toJSBoolean
    local v2 = isObjectType(type)

    if not toJSBoolean(if not Boolean.toJSBoolean(v2) then v2 else not Boolean.toJSBoolean(rootTypeNames:has(type.name))) then
        return nil
    end

    v1 = Array.includes(ignore, type.name)
    local v3 = Boolean.toJSBoolean(v1) and v1
        or Array.includes(ignore, ("%s.%s"):format(parent.name, (tostring(path[#path]))))
    v2 = Array.includes(models, type.name)
    local toJSBoolean_3 = Boolean.toJSBoolean
    local v4 = not Boolean.toJSBoolean(firstCall) and v2

    if toJSBoolean_3(if not Boolean.toJSBoolean(v4) then v4 else not Boolean.toJSBoolean(v3)) then
        return {
            kind = Kind.SELECTION_SET,
            selections = {{kind = Kind.FIELD, name = {value = "id", kind = Kind.NAME}}},
        }
    end

    local u188 = type:getFields()

    return {
        kind = Kind.SELECTION_SET,
        selections = Array.filter(
            Array.map(
                Array.filter(
                    u188:keys(),
                    function(a1)
                        -- Line: 504
                        -- upvalues: hasCircularRef (upval), Array (upval), ancestors (val), getNamedType (upval)
                        -- upvalues: u188 (val), circularReferenceDepth (val)
                        return not hasCircularRef(
                            Array.concat(
                                {},
                                ancestors,
                                {getNamedType(u188:get(a1).type)}
                            ),
                            {depth = circularReferenceDepth}
                        )
                    end
                ),
                function(a1)
                    -- Line: 517
                    -- upvalues: selectedFields (val), Boolean (upval), resolveField (upval), type (val), u188 (val)
                    -- upvalues: models (val), Array (upval), path (val), ancestors (val), ignore (val)
                    -- upvalues: depthLimit (val), circularReferenceDepth (val), schema (val), depth (val)
                    -- upvalues: argNames (val), rootTypeNames (val), u34 (upval)
                    local v1 = if typeof(selectedFields) ~= "table" then
                        true
                    else
                        selectedFields[tostring(a1)]

                    if Boolean.toJSBoolean(v1) then
                        return resolveField({
                            type = type,
                            field = u188:get(a1),
                            models = models,
                            path = Array.concat(
                                {},
                                path,
                                {a1}
                            ),
                            ancestors = ancestors,
                            ignore = ignore,
                            depthLimit = depthLimit,
                            circularReferenceDepth = circularReferenceDepth,
                            schema = schema,
                            depth = depth,
                            argNames = argNames,
                            selectedFields = v1,
                            rootTypeNames = rootTypeNames,
                        })
                    end

                    return u34
                end
            ),
            function(a1) -- Line: 552; upvalues: u34 (upval), Array (upval), Object (upval), Boolean (upval)
                if a1 ~= nil and a1 ~= u34 then
                    if Array.indexOf(Object.keys(a1), "selectionSet") == -1 then
                        return true
                    end

                    return Boolean.toJSBoolean(if typeof(a1.selectionSet) ~= "table" then nil else if typeof(a1.selectionSet.selections) ~= "table" then nil else #a1.selectionSet.selections)
                end

                return false
            end
        ),
    }
end

function resolveVariable(a1, a2)
    -- Line: 592
    -- upvalues: Boolean (val), isListType (val), Kind (val), isNonNullType (val)
    -- types: a2: string?
    local resolveVariableType

    function resolveVariableType(a1)
        -- Line: 599
        -- upvalues: Boolean (upval), isListType (upval), Kind (upval), resolveVariableType (val), isNonNullType (upval)
        if Boolean.toJSBoolean(isListType(a1)) then
            return {kind = Kind.LIST_TYPE, type = resolveVariableType(a1.ofType)}
        end

        if Boolean.toJSBoolean(isNonNullType(a1)) then
            return {kind = Kind.NON_NULL_TYPE, type = resolveVariableType(a1.ofType)}
        end

        return {kind = Kind.NAMED_TYPE, name = {kind = Kind.NAME, value = a1.name}}
    end

    local v1 = {kind = Kind.VARIABLE_DEFINITION}
    local v2 = {kind = Kind.VARIABLE}
    local v3 = {kind = Kind.NAME}
    v3.value = Boolean.toJSBoolean(a2) and a2 or a1.name
    v2.name = v3
    v1.variable = v2
    v1.type = resolveVariableType(a1.type)

    return v1
end

local function getArgumentName(a1, a2) -- Line: 622; upvalues: Array (val); types: a1: string
    return Array.join(
        Array.concat(
            {},
            a2,
            {a1}
        ),
        "_"
    )
end

function resolveField(a1)
    -- Line: 646
    -- upvalues: getNamedType (val), Boolean (val), Array (val), getArgumentName (val), isNonNullType (val)
    -- upvalues: resolveVariable (ref), u35 (ref), Kind (val), u37 (ref), isScalarType (val), isEnumType (val)
    -- upvalues: resolveSelectionSet (val), Object (val), u34 (val)
    -- types: a1: table
    local type = a1.type
    local field = a1.field
    local models = a1.models
    local firstCall = a1.firstCall
    local path = a1.path
    local ancestors = a1.ancestors
    local ignore = a1.ignore
    local depthLimit = a1.depthLimit
    local circularReferenceDepth = a1.circularReferenceDepth
    local schema = a1.schema
    local depth = a1.depth
    local argNames = a1.argNames
    local selectedFields = a1.selectedFields
    local rootTypeNames = a1.rootTypeNames
    local v1 = getNamedType(field.type)
    local v2 = {}
    local u19 = false

    if Boolean.toJSBoolean(field.args) and #field.args ~= 0 then
        v2 = Array.filter(
            Array.map(
                field.args,
                function(a1)
                    -- Line: 686
                    -- upvalues: getArgumentName (upval), path (val), argNames (val), Array (upval), Boolean (upval)
                    -- upvalues: isNonNullType (upval), u19 (ref), firstCall (val), resolveVariable (upval), u35 (upval)
                    -- upvalues: Kind (upval)
                    local v1 = getArgumentName(a1.name, path)

                    if if not argNames then
                        Boolean.toJSBoolean(argNames)
                    else
                        not Array.includes(argNames, v1) then
                        if Boolean.toJSBoolean(isNonNullType(a1.type)) then
                            u19 = true
                        end

                        return nil
                    end

                    if not Boolean.toJSBoolean(firstCall) then
                        local v2 = resolveVariable(a1, v1)
                        table.insert(u35, v2)
                    end

                    return {
                        kind = Kind.ARGUMENT,
                        name = {kind = Kind.NAME, value = a1.name},
                        value = {
                            kind = Kind.VARIABLE,
                            name = {
                                kind = Kind.NAME,
                                value = getArgumentName(a1.name, path),
                            },
                        },
                    }
                end
            ),
            Boolean.toJSBoolean
        )
    end

    if Boolean.toJSBoolean(u19) then
        return nil
    end

    local v3 = Array.concat(
        {},
        path,
        {field.name}
    )
    local v4 = Array.join(v3, ".")
    local name = field.name
    local toJSBoolean = Boolean.toJSBoolean
    local v5 = u37:has(v4)

    if toJSBoolean(if not Boolean.toJSBoolean(v5) then v5 else (u37:get(v4)) ~= tostring(field.type)) then
        name = name .. (tostring(field.type):gsub("!", "NonNull"))
    end

    u37:set(v4, (tostring(field.type)))

    if not Boolean.toJSBoolean(isScalarType(v1))
        and not Boolean.toJSBoolean(isEnumType(v1)) then
        local v6 = resolveSelectionSet({
            parent = type,
            type = v1,
            models = models,
            firstCall = firstCall,
            path = v3,
            ancestors = Array.concat(
                {},
                ancestors,
                {type}
            ),
            ignore = ignore,
            depthLimit = depthLimit,
            circularReferenceDepth = circularReferenceDepth,
            schema = schema,
            depth = depth + 1,
            argNames = argNames,
            selectedFields = selectedFields,
            rootTypeNames = rootTypeNames,
        })
        local v7 = if not Boolean.toJSBoolean(v6) then nil else v6
        local assign = Object.assign
        local v8 = {kind = Kind.FIELD}
        v8.name = {kind = Kind.NAME, value = field.name}
        local v9 = false

        if name ~= field.name then
            v9 = {alias = {kind = Kind.NAME, value = name}}
        end

        return (assign(
            {},
            v8,
            v9,
            {selectionSet = Boolean.toJSBoolean(v7) and v7 or u34, arguments = v2}
        ))
    end

    local assign_2 = Object.assign
    v5 = {kind = Kind.FIELD, name = {kind = Kind.NAME, value = field.name}}
    local v10 = false

    if name ~= field.name then
        v10 = {alias = {kind = Kind.NAME, value = name}}
    end

    return (assign_2(
        {},
        v5,
        v10,
        {arguments = v2}
    ))
end

function hasCircularRef(a1, a2)
    -- Line: 782
    -- upvalues: Boolean (val), isScalarType (val), Array (val)
    -- types: a2: table?
    local v1 = if a2 == nil then {depth = 1} else a2
    local u6 = a1[#a1]

    if Boolean.toJSBoolean(isScalarType(u6)) then
        return false
    end

    return v1.depth
        < #(Array.filter(
            a1,
            function(a1) -- Line: 798; upvalues: u6 (val)
                return a1.name == u6.name
            end
        ))
end

return v1