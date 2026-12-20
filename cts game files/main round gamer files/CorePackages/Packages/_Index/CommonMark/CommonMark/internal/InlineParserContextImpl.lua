-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.InlineParserContextImpl
-- Decompile time: 2.32 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.internal.Definitions)
require(CommonMark.parser.delimiter.DelimiterProcessor)
require(CommonMark.parser.beta.InlineContentParserFactory)
require(CommonMark.parser.InlineParserContext)
require(CommonMark.parser.beta.LinkProcessor)
require(CommonMark.node.LinkReferenceDefinition)

local u32 = {}
u32.__index = u32

function u32.new(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 46
    -- upvalues: u32 (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: number, a7: table?
    return (setmetatable(
        {
            _inlineContentParserFactories = a1,
            _delimiterProcessors = a2,
            _linkProcessors = a3,
            _linkMarkers = a4,
            _maxInlineNesting = a5,
            _definitions = a6,
            _enabledInlineTypes = a7,
        },
        u32
    ))
end

function u32.getCustomInlineContentParserFactories(a1) -- Line: 67
    return a1._inlineContentParserFactories
end

function u32.getCustomDelimiterProcessors(a1) -- Line: 73
    return a1._delimiterProcessors
end

function u32.getCustomLinkProcessors(a1) -- Line: 77
    return a1._linkProcessors
end

function u32.getCustomLinkMarkers(a1) -- Line: 81
    return a1._linkMarkers
end

function u32.getMaxInlineNesting(a1) -- Line: 85
    return a1._maxInlineNesting
end

function u32.getEnabledInlineTypes(a1) -- Line: 89
    return a1._enabledInlineTypes
end

function u32.getLinkReferenceDefinition(a1, a2) -- Line: 94; types: a2: string
    return a1._definitions:getDefinition("LinkReferenceDefinition", a2)
end

function u32:getDefinition(a2, a3) -- Line: 101; types: a2: string, a3: string
    return self._definitions:getDefinition(a2, a3)
end

return u32