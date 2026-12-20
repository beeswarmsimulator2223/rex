-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.InlineParserImpl
-- Decompile time: 44.92 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local AutolinkInlineParser = require(CommonMark.internal.inline.AutolinkInlineParser)
local BackslashInlineParser = require(CommonMark.internal.inline.BackslashInlineParser)
local BackticksInlineParser = require(CommonMark.internal.inline.BackticksInlineParser)
local Bracket = require(CommonMark.internal.Bracket)
local Characters = require(CommonMark.text.Characters)
local CoreLinkProcessor = require(CommonMark.internal.inline.CoreLinkProcessor)
local Delimiter = require(CommonMark.internal.Delimiter)

require(CommonMark.parser.delimiter.DelimiterProcessor)

local EmphasisDelimiterProcessor = require(CommonMark.internal.inline.EmphasisDelimiterProcessor)
local EntityInlineParser = require(CommonMark.internal.inline.EntityInlineParser)
local Escaping = require(CommonMark.internal.util.Escaping)
local HtmlInlineParser = require(CommonMark.internal.inline.HtmlInlineParser)

require(CommonMark.parser.beta.InlineContentParser)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.InlineParserContext)

local Integer = require(CommonMark.internal.port.Integer)
require(CommonMark.parser.beta.LinkInfo)
require(CommonMark.parser.beta.LinkProcessor)

local LinkResult = require(CommonMark.parser.beta.LinkResult)
local LinkScanner = require(CommonMark.internal.util.LinkScanner)

require(CommonMark.node.Node)

local Nodes = require(CommonMark.node.Nodes)
require(CommonMark.parser.beta.Position)

local Scanner = require(CommonMark.parser.beta.Scanner)
require(CommonMark.parser.SourceLines)

local SourceSpans = require(CommonMark.node.SourceSpans)
local StaggeredDelimiterProcessor = require(CommonMark.internal.StaggeredDelimiterProcessor)
local byte = string.byte
local gsub = string.gsub
local sub = string.sub
local END = Scanner.END
local u135 = {}
u135.__index = u135
local u147 = table.freeze({
    "Code",
    "HtmlInline",
    "Autolink",
    "Entity",
    "BackslashEscape",
    "Emphasis",
    "Link",
    "Image",
    "HardLineBreak",
})
local u148 = {}

for i, v in ipairs(u147) do
    u148[v] = true
end

table.freeze(u148)

function u135.getDefaultInlineTypes() -- Line: 179; upvalues: u147 (val)
    return u147
end

function u135.checkEnabledInlineTypes(a1) -- Line: 183; upvalues: u148 (val), u147 (val); types: a1: table
    local v1

    for i, v in ipairs(a1) do
        if not u148[v] then
            v1 = table.concat(u147, ", ")
            error((("Can't enable inline type %*, possible options are: [%*]"):format(v, v1)))
        end
    end
end

local function calculateEnabledInlineTypes(a1) -- Line: 192; upvalues: u148 (val), u135 (val)
    local v1
    local getEnabledInlineTypes = a1.getEnabledInlineTypes

    if (if getEnabledInlineTypes == nil then nil else getEnabledInlineTypes(a1)) == nil then
        return u148
    end

    u135.checkEnabledInlineTypes(v1)

    local v2 = {}

    for i, v in ipairs(v1) do
        v2[v] = true
    end

    return v2
end

local function addDelimiterProcessorForChar(a1, a2, a3) -- Line: 206; types: a1: number, a3: table
    local v1 = a3[a1]
    a3[a1] = a2

    if v1 ~= nil then
        error((("Delimiter processor conflict with delimiter char '%*'"):format((string.char(a1)))))
    end
end

