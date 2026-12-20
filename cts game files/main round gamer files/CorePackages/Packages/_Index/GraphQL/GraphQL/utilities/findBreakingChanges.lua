-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.findBreakingChanges
-- Decompile time: 36.40 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local keyMapOrdered = require(Parent_2.luaUtils.keyMapOrdered).keyMapOrdered
local jsutils = Parent_2.jsutils
local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local naturalCompare = require(jsutils.naturalCompare).naturalCompare
local language = Parent_2.language
local print = require(language.printer).print
local visit = require(language.visitor).visit

require(language.ast)

local type = Parent_2.type
require(type.schema)

local definition = require(type.definition)
local isSpecifiedScalarType = require(type.scalars).isSpecifiedScalarType
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local isNonNullType = definition.isNonNullType
local isListType = definition.isListType
local isNamedType = definition.isNamedType
local isRequiredArgument = definition.isRequiredArgument
local isRequiredInputField = definition.isRequiredInputField
local astFromValue = require(script.Parent.astFromValue).astFromValue
local findSchemaChanges = nil
local findTypeChanges = nil
local findDirectiveChanges = nil
local diff = nil
local findEnumTypeChanges = nil
local findUnionTypeChanges = nil
local findInputObjectTypeChanges = nil
local findFieldChanges = nil
local findImplementedInterfacesChanges = nil
local typeKindName = nil
local isChangeSafeForInputObjectFieldOrFieldArg = nil
local findArgChanges = nil
local isChangeSafeForObjectOrInterfaceField = nil
local stringifyValue = nil
local u83 = Object.freeze({
    TYPE_REMOVED = "TYPE_REMOVED",
    TYPE_CHANGED_KIND = "TYPE_CHANGED_KIND",
    TYPE_REMOVED_FROM_UNION = "TYPE_REMOVED_FROM_UNION",
    VALUE_REMOVED_FROM_ENUM = "VALUE_REMOVED_FROM_ENUM",
    REQUIRED_INPUT_FIELD_ADDED = "REQUIRED_INPUT_FIELD_ADDED",
    IMPLEMENTED_INTERFACE_REMOVED = "IMPLEMENTED_INTERFACE_REMOVED",
    FIELD_REMOVED = "FIELD_REMOVED",
    FIELD_CHANGED_KIND = "FIELD_CHANGED_KIND",
    REQUIRED_ARG_ADDED = "REQUIRED_ARG_ADDED",
    ARG_REMOVED = "ARG_REMOVED",
    ARG_CHANGED_KIND = "ARG_CHANGED_KIND",
    DIRECTIVE_REMOVED = "DIRECTIVE_REMOVED",
    DIRECTIVE_ARG_REMOVED = "DIRECTIVE_ARG_REMOVED",
    REQUIRED_DIRECTIVE_ARG_ADDED = "REQUIRED_DIRECTIVE_ARG_ADDED",
    DIRECTIVE_REPEATABLE_REMOVED = "DIRECTIVE_REPEATABLE_REMOVED",
    DIRECTIVE_LOCATION_REMOVED = "DIRECTIVE_LOCATION_REMOVED",
})
local u86 = Object.freeze({
    VALUE_ADDED_TO_ENUM = "VALUE_ADDED_TO_ENUM",
    TYPE_ADDED_TO_UNION = "TYPE_ADDED_TO_UNION",
    OPTIONAL_INPUT_FIELD_ADDED = "OPTIONAL_INPUT_FIELD_ADDED",
    OPTIONAL_ARG_ADDED = "OPTIONAL_ARG_ADDED",
    IMPLEMENTED_INTERFACE_ADDED = "IMPLEMENTED_INTERFACE_ADDED",
    ARG_DEFAULT_VALUE_CHANGE = "ARG_DEFAULT_VALUE_CHANGE",
})

function findSchemaChanges(a1, a2)
    -- Line: 146
    -- upvalues: Array (val), findTypeChanges (ref), findDirectiveChanges (ref)
    return Array.concat(findTypeChanges(a1, a2), findDirectiveChanges(a1, a2))
