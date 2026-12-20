-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.DocumentParser
-- Decompile time: 31.16 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.block.BlockParser)
require(CommonMark.parser.block.BlockParserFactory)

local BlockQuoteParser = require(CommonMark.internal.BlockQuoteParser)
require(CommonMark.parser.block.BlockStart)

local Characters = require(CommonMark.text.Characters)
local Definitions = require(CommonMark.internal.Definitions)

require(CommonMark.parser.delimiter.DelimiterProcessor)

local DocumentBlockParser = require(CommonMark.internal.DocumentBlockParser)
local FencedCodeBlockParser = require(CommonMark.internal.FencedCodeBlockParser)
local HeadingParser = require(CommonMark.internal.HeadingParser)
local HtmlBlockParser = require(CommonMark.internal.HtmlBlockParser)
local IncludeSourceSpans = require(CommonMark.parser.IncludeSourceSpans)
local IndentedCodeBlockParser = require(CommonMark.internal.IndentedCodeBlockParser)

require(CommonMark.parser.beta.InlineContentParserFactory)

local InlineParserContextImpl = require(CommonMark.internal.InlineParserContextImpl)
require(CommonMark.parser.InlineParserFactory)

local Integer = require(CommonMark.internal.port.Integer)
local LineReader = require(CommonMark.internal.util.LineReader)

require(CommonMark.parser.beta.LinkProcessor)

local ListBlockParser = require(CommonMark.internal.ListBlockParser)
require(CommonMark.parser.block.MatchedBlockParser)
require(CommonMark.node.Nodes)

local ParagraphParser = require(CommonMark.internal.ParagraphParser)
require(CommonMark.parser.block.ParserState)

local Parsing = require(CommonMark.internal.util.Parsing)
local SourceLine = require(CommonMark.parser.SourceLine)
local SourceLines = require(CommonMark.parser.SourceLines)
local SourceSpan = require(CommonMark.node.SourceSpan)
local ThematicBreakParser = require(CommonMark.internal.ThematicBreakParser)
local byte = string.byte
local find = string.find
local gsub = string.gsub
local rep = string.rep
local sub = string.sub
local u137 = {
    "BlockQuote",
    "Heading",
    "FencedCodeBlock",
    "HtmlBlock",
    "ThematicBreak",
    "ListBlock",
    "IndentedCodeBlock",
}
local u168 = table.freeze({
    BlockQuote = BlockQuoteParser.Factory.new(),
    Heading = HeadingParser.Factory.new(),
    FencedCodeBlock = FencedCodeBlockParser.Factory.new(),
    HtmlBlock = HtmlBlockParser.Factory.new(),
    ThematicBreak = ThematicBreakParser.Factory.new(),
    ListBlock = ListBlockParser.Factory.new(),
    IndentedCodeBlock = IndentedCodeBlockParser.Factory.new(),
})
local u169 = {}
u169.__index = u169

function u169.new(a1) -- Line: 96; upvalues: u169 (val)
    return (setmetatable(
        {_matchedBlockParser = a1},
        u169
    ))
end

function u169.getMatchedBlockParser(a1) -- Line: 101
    return a1._matchedBlockParser
end

local function isParagraphParser(a1) -- Line: 106; upvalues: ParagraphParser (val)
    return (getmetatable(a1)) == ParagraphParser
end

function u169:getParagraphLines() -- Line: 110; upvalues: ParagraphParser (val), SourceLines (val)
    local _matchedBlockParser = self._matchedBlockParser

    if (getmetatable(_matchedBlockParser)) == ParagraphParser then
        return self._matchedBlockParser:getParagraphLines()
    end

    return SourceLines.empty()
end

local u174 = {}
u174.__index = u174

function u174.new(a1, a2) -- Line: 128; upvalues: u174 (val); types: a2: number
    return (setmetatable(
        {_blockParser = a1, _sourceIndex = a2},
        u174
    ))
end

local u176 = {}
u176.__index = u176

