-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.dispatchPurchaseForProductPayload
-- Decompile time: 16.07 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local SharedFlags = require(Parent.SharedFlags)
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local initiatePurchase = require(PurchasePrompt.Thunks.initiatePurchase)
local initiateBundlePurchase = require(PurchasePrompt.Thunks.initiateBundlePurchase)
local FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell = require(PurchasePrompt.Flags.FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell)
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: ProductTypeEnum (val), initiatePurchase (val), initiateBundlePurchase (val)
    -- upvalues: FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- types: a1: function, a4: boolean
    if a2.kind == ProductTypeEnum.Asset then
        a1(initiatePurchase(a2.id, Enum.InfoType.Asset, a2.equipIfPurchased, a2.isRobloxPurchase, a2.idempotencyKey, nil, a2.collectibleItemId, a2.collectibleItemInstanceId, a2.collectibleProductId, a2.expectedPrice, nil, a4))
        return
    end

    if a2.kind == ProductTypeEnum.Gamepass then
        a1(initiatePurchase(a2.id, Enum.InfoType.GamePass, nil, nil, nil, nil, nil, nil, nil, nil, nil, a4))
        return
    end

    if a2.kind == ProductTypeEnum.Product then
        a1(initiatePurchase(a2.id, Enum.InfoType.Product, a2.equipIfPurchased, nil, nil, nil, nil, nil, nil, nil, nil, a4))
        return
    end

    if a2.kind == ProductTypeEnum.Bundle then
        a1(initiateBundlePurchase(a2.id, a2.idempotencyKey, nil, a2.collectibleItemId, a2.collectibleItemInstanceId, a2.collectibleProductId, a2.expectedPrice, a4))
        return
    end

    if a2.kind == ProductTypeEnum.Experience then
        a1(
            initiatePurchase(
                a2.universeId,
                ProductTypeEnum.Experience,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                {name = a2.experienceName, imageUrl = a2.experienceIconUrl},
                a4
            )
        )
        return
    end

    if a2.kind == ProductTypeEnum.Look then
        a1(
            initiatePurchase(
                a2.id,
                ProductTypeEnum.Look,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                if not FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell then
                    {expectedPrice = a2.expectedPrice}
                else
                    {
                        excludedAssetIds = a2.excludedAssetIds,
                        excludedBundleIds = a2.excludedBundleIds,
                        timedOptions = a2.timedOptions,
                    },
                a4
            )
        )
        return
    end

    if FFlagAXMISWithBlackbird and a2.kind == ProductTypeEnum.RobuxUpsell then
        a1(initiatePurchase(a2.id, ProductTypeEnum.RobuxUpsell, nil, nil, nil, nil, nil, nil, nil, nil, nil, false))
        return
    end

    if a2.kind == ProductTypeEnum.DeveloperSubscription then
        a1(
            initiatePurchase(
                a2.subscriptionId,
                ProductTypeEnum.DeveloperSubscription,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                nil,
                a2.expectedPrice,
                {
                    expectedPrice = a2.expectedPrice,
                    name = a2.name,
                    iconImageAssetId = a2.iconImageAssetId,
                    displayPrice = a2.displayPrice,
                },
                a4
            )
        )
        return
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a2.kind == ProductTypeEnum.VIPServer then
        a1(initiatePurchase(a2.universeId, ProductTypeEnum.VIPServer, nil, nil, nil, nil, nil, nil, nil, nil, nil, a4))
    end
end