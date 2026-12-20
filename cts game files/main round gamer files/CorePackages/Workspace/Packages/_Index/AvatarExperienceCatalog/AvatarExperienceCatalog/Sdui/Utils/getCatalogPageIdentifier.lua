-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Utils.getCatalogPageIdentifier
-- Decompile time: 0.65 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Constants = require(AvatarExperienceCatalog.Sdui.Constants)
local u9 = {["catalog-tab:all"] = "catalog-tab:recommended"}

return function(a1) -- Line: 33; upvalues: u9 (val), Constants (val); types: a1: string
    return (("%*:%*"):format(Constants.CatalogContentIdentifierPrefix, u9[a1] or a1))
end