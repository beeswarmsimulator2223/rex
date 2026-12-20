-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.lexer
-- Decompile time: 24.80 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Number = LuauPolyfill.Number
local String = LuauPolyfill.String
local isNaN = Number.isNaN
local HttpService = game:GetService("HttpService")
local syntaxError = require(Parent.error.syntaxError).syntaxError

require(script.Parent.source)

local tokenKind = require(Parent_3.tokenKind)
local Token = require(Parent_3.ast).Token
local TokenKind = tokenKind.TokenKind
local toUnicodeString = require(Parent.luaUtils.toUnicodeString)
local dedentBlockStringValue = (require(Parent_3.blockString)).dedentBlockStringValue
local readBlockString = nil
local readString = nil
local char2hex = nil

local function uniCharCode(a1, a2, a3, a4) -- Line: 88; upvalues: char2hex (ref)
    local v1 = char2hex(a1)
    local v2 = char2hex(a2)
    local v3 = char2hex(a3)
    local v4 = char2hex(a4)

    if not (v1 < 0) and not (v2 < 0) and not (v3 < 0) and not (v4 < 0) then
        return (bit32.bor(bit32.lshift(v1, 12), bit32.lshift(v2, 8), bit32.lshift(v3, 4), v4))
    end

    return -1
end

function char2hex(a1) -- Line: 108
    if a1 >= 48 and a1 <= 57 then
        return a1 - 48
    end

    if a1 >= 65 and a1 <= 70 then
        return a1 - 55
    end

    if a1 >= 97 and a1 <= 102 then
        return a1 - 87
    end

    return -1
end

local function readName(a1, a2, a3, a4, a5)
    -- Line: 126
    -- upvalues: String (val), isNaN (val), Token (val), TokenKind (val)
    -- types: a2: number, a3: number, a4: number
    local v1, v2, v3, v4, v5
    local body = a1.body
    local u72 = string.len(body)
    local u65 = a2 + 1
    local u10 = 0

    local function v6() -- Line: 132; upvalues: u65 (ref), u72 (val)
        return u65 ~= u72 + 1
    end

    local function v7() -- Line: 135; upvalues: u10 (ref), String (upval), body (val), u65 (ref), isNaN (upval)
        u10 = String.charCodeAt(body, u65)
        return not isNaN(u10)
    end

    local function v8() -- Line: 139; upvalues: u10 (ref)
        return u10 == 95
    end

    local function v9() -- Line: 142; upvalues: u10 (ref)
        local v1 = false

        if u10 >= 48 then
            v1 = u10 <= 57
        end

        return v1
    end

    local function v10() -- Line: 145; upvalues: u10 (ref)
        local v1 = false

        if u10 >= 65 then
            v1 = u10 <= 90
        end

        return v1
    end

    local function v11() -- Line: 148; upvalues: u10 (ref)
        local v1 = false

        if u10 >= 97 then
            v1 = u10 <= 122
        end

        return v1
    end

    local function v12() -- Line: 151; upvalues: u10 (ref)
        local v1 = u10 == 95

        if not v1 then
            v1 = false

            if u10 >= 48 then
                v1 = u10 <= 57
            end

            if not v1 then
                v1 = false

                if u10 >= 65 then
                    v1 = u10 <= 90
                end

                if not v1 then
                    v1 = false

                    if u10 >= 97 then
                        v1 = u10 <= 122
                    end
                end
            end
        end

        return v1
    end

    while true do
        if not (u65 ~= u72 + 1) then
            break
        end

        u10 = String.charCodeAt(body, u65)

        if isNaN(u10) then
            break
        end

        v2 = u10 == 95

        if not v2 then
            v2 = false

            if u10 >= 48 then
                v2 = u10 <= 57
            end

            if not v2 then
                v2 = false

                if u10 >= 65 then
                    v2 = u10 <= 90
                end

                if not v2 then
                    v2 = false

                    if u10 >= 97 then
                        v2 = u10 <= 122
                    end
                end
            end
        end

        if not v2 then
            break
        end

        u65 = u65 + 1
    end

    return (Token.new(TokenKind.NAME, v1, u65, v3, v4, v5, (String.slice(body, v1, u65))))
end

