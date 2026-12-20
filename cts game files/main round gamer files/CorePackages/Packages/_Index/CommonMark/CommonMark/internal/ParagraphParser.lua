-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.ParagraphParser
-- Decompile time: 4.07 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)
local DefinitionMap = require(CommonMark.node.DefinitionMap)

require(CommonMark.parser.InlineParser)

local LinkReferenceDefinitionParser = require(CommonMark.internal.LinkReferenceDefinitionParser)
require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)
require(CommonMark.parser.SourceLine)
require(CommonMark.parser.SourceLines)
require(CommonMark.node.SourceSpan)

local v1 = {__index = AbstractBlockParser}
local u55 = setmetatable(
    {},
    v1
)
u55.__index = u55

function u55.new(a1)
    -- Line: 45
    -- upvalues: Nodes (val), LinkReferenceDefinitionParser (val), u55 (val)
    -- types: a1: boolean?
    return (setmetatable(
        {
            _block = Nodes.Paragraph(),
            _linkReferenceDefinitionParser = LinkReferenceDefinitionParser.new(a1),
        },
        u55
    ))
end

function u55.canHaveLazyContinuationLines(a1) -- Line: 52
    return true
end

function u55.getBlock(a1) -- Line: 56
    return a1._block
end

function u55.tryContinue(a1, a2) -- Line: 60; upvalues: BlockContinue (val)
    if not a2:isBlank() then
        return BlockContinue.atIndex(a2:getIndex())
    end

    return BlockContinue.none()
end

function u55.addLine(a1, a2) -- Line: 68
    a1._linkReferenceDefinitionParser:parse(a2)
end

function u55:addSourceSpan(a2) -- Line: 72
    self._linkReferenceDefinitionParser:addSourceSpan(a2)
end

function u55:getDefinitions() -- Line: 78; upvalues: DefinitionMap (val)
    local LinkReferenceDefinition = DefinitionMap.new("LinkReferenceDefinition")

    for i, v in ipairs(self._linkReferenceDefinitionParser:getDefinitions()) do
        LinkReferenceDefinition:putIfAbsent(v.label, v)
    end

    return table.freeze({LinkReferenceDefinition})
end

function u55.closeBlock(a1) -- Line: 86
    for i, v in ipairs(a1._linkReferenceDefinitionParser:getDefinitions()) do
        a1._block:insertBefore(v)
    end

    if a1._linkReferenceDefinitionParser:getParagraphLines():isEmpty() then
        a1._block:unlink()
        return
    end

    a1._block:setSourceSpans((a1._linkReferenceDefinitionParser:getParagraphSourceSpans()))
end

function u55.parseInlines(a1, a2) -- Line: 98
    local v1 = a1._linkReferenceDefinitionParser:getParagraphLines()

    if not v1:isEmpty() then
        a2:parse(v1, a1._block)
    end
end

function u55:getParagraphLines() -- Line: 105
    return self._linkReferenceDefinitionParser:getParagraphLines()
end

function u55:removeLines(a2) -- Line: 109; types: a2: number
    return self._linkReferenceDefinitionParser:removeLines(a2)
end

return u55