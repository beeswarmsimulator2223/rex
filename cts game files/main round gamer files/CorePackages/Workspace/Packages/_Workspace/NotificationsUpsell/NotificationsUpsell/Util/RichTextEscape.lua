-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Util.RichTextEscape
-- Decompile time: 0.70 ms

local u0 = {["<"] = "&lt;", [">"] = "&gt;", ["\""] = "&quot;", ["'"] = "&apos;"}
return function(a1) -- Line: 11; upvalues: u0 (val); types: a1: string
    local v1 = a1:gsub("&", "&amp;")

    for k, v in pairs(u0) do
        v1 = v1:gsub(k, v)
    end

    return v1
end