local function readComment(a1, a2, a3, a4, a5)
    -- Line: 179
    -- upvalues: String (val), isNaN (val), Token (val), TokenKind (val)
    -- types: a2: number, a3: number, a4: number
    local body, v1
    local v2 = a2

    repeat
        v2 = v2 + 1

        if isNaN((String.charCodeAt(a1.body, v2))) then
            break
        end
    until not (v1 > 31) and v1 ~= 9

    return Token.new(TokenKind.COMMENT, v3, v2, v4, v5, v6, String.slice(body, v3 + 1, v2))
end

function printCharCode(a1)
    -- Line: 201
    -- upvalues: isNaN (val), TokenKind (val), HttpService (val), toUnicodeString (val)
    -- types: a1: number
    if isNaN(a1) then
        return TokenKind.EOF
    end

    if a1 < 127 then
        return HttpService:JSONEncode((string.char(a1)))
    end

    return toUnicodeString(a1)
end

function readDigits(a1, a2, a3)
    -- Line: 220
    -- upvalues: String (val), syntaxError (val)
    -- types: a2: number, a3: number
    local v1 = a2
    local v2 = a3

    if v2 >= 48 and v2 <= 57 then
        repeat
            v1 = v1 + 1
            v2 = String.charCodeAt(a1.body, v1)
        until not (v2 >= 48) or not (v2 <= 57)

        return v1
    end

    error(syntaxError(a1, v1, "Invalid number, expected digit but got: " .. (printCharCode(v2)) .. "."))
end

function unexpectedCharacterMessage(a1) -- Line: 245; types: a1: number
    if a1 < 32 and a1 ~= 9 and a1 ~= 10 and a1 ~= 13 then
        return "Cannot contain the invalid character " .. (printCharCode(a1)) .. "."
    end

    if a1 == 39 then
        return "Unexpected single quote character ('), did you mean to use a double quote (\")?"
    end

    return "Cannot parse the unexpected character " .. (printCharCode(a1)) .. "."
end

function isNameStart(a1) -- Line: 259; types: a1: number
    local v1 = a1 == 95
    local v2 = false

    if a1 >= 65 then
        v2 = a1 <= 90
    end

    local v3 = false

    if a1 >= 97 then
        v3 = a1 <= 122
    end

    return v1 or v2 or v3
end

function readNumber(a1, a2, a3, a4, a5, a6)
    -- Line: 274
    -- upvalues: String (val), syntaxError (val), Token (val), TokenKind (val)
    -- types: a2: number, a3: number, a4: number, a5: number
    local body = a1.body
    local v1 = a3
    local v2 = a2
    local v3 = false

    if v1 == 45 then
        v2 = v2 + 1
        v1 = String.charCodeAt(body, v2)
    end

    if v1 ~= 48 then
        v2 = readDigits(a1, v2, v1)
        v1 = String.charCodeAt(body, v2)
    else
        v2 = v2 + 1
        v1 = String.charCodeAt(body, v2)

        if v1 >= 48 and v1 <= 57 then
            error(syntaxError(a1, v2, "Invalid number, unexpected digit after 0: " .. (printCharCode(v1)) .. "."))
        end
    end

    if v1 == 46 then
        v3 = true
        v2 = v2 + 1
        v1 = String.charCodeAt(body, v2)
        v2 = readDigits(a1, v2, v1)
        v1 = String.charCodeAt(body, v2)
    end

    if v1 == 69 or v1 == 101 then
        v3 = true
        v2 = v2 + 1
        v1 = String.charCodeAt(body, v2)

        if v1 == 43 or v1 == 45 then
            v2 = v2 + 1
            v1 = String.charCodeAt(body, v2)
        end

        v2 = readDigits(a1, v2, v1)
        v1 = String.charCodeAt(body, v2)
    end

    if v1 == 46 or isNameStart(v1) then
        error(syntaxError(a1, v2, "Invalid number, expected digit but got: " .. (printCharCode(v1)) .. "."))
    end

    return Token.new(v3 and TokenKind.FLOAT or TokenKind.INT, a2, v2, a4, a5, a6, String.slice(body, a2, v2))
end

