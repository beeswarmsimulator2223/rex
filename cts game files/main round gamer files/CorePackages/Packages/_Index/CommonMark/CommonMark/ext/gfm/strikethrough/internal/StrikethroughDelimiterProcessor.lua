-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.strikethrough.internal.StrikethroughDelimiterProcessor
-- Decompile time: 2.82 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.delimiter.DelimiterProcessor)
require(CommonMark.parser.delimiter.DelimiterRun)

local Nodes = require(CommonMark.node.Nodes)
local SourceSpans = require(CommonMark.node.SourceSpans)
local Strikethrough = require(CommonMark.ext.gfm.strikethrough.Strikethrough)
local u29 = {}
u29.__index = u29

function u29.new(a1) -- Line: 35; upvalues: u29 (val); types: a1: boolean?
    return (setmetatable(
        {_requireTwoTildes = a1 == true},
        u29
    ))
end

function u29.getOpeningCharacter(a1) -- Line: 40
    return 126
end

function u29.getClosingCharacter(a1) -- Line: 44
    return 126
end

function u29.getMinLength(a1) -- Line: 48
    if a1._requireTwoTildes then
        return 2
    end

    return 1
end

function u29.process(a1, a2, a3) -- Line: 52; upvalues: Strikethrough (val), SourceSpans (val), Nodes (val)
    local v1 = a2:length()

    if v1 == a3:length() then
        v1 = a2:length()

        if v1 <= 2 then
            v1 = a2:getOpener()
            local literal = v1.literal
            local v2 = Strikethrough(if a2:length() ~= 1 then literal .. literal else literal)
            local v3 = SourceSpans.new()

            v3:addAllFrom((a2:getOpeners((a2:length()))))

            for i in Nodes.between(v1, a3:getCloser()) do
                v2:appendChild(i)
                v3:addAll((i:getSourceSpans()))
            end

            v3:addAllFrom((a3:getClosers((a3:length()))))
            v2:setSourceSpans((v3:getSourceSpans()))
            v1:insertAfter(v2)

            return a2:length()
        end
    end

    return 0
end

return u29