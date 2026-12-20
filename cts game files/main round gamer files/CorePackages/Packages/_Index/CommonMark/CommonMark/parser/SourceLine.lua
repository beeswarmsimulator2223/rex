-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.SourceLine
-- Decompile time: 2.54 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local SourceSpan = require(CommonMark.node.SourceSpan)
local sub = string.sub
local u10 = {}
u10.__index = u10

local function new(a1, a2) -- Line: 25; upvalues: u10 (val); types: a1: string
    return (setmetatable(
        {_content = a1, _sourceSpan = a2},
        u10
    ))
end

function u10.of(a1, a2) -- Line: 32; upvalues: u10 (val); types: a1: string
    return (setmetatable(
        {_content = a1, _sourceSpan = a2},
        u10
    ))
end

function u10.getContent(a1) -- Line: 36
    return a1._content
end

function u10.getSourceSpan(a1) -- Line: 40
    return a1._sourceSpan
end

function u10.substring(a1, a2, a3)
    -- Line: 44
    -- upvalues: sub (val), SourceSpan (val), u10 (val)
    -- types: a2: number, a3: number
    local _content = a1._content

    if a2 < 0 or a3 < a2 or #_content < a3 then
        error((("begin %*, end %*, length %*"):format(a2, a3, #_content)))
    end

    local v1 = sub(_content, a2 + 1, a3)
    local v2 = nil
    local _sourceSpan = a1._sourceSpan

    if _sourceSpan ~= nil then
        local v3 = a3 - a2

        if v3 ~= 0 then
            local v4 = _sourceSpan:getColumnIndex() + a2
            local v5 = _sourceSpan:getInputIndex() + a2
            v2 = SourceSpan.of(_sourceSpan:getLineIndex(), v4, v5, v3)
        end
    end

    return u10.of(v1, v2)
end

return u10