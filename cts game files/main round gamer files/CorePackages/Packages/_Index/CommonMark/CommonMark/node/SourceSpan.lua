-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.SourceSpan
-- Decompile time: 3.42 ms

local u0 = {}
u0.__index = u0

local function new(a1, a2, a3, a4)
    -- Line: 26
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    if a1 < 0 then
        error((("lineIndex %* must be >= 0"):format(a1)))
    end

    if a2 < 0 then
        error((("columnIndex %* must be >= 0"):format(a2)))
    end

    if a3 < 0 then
        error((("inputIndex %* must be >= 0"):format(a3)))
    end

    if a4 < 0 then
        error((("length %* must be >= 0"):format(a4)))
    end

    return (setmetatable(
        {_lineIndex = a1, _columnIndex = a2, _inputIndex = a3, _length = a4},
        u0
    ))
end

function u0.of(a1, a2, a3, a4)
    -- Line: 47
    -- upvalues: new (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    return (new(a1, a2, a3, a4))
end

function u0.getLineIndex(a1) -- Line: 54
    return a1._lineIndex
end

function u0.getColumnIndex(a1) -- Line: 58
    return a1._columnIndex
end

function u0.getInputIndex(a1) -- Line: 62
    return a1._inputIndex
end

function u0.getLength(a1) -- Line: 66
    return a1._length
end

function u0:subSpan(a2, a3) -- Line: 73; upvalues: new (val); types: a2: number, a3: number?
    local _length = self._length

    if a3 == nil then
        return self:subSpan(a2, _length)
    end

    if a2 < 0 then
        error((("beginIndex %* + must be >= 0"):format(a2)))
    end

    if _length < a2 then
        error((("beginIndex %* must be <= length %*"):format(a2, _length)))
    end

    if a3 < 0 then
        error((("endIndex %* + must be >= 0"):format(a3)))
    end

    if _length < a3 then
        error((("endIndex %* must be <= length %*"):format(a3, _length)))
    end

    if a3 < a2 then
        error((("beginIndex %* must be <= endIndex %*"):format(a2, a3)))
    end

    if a2 == 0 and a3 == _length then
        return self
    end

    return (new(self._lineIndex, self._columnIndex + a2, self._inputIndex + a2, a3 - a2))
end

function u0.equals(a1, a2) -- Line: 102
    if a1 == a2 then
        return true
    end

    if a2 == nil then
        return false
    end

    local v1 = false

    if a1._lineIndex == a2._lineIndex then
        v1 = false

        if a1._columnIndex == a2._columnIndex then
            v1 = false

            if a1._inputIndex == a2._inputIndex then
                v1 = a1._length == a2._length
            end
        end
    end

    return v1
end

function u0.toString(a1) -- Line: 116
    return (("SourceSpan{line=%*, column=%*, input=%*, length=%*}"):format(a1._lineIndex, a1._columnIndex, a1._inputIndex, a1._length))
end

return u0