-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.comments
-- Decompile time: 35.79 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}

require(script.Parent.types)

local GraphQL = require(Parent.GraphQL)
local visit = GraphQL.visit
local TokenKind = GraphQL.TokenKind

require(Parent.GraphQL)

local pushComment = nil
local isFieldDefinitionNode = nil
local getComment = nil
local getLeadingCommentBlock = nil
local dedentBlockStringValue = nil
local getBlockStringIndentation = nil
local isBlank = nil
local leadingWhitespace = nil
local String = LuauPolyfill.String
local u32 = {}

function v1.resetComments() -- Line: 62; upvalues: u32 (ref)
    u32 = {}
end

function v1.collectComment(a1) -- Line: 66; upvalues: pushComment (ref), Boolean (val), isFieldDefinitionNode (ref)
    local toJSBoolean, v1, v2, v3, value

    if (if typeof(a1.name) ~= "table" then nil else a1.name.value) == nil then
        return
    end

    pushComment(a1, value)

    local kind = a1.kind

    if kind == "EnumTypeDefinition" then
        if not Boolean.toJSBoolean(a1.values) then
            return
        end

        for i12, i13 in a1.values do
            pushComment(i13, value, i13.name.value)
        end

        return
    end

    if kind == "ObjectTypeDefinition" then
        if Boolean.toJSBoolean(a1.fields) then
            v2 = nil
            v3 = nil

            for i, j in a1.fields, v2, v3 do
                pushComment(j, value, j.name.value)

                toJSBoolean = Boolean.toJSBoolean
                v1 = isFieldDefinitionNode(j)

                if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else j.arguments) then
                    for k, n in j.arguments do
                        pushComment(n, value, j.name.value, n.name.value)
                    end
                end
            end
        end
    elseif kind == "InputObjectTypeDefinition" then
        if Boolean.toJSBoolean(a1.fields) then
            v2 = nil
            v3 = nil

            for m, i5 in a1.fields, v2, v3 do
                pushComment(i5, value, i5.name.value)

                toJSBoolean = Boolean.toJSBoolean
                v1 = isFieldDefinitionNode(i5)

                if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else i5.arguments) then
                    for i6, i7 in i5.arguments do
                        pushComment(i7, value, i5.name.value, i7.name.value)
                    end
                end
            end
        end
    elseif kind == "InterfaceTypeDefinition" and Boolean.toJSBoolean(a1.fields) then
        v2 = nil
        v3 = nil

        for i8, i9 in a1.fields, v2, v3 do
            pushComment(i9, value, i9.name.value)

            toJSBoolean = Boolean.toJSBoolean
            v1 = isFieldDefinitionNode(i9)

            if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else i9.arguments) then
                for i10, i11 in i9.arguments do
                    pushComment(i11, value, i9.name.value, i11.name.value)
                end
            end
        end
    end
end

function pushComment(a1, a2, a3, a4)
    -- Line: 123
    -- upvalues: getComment (ref), Boolean (val), Array (val), u32 (ref)
    -- types: a2: string, a3: string?, a4: string?
    local v1 = getComment(a1)

    if typeof(v1) == "string" and #v1 ~= 0 then
        local v2 = {a2}

        if Boolean.toJSBoolean(a3) then
            table.insert(v2, a3)

            if Boolean.toJSBoolean(a4) then
                table.insert(v2, a4)
            end
        end

        local v3 = Array.join(v2, ".")

        if not Boolean.toJSBoolean(u32[tostring(v3)]) then
            u32[(tostring(v3))] = {}
        end

        table.insert(u32[v3], v1)
    end
end

v1.pushComment = pushComment

local function printComment(a1) -- Line: 155; types: a1: string
    return "\n# " .. (a1:gsub("\n", "\n# "))
end

v1.printComment = printComment

local function join(a1, a2) -- Line: 183; upvalues: Boolean (val), Array (val); types: a2: string?
    if Boolean.toJSBoolean(a1) then
        return (Array.join(
            Array.filter(
                a1,
                function(a1) -- Line: 195; upvalues: Boolean (upval)
                    return Boolean.toJSBoolean(a1)
                end
            ),
            Boolean.toJSBoolean(a2) and a2 or ""
        ))
    end

    return ""
