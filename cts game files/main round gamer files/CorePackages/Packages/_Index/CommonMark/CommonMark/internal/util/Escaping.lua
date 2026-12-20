-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.util.Escaping
-- Decompile time: 10.31 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CaseFolding = require(CommonMark.internal.data.CaseFolding)
local Html5Entities = require(CommonMark.internal.util.Html5Entities)
local Utf8 = require(CommonMark.internal.port.Utf8)
local byte = string.byte
local find = string.find
local gsub = string.gsub
local sub = string.sub
local v1 = {ESCAPABLE = "[!\"#$%%&'()*+,./:;<=>?@%[\\%]^_`{|}~%-]"}
local u28 = "^\\" .. v1.ESCAPABLE

local function findPattern(a1, a2, a3) -- Line: 38; upvalues: find (val); types: a1: string, a2: string, a3: number
    local v1 = find(a1, a2, a3 + 1)

    if v1 then
        return v1 - 1
    end

    return -1
end

local function matchEntity(a1, a2) -- Line: 47; upvalues: find (val); types: a1: string, a2: number
    local v1, v2, v3
    local v4 = a2 + 1
    _, v1 = find(a1, "^#[Xx][0-9A-Fa-f]*;", v4 + 1)

    if v1 ~= nil then
        v2 = v1 - v4 - 3

        if v2 >= 1 and v2 <= 6 then
            return v1
        end

        return nil
    end

    v2, v3 = find(a1, "^#[0-9]*;", v4 + 1)
    v1 = v3

    if v1 ~= nil then
        v2 = v1 - v4 - 2

        if v2 >= 1 and v2 <= 7 then
            return v1
        end

        return nil
    end

    v2, v3 = find(a1, "^[A-Za-z][A-Za-z0-9]*;", v4 + 1)
    v1 = v3

    if v1 == nil then
        return nil
    end

    v2 = v1 - v4 - 2

    if v2 >= 1 and v2 <= 31 then
        return v1
    end

    return nil
end

local function findEntityOrEscapedChar(a1, a2)
    -- Line: 68
    -- upvalues: find (val), byte (val), u28 (val), matchEntity (val)
    -- types: a1: string, a2: number
    local v1
    local v2 = find(a1, "[\\&]", a2 + 1)
    local v3 = if not v2 then -1 else v2 - 1
    local v4 = a1

    while v3 ~= -1 do
        if byte(v4, v3 + 1) ~= 92 then
            v2 = matchEntity(v4, v3)
        else
            _, v1 = find(v4, u28, v3 + 1)
            v2 = v1
        end

        if v2 ~= nil then
            return v3, v2
        end

        v1 = find(v4, "[\\&]", v3 + 1 + 1)
        v3 = if not v1 then -1 else v1 - 1
    end

    return -1, -1
end

local function encodedLength(a1) -- Line: 88; types: a1: number
    if a1 < 128 then
        return 1
    end

    if a1 < 2048 then
        return 2
    end

    if a1 < 65536 then
        return 3
    end

    return 4
end

local function findEscapeInUri(a1, a2)
    -- Line: 108
    -- upvalues: find (val), byte (val), Utf8 (val)
    -- types: a1: string, a2: number
    local v1
    local v2 = find(a1, "[^:/?#@!$&'()*+,;=A-Za-z0-9%-._~]", a2 + 1)

    if (if not v2 then -1 else v2 - 1) == -1 then
        return -1, -1
    end

    if byte(a1, v1 + 1) == 37 then
        local v3
        _, v3 = find(a1, "^[0-9A-Fa-f]?[0-9A-Fa-f]?", v1 + 2)

        return v1, v3
    end

    local v4 = Utf8.codePointAt(a1, v1)

    return v1,
        v1
            + (if not (v4 < 128) then
                if not (v4 < 2048) then if not (v4 < 65536) then 4 else 3 else 2
            else
                1)
end

local u34 = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F"}

