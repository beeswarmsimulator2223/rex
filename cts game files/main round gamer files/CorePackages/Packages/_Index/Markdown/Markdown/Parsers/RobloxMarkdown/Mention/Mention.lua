-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.Mention.Mention
-- Decompile time: 0.38 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)

return function(a1, a2) -- Line: 15; upvalues: CommonMark (val); types: a1: string, a2: string?
    local Mention = CommonMark.Node.CustomNode.new("Mention")
    Mention.id = a1
    Mention.name = a2

    return Mention
end