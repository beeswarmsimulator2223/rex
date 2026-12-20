-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.PostCartPricingForOffers.postCartPricingForOffers
-- Decompile time: 1.52 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local HttpService = game:GetService("HttpService")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeCartPricingForOffersResponse = require(script.Parent.normalizeCartPricingForOffersResponse)

require(script.Parent.CartPricingForOffersTypes)

local constants = require(script.Parent.constants)

return function(a1, a2)
    -- Line: 31
    -- upvalues: Url (val), constants (val), HttpService (val), makeAXResponseHandler (val)
    -- upvalues: normalizeCartPricingForOffersResponse (val)
    -- types: a1: function, a2: table
    local v1, v2 = a1(
        ("%*%*"):format(Url.APIS_URL, constants.CART_PRICING_URL),
        "POST",
        {postBody = HttpService:JSONEncode(a2)}
    )
    return makeAXResponseHandler(
        v1,
        normalizeCartPricingForOffersResponse,
        {
            modelMismatchCounter = constants.POST_CART_PRICING_FOR_OFFERS_MODEL_MISMATCH_COUNTER_NAME,
            latencyCounter = constants.POST_CART_PRICING_FOR_OFFERS_LATENCY_COUNTER_NAME,
        }
    ), v2
end