-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.escapeRichText
-- Decompile time: 0.60 ms

local u0 = {["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;"}
return function(a1) -- Line: 9; upvalues: u0 (val); types: a1: string
    return (string.gsub(a1, "[&<>]", u0))
end