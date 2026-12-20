-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["get-arguments-with-directives"]
-- Decompile time: 3.78 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}

require(script.Parent.types)

local GraphQL = require(Parent.GraphQL)
local Kind = GraphQL.Kind
local valueFromASTUntyped = GraphQL.valueFromASTUntyped

local function isTypeWithFields(a1) -- Line: 31; upvalues: Kind (val)
    local v1 = true

    if a1.kind ~= Kind.OBJECT_TYPE_DEFINITION then
        v1 = a1.kind == Kind.OBJECT_TYPE_EXTENSION
    end

    return v1
end

function v1.getArgumentsWithDirectives(a1)
    -- Line: 38
    -- upvalues: Array (val), isTypeWithFields (val), Boolean (val), Object (val), valueFromASTUntyped (val)
    local arguments_2, toJSBoolean, v1, v2, v3, v4, v5, v6, value_5
    local v7 = {}
    local v8 = Array.filter(a1.definitions, isTypeWithFields)
    local v9 = nil
    local v10 = nil

    for i, j in v8, v9, v10 do
        if j.fields ~= nil then
            v6 = nil
            v1 = nil

            for k, n in j.fields, v6, v1 do
                arguments_2 = if typeof(n.arguments) ~= "table" then nil else n.arguments
                v2 = if arguments_2 == nil then
                    nil
                else
                    Array.filter(
                        arguments_2,
                        function(a1) -- Line: 62; upvalues: Boolean (upval)
                            return Boolean.toJSBoolean(if typeof(a1.directives) ~= "table" then nil else #a1.directives)
                        end
                    )
                toJSBoolean = Boolean.toJSBoolean

                if toJSBoolean(if typeof(v2) ~= "table" then nil else #v2) then
                    v4 = tostring(j.name.value)
                    v7[(tostring((("%s.%s"):format(v4, (tostring(n.name.value))))))] = {}
                    v3 = v7[tostring((("%s.%s"):format(tostring(j.name.value), (tostring(n.name.value)))))]

                    for m, i5 in v2 do
                        v5 = Array.map(
                            i5.directives,
                            function(a1)
                                -- Line: 84
                                -- upvalues: Array (upval), Boolean (upval), Object (upval), valueFromASTUntyped (upval)
                                local v1 = {name = a1.name.value}
                                v1.args = Array.reduce(
                                    Boolean.toJSBoolean(a1.arguments) and a1.arguments or {},
                                    function(a1, a2)
                                        -- Line: 91
                                        -- upvalues: Object (upval), valueFromASTUntyped (upval)
                                        local assign = Object.assign
                                        local v1 = {}
                                        v1[a2.name.value] = (valueFromASTUntyped(
                                            a2.value,
                                            {}
                                        ))

                                        return assign(
                                            {},
                                            a1,
                                            v1
                                        )
                                    end,
                                    {}
                                )

                                return v1
                            end
                        )
                        value_5 = i5.name.value
                        v3[tostring(value_5)] = v5
                    end
                end
            end
        end
    end

    return v7
end

return v1