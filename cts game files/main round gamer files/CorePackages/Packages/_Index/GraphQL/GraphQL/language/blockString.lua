-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.blockString
-- Decompile time: 7.56 ms

local Parent_2 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local String = LuauPolyfill.String
local getBlockStringIndentation = nil

function isBlank(a1) -- Line: 51; types: a1: string
    local v1
    local v2 = #a1

    for i = 1, v2 do
        v1 = string.sub(a1, i, i)

        if v1 ~= " " and v1 ~= "\t" then
            return false
        end
    end

    return true
end

function getBlockStringIndentation(a1) -- Line: 62; upvalues: String (val); types: a1: string
    local v1
    local v2 = true
    local v3 = true
    local v4 = 0
    local v5 = nil
    local v6 = 1
    local v7 = string.len(a1)
    local v8 = a1

    while v6 <= v7 do
        v1 = String.charCodeAt(v8, v6)

        if v1 == 13 and String.charCodeAt(v8, v6 + 1) == 10 then
            v6 = v6 + 1
        end

        if v1 == 10 then
            v2 = false
            v3 = true
            v4 = 0
        elseif v1 == 9 then
            v4 = v4 + 1
        elseif v1 ~= 32 then
            if v3 and v2 ~= true then
                if v5 == nil or v4 < v5 then
                    v5 = v4
                end
            end

            v3 = false
        else
            v4 = v4 + 1
        end

        v6 = v6 + 1
    end

    return v5 and v5 or 0
end

return {
    getBlockStringIndentation = getBlockStringIndentation,
    dedentBlockStringValue = function(a1)
        -- Line: 22
        -- upvalues: String (val), getBlockStringIndentation (ref), Array (val)
        -- types: a1: string
        local v1 = {"\r\n", "\n", "\r"}
        local v2 = String.split(a1, v1)
        local v3 = getBlockStringIndentation(a1)

        if v3 ~= 0 then
            v1 = #v2

            for i = 2, v1 do
                v2[i] = (String.slice(v2[i], v3 + 1))
            end
        end

        v1 = 0

        while v1 < #v2 do
            if not isBlank(v2[v1 + 1]) then
                break
            end

            v1 = v1 + 1
        end

        local v4 = #v2

        while v1 < v4 do
            if not isBlank(v2[v4 - 1 + 1]) then
                break
            end

            v4 = v4 - 1
        end

        return Array.join(Array.slice(v2, v1 + 1, v4 + 1), "\n")
    end,
    printBlockString = function(a1, a2, a3) -- Line: 102; types: a1: string, a2: string?, a3: boolean?
        local v1 = a2 or ""
        local v2 = if a3 ~= nil then a3 else false
        local v3 = string.find(a1, "\n") == nil
        local v4 = true

        if string.sub(a1, 1, 1) ~= " " then
            v4 = string.sub(a1, 1, 1) == "\t"
        end

        local v5 = string.sub(a1, #a1, #a1) == "\""
        local v6 = string.sub(a1, #a1, #a1) == "\\"
        local v7 = true

        if v3 then
            v7 = v5 or v6 or v2
        end

        local v8 = ""

        if v7 and (v3 and v4) ~= true then
            v8 = v8 .. "\n" .. v1
        end

        v8 = v8 .. (not (v1 == "") and string.gsub(a1, "\n", "\n" .. v1) or a1)

        if v7 then
            v8 = v8 .. "\n"
        end

        return "\"\"\"" .. (string.gsub(v8, "\"\"\"", "\\\"\"\"")) .. "\"\"\""
    end,
}