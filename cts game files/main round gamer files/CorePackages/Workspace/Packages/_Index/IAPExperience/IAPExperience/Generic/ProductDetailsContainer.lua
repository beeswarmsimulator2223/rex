-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ProductDetailsContainer
-- Decompile time: 5.27 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local React = require(Parent.React)
local View = require(Parent.Foundation).View
local UnifiedProductDetails = require(IAPExperience.Generic.UnifiedProductDetails)
local PriceSummaryV2 = require(IAPExperience.Generic.PriceSummaryV2)
local DiscountSummary = require(IAPExperience.Generic.DiscountSummary)
local multiItemPriceShowsDiscountAccordion = require(IAPExperience.Generic.multiItemPriceShowsDiscountAccordion)
local ManageRecommendationsMenuView = require(IAPExperience.Generic.ManageRecommendationsMenu.ManageRecommendationsMenuView)
local UnifiedPurchaseModalTypeEnum = require(IAPExperience.Enums.UnifiedPurchaseModalTypeEnum)

require(IAPExperience.ProductPurchase.PricingTypes)
require(IAPExperience.Enums.VirtualItemBadgeType)

local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

local function itemPriceHasDiscountBreakdown(a1) -- Line: 71
    if not a1 then
        return false
    end

    local basePriceInRobux = a1.basePriceInRobux
    local priceInRobux = a1.priceInRobux
    local v1 = false

    if typeof(basePriceInRobux) == "number" then
        v1 = false

        if typeof(priceInRobux) == "number" then
            v1 = priceInRobux < basePriceInRobux
        end
    end

    return v1
end

local function withManageRecommendationsMenu(a1, a2, a3)
    -- Line: 84
    -- upvalues: React (val), View (val), ManageRecommendationsMenuView (val)
    -- types: a3: number?
    if not a2 then
        return a1
    end

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a3},
        {
            Details = React.createElement(
                View,
                {tag = "size-full-0 auto-y padding-right-xxlarge"},
                {Details = a1}
            ),
            ManageRecommendationsMenu = React.createElement(
                View,
                {tag = "position-top-right anchor-top-right auto-xy", ZIndex = 2},
                {Menu = React.createElement(ManageRecommendationsMenuView, a2)}
            ),
        }
    )
end

return function(a1)
    -- Line: 110
    -- upvalues: multiItemPriceShowsDiscountAccordion (val), UnifiedPurchaseModalTypeEnum (val), React (val), View (val)
    -- upvalues: UnifiedProductDetails (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val), DiscountSummary (val)
    -- upvalues: FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), withManageRecommendationsMenu (val)
    -- upvalues: PriceSummaryV2 (val)
    -- types: a1: table
    local v1, v2
    local product = a1.product and a1.product.itemPrice

    if product then
        local basePriceInRobux = product.basePriceInRobux
        local priceInRobux = product.priceInRobux
        v1 = false

        if typeof(basePriceInRobux) == "number" then
            v1 = false

            if typeof(priceInRobux) == "number" then
                v1 = priceInRobux < basePriceInRobux
            end
        end
    else
        v1 = false
    end

    local v3 = multiItemPriceShowsDiscountAccordion(product)
    local v4 = UDim2.new(1, 0, 0, 100)

    if a1.purchaseModalType ~= UnifiedPurchaseModalTypeEnum.MultiItem then
        v2 = if not product or not v3 then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-xxsmall",
                    LayoutOrder = 2,
                    Visible = not a1.hideDiscountSummary,
                },
                {
                    Discount = React.createElement(
                        DiscountSummary,
                        {itemPrice = product, savingsSummary = a1.savingsSummary}
                    ),
                }
            )

        if not v1 then
            v2 = nil
        end

        local v5 = React.createElement(
            UnifiedProductDetails,
            {
                layoutOrder = 1,
                isPortrait = false,
                isCompact = a1.isCompact,
                itemIcon = a1.product.itemIcon,
                itemName = a1.product.itemName,
                itemRobuxCost = a1.product.itemRobuxCost,
                itemPrice = product,
                model = a1.product.model,
                subtitleView = a1.subtitleView,
                itemDisplayPrice = a1.product.itemDisplayPrice,
                isLoading = a1.isLoading,
                priceSuffix = a1.priceSuffix,
                includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                    nil
                else
                    a1.includePriceSuffixOnOriginal,
                priceText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else a1.priceText,
            }
        )

        return React.createElement(
            View,
            {
                tag = "col align-x-center align-y-top gap-medium size-full-0 auto-y",
                Size = if not v3 then nil else v4,
            },
            {
                Details = if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
                    withManageRecommendationsMenu(v5, a1.manageRecommendationsMenu, 1)
                else
                    if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                        v5
                    else
                        withManageRecommendationsMenu(v5, a1.manageRecommendationsMenu, 1),
                DiscountSummary = v2,
            }
        )
    end

    if not multiItemPriceShowsDiscountAccordion(product) then
        if v1 then
            v2 = React.createElement(
                View,
                {tag = "col align-x-center align-y-top size-full-0", Size = v4},
                {
                    Summary = React.createElement(
                        PriceSummaryV2,
                        {
                            amount = a1.product.itemRobuxCost,
                            itemPrice = product,
                            subtotalItemCount = a1.subtotalItemCount,
                        }
                    ),
                }
            )

            if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
                and not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
                return v2
            end

            return (withManageRecommendationsMenu(v2, a1.manageRecommendationsMenu))
        end

        v2 = React.createElement(
            PriceSummaryV2,
            {
                amount = a1.product.itemRobuxCost,
                itemPrice = product,
                subtotalItemCount = a1.subtotalItemCount,
            }
        )

        if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
            and not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
            return v2
        end

        return (withManageRecommendationsMenu(v2, a1.manageRecommendationsMenu))
    end

    v2 = React.createElement(
        View,
        {tag = "col align-x-center align-y-top gap-medium size-full-0 auto-y"},
        {
            Details = if not a1.hideProductDetails then
                React.createElement(
                    UnifiedProductDetails,
                    {
                        layoutOrder = 1,
                        isPortrait = false,
                        isCompact = a1.isCompact,
                        itemIcon = a1.product.itemIcon,
                        itemName = a1.product.itemName,
                        itemRobuxCost = product.priceInRobux,
                        itemPrice = product,
                        model = a1.product.model,
                        subtitleView = a1.subtitleView,
                        itemDisplayPrice = a1.product.itemDisplayPrice,
                        isLoading = a1.isLoading,
                        priceSuffix = a1.priceSuffix,
                        includePriceSuffixOnOriginal = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
                            nil
                        else
                            a1.includePriceSuffixOnOriginal,
                        priceText = if not FFlagLuaAppsEnablePromptVIPServerPurchase then nil else a1.priceText,
                    }
                )
            else
                nil,
            DiscountSummary = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y padding-xxsmall",
                    LayoutOrder = 2,
                    Visible = not a1.hideDiscountSummary,
                },
                {
                    Discount = React.createElement(
                        DiscountSummary,
                        {itemPrice = product, savingsSummary = a1.savingsSummary}
                    ),
                }
            ),
        }
    )

    if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint
        and not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
        return v2
    end

    return (withManageRecommendationsMenu(v2, a1.manageRecommendationsMenu))
end