end

function findDirectiveChanges(a1, a2) -- Line: 156; upvalues: diff (ref), u83 (val), isRequiredArgument (val)
    local v1, v2, v3
    local v4 = {}
    local v5 = diff(a1:getDirectives(), a2:getDirectives())

    for i, v in ipairs(v5.removed) do
        table.insert(
            v4,
            {
                type = u83.DIRECTIVE_REMOVED,
                description = ("%s was removed."):format(v.name),
            }
        )
    end

    for i2, i3 in ipairs(v5.persisted) do
        v3 = i3[1]
        v1 = i3[2]
        v2 = diff(v3.args, v1.args)

        for i4, j in ipairs(v2.added) do
            if isRequiredArgument(j) then
                table.insert(
                    v4,
                    {
                        type = u83.REQUIRED_DIRECTIVE_ARG_ADDED,
                        description = ("A required arg %s on directive %s was added."):format(j.name, v3.name),
                    }
                )
            end
        end

        for i5, k in ipairs(v2.removed) do
            table.insert(
                v4,
                {
                    type = u83.DIRECTIVE_ARG_REMOVED,
                    description = ("%s was removed from %s."):format(k.name, v3.name),
                }
            )
        end

        if v3.isRepeatable and not v1.isRepeatable then
            table.insert(
                v4,
                {
                    type = u83.DIRECTIVE_REPEATABLE_REMOVED,
                    description = ("Repeatable flag was removed from %s."):format(v3.name),
                }
            )
        end

        for i6, n in ipairs(v3.locations) do
            if table.find(v1.locations, n) == nil then
                table.insert(
                    v4,
                    {
                        type = u83.DIRECTIVE_LOCATION_REMOVED,
                        description = ("%s was removed from %s."):format(n, v3.name),
                    }
                )
            end
        end
    end

    return v4
end

