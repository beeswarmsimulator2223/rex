-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.formatBoldRichText
-- Decompile time: 0.66 ms

local u0 = {["<"] = "&lt;", [">"] = "&gt;", ["\""] = "&quot;", ["'"] = "&apos;"}
return function(a1) -- Line: 11; upvalues: u0 (val); types: a1: string
    local v1 = string.gsub(a1, "&", "&amp;")

    for i, j in u0 do
        v1 = string.gsub(v1, i, j)
    end

    return (("<b>%*</b>"):format(v1))
end