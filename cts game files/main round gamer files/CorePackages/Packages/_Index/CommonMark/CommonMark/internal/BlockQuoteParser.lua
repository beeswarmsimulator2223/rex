-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.BlockQuoteParser
-- Decompile time: 4.86 ms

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
local byte = string.byte
local v1 = {__index = AbstractBlockParser}
local u56 = setmetatable(
    {},
    v1
)
u56.__index = u56

function u56.new() -- Line: 38; upvalues: Nodes (val), u56 (val)
    return (setmetatable(
        {_block = Nodes.BlockQuote()},
        u56
    ))
end

local function isMarker(a1, a2) -- Line: 42; upvalues: Parsing (val), byte (val); types: a2: number
    local v1 = a1:getLine():getContent()
    local v2 = false

    if (a1:getIndent()) < Parsing.CODE_BLOCK_INDENT then
        v2 = false

        if a2 < #v1 then
            v2 = byte(v1, a2 + 1) == 62
        end
    end

    return v2
end

function u56.isContainer(a1) -- Line: 47
    return true
end

function u56.canContain(a1, a2) -- Line: 51
    return true
end

function u56.getBlock(a1) -- Line: 55
    return a1._block
end

function u56.tryContinue(a1, a2)
    -- Line: 59
    -- upvalues: Parsing (val), byte (val), Characters (val), BlockContinue (val)
    local v1 = a2:getNextNonSpaceIndex()
    local v2 = a2:getLine():getContent()
    local v3 = false

    if (a2:getIndent()) < Parsing.CODE_BLOCK_INDENT then
        v3 = false

        if v1 < #v2 then
            v3 = byte(v2, v1 + 1) == 62
        end
    end

    if not v3 then
        return BlockContinue.none()
    end

    v3 = (a2:getColumn()) + a2:getIndent() + 1

    if Characters.isSpaceOrTab(a2:getLine():getContent(), v1 + 1) then
        v3 = v3 + 1
    end

    return BlockContinue.atColumn(v3)
end

local u63 = {}
u63.__index = u63

function u63.new() -- Line: 78; upvalues: u63 (val)
    return (setmetatable(
        {},
        u63
    ))
end

function u63.tryStart(a1, a2, a3)
    -- Line: 82
    -- upvalues: Parsing (val), byte (val), Characters (val), BlockStart (val), u56 (val)
    local v1 = a2:getNextNonSpaceIndex()
    local v2 = a2:getLine():getContent()
    local v3 = false

    if (a2:getIndent()) < Parsing.CODE_BLOCK_INDENT then
        v3 = false

        if v1 < #v2 then
            v3 = byte(v2, v1 + 1) == 62
        end
    end

    if not v3 then
        return BlockStart.none()
    end

    v3 = (a2:getColumn()) + a2:getIndent() + 1

    if Characters.isSpaceOrTab(a2:getLine():getContent(), v1 + 1) then
        v3 = v3 + 1
    end

    return BlockStart.of(u56.new()):atColumn(v3)
end

u56.Factory = u63

return u56