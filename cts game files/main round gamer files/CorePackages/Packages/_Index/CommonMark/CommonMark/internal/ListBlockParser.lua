-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.ListBlockParser
-- Decompile time: 12.26 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
local ListItemParser = require(CommonMark.internal.ListItemParser)

require(CommonMark.parser.block.MatchedBlockParser)
require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.block.ParserState)

local Parsing = require(CommonMark.internal.util.Parsing)
local byte = string.byte
local char = string.char
local sub = string.sub
local v1 = {__index = AbstractBlockParser}
local u58 = setmetatable(
    {},
    v1
)
u58.__index = u58

function u58.new(a1) -- Line: 50; upvalues: u58 (val)
    return (setmetatable(
        {_hadBlankLine = false, _linesAfterBlank = 0, _block = a1},
        u58
    ))
end

function u58.isContainer(a1) -- Line: 58
    return true
end

function u58.canContain(a1, a2) -- Line: 62
    if a2.kind ~= "ListItem" then
        return false
    end

    if a1._hadBlankLine and a1._linesAfterBlank == 1 then
        a1._block.tight = false
        a1._hadBlankLine = false
    end

    return true
end

function u58:getBlock() -- Line: 79
    return self._block
end

function u58.tryContinue(a1, a2) -- Line: 83; upvalues: BlockContinue (val)
    if a2:isBlank() then
        a1._hadBlankLine = true
        a1._linesAfterBlank = 0
    elseif a1._hadBlankLine then
        a1._linesAfterBlank = a1._linesAfterBlank + 1
    end

    return BlockContinue.atIndex(a2:getIndex())
end

local u64 = {}
u64.__index = u64

function u64.new(a1, a2) -- Line: 108; upvalues: u64 (val); types: a2: number
    return (setmetatable(
        {listBlock = a1, contentColumn = a2},
        u64
    ))
end

local u66 = {}
u66.__index = u66

function u66.new(a1, a2) -- Line: 125; upvalues: u66 (val); types: a2: number
    return (setmetatable(
        {listBlock = a1, indexAfterMarker = a2},
        u66
    ))
end