local function addDelimiterProcessors(a1, a2)
    -- Line: 219
    -- upvalues: StaggeredDelimiterProcessor (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4
    local v5 = a2

    for i, v in ipairs(a1) do
        v2 = v:getOpeningCharacter()
        v3 = v:getClosingCharacter()

        if v2 ~= v3 then
            v4 = v5[v2]
            v5[v2] = v

            if v4 ~= nil then
                error((("Delimiter processor conflict with delimiter char '%*'"):format((string.char(v2)))))
            end

            v4 = v5[v3]
            v5[v3] = v

            if v4 ~= nil then
                error((("Delimiter processor conflict with delimiter char '%*'"):format((string.char(v3)))))
            end
        else
            v4 = v5[v2]

            if v4 == nil or v4:getOpeningCharacter() ~= v4:getClosingCharacter() then
                v1 = v5[v2]
                v5[v2] = v

                if v1 ~= nil then
                    error((("Delimiter processor conflict with delimiter char '%*'"):format((string.char(v2)))))
                end
            else
                if (getmetatable(v4)) ~= StaggeredDelimiterProcessor then
                    (StaggeredDelimiterProcessor.new(v2)):add(v4)
                else
                    v1 = v4
                end

                v1:add(v)

                v5[v2] = v1
            end
        end
    end
end

local function calculateDelimiterProcessors(a1, a2)
    -- Line: 251
    -- upvalues: addDelimiterProcessors (val), EmphasisDelimiterProcessor (val)
    -- types: a1: table, a2: table
    local v1 = {}

    if a2.Emphasis then
        addDelimiterProcessors(
            {EmphasisDelimiterProcessor.new(42), (EmphasisDelimiterProcessor.new(95))},
            v1
        )
    end

    addDelimiterProcessors(a1, v1)

    return v1
end

local function calculateLinkMarkers(a1, a2) -- Line: 268; types: a1: table, a2: table
    local v1 = {}

    for k in pairs(a1) do
        v1[k] = true
    end

    if a2.Image then
        v1[33] = true
    end

    return v1
end

local function calculateSpecialCharacters(a1, a2, a3, a4)
    -- Line: 283
    -- types: a1: table, a2: table, a3: table, a4: boolean
    local v1 = table.clone(a1)

    for k in pairs(a2) do
        v1[k] = true
    end

    for i, v in ipairs(a3) do
        for k2 in pairs(v:getTriggerCharacters()) do
            v1[k2] = true
        end
    end

    if a4 then
        v1[91] = true
        v1[93] = true
    end

    v1[33] = true
    v1[10] = true

    return v1
end

function u135.new(a1)
    -- Line: 307
    -- upvalues: u135 (val), calculateEnabledInlineTypes (val), calculateDelimiterProcessors (val), Integer (val)
    -- upvalues: calculateSpecialCharacters (val)
    local v1 = setmetatable(
        {_nestingDepths = {}, _delimiterIndexes = {}, _disallowWalked = {}},
        u135
    )
    v1._context = a1
    local v2 = calculateEnabledInlineTypes(a1)
    v1._enabledInlineTypes = v2
    local v3 = a1:getCustomLinkProcessors()
    local v4 = a1:getCustomLinkMarkers()
    local v5 = true

    if v2.Link ~= true then
        v5 = true

        if v2.Image ~= true then
            v5 = true

            if not (#v3 > 0) then
                v5 = next(v4) ~= nil
            end
        end
    end

    v1._bracketsEnabled = v5
    v1._inlineContentParserFactories = v1:calculateInlineContentParserFactories((a1:getCustomInlineContentParserFactories()))
    v1._delimiterProcessors = calculateDelimiterProcessors(a1:getCustomDelimiterProcessors(), v2)
    v1._linkProcessors = v1:calculateLinkProcessors(v3)
    v5 = {}

    for k in pairs(v4) do
        v5[k] = true
    end

    if v2.Image then
        v5[33] = true
    end

    v1._linkMarkers = v5
    v1._maxInlineNesting = a1:getMaxInlineNesting()
    v1._limitInlineNesting = v1._maxInlineNesting ~= Integer.MAX_VALUE
    v1._specialCharacters = calculateSpecialCharacters(v1._linkMarkers, v1._delimiterProcessors, v1._inlineContentParserFactories, v1._bracketsEnabled)

    return v1
end

function u135:calculateInlineContentParserFactories(a2)
    -- Line: 335
    -- upvalues: BackslashInlineParser (val), BackticksInlineParser (val), EntityInlineParser (val)
    -- upvalues: AutolinkInlineParser (val), HtmlInlineParser (val)
    -- types: a2: table
    local v1 = table.clone(a2)
    local _enabledInlineTypes = self._enabledInlineTypes

    if _enabledInlineTypes.BackslashEscape then
        table.insert(v1, (BackslashInlineParser.Factory.new(_enabledInlineTypes.HardLineBreak == true)))
    end

    if _enabledInlineTypes.Code then
        table.insert(v1, (BackticksInlineParser.Factory.new()))
    end

    if _enabledInlineTypes.Entity then
        table.insert(v1, (EntityInlineParser.Factory.new()))
    end

    if _enabledInlineTypes.Autolink then
        table.insert(v1, (AutolinkInlineParser.Factory.new()))
    end

    if _enabledInlineTypes.HtmlInline then
        table.insert(v1, (HtmlInlineParser.Factory.new()))
    end

    return v1
end

function u135:calculateLinkProcessors(a2) -- Line: 361; upvalues: CoreLinkProcessor (val); types: a2: table
    local v1 = table.clone(a2)
    local _enabledInlineTypes = self._enabledInlineTypes

    if _enabledInlineTypes.Link or _enabledInlineTypes.Image then
        table.insert(v1, (CoreLinkProcessor.new(_enabledInlineTypes.Link == true, _enabledInlineTypes.Image == true)))
    end

    return v1
end

function u135:createInlineContentParsers() -- Line: 375
    local v1, v2
    local v3 = {}

    for i, v in ipairs(self._inlineContentParserFactories) do
        v2 = v:create()

        for k in pairs(v:getTriggerCharacters()) do
            v1 = v3[k]

            if v1 == nil then
                v3[k] = {}
            end

            table.insert(v1, v2)
        end
    end

    return v3
end

function u135.scanner(a1) -- Line: 391
    return a1._scanner
end

function u135.parse(a1, a2, a3) -- Line: 396
    local v1
    a1:reset(a2)

    local v2, v3 = a1, a3

    while true do
        v1 = v2:parseInline()

        if v1 == nil then
            break
        end

        for i, v in ipairs(v1) do
            v3:appendChild(v)
        end
    end

    v2:processDelimiters(nil)
    v2:mergeChildTextNodes(v3)
end

function u135:reset(a2) -- Line: 413; upvalues: Scanner (val)
    self._scanner = Scanner.of(a2)
    self._includeSourceSpans = #a2:getSourceSpans() > 0
    self._trailingSpaces = 0
    self._lastDelimiter = nil
    self._lastBracket = nil

    table.clear(self._disallowWalked)
    table.clear(self._nestingDepths)
    table.clear(self._delimiterIndexes)

    self._delimiterCount = 0
    self._inlineParsers = self:createInlineContentParsers()
end

function u135.text(a1, a2) -- Line: 426; upvalues: Nodes (val)
    local v1 = Nodes.Text(a2:getContent())
    v1:setSourceSpans((a2:getSourceSpans()))

    return v1
end

function u135:parseInline() -- Line: 434; upvalues: END (val)
    local v1, v2
    local _scanner = self._scanner
    local v3 = _scanner:peek()

    if v3 == 91 and self._bracketsEnabled then
        return {self:parseOpenBracket()}
    end

    if v3 == 93 and self._bracketsEnabled then
        return {self:parseCloseBracket()}
    end

    if v3 == 10 then
        return {self:parseLineBreak()}
    end

    if v3 == END then
        return nil
    end

    if self._linkMarkers[v3] then
        v1 = _scanner:position()
        v2 = self:parseLinkMarker()

        if v2 ~= nil then
            return v2
        end

        _scanner:setPosition(v1)
    end

    if not self._specialCharacters[v3] then
        return {self:parseText()}
    end

    v1 = self._inlineParsers[v3]

    if v1 ~= nil then
        local v4, v5
        v2 = _scanner:position()

        for i, v in ipairs(v1) do
            v4 = v:tryParse(self)

            if v4 ~= nil then
                v5 = v4:getNode()
                _scanner:setPosition((v4:getPosition()))

                if self._includeSourceSpans and #v5:getSourceSpans() == 0 then
                    v5:setSourceSpans((_scanner:getSource(v2, (_scanner:position())):getSourceSpans()))
                end

                return {v5}
            end

            _scanner:setPosition(v2)
        end
    end

    v2 = self._delimiterProcessors[v3]

    if v2 ~= nil then
        local v6 = self:parseDelimiters(v2, v3)

        if v6 ~= nil then
            return v6
        end
    end

    return {self:parseText()}
end

function u135:parseDelimiters(a2, a3) -- Line: 495; upvalues: Delimiter (val); types: a3: number
    local v1 = self:scanDelimiters(a2, a3)

    if v1 == nil then
        return nil
    end

    local characters = v1.characters
    local v2 = Delimiter.new(characters, a3, v1.canOpen, v1.canClose, self._lastDelimiter)
    self._lastDelimiter = v2
    self._delimiterCount = self._delimiterCount + 1
    self._delimiterIndexes[v2] = self._delimiterCount

    if v2.previous ~= nil then
        v2.previous.next = v2
    end

    return characters
end

function u135:parseOpenBracket() -- Line: 521; upvalues: Bracket (val)
    local _scanner = self._scanner
    local v1 = _scanner:position()

    _scanner:next()

    local v2 = _scanner:position()
    local v3 = self:text((_scanner:getSource(v1, v2)))

    self:addBracket((Bracket.link(v3, v1, v2, self._lastBracket, self._lastDelimiter)))

    return v3
end

function u135:parseLinkMarker() -- Line: 536; upvalues: Bracket (val)
    local _scanner = self._scanner
    local v1 = _scanner:position()

    _scanner:next()

    local v2 = _scanner:position()

    if not _scanner:nextChar(91) then
        return nil
    end

    local v3 = _scanner:position()
    local v4 = self:text((_scanner:getSource(v1, v2)))
    local v5 = self:text((_scanner:getSource(v2, v3)))

    self:addBracket((Bracket.withMarker(v4, v1, v5, v2, v3, self._lastBracket, self._lastDelimiter)))

    return {v4, v5}
end

function u135:parseCloseBracket() -- Line: 567
    local _scanner = self._scanner
    local v1 = _scanner:position()

    _scanner:next()

    local v2 = _scanner:position()
    local _lastBracket = self._lastBracket

    if _lastBracket == nil then
        return self:text((_scanner:getSource(v1, v2)))
    end

    if not _lastBracket.allowed then
        self:removeLastBracket()
        return self:text((_scanner:getSource(v1, v2)))
    end

    local v3 = self:parseLinkOrImage(_lastBracket, v1)

    if v3 ~= nil then
        return v3
    end

    _scanner:setPosition(v2)
    self:removeLastBracket()

    return self:text((_scanner:getSource(v1, v2)))
end

function u135:parseLinkOrImage(a2, a3) -- Line: 600; upvalues: LinkResult (val)
    local _context, v1, v2, v3, v4, v5
    local _scanner = self._scanner
    local v6 = self:parseLinkInfo(a2, a3)

    if v6 == nil then
        return nil
    end

    local v7 = _scanner:position()

    for i, v in ipairs(self._linkProcessors) do
        _context = self._context
        v1 = v:process(v6, _scanner, _context)

        if v1 ~= nil then
            v2 = v1:getNode()
            v3 = v1:getPosition()
            v4 = v1:isIncludeMarker()
            v5 = v1:getType()

            if v5 == LinkResult.Type.WRAP then
                _scanner:setPosition(v3)
                return self:wrapBracket(a2, v2, v4)
            end

            if v5 == LinkResult.Type.REPLACE then
                _scanner:setPosition(v3)
                return self:replaceBracket(a2, v2, v4)
            end
        else
            _scanner:setPosition(v7)
        end
    end

    return nil
end

local u204 = {}
u204.__index = u204

function u204.new(a1, a2) -- Line: 649; upvalues: u204 (val); types: a1: string, a2: string?
    return (setmetatable(
        {destination = a1, title = a2},
        u204
    ))
end

local u206 = {}
u206.__index = u206

function u206.new(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 691
    -- upvalues: u206 (val)
    -- types: a6: string?, a7: string?, a8: string?
    return (setmetatable(
        {
            _marker = a1,
            _openingBracket = a2,
            _scanner = a3,
            _textStart = a4,
            _textEnd = a5,
            _label = a6,
            _destination = a7,
            _title = a8,
            _afterTextBracket = a9,
        },
        u206
    ))
end

function u206.marker(a1) -- Line: 717
    return a1._marker
end

function u206.openingBracket(a1) -- Line: 721
    return a1._openingBracket
end

function u206:text() -- Line: 725
    local _text = self._text

    if _text ~= nil then
        return _text
    end

    local v1 = self._scanner:getSource(self._textStart, self._textEnd):getContent()
    self._text = v1

    return v1
end

function u206.label(a1) -- Line: 735
    return a1._label
end

function u206.destination(a1) -- Line: 739
    return a1._destination
end

function u206.title(a1) -- Line: 743
    return a1._title
end

function u206.afterTextBracket(a1) -- Line: 747
    return a1._afterTextBracket
end

local function parseLinkDestination(a1) -- Line: 752; upvalues: LinkScanner (val), sub (val), Escaping (val)
    local v1
    local v2 = a1:peek()
    local v3 = a1:position()

    if not LinkScanner.scanLinkDestination(a1) then
        return nil
    end

    if v2 ~= 60 then
        v1 = a1:getSource(v3, (a1:position())):getContent()
    else
        local v4 = a1:getSource(v3, (a1:position())):getContent()
        v1 = sub(v4, 2, #v4 - 1)
    end

    return Escaping.unescapeString(v1)
end

local function parseLinkTitle(a1) -- Line: 772; upvalues: LinkScanner (val), sub (val), Escaping (val)
    local v1 = a1:position()

    if not LinkScanner.scanLinkTitle(a1) then
        return nil
    end

    local v2 = a1:getSource(v1, (a1:position())):getContent()

    return Escaping.unescapeString((sub(v2, 2, #v2 - 1)))
end

local function parseInlineDestinationTitle(a1)
    -- Line: 785
    -- upvalues: parseLinkDestination (val), parseLinkTitle (val), u204 (val)
    if not a1:nextChar(40) then
        return nil
    end

    a1:whitespace()

    local v1 = parseLinkDestination(a1)

    if v1 == nil then
        return nil
    end

    local v2 = nil

    if 1 <= (a1:whitespace()) then
        v2 = parseLinkTitle(a1)
        a1:whitespace()
    end

    if not a1:nextChar(41) then
        return nil
    end

    return u204.new(v1, v2)
end

function u135:parseLinkInfo(a2, a3) -- Line: 811; upvalues: parseInlineDestinationTitle (val), u206 (val), u135 (val)
    local _scanner = self._scanner
    local v1 = _scanner:position()
    local v2 = parseInlineDestinationTitle(_scanner)

    if v2 ~= nil then
        return u206.new(a2.markerNode, a2.bracketNode, _scanner, a2.contentPosition, a3, nil, v2.destination, v2.title, v1)
    end

    _scanner:setPosition(v1)

    local v3 = u135.parseLinkLabel(_scanner)

    if v3 == nil then
        _scanner:setPosition(v1)
    end

    local v4 = true

    if v3 ~= nil then
        v4 = v3 == ""
    end

    if a2.bracketAfter and v4 and a2.markerNode == nil then
        return nil
    end

    return u206.new(a2.markerNode, a2.bracketNode, _scanner, a2.contentPosition, a3, v3, nil, nil, v1)
end

function u135:wrapBracket(a2, a3, a4) -- Line: 873; types: a4: boolean
    local v1
    local _scanner = self._scanner

    if self._limitInlineNesting and self._maxInlineNesting <= a2.contentNestingDepth then
        return nil
    end

    local v2 = a2.bracketNode:getNext()

    while v2 ~= nil do
        v1 = v2:getNext()
        a3:appendChild(v2)

        v2 = v1
    end

    if self._includeSourceSpans then
        a3:setSourceSpans((_scanner:getSource(if not a4 then a2.bracketPosition else if a2.markerPosition == nil then a2.bracketPosition else a2.markerPosition, (_scanner:position())):getSourceSpans()))
    end

    self:processDelimiters(a2.previousDelimiter)
    self:mergeChildTextNodes(a3)

    if a4 and a2.markerNode ~= nil then
        a2.markerNode:unlink()
    end

    a2.bracketNode:unlink()
    self:removeLastBracket()
    self:recordNestingDepth(a3, a2.contentNestingDepth + 1)

    if a2.markerNode == nil then
        self:disallowPreviousLinks()
    end

    return a3
end

function u135:replaceBracket(a2, a3, a4) -- Line: 934; types: a4: boolean
    local v1
    local _scanner = self._scanner

    while self._lastDelimiter ~= nil do
        if self._lastDelimiter == a2.previousDelimiter then
            break
        end

        self:removeDelimiterKeepNode(self._lastDelimiter)
    end

    if self._includeSourceSpans then
        a3:setSourceSpans((_scanner:getSource(if not a4 then a2.bracketPosition else if a2.markerPosition == nil then a2.bracketPosition else a2.markerPosition, (_scanner:position())):getSourceSpans()))
    end

    self:removeLastBracket()

    local markerNode = if not a4 then
        a2.bracketNode
    else
        if a2.markerNode == nil then a2.bracketNode else a2.markerNode

    while markerNode ~= nil do
        v1 = markerNode:getNext()
        markerNode:unlink()

        markerNode = v1
    end

    self:recordNestingDepth(a3, (self:nestingDepthOfSiblings(a3:getFirstChild(), nil)) + 1)

    if a2.markerNode == nil or not a4 then
        self:disallowPreviousLinks()
    end

    return a3
end

function u135:addBracket(a2) -- Line: 981
    if self._lastBracket ~= nil then
        self._lastBracket.bracketAfter = true
    end

    self._lastBracket = a2
end

function u135:removeLastBracket() -- Line: 990
    local _lastBracket = self._lastBracket
    self._lastBracket = _lastBracket.previous

    if self._lastBracket ~= nil
        and self._lastBracket.contentNestingDepth < _lastBracket.contentNestingDepth then
        self._lastBracket.contentNestingDepth = _lastBracket.contentNestingDepth
    end
end

function u135:disallowPreviousLinks() -- Line: 1008
    local _lastBracket = self._lastBracket
    local v1 = self

    while _lastBracket ~= nil do
        if v1._disallowWalked[_lastBracket] then
            break
        end

        v1._disallowWalked[_lastBracket] = true

        if _lastBracket.markerNode == nil then
            _lastBracket.allowed = false
        end

        _lastBracket = _lastBracket.previous
    end
end

local function codePointCount(a1) -- Line: 1023; upvalues: gsub (val); types: a1: string
    local v1
    _, v1 = gsub(a1, "[^€-¿]", "")

    return v1
end

function u135.parseLinkLabel(a1) -- Line: 1029; upvalues: LinkScanner (val), gsub (val)
    local v1

    if not a1:nextChar(91) then
        return nil
    end

    local v2 = a1:position()

    if not LinkScanner.scanLinkLabelContent(a1) then
        return nil
    end

    local v3 = a1:position()

    if not a1:nextChar(93) then
        return nil
    end

    local v4 = a1:getSource(v2, v3):getContent()
    _, v1 = gsub(v4, "[^€-¿]", "")

    if v1 > 999 then
        return nil
    end

    return v4
end

function u135:parseLineBreak() -- Line: 1053; upvalues: Nodes (val)
    self._scanner:next()

    local v1 = false

    if 2 <= self._trailingSpaces then
        v1 = self._enabledInlineTypes.HardLineBreak == true
    end

    self._trailingSpaces = 0

    if v1 then
        return Nodes.HardLineBreak()
    end

    return Nodes.SoftLineBreak()
end

function u135:parseText() -- Line: 1067; upvalues: END (val), Characters (val), sub (val), Nodes (val)
    local v1, v2
    local _scanner = self._scanner
    local _specialCharacters = self._specialCharacters
    local v3 = _scanner:position()

    _scanner:next()

    while true do
        v1 = _scanner:peek()

        if v1 == END or _specialCharacters[v1] then
            break
        end

        _scanner:next()
    end

    local v4 = _scanner:getSource(v3, (_scanner:position()))
    local v5 = v4:getContent()

    if v1 == 10 then
        v2 = Characters.skipBackwards(32, v5, #v5 - 1, 0) + 1
        self._trailingSpaces = #v5 - v2
        v5 = sub(v5, 1, v2)
    elseif v1 == END then
        v5 = sub(v5, 1, Characters.skipSpaceTabBackwards(v5, #v5 - 1, 0) + 1)
    end

    v2 = Nodes.Text(v5)
    v2:setSourceSpans((v4:getSourceSpans()))

    return v2
end

local u233 = {}

function u233.new(a1, a2) -- Line: 1109; types: a1: number, a2: number
    return a1 * 6 + a2
end

local u235 = {}
u235.__index = u235

function u235.new(a1, a2, a3) -- Line: 1124; upvalues: u235 (val); types: a1: table, a2: boolean, a3: boolean
    return (setmetatable(
        {characters = a1, canOpen = a2, canClose = a3},
        u235
    ))
end

function u135:scanDelimiters(a2, a3)
    -- Line: 1135
    -- upvalues: END (val), Characters (val), u235 (val)
    -- types: a3: number
    local v1, v2
    local _scanner = self._scanner
    local v3 = _scanner:peekPreviousCodePoint()
    local v4 = _scanner:position()

    if (_scanner:matchMultiple(a3)) < a2:getMinLength() then
        _scanner:setPosition(v4)
        return nil
    end

    local v5 = {}
    _scanner:setPosition(v4)

    local v6 = v4

    while _scanner:nextChar(a3) do
        table.insert(v5, (self:text((_scanner:getSource(v6, (_scanner:position()))))))

        v6 = _scanner:position()
    end

    local v7 = _scanner:peekCodePoint()
    local v8 = true

    if v3 ~= END then
        v8 = Characters.isPunctuationCodePoint(v3)
    end

    local v9 = true

    if v3 ~= END then
        v9 = Characters.isWhitespaceCodePoint(v3)
    end

    local v10 = true

    if v7 ~= END then
        v10 = Characters.isPunctuationCodePoint(v7)
    end

    local v11 = true

    if v7 ~= END then
        v11 = Characters.isWhitespaceCodePoint(v7)
    end

    local v12 = not v11 and (not v10 or v9 or v8)
    local v13 = not v9 and (not v8 or v11 or v10)

    if a3 ~= 95 then
        v1 = v12 and a3 == a2:getOpeningCharacter()
        v2 = v13 and a3 == a2:getClosingCharacter()
    else
        v1 = v12 and (not v13 or v8)
        v2 = v13 and (not v12 or v10)
    end

    return u235.new(v5, v1, v2)
end

function u135:processDelimiters(a2) -- Line: 1184; upvalues: u233 (val)
    local delimiterChar, new, next_2, previous, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
    local v16 = {}
    local _lastDelimiter = self._lastDelimiter

    while _lastDelimiter ~= nil do
        if _lastDelimiter.previous == a2 then
            v1 = self
            break
        end

        _lastDelimiter = _lastDelimiter.previous
    end

    while _lastDelimiter ~= nil do
        v10 = v1._delimiterProcessors[_lastDelimiter.delimiterChar]

        if not _lastDelimiter:canClose() then
            _lastDelimiter = _lastDelimiter.next
        elseif v10 ~= nil then
            new = u233.new
            delimiterChar = _lastDelimiter.delimiterChar
            v15 = if not _lastDelimiter:canOpen() then 0 else 3
            v11 = new(delimiterChar, _lastDelimiter:originalLength() % 3 + v15)
            v12 = v16[v11]
            v13 = if v12 == nil then
                nil
            else
                if v10._rejectsByMultipleOf3Rule ~= true then nil else v1._delimiterIndexes[v12]
            v14 = v10:getOpeningCharacter()
            v15 = 0
            v3 = false
            v4 = 0
            v5 = nil
            previous = _lastDelimiter.previous
            v6 = _lastDelimiter:getCloser()
            v7 = 0

            while previous ~= nil do
                if previous == v2 or previous == v12 then
                    break
                end

                if v13 ~= nil and not (v13 < v1._delimiterIndexes[previous]) then
                    break
                end

                if v1._limitInlineNesting then
                    v7 = math.max(v7, (v1:nestingDepthOfSiblings(previous:getOpener():getNext(), v6)))
                    v6 = previous:getOpener()

                    if v1._maxInlineNesting <= v7 then
                        break
                    end
                end

                if previous:canOpen()
                    and previous.delimiterChar == v14
                    and 0 < (v10:process(previous, _lastDelimiter)) then
                    v3 = true
                    v4 = v7 + 1
                    v5 = previous:getOpener():getNext()
                    break
                end

                previous = previous.previous
            end

            if v3 then
                v8 = previous
                v9 = v15 - 1

                for i = 0, v9 do
                    table.remove(v8.characters):unlink()
                end

                v9 = v15 - 1

                for j = 0, v9 do
                    table.remove(_lastDelimiter.characters, 1):unlink()
                end

                v1:removeDelimitersBetween(v8, _lastDelimiter)

                if v5 ~= nil then
                    v1:recordNestingDepth(v5, v4)
                end

                if v8:length() == 0 then
                    v1:removeDelimiterAndNodes(v8)
                end

                if _lastDelimiter:length() == 0 then
                    next_2 = _lastDelimiter.next
                    v1:removeDelimiterAndNodes(_lastDelimiter)

                    _lastDelimiter = next_2
                end
            else
                v16[v11] = _lastDelimiter.previous

                if not _lastDelimiter:canOpen() then
                    v1:removeDelimiterKeepNode(_lastDelimiter)
                end

                _lastDelimiter = _lastDelimiter.next
            end
        else
            _lastDelimiter = _lastDelimiter.next
        end
    end

    while v1._lastDelimiter ~= nil do
        if v1._lastDelimiter == v2 then
            break
        end

        v1:removeDelimiterKeepNode(v1._lastDelimiter)
    end
end

function u135:recordNestingDepth(a2, a3) -- Line: 1355; types: a3: number
    if not self._limitInlineNesting then
        return
    end

    self._nestingDepths[a2] = a3

    if self._lastBracket ~= nil and self._lastBracket.contentNestingDepth < a3 then
        self._lastBracket.contentNestingDepth = a3
    end
end

function u135:nestingDepthOfSiblings(a2, a3) -- Line: 1369
    local v1
    local v2 = 0
    local v3 = a2
    local v4, v5 = a3, self

    while v3 ~= nil do
        if v3 == v4 then
            break
        end

        v1 = v5._nestingDepths[v3]

        if v1 ~= nil and v2 < v1 then
            v2 = v1
        end

        v3 = v3:getNext()
    end

    return v2
end

function u135:removeDelimitersBetween(a2, a3) -- Line: 1382
    local previous
    local previous_2 = a3.previous

    while previous_2 ~= nil do
        if previous_2 == a2 then
            break
        end

        previous = previous_2.previous
        self:removeDelimiterKeepNode(previous_2)

        previous_2 = previous
    end
end

function u135:removeDelimiterAndNodes(a2) -- Line: 1392
    self:removeDelimiter(a2)
end

function u135:removeDelimiterKeepNode(a2) -- Line: 1398
    self:removeDelimiter(a2)
end

function u135:removeDelimiter(a2) -- Line: 1402
    if a2.previous ~= nil then
        a2.previous.next = a2.next
    end

    if a2.next == nil then
        self._lastDelimiter = a2.previous
        return
    end

    a2.next.previous = a2.previous
end

function u135:mergeChildTextNodes(a2) -- Line: 1414
    if a2:getFirstChild() == nil then
        return
    end

    local v1 = {a2}

    while #v1 > 0 do
        self:mergeTextNodesInclusive(table.remove(v1), v1)
    end
end

function u135:mergeTextNodesInclusive(a2, a3) -- Line: 1431; types: a3: table
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = 0
    local v5 = a2:getFirstChild()
    local v6 = a2:getLastChild()
    local v7, v8 = self, a3

    while v5 ~= nil do
        if v5.kind ~= "Text" then
            v7:mergeIfNeeded(v2, v3, v4)

            v2 = nil
            v3 = nil
            v4 = 0

            if v5:getFirstChild() ~= nil then
                table.insert(v8, v5)
            end
        else
            v1 = v5

            if v2 == nil then
                v2 = v1
            end

            v4 = v4 + #v1.literal
            v3 = v1
        end

        if v5 == v6 then
            break
        end

        v5 = v5:getNext()
    end

    v7:mergeIfNeeded(v2, v3, v4)
end

function u135:mergeIfNeeded(a2, a3, a4) -- Line: 1467; upvalues: SourceSpans (val); types: a4: number
    if a2 ~= nil and a3 ~= nil and a2 ~= a3 then
        local v1, v2
        local v3 = {a2.literal}
        local v4 = 1
        local v5 = nil

        if self._includeSourceSpans then
            v1 = SourceSpans.new()
            v1:addAll((a2:getSourceSpans()))

            v5 = v1
        end

        v1 = a2:getNext()
        local v6 = a3:getNext()
        local v7 = a2

        while v1 ~= v6 do
            v2 = v1
            v4 = v4 + 1
            v3[v4] = v2.literal

            if v5 ~= nil then
                v5:addAll((v2:getSourceSpans()))
            end

            v1 = v2:getNext()
            v2:unlink()
        end

        v7.literal = table.concat(v3)

        if v5 ~= nil then
            v7:setSourceSpans((v5:getSourceSpans()))
        end
    end
end

return u135