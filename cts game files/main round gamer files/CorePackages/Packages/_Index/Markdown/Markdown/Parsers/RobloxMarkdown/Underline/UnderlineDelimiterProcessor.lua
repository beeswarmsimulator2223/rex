-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Underline.UnderlineDelimiterProcessor
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)
local Underline = require(script.Parent.Underline)

return {
    new = function() -- Line: 17; upvalues: CommonMark (val), Underline (val)
        return CommonMark.Parser.Delimiter.EmphasisLikeDelimiterProcessor.new(
            95,
            {minLength = 2, createStrongEmphasis = Underline}
        )
    end,
}