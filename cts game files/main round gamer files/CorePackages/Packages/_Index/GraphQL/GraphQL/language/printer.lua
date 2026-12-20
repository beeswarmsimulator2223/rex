-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.printer
-- Decompile time: 16.36 ms

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local HttpService = game:GetService("HttpService")

require(script.Parent.ast)

local visit = require(script.Parent.visitor).visit
local printBlockString = (require(script.Parent.blockString)).printBlockString
local u30 = nil
local join = nil
local block = nil
local wrap = nil
local indent = nil
local hasMultilineItems = nil

local function addDescription(a1) -- Line: 83; upvalues: join (ref)
    return function(a1_2, a2) -- Line: 85; upvalues: join (upval), a1 (val)
        return join(
            {a2.description, a1(a2)},
            "\n"
        )
    end
end

u30 = {
    Name = function(a1, a2) -- Line: 92
        return a2.value
    end,
    Variable = function(a1, a2) -- Line: 96
        return "$" .. tostring(a2.name)
    end,
    Document = function(a1, a2) -- Line: 102; upvalues: join (ref)
        return (join(a2.definitions, "\n\n")) .. "\n"
    end,
    OperationDefinition = function(a1, a2) -- Line: 106; upvalues: wrap (ref), join (ref)
        local v1, v2, v3
        local operation = a2.operation
        local name = a2.name
        local v4 = wrap("(", join(a2.variableDefinitions, ", "), ")")
        local v5 = join(a2.directives, " ")
        local selectionSet = a2.selectionSet

        if not name then
            if v5 and v5 ~= "" then
                v2 = join
                v3 = {}
                v1 = join({name, v4})
                v3[1] = operation
                v3[2] = v1
                v3[3] = v5
                v3[4] = selectionSet

                return v2(v3, " ")
            end

            if v4 and v4 ~= "" then
                v2 = join
                v3 = {}
                v1 = join({name, v4})
                v3[1] = operation
                v3[2] = v1
                v3[3] = v5
                v3[4] = selectionSet

                return v2(v3, " ")
            end

            if operation == "query" then
                return selectionSet
            end
        end

        v2 = join
        v3 = {}
        v1 = join({name, v4})
        v3[1] = operation
        v3[2] = v1
        v3[3] = v5
        v3[4] = selectionSet

        return v2(v3, " ")
    end,
    VariableDefinition = function(a1, a2) -- Line: 131; upvalues: wrap (ref), join (ref)
        local variable = a2.variable
        local type = a2.type
        local defaultValue = a2.defaultValue
        local directives = a2.directives

        return (tostring(variable))
            .. ": "
                .. (tostring(type))
                    .. (wrap(" = ", defaultValue)) .. wrap(" ", join(directives, " "))
    end,
    SelectionSet = function(a1, a2) -- Line: 143; upvalues: block (ref)
        return block(a2.selections)
    end,
    Field = function(a1, a2) -- Line: 147; upvalues: wrap (ref), join (ref), indent (ref)
        local alias = a2.alias
        local name = a2.name
        local arguments = a2.arguments
        local directives = a2.directives
        local selectionSet = a2.selectionSet
        local v1 = (wrap("", alias, ": ")) .. tostring(name)
        local v2 = v1 .. wrap("(", join(arguments, ", "), ")")
        local v3 = utf8.len(v2)

        assert(v3 ~= nil, "invalid utf8 string")

        if v3 > 80 then
            v2 = v1 .. wrap("(\n", indent(join(arguments, "\n")), "\n)")
        end

        local v4 = join
        local v5 = {}
        local v6 = join(directives, " ")
        v5[1] = v2
        v5[2] = v6
        v5[3] = selectionSet

        return v4(v5, " ")
    end,
    Argument = function(a1, a2) -- Line: 168
        local name = a2.name
        local value = a2.value

        return (tostring(name)) .. ": " .. tostring(value)
    end,
    FragmentSpread = function(a1, a2) -- Line: 176; upvalues: wrap (ref), join (ref)
        local name = a2.name
        local directives = a2.directives

        return "..." .. (tostring(name)) .. wrap(" ", join(directives, " "))
    end,
    InlineFragment = function(a1, a2) -- Line: 182; upvalues: join (ref), wrap (ref)
        return join(
            {
                "...",
                wrap("on ", a2.typeCondition),
                join(a2.directives, " "),
                a2.selectionSet,
            },
            " "
        )
    end,
    FragmentDefinition = function(a1, a2) -- Line: 193; upvalues: wrap (ref), join (ref)
        local name = a2.name
        local typeCondition = a2.typeCondition
        local variableDefinitions = a2.variableDefinitions
        local directives = a2.directives
        local selectionSet = a2.selectionSet

        return "fragment "
            .. (tostring(name))
                .. (wrap("(", join(variableDefinitions, ", "), ")"))
                    .. " "
                        .. "on "
                            .. (tostring(typeCondition))
                                .. " "
                                    .. (wrap("", join(directives, " "), " ")) .. tostring(selectionSet)
    end,
    IntValue = function(a1, a2) -- Line: 216
        return a2.value
    end,
    FloatValue = function(a1, a2) -- Line: 220
        return a2.value
    end,
    StringValue = function(a1, a2, a3) -- Line: 224; upvalues: printBlockString (val), HttpService (val); types: a3: string
        local value = a2.value

        if a2.block then
            return (printBlockString(value, if a3 ~= "description" then "  " else ""))
        end

        return (HttpService:JSONEncode(value))
    end,
    BooleanValue = function(a1, a2) -- Line: 231
        if a2.value then
            return "true"
        end

        return "false"
    end,
    NullValue = function(a1, a2) -- Line: 239
        return "null"
    end,
    EnumValue = function(a1, a2) -- Line: 242
        return a2.value
    end,
    ListValue = function(a1, a2) -- Line: 246; upvalues: join (ref); types: a2: table
        local values = a2.values
        return "[" .. (join(values, ", ")) .. "]"
    end,
    ObjectValue = function(a1, a2) -- Line: 250; upvalues: join (ref); types: a2: table
        local fields = a2.fields
        return "{" .. (join(fields, ", ")) .. "}"
    end,
    ObjectField = function(a1, a2) -- Line: 254; types: a2: table
        return a2.name .. ": " .. a2.value
    end,
    Directive = function(a1, a2) -- Line: 262; upvalues: wrap (ref), join (ref)
        local name = a2.name
        local arguments = a2.arguments

        return "@" .. (tostring(name)) .. wrap("(", join(arguments, ", "), ")")
    end,
    NamedType = function(a1, a2) -- Line: 270
        return a2.name
    end,
    ListType = function(a1, a2) -- Line: 274
        return "[" .. (tostring(a2.type)) .. "]"
    end,
    NonNullType = function(a1, a2) -- Line: 278
        return (tostring(a2.type)) .. "!"
    end,
    SchemaDefinition = addDescription(function(a1) -- Line: 286; upvalues: join (ref), block (ref)
        return join(
            {"schema", join(a1.directives, " "), (block(a1.operationTypes))},
            " "
        )
    end),
    OperationTypeDefinition = function(a1, a2) -- Line: 293
        local operation = a2.operation
        local type = a2.type

        return (tostring(operation)) .. ": " .. tostring(type)
    end,
    ScalarTypeDefinition = addDescription(function(a1) -- Line: 299; upvalues: join (ref)
        return join(
            {"scalar", a1.name, join(a1.directives, " ")},
            " "
        )
    end),
    ObjectTypeDefinition = addDescription(function(a1) -- Line: 306; upvalues: join (ref), wrap (ref), block (ref)
        local name = a1.name
        local interfaces = a1.interfaces
        local directives = a1.directives
        local fields = a1.fields
        local v1 = join
        local v2 = {}
        local v3 = wrap("implements ", join(interfaces, " & "))
        local v4 = join(directives, " ")
        v2[1] = "type"
        v2[2] = name
        v2[3] = v3
        v2[4] = v4
        v2[5] = block(fields)

        return v1(v2, " ")
    end),
    FieldDefinition = addDescription(function(a1) -- Line: 320; upvalues: hasMultilineItems (ref), wrap (ref), indent (ref), join (ref)
        local name = a1.name
        local arguments = a1.arguments
        local type = a1.type
        local directives = a1.directives
        local v1 = tostring(name)
        local v2 = if not hasMultilineItems(arguments) then
            wrap("(", join(arguments, ", "), ")")
        else
            wrap("(\n", indent(join(arguments, "\n")), "\n)")

        return v1 .. v2 .. ": " .. (tostring(type)) .. wrap(" ", join(directives, " "))
    end),
    InputValueDefinition = addDescription(function(a1) -- Line: 334; upvalues: join (ref), wrap (ref)
        return join(
            {
                (tostring(a1.name)) .. ": " .. tostring(a1.type),
                wrap("= ", a1.defaultValue),
                (join(a1.directives, " ")),
            },
            " "
        )
    end),
    InterfaceTypeDefinition = addDescription(function(a1) -- Line: 346; upvalues: join (ref), wrap (ref), block (ref)
        local name = a1.name
        local interfaces = a1.interfaces
        local directives = a1.directives
        local fields = a1.fields
        local v1 = join
        local v2 = {}
        local v3 = wrap("implements ", join(interfaces, " & "))
        local v4 = join(directives, " ")
        v2[1] = "interface"
        v2[2] = name
        v2[3] = v3
        v2[4] = v4
        v2[5] = block(fields)

        return v1(v2, " ")
    end),
    UnionTypeDefinition = addDescription(function(a1) -- Line: 361; upvalues: join (ref)
        local name = a1.name
        local directives = a1.directives
        local types = a1.types

        return join(
            {
                "union",
                name,
                join(directives, " "),
                if not types then "" else if #types == 0 then "" else "= " .. join(types, " | "),
            },
            " "
        )
    end),
    EnumTypeDefinition = addDescription(function(a1) -- Line: 374; upvalues: join (ref), block (ref)
        local name = a1.name
        local directives = a1.directives
        local values = a1.values
        local v1 = join
        local v2 = {}
        local v3 = join(directives, " ")
        v2[1] = "enum"
        v2[2] = name
        v2[3] = v3
        v2[4] = block(values)

        return v1(v2, " ")
    end),
    EnumValueDefinition = addDescription(function(a1) -- Line: 387; upvalues: join (ref)
        return join(
            {a1.name, join(a1.directives, " ")},
            " "
        )
    end),
    InputObjectTypeDefinition = addDescription(function(a1) -- Line: 397; upvalues: join (ref), block (ref)
        local name = a1.name
        local directives = a1.directives
        local fields = a1.fields
        local v1 = join
        local v2 = {}
        local v3 = join(directives, " ")
        v2[1] = "input"
        v2[2] = name
        v2[3] = v3
        v2[4] = block(fields)

        return v1(v2, " ")
    end),
    DirectiveDefinition = addDescription(function(a1) -- Line: 410; upvalues: hasMultilineItems (ref), wrap (ref), indent (ref), join (ref)
        local name = a1.name
        local arguments = a1.arguments
        local repeatable = a1.repeatable
        local locations = a1.locations
        local v1 = tostring(name)
        local v2 = if not hasMultilineItems(arguments) then
            wrap("(", join(arguments, ", "), ")")
        else
            wrap("(\n", indent(join(arguments, "\n")), "\n)")

        return "directive @"
            .. v1
                .. v2
                    .. (if not repeatable then "" else " repeatable") .. " on " .. join(locations, " | ")
    end),
    SchemaExtension = function(a1, a2) -- Line: 425; upvalues: join (ref), block (ref)
        return join(
            {"extend schema", join(a2.directives, " "), (block(a2.operationTypes))},
            " "
        )
    end,
    ScalarTypeExtension = function(a1, a2) -- Line: 436; upvalues: join (ref)
        return join(
            {"extend scalar", a2.name, join(a2.directives, " ")},
            " "
        )
    end,
    ObjectTypeExtension = function(a1, a2) -- Line: 447; upvalues: join (ref), wrap (ref), block (ref)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = join
        local v2 = {}
        local v3 = wrap("implements ", join(interfaces, " & "))
        local v4 = join(directives, " ")
        v2[1] = "extend type"
        v2[2] = name
        v2[3] = v3
        v2[4] = v4
        v2[5] = block(fields)

        return v1(v2, " ")
    end,
    InterfaceTypeExtension = function(a1, a2) -- Line: 462; upvalues: join (ref), wrap (ref), block (ref)
        local name = a2.name
        local interfaces = a2.interfaces
        local directives = a2.directives
        local fields = a2.fields
        local v1 = join
        local v2 = {}
        local v3 = wrap("implements ", join(interfaces, " & "))
        local v4 = join(directives, " ")
        v2[1] = "extend interface"
        v2[2] = name
        v2[3] = v3
        v2[4] = v4
        v2[5] = block(fields)

        return v1(v2, " ")
    end,
    UnionTypeExtension = function(a1, a2) -- Line: 477; upvalues: join (ref)
        local name = a2.name
        local directives = a2.directives
        local types = a2.types

        return join(
            {
                "extend union",
                name,
                join(directives, " "),
                if not types then "" else if #types == 0 then "" else "= " .. join(types, " | "),
            },
            " "
        )
    end,
    EnumTypeExtension = function(a1, a2) -- Line: 490; upvalues: join (ref), block (ref)
        local name = a2.name
        local directives = a2.directives
        local values = a2.values
        local v1 = join
        local v2 = {}
        local v3 = join(directives, " ")
        v2[1] = "extend enum"
        v2[2] = name
        v2[3] = v3
        v2[4] = block(values)

        return v1(v2, " ")
    end,
    InputObjectTypeExtension = function(a1, a2) -- Line: 503; upvalues: join (ref), block (ref)
        local name = a2.name
        local directives = a2.directives
        local fields = a2.fields
        local v1 = join
        local v2 = {}
        local v3 = join(directives, " ")
        v2[1] = "extend input"
        v2[2] = name
        v2[3] = v3
        v2[4] = block(fields)

        return v1(v2, " ")
    end,
}