local function readToken(a1, a2)
    -- Line: 359
    -- upvalues: String (val), Token (val), TokenKind (val), readComment (val), readBlockString (ref), readString (ref)
    -- upvalues: readName (val), syntaxError (val)
    -- types: a1: table
    local line, v1, v2
    local source = a1.source
    local body = source.body
    local v3 = utf8.len(body)

    assert(v3 ~= nil, "invalid utf8 supplied for token")

    local _end = a2._end
    local v4, v5 = a1, a2

    while _end <= v3 do
        v1 = String.charCodeAt(body, _end)
        line = v4.line
        v2 = _end - v4.lineStart

        if v1 ~= 65279 and v1 ~= 9 and v1 ~= 32 and v1 ~= 44 then
            if v1 == 10 then
                _end = _end + 1
                v4.line = v4.line + 1
                v4.lineStart = _end - 1
                continue
            end

            if v1 == 13 then
                _end = if String.charCodeAt(body, _end + 1) ~= 10 then _end + 1 else _end + 2
                v4.line = v4.line + 1
                v4.lineStart = _end - 1
                continue
            end

            if v1 == 33 then
                return Token.new(TokenKind.BANG, _end, _end + 1, line, v2, v5)
            end

            if v1 == 35 then
                return readComment(source, _end, line, v2, v5)
            end

            if v1 == 36 then
                return Token.new(TokenKind.DOLLAR, _end, _end + 1, line, v2, v5)
            end

            if v1 == 38 then
                return Token.new(TokenKind.AMP, _end, _end + 1, line, v2, v5)
            end

            if v1 == 40 then
                return Token.new(TokenKind.PAREN_L, _end, _end + 1, line, v2, v5)
            end

            if v1 == 41 then
                return Token.new(TokenKind.PAREN_R, _end, _end + 1, line, v2, v5)
            end

            if v1 == 46 then
                if String.charCodeAt(body, _end + 1) == 46
                    and String.charCodeAt(body, _end + 2) == 46 then
                    return Token.new(TokenKind.SPREAD, _end, _end + 3, line, v2, v5)
                end

                error(syntaxError(source, _end, unexpectedCharacterMessage(v1)))
                continue
            end

            if v1 == 58 then
                return Token.new(TokenKind.COLON, _end, _end + 1, line, v2, v5)
            end

            if v1 == 61 then
                return Token.new(TokenKind.EQUALS, _end, _end + 1, line, v2, v5)
            end

            if v1 == 64 then
                return Token.new(TokenKind.AT, _end, _end + 1, line, v2, v5)
            end

            if v1 == 91 then
                return Token.new(TokenKind.BRACKET_L, _end, _end + 1, line, v2, v5)
            end

            if v1 == 93 then
                return Token.new(TokenKind.BRACKET_R, _end, _end + 1, line, v2, v5)
            end

            if v1 == 123 then
                return Token.new(TokenKind.BRACE_L, _end, _end + 1, line, v2, v5)
            end

            if v1 == 124 then
                return Token.new(TokenKind.PIPE, _end, _end + 1, line, v2, v5)
            end

            if v1 == 125 then
                return Token.new(TokenKind.BRACE_R, _end, _end + 1, line, v2, v5)
            end

            if v1 == 34 then
                if String.charCodeAt(body, _end + 1) == 34
                    and String.charCodeAt(body, _end + 2) == 34 then
                    return readBlockString(source, _end, line, v2, v5, v4)
                end

                return readString(source, _end, line, v2, v5)
            end

            if v1 ~= 45
                and v1 ~= 48
                and v1 ~= 49
                and v1 ~= 50
                and v1 ~= 51
                and v1 ~= 52
                and v1 ~= 53
                and v1 ~= 54
                and v1 ~= 55
                and v1 ~= 56
                and v1 ~= 57 then
                if v1 ~= 65
                    and v1 ~= 66
                    and v1 ~= 67
                    and v1 ~= 68
                    and v1 ~= 69
                    and v1 ~= 70
                    and v1 ~= 71
                    and v1 ~= 72
                    and v1 ~= 73
                    and v1 ~= 74
                    and v1 ~= 75
                    and v1 ~= 76
                    and v1 ~= 77
                    and v1 ~= 78
                    and v1 ~= 79
                    and v1 ~= 80
                    and v1 ~= 81
                    and v1 ~= 82
                    and v1 ~= 83
                    and v1 ~= 84
                    and v1 ~= 85
                    and v1 ~= 86
                    and v1 ~= 87
                    and v1 ~= 88
                    and v1 ~= 89
                    and v1 ~= 90
                    and v1 ~= 95
                    and v1 ~= 97
                    and v1 ~= 98
                    and v1 ~= 99
                    and v1 ~= 100
                    and v1 ~= 101
                    and v1 ~= 102
                    and v1 ~= 103
                    and v1 ~= 104
                    and v1 ~= 105
                    and v1 ~= 106
                    and v1 ~= 107
                    and v1 ~= 108
                    and v1 ~= 109
                    and v1 ~= 110
                    and v1 ~= 111
                    and v1 ~= 112
                    and v1 ~= 113
                    and v1 ~= 114
                    and v1 ~= 115
                    and v1 ~= 116
                    and v1 ~= 117
                    and v1 ~= 118
                    and v1 ~= 119
                    and v1 ~= 120
                    and v1 ~= 121
                    and v1 ~= 122 then
                    error(syntaxError(source, _end, unexpectedCharacterMessage(v1)))
                    continue
                end

                return readName(source, _end, line, v2, v5)
            end

            return readNumber(source, _end, v1, line, v2, v5)
        end

        _end = _end + 1
    end

    return Token.new(TokenKind.EOF, v3 + 1, v3 + 1, v4.line, _end - v4.lineStart, v5)
