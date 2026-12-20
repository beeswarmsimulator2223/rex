-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Common.escapeRichText
-- Decompile time: 0.47 ms

local u0 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;",
    ["\""] = "&quot;",
    ["'"] = "&apos;",
}
return function(a1) -- Line: 9; upvalues: u0 (val); types: a1: string
    return (string.gsub(a1, "[&<>\"']", u0))
end