-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.FormattingTags.FormattingTag
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local CommonMark = require(Parent.CommonMark)

return {
    new = function(a1) -- Line: 23; upvalues: CommonMark (val); types: a1: string
        local FormattingTag = CommonMark.Node.CustomNode.new("FormattingTag")
        FormattingTag.tagName = a1

        return FormattingTag
    end,
    text = function(a1) -- Line: 29; upvalues: CommonMark (val); types: a1: string
        local FormattingTagText = CommonMark.Node.CustomNode.new("FormattingTagText")
        FormattingTagText.literal = a1

        return FormattingTagText
    end,
    TAGS = table.freeze({
        ["<b>"] = table.freeze({name = "b", closing = false}),
        ["</b>"] = table.freeze({name = "b", closing = true}),
        ["<i>"] = table.freeze({name = "i", closing = false}),
        ["</i>"] = table.freeze({name = "i", closing = true}),
        ["<u>"] = table.freeze({name = "u", closing = false}),
        ["</u>"] = table.freeze({name = "u", closing = true}),
        ["<s>"] = table.freeze({name = "s", closing = false}),
        ["</s>"] = table.freeze({name = "s", closing = true}),
    }),
}