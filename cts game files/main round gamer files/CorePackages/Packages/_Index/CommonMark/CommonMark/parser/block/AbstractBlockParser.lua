-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.block.AbstractBlockParser
-- Decompile time: 1.41 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.block.BlockParser)
require(CommonMark.node.DefinitionMap)
require(CommonMark.parser.InlineParser)
require(CommonMark.node.Node)
require(CommonMark.parser.SourceLine)
require(CommonMark.node.SourceSpan)

local v1 = {}
local u33 = table.freeze({})

function v1.isContainer(a1) -- Line: 30
    return false
end

function v1.canHaveLazyContinuationLines(a1) -- Line: 34
    return false
end

function v1.canContain(a1, a2) -- Line: 38
    return false
end

function v1.addLine(a1, a2) -- Line: 42
end

function v1:addSourceSpan(a2) -- Line: 44
    self:getBlock():addSourceSpan(a2)
end

function v1.getDefinitions(a1) -- Line: 48; upvalues: u33 (val)
    return u33
end

function v1.closeBlock(a1) -- Line: 52
end

function v1.parseInlines(a1, a2) -- Line: 54
end

return v1