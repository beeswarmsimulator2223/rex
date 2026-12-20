-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.ProductInfoReducer
-- Decompile time: 14.70 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Rodux = (require(Parent.PurchasePromptDeps)).Rodux
local Constants = require(PurchasePrompt.Misc.Constants)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local ProductInfoReceived = require(PurchasePrompt.Actions.ProductInfoReceived)
local BundleProductInfoReceived = require(PurchasePrompt.Actions.BundleProductInfoReceived)
local ItemType = require(PurchasePrompt.Enums.ItemType)
local getPreviewImageUrl = require(PurchasePrompt.getPreviewImageUrl)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagUnifiedPurchaseOptimizeTTIMarketplace = require(PurchasePrompt.Parent.SharedFlags).FFlagUnifiedPurchaseOptimizeTTIMarketplace
local GetFFlagFixBundlePromptThumbnail = require(PurchasePrompt.Flags.GetFFlagFixBundlePromptThumbnail)
local GetFFlagEnableCreatorStorePurchasingCutover = require(PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local normalizePriceDiscountDetails = require(PurchasePrompt.Utils.normalizePriceDiscountDetails)
local FFlagPurchasePromptFetchCartPricingForLooks = require(PurchasePrompt.Parent.SharedFlags).FFlagPurchasePromptFetchCartPricingForLooks
local FFlagLuaAppsEnablePromptVIPServerPurchase = (require(PurchasePrompt.Parent.SharedFlags)).FFlagLuaAppsEnablePromptVIPServerPurchase
local createReducer = Rodux.createReducer
local v1 = {}

v1[ProductInfoReceived.name] = function(a1, a2)
    -- Line: 31
    -- upvalues: FFlagUnifiedPurchaseOptimizeTTIMarketplace (val), Constants (val), normalizePriceDiscountDetails (val)
    -- upvalues: getPreviewImageUrl (val), GetFFlagEnableCreatorStorePurchasingCutover (val)
    -- upvalues: FFlagPurchasePromptFetchCartPricingForLooks (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- upvalues: ProductTypeEnum (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    local v1
    local productInfo = a2.productInfo
    local CollectibleItemId = ""
    local CollectibleProductId = ""
    local v2 = nil

    if FFlagUnifiedPurchaseOptimizeTTIMarketplace then
        v1 = true

        if productInfo.ProductType ~= Constants.ProductType.Asset then
            v1 = productInfo.ProductType == Constants.ProductType.Bundle
        end

        v2 = v1
    end

    if productInfo.ProductType == Constants.ProductType.CollectibleItem
        or FFlagUnifiedPurchaseOptimizeTTIMarketplace and v2 then
        CollectibleItemId = productInfo.CollectibleItemId
        CollectibleProductId = productInfo.CollectibleProductId
    end

    v1 = {}
    local DisplayName = productInfo.DisplayName or productInfo.Name
    v1.name = DisplayName
    v1.description = productInfo.Description
    local UserBasePriceInRobux = productInfo.UserBasePriceInRobux
        or productInfo.BasePriceInRobux or productInfo.PriceInRobux or 0
    v1.basePrice = UserBasePriceInRobux
    v1.price = productInfo.PriceInRobux or 0
    v1.priceDiscountDetails = if not normalizePriceDiscountDetails then
        nil
    else
        normalizePriceDiscountDetails(productInfo.PriceDiscountDetails)
    v1.savingsSummaryOverride = productInfo.SavingsSummaryOverride
    v1.premiumPrice = productInfo.PremiumPriceInRobux
    v1.imageUrl = getPreviewImageUrl(productInfo)
    v1.assetTypeId = productInfo.AssetTypeId
    v1.assetType = if not GetFFlagEnableCreatorStorePurchasingCutover() then
        nil
    else
        productInfo.AssetType
    v1.productId = productInfo.ProductId
    v1.productType = productInfo.ProductType
    v1.membershipTypeRequired = productInfo.MinimumMembershipLevel
    v1.itemType = productInfo.AssetTypeId
    v1.collectibleItemId = CollectibleItemId
    v1.collectibleItemIds = if not FFlagPurchasePromptFetchCartPricingForLooks then
        nil
    else
        productInfo.CollectibleItemIds
    v1.cartPricingRequestedItems = if not FFlagPurchasePromptFetchCartPricingForLooks then
        nil
    else
        productInfo.CartPricingRequestedItems
    v1.collectibleProductId = CollectibleProductId
    v1.productTargetId = if not productInfo.TargetId then nil else productInfo.TargetId
    v1.displayPrice = if not FFlagEnableUnifiedPurchaseFlowForDevSubs then
        nil
    else
        if productInfo.ProductType ~= ProductTypeEnum.DeveloperSubscription then
            nil
        else
            productInfo.DisplayPrice
    v1.isFreeWithRobloxPlus = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        productInfo.IsFreeWithRobloxPlus
    v1.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        productInfo.IsMonthlyPrice

    return v1
end

v1[BundleProductInfoReceived.name] = function(a1, a2)
    -- Line: 93
    -- upvalues: GetFFlagFixBundlePromptThumbnail (val), ItemType (val)
    -- upvalues: FFlagUnifiedPurchaseOptimizeTTIMarketplace (val), normalizePriceDiscountDetails (val)
    -- upvalues: getPreviewImageUrl (val)
    local bundleProductInfo = a2.bundleProductInfo
    local id = nil

    for i, v in ipairs(bundleProductInfo.items) do
        if v.type == "UserOutfit" then
            id = v.id

            if GetFFlagFixBundlePromptThumbnail() then
                break
            end
        end
    end

    bundleProductInfo.costumeId = id
    bundleProductInfo.itemType = ItemType.Bundle
    local v1 = {}
    local name = bundleProductInfo.name
        or (if not FFlagUnifiedPurchaseOptimizeTTIMarketplace then nil else bundleProductInfo.Name)
    v1.name = name
    local UserBasePriceInRobux = bundleProductInfo.UserBasePriceInRobux
        or bundleProductInfo.BasePriceInRobux or bundleProductInfo.PriceInRobux or 0
    v1.basePrice = UserBasePriceInRobux
    local priceInRobux = bundleProductInfo.product.priceInRobux
        or (if not FFlagUnifiedPurchaseOptimizeTTIMarketplace then nil else bundleProductInfo.PriceInRobux)
            or 0
    v1.price = priceInRobux
    v1.priceDiscountDetails = if not normalizePriceDiscountDetails then
        nil
    else
        normalizePriceDiscountDetails(bundleProductInfo.PriceDiscountDetails)
    v1.imageUrl = getPreviewImageUrl(bundleProductInfo)
    v1.productId = bundleProductInfo.product.id
    v1.itemType = bundleProductInfo.itemType

    return v1
end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 130
    return {}
end

return (createReducer(
    {},
    v1
))