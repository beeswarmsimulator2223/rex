-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.internal.TableBlockParser
-- Decompile time: 17.39 ms

local v1, v2
local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParser = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinue = require(CommonMark.parser.block.BlockContinue)

require(CommonMark.parser.block.BlockParserFactory)

local BlockStart = require(CommonMark.parser.block.BlockStart)
local Characters = require(CommonMark.text.Characters)

require(CommonMark.parser.InlineParser)
require(CommonMark.parser.block.MatchedBlockParser)
require(CommonMark.node.Node)
require(CommonMark.parser.block.ParserState)

local SourceLine = require(CommonMark.parser.SourceLine)
local SourceLines = require(CommonMark.parser.SourceLines)

require(CommonMark.node.SourceSpan)

local TableBlock = require(CommonMark.ext.gfm.tables.TableBlock)
local TableBody = require(CommonMark.ext.gfm.tables.TableBody)
local TableCell = require(CommonMark.ext.gfm.tables.TableCell)
local TableHead = require(CommonMark.ext.gfm.tables.TableHead)
local TableRow = require(CommonMark.ext.gfm.tables.TableRow)
local byte = string.byte
local concat = table.concat
local v3 = {__index = AbstractBlockParser}
local u94 = setmetatable(
    {},
    v3
)
u94.__index = u94

local function new(a1, a2, a3) -- Line: 67; upvalues: TableBlock (val), u94 (val); types: a1: table, a3: number?
    return (setmetatable(
        {
            _cells = 0,
            _canHaveLazyContinuationLines = true,
            _block = TableBlock(),
            _rowLines = {a2},
            _columns = a1,
            _maxCells = a3,
        },
        u94
    ))
end

function u94.canHaveLazyContinuationLines(a1) -- Line: 78
    return a1._canHaveLazyContinuationLines
end

function u94.getBlock(a1) -- Line: 82
    return a1._block
end

