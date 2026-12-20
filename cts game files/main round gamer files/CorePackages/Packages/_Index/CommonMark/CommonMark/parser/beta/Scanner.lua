-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.beta.Scanner
-- Decompile time: 14.64 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.text.CharMatcher)

local Position = require(CommonMark.parser.beta.Position)
local SourceLine = require(CommonMark.parser.SourceLine)
local SourceLines = require(CommonMark.parser.SourceLines)

require(CommonMark.node.SourceSpan)

local Utf8 = require(CommonMark.internal.port.Utf8)
local byte = string.byte
local char = string.char
local find = string.find
local sub = string.sub
local u35 = {}
u35.__index = u35
u35.END = 0

function u35.new(a1, a2, a3)
    -- Line: 71
    -- upvalues: SourceLine (val), u35 (val)
    -- types: a1: table, a2: number, a3: number
    local v1 = {
        _lineLength = 0,
        _lines = a1,
        _lineIndex = a2,
        _index = a3,
        _line = SourceLine.of("", nil),
    }
    local v2 = setmetatable(v1, u35)

    if #a1 > 0 then
        v2:checkPosition(a2, a3)
        v2:setLine(a1[a2 + 1])
    end

    return v2
end

function u35.of(a1) -- Line: 86; upvalues: u35 (val)
    return u35.new(a1:getLines(), 0, 0)
end

function u35:peek() -- Line: 90; upvalues: byte (val)
    if self._index < self._lineLength then
        return byte(self._line:getContent(), self._index + 1)
    end

    if self._lineIndex < #self._lines - 1 then
        return 10
    end

    return 0
end

function u35.peekCodePoint(a1) -- Line: 103; upvalues: Utf8 (val)
    if a1._index < a1._lineLength then
        return Utf8.codePointAt(a1._line:getContent(), a1._index)
    end

    if a1._lineIndex < #a1._lines - 1 then
        return 10
    end

    return 0
end

function u35.peekPreviousCodePoint(a1) -- Line: 116; upvalues: Utf8 (val)
    if 0 < a1._index then
        return Utf8.codePointBefore(a1._line:getContent(), a1._index)
    end

    if 0 < a1._lineIndex then
        return 10
    end

    return 0
end

function u35.hasNext(a1) -- Line: 128
    if a1._index < a1._lineLength then
        return true
    end

    return a1._lineIndex < #a1._lines - 1
end

