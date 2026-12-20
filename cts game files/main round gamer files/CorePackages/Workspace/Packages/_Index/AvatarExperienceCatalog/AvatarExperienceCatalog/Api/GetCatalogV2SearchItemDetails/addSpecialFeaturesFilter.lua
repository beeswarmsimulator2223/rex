-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogV2SearchItemDetails.addSpecialFeaturesFilter
-- Decompile time: 0.80 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
require(AvatarExperienceCatalog.Models.CatalogV2SearchItemDetails)

return function(a1, a2) -- Line: 11; types: a2: table?
    if a2 ~= nil and #a2 ~= 0 then
        local v1 = table.clone(a1)
        v1.requiredPropertyFilters = a2

        return v1
    end

    return a1
end