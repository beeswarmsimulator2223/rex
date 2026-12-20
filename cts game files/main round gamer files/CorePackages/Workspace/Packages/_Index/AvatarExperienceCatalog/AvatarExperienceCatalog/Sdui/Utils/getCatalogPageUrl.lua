-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Utils.getCatalogPageUrl
-- Decompile time: 0.55 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local u22 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    base = (require(Parent.Http)).Url.APIS_URL,
    path = (require(AvatarExperienceCatalog.Sdui.Constants)).CatalogSduiUrl,
})

return function() -- Line: 13; upvalues: u22 (val)
    return u22()
end