end

local function hasMultilineItems(a1) -- Line: 205; upvalues: Array (val), String (val)
    local v1 = if typeof(a1) ~= "table" then
        nil
    else
        Array.some(
            a1,
            function(a1) -- Line: 212; upvalues: String (upval)
                return String.includes(a1, "\n")
            end
        )

    if v1 ~= nil then
        return v1
    end

    return false
end

local function addDescription(a1)
    -- Line: 229
    -- upvalues: Array (val), Object (val), Boolean (val), String (val), u32 (ref), join (val), printComment (val)
    -- types: a1: function
    return function(a1_2, a2, a3, a4, a5, a6)
        -- Line: 230
        -- upvalues: Array (upval), Object (upval), Boolean (upval), String (upval), u32 (upval), join (upval)
        -- upvalues: printComment (upval), a1 (val)
        -- types: a2: table, a3: string
        local u6 = {}
        local reduce = Array.reduce
        local None = a6[1] or Object.None
        local v1 = reduce(
            a5,
            function(a1, a2) -- Line: 258; upvalues: Object (upval), Array (upval), Boolean (upval), u6 (val)
                if a2 ~= Object.None
                    and Array.includes(
                        {"fields", "arguments", "values"},
                        a2
                    )
                    and Boolean.toJSBoolean(a1.name) then
                    table.insert(u6, a1.name.value)
                end

                if a1 == Object.None then
                    return a2
                end

                return a1[a2]
            end,
            None
        )
        local v2 = Array.join(
            Array.filter(
                Array.concat(
                    {},
                    u6,
                    {
                        if typeof(if typeof(v1) ~= "table" then nil else v1.name) ~= "table" then
                            nil
                        else
                            (if typeof(v1) ~= "table" then nil else v1.name).value,
                    }
                ),
                Boolean.toJSBoolean
            ),
            "."
        )
        local v3 = {}

        if String.includes(a2.kind, "Definition") and Boolean.toJSBoolean(u32[v2]) then
            v3 = Array.concat(v3, u32[v2])
        end

        return (join(
            Array.concat(
                {},
                Array.map(v3, printComment),
                {a2.description or "", (a1(a1_2, a2, a3, a4, a5, a6))}
            ),
            "\n"
        ))
    end
end

local function indent(a1) -- Line: 320; upvalues: Boolean (val); types: a1: string?
    if Boolean.toJSBoolean(a1) then
        return ("  %s"):format((a1:gsub("\n", "\n  ")))
    end

    return a1
end

local function block(a1) -- Line: 344; upvalues: indent (val), join (val)
    if a1 and #a1 ~= 0 then
        return (("{\n%s\n}"):format((indent((join(a1, "\n"))))))
    end

    return ""
end

local function wrap(a1, a2, a3) -- Line: 363; upvalues: Boolean (val); types: a1: string, a3: string?
    if not Boolean.toJSBoolean(a2) then
        return ""
    end

    local v1 = tostring(a2)

    return a1 .. v1 .. (Boolean.toJSBoolean(a3) and a3 or "")
end

local function printBlockString(a1, a2)
    -- Line: 377
    -- upvalues: String (val), Boolean (val)
    -- types: a1: string, a2: boolean?
    local v1 = if a2 == nil then false else a2
    local v2 = a1:gsub("\"", "\\\"\"\"")

    if a1:sub(1, 1) ~= " " and a1:sub(1, 1) ~= "\t" then
        return ("\"\"\"\n%s\n\"\"\""):format(if Boolean.toJSBoolean(v1) or not Boolean.toJSBoolean(v2) then v2 else ("  %s"):format((v2:gsub("\n", "\n  "))))
    end

    if String.indexOf(a1, "\n") == -1 then
        return ("\"\"\"%s\"\"\""):format((v2:gsub("\"$", "\"\n")))
    end

    return ("\"\"\"\n%s\n\"\"\""):format(if Boolean.toJSBoolean(v1) or not Boolean.toJSBoolean(v2) then v2 else ("  %s"):format((v2:gsub("\n", "\n  "))))
