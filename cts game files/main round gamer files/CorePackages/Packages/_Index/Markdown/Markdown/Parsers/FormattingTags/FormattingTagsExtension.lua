-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.FormattingTags.FormattingTagsExtension
-- Decompile time: 2.77 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter.AdapterTypes)
require(Parent.CommonMark)
require(script.Parent.FormattingTag)

local FormattingTagInlineParser = require(script.Parent.FormattingTagInlineParser)
local FormattingTagPostProcessor = require(script.Parent.FormattingTagPostProcessor)
local u30 = table.freeze({b = "BOLD_2", i = "ITALIC", u = "UNDERLINE", s = "STRIKE"})
local v1 = {}

local function adaptFormattingTag(a1, a2) -- Line: 45; upvalues: u30 (val)
    if a1:getFirstChild() == nil then
        return
    end

    a2:adaptInlinesOf(
        a1,
        (a2:append(
            a2.parent,
            "STYLED_TEXT",
            {style = u30[a1.tagName]}
        ))
    )
end

local function literalOf(a1) -- Line: 53
    return a1.literal
end

function v1.create(a1)
    -- Line: 57
    -- upvalues: FormattingTagInlineParser (val), FormattingTagPostProcessor (val), adaptFormattingTag (val)
    -- upvalues: literalOf (val)
    -- types: a1: table?
    local u4 = false

    if a1 ~= nil then
        u4 = a1.parseTags == true
    end

    local maxNesting = if a1 == nil then nil else a1.maxNesting

    return {
        extendParser = function(a1)
            -- Line: 61
            -- upvalues: u4 (val), FormattingTagInlineParser (upval), FormattingTagPostProcessor (upval)
            -- upvalues: maxNesting (val)
            if u4 then
                a1:customInlineContentParserFactory((FormattingTagInlineParser.Factory.new()))
            end

            a1:postProcessor((FormattingTagPostProcessor.new(maxNesting)))
        end,
        extendHtmlRenderer = function(a1) -- Line: 67
            local FormattingTagHtmlNodeRenderer = require(script.Parent.FormattingTagHtmlNodeRenderer)
            a1:nodeRendererFactory({
                create = function(a1, a2) -- Line: 71; upvalues: FormattingTagHtmlNodeRenderer (val)
                    return (FormattingTagHtmlNodeRenderer.new(a2))
                end,
            })
        end,
        extendAdapter = function(a1) -- Line: 76; upvalues: adaptFormattingTag (upval), literalOf (upval)
            a1:inline("FormattingTag", adaptFormattingTag)

            a1:inline(
                "FormattingTagText",
                {text = literalOf}
            )
        end,
    }
end

return v1