end

local u55 = {}
u55.__index = u55

function u55.new(a1) -- Line: 558; upvalues: Token (val), TokenKind (val), u55 (val)
    local v1 = Token.new(TokenKind.SOF, 1, 1, 0, 0, nil)
    return (setmetatable(
        {
            source = a1,
            lastToken = v1,
            token = v1,
            line = 1,
            lineStart = 0,
        },
        u55
    ))
end

function u55.advance(a1) -- Line: 571
    a1.lastToken = a1.token
    a1.token = a1:lookahead()

    return a1.token
end

function u55:lookahead() -- Line: 577; upvalues: TokenKind (val), readToken (val)
    local token = self.token

    if token.kind ~= TokenKind.EOF then
        local v1

        repeat
            if not token.next then
                v1 = readToken(self, token)
                token.next = v1
                v1.prev = token
                token = v1
            else
                token = token.next
            end
        until token.kind ~= TokenKind.COMMENT
    end

    return token
end

function readBlockString(a1, a2, a3, a4, a5, a6)
    -- Line: 623
    -- upvalues: isNaN (val), String (val), Token (val), TokenKind (val), dedentBlockStringValue (val)
    -- upvalues: syntaxError (val)
    local v1, v2, v3
    local body = a1.body
    local v4 = a2 + 3
    local v5 = v4
    local v6 = ""
    local v7, v8, v9, v10 = a2, a3, a4, a5

    while v4 <= string.len(body) do
        if isNaN(String.charCodeAt(body, v4)) then
            break
        end

        v3 = String.charCodeAt(body, v4)

        if v3 == 34
            and String.charCodeAt(body, v4 + 1) == 34
            and String.charCodeAt(body, v4 + 2) == 34 then
            v6 = v6 .. String.slice(body, v5, v4)
            return Token.new(TokenKind.BLOCK_STRING, v7, v4 + 3, v8, v9, v10, dedentBlockStringValue(v6))
        end

        if v3 < 32 and v3 ~= 9 and v3 ~= 10 and v3 ~= 13 then
            error(syntaxError(v1, v4, "Invalid character within String: " .. (printCharCode(v3)) .. "."))
        end

        if v3 == 10 then
            v4 = v4 + 1
            v2.line = v2.line + 1
            v2.lineStart = v4 - 1
        elseif v3 == 13 then
            v4 = if String.charCodeAt(body, v4 + 1) ~= 10 then v4 + 1 else v4 + 2
            v2.line = v2.line + 1
            v2.lineStart = v4 - 1
        elseif v3 ~= 92
            or String.charCodeAt(body, v4 + 1) ~= 34
            or String.charCodeAt(body, v4 + 2) ~= 34
            or String.charCodeAt(body, v4 + 3) ~= 34 then
            v4 = v4 + 1
        else
            v6 = v6 .. (String.slice(body, v5, v4)) .. "\"\"\""
            v4 = v4 + 4
            v5 = v4
        end
    end

    error(syntaxError(v1, v4, "Unterminated string."))
