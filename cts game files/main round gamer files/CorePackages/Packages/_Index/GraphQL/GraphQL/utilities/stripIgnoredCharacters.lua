-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.stripIgnoredCharacters
-- Decompile time: 3.43 ms

local Parent_2 = script.Parent.Parent
local language = Parent_2.language
local Parent = Parent_2.Parent
local String = require(Parent.LuauPolyfill).String
local source = require(language.source)
local Source = source.Source
local isSource = source.isSource
local TokenKind = require(language.tokenKind).TokenKind
local lexer = require(language.lexer)
local Lexer = lexer.Lexer
local isPunctuatorTokenKind = lexer.isPunctuatorTokenKind
local blockString = require(language.blockString)
local dedentBlockStringValue = blockString.dedentBlockStringValue
local getBlockStringIndentation = blockString.getBlockStringIndentation
local dedentBlockString = nil

function dedentBlockString(a1)
    -- Line: 118
    -- upvalues: String (val), dedentBlockStringValue (val), getBlockStringIndentation (val)
    -- types: a1: string
    local v1 = dedentBlockStringValue((String.slice(a1, 4, -3)))

    if 0 < (getBlockStringIndentation(v1)) then
        v1 = "\n" .. v1
    end

    local v2 = utf8.len(v1)
    local v3 = "invalid utf8 detected: " .. v1

    assert(v2 ~= nil, v3)

    local v4 = String.slice(v1, v2)
    local v5 = false

    if v4 == "\"" then
        v5 = String.slice(v1, -4) ~= "\\\"\"\""
    end

    if v5 or v4 == "\\" then
        v1 = v1 .. "\n"
    end

    return "\"\"\"" .. v1 .. "\"\"\""
end

return {
    stripIgnoredCharacters = function(a1)
        -- Line: 81
        -- upvalues: isSource (val), Source (val), Lexer (val), TokenKind (val), isPunctuatorTokenKind (val)
        -- upvalues: String (val), dedentBlockString (ref)
        local kind, token, v1, v2, v3
        local body = (if not isSource(a1) then Source.new(a1) else a1).body
        local v4 = Lexer.new(v1)
        local v5 = ""
        local v6 = false

        while v4:advance().kind ~= TokenKind.EOF do
            token = v4.token
            kind = token.kind
            v2 = not isPunctuatorTokenKind(token.kind)

            if v6 then
                if v2 or token.kind == TokenKind.SPREAD then
                    v5 = v5 .. " "
                end
            end

            v3 = String.slice(body, token.start, token._end)
            v5 = if kind ~= TokenKind.BLOCK_STRING then
                v5 .. v3
            else
                v5 .. dedentBlockString(v3)
            v6 = v2
        end

        return v5
    end,
}