local function u51(a1) -- Line: 126; upvalues: byte (val), sub (val), Html5Entities (val)
    if byte(a1, 1) == 92 then
        return (sub(a1, 2, #a1))
    end

    return Html5Entities.entityToString(a1)
end

local function u52(a1) -- Line: 134; upvalues: byte (val), sub (val), u34 (val)
    local v1, v2

    if byte(a1, 1) == 37 then
        if #a1 == 3 then
            return a1
        end

        return "%25" .. sub(a1, 2, #a1)
    end

    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v1 = byte(a1, i)
        v2 = u34[v1 // 16 + 1]
        v3[i] = "%" .. v2 .. u34[v1 % 16 + 1]
    end

    return table.concat(v3)
end

local u53 = {["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;", ["\""] = "&quot;"}

function v1.escapeHtml(a1) -- Line: 163; upvalues: find (val), gsub (val), u53 (val); types: a1: string
    if find(a1, "[&<>\"]") == nil then
        return a1
    end

    return (gsub(a1, "[&<>\"]", u53))
end

local function replaceAll(a1, a2, a3)
    -- Line: 173
    -- upvalues: sub (val)
    -- types: a1: function, a2: string, a3: function
    local v1, v2
    local v3, v4 = a1(a2, 0)

    if v3 == -1 then
        return a2
    end

    local v5 = {}
    local v6 = 0
    local v7 = 0

    repeat
        v6 = v6 + 1
        v5[v6] = (sub(a2, v7 + 1, v3))
        v6 = v6 + 1
        v5[v6] = (a3((sub(a2, v3 + 1, v4))))
        v1, v2 = a1(a2, v4)
        v4 = v2
    until v1 == -1

    if v7 ~= #a2 then
        v5[v6 + 1] = (sub(a2, v7 + 1, #a2))
    end

    return table.concat(v5)
end

function v1.unescapeString(a1)
    -- Line: 200
    -- upvalues: find (val), replaceAll (val), findEntityOrEscapedChar (val), u51 (val)
    -- types: a1: string
    if find(a1, "[\\&]") ~= nil then
        return replaceAll(findEntityOrEscapedChar, a1, u51)
    end

    return a1
end

function v1.percentEncodeUrl(a1)
    -- Line: 208
    -- upvalues: replaceAll (val), findEscapeInUri (val), u52 (val)
    -- types: a1: string
    return replaceAll(findEscapeInUri, a1, u52)
end

local function trim(a1) -- Line: 214; upvalues: byte (val), sub (val); types: a1: string
    local v1 = 0
    local v2 = #a1

    while v1 < v2 do
        if not ((byte(a1, v1 + 1)) <= 32) then
            break
        end

        v1 = v1 + 1
    end

    while v1 < v2 do
        if not ((byte(a1, v2 - 1 + 1)) <= 32) then
            break
        end

        v2 = v2 - 1
    end

    return (sub(a1, v1 + 1, v2))
end

local function caseFold(a1)
    -- Line: 231
    -- upvalues: find (val), Utf8 (val), CaseFolding (val), sub (val)
    -- types: a1: string
    local v1, v2, v3, v4, v5
    local v6 = find(a1, "[A-Z€-ÿ]", 1)

    if (if not v6 then -1 else v6 - 1) == -1 then
        return a1
    end

    v6 = {}
    local v7 = 0
    local v8 = 0
    local v9 = a1

    while v1 ~= -1 do
        v2 = Utf8.codePointAt(v9, v1)
        v3 = if not (v2 < 128) then
            if not (v2 < 2048) then if not (v2 < 65536) then 4 else 3 else 2
        else
            1
        v4 = CaseFolding[v2]

        if v4 ~= nil then
            v7 = v7 + 1
            v6[v7] = (sub(v9, v8 + 1, v1))
            v7 = v7 + 1
            v6[v7] = v4
            v8 = v1 + v3
        end

        v5 = find(v9, "[A-Z€-ÿ]", v1 + v3 + 1)
        v1 = if not v5 then -1 else v5 - 1
    end

    v6[v7 + 1] = (sub(v9, v8 + 1, #v9))

    return table.concat(v6)
end

function v1.normalizeLabelContent(a1)
    -- Line: 258
    -- upvalues: trim (val), caseFold (val), gsub (val)
    -- types: a1: string
    return (gsub(caseFold((trim(a1))), "[ \t\r\n]+", " "))
end

v1._findEntityOrEscapedChar = findEntityOrEscapedChar
v1._findEscapeInUri = findEscapeInUri

return v1