-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.processSoftBreaks
-- Decompile time: 0.30 ms

return function(a1) -- Line: 5; types: a1: string
    return (a1:gsub("%s*[\r\n]%s*", " "))
end