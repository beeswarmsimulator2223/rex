-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.escapeRichText.escapeRichText
-- Decompile time: 0.43 ms

return function(a1) -- Line: 5; types: a1: string
    return a1:gsub(
        "[&<>\"']",
        {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["\""] = "&quot;",
            ["'"] = "&apos;",
        }
    )
end