function u94.tryContinue(a1, a2) -- Line: 86; upvalues: Characters (val), BlockContinue (val)
    local v1 = a2:getLine():getContent()
    local v2 = Characters.find(124, v1, a2:getNextNonSpaceIndex())

    if v2 == -1 then
        return BlockContinue.none()
    end

    if v2 == a2:getNextNonSpaceIndex()
        and (Characters.skipSpaceTab(v1, v2 + 1, #v1)) == #v1 then
        a1._canHaveLazyContinuationLines = false
        return BlockContinue.none()
    end

    return BlockContinue.atIndex(a2:getIndex())
end

function u94.addLine(a1, a2) -- Line: 105
    table.insert(a1._rowLines, a2)
end

local function flushRun(a1, a2, a3, a4) -- Line: 112; types: a1: table, a2: string, a3: number, a4: number
    if a3 < a4 then
        table.insert(a1, (string.sub(a2, a3 + 1, a4)))
    end
end

local function split(a1) -- Line: 118; upvalues: Characters (val), byte (val), SourceLine (val), concat (val)
    local v1
    local v2 = a1:getContent()
    local v3 = Characters.skipSpaceTab(v2, 0, #v2)
    local v4 = v3
    local v5 = #v2

    if byte(v2, v3 + 1) == 124 then
        v4 = v3 + 1
        v5 = Characters.skipSpaceTabBackwards(v2, #v2 - 1, v4) + 1
    end

    local v6 = {}
    local v7 = {}
    local v8 = v4
    local v9 = v4
    local v10 = a1

    while v8 < v5 do
        v1 = byte(v2, v8 + 1)

        if v1 == 92 then
            if v9 < v8 then
                table.insert(v7, (string.sub(v2, v9 + 1, v8)))
            end

            if not (v8 + 1 < v5) or byte(v2, v8 + 2) ~= 124 then
                table.insert(v7, "\\")
            else
                table.insert(v7, "|")

                v8 = v8 + 1
            end

            v9 = v8 + 1
        elseif v1 == 124 then
            if v9 < v8 then
                table.insert(v7, (string.sub(v2, v9 + 1, v8)))
            end

            table.insert(v6, (SourceLine.of(concat(v7), (v10:substring(v4, v8):getSourceSpan()))))
            table.clear(v7)

            v4 = v8 + 1
            v9 = v8 + 1
        end

        v8 = v8 + 1
    end

    if v9 < v5 then
        table.insert(v7, (string.sub(v2, v9 + 1, v5)))
    end

    if #v7 > 0 then
        table.insert(v6, (SourceLine.of(concat(v7), (v10:substring(v4, #(v10:getContent())):getSourceSpan()))))
    end

    return v6
end

local function parseCell(a1, a2, a3, a4)
    -- Line: 171
    -- upvalues: TableCell (val), Characters (val), SourceLines (val)
    -- types: a3: number
    local _maxCells = a1._maxCells

    if _maxCells ~= nil then
        if _maxCells <= a1._cells then
            error(("Aborting parsing because maximum number of cells reached (maxCells = %*)"):format(_maxCells), 0)
        end

        a1._cells = a1._cells + 1
    end

    local v1 = TableCell.new()
    local v2 = a2:getSourceSpan()

    if v2 ~= nil then
        v1:addSourceSpan(v2)
    end

    local v3 = a1._columns[a3 + 1]

    if v3 ~= nil then
        v1.alignment = v3.alignment
        v1.width = v3.width
    end

    local v4 = a2:getContent()
    local v5 = Characters.skipSpaceTab(v4, 0, #v4)

    a4:parse(SourceLines.of(a2:substring(v5, (Characters.skipSpaceTabBackwards(v4, #v4 - 1, v5)) + 1)), v1)

    return v1
end

function u94.parseInlines(a1, a2)
    -- Line: 205
    -- upvalues: TableHead (val), TableRow (val), split (val), parseCell (val), SourceLine (val), TableBody (val)
    local v1, v2, v3, v4, v5, v6
    local _block = a1._block
    local _rowLines = a1._rowLines
    local v7 = _block:getSourceSpans()
    local v8 = v7[1]
    local v9 = TableHead()

    if v8 ~= nil then
        v9:addSourceSpan(v8)
    end

    _block:appendChild(v9)

    local v10 = TableRow()
    v10:setSourceSpans((v9:getSourceSpans()))
    v9:appendChild(v10)

    local v11 = split(_rowLines[1])
    local v12 = #v11
    local v13 = v12 - 1

    for i = 0, v13 do
        v1 = parseCell(a1, v11[i + 1], i, a2)
        v1.header = true

        v10:appendChild(v1)
    end

    v13 = nil
    local v14 = #_rowLines - 1

    for j = 2, v14 do
        v1 = _rowLines[j + 1]
        v2 = v7[j + 1]
        v3 = split(v1)
        v4 = TableRow()

        if v2 ~= nil then
            v4:addSourceSpan(v2)
        end

        v5 = v12 - 1

        for k = 0, v5 do
            v6 = v3[k + 1] or SourceLine.of("", nil)
            v4:appendChild((parseCell(v15, v6, k, v16)))
        end

        if v13 == nil then
            _block:appendChild((TableBody()))
        end

        v13:appendChild(v4)

        if v2 ~= nil then
            v13:addSourceSpan(v2)
        end
    end
end

local function parseSeparator(a1) -- Line: 271; upvalues: byte (val), TableCell (val); types: a1: string
    local CENTER, v1, v2, v3, v4
    local v5 = {}
    local v6 = 0
    local v7 = false
    local v8 = 0
    local v9 = 0
    local v10 = #a1
    local v11 = a1

    while v8 < v10 do
        v2 = byte(v11, v8 + 1)

        if v2 ~= 124 then
            if v2 ~= 45 and v2 ~= 58 then
                if v2 ~= 32 and v2 ~= 9 then
                    return nil
                end

                v8 = v8 + 1
                continue
            end

            if v6 == 0 and #v5 > 0 then
                return nil
            end

            v3 = false
            v4 = false

            if v2 == 58 then
                v3 = true
                v8 = v8 + 1
                v9 = v9 + 1
            end

            v1 = false

            while v8 < v10 do
                if byte(v11, v8 + 1) ~= 45 then
                    break
                end

                v8 = v8 + 1
                v9 = v9 + 1
                v1 = true
            end

            if not v1 then
                return nil
            end

            if v8 < v10 and byte(v11, v8 + 1) == 58 then
                v4 = true
                v8 = v8 + 1
                v9 = v9 + 1
            end

            CENTER = nil

            if not v3 then
                if v3 then
                    CENTER = TableCell.Alignment.LEFT
                elseif v4 then
                    CENTER = TableCell.Alignment.RIGHT
                end
            elseif v4 then
                CENTER = TableCell.Alignment.CENTER
            elseif v3 then
                CENTER = TableCell.Alignment.LEFT
            elseif v4 then
                CENTER = TableCell.Alignment.RIGHT
            end

            table.insert(
                v5,
                {alignment = CENTER, width = v9}
            )

            v9 = 0
            v6 = 0
        else
            v8 = v8 + 1
            v6 = v6 + 1

            if v6 > 1 then
                return nil
            end

            v7 = true
        end
    end

    if not v7 then
        return nil
    end

    return v5
end

local u105 = {}
u105.__index = u105

function u105.new(a1) -- Line: 352; upvalues: u105 (val); types: a1: number?
    return (setmetatable(
        {_maxCells = a1},
        u105
    ))
end

function u105.tryStart(a1, a2, a3)
    -- Line: 356
    -- upvalues: BlockStart (val), Characters (val), parseSeparator (val), split (val), new (val)
    local v1 = a3:getParagraphLines():getLines()

    if #v1 == 0 then
        return BlockStart.none()
    end

    if Characters.find(124, v1[#v1]:getContent(), 0) ~= -1 then
        local v2 = a2:getLine()
        local v3 = parseSeparator((v2:substring(a2:getIndex(), #(v2:getContent()))):getContent())

        if v3 ~= nil and #v3 > 0 then
            local v4 = v1[#v1]
            local v5 = split(v4)
            local v6 = #v3

            if #v5 <= v6 then
                return ((BlockStart.of((new(v3, v4, a1._maxCells)))):atIndex((a2:getIndex()))):replaceParagraphLines(1)
            end
        end
    end

    return BlockStart.none()
end

u94.Factory = u105

return u94