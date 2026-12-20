-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Utils.escapeRichText
-- Decompile time: 0.53 ms

return function(a1) -- Line: 1; types: a1: string
    return (a1:gsub(
        "[&<>\"']",
        {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["\""] = "&quot;",
            ["'"] = "&apos;",
        }
    ))
end