-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.mockGetOffersForUser
-- Decompile time: 1.92 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeMarketplaceOffersBannerResponse = require(script.Parent.normalizeMarketplaceOffersBannerResponse)

require(script.Parent.MarketplaceOffersBannerTypes)

local constants = require(script.Parent.constants)
local u31 = {
    offers = {
        {
            icon = "Star",
            localizedText = "[Mock] <b>First offer</b> from getOffersForUser",
            offerId = "mock-offer-1",
            modal = {
                modalHeroIcon = "TagSparkle",
                modalTitle = "You unlocked 10% off!",
                offerBodyLinkText = "Up to <b>\\u{E002}20 off</b> your next avatar item purchase. Valid through <font color=\"#335FFF\">Dec 25</font>. Apply at checkout. One time use.",
                termsModalTitle = "Terms and conditions",
                termsBody = "<b>These Special Offer Terms</b> supplement the Roblox Terms of Use and Marketplace rules. Discounts are subject to availability, account standing, and regional restrictions.",
            },
        },
        {
            icon = "TagSparkle",
            localizedText = "[Mock] Second offer from getOffersForUser",
            offerId = "mock-offer-2",
        },
        "not-a-table-row",
        {
            modal = {
                modalTitle = "Orphan modal",
                offerBodyLinkText = "This row has no icon/text/offerId so it gets dropped.",
            },
        },
        {
            icon = "Star",
            localizedText = "[Mock] Fifth offer (bad modal swallowed)",
            offerId = "mock-offer-5",
            modal = {offerBodyLinkText = "Missing modalTitle so this modal is dropped silently."},
        },
    },
}

return {
    mockGetOffersForUser = function()
        -- Line: 85
        -- upvalues: Promise (val), u31 (val), makeAXResponseHandler (val)
        -- upvalues: normalizeMarketplaceOffersBannerResponse (val), constants (val)
        local u0 = false
        return (makeAXResponseHandler(
            Promise.new(function(a1) -- Line: 90; upvalues: u0 (ref), u31 (upval); types: a1: function
                task.delay(
                    2,
                    function() -- Line: 91; upvalues: u0 (upval), a1 (val), u31 (upval)
                        if u0 then
                            a1(nil)
                            return
                        end

                        a1({responseBody = u31})
                    end
                )
            end),
            normalizeMarketplaceOffersBannerResponse,
            {
                modelMismatchCounter = constants.FETCH_MARKETPLACE_OFFERS_BANNER_MODEL_MISMATCH_COUNTER_NAME,
                latencyCounter = constants.FETCH_MARKETPLACE_OFFERS_BANNER_LATENCY_COUNTER_NAME,
            }
        )),
            function() -- Line: 105; upvalues: u0 (ref)
                u0 = true
            end
    end,
}