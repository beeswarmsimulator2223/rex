-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.renderer.html.HtmlRenderer
-- Decompile time: 6.04 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.renderer.html.AttributeProvider)
require(CommonMark.renderer.html.AttributeProviderContext)
require(CommonMark.renderer.html.AttributeProviderFactory)

local CoreHtmlNodeRenderer = require(CommonMark.renderer.html.CoreHtmlNodeRenderer)
local DefaultUrlSanitizer = require(CommonMark.renderer.html.DefaultUrlSanitizer)
local Escaping = require(CommonMark.internal.util.Escaping)

require(CommonMark.Extension)
require(CommonMark.renderer.html.HtmlNodeRendererContext)
require(CommonMark.renderer.html.HtmlNodeRendererFactory)

local HtmlWriter = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMap = require(CommonMark.internal.port.LinkedHashMap)

require(CommonMark.node.Node)
require(CommonMark.renderer.NodeRenderer)

local NodeRendererMap = require(CommonMark.internal.renderer.NodeRendererMap)
require(CommonMark.renderer.html.UrlSanitizer)

local u76 = {}
u76.__index = u76
local u77 = {}
u77.__index = u77

function u77.new(a1, a2) -- Line: 88; upvalues: NodeRendererMap (val), u77 (val)
    local v1 = {
        _renderer = a1,
        _htmlWriter = a2,
        _attributeProviders = {},
        _nodeRendererMap = NodeRendererMap.new(),
    }
    local v2 = setmetatable(v1, u77)

    for i, v in ipairs(a1._attributeProviderFactories) do
        table.insert(v2._attributeProviders, (v:create(v2)))
    end

    for i2, i3 in ipairs(a1._nodeRendererFactories) do
        v2._nodeRendererMap:add((i3:create(v2)))
    end

    return v2
end

function u77.shouldEscapeHtml(a1) -- Line: 109
    return a1._renderer._escapeHtml
end

function u77.shouldOmitSingleParagraphP(a1) -- Line: 113
    return a1._renderer._omitSingleParagraphP
end

function u77.shouldSanitizeUrls(a1) -- Line: 117
    return a1._renderer._sanitizeUrls
end

function u77.urlSanitizer(a1) -- Line: 121
    return a1._renderer._urlSanitizer
end

function u77.encodeUrl(a1, a2) -- Line: 125; upvalues: Escaping (val); types: a2: string
    if a1._renderer._percentEncodeUrls then
        return Escaping.percentEncodeUrl(a2)
    end

    return a2
end

function u77.extendAttributes(a1, a2, a3, a4) -- Line: 133; upvalues: LinkedHashMap (val); types: a3: string
    local v1 = LinkedHashMap.newMap(a4)
    a1:setCustomAttributes(a2, a3, v1)

    return v1
end

function u77.getWriter(a1) -- Line: 144
    return a1._htmlWriter
end

function u77.getSoftbreak(a1) -- Line: 148
    return a1._renderer._softbreak
end

function u77:render(a2) -- Line: 152
    self._nodeRendererMap:render(a2)
end

function u77:beforeRoot(a2) -- Line: 156
    self._nodeRendererMap:beforeRoot(a2)
end

function u77:afterRoot(a2) -- Line: 160
    self._nodeRendererMap:afterRoot(a2)
end

function u77:setCustomAttributes(a2, a3, a4) -- Line: 164; types: a3: string
    for i, v in ipairs(self._attributeProviders) do
        v:setAttributes(a2, a3, a4)
    end
end

local u91 = {}

function u91.create(a1, a2) -- Line: 178; upvalues: CoreHtmlNodeRenderer (val)
    return (CoreHtmlNodeRenderer.new(a2))
end

function u76.new(a1) -- Line: 184; upvalues: u91 (val), u76 (val)
    local v1 = table.clone(a1._nodeRendererFactories)
    table.insert(v1, u91)

    return (setmetatable(
        {
            _softbreak = a1._softbreak,
            _escapeHtml = a1._escapeHtml,
            _percentEncodeUrls = a1._percentEncodeUrls,
            _omitSingleParagraphP = a1._omitSingleParagraphP,
            _sanitizeUrls = a1._sanitizeUrls,
            _urlSanitizer = a1._urlSanitizer,
            _attributeProviderFactories = table.clone(a1._attributeProviderFactories),
            _nodeRendererFactories = v1,
        },
        u76
    ))
end

local u94 = {}
u94.__index = u94

function u76.builder() -- Line: 205; upvalues: u94 (val)
    return u94.new()
end

function u76.renderAppendable(a1, a2, a3) -- Line: 209; upvalues: u77 (val), HtmlWriter (val); types: a3: table
    local v1 = u77.new(a1, HtmlWriter.new(a3))
    v1:beforeRoot(a2)
    v1:render(a2)
    v1:afterRoot(a2)
end

function u76:render(a2) -- Line: 216
    local v1 = {}
    self:renderAppendable(a2, v1)

    return table.concat(v1)
end

function u94.new() -- Line: 223; upvalues: DefaultUrlSanitizer (val), u94 (val)
    return (setmetatable(
        {
            _softbreak = "\n",
            _escapeHtml = false,
            _sanitizeUrls = false,
            _percentEncodeUrls = false,
            _omitSingleParagraphP = false,
            _urlSanitizer = DefaultUrlSanitizer.new(),
            _attributeProviderFactories = {},
            _nodeRendererFactories = {},
        },
        u94
    ))
end

function u94.build(a1) -- Line: 236; upvalues: u76 (val)
    return u76.new(a1)
end

function u94.softbreak(a1, a2) -- Line: 246; types: a2: string
    a1._softbreak = a2
    return a1
end

function u94.escapeHtml(a1, a2) -- Line: 255; types: a2: boolean
    a1._escapeHtml = a2
    return a1
end

function u94.sanitizeUrls(a1, a2) -- Line: 261; types: a2: boolean
    a1._sanitizeUrls = a2
    return a1
end

function u94.urlSanitizer(a1, a2) -- Line: 270
    a1._urlSanitizer = a2
    return a1
end

function u94.percentEncodeUrls(a1, a2) -- Line: 283; types: a2: boolean
    a1._percentEncodeUrls = a2
    return a1
end

function u94.omitSingleParagraphP(a1, a2) -- Line: 293; types: a2: boolean
    a1._omitSingleParagraphP = a2
    return a1
end

function u94.attributeProviderFactory(a1, a2) -- Line: 300
    table.insert(a1._attributeProviderFactories, a2)
    return a1
end

function u94.nodeRendererFactory(a1, a2) -- Line: 311
    table.insert(a1._nodeRendererFactories, a2)
    return a1
end

function u94.extensions(a1, a2) -- Line: 320; types: a2: table
    local extendHtmlRenderer

    for i, v in ipairs(a2) do
        extendHtmlRenderer = v.extendHtmlRenderer

        if extendHtmlRenderer ~= nil then
            extendHtmlRenderer(a1)
        end
    end

    return a1
end

u76.Builder = u94

return u76