function u35:next() -- Line: 137; upvalues: SourceLine (val)
    self._index = self._index + 1

    if self._lineLength < self._index then
        self._lineIndex = self._lineIndex + 1

        if not (self._lineIndex < #self._lines) then
            self:setLine((SourceLine.of("", nil)))
        else
            self:setLine(self._lines[self._lineIndex + 1])
        end

        self._index = 0
    end
end

function u35.nextChar(a1, a2) -- Line: 151; types: a2: number
    if a1:peek() ~= a2 then
        return false
    end

    a1:next()

    return true
end

function u35.nextString(a1, a2) -- Line: 162; upvalues: sub (val); types: a2: string
    if a1._index < a1._lineLength and a1._index + #a2 <= a1._lineLength then
        if sub(a1._line:getContent(), a1._index + 1, a1._index + #a2) ~= a2 then
            return false
        end

        a1._index = a1._index + #a2

        return true
    end

    return false
end

function u35.matchMultiple(a1, a2) -- Line: 174; types: a2: number
    local v1 = 0

    while a1:peek() == a2 do
        v1 = v1 + 1
        a1:next()
    end

    return v1
end

function u35.match(a1, a2) -- Line: 183
    local v1 = 0

    while true do
        if not a2:matches((a1:peek())) then
            break
        end

        v1 = v1 + 1
        a1:next()
    end

    return v1
end

function u35.whitespace(a1) -- Line: 192
    local v1
    local v2 = 0
    local v3 = a1

    while true do
        v1 = v3:peek()

        if v1 == 32 or v1 == 9 or v1 == 10 or v1 == 11 or v1 == 12 then
            v2 = v2 + 1
            v3:next()
            continue
        end

        if v1 ~= 13 then
            break
        end

        v2 = v2 + 1
        v3:next()
    end

    return v2
end

local u49 = {}

local function findCharPattern(a1) -- Line: 208; upvalues: u49 (val), char (val); types: a1: number
    local v1 = u49[a1]

    if v1 == nil then
        local v2

        if a1 >= 48 then
            v2 = true

            if not (a1 <= 57) then
                if not (a1 >= 65) then
                    v2 = false

                    if a1 >= 97 then
                        v2 = a1 <= 122
                    end
                else
                    v2 = true

                    if not (a1 <= 90) then
                        v2 = false

                        if a1 >= 97 then
                            v2 = a1 <= 122
                        end
                    end
                end
            end
        elseif not (a1 >= 65) then
            v2 = false

            if a1 >= 97 then
                v2 = a1 <= 122
            end
        else
            v2 = true

            if not (a1 <= 90) then
                v2 = false

                if a1 >= 97 then
                    v2 = a1 <= 122
                end
            end
        end

        v1 = "[\000" .. (if not v2 then "%" else "") .. (char(a1)) .. "]"
        u49[a1] = v1
    end

    return v1
end

function u35.findChar(a1, a2) -- Line: 225; upvalues: find (val), u49 (val), char (val); types: a2: number
    local _lineLength, v1, v2, v3, v4
    local v5 = 0
    local v6, v7 = a1, a2

    while true do
        if v6._index < v6._lineLength then
            v2 = v6._line:getContent()
            v3 = u49[v7]

            if v3 == nil then
                if v7 >= 48 then
                    v4 = true

                    if not (v7 <= 57) then
                        if not (v7 >= 65) then
                            v4 = false

                            if v7 >= 97 then
                                v4 = v7 <= 122
                            end
                        else
                            v4 = true

                            if not (v7 <= 90) then
                                v4 = false

                                if v7 >= 97 then
                                    v4 = v7 <= 122
                                end
                            end
                        end
                    end
                elseif not (v7 >= 65) then
                    v4 = false

                    if v7 >= 97 then
                        v4 = v7 <= 122
                    end
                else
                    v4 = true

                    if not (v7 <= 90) then
                        v4 = false

                        if v7 >= 97 then
                            v4 = v7 <= 122
                        end
                    end
                end

                v3 = "[\000" .. (if not v4 then "%" else "") .. (char(v7)) .. "]"
                u49[v7] = v3
            end

            v1 = find(v2, v3, v6._index + 1)
            _lineLength = if v1 == nil then v6._lineLength else v1 - 1
            v5 = v5 + (_lineLength - v6._index)
            v6._index = _lineLength
        end

        v1 = v6:peek()

        if v1 == 0 then
            return -1
        end

        if v1 == v7 then
            return v5
        end

        v5 = v5 + 1
        v6:next()
    end
end

function u35.findMatcher(a1, a2) -- Line: 245
    local v1
    local v2 = 0

    while true do
        v1 = a1:peek()

        if v1 == 0 then
            break
        end

        if a2:matches(v1) then
            return v2
        end

        v2 = v2 + 1
        a1:next()
    end

    return -1
end

function u35.position(a1) -- Line: 261; upvalues: Position (val)
    return Position.new(a1._lineIndex, a1._index)
end

function u35.setPosition(a1, a2) -- Line: 265
    a1:checkPosition(a2.lineIndex, a2.index)

    a1._lineIndex = a2.lineIndex
    a1._index = a2.index

    a1:setLine(a1._lines[a1._lineIndex + 1])
end

function u35.getSource(a1, a2, a3) -- Line: 274; upvalues: sub (val), SourceLines (val), SourceLine (val)
    local v1, v2, v3, v4

    if a2.lineIndex ~= a3.lineIndex then
        v1 = SourceLines.empty()
        v2 = a1._lines[a2.lineIndex + 1]

        v1:addLine((v2:substring(a2.index, #(v2:getContent()))))

        v4 = a2.lineIndex + 1
        v3 = a3.lineIndex - 1

        for i = v4, v3 do
            v1:addLine(a1._lines[i + 1])
        end

        v1:addLine((a1._lines[a3.lineIndex + 1]:substring(0, a3.index)))

        return v1
    end

    v1 = a1._lines[a2.lineIndex + 1]
    v2 = v1:getContent()

    if a2.index < 0 or a3.index < a2.index then
        error((("begin %*, end %*, length %*"):format(a2.index, a3.index, #v2)))
    else
        local index_2 = a3.index

        if #v2 < index_2 then
            error((("begin %*, end %*, length %*"):format(a2.index, a3.index, #v2)))
        end
    end

    v3 = sub(v2, a2.index + 1, a3.index)
    local v5 = nil
    v4 = v1:getSourceSpan()

    if v4 ~= nil then
        v5 = v4:subSpan(a2.index, a3.index)
    end

    return SourceLines.of(SourceLine.of(v3, v5))
end

function u35:setLine(a2) -- Line: 308
    self._line = a2
    self._lineLength = #a2:getContent()
end

function u35:checkPosition(a2, a3) -- Line: 313; types: a2: number, a3: number
    if a2 < 0 or #self._lines <= a2 then
        error((("Line index %* out of range, number of lines: %*"):format(a2, #self._lines)))
    end

    local v1 = self._lines[a2 + 1]

    if a3 < 0 or #v1:getContent() < a3 then
        error((("Index %* out of range, line length: %*"):format(a3, #(v1:getContent()))))
    end
end

return u35