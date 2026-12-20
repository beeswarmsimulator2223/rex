-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.util.LineReader
-- Decompile time: 1.32 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Characters = require(CommonMark.text.Characters)
local byte = string.byte
local sub = string.sub
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 38; upvalues: u11 (val); types: a1: string
    return (setmetatable(
        {_position = 0, _input = a1, _limit = #a1},
        u11
    ))
end

local line = nil

function u11.readLine(a1) -- Line: 53; upvalues: line (ref), Characters (val), sub (val), byte (val)
    local _input = a1._input

    if _input == nil then
        error("LineReader is closed")
    end

    local _position = a1._position

    if a1._limit <= _position then
        return line(a1, nil, nil)
    end

    local v1 = Characters.findLineBreak(_input, _position)

    if v1 == -1 then
        a1._position = a1._limit
        return line(a1, sub(_input, _position + 1, a1._limit), nil)
    end

    if byte(_input, v1 + 1) == 10 then
        a1._position = v1 + 1
        return line(a1, sub(_input, _position + 1, v1), "\n")
    end

    if byte(_input, v1 + 1 + 1) == 10 then
        a1._position = v1 + 2
        return line(a1, sub(_input, _position + 1, v1), "\r\n")
    end

    a1._position = v1 + 1

    return line(a1, sub(_input, _position + 1, v1), "\r")
end

function u11.getLineTerminator(a1) -- Line: 87
    return a1._lineTerminator
end

function u11.close(a1) -- Line: 93
    if a1._input == nil then
        return
    end

    a1._input = nil
end

function line(a1, a2, a3) -- Line: 101; types: a2: string?, a3: string?
    a1._lineTerminator = a3
    return a2
end

return u11