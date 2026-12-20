-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].directives
-- Decompile time: 6.80 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local v1 = {}
local print = (require(Parent.GraphQL)).print

require(script.Parent["merge-typedefs_types"])

local isSome = require(Parent.Utils).isSome
local deduplicateLists = nil

local function directiveAlreadyExists(a1, a2) -- Line: 43; upvalues: Boolean (val), Array (val)
    return Boolean.toJSBoolean(
        Array.find(
            a1,
            function(a1) -- Line: 49; upvalues: a2 (val)
                return a1.name.value == a2.name.value
            end
        )
    )
end

local function nameAlreadyExists(a1, a2) -- Line: 54; upvalues: Array (val)
    return Array.some(
        a2,
        function(a1_2) -- Line: 55; upvalues: a1 (val)
            return a1_2.value == a1.value
        end
    )
end

local function mergeArguments(a1, a2) -- Line: 60; upvalues: Array (val), deduplicateLists (ref), Boolean (val)
    local v1, v2, v3
    local v4 = Array.concat(
        {},
        a2
    )

    for i, j in a1 do
        v2 = Array.findIndex(
            v4,
            function(a1) -- Line: 73; upvalues: j (val)
                return a1.name.value == j.name.value
            end
        )

        if not (v2 > -1) then
            table.insert(v4, j)
        else
            v3 = v4[v2]

            if v3.value.kind ~= "ListValue" then
                v3.value = j.value
            else
                v1 = deduplicateLists
                v3.value.values = v1(
                    v3.value.values,
                    j.value.values,
                    function(a1, a2) -- Line: 87; upvalues: Boolean (upval), Array (upval)
                        local value = a1.value
                        return not Boolean.toJSBoolean(value)
                            or not Array.some(
                                a2,
                                function(a1) -- Line: 94; upvalues: value (val)
                                    return a1.value == value
                                end
                            )
                    end
                )
            end
        end
    end

    return v4
end

local function deduplicateDirectives(a1) -- Line: 108; upvalues: Array (val), mergeArguments (val), isSome (val)
    return (Array.filter(
        Array.map(
            a1,
            function(a1, a2, a3) -- Line: 112; upvalues: Array (upval), mergeArguments (upval)
                local v1 = Array.findIndex(
                    a3,
                    function(a1_2) -- Line: 114; upvalues: a1 (val)
                        return a1_2.name.value == a1.name.value
                    end
                )

                if v1 == a2 then
                    return a1
                end

                local v2 = a3[v1]
                a1.arguments = mergeArguments(a1.arguments, v2.arguments)

                return nil
            end
        ),
        isSome
    ))
end

function v1.mergeDirectives(a1, a2, a3)
    -- Line: 133
    -- upvalues: Boolean (val), Array (val), mergeArguments (val), isSome (val), directiveAlreadyExists (val)
    local reverseDirectives, v1, v2, v3
    local v4 = if a1 == nil then {} else a1
    local v5 = if a2 == nil then {} else a2
    local v6 = if not Boolean.toJSBoolean(if not a3 then a3 else a3.reverseDirectives) then
        v5
    else
        v4
    local v7 = if not Boolean.toJSBoolean(reverseDirectives) then v4 else v5
    local v8 = Array.concat(
        {},
        v6
    )
    local v9 = Array.filter(
        Array.map(
            v8,
            function(a1, a2, a3) -- Line: 112; upvalues: Array (upval), mergeArguments (upval)
                local v1 = Array.findIndex(
                    a3,
                    function(a1_2) -- Line: 114; upvalues: a1 (val)
                        return a1_2.name.value == a1.name.value
                    end
                )

                if v1 == a2 then
                    return a1
                end

                local v2 = a3[v1]
                a1.arguments = mergeArguments(a1.arguments, v2.arguments)

                return nil
            end
        ),
        isSome
    )
    local v10 = nil
    local v11 = nil

    for i, j in v7, v10, v11 do
        if not Boolean.toJSBoolean(directiveAlreadyExists(v9, j)) then
            table.insert(v9, j)
        else
            v1 = Array.findIndex(
                v9,
                function(a1) -- Line: 155; upvalues: j (val)
                    return a1.name.value == j.name.value
                end
            )
            v2 = v9[v1]
            v3 = v9[v1]
            v3.arguments = mergeArguments(
                Boolean.toJSBoolean(j.arguments) and j.arguments or {},
                Boolean.toJSBoolean(v2.arguments) and v2.arguments or {}
            )
        end
    end

    return v9
end

local function validateInputs(a1, a2) -- Line: 176; upvalues: print (val), Object (val), Boolean (val), Error (val)
    local v1 = print(
        Object.assign(
            {},
            a1,
            {description = Object.None}
        )
    )
    local v2 = print(
        Object.assign(
            {},
            a2,
            {description = Object.None}
        )
    )

    if not Boolean.toJSBoolean(((v1:gsub("directive @w*d*", "")):gsub(" on .*$", "")) == (v2:gsub("directive @w*d*", "")):gsub(" on .*$", "")) then
        error(Error.new(("Unable to merge GraphQL directive \"%s\". \nExisting directive:  \n\t%s \nReceived directive: \n\t%s"):format(tostring(a1.name.value), tostring(v2), (tostring(v1)))))
    end
end

function v1.mergeDirective(a1, a2) -- Line: 201; upvalues: validateInputs (val), Object (val), Array (val)
    if not a2 then
        return a1
    end

    validateInputs(a1, a2)

    return Object.assign(
        {},
        a1,
        {
            locations = Array.concat(
                {},
                a2.locations,
                Array.filter(
                    a1.locations,
                    function(a1) -- Line: 219; upvalues: a2 (val), Array (upval)
                        local locations = a2.locations
                        return not Array.some(
                            locations,
                            function(a1_2) -- Line: 55; upvalues: a1 (val)
                                return a1_2.value == a1.value
                            end
                        )
                    end
                )
            ),
        }
    )
end

function deduplicateLists(a1, a2, a3) -- Line: 229; upvalues: Array (val); types: a3: function
    return Array.concat(
        a1,
        Array.filter(
            a2,
            function(a1_2) -- Line: 247; upvalues: a3 (val), a1 (val)
                return a3(a1_2, a1)
            end
        )
    )
end

return v1