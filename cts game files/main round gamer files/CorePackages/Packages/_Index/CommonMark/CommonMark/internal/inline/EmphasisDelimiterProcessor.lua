-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.inline.EmphasisDelimiterProcessor
-- Decompile time: 6.23 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.delimiter.DelimiterProcessor)
require(CommonMark.parser.delimiter.DelimiterRun)

local Nodes = require(CommonMark.node.Nodes)
local SourceSpans = require(CommonMark.node.SourceSpans)
local u23 = {}
u23.__index = u23

function u23.new(a1, a2) -- Line: 58; upvalues: Nodes (val), u23 (val); types: a1: number, a2: table?
    local minLength = if a2 == nil then 1 else if a2.minLength == nil then 1 else a2.minLength

    if minLength ~= 1 and minLength ~= 2 then
        error((("EmphasisLikeDelimiterProcessor minLength must be 1 or 2, got %*"):format(minLength)))
    end

    local v1 = {_rejectsByMultipleOf3Rule = true, _delimiterChar = a1, _minLength = minLength}
    local createEmphasis = if a2 == nil then
        Nodes.Emphasis
    else
        if a2.createEmphasis == nil then Nodes.Emphasis else a2.createEmphasis
    v1._createEmphasis = createEmphasis
    local createStrongEmphasis = if a2 == nil then
        Nodes.StrongEmphasis
    else
        if a2.createStrongEmphasis == nil then Nodes.StrongEmphasis else a2.createStrongEmphasis
    v1._createStrongEmphasis = createStrongEmphasis

    return (setmetatable(v1, u23))
end

function u23.getOpeningCharacter(a1) -- Line: 77
    return a1._delimiterChar
end

function u23.getClosingCharacter(a1) -- Line: 81
    return a1._delimiterChar
end

function u23.getMinLength(a1) -- Line: 86
    return a1._minLength
end

function u23.process(a1, a2, a3) -- Line: 90; upvalues: SourceSpans (val), Nodes (val)
    local v1, v2, v3, v4

    if not a2:canClose() and not a3:canOpen() then
        if not (2 <= (a2:length())) or not (2 <= (a3:length())) then
            v1 = 1
            v2 = a1._createEmphasis((string.char(a1._delimiterChar)))
        else
            v1 = 2
            v2 = a1._createStrongEmphasis((string.char(a1._delimiterChar, a1._delimiterChar)))
        end

        v3 = SourceSpans.empty()
        v3:addAllFrom((a2:getOpeners(v1)))

        v4 = a2:getOpener()

        for i in Nodes.between(v4, a3:getCloser()) do
            v2:appendChild(i)
            v3:addAll((i:getSourceSpans()))
        end

        v3:addAllFrom((a3:getClosers(v1)))
        v2:setSourceSpans((v3:getSourceSpans()))
        v4:insertAfter(v2)

        return v1
    end

    if a3:originalLength() % 3 ~= 0 and ((a2:originalLength()) + a3:originalLength()) % 3 == 0 then
        return 0
    end

    if not (2 <= (a2:length())) or not (2 <= (a3:length())) then
        v1 = 1
        v2 = a1._createEmphasis((string.char(a1._delimiterChar)))
    else
        v1 = 2
        v2 = a1._createStrongEmphasis((string.char(a1._delimiterChar, a1._delimiterChar)))
    end

    v3 = SourceSpans.empty()
    v3:addAllFrom((a2:getOpeners(v1)))

    v4 = a2:getOpener()

    for j in Nodes.between(v4, a3:getCloser()) do
        v2:appendChild(j)
        v3:addAll((j:getSourceSpans()))
    end

    v3:addAllFrom((a3:getClosers(v1)))
    v2:setSourceSpans((v3:getSourceSpans()))
    v4:insertAfter(v2)

    return v1
end

return u23