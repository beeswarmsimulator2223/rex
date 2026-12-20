-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.Utils.Escape
-- Decompile time: 0.51 ms

return {
    escapeRichFormatting = function(a1) -- Line: 2; types: a1: string
        return ((a1:gsub(
            "[&<>\"']",
            {
                ["&"] = "&amp;",
                ["<"] = "&lt;",
                [">"] = "&gt;",
                ["\""] = "&quot;",
                ["'"] = "&apos;",
            }
        )):gsub(
            "&amp;%l+;",
            {
                ["&amp;lt;"] = "&lt;",
                ["&amp;gt;"] = "&gt;",
                ["&amp;quot;"] = "&quot;",
                ["&amp;apos;"] = "&apos;",
                ["&amp;amp;"] = "&amp;",
            }
        ))
    end,
    unescapeRichFormatting = function(a1) -- Line: 22; types: a1: string
        return a1:gsub(
            "&%l+;",
            {
                ["&lt;"] = "<",
                ["&gt;"] = ">",
                ["&quot;"] = "\"",
                ["&apos;"] = "'",
                ["&amp;"] = "&",
            }
        )
    end,
}