-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Utils.SplitText
-- Decompile time: 5.34 ms

local Parent = (script:FindFirstAncestor("Utils")).Parent
local TextSplitBy = require(Parent.Enums.TextSplitBy)

local function isWhitespace(a1) -- Line: 9; types: a1: string
    return a1:match("%s") ~= nil
end

local function codepointEnd(a1, a2) -- Line: 14; types: a1: string, a2: number
    local v1 = utf8.offset(a1, a2 + 1)

    if v1 ~= nil then
        return v1 - 1
    end

    return #a1
end

local u12 = {}
u12.__index = u12

function u12.new(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: u12 (val)
    -- types: a1: string, a2: number, a3: number, a4: number
    local v1 = setmetatable(
        {},
        u12
    )
    v1._text = a1
    v1._initialGuess = v1:_guessInitialBreak(a2, a3, a4)
    v1._index = v1._initialGuess

    v1:setDirection(1)

    return v1
end

function u12:_guessInitialBreak(a2, a3, a4) -- Line: 44; types: self: table, a2: number, a3: number, a4: number
    return (math.max(math.floor(#self._text * a4 / a3), 1))
end

function u12:findPossibleBreak() -- Line: 48
    local _index = self._index
    local v1 = self

    while true do
        if v1.direction ~= 1 then
            if v1.direction == -1 and _index > 0 then
                if not (v1._text:sub(_index, _index):match("%s") ~= nil) then
                    _index = _index + v1._step
                    continue
                end

                v1._index = _index + v1._step

                return _index - 1
            end

            return _index
        else
            if not (_index <= #v1._text) then
                if v1.direction == -1 and _index > 0 then
                    if not (v1._text:sub(_index, _index):match("%s") ~= nil) then
                        _index = _index + v1._step
                        continue
                    end

                    v1._index = _index + v1._step

                    return _index - 1
                end

                return _index
            end

            if v1._text:sub(_index, _index):match("%s") ~= nil then
                v1._index = _index + v1._step
                return _index - 1
            end

            _index = _index + v1._step
        end
    end
end

function u12:setDirection(a2) -- Line: 63; types: self: table, a2: number
    self.direction = a2

    if a2 ~= 1 then
        self._index = self._initialGuess
    end

    self._step = if a2 ~= 1 then -1 else 1
end

local u17 = {}
u17.__index = u17

function u17.new(a1, a2, a3, a4)
    -- Line: 75
    -- upvalues: u17 (val)
    -- types: a1: string, a2: number, a3: number, a4: number
    local v1 = setmetatable(
        {},
        u17
    )
    v1._text = a1
    v1._initialGuess = v1:_guessInitialBreak(a2, a3, a4)
    v1._codepointIndex = v1._initialGuess
    v1._step = 0

    return v1
end

function u17._guessInitialBreak(a1, a2, a3, a4) -- Line: 84; types: a1: table, a2: number, a3: number, a4: number
    return (math.max(math.floor(a2 * a4 / a3), 1))
end

function u17:findPossibleBreak() -- Line: 88
    self._codepointIndex = self._codepointIndex + self._step
    local _text = self._text
    local _codepointIndex = self._codepointIndex
    local v1 = utf8.offset(_text, _codepointIndex + 1)

    if v1 ~= nil then
        return v1 - 1
    end

    return #_text
end

function u17:setDirection(a2) -- Line: 93
    self.direction = a2
    self._step = if a2 ~= 1 then -1 else 1
end

local function splitWith(a1, a2, a3, a4, a5, a6)
    -- Line: 98
    -- types: a1: table, a2: function, a3: string, a4: number, a5: number, a6: number
    local v1, v2
    local v3 = a1.new(a3, a4, a5, a6)
    local v4 = v3:findPossibleBreak()
    local v5 = a3:sub(1, v4)
    local v6 = v4

    v3:setDirection(if not (a6 < a2(v5)) then 1 else -1)

    local v7 = 0
    local v8, v9, v10, v11 = a4, a3, a2, a6

    while v7 < v8 do
        v4 = v3:findPossibleBreak()
        v5 = v9:sub(1, v4)

        if v2 ~= (if not (v11 < v10(v5)) then 1 else -1) then
            if v2 ~= 1 then
                break
            end

            v4 = v6

            return v9:sub(1, v4), v4
        end

        v2 = v1
        v6 = v4
        v7 = v7 + 1
    end

    return v5, v4
end

return function(a1, a2, a3, a4)
    -- Line: 174
    -- upvalues: TextSplitBy (val), u12 (val), u17 (val), splitWith (val)
    -- types: a2: function, a3: string, a4: number
    local v1 = utf8.len(a3)

    if v1 == nil then
        warn("Failed to get string length, it is probably malformed or non utf8")
        return a3
    end

    local v2 = a2(a3)

    if v2 <= a4 then
        return a3
    end

    local v3, v4 = splitWith(if a1 ~= TextSplitBy.Word then u17 else u12, a2, a3, v1, v2, a4)

    if v4 ~= 0 and v4 ~= #a3 then
        return v3, (a3:sub(v4 + 1))
    end

    return a3
end