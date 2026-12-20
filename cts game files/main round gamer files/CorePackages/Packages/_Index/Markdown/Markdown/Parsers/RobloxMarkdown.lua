-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown
-- Decompile time: 2.32 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter)

local CommonMark = require(Parent.CommonMark)
local Flags = require(Markdown.Flags)
local FormattingTagsExtension = require(Markdown.Parsers.FormattingTags.FormattingTagsExtension)
local MentionExtension = require(script.Mention.MentionExtension)
local NoNestedQuote = require(script.NoNestedQuote)

require(Markdown.Types)

local UnderlineExtension = require(script.Underline.UnderlineExtension)
local createParser = require(Markdown.Adapter.createParser)
local v1 = table.freeze({"Heading", "FencedCodeBlock", "IndentedCodeBlock", "ThematicBreak", "ListBlock"})
local v2 = table.freeze({"Code", "BackslashEscape", "Emphasis", "Link", "Image", "HardLineBreak"})
local v3 = table.freeze(
    FormattingTagsExtension.create({parseTags = true, maxNesting = 32})
)
local v4 = {
    table.freeze(NoNestedQuote.extension()),
    table.freeze(CommonMark.Ext.Gfm.Strikethrough.StrikethroughExtension.builder():requireTwoTildes(false):build()),
    table.freeze(UnderlineExtension.create()),
    (table.freeze(MentionExtension.create())),
}

if Flags.FFlagMarkdownFormattingTags then
    table.insert(v4, v3)
end

local v5 = table.freeze(v4)
local u106 = createParser({
    extensions = v5,
    parserOptions = {
        linkReferenceDefinitions = false,
        maxOpenBlockParsers = 32,
        maxInlineNesting = 32,
        enabledBlockTypes = v1,
        enabledInlineTypes = v2,
    },
})
local u109 = table.freeze({extensions = v5})
local u110 = {parseOptions = u106.parseOptions, renderOptions = u109, formattingTagsExtension = v3}

function u110.parse(a1, a2) -- Line: 98; upvalues: u106 (val); types: a1: string
    return u106.parseDocument(a1, a2)
end

function u110.toRendererAst(a1, a2) -- Line: 103; upvalues: u106 (val)
    return u106.toRendererAst(a1, a2)
end

function u110.safeParse(a1, a2) -- Line: 111; upvalues: u110 (val); types: a1: string
    return pcall(u110.parse, a1, a2)
end

function u110.renderHtml(a1) -- Line: 115; upvalues: CommonMark (val), u109 (val)
    return CommonMark.renderHtml(a1, u109)
end

return u110