end

local u44 = {}
u44.Name = {
    leave = function(a1, a2) -- Line: 417
        return a2.value
    end,
}
u44.Variable = {
    leave = function(a1, a2) -- Line: 425
        return "$" .. tostring(a2.name)
    end,
}
u44.Document = {
    leave = function(a1, a2) -- Line: 434; upvalues: join (val)
        return (join(a2.definitions, "\n\n"))
    end,
}
u44.OperationDefinition = {
    leave = function(a1, a2) -- Line: 442; upvalues: join (val), Boolean (val)
        local v1 = join(a2.variableDefinitions, ", ")
        return (tostring(
            (join(
                {
                    a2.operation,
                    join({
                        a2.name,
                        if not Boolean.toJSBoolean(v1) then
                            ""
                        else
                            "("
                                .. (tostring(v1)) .. (if not Boolean.toJSBoolean(")") then "" else ")"),
                    }),
                    (join(a2.directives, " ")),
                },
                " "
            ))
        ))
            .. " " .. tostring(a2.selectionSet)
    end,
}
u44.VariableDefinition = {
    leave = function(a1, a2) -- Line: 452; upvalues: Boolean (val), join (val)
        local variable = a2.variable
        local type = a2.type
        local defaultValue = a2.defaultValue
        local directives = a2.directives
        local v1 = tostring(variable)
        local v2 = tostring(type)
        local v3 = tostring(if not Boolean.toJSBoolean(defaultValue) then "" else " = " .. (tostring(defaultValue)) .. "")
        local v4 = join(directives, " ")

        return v1
            .. ": "
                .. v2
                    .. v3
                        .. tostring(if not Boolean.toJSBoolean(v4) then "" else " " .. (tostring(v4)) .. "")
    end,
}
u44.SelectionSet = {
    leave = function(a1, a2) -- Line: 466; upvalues: indent (val), join (val)
        local selections = a2.selections

        if selections and #selections ~= 0 then
            return (("{\n%s\n}"):format((indent((join(selections, "\n"))))))
        end

        return ""
    end,
}
u44.Field = {
    leave = function(a1, a2) -- Line: 473; upvalues: Boolean (val), join (val)
        local v1
        local alias = a2.alias
        local name = a2.name
        local arguments = a2.arguments
        local directives = a2.directives
        local selectionSet = a2.selectionSet
        local v2 = (if not Boolean.toJSBoolean(alias) then
            ""
        else
            "" .. (tostring(alias)) .. (if not Boolean.toJSBoolean(": ") then "" else ": "))
            .. name
        local v3 = join(arguments, ", ")
        local v4 = v2
            .. (if not Boolean.toJSBoolean(v3) then
                ""
            else
                "(" .. (tostring(v3)) .. (if not Boolean.toJSBoolean(")") then "" else ")"))

        if 80 < v4.length then
            v1 = join(arguments, "\n")
            v3 = if not Boolean.toJSBoolean(v1) then v1 else ("  %s"):format((v1:gsub("\n", "\n  ")))
            v4 = v2
                .. (if not Boolean.toJSBoolean(v3) then
                    ""
                else
                    "(\n" .. (tostring(v3)) .. (if not Boolean.toJSBoolean("\n)") then "" else "\n)"))
        end

        local v5 = {}
        v1 = join(directives, " ")
        v5[1] = v4
        v5[2] = v1
        v5[3] = selectionSet

        return (join(v5, " "))
    end,
}
u44.Argument = {
    leave = function(a1, a2) -- Line: 497
        local name = a2.name
        local value = a2.value

        return (tostring(name)) .. ": " .. tostring(value)
    end,
}
u44.FragmentSpread = {
    leave = function(a1, a2) -- Line: 507; upvalues: join (val), Boolean (val)
        local name = a2.name
        local directives = a2.directives
        local v1 = tostring(name)
        local v2 = join(directives, " ")

        return "..."
            .. v1
                .. tostring(if not Boolean.toJSBoolean(v2) then "" else " " .. (tostring(v2)) .. "")
    end,
}
u44.InlineFragment = {
    leave = function(a1, a2) -- Line: 516; upvalues: join (val), Boolean (val)
        local typeCondition = a2.typeCondition
        return (join(
            {
                "...",
                if not Boolean.toJSBoolean(typeCondition) then
                    ""
                else
                    "on " .. (tostring(typeCondition)) .. "",
                join(a2.directives, " "),
                a2.selectionSet,
            },
            " "
        ))
    end,
}
u44.FragmentDefinition = {
    leave = function(a1, a2) -- Line: 525; upvalues: join (val), Boolean (val)
        local name = a2.name
        local typeCondition = a2.typeCondition
        local variableDefinitions = a2.variableDefinitions
        local directives = a2.directives
        local selectionSet = a2.selectionSet
        local v1 = tostring(name)
        local v2 = join(variableDefinitions, ", ")
        local v3 = ("fragment %s%s "):format(v1, if not Boolean.toJSBoolean(v2) then "" else "(" .. (tostring(v2)) .. (if not Boolean.toJSBoolean(")") then "" else ")"))
        local v4 = tostring(typeCondition)
        local v5 = join(directives, " ")

        return v3
            .. (("on %s %s"):format(v4, (tostring(if not Boolean.toJSBoolean(v5) then "" else "" .. (tostring(v5)) .. (if not Boolean.toJSBoolean(" ") then "" else " ")))))
                .. tostring(selectionSet)
    end,
}
u44.IntValue = {
    leave = function(a1, a2) -- Line: 545
        return a2.value
    end,
}
u44.FloatValue = {
    leave = function(a1, a2) -- Line: 554
        return a2.value
    end,
}
u44.StringValue = {
    leave = function(a1, a2) -- Line: 563; upvalues: Boolean (val), printBlockString (val)
        local value = a2.value

        if Boolean.toJSBoolean(a2.block) then
            return printBlockString(value)
        end

        return "'" .. (value:gsub("'", "\\'")) .. "'"
    end,
}
u44.BooleanValue = {
    leave = function(a1, a2) -- Line: 579; upvalues: Boolean (val)
        if Boolean.toJSBoolean(a2.value) then
            return "true"
        end

        return "false"
    end,
}
u44.NullValue = {
    leave = function() -- Line: 586
        return "null"
    end,
}
u44.EnumValue = {
    leave = function(a1, a2) -- Line: 593
        return a2.value
    end,
}
u44.ListValue = {
    leave = function(a1, a2) -- Line: 602; upvalues: join (val)
        return "[" .. (tostring((join(a2.values, ", ")))) .. "]"
    end,
}
u44.ObjectValue = {
    leave = function(a1, a2) -- Line: 611; upvalues: join (val)
        return "{" .. (tostring((join(a2.fields, ", ")))) .. "}"
    end,
}
u44.ObjectField = {
    leave = function(a1, a2) -- Line: 620
        local name = a2.name
        local value = a2.value

        return (tostring(name)) .. ": " .. tostring(value)
    end,
}
u44.Directive = {
    leave = function(a1, a2) -- Line: 630; upvalues: join (val), Boolean (val)
        local name = a2.name
        local arguments = a2.arguments
        local v1 = tostring(name)
        local v2 = join(arguments, ", ")

        return "@"
            .. v1
                .. tostring(if not Boolean.toJSBoolean(v2) then "" else "(" .. (tostring(v2)) .. (if not Boolean.toJSBoolean(")") then "" else ")"))
    end,
}
u44.NamedType = {
    leave = function(a1, a2) -- Line: 640
        return a2.name
    end,
}
u44.ListType = {
    leave = function(a1, a2) -- Line: 649
        return "[" .. (tostring(a2.type)) .. "]"
    end,
}
u44.NonNullType = {
    leave = function(a1, a2) -- Line: 658
        return (tostring(a2.type)) .. "!"
    end,
}
u44.SchemaDefinition = {
    leave = function(a1, a2) -- Line: 668; upvalues: join (val), indent (val)
        local directives = a2.directives
        local operationTypes = a2.operationTypes

        return (join(
            {
                "schema",
                join(directives, " "),
                if not operationTypes or #operationTypes == 0 then
                    ""
                else
                    ("{\n%s\n}"):format((indent((join(operationTypes, "\n"))))),
            },
            " "
        ))
    end,
}
u44.OperationTypeDefinition = {
    leave = function(a1, a2) -- Line: 677
        local operation = a2.operation
        local type = a2.type

        return (tostring(operation)) .. ": " .. tostring(type)
    end,
}
u44.ScalarTypeDefinition = {
    leave = function(a1, a2) -- Line: 686; upvalues: join (val)
        return (join(
            {"scalar", a2.name, (join(a2.directives, " "))},
            " "
        ))
    end,
}
u44.ObjectTypeDefinition = {
    leave = function(a1, a2) -- Line: 695; upvalues: join (val), Boolean (val), indent (val)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(interfaces, " & ")
        local v3 = if not Boolean.toJSBoolean(v2) then
            ""
        else
            "implements " .. (tostring(v2)) .. ""
        v2 = join(directives, " ")
        local v4 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "type"
        v1[2] = name
        v1[3] = v3
        v1[4] = v2
        v1[5] = v4

        return (join(v1, " "))
    end,
}
u44.FieldDefinition = {
    leave = function(a1, a2) -- Line: 710; upvalues: Array (val), String (val), join (val), Boolean (val)
        local v1
        local name = a2.name
        local arguments = a2.arguments
        local type = a2.type
        local directives = a2.directives
        local v2 = tostring(name)
        local v3 = if typeof(arguments) ~= "table" then
            nil
        else
            Array.some(
                arguments,
                function(a1) -- Line: 212; upvalues: String (upval)
                    return String.includes(a1, "\n")
                end
            )
        local v4 = if v3 == nil then false else v3

        if not v4 then
            v4 = join(arguments, ", ")
            v1 = if not Boolean.toJSBoolean(v4) then
                ""
            else
                "(" .. (tostring(v4)) .. (if not Boolean.toJSBoolean(")") then "" else ")")
        else
            v3 = join(arguments, "\n")
            v4 = if not Boolean.toJSBoolean(v3) then v3 else ("  %s"):format((v3:gsub("\n", "\n  ")))
            v1 = if not Boolean.toJSBoolean(v4) then
                ""
            else
                "(\n" .. (tostring(v4)) .. (if not Boolean.toJSBoolean("\n)") then "" else "\n)")
        end

        v3 = tostring(type)
        local v5 = join(directives, " ")

        return v2
            .. v1
                .. ": "
                    .. v3
                        .. (if not Boolean.toJSBoolean(v5) then
                            ""
                        else
                            " " .. (tostring(v5)) .. "")
    end,
}
u44.InputValueDefinition = {
    leave = function(a1, a2) -- Line: 735; upvalues: join (val), Boolean (val)
        local name = a2.name
        local type = a2.type
        local defaultValue = a2.defaultValue

        return (join(
            {
                (tostring(name)) .. ": " .. tostring(type),
                if not Boolean.toJSBoolean(defaultValue) then
                    ""
                else
                    "= " .. (tostring(defaultValue)) .. "",
                (join(a2.directives, " ")),
            },
            " "
        ))
    end,
}
u44.InterfaceTypeDefinition = {
    leave = function(a1, a2) -- Line: 748; upvalues: join (val), Boolean (val), indent (val)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(interfaces, " & ")
        local v3 = if not Boolean.toJSBoolean(v2) then
            ""
        else
            "implements " .. (tostring(v2)) .. ""
        v2 = join(directives, " ")
        local v4 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "interface"
        v1[2] = name
        v1[3] = v3
        v1[4] = v2
        v1[5] = v4

        return (join(v1, " "))
    end,
}
u44.UnionTypeDefinition = {
    leave = function(a1, a2) -- Line: 763; upvalues: join (val), Boolean (val)
        local name = a2.name
        local directives = a2.directives
        local types = a2.types
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = join(types, " | ")
        local v4 = if not Boolean.toJSBoolean(v3) then "" else "= " .. (tostring(v3)) .. ""
        v1[1] = "union"
        v1[2] = name
        v1[3] = v2
        v1[4] = v4

        return (join(v1, " "))
    end,
}
u44.EnumTypeDefinition = {
    leave = function(a1, a2) -- Line: 772; upvalues: join (val), indent (val)
        local name = a2.name
        local directives = a2.directives
        local values = a2.values
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = if not values or #values == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(values, "\n")))))
        v1[1] = "enum"
        v1[2] = name
        v1[3] = v2
        v1[4] = v3

        return (join(v1, " "))
    end,
}
u44.EnumValueDefinition = {
    leave = function(a1, a2) -- Line: 781; upvalues: join (val)
        return (join(
            {a2.name, (join(a2.directives, " "))},
            " "
        ))
    end,
}
u44.InputObjectTypeDefinition = {
    leave = function(a1, a2) -- Line: 790; upvalues: join (val), indent (val)
        local name = a2.name
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "input"
        v1[2] = name
        v1[3] = v2
        v1[4] = v3

        return (join(v1, " "))
    end,
}
u44.DirectiveDefinition = {
    leave = function(a1, a2) -- Line: 799; upvalues: Boolean (val), Array (val), String (val), join (val)
        local v1, v2
        local name = a2.name
        local arguments = a2.arguments
        local repeatable = a2.repeatable
        local locations = a2.locations
        local v3 = tostring(name)
        local toJSBoolean = Boolean.toJSBoolean
        local v4 = if typeof(arguments) ~= "table" then
            nil
        else
            Array.some(
                arguments,
                function(a1) -- Line: 212; upvalues: String (upval)
                    return String.includes(a1, "\n")
                end
            )
        local v5 = if v4 == nil then false else v4

        if not toJSBoolean(v5) then
            v2 = join(arguments, ", ")
            v1 = if not Boolean.toJSBoolean(v2) then
                ""
            else
                "(" .. (tostring(v2)) .. (if not Boolean.toJSBoolean(")") then "" else ")")
        else
            v5 = join(arguments, "\n")
            v2 = if not Boolean.toJSBoolean(v5) then v5 else ("  %s"):format((v5:gsub("\n", "\n  ")))
            v1 = if not Boolean.toJSBoolean(v2) then
                ""
            else
                "(\n" .. (tostring(v2)) .. (if not Boolean.toJSBoolean("\n)") then "" else "\n)")
        end

        return "directive @"
            .. v3
                .. (tostring(v1))
                    .. (if not Boolean.toJSBoolean(repeatable) then "" else " repeatable")
                        .. " on " .. tostring((join(locations, " | ")))
    end,
}
u44.SchemaExtension = {
    leave = function(a1, a2) -- Line: 817; upvalues: join (val), indent (val)
        local directives = a2.directives
        local operationTypes = a2.operationTypes

        return (join(
            {
                "extend schema",
                join(directives, " "),
                if not operationTypes or #operationTypes == 0 then
                    ""
                else
                    ("{\n%s\n}"):format((indent((join(operationTypes, "\n"))))),
            },
            " "
        ))
    end,
}
u44.ScalarTypeExtension = {
    leave = function(a1, a2) -- Line: 826; upvalues: join (val)
        return (join(
            {"extend scalar", a2.name, (join(a2.directives, " "))},
            " "
        ))
    end,
}
u44.ObjectTypeExtension = {
    leave = function(a1, a2) -- Line: 835; upvalues: join (val), Boolean (val), indent (val)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(interfaces, " & ")
        local v3 = if not Boolean.toJSBoolean(v2) then
            ""
        else
            "implements " .. (tostring(v2)) .. ""
        v2 = join(directives, " ")
        local v4 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "extend type"
        v1[2] = name
        v1[3] = v3
        v1[4] = v2
        v1[5] = v4

        return (join(v1, " "))
    end,
}
u44.InterfaceTypeExtension = {
    leave = function(a1, a2) -- Line: 850; upvalues: join (val), Boolean (val), indent (val)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(interfaces, " & ")
        local v3 = if not Boolean.toJSBoolean(v2) then
            ""
        else
            "implements " .. (tostring(v2)) .. ""
        v2 = join(directives, " ")
        local v4 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "extend interface"
        v1[2] = name
        v1[3] = v3
        v1[4] = v2
        v1[5] = v4

        return (join(v1, " "))
    end,
}
u44.UnionTypeExtension = {
    leave = function(a1, a2) -- Line: 865; upvalues: join (val), Boolean (val)
        local name = a2.name
        local directives = a2.directives
        local types = a2.types
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = join(types, " | ")
        local v4 = if not Boolean.toJSBoolean(v3) then "" else "= " .. (tostring(v3)) .. ""
        v1[1] = "extend union"
        v1[2] = name
        v1[3] = v2
        v1[4] = v4

        return (join(v1, " "))
    end,
}
u44.EnumTypeExtension = {
    leave = function(a1, a2) -- Line: 874; upvalues: join (val), indent (val)
        local name = a2.name
        local directives = a2.directives
        local values = a2.values
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = if not values or #values == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(values, "\n")))))
        v1[1] = "extend enum"
        v1[2] = name
        v1[3] = v2
        v1[4] = v3

        return (join(v1, " "))
    end,
}
u44.InputObjectTypeExtension = {
    leave = function(a1, a2) -- Line: 883; upvalues: join (val), indent (val)
        local name = a2.name
        local directives = a2.directives
        local fields = a2.fields
        local v1 = {}
        local v2 = join(directives, " ")
        local v3 = if not fields or #fields == 0 then
            ""
        else
            ("{\n%s\n}"):format((indent((join(fields, "\n")))))
        v1[1] = "extend input"
        v1[2] = name
        v1[3] = v2
        v1[4] = v3

        return (join(v1, " "))
    end,
}
local u137 = Array.reduce(
    Object.keys(u44),
    function(a1, a2)
        -- Line: 900
        -- upvalues: Object (val), u44 (val), Array (val), Boolean (val), String (val), u32 (ref), join (val)
        -- upvalues: printComment (val)
        local assign = Object.assign
        local v1 = {}
        local v2 = {}
        local leave = u44[a2].leave

        function v2.leave(a1, a2, a3, a4, a5, a6)
            -- Line: 230
            -- upvalues: Array (upval), Object (upval), Boolean (upval), String (upval), u32 (upval), join (upval)
            -- upvalues: printComment (upval), leave (val)
            -- types: a2: table, a3: string
            local u6 = {}
            local reduce = Array.reduce
            local None = a6[1] or Object.None
            local v1 = reduce(
                a5,
                function(a1, a2) -- Line: 258; upvalues: Object (upval), Array (upval), Boolean (upval), u6 (val)
                    if a2 ~= Object.None
                        and Array.includes(
                            {"fields", "arguments", "values"},
                            a2
                        )
                        and Boolean.toJSBoolean(a1.name) then
                        table.insert(u6, a1.name.value)
                    end

                    if a1 == Object.None then
                        return a2
                    end

                    return a1[a2]
                end,
                None
            )
            local v2 = Array.join(
                Array.filter(
                    Array.concat(
                        {},
                        u6,
                        {
                            if typeof(if typeof(v1) ~= "table" then nil else v1.name)
                                ~= "table" then
                                nil
                            else
                                (if typeof(v1) ~= "table" then nil else v1.name).value,
                        }
                    ),
                    Boolean.toJSBoolean
                ),
                "."
            )
            local v3 = {}

            if String.includes(a2.kind, "Definition") and Boolean.toJSBoolean(u32[v2]) then
                v3 = Array.concat(v3, u32[v2])
            end

            return (join(
                Array.concat(
                    {},
                    Array.map(v3, printComment),
                    {a2.description or "", (leave(a1, a2, a3, a4, a5, a6))}
                ),
                "\n"
            ))
        end

        v1[a2] = v2

        return (assign(
            {},
            a1,
            v1
        ))
    end,
    {}
)

