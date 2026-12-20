-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.useCartPricing
-- Decompile time: 3.50 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)

require(Parent_2.Generic.ProductDetailsContainer)
require(script.Parent.aggregateCartPricingForMultiItem)
require(script.Parent.cartPricingResponseLineItem)

local deriveCartPricingView = require(script.Parent.deriveCartPricingView)
local UnifiedPurchaseModalTypeEnum = require(Parent_2.Enums.UnifiedPurchaseModalTypeEnum)

require(Parent_2.ProductPurchase.PricingTypes)

return function(a1)
    -- Line: 44
    -- upvalues: React (val), deriveCartPricingView (val), UnifiedPurchaseModalTypeEnum (val)
    -- types: a1: table
    local u18
    local useMemo = React.useMemo
    local v1 = {a1.cartPricingResponse}
    local u6 = useMemo(
        function() -- Line: 47; upvalues: deriveCartPricingView (upval), a1 (val)
            return deriveCartPricingView(a1.cartPricingResponse)
        end,
        v1
    )
    local offers = if u6 == nil then {} else u6.offers

    if u6 == nil or not u6.hasSavings then
        u18 = nil
    else
        u18 = {subtotalRobux = u6.originalPrice, totalRobux = u6.priceAfterDiscount}
        u18.savingsRobux = u6.originalPrice - u6.priceAfterDiscount
        u18.itemCount = u6.itemCount
    end

    local priceWithoutOffersDiscounts = if u6 == nil then nil else u6.priceWithoutOffersDiscounts
    local priceAfterDiscount = if u6 == nil then nil else u6.priceAfterDiscount
    local v2 = a1.purchaseModalType == UnifiedPurchaseModalTypeEnum.MultiItem
    local u50 = true

    if u18 == nil then
        u50 = #offers > 0
    end

    local v3 = {u50, u18, u6}
    local u63 = React.useMemo(
        function() -- Line: 80; upvalues: u50 (val), u18 (val), u6 (val)
            if u50 and u18 ~= nil and u6 ~= nil then
                return {
                    basePriceInRobux = u18.subtotalRobux,
                    priceInRobux = u18.totalRobux,
                    discounts = u6.discounts,
                }
            end

            return nil
        end,
        v3
    )
    local useMemo_3 = React.useMemo
    local v4 = {a1.product, u50, u18, u63}
    local v5 = useMemo_3(
        function() -- Line: 91; upvalues: u50 (val), u18 (val), a1 (val), u63 (val)
            if u50 and u18 ~= nil then
                return {
                    model = a1.product.model,
                    itemIcon = a1.product.itemIcon,
                    itemName = a1.product.itemName,
                    itemRobuxCost = u18.totalRobux,
                    itemPrice = u63 or a1.product.itemPrice,
                    itemDisplayPrice = a1.product.itemDisplayPrice,
                    badgeType = a1.product.badgeType,
                }
            end

            return a1.product
        end,
        v4
    )
    local itemPrice = v5.itemPrice
    local priceInRobux = if not itemPrice then v5.itemRobuxCost else itemPrice.priceInRobux
    local itemPrice_2 = u50 and u63 or a1.product.itemPrice
    local savingsSummary = if not u50 then nil else if u6 == nil then nil else u6.savingsSummary
    local useCallback = React.useCallback
    local v6 = {offers, a1.onCartOfferAppliedChanged}

    return {
        cartAggregate = u18,
        priceWithoutOffersDiscounts = priceWithoutOffersDiscounts,
        priceAfterOffersDiscounts = priceAfterDiscount,
        shouldHideLookProductDetails = v2,
        cartPricingOffers = offers,
        showCartOfferUi = u50,
        mergedProductForDetails = v5,
        mergedProductItemPrice = itemPrice,
        mergedProductPriceInRobux = priceInRobux,
        displayItemPriceForMultiItem = itemPrice_2,
        cartPricingSavingsSummary = savingsSummary,
        toggleCartPricingOffer = useCallback(
            function(a1_2) -- Line: 117; upvalues: a1 (val), offers (val); types: a1_2: string
                local onCartOfferAppliedChanged = a1.onCartOfferAppliedChanged

                if onCartOfferAppliedChanged == nil then
                    return
                end

                local v1 = {}
                local v2 = true
                local v3 = nil
                local v4 = nil

                for i, j in offers, v3, v4 do
                    if not (if j.offerId ~= a1_2 then j.selected else not j.selected) then
                        table.insert(v1, j.offerId)

                        v2 = false
                    end
                end

                onCartOfferAppliedChanged(v2, v1)
            end,
            v6
        ),
    }
end