-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Utils.SplitText
-- Decompile time: 7.63 ms

local u2 = table.freeze({Word = "Word", Symbol = "Symbol"})

local function isWhitespace(a1) -- Line: 15; types: a1: string
    return a1:match("%s") ~= nil
end

local function codepointEnd(a1, a2) -- Line: 19; types: a1: string, a2: number
    local v1 = utf8.offset(a1, a2 + 1)

    if v1 ~= nil then
        return v1 - 1
    end

    return #a1
end

local function newState(a1) -- Line: 39; types: a1: string
    return {
        _initialGuess = 1,
        _index = 1,
        _codepointIndex = 1,
        _step = 0,
        direction = 1,
        _text = a1,
    }
end

local u6 = {}

function u6.new(a1, a2, a3, a4)
    -- Line: 45
    -- upvalues: u6 (val)
    -- types: a1: string, a2: number, a3: number, a4: number
    local v1 = {
        _initialGuess = 1,
        _index = 1,
        _codepointIndex = 1,
        _step = 0,
        direction = 1,
        _text = a1,
    }
    v1._initialGuess = u6._guessInitialBreak(v1, a2, a3, a4)
    v1._index = v1._initialGuess

    u6.setDirection(v1, 1)

    return v1
end

function u6._guessInitialBreak(a1, a2, a3, a4) -- Line: 53; types: a1: table, a2: number, a3: number, a4: number
    return (math.max(math.floor(#a1._text * a4 / a3), 1))
end

function u6.findPossibleBreak(a1) -- Line: 62; types: a1: table
    local _index = a1._index
    local v1 = a1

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

function u6.setDirection(a1, a2) -- Line: 75; types: a1: table, a2: number
    a1.direction = a2

    if a2 ~= 1 then
        a1._index = a1._initialGuess
    end

    a1._step = if a2 ~= 1 then -1 else 1
end

local u11 = {}

function u11.new(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: u11 (val)
    -- types: a1: string, a2: number, a3: number, a4: number
    local v1 = {
        _initialGuess = 1,
        _index = 1,
        _codepointIndex = 1,
        _step = 0,
        direction = 1,
        _text = a1,
    }
    v1._initialGuess = u11._guessInitialBreak(v1, a2, a3, a4)
    v1._codepointIndex = v1._initialGuess

    return v1
end

function u11._guessInitialBreak(a1, a2, a3, a4) -- Line: 92; types: a1: table, a2: number, a3: number, a4: number
    return (math.max(math.floor(a2 * a4 / a3), 1))
end

function u11.findPossibleBreak(a1) -- Line: 101; types: a1: table
    a1._codepointIndex = a1._codepointIndex + a1._step
    local _text = a1._text
    local _codepointIndex = a1._codepointIndex
    local v1 = utf8.offset(_text, _codepointIndex + 1)

    if v1 ~= nil then
        return v1 - 1
    end

    return #_text
end

function u11.setDirection(a1, a2) -- Line: 106; types: a1: table, a2: number
    a1.direction = a2
    a1._step = if a2 ~= 1 then -1 else 1
end

local function splitWith(a1, a2, a3, a4, a5, a6)
    -- Line: 111
    -- types: a1: table, a2: function, a3: string, a4: number, a5: number, a6: number
    local v1, v2
    local v3 = a1.new(a3, a4, a5, a6)
    local v4 = a1.findPossibleBreak(v3)
    local v5 = a3:sub(1, v4)
    local v6 = v4

    a1.setDirection(v3, if not (a6 < a2(v5)) then 1 else -1)

    local v7 = 0
    local v8, v9, v10, v11, v12 = a4, a1, a3, a2, a6

    while v7 < v8 do
        v4 = v9.findPossibleBreak(v3)
        v5 = v10:sub(1, v4)

        if v2 ~= (if not (v12 < v11(v5)) then 1 else -1) then
            if v2 ~= 1 then
                break
            end

            v4 = v6

            return v10:sub(1, v4), v4
        end

        v2 = v1
        v6 = v4
        v7 = v7 + 1
    end

    return v5, v4
end

return {
    split = function(a1, a2, a3, a4)
        -- Line: 153
        -- upvalues: u2 (val), u6 (val), u11 (val), splitWith (val)
        -- types: a1: string, a2: function, a3: string, a4: number
        local v1 = utf8.len(a3)

        if v1 == nil then
            warn("Failed to get string length, it is probably malformed or non utf8")
            return a3
        end

        local v2 = a2(a3)

        if v2 <= a4 then
            return a3
        end

        local v3, v4 = splitWith(if a1 ~= u2.Word then u11 else u6, a2, a3, v1, v2, a4)

        if v4 ~= 0 and v4 ~= #a3 then
            return v3, (a3:sub(v4 + 1))
        end

        return a3
    end,
    SplitBy = u2,
}