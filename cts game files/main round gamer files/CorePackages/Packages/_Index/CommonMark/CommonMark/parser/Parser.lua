-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.Parser
-- Decompile time: 7.69 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.block.BlockParserFactory)

local Definitions = require(CommonMark.internal.Definitions)
require(CommonMark.parser.delimiter.DelimiterProcessor)

local DocumentParser = require(CommonMark.internal.DocumentParser)
require(CommonMark.Extension)

local IncludeSourceSpans = require(CommonMark.parser.IncludeSourceSpans)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.InlineParser)
require(CommonMark.parser.InlineParserContext)

local InlineParserContextImpl = require(CommonMark.internal.InlineParserContextImpl)
require(CommonMark.parser.InlineParserFactory)

local InlineParserImpl = require(CommonMark.internal.InlineParserImpl)
require(CommonMark.parser.beta.LinkProcessor)
require(CommonMark.node.Node)
require(CommonMark.parser.PostProcessor)

local u68 = {}
u68.__index = u68

function u68.new(a1)
    -- Line: 48
    -- upvalues: DocumentParser (val), u68 (val), InlineParserContextImpl (val), Definitions (val)
    local v1 = {
        _blockParserFactories = DocumentParser.calculateBlockParserFactories(a1._blockParserFactories, a1._enabledBlockTypes),
        _inlineParserFactory = a1:getInlineParserFactory(),
        _postProcessors = a1._postProcessors,
        _inlineContentParserFactories = a1._inlineContentParserFactories,
        _delimiterProcessors = a1._delimiterProcessors,
        _linkProcessors = a1._linkProcessors,
        _linkMarkers = a1._linkMarkers,
        _includeSourceSpans = a1._includeSourceSpans,
        _maxOpenBlockParsers = a1._maxOpenBlockParsers,
        _maxInlineNesting = a1._maxInlineNesting,
        _enabledInlineTypes = a1._enabledInlineTypes,
        _linkReferenceDefinitions = a1._linkReferenceDefinitions,
    }
    local v2 = setmetatable(v1, u68)

    v2._inlineParserFactory:create((InlineParserContextImpl.new(v2._inlineContentParserFactories, v2._delimiterProcessors, v2._linkProcessors, v2._linkMarkers, v2._maxInlineNesting, Definitions.new(), v2._enabledInlineTypes)))

    return v2
end

local u70 = {}
u70.__index = u70

function u68.builder() -- Line: 85; upvalues: u70 (val)
    return u70.new()
end

function u68:parse(a2) -- Line: 89; types: a2: string
    return self:postProcess((self:createDocumentParser():parse(a2)))
end

function u68:parseReader(a2) -- Line: 100; types: a2: string
    return self:postProcess((self:createDocumentParser():parseReader(a2)))
end

function u68:createDocumentParser() -- Line: 106; upvalues: DocumentParser (val)
    return DocumentParser.new(self._blockParserFactories, self._inlineParserFactory, self._inlineContentParserFactories, self._delimiterProcessors, self._linkProcessors, self._linkMarkers, self._includeSourceSpans, self._maxOpenBlockParsers, self._maxInlineNesting, self._enabledInlineTypes, self._linkReferenceDefinitions)
end

function u68:postProcess(a2) -- Line: 122
    local v1 = a2

    for i, v in ipairs(self._postProcessors) do
        v1 = v:process(v1)
    end

    return v1
end

function u70.new() -- Line: 134; upvalues: DocumentParser (val), IncludeSourceSpans (val), u70 (val)
    return (setmetatable(
        {
            _linkReferenceDefinitions = true,
            _maxOpenBlockParsers = 100,
            _maxInlineNesting = 100,
            _blockParserFactories = {},
            _inlineContentParserFactories = {},
            _delimiterProcessors = {},
            _linkProcessors = {},
            _postProcessors = {},
            _linkMarkers = {},
            _enabledBlockTypes = DocumentParser.getDefaultBlockParserTypes(),
            _includeSourceSpans = IncludeSourceSpans.NONE,
        },
        u70
    ))
end

function u70.build(a1) -- Line: 152; upvalues: u68 (val)
    return u68.new(a1)
end

function u70.extensions(a1, a2) -- Line: 159; types: a2: table
    local extendParser

    for i, v in ipairs(a2) do
        extendParser = v.extendParser

        if extendParser ~= nil then
            extendParser(a1)
        end
    end

    return a1
end

function u70.enabledBlockTypes(a1, a2) -- Line: 187; upvalues: DocumentParser (val); types: a2: table
    DocumentParser.checkEnabledBlockTypes(a2)

    a1._enabledBlockTypes = a2

    return a1
end

function u70.enabledInlineTypes(a1, a2) -- Line: 215; upvalues: InlineParserImpl (val); types: a2: table?
    if a2 ~= nil then
        InlineParserImpl.checkEnabledInlineTypes(a2)
    end

    a1._enabledInlineTypes = a2

    return a1
end

function u70.linkReferenceDefinitions(a1, a2) -- Line: 236; types: a2: boolean
    a1._linkReferenceDefinitions = a2
    return a1
end

function u70.includeSourceSpans(a1, a2) -- Line: 244
    a1._includeSourceSpans = a2
    return a1
end

function u70.maxOpenBlockParsers(a1, a2) -- Line: 255; types: a2: number
    if a2 < 0 then
        error("maxOpenBlockParsers must be >= 0")
    end

    a1._maxOpenBlockParsers = a2

    return a1
end

function u70.maxInlineNesting(a1, a2) -- Line: 280; types: a2: number
    if a2 < 0 then
        error("maxInlineNesting must be >= 0")
    end

    a1._maxInlineNesting = a2

    return a1
end

function u70.customBlockParserFactory(a1, a2) -- Line: 293
    table.insert(a1._blockParserFactories, a2)
    return a1
end

function u70.customInlineContentParserFactory(a1, a2) -- Line: 305
    table.insert(a1._inlineContentParserFactories, a2)
    return a1
end

function u70.customDelimiterProcessor(a1, a2) -- Line: 322
    table.insert(a1._delimiterProcessors, a2)
    return a1
end

function u70.linkProcessor(a1, a2) -- Line: 332
    table.insert(a1._linkProcessors, a2)
    return a1
end

function u70.linkMarker(a1, a2) -- Line: 343; types: a2: number
    a1._linkMarkers[a2] = true
    return a1
end

function u70.postProcessor(a1, a2) -- Line: 348
    table.insert(a1._postProcessors, a2)
    return a1
end

function u70.inlineParserFactory(a1, a2) -- Line: 364
    a1._inlineParserFactory = a2
    return a1
end

local u92 = {}

function u92.create(a1, a2) -- Line: 372; upvalues: InlineParserImpl (val)
    return (InlineParserImpl.new(a2))
end

function u70:getInlineParserFactory() -- Line: 377; upvalues: u92 (val)
    local _inlineParserFactory = self._inlineParserFactory

    if _inlineParserFactory ~= nil then
        return _inlineParserFactory
    end

    return u92
end

u68.Builder = u70

return u68