function v1.printWithComments(a1) -- Line: 914; upvalues: visit (val), u137 (val)
    return (visit(a1, u137))
end

function isFieldDefinitionNode(a1) -- Line: 920
    return a1.kind == "FieldDefinition"
end

function v1.getDescription(a1, a2)
    -- Line: 926
    -- upvalues: Boolean (val), getComment (ref)
    -- types: a1: table, a2: table?
    if a1.description ~= nil then
        return a1.description.value
    end

    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(if typeof(a2) ~= "table" then nil else a2.commentDescriptions) then
        return getComment(a1)
    end

    return nil
end

function getComment(a1)
    -- Line: 945
    -- upvalues: getLeadingCommentBlock (ref), dedentBlockStringValue (ref)
    -- types: a1: table
    local v1 = getLeadingCommentBlock(a1)

    if v1 ~= nil then
        return dedentBlockStringValue(("\n%s"):format((tostring(v1))))
    end

    return nil
end

v1.getComment = getComment

function getLeadingCommentBlock(a1)
    -- Line: 958
    -- upvalues: Boolean (val), TokenKind (val), Array (val)
    -- types: a1: table
    local loc = a1.loc

    if not Boolean.toJSBoolean(loc) then
        return
    end

    local v1 = {}
    local prev = loc.startToken.prev

    while prev ~= nil do
        if prev.kind ~= TokenKind.COMMENT
            or prev.next == nil
            or prev.prev == nil
            or prev.line + 1 ~= prev.next.line
            or prev.line == prev.prev.line then
            break
        end

        table.insert(v1, (tostring(prev.value)))

        prev = prev.prev
    end

    if #v1 > 0 then
        return (Array.join(Array.reverse(v1), "\n"))
    end

    return nil
