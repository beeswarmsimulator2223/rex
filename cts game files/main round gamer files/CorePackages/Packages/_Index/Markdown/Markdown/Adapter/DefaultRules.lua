-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Adapter.DefaultRules
-- Decompile time: 1.55 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
require(script.Parent.AdapterTypes)
require(Parent.CommonMark)

local Rules = require(script.Parent.Rules)

local function literalOf(a1) -- Line: 28
    return a1.literal or ""
end

local function softLineBreak(a1) -- Line: 32
    return "\n"
end

return {
    register = function(a1) -- Line: 38; upvalues: Rules (val), literalOf (val), softLineBreak (val)
        a1:block(
            "Paragraph",
            {as = "PARAGRAPH"}
        )

        a1:block(
            "Heading",
            {
                as = "HEADING",
                attributes = function(a1) -- Line: 42
                    return {depth = a1.level}
                end,
            }
        )

        a1:block("ThematicBreak", (Rules.divider()))
        a1:block("FencedCodeBlock", (Rules.codeBlock()))
        a1:block("IndentedCodeBlock", (Rules.codeBlock()))
        a1:block("HtmlBlock", (Rules.htmlBlock()))

        local v1 = Rules.list()
        a1:block("BulletList", v1)
        a1:block("OrderedList", v1)
        a1:block("BlockQuote", (Rules.quote()))
        a1:block("LinkReferenceDefinition", "drop")

        a1:inline(
            "Text",
            {text = literalOf}
        )

        a1:inline(
            "HtmlInline",
            {text = literalOf}
        )

        a1:inline(
            "SoftLineBreak",
            {text = softLineBreak}
        )

        a1:inline("HardLineBreak", (Rules.hardLineBreak()))
        a1:inline("Code", (Rules.code()))
        a1:inline("Link", (Rules.link()))
        a1:inline("Image", (Rules.image()))

        a1:inline(
            "Emphasis",
            {style = "ITALIC"}
        )

        a1:inline(
            "StrongEmphasis",
            {style = "BOLD_2"}
        )

        a1:inline(
            "Strikethrough",
            {style = "STRIKE"}
        )
    end,
}