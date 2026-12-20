-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.port.ApiOptions
-- Decompile time: 4.19 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local DocumentParser = require(CommonMark.internal.DocumentParser)

require(CommonMark.Extension)
require(CommonMark.parser.IncludeSourceSpans)

local Parser = require(CommonMark.parser.Parser)
local u20 = {}

function u20.inCanonicalOrder(a1) -- Line: 57; upvalues: DocumentParser (val); types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        v1[v] = true
    end

    local v2 = {}

    for i2, i3 in ipairs(DocumentParser.getDefaultBlockParserTypes()) do
        if v1[i3] then
            table.insert(v2, i3)

            v1[i3] = nil
        end
    end

    for i4, j in ipairs(a1) do
        if v1[j] then
            table.insert(v2, j)

            v1[j] = nil
        end
    end

    return v2
end

local function buildParser(a1) -- Line: 78; upvalues: Parser (val), u20 (val); types: a1: table
    local v1 = Parser.builder()

    if a1.extensions ~= nil then
        v1:extensions(a1.extensions)
    end

    if a1.enabledBlockTypes ~= nil then
        v1:enabledBlockTypes((u20.inCanonicalOrder(a1.enabledBlockTypes)))
    end

    if a1.enabledInlineTypes ~= nil then
        v1:enabledInlineTypes(a1.enabledInlineTypes)
    end

    if a1.linkReferenceDefinitions ~= nil then
        v1:linkReferenceDefinitions(a1.linkReferenceDefinitions)
    end

    if a1.includeSourceSpans ~= nil then
        v1:includeSourceSpans(a1.includeSourceSpans)
    end

    if a1.maxOpenBlockParsers ~= nil then
        v1:maxOpenBlockParsers(a1.maxOpenBlockParsers)
    end

    if a1.maxInlineNesting ~= nil then
        v1:maxInlineNesting(a1.maxInlineNesting)
    end

    return v1:build()
end

local function buildHtmlRenderer(a1) -- Line: 104; upvalues: CommonMark (val); types: a1: table
    local v1 = require(CommonMark.renderer.html.HtmlRenderer).builder()

    if a1.extensions ~= nil then
        v1:extensions(a1.extensions)
    end

    if a1.softbreak ~= nil then
        v1:softbreak(a1.softbreak)
    end

    if a1.escapeHtml ~= nil then
        v1:escapeHtml(a1.escapeHtml)
    end

    if a1.sanitizeUrls ~= nil then
        v1:sanitizeUrls(a1.sanitizeUrls)
    end

    if a1.percentEncodeUrls ~= nil then
        v1:percentEncodeUrls(a1.percentEncodeUrls)
    end

    return v1:build()
end

local v1 = table.freeze({__mode = "k"})
local u29 = table.freeze({})
local u33 = setmetatable(
    {},
    v1
)
local u37 = setmetatable(
    {},
    v1
)

function u20.getParser(a1) -- Line: 131; upvalues: u29 (val), u33 (val), buildParser (val); types: a1: table?
    local v1 = u33[if a1 == nil then u29 else a1]

    if v1 == nil then
        local v2
        u33[v2] = (buildParser(v2))
    end

    return v1
end

function u20.getHtmlRenderer(a1)
    -- Line: 141
    -- upvalues: u29 (val), u37 (val), buildHtmlRenderer (val)
    -- types: a1: table?
    local v1 = u37[if a1 == nil then u29 else a1]

    if v1 == nil then
        local v2
        u37[v2] = (buildHtmlRenderer(v2))
    end

    return v1
end

return u20