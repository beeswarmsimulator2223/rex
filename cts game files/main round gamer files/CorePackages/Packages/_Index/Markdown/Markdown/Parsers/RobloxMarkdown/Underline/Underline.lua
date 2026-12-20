-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Underline.Underline
-- Decompile time: 0.48 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)

return function(a1) -- Line: 13; upvalues: CommonMark (val); types: a1: string
    local Underline = CommonMark.Node.CustomNode.new("Underline")
    Underline.openingDelimiter = a1
    Underline.closingDelimiter = a1

    return Underline
end