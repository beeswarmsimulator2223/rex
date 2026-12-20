-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useCatalogOffersBannerDismissHydration
-- Decompile time: 1.24 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)

require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)
require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

local catalogOffersBannerAppStorage = require(AvatarExperienceCatalog.Utils.catalogOffersBannerAppStorage)

return function(a1, a2) -- Line: 18; upvalues: React (val), catalogOffersBannerAppStorage (val)
    local v1 = {a2, a1}
    React.useLayoutEffect(
        function() -- Line: 22; upvalues: a2 (val), catalogOffersBannerAppStorage (upval), a1 (val)
            if a2 == nil then
                return
            end

            if catalogOffersBannerAppStorage.shouldHydrateDismissed(a2) then
                a1.setDismissed(true)
                return
            end

            a1.setDismissed(false)
        end,
        v1
    )
end