-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.marketplaceOffersBannerDisplay
-- Decompile time: 0.68 ms

require(script.Parent.MarketplaceOffersBannerTypes)
return {
    getMarketplaceOffersBannerOfferDisplayTitle = function(a1) -- Line: 6
        return a1.localizedText
    end,
    getMarketplaceOffersBannerOfferDisplayId = function(a1) -- Line: 10
        return a1.offerId
    end,
    marketplaceOffersBannerPayloadHasRenderableOffer = function(a1) -- Line: 14
        for i, j in a1.offers do
            if j.localizedText ~= nil then
                return true
            end
        end

        return false
    end,
}