function findTypeChanges(a1, a2)
    -- Line: 215
    -- upvalues: diff (ref), u83 (val), isSpecifiedScalarType (val), isEnumType (val), findEnumTypeChanges (ref)
    -- upvalues: isUnionType (val), findUnionTypeChanges (ref), isInputObjectType (val)
    -- upvalues: findInputObjectTypeChanges (ref), isObjectType (val), Array (val), findFieldChanges (ref)
    -- upvalues: findImplementedInterfacesChanges (ref), isInterfaceType (val), typeKindName (ref)
    local _ipairs, _ipairs_2, v1, v2, v3, v4, v5, v6
    local dispatch = 0

    while true do
        if dispatch < 6 then
            v4 = {}
            v5 = diff(a1:getTypeMap():values(), a2:getTypeMap():values())
            local dispatchExit = nil

            for i35, i322 in ipairs(v5.removed) do
                local dispatch2 = 1

                while true do
                    if not (dispatch2 < 3) then
                        if not (dispatch2 < 4) then
                            v2.description = v3
                            table.insert(v4, v2)
                            break
                        end

                        v3 = ("%s was removed."):format(i322.name)
                        dispatch2 = 4
                    elseif dispatch2 < 2 then
                        v2 = {type = u83.TYPE_REMOVED}
                        dispatch2 = if not isSpecifiedScalarType(i322) then 3 else 2
                    else
                        v3 = ("Standard scalar %s was removed because it is not referenced anymore."):format(i322.name)
                        dispatch2 = if v3 then 4 else 3
                    end
                end

                if dispatchExit then
                    break
                end
            end

            dispatch = 6
        else
            if not (dispatch < 40) then
                return v4
            end

            local dispatchExit2 = nil

            for i36, i332 in ipairs(v5.persisted) do
                local dispatch3 = 7

                while true do
                    if dispatch3 < 24 then
                        if dispatch3 < 14 then
                            if dispatch3 < 9 then
                                if dispatch3 < 8 then
                                    v6 = i332[1]
                                    v1 = i332[2]
                                    dispatch3 = if not isEnumType(v6) then 13 else 8
                                else
                                    dispatch3 = if not isEnumType(v1) then 13 else 9
                                end
                            elseif dispatch3 < 12 then
                                local dispatchExit3 = nil

                                for i37, i342 in ipairs(findEnumTypeChanges(v6, v1)) do
                                    local dispatch4 = 10

                                    while true do
                                        table.insert(v4, i342)
                                        break
                                    end

                                    if dispatchExit3 then
                                        break
                                    end
                                end

                                dispatch3 = 12
                            elseif dispatch3 < 13 then
                                break
                            else
                                dispatch3 = if not isUnionType(v6) then 19 else 14
                            end
                        elseif dispatch3 < 19 then
                            if dispatch3 < 15 then
                                dispatch3 = if not isUnionType(v1) then 19 else 15
                            else
                                if not (dispatch3 < 18) then
                                    break
                                end

                                local dispatchExit4 = nil

                                for i38, i352 in ipairs(findUnionTypeChanges(v6, v1)) do
                                    local dispatch5 = 16

                                    while true do
                                        table.insert(v4, i352)
                                        break
                                    end

                                    if dispatchExit4 then
                                        break
                                    end
                                end

                                dispatch3 = 18
                            end
                        elseif dispatch3 < 20 then
                            dispatch3 = if not isInputObjectType(v6) then 25 else 20
                        elseif dispatch3 < 21 then
                            dispatch3 = if not isInputObjectType(v1) then 25 else 21
                        else
                            local dispatchExit5 = nil

                            for i39, i362 in ipairs(findInputObjectTypeChanges(v6, v1)) do
                                local dispatch6 = 22

                                while true do
                                    table.insert(v4, i362)
                                    break
                                end

                                if dispatchExit5 then
                                    break
                                end
                            end

                            dispatch3 = 24
                        end
                    elseif dispatch3 < 31 then
                        if dispatch3 < 26 then
                            if dispatch3 < 25 then
                                break
                            else
                                dispatch3 = if not isObjectType(v6) then 31 else 26
                            end
                        elseif dispatch3 < 27 then
                            dispatch3 = if not isObjectType(v1) then 31 else 27
                        else
                            if not (dispatch3 < 30) then
                                break
                            end

                            _ipairs = ipairs
                            local dispatchExit6 = nil

                            for i40, i372 in _ipairs(Array.concat(findFieldChanges(v6, v1), findImplementedInterfacesChanges(v6, v1))) do
                                local dispatch7 = 28

                                while true do
                                    table.insert(v4, i372)
                                    break
                                end

                                if dispatchExit6 then
                                    break
                                end
                            end

                            dispatch3 = 30
                        end
                    elseif dispatch3 < 36 then
                        if dispatch3 < 32 then
                            dispatch3 = if not isInterfaceType(v6) then 37 else 32
                        elseif dispatch3 < 33 then
                            dispatch3 = if not isInterfaceType(v1) then 37 else 33
                        else
                            _ipairs_2 = ipairs
                            local dispatchExit7 = nil

                            for i41, i382 in _ipairs_2(Array.concat(findFieldChanges(v6, v1), findImplementedInterfacesChanges(v6, v1))) do
                                local dispatch8 = 34

                                while true do
                                    table.insert(v4, i382)
                                    break
                                end

                                if dispatchExit7 then
                                    break
                                end
                            end

                            dispatch3 = 36
                        end
                    elseif dispatch3 < 37 then
                        break
                    else
                        if not (dispatch3 < 38) then
                            table.insert(
                                v4,
                                {
                                    type = u83.TYPE_CHANGED_KIND,
                                    description = ("%s changed from %s to %s."):format(v6.name, typeKindName(v6), (typeKindName(v1))),
                                }
                            )
                            break
                        end

                        if v6.new == v1.new then
                            break
                        else
                            dispatch3 = 38
                        end
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            dispatch = 40
        end
    end
end

