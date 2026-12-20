-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.IndentedCodeBlockParser
-- Decompile time: 5.09 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
local Characters = require(CommonMark.text.Characters)

require(CommonMark.parser.block.MatchedBlockParser)
require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local Parsing = require(CommonMark.internal.util.Parsing)
require(CommonMark.parser.SourceLine)

local v1 = {__index = AbstractBlockParser}
local u59 = setmetatable(
    {},
    v1
)
u59.__index = u59

function u59.new() -- Line: 37; upvalues: Nodes (val), u59 (val)
    return (setmetatable(
        {_block = Nodes.IndentedCodeBlock(), _lines = {}},
        u59
    ))
end

function u59:getBlock() -- Line: 44
    return self._block
end

function u59.tryContinue(a1, a2) -- Line: 48; upvalues: Parsing (val), BlockContinue (val)
    if Parsing.CODE_BLOCK_INDENT <= (a2:getIndent()) then
        return BlockContinue.atColumn((a2:getColumn()) + Parsing.CODE_BLOCK_INDENT)
    end

    if a2:isBlank() then
        return BlockContinue.atIndex(a2:getNextNonSpaceIndex())
    end

    return BlockContinue.none()
end

function u59.addLine(a1, a2) -- Line: 58
    table.insert(a1._lines, (a2:getContent()))
end

function u59.closeBlock(a1) -- Line: 62; upvalues: Characters (val)
    local _lines = a1._lines
    local v1 = #_lines - 1

    while v1 >= 0 do
        if not Characters.isBlank(_lines[v1 + 1]) then
            break
        end

        v1 = v1 - 1
    end

    local v2 = {}
    local v3 = 0

    for i = 0, v1 do
        v3 = v3 + 1
        v2[v3] = _lines[i + 1]
        v3 = v3 + 1
        v2[v3] = "\n"
    end

    local v4 = table.concat(v2)
    a1._block.literal = v4
end

local u65 = {}
u65.__index = u65

function u65.new() -- Line: 90; upvalues: u65 (val)
    return (setmetatable(
        {},
        u65
    ))
end

function u65.tryStart(a1, a2, a3) -- Line: 94; upvalues: Parsing (val), BlockStart (val), u59 (val)
    if Parsing.CODE_BLOCK_INDENT <= (a2:getIndent())
        and not a2:isBlank()
        and a2:getActiveBlockParser():getBlock().kind ~= "Paragraph" then
        return (BlockStart.of((u59.new()))):atColumn((a2:getColumn()) + Parsing.CODE_BLOCK_INDENT)
    end

    return BlockStart.none()
end

u59.Factory = u65

return u59