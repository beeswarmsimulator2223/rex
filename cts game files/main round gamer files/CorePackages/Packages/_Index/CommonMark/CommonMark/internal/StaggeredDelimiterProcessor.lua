-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.StaggeredDelimiterProcessor
-- Decompile time: 3.12 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.delimiter.DelimiterProcessor)
require(CommonMark.parser.delimiter.DelimiterRun)

local u15 = {}
u15.__index = u15

function u15.new(a1) -- Line: 41; upvalues: u15 (val); types: a1: number
    return (setmetatable(
        {_minLength = 0, _rejectsByMultipleOf3Rule = false, _delim = a1, _processors = {}},
        u15
    ))
end

function u15.getOpeningCharacter(a1) -- Line: 50
    return a1._delim
end

function u15.getClosingCharacter(a1) -- Line: 54
    return a1._delim
end

function u15:getMinLength() -- Line: 58
    return self._minLength
end

function u15.add(a1, a2) -- Line: 65
    local v1
    local v2 = a2:getMinLength()
    local v3 = false

    for i, v in ipairs(a1._processors) do
        v1 = v:getMinLength()

        if v1 < v2 then
            table.insert(a1._processors, i, a2)

            v3 = true
            break
        end

        if v2 == v1 then
            error((("Cannot add two delimiter processors for char '%*' and minimum length %*; "):format(string.char(a1._delim), v2)) .. ("conflicting processors: %*, %*"):format(tostring(v), (tostring(a2))))
        end
    end

    if not v3 then
        table.insert(a1._processors, a2)

        a1._minLength = v2
    end

    local v4 = true

    for i2, i3 in ipairs(a1._processors) do
        if i3._rejectsByMultipleOf3Rule ~= true then
            v4 = false
        end
    end

    a1._rejectsByMultipleOf3Rule = v4
end

function u15:findProcessor(a2) -- Line: 95; types: a2: number
    for i, v in ipairs(self._processors) do
        if v:getMinLength() <= a2 then
            return v
        end
    end

    return self._processors[1]
end

function u15:process(a2, a3) -- Line: 104
    return (self:findProcessor((a2:length()))):process(a2, a3)
end

return u15