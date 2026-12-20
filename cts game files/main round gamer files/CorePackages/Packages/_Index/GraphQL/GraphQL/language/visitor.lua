-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.visitor
-- Decompile time: 16.51 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local inspect = require(Parent.jsutils.inspect).inspect

require(Parent.language.ast)

local isNode = (require(script.Parent.ast)).isNode
local u24 = {
    Name = {},
    Document = {"definitions"},
    OperationDefinition = {"name", "variableDefinitions", "directives", "selectionSet"},
    VariableDefinition = {"variable", "type", "defaultValue", "directives"},
    Variable = {"name"},
    SelectionSet = {"selections"},
    Field = {"alias", "name", "arguments", "directives", "selectionSet"},
    Argument = {"name", "value"},
    FragmentSpread = {"name", "directives"},
    InlineFragment = {"typeCondition", "directives", "selectionSet"},
    FragmentDefinition = {"name", "variableDefinitions", "typeCondition", "directives", "selectionSet"},
    IntValue = {},
    FloatValue = {},
    StringValue = {},
    BooleanValue = {},
    NullValue = {},
    EnumValue = {},
    ListValue = {"values"},
    ObjectValue = {"fields"},
    ObjectField = {"name", "value"},
    Directive = {"name", "arguments"},
    NamedType = {"name"},
    ListType = {"type"},
    NonNullType = {"type"},
    SchemaDefinition = {"description", "directives", "operationTypes"},
    OperationTypeDefinition = {"type"},
    ScalarTypeDefinition = {"description", "name", "directives"},
    ObjectTypeDefinition = {"description", "name", "interfaces", "directives", "fields"},
    FieldDefinition = {"description", "name", "arguments", "type", "directives"},
    InputValueDefinition = {"description", "name", "type", "defaultValue", "directives"},
    InterfaceTypeDefinition = {"description", "name", "interfaces", "directives", "fields"},
    UnionTypeDefinition = {"description", "name", "directives", "types"},
    EnumTypeDefinition = {"description", "name", "directives", "values"},
    EnumValueDefinition = {"description", "name", "directives"},
    InputObjectTypeDefinition = {"description", "name", "directives", "fields"},
    DirectiveDefinition = {"description", "name", "arguments", "locations"},
    SchemaExtension = {"directives", "operationTypes"},
    ScalarTypeExtension = {"name", "directives"},
    ObjectTypeExtension = {"name", "interfaces", "directives", "fields"},
    InterfaceTypeExtension = {"name", "interfaces", "directives", "fields"},
    UnionTypeExtension = {"name", "directives", "types"},
    EnumTypeExtension = {"name", "directives", "values"},
    InputObjectTypeExtension = {"name", "directives", "fields"},
}
local u174 = Object.freeze({})
local null = require(Parent.luaUtils.null)
local getVisitFn = nil

function getVisitFn(a1, a2, a3) -- Line: 465; types: a1: table, a2: string, a3: boolean
    local v1 = a1[a2]

    if not v1 then
        local leave_2 = if not a3 then a1.enter else a1.leave

        if leave_2 then
            if type(leave_2) == "function" then
                return leave_2
            end

            local v2 = leave_2[a2]

            if type(v2) == "function" then
                return v2
            end
        end

        return
    end

    if not a3 and type(v1) == "function" then
        return v1
    end

    local leave = nil

    if typeof(v1) ~= "function" then
        leave = if not a3 then v1.enter else v1.leave
    end

    if type(leave) == "function" then
        return leave
    end
end

