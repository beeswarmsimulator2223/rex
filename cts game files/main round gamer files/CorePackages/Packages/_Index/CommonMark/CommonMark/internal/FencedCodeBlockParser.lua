-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.FencedCodeBlockParser
-- Decompile time: 7.92 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
local Characters = require(CommonMark.text.Characters)
local Escaping = require(CommonMark.internal.util.Escaping)

require(CommonMark.parser.block.MatchedBlockParser)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local Parsing = require(CommonMark.internal.util.Parsing)
require(CommonMark.parser.SourceLine)

local byte = string.byte
local char = string.char
local sub = string.sub
local unescapeString = Escaping.unescapeString
local v1 = {__index = AbstractBlockParser}
local u64 = setmetatable(
    {},
    v1
)
u64.__index = u64

function u64.new(a1, a2, a3)
    -- Line: 50
    -- upvalues: Nodes (val), char (val), u64 (val)
    -- types: a1: number, a2: number, a3: number
    local v1 = Nodes.FencedCodeBlock()
    v1.fenceCharacter = char(a1)

    v1:setOpeningFenceLength(a2)

    v1.fenceIndent = a3

    return (setmetatable(
        {_block = v1, _fenceChar = a1, _openingFenceLength = a2, _otherLines = {}},
        u64
    ))
end

function u64.getBlock(a1) -- Line: 64
    return a1._block
end

function u64.tryContinue(a1, a2) -- Line: 68; upvalues: Parsing (val), BlockContinue (val), byte (val)
    local v1 = a2:getNextNonSpaceIndex()
    local v2 = a2:getIndex()
    local v3 = a2:getLine():getContent()

    if (a2:getIndent()) < Parsing.CODE_BLOCK_INDENT and v1 < #v3 and a1:tryClosing(v3, v1) then
        return BlockContinue.finished()
    end

    local fenceIndent = a1._block.fenceIndent
    local v4 = #v3

    while fenceIndent > 0 do
        if not (v2 < v4) or byte(v3, v2 + 1) ~= 32 then
            break
        end

        v2 = v2 + 1
        fenceIndent = fenceIndent - 1
    end

    return BlockContinue.atIndex(v2)
end

function u64.addLine(a1, a2) -- Line: 91
    if a1._firstLine == nil then
        a1._firstLine = a2:getContent()
        return
    end

    table.insert(a1._otherLines, (a2:getContent()))
    table.insert(a1._otherLines, "\n")
end

local function trim(a1) -- Line: 102; upvalues: byte (val), sub (val); types: a1: string
    local v1 = 0
    local v2 = #a1

    while v1 < v2 do
        if not ((byte(a1, v1 + 1)) <= 32) then
            break
        end

        v1 = v1 + 1
    end

    while v1 < v2 do
        if not ((byte(a1, v2 - 1 + 1)) <= 32) then
            break
        end

        v2 = v2 - 1
    end

    return (sub(a1, v1 + 1, v2))
end

function u64.closeBlock(a1) -- Line: 114; upvalues: unescapeString (val), trim (val)
    a1._block.info = unescapeString((trim(a1._firstLine)))
    a1._block.literal = table.concat(a1._otherLines)
end

local function checkOpener(a1, a2, a3)
    -- Line: 124
    -- upvalues: byte (val), Characters (val), u64 (val)
    -- types: a1: string, a2: number, a3: number
    local v1
    local v2 = 0
    local v3 = 0
    local v4 = #a1 - 1

    for i = a2, v4 do
        v1 = byte(a1, i + 1)

        if v1 ~= 96 then
            if v1 ~= 126 then
                break
            end

            v3 = v3 + 1
        else
            v2 = v2 + 1
        end
    end

    if v2 >= 3 and v3 == 0 then
        if Characters.find(96, a1, a2 + v2) ~= -1 then
            return nil
        end

        return u64.new(96, v2, a3)
    end

    if v3 >= 3 and v2 == 0 then
        return u64.new(126, v3, a3)
    end

    return nil
end

local u72 = {}
u72.__index = u72

function u72.new() -- Line: 158; upvalues: u72 (val)
    return (setmetatable(
        {},
        u72
    ))
end

function u72.tryStart(a1, a2, a3) -- Line: 162; upvalues: Parsing (val), BlockStart (val), checkOpener (val)
    local v1 = a2:getIndent()

    if Parsing.CODE_BLOCK_INDENT <= v1 then
        return BlockStart.none()
    end

    local v2 = a2:getNextNonSpaceIndex()
    local v3 = checkOpener(a2:getLine():getContent(), v2, v1)

    if v3 ~= nil then
        return (BlockStart.of(v3)):atIndex(v2 + (v3._block:getOpeningFenceLength()))
    end

    return BlockStart.none()
end

u64.Factory = u72

function u64:tryClosing(a2, a3) -- Line: 189; upvalues: Characters (val); types: a2: string, a3: number
    local v1 = Characters.skip(self._fenceChar, a2, a3, #a2) - a3

    if v1 < self._openingFenceLength
        or (Characters.skipSpaceTab(a2, a3 + v1, #a2)) ~= #a2 then
        return false
    end

    self._block:setClosingFenceLength(v1)

    return true
end

return u64