function findInputObjectTypeChanges(a1, a2)
    -- Line: 284
    -- upvalues: diff (ref), isRequiredInputField (val), u83 (val), u86 (val)
    -- upvalues: isChangeSafeForInputObjectFieldOrFieldArg (ref)
    local v1, v2
    local v3 = {}
    local v4 = diff(a1:getFields():values(), a2:getFields():values())

    for i, v in ipairs(v4.added) do
        if not isRequiredInputField(v) then
            table.insert(
                v3,
                {
                    type = u86.OPTIONAL_INPUT_FIELD_ADDED,
                    description = ("An optional field %s on input type %s was added."):format(v.name, a1.name),
                }
            )
        else
            table.insert(
                v3,
                {
                    type = u83.REQUIRED_INPUT_FIELD_ADDED,
                    description = ("A required field %s on input type %s was added."):format(v.name, a1.name),
                }
            )
        end
    end

    for i2, i3 in ipairs(v4.removed) do
        table.insert(
            v3,
            {
                type = u83.FIELD_REMOVED,
                description = ("%s.%s was removed."):format(a1.name, i3.name),
            }
        )
    end

    for i4, j in ipairs(v4.persisted) do
        v2 = j[1]
        v1 = j[2]

        if not isChangeSafeForInputObjectFieldOrFieldArg(v2.type, v1.type) then
            table.insert(
                v3,
                {
                    type = u83.FIELD_CHANGED_KIND,
                    description = ("%s.%s changed type from %s to %s."):format(a1.name, v2.name, tostring(v2.type), (tostring(v1.type))),
                }
            )
        end
    end

    return v3
end

function findUnionTypeChanges(a1, a2) -- Line: 339; upvalues: diff (ref), u86 (val), u83 (val)
    local v1 = {}
    local v2 = diff(a1:getTypes(), a2:getTypes())

    for i, v in ipairs(v2.added) do
        table.insert(
            v1,
            {
                type = u86.TYPE_ADDED_TO_UNION,
                description = ("%s was added to union type %s."):format(v.name, a1.name),
            }
        )
    end

    for i2, i3 in ipairs(v2.removed) do
        table.insert(
            v1,
            {
                type = u83.TYPE_REMOVED_FROM_UNION,
                description = ("%s was removed from union type %s."):format(i3.name, a1.name),
            }
        )
    end

    return v1
end

function findEnumTypeChanges(a1, a2) -- Line: 368; upvalues: diff (ref), u86 (val), u83 (val)
    local v1 = {}
    local v2 = diff(a1:getValues(), a2:getValues())

    for i, v in ipairs(v2.added) do
        table.insert(
            v1,
            {
                type = u86.VALUE_ADDED_TO_ENUM,
                description = ("%s was added to enum type %s."):format(v.name, a1.name),
            }
        )
    end

    for i2, i3 in ipairs(v2.removed) do
        table.insert(
            v1,
            {
                type = u83.VALUE_REMOVED_FROM_ENUM,
                description = ("%s was removed from enum type %s."):format(i3.name, a1.name),
            }
        )
    end

    return v1
end

function findImplementedInterfacesChanges(a1, a2) -- Line: 390; upvalues: diff (ref), u86 (val), u83 (val)
    local v1 = {}
    local v2 = diff(a1:getInterfaces(), a2:getInterfaces())

    for i, v in ipairs(v2.added) do
        table.insert(
            v1,
            {
                type = u86.IMPLEMENTED_INTERFACE_ADDED,
                description = ("%s added to interfaces implemented by %s."):format(v.name, a1.name),
            }
        )
    end

    for i2, i3 in ipairs(v2.removed) do
        table.insert(
            v1,
            {
                type = u83.IMPLEMENTED_INTERFACE_REMOVED,
                description = ("%s no longer implements interface %s."):format(a1.name, i3.name),
            }
        )
    end

    return v1
end

