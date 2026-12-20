-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.escapeRichText
-- Decompile time: 0.42 ms

local u0 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;",
    ["\""] = "&quot;",
    ["'"] = "&apos;",
}
return function(a1) -- Line: 10; upvalues: u0 (val); types: a1: string
    return (string.gsub(a1, "[&<>\"']", u0))
end