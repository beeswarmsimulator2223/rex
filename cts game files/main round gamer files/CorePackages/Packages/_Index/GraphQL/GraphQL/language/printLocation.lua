-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.printLocation
-- Decompile time: 5.17 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local String = LuauPolyfill.String
local getLocation = (require(Parent_3.location)).getLocation
local whitespace = nil
local leftPad = nil
local printSourceLocation = nil
local printPrefixedLines = nil

function printSourceLocation(a1, a2)
    -- Line: 34
    -- upvalues: whitespace (ref), String (val), printPrefixedLines (ref), Array (val)
    local v1
    local v2 = a1.locationOffset.column - 1
    local v3 = (whitespace(v2)) .. a1.body
    local v4 = a2.line - 1 + 1
    local v5 = a2.line + (a1.locationOffset.line - 1)
    local v6 = a2.column + (not (a2.line ~= 1) and v2 or 0)
    local v7 = a1.name .. ":" .. v5 .. ":" .. v6 .. "\n"
    local v8 = String.split(
        v3,
        {"\r\n", "\n", "\r"}
    )
    local v9 = v8[v4]
    local v10 = string.len(v9)

    if v10 > 120 then
        local slice, v11
        v10 = math.floor(v6 / 80) + 1
        local v12 = v6 % 80
        v1 = {}

        for i = 1, (string.len(v9)), 80 do
            slice = String.slice
            v11 = i + 80

            table.insert(v1, (slice(v9, i, v11)))
        end

        return v7
            .. printPrefixedLines(
                Array.concat(
                    {{tostring(v5), v1[1]}},
                    Array.map(
                        Array.slice(v1, 2, v10 + 1),
                        function(a1) -- Line: 61
                            return {"", a1}
                        end
                    ),
                    {{" ", (whitespace(v12 - 1)) .. "^"}},
                    {{"", v1[v10 + 1]}}
                )
            )
    end

    v1 = printPrefixedLines
    local v13 = {}
    local v14 = {v5 - 1, v8[v4 - 1]}
    local v15 = {"", (whitespace(v6 - 1)) .. "^"}
    local v16 = {v5 + 1, v8[v4 + 1]}
    v13[1] = v14
    v13[2] = {v5, v9}
    v13[3] = v15
    v13[4] = v16

    return v7 .. v1(v13)
end

function printPrefixedLines(a1) -- Line: 83; upvalues: Array (val), leftPad (ref)
    local v1 = Array.filter(
        a1,
        function(a1) -- Line: 84
            return a1[2] ~= nil
        end
    )
    local u14 = math.max(
        (table.unpack(
            (Array.map(
                v1,
                function(a1) -- Line: 89
                    return (string.len(a1[1]))
                end
            ))
        ))
    )

    return Array.join(
        Array.map(
            v1,
            function(a1) -- Line: 94; upvalues: leftPad (upval), u14 (val)
                local v1 = a1[1]
                local v2 = a1[2]
                local v3 = leftPad(u14, v1)

                return v3 .. (v2 and not (v2 == "") and " | " .. v2 or " |")
            end
        ),
        "\n"
    )
end

function whitespace(a1) -- Line: 103; types: a1: number
    return string.rep(" ", a1)
end

function leftPad(a1, a2) -- Line: 107; upvalues: whitespace (ref); types: a1: number, a2: string
    return (whitespace(a1 - string.len(a2))) .. a2
end

return {
    printSourceLocation = printSourceLocation,
    printLocation = function(a1) -- Line: 27; upvalues: printSourceLocation (ref), getLocation (val)
        return printSourceLocation(a1.source, getLocation(a1.source, a1.start))
    end,
}