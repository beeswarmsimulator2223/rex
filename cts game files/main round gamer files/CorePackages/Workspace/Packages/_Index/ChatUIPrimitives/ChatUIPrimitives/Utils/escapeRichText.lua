-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Utils.escapeRichText
-- Decompile time: 0.49 ms

local u0 = {["<"] = "&lt;", [">"] = "&gt;", ["\""] = "&quot;", ["'"] = "&apos;"}
return function(a1) -- Line: 20; upvalues: u0 (val); types: a1: string
    local v1 = string.gsub(a1, "&", "&amp;")

    for i, j in u0 do
        v1 = string.gsub(v1, i, j)
    end

    return v1
end