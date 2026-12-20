-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMarkComplianceParser.Utils
-- Decompile time: 6.35 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Constants = require(Markdown.Parsers.Constants)

require(Markdown.Types)

local u12 = {
    BOLD = {char = "*", length = 1},
    BOLD_2 = {char = "*", length = 2},
    ITALIC = {char = "_", length = 1},
    ITALIC_2 = {char = "_", length = 2},
    STRIKE = {char = "~", length = 1},
    INLINE_CODE = {char = "`", length = 1},
}
local u19 = {}

function u19.getDelimiterInfo(a1) -- Line: 67; upvalues: u12 (val); types: a1: string
    return u12[a1]
end

function u19.causesLineBreak(a1) -- Line: 71
    local v1 = true

    if a1.name == "TEXT" then
        v1 = string.find(a1.text, "\n", 0, true) ~= nil
    end

    return v1
end

function u19.getTokenNameFromCharAndLength(a1, a2) -- Line: 75; types: a2: number
    if a1 == "`" then
        return "INLINE_CODE"
    end

    if a1 == "~" then
        return "STRIKE"
    end

    if a2 == 2 then
        if a1 == "*" then
            return "BOLD_2"
        end

        return "ITALIC_2"
    end

    if a1 == "*" then
        return "BOLD"
    end

    return "ITALIC"
end

function u19.canDelimitersMatch(a1, a2) -- Line: 87
    if a1.runLength ~= 0 and a2.runLength ~= 0 then
        local canClose = a1.canOpen and a1.canClose or a2.canOpen and a2.canClose

        if not canClose then
            return true
        end

        if a1.runLength % 3 == 0 and a2.runLength % 3 == 0 then
            return true
        end

        if (a1.runLength + a2.runLength) % 3 == 0 then
            return false
        end

        return true
    end

    return false
end

function u19.addDelimiterMatch(a1, a2) -- Line: 114
    local v1
    local matches = a1.matches or {}
    a1.matches = matches
    local v2 = 1
    local v3 = #matches
    local v4 = v3 + 1

    while v2 <= v3 do
        v1 = math.floor((v2 + v3) / 2)

        if not (a2.with.startIdx < matches[v1].with.startIdx) then
            v2 = v1 + 1
        else
            v4 = v1
            v3 = v1 - 1
        end
    end

    table.insert(matches, v4, a2)
end

function u19.isWhitespace(a1) -- Line: 140; upvalues: Constants (val); types: a1: string?
    if a1 and #a1 ~= 0 then
        if a1:match(Constants.ASCII.WHITESPACE_PATTERN) ~= nil
            or Constants.UNICODE.WHITESPACE[utf8.codepoint(a1)] then
            return true
        end

        return false
    end

    return true
end

function u19.isPunctuation(a1) -- Line: 162; upvalues: Constants (val); types: a1: string?
    if a1 and #a1 ~= 0 then
        if a1:match(Constants.ASCII.PUNCTUATION_PATTERN)
            or Constants.UNICODE.PUNCTUATION[(utf8.codepoint(a1))] then
            return true
        end

        return false
    end

    return false
end

function u19.isLeftFlanking(a1, a2) -- Line: 183; upvalues: u19 (val); types: a1: string?, a2: string?
    if u19.isWhitespace(a2) then
        return false
    end

    if not u19.isPunctuation(a2) then
        return true
    end

    return u19.isWhitespace(a1) or u19.isPunctuation(a1)
end

function u19.isRightFlanking(a1, a2) -- Line: 205; upvalues: u19 (val); types: a1: string?, a2: string?
    if u19.isWhitespace(a1) then
        return false
    end

    if not u19.isPunctuation(a1) then
        return true
    end

    return u19.isWhitespace(a2) or u19.isPunctuation(a2)
end

function u19.canOpenEmphasis(a1) -- Line: 227; upvalues: u19 (val)
    if a1.char == "`" then
        return true
    end

    if not u19.isLeftFlanking(a1.prevChar, a1.nextChar) then
        return false
    end

    if a1.char ~= "_" then
        return true
    end

    return not u19.isRightFlanking(a1.prevChar, a1.nextChar)
        or u19.isPunctuation(a1.prevChar)
end

function u19.canCloseEmphasis(a1) -- Line: 252; upvalues: u19 (val)
    if a1.char == "`" then
        return true
    end

    if not u19.isRightFlanking(a1.prevChar, a1.nextChar) then
        return false
    end

    if a1.char ~= "_" then
        return true
    end

    return not u19.isLeftFlanking(a1.prevChar, a1.nextChar)
        or u19.isPunctuation(a1.nextChar)
end

function u19.getCharacterContext(a1, a2, a3) -- Line: 275; types: a1: string, a2: number, a3: number
    local v1

    if #a1 == 0 then
        return {}
    end

    local v2 = nil
    local v3 = nil

    if a2 > 1 then
        v1 = utf8.offset(a1, -1, a2)

        if v1 then
            v2 = utf8.char(utf8.codepoint(a1, v1))
        end
    end

    v1 = a2 + a3

    if v1 <= #a1 then
        local v4 = utf8.offset(a1, 1, v1)

        if v4 then
            v3 = utf8.char(utf8.codepoint(a1, v4))
        end
    end

    return {prevChar = v2, nextChar = v3}
end

function u19.isInsideInlineCode(a1, a2, a3) -- Line: 309; types: a1: table, a2: number, a3: number?
    local length, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = a3 or #a1
    local v7, v8 = a1, a2

    for i = v6, 1, -1 do
        v2 = v7[i]

        if v2.offset <= v8 then
            break
        end

        if v2.name == "INLINE_CODE" then
            if not v5 or v5.offset - 1 ~= v2.offset then
                table.insert(
                    v4,
                    1,
                    {offset = v2.offset, length = #v2.text}
                )
            else
                v5.length = v5.length + 1
                v5.offset = v5.offset - 1
            end
        end
    end

    local v9 = false
    local v10 = 1

    while v10 <= #v4 do
        length = v4[v10].length
        v2 = nil
        v1 = v10 + 1
        v3 = #v4

        for j = v1, v3 do
            if v4[j].length == length then
                v2 = j
                break
            end
        end

        if not v2 then
            return true
        else
            v10 = v2 + 1
        end
    end

    return v9
end

return u19