function join(a1, a2) -- Line: 521; upvalues: Array (val); types: a2: string?
    if a1 then
        return Array.join(
            Array.filter(
                a1,
                function(a1) -- Line: 525
                    return tostring(a1) and a1 ~= ""
                end
            ),
            a2 or ""
        )
    end

    return ""
end

function block(a1) -- Line: 539; upvalues: wrap (ref), indent (ref), join (ref)
    return wrap("{\n", indent(join(a1, "\n")), "\n}")
end

function wrap(a1, a2, a3) -- Line: 546; types: a1: string, a3: string?
    if a2 ~= nil and a2 ~= "" then
        return a1 .. (tostring(a2)) .. tostring(a3 or "")
    end

    return ""
end

function indent(a1) -- Line: 556; upvalues: wrap (ref); types: a1: string
    return wrap("  ", (a1:gsub("\n", "\n  ")))
end

local function isMultiline(a1) -- Line: 563; types: a1: string
    return string.find(tostring(a1), "\n") ~= nil
end

function hasMultilineItems(a1) -- Line: 567; upvalues: Array (val), isMultiline (ref)
    local v1 = false

    if a1 ~= nil then
        v1 = Array.some(a1, isMultiline)
    end

    return v1
end

return {
    print = function(a1) -- Line: 75; upvalues: visit (val), u30 (ref)
        return visit(
            a1,
            {leave = u30}
        )
    end,
}