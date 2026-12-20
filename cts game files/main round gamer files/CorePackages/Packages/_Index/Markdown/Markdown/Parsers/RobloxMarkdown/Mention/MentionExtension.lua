-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Mention.MentionExtension
-- Decompile time: 1.06 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent

require(Markdown.Adapter.AdapterTypes)
require(Parent.CommonMark)
require(script.Parent.Mention)

local MentionInlineParser = require(script.Parent.MentionInlineParser)
local v1 = {}

local function mentionText(a1) -- Line: 23
    local name = a1.name or a1.id
    return (("@%*"):format(name))
end

function v1.create() -- Line: 28; upvalues: MentionInlineParser (val), mentionText (val)
    return {
        extendParser = function(a1) -- Line: 30; upvalues: MentionInlineParser (upval)
            a1:customInlineContentParserFactory((MentionInlineParser.Factory.new()))
        end,
        extendHtmlRenderer = function(a1) -- Line: 33
            local MentionHtmlNodeRenderer = require(script.Parent.MentionHtmlNodeRenderer)
            a1:nodeRendererFactory({
                create = function(a1, a2) -- Line: 37; upvalues: MentionHtmlNodeRenderer (val)
                    return (MentionHtmlNodeRenderer.new(a2))
                end,
            })
        end,
        extendAdapter = function(a1) -- Line: 42; upvalues: mentionText (upval)
            a1:inline(
                "Mention",
                {text = mentionText}
            )
        end,
    }
end

return v1