return {
    BREAK = u174,
    REMOVE = null,
    visit = function(a1, a2, a3)
        -- Line: 249
        -- upvalues: u24 (val), Array (val), null (val), isNode (val), inspect (val), getVisitFn (ref), u174 (val)
        -- types: a2: table, a3: table?
        local edits, inArray, index, keys, prev, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local dispatch = 0

        while true do
            if dispatch < 42 then
                if dispatch < 16 then
                    if dispatch < 8 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    v13 = a3
                                    dispatch = if v13 then 2 else 1
                                else
                                    v13 = u24
                                    dispatch = 2
                                end
                            elseif dispatch < 3 then
                                prev = nil
                                inArray = Array.isArray(a1)
                                keys = {a1}
                                index = 0
                                edits = {}
                                v3 = nil
                                v4 = {}
                                v5 = {}
                                v6 = a1
                                dispatch = 3
                            else
                                index = index + 1
                                dispatch = if index == #keys + 1 then 5 else 4
                            end
                        elseif dispatch < 6 then
                            v7 = not (dispatch < 5)
                            dispatch = 6
                        elseif dispatch < 7 then
                            v8 = v7
                            dispatch = if not v8 then 10 else 7
                        else
                            dispatch = if #edits ~= 0 then 9 else 8
                        end
                    elseif dispatch < 12 then
                        if not (dispatch < 10) then
                            dispatch = if dispatch < 11 then
                                if not v7 then 30 else 11
                            else
                                if #v5 ~= 0 then 13 else 12
                        else
                            v8 = not (dispatch < 9)
                            dispatch = 10
                        end
                    elseif dispatch < 14 then
                        v2 = if dispatch < 13 then nil else v4[#v4]
                        dispatch = 14
                    elseif dispatch < 15 then
                        v14 = v3
                        v3 = table.remove(v5)
                        dispatch = if not v8 then 29 else 15
                    else
                        dispatch = if not inArray then 17 else 16
                    end
                elseif dispatch < 33 then
                    if dispatch < 29 then
                        if dispatch < 20 then
                            if dispatch < 17 then
                                v14 = Array.slice(v14)
                                dispatch = 21
                            else
                                v9 = {}
                                local dispatchExit = nil

                                for k2 in pairs(v14) do
                                    local dispatch2 = 18

                                    while true do
                                        v9[k2] = v14[k2]
                                        break
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                dispatch = 20
                            end
                        elseif dispatch < 21 then
                            v14 = v9
                            dispatch = 21
                        else
                            v9 = 0
                            v10 = #edits
                            local dispatchExit2 = nil

                            for j = 1, v10 do
                                local dispatch3 = 22

                                while true do
                                    if not (dispatch3 < 25) then
                                        if not (dispatch3 < 26) then
                                            if not (dispatch3 < 27) then
                                                v14[v11] = v12
                                                break
                                            end

                                            Array.splice(v14, v11, 1)

                                            v9 = v9 + 1
                                            break
                                        end

                                        dispatch3 = if v12 ~= nil then 27 else 26
                                    elseif dispatch3 < 23 then
                                        v11 = edits[j][1]
                                        v12 = edits[j][2]
                                        dispatch3 = if not inArray then 24 else 23
                                    elseif dispatch3 < 24 then
                                        v11 = v11 - v9
                                        dispatch3 = 24
                                    else
                                        dispatch3 = if not inArray then 27 else 25
                                    end
                                end

                                if dispatchExit2 then
                                    break
                                end
                            end

                            if not dispatchExit2 then end

                            dispatch = 29
                        end
                    elseif dispatch < 31 then
                        if dispatch < 30 then
                            index = prev.index
                            keys = prev.keys
                            edits = prev.edits
                            inArray = prev.inArray
                            prev = prev.prev
                            dispatch = 42
                        else
                            dispatch = if not v3 then 34 else 31
                        end
                    elseif dispatch < 32 then
                        dispatch = if not inArray then 33 else 32
                    else
                        v2 = index
                        dispatch = 35
                    end
                elseif dispatch < 37 then
                    if dispatch < 35 then
                        v2 = if dispatch < 34 then keys[index] else nil
                        dispatch = 35
                    elseif dispatch < 36 then
                        dispatch = if not v3 then 37 else 36
                    else
                        v14 = v3[v2]
                        dispatch = 38
                    end
                elseif dispatch < 39 then
                    if dispatch < 38 then
                        v14 = v6
                        dispatch = 38
                    else
                        dispatch = if v14 == nil then 72 else 39
                    end
                elseif dispatch < 40 then
                    dispatch = if v14 == null then 72 else 40
                elseif dispatch < 41 then
                    dispatch = if not v3 then 42 else 41
                else
                    table.insert(v4, v2)

                    dispatch = 42
                end
            elseif dispatch < 60 then
                if dispatch < 51 then
                    if dispatch < 46 then
                        if dispatch < 44 then
                            if dispatch < 43 then
                                v9 = nil
                                dispatch = if Array.isArray(v14) then 59 else 43
                            else
                                dispatch = if isNode(v14) then 45 else 44
                            end
                        elseif dispatch < 45 then
                            error("Invalid AST Node: " .. (inspect(v14)) .. ".")

                            dispatch = 45
                        else
                            v10 = getVisitFn(v1, v14.kind, v7)
                            dispatch = if not v10 then 59 else 46
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            v9 = v10(v1, v14, v2, v3, v4, v5)
                            dispatch = if v9 == u174 then 74 else 47
                        else
                            dispatch = if v9 ~= false then 51 else 48
                        end
                    elseif dispatch < 49 then
                        dispatch = if v7 then 59 else 49
                    else
                        table.remove(v4)

                        dispatch = 72
                    end
                elseif dispatch < 55 then
                    if dispatch < 53 then
                        dispatch = if dispatch < 52 then
                            if v9 ~= nil then 53 else 52
                        else
                            if v9 ~= null then 59 else 53
                    elseif dispatch < 54 then
                        dispatch = if v9 ~= null then 55 else 54
                    else
                        v9 = nil
                        dispatch = 55
                    end
                elseif dispatch < 57 then
                    if dispatch < 56 then
                        table.insert(
                            edits,
                            {v2, v9}
                        )

                        dispatch = if v7 then 59 else 56
                    else
                        dispatch = if not isNode(v9) then 58 else 57
                    end
                elseif dispatch < 58 then
                    v14 = v9
                    dispatch = 59
                elseif dispatch < 59 then
                    table.remove(v4)

                    dispatch = 72
                else
                    dispatch = if v9 ~= nil then 62 else 60
                end
            elseif dispatch < 68 then
                if dispatch < 64 then
                    if dispatch < 62 then
                        if dispatch < 61 then
                            dispatch = if not v8 then 62 else 61
                        else
                            table.insert(
                                edits,
                                {v2, v14}
                            )

                            dispatch = 62
                        end
                    elseif dispatch < 63 then
                        dispatch = if not v7 then 64 else 63
                    else
                        table.remove(v4)

                        dispatch = 72
                    end
                elseif dispatch < 66 then
                    if dispatch < 65 then
                        prev = {
                            inArray = inArray,
                            index = index,
                            keys = keys,
                            edits = edits,
                            prev = prev,
                        }
                        inArray = Array.isArray(v14)
                        dispatch = if not inArray then 66 else 65
                    else
                        keys = v14
                        dispatch = 69
                    end
                elseif dispatch < 67 then
                    v10 = v13[v14.kind]
                    dispatch = if v10 then 68 else 67
                else
                    v10 = {}
                    dispatch = 68
                end
            elseif dispatch < 72 then
                if dispatch < 70 then
                    if dispatch < 69 then
                        keys = v10
                        dispatch = 69
                    else
                        index = 0
                        edits = {}
                        dispatch = if not v3 then 71 else 70
                    end
                elseif dispatch < 71 then
                    table.insert(v5, v3)

                    dispatch = 71
                else
                    v3 = v14
                    dispatch = 72
                end
            elseif dispatch < 74 then
                dispatch = if dispatch < 73 then if prev == nil then 74 else 73 else 3
            elseif dispatch < 75 then
                dispatch = if #edits == 0 then 76 else 75
            else
                if not (dispatch < 76) then
                    return v6
                end

                v6 = edits[#edits][2]
                dispatch = 76
            end
        end
    end,
    visitInParallel = function(a1) -- Line: 412; upvalues: getVisitFn (ref), u174 (val)
        local u1 = {}
        return {
            enter = function(a1_2, a2, ...) -- Line: 417; upvalues: a1 (val), u1 (val), getVisitFn (upval), u174 (upval)
                local v1, v2
                local v3 = #a1
                local v4 = a2

                for i = 1, v3 do
                    if u1[i] == nil then
                        v1 = getVisitFn(a1[i], v4.kind, false)

                        if v1 then
                            v2 = v1(a1[i], v4, ...)

                            if v2 == false then
                                u1[i] = v4
                            elseif v2 == u174 then
                                u1[i] = u174
                            elseif v2 ~= nil then
                                return v2
                            end
                        end
                    end
                end
            end,
            leave = function(a1_2, ...) -- Line: 439; upvalues: a1 (val), u1 (val), getVisitFn (upval), u174 (upval)
                local v1, v2
                local v3 = ...
                local v4 = #a1

                for i = 1, v4 do
                    if u1[i] == nil then
                        v1 = getVisitFn(a1[i], v3.kind, true)

                        if v1 then
                            v2 = v1(a1[i], ...)

                            if v2 == u174 then
                                u1[i] = u174
                            elseif v2 ~= nil and v2 ~= false then
                                return v2
                            end
                        end
                    elseif u1[i] == v3 then
                        u1[i] = nil
                    end
                end
            end,
        }
    end,
    getVisitFn = getVisitFn,
    QueryDocumentKeys = u24,
}