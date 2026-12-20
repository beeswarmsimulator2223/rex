-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.getRobuxStoreUrl
-- Decompile time: 0.59 ms

local u12 = string.gsub((game:GetService("ContentProvider")).BaseUrl:lower(), "/m.", "/www.")
return function() -- Line: 4; upvalues: u12 (val)
    return ("%sUpgrades/Robux.aspx"):format(u12)
end