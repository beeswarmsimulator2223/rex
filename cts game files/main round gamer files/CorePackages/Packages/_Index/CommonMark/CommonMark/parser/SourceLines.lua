-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.SourceLines
-- Decompile time: 1.87 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.SourceLine)
require(CommonMark.node.SourceSpan)

local u13 = {}
u13.__index = u13

function u13.new() -- Line: 25; upvalues: u13 (val)
    return (setmetatable(
        {_lines = {}},
        u13
    ))
end

function u13.empty() -- Line: 29; upvalues: u13 (val)
    return u13.new()
end

function u13.of(a1) -- Line: 33; upvalues: u13 (val)
    local v1 = u13.new()
    v1:addLine(a1)

    return v1
end

function u13.ofList(a1) -- Line: 39; upvalues: u13 (val); types: a1: table
    local v1 = u13.new()
    table.move(a1, 1, #a1, 1, v1._lines)

    return v1
end

function u13:addLine(a2) -- Line: 45
    table.insert(self._lines, a2)
end

function u13.getLines(a1) -- Line: 49
    return a1._lines
end

function u13.isEmpty(a1) -- Line: 53
    return #a1._lines == 0
end

function u13:getContent() -- Line: 57
    local v1 = table.create(#self._lines)

    for i, v in ipairs(self._lines) do
        v1[i] = (v:getContent())
    end

    return table.concat(v1, "\n")
end

function u13.getSourceSpans(a1) -- Line: 65
    local v1
    local v2 = {}

    for i, v in ipairs(a1._lines) do
        v1 = v:getSourceSpan()

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return v2
end

return u13