function u176.new(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 204
    -- upvalues: DocumentBlockParser (val), Definitions (val), u176 (val), u174 (val)
    -- types: a1: table, a3: table, a4: table, a5: table, a6: table, a8: number, a9: number, a10: table?, a11: boolean?
    local v1 = {
        _lineIndex = -1,
        _index = 0,
        _column = 0,
        _columnIsInTab = false,
        _nextNonSpace = 0,
        _nextNonSpaceColumn = 0,
        _indent = 0,
        _blank = false,
        _blockParserFactories = a1,
        _inlineParserFactory = a2,
        _inlineContentParserFactories = a3,
        _delimiterProcessors = a4,
        _linkProcessors = a5,
        _linkMarkers = a6,
        _includeSourceSpans = a7,
        _maxOpenBlockParsers = a8,
        _maxInlineNesting = a9,
        _enabledInlineTypes = a10,
        _linkReferenceDefinitions = a11 ~= false,
        _documentBlockParser = DocumentBlockParser.new(),
        _definitions = Definitions.new(),
        _openBlockParsers = {},
        _allBlockParsers = {},
    }
    local v2 = setmetatable(v1, u176)

    v2:activateBlockParser((u174.new(v2._documentBlockParser, 0)))

    return v2
end

function u176.getDefaultBlockParserTypes() -- Line: 248; upvalues: u137 (val)
    return u137
end

function u176.calculateBlockParserFactories(a1, a2) -- Line: 252; upvalues: u168 (val); types: a1: table, a2: table
    local v1 = table.clone(a1)

    for i, v in ipairs(a2) do
        table.insert(v1, u168[v])
    end

    return v1
end

function u176.checkEnabledBlockTypes(a1) -- Line: 267; upvalues: u168 (val), u137 (val); types: a1: table
    local v1

    for i, v in ipairs(a1) do
        if u168[v] == nil then
            v1 = table.concat(u137, ", ")
            error((("Can't enable block type %*, possible options are: [%*]"):format(v, v1)))
        end
    end
end

function u176.parse(a1, a2) -- Line: 277; upvalues: Characters (val), sub (val), byte (val); types: a2: string
    local v1 = 0
    local v2 = Characters.findLineBreak(a2, v1)
    local v3, v4 = a2, a1

    while v2 ~= -1 do
        v4:parseLine(sub(v3, v1 + 1, v2), v1)

        v2 = Characters.findLineBreak(v3, if not (v2 + 1 < #v3) then v2 + 1 else if byte(v3, v2 + 1) ~= 13 then v2 + 1 else if byte(v3, v2 + 1 + 1) ~= 10 then v2 + 1 else v2 + 2)
    end

    if v3 ~= "" then
        if v1 == 0 or v1 < #v3 then
            v4:parseLine(sub(v3, v1 + 1), v1)
        end
    end

    return v4:finalizeAndProcess()
end

function u176.parseReader(a1, a2) -- Line: 304; upvalues: LineReader (val); types: a2: string
    local v1
    local v2 = LineReader.new(a2)
    local v3 = 0
    local v4 = v2:readLine()
    local v5 = a1

    while v4 ~= nil do
        v5:parseLine(v4, v3)

        v3 = v3 + #v4
        v1 = v2:getLineTerminator()

        if v1 ~= nil then
            v3 = v3 + #v1
        end

        v4 = v2:readLine()
    end

    return v5:finalizeAndProcess()
end

function u176.getLine(a1) -- Line: 321
    return a1._line
end

function u176:getIndex() -- Line: 325
    return self._index
end

function u176.getNextNonSpaceIndex(a1) -- Line: 329
    return a1._nextNonSpace
end

function u176.getColumn(a1) -- Line: 333
    return a1._column
end

function u176.getIndent(a1) -- Line: 337
    return a1._indent
end

function u176:isBlank() -- Line: 341
    return self._blank
end

function u176:getActiveBlockParser() -- Line: 345
    local _openBlockParsers = self._openBlockParsers
    return _openBlockParsers[#_openBlockParsers - 1 + 1]._blockParser
end

function u176:parseLine(a2, a3)
    -- Line: 352
    -- upvalues: Parsing (val), Characters (val), ParagraphParser (val), Integer (val), u174 (val)
    -- types: a2: string, a3: number
    local _blockParser, v1, v2, v3, v4, v5
    self:setLine(a2, a3)

    local _openBlockParsers = self._openBlockParsers
    local v6 = 1
    local v7 = #_openBlockParsers - 1

    for i = 1, v7 do
        v5 = _openBlockParsers[i + 1]
        _blockParser = v5._blockParser

        self:findNextNonSpace()

        v1 = _blockParser:tryContinue(self)

        if v1 == nil then
            break
        end

        v5._sourceIndex = self:getIndex()

        if v1:isFinalize() then
            self:addSourceSpans()
            self:closeBlockParsers(#_openBlockParsers - i)

            return
        end

        if v1:getNewIndex() ~= -1 then
            self:setNewIndex((v1:getNewIndex()))
        elseif v1:getNewColumn() ~= -1 then
            self:setNewColumn((v1:getNewColumn()))
        end

        v6 = v6 + 1
    end

    v7 = #_openBlockParsers - v6
    local _blockParser_2 = _openBlockParsers[v6 - 1 + 1]._blockParser
    local v8 = false
    local _index = self._index
    local v9 = true

    if _blockParser_2:getBlock().kind ~= "Paragraph" then
        v9 = _blockParser_2:isContainer()
    end

    while v9 do
        _index = self._index
        self:findNextNonSpace()

        if self:isBlank() then
            self:setNewIndex(self._nextNonSpace)
            break
        end

        if self._indent < Parsing.CODE_BLOCK_INDENT
            and Characters.isLetter(self._line:getContent(), self._nextNonSpace) then
            self:setNewIndex(self._nextNonSpace)
            break
        end

        v1 = self:findBlockStart(_blockParser_2)

        if v1 == nil then
            self:setNewIndex(self._nextNonSpace)
            break
        end

        v8 = true
        v2 = self:getIndex()

        if v7 > 0 then
            self:closeBlockParsers(v7)

            v7 = 0
        end

        if v1:getNewIndex() ~= -1 then
            self:setNewIndex((v1:getNewIndex()))
        elseif v1:getNewColumn() ~= -1 then
            self:setNewColumn((v1:getNewColumn()))
        end

        v3 = nil
        v4 = v1:getReplaceParagraphLines()

        if v4 >= 1 or v1:isReplaceActiveBlockParser() then
            v4 = self:getActiveBlockParser()

            if (getmetatable(v4)) == ParagraphParser then
                v3 = self:replaceParagraphLines(if not v1:isReplaceActiveBlockParser() then v1:getReplaceParagraphLines() else Integer.MAX_VALUE, v4)
            elseif v1:isReplaceActiveBlockParser() then
                v3 = self:prepareActiveBlockParserForReplacement(v4)
            end
        end

        for i2, v in ipairs(v1:getBlockParsers()) do
            self:addChild((u174.new(v, v2)))

            if v3 ~= nil then
                v:getBlock():setSourceSpans(v3)
            end

            _blockParser_2 = v
            v9 = v:isContainer()
        end
    end

    if not v8 and not self:isBlank() and self:getActiveBlockParser():canHaveLazyContinuationLines() then
        _openBlockParsers[#_openBlockParsers - 1 + 1]._sourceIndex = _index
        self:addLine()

        return
    end

    if v7 > 0 then
        self:closeBlockParsers(v7)
    end

    if not _blockParser_2:isContainer() then
        self:addLine()
        return
    end

    if self:isBlank() then
        self:addSourceSpans()
        return
    end

    self:addChild((u174.new(ParagraphParser.new(self._linkReferenceDefinitions), _index)))
    self:addLine()
end

local function prepareLine(a1) -- Line: 502; upvalues: find (val), gsub (val); types: a1: string
    if find(a1, "\000", 1, true) == nil then
        return a1
    end

    return (gsub(a1, "%z", "�"))
end

function u176:setLine(a2, a3)
    -- Line: 510
    -- upvalues: find (val), gsub (val), IncludeSourceSpans (val), SourceSpan (val), SourceLine (val)
    -- types: a2: string, a3: number
    self._lineIndex = self._lineIndex + 1
    self._index = 0
    self._column = 0
    self._columnIsInTab = false
    local v1 = if find(a2, "\000", 1, true) ~= nil then gsub(a2, "%z", "�") else a2
    local v2 = nil

    if self._includeSourceSpans ~= IncludeSourceSpans.NONE then
        v2 = SourceSpan.of(self._lineIndex, 0, a3, #v1)
    end

    self._line = SourceLine.of(v1, v2)
end

function u176:findNextNonSpace() -- Line: 524; upvalues: byte (val)
    local v1
    local _index = self._index
    local _column = self._column
    self._blank = true
    local v2 = self._line:getContent()
    local v3 = #v2
    local v4 = self

    while _index < v3 do
        v1 = byte(v2, _index + 1)

        if v1 == 32 then
            _index = _index + 1
            _column = _column + 1
        elseif v1 ~= 9 then
            v4._blank = false
            break
        else
            _index = _index + 1
            _column = _column + (4 - _column % 4)
        end
    end

    v4._nextNonSpace = _index
    v4._nextNonSpaceColumn = _column
    v4._indent = v4._nextNonSpaceColumn - v4._column
end

function u176:setNewIndex(a2) -- Line: 551; types: a2: number
    if self._nextNonSpace <= a2 then
        self._index = self._nextNonSpace
        self._column = self._nextNonSpaceColumn
    end

    local v1 = #self._line:getContent()

    while self._index < a2 do
        if self._index == v1 then
            break
        end

        self:advance()
    end

    self._columnIsInTab = false
end

function u176:setNewColumn(a2) -- Line: 565; types: a2: number
    if self._nextNonSpaceColumn <= a2 then
        self._index = self._nextNonSpace
        self._column = self._nextNonSpaceColumn
    end

    local v1 = #self._line:getContent()

    while self._column < a2 do
        if self._index == v1 then
            break
        end

        self:advance()
    end

    if not (a2 < self._column) then
        self._columnIsInTab = false
        return
    end

    self._index = self._index - 1
    self._column = a2
    self._columnIsInTab = true
end

function u176:advance() -- Line: 585; upvalues: byte (val), Parsing (val)
    local v1 = byte(self._line:getContent(), self._index + 1)
    self._index = self._index + 1

    if v1 == 9 then
        self._column = self._column + Parsing.columnsToNextTabStop(self._column)
        return
    end

    self._column = self._column + 1
end

function u176:addLine()
    -- Line: 597
    -- upvalues: sub (val), Parsing (val), rep (val), IncludeSourceSpans (val), SourceLine (val)
    local v1, v2, v3
    local _line = self._line
    local _index = self._index

    if self._columnIsInTab then
        v2 = _index + 1
        v3 = sub(_line:getContent(), v2 + 1, #_line:getContent())
        v1 = (rep(" ", (Parsing.columnsToNextTabStop(self._column)))) .. v3
    else
        v1 = if _index ~= 0 then
            sub(_line:getContent(), _index + 1, #_line:getContent())
        else
            _line:getContent()
    end

    v2 = nil

    if self._includeSourceSpans == IncludeSourceSpans.BLOCKS_AND_INLINES then
        v3 = _line:getSourceSpan()

        if _index < v3:getLength() then
            v2 = v3:subSpan(_index)
        end
    end

    ;(self:getActiveBlockParser()):addLine((SourceLine.of(v1, v2)))
    self:addSourceSpans()
end

function u176:addSourceSpans() -- Line: 626; upvalues: IncludeSourceSpans (val)
    if self._includeSourceSpans ~= IncludeSourceSpans.NONE then
        local v1, v2
        local _openBlockParsers = self._openBlockParsers
        local _line = self._line
        local v3 = #_openBlockParsers - 1

        for i = 1, v3 do
            v1 = _openBlockParsers[i + 1]
            v2 = math.min(v1._sourceIndex, self._index)

            if #_line:getContent() - v2 ~= 0 then
                v1._blockParser:addSourceSpan((_line:getSourceSpan():subSpan(v2)))
            end
        end
    end
end

function u176:findBlockStart(a2) -- Line: 645; upvalues: u169 (val)
    local v1

    if self._maxOpenBlockParsers < #self._openBlockParsers then
        return nil
    end

    local v2 = u169.new(a2)

    for i, v in ipairs(self._blockParserFactories) do
        v1 = v:tryStart(self, v2)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end

function u176:processInlines() -- Line: 662; upvalues: InlineParserContextImpl (val)
    local v1 = self._inlineParserFactory:create((InlineParserContextImpl.new(self._inlineContentParserFactories, self._delimiterProcessors, self._linkProcessors, self._linkMarkers, self._maxInlineNesting, self._definitions, self._enabledInlineTypes)))

    for i, v in ipairs(self._allBlockParsers) do
        v:parseInlines(v1)
    end
end

function u176:addChild(a2) -- Line: 681
    while true do
        if (self:getActiveBlockParser()):canContain((a2._blockParser:getBlock())) then
            break
        end

        self:closeBlockParsers(1)
    end

    ;(self:getActiveBlockParser():getBlock()):appendChild((a2._blockParser:getBlock()))
    self:activateBlockParser(a2)
end

function u176:activateBlockParser(a2) -- Line: 690
    table.insert(self._openBlockParsers, a2)
end

function u176:deactivateBlockParser() -- Line: 694
    return (table.remove(self._openBlockParsers))
end

function u176:replaceParagraphLines(a2, a3) -- Line: 698; types: a2: number
    local v1 = a3:removeLines(a2)
    self:closeBlockParsers(1)

    return v1
end

function u176:prepareActiveBlockParserForReplacement(a2) -- Line: 711
    self:deactivateBlockParser()
    a2:closeBlock()
    a2:getBlock():unlink()

    return a2:getBlock():getSourceSpans()
end

function u176:finalizeAndProcess() -- Line: 725
    self:closeBlockParsers(#self._openBlockParsers)
    self:processInlines()

    return self._documentBlockParser:getBlock()
end

function u176:closeBlockParsers(a2) -- Line: 731; types: a2: number
    local _blockParser
    local v1 = a2 - 1

    for i = 0, v1 do
        _blockParser = self:deactivateBlockParser()._blockParser
        self:finalize(_blockParser)
        table.insert(self._allBlockParsers, _blockParser)
    end
end

function u176:finalize(a2) -- Line: 744
    self:addDefinitionsFrom(a2)
    a2:closeBlock()
end

function u176:addDefinitionsFrom(a2) -- Line: 749
    for i, v in ipairs(a2:getDefinitions()) do
        self._definitions:addDefinitions(v)
    end
end

return u176