-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.buildCartPricingOfferCheckboxes
-- Decompile time: 1.17 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local OfferCheckboxRow = require(script.Parent.OfferCheckboxRow)

require(script.Parent.useCartPricing)

return function(a1) -- Line: 16; upvalues: React (val), OfferCheckboxRow (val); types: a1: table
    local v1
    local cartPricing = a1.cartPricing
    local v2 = {}

    if not cartPricing.showCartOfferUi then
        return v2
    end

    for i, j in cartPricing.cartPricingOffers do
        local offerId = j.offerId
        v1 = "CartPricingOffer_" .. offerId
        v2[v1] = (React.createElement(
            OfferCheckboxRow,
            {
                LayoutOrder = i,
                label = j.localizedDescription,
                isChecked = j.selected,
                isDisabled = a1.isDisabled,
                expirationTimeUtc = j.expirationTimeUtc,
                onActivated = function() -- Line: 32; upvalues: cartPricing (val), offerId (val)
                    cartPricing.toggleCartPricingOffer(offerId)
                end,
            }
        ))
    end

    return v2
end