local function isSpaceTabOrEnd(a1, a2) -- Line: 132; upvalues: byte (val); types: a1: string, a2: number
    if not (a2 < #a1) then
        return true
    end

    local v1 = byte(a1, a2 + 1)

    if v1 ~= 32 and v1 ~= 9 then
        return false
    end

    return true
end

local function parseOrderedList(a1, a2)
    -- Line: 147
    -- upvalues: byte (val), sub (val), Nodes (val), char (val), u66 (val)
    -- types: a1: string, a2: number
    local v1, v2, v3, v4
    local v5 = 0
    local v6 = #a1 - 1
    local v7, v8 = a1, a2

    for i = a2, v6 do
        v2 = byte(v7, i + 1)

        if v2 >= 48 and v2 <= 57 then
            v5 = v5 + 1

            if not (v5 > 9) then
                continue
            end

            return nil
        end

        if v2 ~= 46 and v2 ~= 41 then
            return nil
        end

        if v5 >= 1 then
            v4 = i + 1

            if not (v4 < #v7) then
                v3 = true
            else
                v1 = byte(v7, v4 + 1)
                v3 = if v1 == 32 then true else not (v1 ~= 9)
            end

            if v3 then
                v3 = sub(v7, v8 + 1, i)
                v4 = Nodes.OrderedList()
                v4.markerStartNumber = tonumber(v3)
                v4.markerDelimiter = char(v2)

                return u66.new(v4, i + 1)
            end
        end

        return nil
    end

    return nil
end

local function parseListMarker(a1, a2)
    -- Line: 177
    -- upvalues: byte (val), Nodes (val), char (val), u66 (val), parseOrderedList (val)
    -- types: a1: string, a2: number
    local v1
    local v2 = byte(a1, a2 + 1)

    if v2 ~= 45 and v2 ~= 43 and v2 ~= 42 then
        return parseOrderedList(a1, a2)
    end

    local v3 = a2 + 1

    if not (v3 < #a1) then
        v1 = true
    else
        local v4 = byte(a1, v3 + 1)
        v1 = if v4 == 32 then true else not (v4 ~= 9)
    end

    if not v1 then
        return nil
    end

    v1 = Nodes.BulletList()
    v1.marker = char(v2)

    return u66.new(v1, a2 + 1)
end

local function parseList(a1, a2, a3, a4)
    -- Line: 194
    -- upvalues: parseListMarker (val), byte (val), Parsing (val), u64 (val)
    -- types: a1: string, a2: number, a3: number, a4: boolean
    local v1
    local v2 = parseListMarker(a1, a2)

    if v2 == nil then
        return nil
    end

    local listBlock = v2.listBlock
    local indexAfterMarker = v2.indexAfterMarker
    local v3 = a3 + (indexAfterMarker - a2)
    local v4 = v3
    local v5 = false
    local v6 = #a1 - 1

    for i = indexAfterMarker, v6 do
        v1 = byte(a1, i + 1)

        if v1 == 9 then
            v4 = v4 + Parsing.columnsToNextTabStop(v4)
        elseif v1 ~= 32 then
            v5 = true
            break
        else
            v4 = v4 + 1
        end
    end

    if a4 then
        if listBlock.kind == "OrderedList" and listBlock.markerStartNumber ~= 1 then
            return nil
        end

        if not v5 then
            return nil
        end
    end

    if not v5 or Parsing.CODE_BLOCK_INDENT < v4 - v3 then
        v4 = v3 + 1
    end

    return u64.new(listBlock, v4)
end

local function listsMatch(a1, a2) -- Line: 244
    if a1.kind == "BulletList" and a2.kind == "BulletList" then
        return a1.marker == a2.marker
    end

    if a1.kind == "OrderedList" and a2.kind == "OrderedList" then
        return a1.markerDelimiter == a2.markerDelimiter
    end

    return false
end

local u73 = {}
u73.__index = u73

function u73.new() -- Line: 258; upvalues: u73 (val)
    return (setmetatable(
        {},
        u73
    ))
end

function u73.tryStart(a1, a2, a3)
    -- Line: 262
    -- upvalues: Parsing (val), BlockStart (val), parseList (val), ListItemParser (val), u58 (val)
    local v1 = a3:getMatchedBlockParser()

    if Parsing.CODE_BLOCK_INDENT <= (a2:getIndent()) then
        return BlockStart.none()
    end

    local v2 = a2:getNextNonSpaceIndex()
    local v3 = (a2:getColumn()) + a2:getIndent()
    local v4 = parseList(a2:getLine():getContent(), v2, v3, not a3:getParagraphLines():isEmpty())

    if v4 == nil then
        return BlockStart.none()
    end

    local contentColumn = v4.contentColumn
    local v5 = ListItemParser.new(a2:getIndent(), contentColumn - a2:getColumn())

    if (getmetatable(v1)) == u58 then
        local v6 = v1:getBlock()
        local listBlock = v4.listBlock

        if if v6.kind ~= "BulletList" then
            if v6.kind ~= "OrderedList" then
                false
            else
                if listBlock.kind ~= "OrderedList" then
                    false
                else
                    v6.markerDelimiter == listBlock.markerDelimiter
        else
            if listBlock.kind ~= "BulletList" then
                if v6.kind ~= "OrderedList" then
                    false
                else
                    if listBlock.kind ~= "OrderedList" then
                        false
                    else
                        v6.markerDelimiter == listBlock.markerDelimiter
            else
                v6.marker == listBlock.marker then
            return BlockStart.of(v5):atColumn(contentColumn)
        end
    end

    local v7 = u58.new(v4.listBlock)
    v4.listBlock.tight = true

    return (BlockStart.of(v7, v5)):atColumn(contentColumn)
end

u58.Factory = u73

return u58