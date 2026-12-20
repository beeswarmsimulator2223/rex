-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.Tables.StreamingHeader
-- Decompile time: 8.44 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)
local byte = string.byte
local find = string.find
local gsub = string.gsub
local match = string.match
local rep = string.rep
local split = string.split

local function cellCount(a1) -- Line: 19; upvalues: match (val), gsub (val); types: a1: string
    local v1
    _, v1 = gsub(gsub(gsub(gsub(match(a1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", ""), "\\|", ""), "|", "")

    return v1 + 1
end

local function isBlank(a1) -- Line: 28; upvalues: find (val); types: a1: string
    return find(a1, "%S") == nil
end

local function isDelimiterRow(a1) -- Line: 32; upvalues: find (val), match (val), gsub (val); types: a1: string
    if not find(a1, "|", 1, true) then
        return false
    end

    for i in string.gmatch((gsub(gsub(match(a1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", "")) .. "|", "([^|]*)|") do
        if not match(i, "^%s*:?%-+:?%s*$") then
            return false
        end
    end

    return true
end

local function couldBecomeDelimiterRow(a1, a2)
    -- Line: 47
    -- upvalues: find (val), cellCount (val)
    -- types: a1: string, a2: number
    local v1 = false

    if find(a1, "^[%s|:%-]*$") ~= nil then
        if find(a1, "%S") == nil then
            v1 = cellCount(a1) <= a2
        else
            v1 = false

            if find(a1, "|", 1, true) ~= nil then
                v1 = cellCount(a1) <= a2
            end
        end
    end

    return v1
end

local function delimiterRow(a1) -- Line: 53; upvalues: rep (val); types: a1: number
    return "|" .. rep(" --- |", a1)
end

local function startsHeader(a1, a2) -- Line: 57; upvalues: byte (val), find (val); types: a1: table, a2: number
    local v1 = false

    if byte(a1[a2], 1) == 124 then
        v1 = true

        if a2 ~= 1 then
            v1 = find(a1[a2 - 1], "%S") == nil
        end
    end

    return v1
end

local u24 = setmetatable(
    {},
    {__mode = "k"}
)

local function withBlockSpans(a1) -- Line: 64; upvalues: u24 (val)
    local v1 = u24[a1]

    if v1 == nil then
        local v2 = table.clone(a1)
        v2.includeSourceSpans = "BLOCKS"
        u24[a1] = (table.freeze(v2))
    end

    return v1
end

local function endsInParagraph(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: CommonMark (val), u24 (val)
    -- types: a1: string, a2: number, a3: number
    local parse = CommonMark.parse
    local v1 = u24[a4]

    if v1 == nil then
        local v2 = table.clone(a4)
        v2.includeSourceSpans = "BLOCKS"
        u24[a4] = (table.freeze(v2))
    end

    local v3 = parse(a1, v1):getLastChild()

    if v3 ~= nil and v3.kind == "Paragraph" then
        local v4 = v3:getSourceSpans()
        v1 = false

        if #v4 == a3 - a2 + 1 then
            v1 = false

            if v4[1]:getLineIndex() == a2 then
                v1 = v4[#v4]:getLineIndex() == a3
            end
        end

        return v1
    end

    return false
end

local v1 = {}

local function lineStart(a1, a2) -- Line: 94; upvalues: byte (val); types: a1: string, a2: number
    local v1 = a2

    while v1 > 1 do
        if byte(a1, v1 - 1) == 10 then
            break
        end

        v1 = v1 - 1
    end

    return v1
end

local function endsNearPipe(a1) -- Line: 104; upvalues: byte (val); types: a1: string
    local v1 = #a1 + 1

    while v1 > 1 do
        if byte(a1, v1 - 1) == 10 then
            break
        end

        v1 = v1 - 1
    end

    if byte(a1, v1) == 124 then
        return true
    end

    local v2 = false

    if v1 > 1 then
        local v3 = v1 - 1

        while v3 > 1 do
            if byte(a1, v3 - 1) == 10 then
                break
            end

            v3 = v3 - 1
        end

        v2 = byte(a1, v3) == 124
    end

    return v2
end

function v1.complete(a1, a2)
    -- Line: 113
    -- upvalues: find (val), gsub (val), byte (val), split (val), cellCount (val), isDelimiterRow (val)
    -- upvalues: endsInParagraph (val), rep (val)
    -- types: a1: string
    local v1, v2, v3, v4
    local v5 = #(if find(a1, "\r", 1, true) == nil then a1 else gsub(a1, "\r\n?", "\n")) + 1

    while v5 > 1 do
        if byte(v1, v5 - 1) == 10 then
            break
        end

        v5 = v5 - 1
    end

    if byte(v1, v5) ~= 124 then
        v2 = false

        if v5 > 1 then
            v4 = v5 - 1

            while v4 > 1 do
                if byte(v1, v4 - 1) == 10 then
                    break
                end

                v4 = v4 - 1
            end

            v2 = byte(v1, v4) == 124
        end
    else
        v2 = true
    end

    if not v2 then
        return a1
    end

    v2 = split(v1, "\n")
    v5 = #v2

    if v5 >= 2 then
        local v6 = v5 - 1
        v3 = false

        if byte(v2[v6], 1) == 124 then
            v3 = true

            if v6 ~= 1 then
                v3 = find(v2[v6 - 1], "%S") == nil
            end
        end

        if v3 then
            v6 = cellCount(v2[v5 - 1])
            v4 = v2[v5]
            local v7 = if not (find(v4, "%S") == nil) then v5 - 1 else v5 - 2
            local v8 = false

            if find(v4, "^[%s|:%-]*$") ~= nil then
                if find(v4, "%S") == nil then
                    v8 = cellCount(v4) <= v6
                else
                    v8 = false

                    if find(v4, "|", 1, true) ~= nil then
                        v8 = cellCount(v4) <= v6
                    end
                end
            end

            if v8 then
                if isDelimiterRow(v4) and cellCount(v4) == v6 then
                    return a1
                end

                if endsInParagraph(v1, v5 - 2, v7, a2) then
                    v2[v5] = "|" .. rep(" --- |", v6)
                    return table.concat(v2, "\n")
                end
            end

            return a1
        end
    end

    v3 = false

    if byte(v2[v5], 1) == 124 then
        v3 = true

        if v5 ~= 1 then
            v3 = find(v2[v5 - 1], "%S") == nil
        end
    end

    if v3 and endsInParagraph(v1, v5 - 1, v5 - 1, a2) then
        return v1 .. "\n" .. "|" .. rep(" --- |", (cellCount(v2[v5])))
    end

    return a1
end

return v1