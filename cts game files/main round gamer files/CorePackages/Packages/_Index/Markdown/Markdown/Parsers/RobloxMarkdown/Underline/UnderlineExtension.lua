-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Underline.UnderlineExtension
-- Decompile time: 1.20 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter.AdapterTypes)
require(Parent.CommonMark)

local UnderlineDelimiterProcessor = require(script.Parent.UnderlineDelimiterProcessor)

return {
    create = function() -- Line: 21; upvalues: UnderlineDelimiterProcessor (val)
        return {
            extendParser = function(a1) -- Line: 23; upvalues: UnderlineDelimiterProcessor (upval)
                a1:customDelimiterProcessor((UnderlineDelimiterProcessor.new()))
            end,
            extendHtmlRenderer = function(a1) -- Line: 26
                local UnderlineHtmlNodeRenderer = require(script.Parent.UnderlineHtmlNodeRenderer)
                a1:nodeRendererFactory({
                    create = function(a1, a2) -- Line: 30; upvalues: UnderlineHtmlNodeRenderer (val)
                        return (UnderlineHtmlNodeRenderer.new(a2))
                    end,
                })
            end,
            extendAdapter = function(a1) -- Line: 35
                a1:inline(
                    "Underline",
                    {style = "UNDERLINE"}
                )
            end,
        }
    end,
}