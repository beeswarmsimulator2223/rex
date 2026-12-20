-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores
-- Decompile time: 0.77 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local FFlagAXCatalogOffersBannerEnabled = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogOffersBannerEnabled
local createAXShoppingCartStore = require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)
local createCatalogOffersBannerStore = require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

return function()
    -- Line: 21
    -- upvalues: createAXShoppingCartStore (val), FFlagAXCatalogOffersBannerEnabled (val)
    -- upvalues: createCatalogOffersBannerStore (val)
    return {
        shoppingCartStore = createAXShoppingCartStore(),
        catalogOffersBannerStore = if not FFlagAXCatalogOffersBannerEnabled then nil else createCatalogOffersBannerStore(),
    }
end