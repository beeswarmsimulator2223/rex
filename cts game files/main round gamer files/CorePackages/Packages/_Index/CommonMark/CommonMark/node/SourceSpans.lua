-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.SourceSpans
-- Decompile time: 2.55 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local SourceSpan = require(CommonMark.node.SourceSpan)
local u9 = {}
u9.__index = u9

function u9.new() -- Line: 28; upvalues: u9 (val)
    return (setmetatable(
        {},
        u9
    ))
end

function u9.empty() -- Line: 32; upvalues: u9 (val)
    return u9.new()
end

function u9:getSourceSpans() -- Line: 36
    if self._sourceSpans ~= nil then
        return self._sourceSpans
    end

    return {}
end

function u9.addAllFrom(a1, a2) -- Line: 40; types: a2: table
    for i, v in ipairs(a2) do
        a1:addAll((v:getSourceSpans()))
    end
end

function u9:addAll(a2) -- Line: 46; upvalues: SourceSpan (val); types: a2: table
    if #a2 == 0 then
        return
    end

    if self._sourceSpans == nil then
        self._sourceSpans = {}
    end

    local _sourceSpans = self._sourceSpans

    if #_sourceSpans == 0 then
        table.move(a2, 1, #a2, 1, _sourceSpans)
        return
    end

    local v1 = #_sourceSpans - 1
    local v2 = _sourceSpans[v1 + 1]
    local v3 = a2[1]

    if (v2:getInputIndex()) + v2:getLength() ~= v3:getInputIndex() then
        table.move(a2, 1, #a2, #_sourceSpans + 1, _sourceSpans)
        return
    end

    local v4 = v1 + 1
    _sourceSpans[v4] = (SourceSpan.of(v2:getLineIndex(), v2:getColumnIndex(), v2:getInputIndex(), (v2:getLength()) + v3:getLength()))

    table.move(a2, 2, #a2, #_sourceSpans + 1, _sourceSpans)
end

return u9