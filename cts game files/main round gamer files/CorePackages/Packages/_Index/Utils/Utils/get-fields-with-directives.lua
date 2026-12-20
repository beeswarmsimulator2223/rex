-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["get-fields-with-directives"]
-- Decompile time: 3.36 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local valueFromASTUntyped = (require(Parent.GraphQL)).valueFromASTUntyped

require(script.Parent.types)

function v1.getFieldsWithDirectives(a1, a2)
    -- Line: 35
    -- upvalues: Boolean (val), Array (val), Object (val), valueFromASTUntyped (val)
    -- types: a2: table?
    local v1, v2, value, value_2
    local v3 = if a2 == nil then {} else a2
    local v4 = {}
    local u21 = {"ObjectTypeDefinition", "ObjectTypeExtension"}

    if Boolean.toJSBoolean(v3.includeInputTypes) then
        u21 = Array.concat(
            {},
            u21,
            {"InputObjectTypeDefinition", "InputObjectTypeExtension"}
        )
    end

    local v5 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 45; upvalues: Array (upval), u21 (ref)
            return Array.includes(u21, a1.kind)
        end
    )
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        value = j.name.value

        if j.fields ~= nil then
            for k, n in j.fields do
                if Boolean.toJSBoolean(n.directives) and #n.directives > 0 then
                    value_2 = n.name.value
                    v1 = ("%s.%s"):format(tostring(value), (tostring(value_2)))
                    v2 = Array.map(
                        n.directives,
                        function(a1)
                            -- Line: 70
                            -- upvalues: Array (upval), Boolean (upval), Object (upval), valueFromASTUntyped (upval)
                            local v1 = {name = a1.name.value}
                            v1.args = Array.reduce(
                                Boolean.toJSBoolean(a1.arguments) and a1.arguments or {},
                                function(a1, a2)
                                    -- Line: 77
                                    -- upvalues: Object (upval), valueFromASTUntyped (upval)
                                    -- types: a1: table
                                    local assign = Object.assign
                                    local v1 = {}
                                    v1[a2.name.value] = (valueFromASTUntyped(a2.value, nil))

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
                    v4[tostring(v1)] = v2
                end
            end
        end
    end

    return v4
end

return v1