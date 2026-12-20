-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.getMarketplaceOffersBanner
-- Decompile time: 2.18 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeMarketplaceOffersBannerResponse = require(script.Parent.normalizeMarketplaceOffersBannerResponse)

require(script.Parent.MarketplaceOffersBannerTypes)

local constants = require(script.Parent.constants)

return {
    getMarketplaceOffersBanner = function(a1, a2, a3)
        -- Line: 20
        -- upvalues: constants (val), Url (val), makeAXResponseHandler (val)
        -- upvalues: normalizeMarketplaceOffersBannerResponse (val)
        -- types: a1: string, a2: function, a3: string?
        local v1, v2 = a2(
            ("%*%*?%*"):format(
                Url.APIS_URL,
                constants.OFFERS_V1_RELATIVE_PATH,
                (Url:makeQueryString({
                    userId = a1,
                    featureKey = if a3 ~= "cart" then
                        constants.OFFERS_FOR_USER_FEATURE_KEY_FEED
                    else
                        constants.OFFERS_FOR_USER_FEATURE_KEY_CART,
                }))
            ),
            "GET"
        )
        return makeAXResponseHandler(
            v1,
            normalizeMarketplaceOffersBannerResponse,
            {
                modelMismatchCounter = constants.FETCH_MARKETPLACE_OFFERS_BANNER_MODEL_MISMATCH_COUNTER_NAME,
                latencyCounter = constants.FETCH_MARKETPLACE_OFFERS_BANNER_LATENCY_COUNTER_NAME,
            }
        ), v2
    end,
}