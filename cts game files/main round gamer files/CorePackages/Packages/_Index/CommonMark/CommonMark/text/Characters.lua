-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.text.Characters
-- Decompile time: 4.92 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local UnicodeLetters = require(CommonMark.internal.data.UnicodeLetters)
local UnicodePunctuation = require(CommonMark.internal.data.UnicodePunctuation)
local UnicodeSpaceSeparators = require(CommonMark.internal.data.UnicodeSpaceSeparators)
local Utf8 = require(CommonMark.internal.port.Utf8)
local byte = string.byte
local char = string.char
local find = string.find
local u28 = {}

function u28.find(a1, a2, a3)
    -- Line: 29
    -- upvalues: find (val), char (val)
    -- types: a1: number, a2: string, a3: number
    local v1 = find(a2, char(a1), a3 + 1, true)

    if v1 then
        return v1 - 1
    end

    return -1
end

function u28.findLineBreak(a1, a2) -- Line: 34; upvalues: find (val); types: a1: string, a2: number
    local v1 = find(a1, "[\n\r]", a2 + 1)

    if v1 then
        return v1 - 1
    end

    return -1
end

function u28.isBlank(a1) -- Line: 40; upvalues: u28 (val); types: a1: string
    return (u28.skipSpaceTab(a1, 0, #a1)) == #a1
end

function u28.hasNonSpace(a1) -- Line: 44; upvalues: u28 (val); types: a1: string
    local v1 = #a1
    return u28.skip(32, a1, 0, v1) ~= v1
end

local function isInRanges(a1, a2) -- Line: 52; types: a1: table, a2: number
    local v1
    local v2 = 1
    local v3 = #a1 // 2
    local v4, v5 = a1, a2

    while v2 <= v3 do
        v1 = (v2 + v3) // 2

        if v5 < v4[v1 * 2 - 1] then
            v3 = v1 - 1
        elseif not (v4[v1 * 2] < v5) then
            return true
        else
            v2 = v1 + 1
        end
    end

    return false
end

function u28.isLetter(a1, a2)
    -- Line: 67
    -- upvalues: Utf8 (val), isInRanges (val), UnicodeLetters (val)
    -- types: a1: string, a2: number
    return (isInRanges(UnicodeLetters, (Utf8.codePointAt(a1, a2))))
end

function u28.isSpaceOrTab(a1, a2) -- Line: 75; upvalues: byte (val); types: a1: string, a2: number
    if not (a2 < #a1) then
        return false
    end

    local v1 = byte(a1, a2 + 1)

    if v1 ~= 32 and v1 ~= 9 then
        return false
    end

    return true
end

function u28.isPunctuationCodePoint(a1)
    -- Line: 86
    -- upvalues: isInRanges (val), UnicodePunctuation (val)
    -- types: a1: number
    if isInRanges(UnicodePunctuation, a1) then
        return true
    end

    local v1 = true

    if a1 ~= 36 then
        v1 = true

        if a1 ~= 43 then
            v1 = true

            if a1 ~= 60 then
                v1 = true

                if a1 ~= 61 then
                    v1 = true

                    if a1 ~= 62 then
                        v1 = true

                        if a1 ~= 94 then
                            v1 = true

                            if a1 ~= 96 then
                                v1 = true

                                if a1 ~= 124 then
                                    v1 = a1 == 126
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u28.isWhitespaceCodePoint(a1) -- Line: 107; upvalues: UnicodeSpaceSeparators (val); types: a1: number
    if a1 ~= 32 and a1 ~= 9 and a1 ~= 10 and a1 ~= 12 and a1 ~= 13 then
        return UnicodeSpaceSeparators[a1] == true
    end

    return true
end

function u28.skip(a1, a2, a3, a4)
    -- Line: 124
    -- upvalues: byte (val)
    -- types: a1: number, a2: string, a3: number, a4: number
    local v1 = a4 - 1

    for i = a3, v1 do
        if byte(a2, i + 1) ~= a1 then
            return i
        end
    end

    return a4
end

function u28.skipBackwards(a1, a2, a3, a4)
    -- Line: 133
    -- upvalues: byte (val)
    -- types: a1: number, a2: string, a3: number, a4: number
    for i = a3, a4, -1 do
        if byte(a2, i + 1) ~= a1 then
            return i
        end
    end

    return a4 - 1
end

function u28.skipSpaceTab(a1, a2, a3) -- Line: 142; upvalues: byte (val); types: a1: string, a2: number, a3: number
    local v1
    local v2 = a3 - 1

    for i = a2, v2 do
        v1 = byte(a1, i + 1)

        if v1 ~= 32 and v1 ~= 9 then
            return i
        end
    end

    return a3
end

function u28.skipSpaceTabBackwards(a1, a2, a3)
    -- Line: 152
    -- upvalues: byte (val)
    -- types: a1: string, a2: number, a3: number
    local v1

    for i = a2, a3, -1 do
        v1 = byte(a1, i + 1)

        if v1 ~= 32 and v1 ~= 9 then
            return i
        end
    end

    return a3 - 1
end

return u28