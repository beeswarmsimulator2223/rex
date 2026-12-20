-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Utils.unescapeRichFormatting
-- Decompile time: 0.26 ms

local u0 = {
    ["&lt;"] = "<",
    ["&gt;"] = ">",
    ["&quot;"] = "\"",
    ["&apos;"] = "'",
    ["&amp;"] = "&",
}
return function(a1) -- Line: 14; upvalues: u0 (val); types: a1: string
    return (a1:gsub("&%l+;", u0))
end