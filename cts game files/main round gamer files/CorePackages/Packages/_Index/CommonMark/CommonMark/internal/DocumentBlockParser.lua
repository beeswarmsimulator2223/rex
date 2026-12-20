-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.DocumentBlockParser
-- Decompile time: 1.62 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local v1 = {__index = AbstractBlockParser}
local u31 = setmetatable(
    {},
    v1
)
u31.__index = u31

function u31.new() -- Line: 26; upvalues: Nodes (val), u31 (val)
    return (setmetatable(
        {_document = Nodes.Document()},
        u31
    ))
end

function u31.isContainer(a1) -- Line: 30
    return true
end

function u31.canContain(a1, a2) -- Line: 34
    return true
end

function u31.getBlock(a1) -- Line: 38
    return a1._document
end

function u31.tryContinue(a1, a2) -- Line: 42; upvalues: BlockContinue (val)
    return BlockContinue.atIndex(a2:getIndex())
end

return u31