end

v1.getLeadingCommentBlock = getLeadingCommentBlock

function dedentBlockStringValue(a1)
    -- Line: 995
    -- upvalues: String (val), getBlockStringIndentation (ref), isBlank (ref), Array (val)
    -- types: a1: string
    local v1 = {"\r\n", "\n", "\r"}
    local v2 = String.split(a1, v1)
    local v3 = getBlockStringIndentation(v2)

    if v3 ~= 0 then
        v1 = 2

        while v1 <= #v2 do
            v2[v1] = (String.slice(v2[v1], v3 + 1))
            v1 = v1 + 1
        end
    end

    while #v2 > 0 do
        if not isBlank(v2[1]) then
            break
        end

        table.remove(v2, 1)
    end

    while #v2 > 0 do
        if not isBlank(v2[#v2]) then
            break
        end

        table.remove(v2)
    end

    return Array.join(v2, "\n")
end

v1.dedentBlockStringValue = dedentBlockStringValue

function getBlockStringIndentation(a1) -- Line: 1060; upvalues: leadingWhitespace (ref)
    local v1, v2
    local v3 = nil
    local v4 = 2
    local v5 = a1

    while v4 <= #v5 do
        v1 = v5[v4]
        v2 = leadingWhitespace(v1)

        if v2 ~= #v1 then
            if v3 ~= nil and not (v2 < v3) then
                v4 = v4 + 1
                continue
            end

            if v2 == 0 then
                break
            end
        end

        v4 = v4 + 1
    end

    if v3 == nil then
        return 0
    end

    return v3
end

v1.getBlockStringIndentation = getBlockStringIndentation

function leadingWhitespace(a1) -- Line: 1107; types: a1: string
    local v1 = 0
    local v2 = a1

    while v1 < #v2 do
        if v2:sub(v1 + 1, v1 + 1) ~= " " and v2:sub(v1 + 1, v1 + 1) ~= "\t" then
            break
        end

        v1 = v1 + 1
    end

    return v1
end

function isBlank(a1) -- Line: 1123; upvalues: leadingWhitespace (ref); types: a1: string
    return (leadingWhitespace(a1)) == #a1
end

return v1