end

function readString(a1, a2, a3, a4, a5)
    -- Line: 697
    -- upvalues: String (val), isNaN (val), Token (val), TokenKind (val), syntaxError (val), uniCharCode (ref)
    local v1, v2
    local body = a1.body
    local v3 = utf8.len(body)

    assert(v3 ~= nil, "invalid utf8 sequence detected")

    local v4 = a2 + 1
    local v5 = v4
    local v6 = ""
    local v7, v8, v9, v10, v11 = a2, a3, a4, a5, a1

    while v4 <= v3 do
        v1 = String.charCodeAt(body, v4)

        if isNaN(v1) then
            break
        end

        if v1 == 34 then
            v6 = v6 .. String.slice(body, v5, v4)
            return Token.new(TokenKind.STRING, v7, v4 + 1, v8, v9, v10, v6)
        end

        if v1 == 10 or v1 == 13 then
            break
        end

        if v1 < 32 and v1 ~= 9 then
            error(syntaxError(v11, v4, "Invalid character within String: " .. (printCharCode(v1)) .. "."))
        end

        v4 = v4 + 1

        if v1 == 92 then
            v6 = v6 .. String.slice(body, v5, v4 - 1)
            v1 = String.charCodeAt(body, v4)

            if v1 == 34 then
                v6 = v6 .. "\""
            elseif v1 == 47 then
                v6 = v6 .. "/"
            elseif v1 == 92 then
                v6 = v6 .. "\\"
            elseif v1 == 98 then
                v6 = v6 .. "\008"
            elseif v1 == 102 then
                v6 = v6 .. "\012"
            elseif v1 == 110 then
                v6 = v6 .. "\n"
            elseif v1 == 114 then
                v6 = v6 .. "\r"
            elseif v1 == 116 then
                v6 = v6 .. "\t"
            elseif v1 ~= 117 then
                error(syntaxError(v11, v4, "Invalid character escape sequence: \\" .. (utf8.char(v1)) .. "."))
            else
                v2 = uniCharCode(String.charCodeAt(body, v4 + 1), String.charCodeAt(body, v4 + 2), String.charCodeAt(body, v4 + 3), String.charCodeAt(body, v4 + 4))

                if v2 < 0 then
                    error(syntaxError(v11, v4, "Invalid character escape sequence: \\u" .. (String.slice(body, v4 + 1, v4 + 5)) .. "."))
                end

                v6 = v6 .. utf8.char(v2)
                v4 = v4 + 4
            end

            v4 = v4 + 1
            v5 = v4
        end
    end

    error(syntaxError(v11, v4, "Unterminated string."))
end

return {
    Lexer = u55,
    isPunctuatorTokenKind = function(a1) -- Line: 600; upvalues: TokenKind (val)
        local v1 = true

        if a1 ~= TokenKind.BANG then
            v1 = true

            if a1 ~= TokenKind.DOLLAR then
                v1 = true

                if a1 ~= TokenKind.AMP then
                    v1 = true

                    if a1 ~= TokenKind.PAREN_L then
                        v1 = true

                        if a1 ~= TokenKind.PAREN_R then
                            v1 = true

                            if a1 ~= TokenKind.SPREAD then
                                v1 = true

                                if a1 ~= TokenKind.COLON then
                                    v1 = true

                                    if a1 ~= TokenKind.EQUALS then
                                        v1 = true

                                        if a1 ~= TokenKind.AT then
                                            v1 = true

                                            if a1 ~= TokenKind.BRACKET_L then
                                                v1 = true

                                                if a1 ~= TokenKind.BRACKET_R then
                                                    v1 = true

                                                    if a1 ~= TokenKind.BRACE_L then
                                                        v1 = true

                                                        if a1 ~= TokenKind.PIPE then
                                                            v1 = a1 == TokenKind.BRACE_R
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return v1
    end,
}