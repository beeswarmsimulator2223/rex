-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers
-- Decompile time: 0.49 ms

local lazyMembers = require(script.Parent.lazyMembers)
local v1 = {
    CommonMarkComplianceParser = require(script.CommonMarkComplianceParser),
    WikiMarkdownParser = require(script.WikiMarkdownParser),
}

lazyMembers(
    v1,
    {
        CommonMark = function() -- Line: 5
            return require(script.CommonMark.RendererParser)
        end,
        RobloxMarkdown = function() -- Line: 8
            return require(script.RobloxMarkdown.RendererParser)
        end,
    }
)

return v1