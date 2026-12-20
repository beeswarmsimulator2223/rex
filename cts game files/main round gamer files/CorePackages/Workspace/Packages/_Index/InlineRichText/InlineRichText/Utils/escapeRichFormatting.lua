-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Utils.escapeRichFormatting
-- Decompile time: 0.31 ms

return function(a1) -- Line: 2; types: a1: string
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
end