function findFieldChanges(a1, a2)
    -- Line: 420
    -- upvalues: diff (ref), u83 (val), findArgChanges (ref), isChangeSafeForObjectOrInterfaceField (ref)
    local v1, v2
    local v3 = {}
    local v4 = diff(a1:getFields():values(), a2:getFields():values())

    for i, v in ipairs(v4.removed) do
        table.insert(
            v3,
            {
                type = u83.FIELD_REMOVED,
                description = ("%s.%s was removed."):format(a1.name, v.name),
            }
        )
    end

    local v5 = a1

    for i2, i3 in ipairs(v4.persisted) do
        v2 = i3[1]
        v1 = i3[2]

        for i4, j in ipairs(findArgChanges(v5, v2, v1)) do
            table.insert(v3, j)
        end

        if not isChangeSafeForObjectOrInterfaceField(v2.type, v1.type) then
            table.insert(
                v3,
                {
                    type = u83.FIELD_CHANGED_KIND,
                    description = (("%s.%s changed type from "):format(v5.name, v2.name))
                        .. ("%s to %s."):format(tostring(v2.type), (tostring(v1.type))),
                }
            )
        end
    end

    return v3
end

function findArgChanges(a1, a2, a3)
    -- Line: 461
    -- upvalues: diff (ref), u83 (val), isChangeSafeForInputObjectFieldOrFieldArg (ref), u86 (val), stringifyValue (ref)
    -- upvalues: isRequiredArgument (val)
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = diff(a2.args, a3.args)

    for i, v in ipairs(v6.removed) do
        table.insert(
            v5,
            {
                type = u83.ARG_REMOVED,
                description = ("%s.%s arg %s was removed."):format(a1.name, a2.name, v.name),
            }
        )
    end

    for i2, i3 in ipairs(v6.persisted) do
        v1 = i3[1]
        v2 = i3[2]

        if not isChangeSafeForInputObjectFieldOrFieldArg(v1.type, v2.type) then
            table.insert(
                v5,
                {
                    type = u83.ARG_CHANGED_KIND,
                    description = (("%s.%s arg %s has changed type from "):format(a1.name, a2.name, v1.name))
                        .. ("%s to %s."):format(tostring(v1.type), (tostring(v2.type))),
                }
            )
        elseif v1.defaultValue ~= nil then
            if v2.defaultValue ~= nil then
                v3 = stringifyValue(v1.defaultValue, v1.type)
                v4 = stringifyValue(v2.defaultValue, v2.type)

                if v3 ~= v4 then
                    table.insert(
                        v5,
                        {
                            type = u86.ARG_DEFAULT_VALUE_CHANGE,
                            description = ("%s.%s arg %s has changed defaultValue from %s to %s."):format(a1.name, a2.name, v1.name, v3, v4),
                        }
                    )
                end
            else
                table.insert(
                    v5,
                    {
                        type = u86.ARG_DEFAULT_VALUE_CHANGE,
                        description = ("%s.%s arg %s defaultValue was removed."):format(a1.name, a2.name, v1.name),
                    }
                )
            end
        end
    end

    for i4, j in ipairs(v6.added) do
        if not isRequiredArgument(j) then
            table.insert(
                v5,
                {
                    type = u86.OPTIONAL_ARG_ADDED,
                    description = ("An optional arg %s on %s.%s was added."):format(j.name, a1.name, a2.name),
                }
            )
        else
            table.insert(
                v5,
                {
                    type = u83.REQUIRED_ARG_ADDED,
                    description = ("A required arg %s on %s.%s was added."):format(j.name, a1.name, a2.name),
                }
            )
        end
    end

    return v5
end

function isChangeSafeForObjectOrInterfaceField(a1, a2)
    -- Line: 550
    -- upvalues: isListType (val), isChangeSafeForObjectOrInterfaceField (ref), isNonNullType (val), isNamedType (val)
    local v1

    if isListType(a1) then
        return isListType(a2) and isChangeSafeForObjectOrInterfaceField(a1.ofType, a2.ofType)
            or isNonNullType(a2) and isChangeSafeForObjectOrInterfaceField(a1, a2.ofType)
    end

    if isNonNullType(a1) then
        return isNonNullType(a2)
            and isChangeSafeForObjectOrInterfaceField(a1.ofType, a2.ofType)
    end

    if not isNamedType(a2) then
        v1 = isNonNullType(a2) and isChangeSafeForObjectOrInterfaceField(a1, a2.ofType)
    else
        v1 = true

        if a1.name ~= a2.name then
            v1 = isNonNullType(a2) and isChangeSafeForObjectOrInterfaceField(a1, a2.ofType)
        end
    end

    return v1
