-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.sanitizeForRichText
-- Decompile time: 0.84 ms

return function(a1) -- Line: 1; types: a1: string
    return (string.gsub(
        a1,
        "%p",
        {["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;"}
    ))
end