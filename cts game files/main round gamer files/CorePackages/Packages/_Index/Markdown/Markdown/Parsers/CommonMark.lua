-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.CommonMark
-- Decompile time: 2.69 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter)

local CommonMark = require(Parent.CommonMark)
local Flags = require(Markdown.Flags)
local FormattingTagsExtension = require(Markdown.Parsers.FormattingTags.FormattingTagsExtension)
local MarkdownCore = require(Parent.MarkdownCore)
local TablesExtension = require(Markdown.Adapter.Tables.TablesExtension)

require(Markdown.Types)

local createParser = require(Markdown.Adapter.createParser)
local v1 = table.freeze(
    FormattingTagsExtension.create({maxNesting = 100})
)
local v2 = {}

if Flags.FFlagMarkdownFormattingTags then
    table.insert(v2, v1)
end

if Flags.FFlagMarkdownCommonMarkTables and MarkdownCore.Flags.FFlagMarkdownTables then
    table.insert(v2, (TablesExtension.create()))
end

local v3 = table.freeze(v2)
local u66 = createParser({extensions = v3})
local u69 = table.freeze({extensions = v3})
local u70 = {parseOptions = u66.parseOptions, renderOptions = u69, formattingTagsExtension = v1}

function u70.parse(a1, a2) -- Line: 53; upvalues: u66 (val); types: a1: string
    return u66.parseDocument(a1, a2)
end

function u70.toRendererAst(a1, a2) -- Line: 57; upvalues: u66 (val)
    return u66.toRendererAst(a1, a2)
end

function u70.safeParse(a1, a2) -- Line: 62; upvalues: u70 (val); types: a1: string
    return pcall(u70.parse, a1, a2)
end

function u70.renderHtml(a1) -- Line: 66; upvalues: CommonMark (val), u69 (val)
    return CommonMark.renderHtml(a1, u69)
end

return u70