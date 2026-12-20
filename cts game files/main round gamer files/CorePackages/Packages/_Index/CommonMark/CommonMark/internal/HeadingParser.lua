-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.HeadingParser
-- Decompile time: 9.69 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
local Characters = require(CommonMark.text.Characters)

require(CommonMark.parser.InlineParser)
require(CommonMark.parser.block.MatchedBlockParser)
require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local Parsing = require(CommonMark.internal.util.Parsing)
local Scanner = require(CommonMark.parser.beta.Scanner)

require(CommonMark.parser.SourceLine)

local SourceLines = require(CommonMark.parser.SourceLines)
local byte = string.byte
local v1 = {__index = AbstractBlockParser}
local u73 = setmetatable(
    {},
    v1
)
u73.__index = u73

function u73.new(a1, a2) -- Line: 50; upvalues: Nodes (val), u73 (val); types: a1: number
    local v1 = Nodes.Heading()
    v1.level = a1

    return (setmetatable(
        {_block = v1, _content = a2},
        u73
    ))
end

function u73.getBlock(a1) -- Line: 59
    return a1._block
end

function u73.tryContinue(a1, a2) -- Line: 63; upvalues: BlockContinue (val)
    return BlockContinue.none()
end

function u73.parseInlines(a1, a2) -- Line: 69
    a2:parse(a1._content, a1._block)
end

local function getAtxHeading(a1) -- Line: 78; upvalues: Scanner (val), SourceLines (val), u73 (val)
    local v1 = Scanner.of(SourceLines.of(a1))
    local v2 = v1:matchMultiple(35)

    if v2 ~= 0 and not (v2 > 6) then
        local v3, v4

        if not v1:hasNext() then
            return u73.new(v2, SourceLines.empty())
        end

        local v5 = v1:peek()

        if v5 ~= 32 and v5 ~= 9 then
            return nil
        end

        v1:whitespace()

        local v6 = v1:position()
        local v7 = v6
        local v8 = true

        while v1:hasNext() do
            v3 = v1:peek()

            if v3 ~= 35 then
                if v3 == 32 then
                    v8 = true
                    v1:next()
                elseif v3 ~= 9 then
                    v8 = false
                    v1:next()

                    v7 = v1:position()
                else
                    v8 = true
                    v1:next()
                end
            elseif not v8 then
                v1:next()

                v7 = v1:position()
            else
                v1:matchMultiple(35)

                v4 = v1:whitespace()

                if v1:hasNext() then
                    v7 = v1:position()
                end

                v8 = v4 > 0
            end
        end

        v3 = v1:getSource(v6, v7)

        if v3:getContent() == "" then
            return u73.new(v2, SourceLines.empty())
        end

        return u73.new(v2, v3)
    end

    return nil
end

local function isSetextHeadingRest(a1, a2, a3)
    -- Line: 135
    -- upvalues: Characters (val)
    -- types: a1: string, a2: number, a3: number
    local v1 = Characters.skipSpaceTab(a1, Characters.skip(a3, a1, a2, #a1), #a1)
    return #a1 <= v1
end

local function getSetextHeadingLevel(a1, a2)
    -- Line: 143
    -- upvalues: byte (val), Characters (val)
    -- types: a1: string, a2: number
    local v1
    local v2 = byte(a1, a2 + 1)

    if v2 == 61 then
        v1 = Characters.skipSpaceTab(a1, Characters.skip(61, a1, a2 + 1, #a1), #a1)

        if #a1 <= v1 then
            return 1
        end

        return 0
    end

    if v2 == 45 then
        v1 = Characters.skipSpaceTab(a1, Characters.skip(45, a1, a2 + 1, #a1), #a1)

        if #a1 <= v1 then
            return 2
        end
    end

    return 0
end

local u81 = {}
u81.__index = u81

function u81.new() -- Line: 162; upvalues: u81 (val)
    return (setmetatable(
        {},
        u81
    ))
end

function u81.tryStart(a1, a2, a3)
    -- Line: 166
    -- upvalues: Parsing (val), BlockStart (val), byte (val), getAtxHeading (val), Characters (val), u73 (val)
    local v1, v2, v3

    if Parsing.CODE_BLOCK_INDENT <= (a2:getIndent()) then
        return BlockStart.none()
    end

    local v4 = a2:getLine()
    local v5 = a2:getNextNonSpaceIndex()

    if byte(v4:getContent(), v5 + 1) == 35 then
        v3 = getAtxHeading(v4:substring(v5, #(v4:getContent())))

        if v3 ~= nil then
            return (BlockStart.of(v3)):atIndex(#(v4:getContent()))
        end
    end

    local v6 = v4:getContent()
    local v7 = byte(v6, v5 + 1)

    if v7 == 61 then
        v1 = Characters.skipSpaceTab(v6, Characters.skip(61, v6, v5 + 1, #v6), #v6)

        if not (#v6 <= v1) then
            v2 = a3
            v3 = 0
        else
            v3 = 1
            v2 = a3
        end
    elseif v7 ~= 45 then
        v2 = a3
        v3 = 0
    else
        v1 = Characters.skipSpaceTab(v6, Characters.skip(45, v6, v5 + 1, #v6), #v6)

        if not (#v6 <= v1) then
            v2 = a3
            v3 = 0
        else
            v3 = 2
            v2 = a3
        end
    end

    if v3 > 0 then
        v6 = v2:getParagraphLines()

        if not v6:isEmpty() then
            return ((BlockStart.of((u73.new(v3, v6)))):atIndex(#(v4:getContent()))):replaceParagraphLines(#(v6:getLines()))
        end
    end

    return BlockStart.none()
end

u73.Factory = u81

return u73