end

function isChangeSafeForInputObjectFieldOrFieldArg(a1, a2)
    -- Line: 572
    -- upvalues: isListType (val), isChangeSafeForInputObjectFieldOrFieldArg (ref), isNonNullType (val)
    -- upvalues: isNamedType (val)
    if isListType(a1) then
        return isListType(a2)
            and isChangeSafeForInputObjectFieldOrFieldArg(a1.ofType, a2.ofType)
    end

    if isNonNullType(a1) then
        return isNonNullType(a2)
            and isChangeSafeForInputObjectFieldOrFieldArg(a1.ofType, a2.ofType)
            or not isNonNullType(a2) and isChangeSafeForInputObjectFieldOrFieldArg(a1.ofType, a2)
    end

    return isNamedType(a2) and a1.name == a2.name
end

function typeKindName(a1)
    -- Line: 593
    -- upvalues: isScalarType (val), isObjectType (val), isInterfaceType (val), isUnionType (val), isEnumType (val)
    -- upvalues: isInputObjectType (val), invariant (val), inspect (val)
    if isScalarType(a1) then
        return "a Scalar type"
    end

    if isObjectType(a1) then
        return "an Object type"
    end

    if isInterfaceType(a1) then
        return "an Interface type"
    end

    if isUnionType(a1) then
        return "a Union type"
    end

    if isEnumType(a1) then
        return "an Enum type"
    end

    if isInputObjectType(a1) then
        return "an Input type"
    end

    invariant(false, "Unexpected type: " .. inspect(a1))

    return ""
end

function stringifyValue(a1, a2)
    -- Line: 620
    -- upvalues: astFromValue (val), invariant (val), visit (val), Array (val), naturalCompare (val), Object (val)
    -- upvalues: print (val)
    local v1 = astFromValue(a1, a2)
    invariant(v1 ~= nil)

    return print(
        (visit(
            v1,
            {
                ObjectValue = function(a1, a2) -- Line: 628; upvalues: Array (upval), naturalCompare (upval), Object (upval)
                    local v1 = Array.concat(
                        {},
                        a2.fields
                    )
                    Array.sort(
                        v1,
                        function(a1, a2) -- Line: 632; upvalues: naturalCompare (upval)
                            return naturalCompare(a1.name.value, a2.name.value)
                        end
                    )

                    return Object.assign(
                        {},
                        a2,
                        {fields = v1}
                    )
                end,
            }
        ))
    )
end

function diff(a1, a2) -- Line: 645; upvalues: keyMapOrdered (val)
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = {}
    local v5 = keyMapOrdered(
        a1,
        function(a1) -- Line: 656
            return a1.name
        end
    )
    local v6 = keyMapOrdered(
        a2,
        function(a1) -- Line: 659
            return a1.name
        end
    )

    for i, v in ipairs(a1) do
        v1 = v6:get(v.name)

        if v1 ~= nil then
            table.insert(
                v4,
                {v, v1}
            )
        else
            table.insert(v3, v)
        end
    end

    for i2, i3 in ipairs(a2) do
        if v5:get(i3.name) == nil then
            table.insert(v2, i3)
        end
    end

    return {added = v2, persisted = v4, removed = v3}
end

return {
    BreakingChangeType = u83,
    DangerousChangeType = u86,
    findBreakingChanges = function(a1, a2) -- Line: 122; upvalues: Array (val), findSchemaChanges (ref), u83 (val)
        return (Array.filter(
            findSchemaChanges(a1, a2),
            function(a1) -- Line: 126; upvalues: u83 (upval)
                return u83[a1.type] ~= nil
            end
        ))
    end,
    findDangerousChanges = function(a1, a2) -- Line: 136; upvalues: Array (val), findSchemaChanges (ref), u86 (val)
        return (Array.filter(
            findSchemaChanges(a1, a2),
            function(a1) -- Line: 140; upvalues: u86 (upval)
                return u86[a1.type] ~= nil
            end
        ))
    end,
}