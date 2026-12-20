-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.initiateShopItemPurchase
-- Decompile time: 4.42 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local PurchasePrompt = require(Parent.PurchasePrompt)
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local SharedFlags = require(Parent.SharedFlags)
local getShopPurchasePayload = require(InExperienceShop.Utils.getShopPurchasePayload)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)
local EngineFeatureEnablePurchasePayload = SharedFlags.EngineFeatureEnablePurchasePayload
local FFlagSkipBuyDelayForExperienceShop = SharedFlags.FFlagSkipBuyDelayForExperienceShop

require(InExperienceShop.Types)

return function(a1, a2, a3, a4, a5)
    -- Line: 37
    -- upvalues: FFlagEnableNotificationsBuyModalSurface (val), PurchasePromptLite (val)
    -- upvalues: EngineFeatureEnablePurchasePayload (val), getShopPurchasePayload (val)
    -- upvalues: FFlagCategoryLoggingInShopPurchase (val), PurchasePrompt (val), InExperienceShop (val)
    -- upvalues: FFlagSkipBuyDelayForExperienceShop (val)
    -- types: a1: string, a3: string?
    if tonumber(a1) == nil then
        return
    end

    local v1 = nil

    if not FFlagEnableNotificationsBuyModalSurface then
        if FFlagEnableNotificationsBuyModalSurface
            and a5 == PurchasePromptLite.Enums.ProductPurchaseSurface.Tooltip then
            v1 = "tooltip"
        end
    elseif a5 == PurchasePromptLite.Enums.ProductPurchaseSurface.TopBarChip then
        v1 = "topBarChip"
    elseif FFlagEnableNotificationsBuyModalSurface
        and a5 == PurchasePromptLite.Enums.ProductPurchaseSurface.Tooltip then
        v1 = "tooltip"
    end

    local v2 = if not EngineFeatureEnablePurchasePayload then
        nil
    else
        getShopPurchasePayload(if not FFlagCategoryLoggingInShopPurchase then nil else a4, v1)
    local initiatePurchaseForProductPayload = PurchasePrompt.initiatePurchaseForProductPayload
    local v3 = nil

    if not FFlagEnableNotificationsBuyModalSurface then
        if a3 ~= nil then
            v3 = require(InExperienceShop.Analytics.getShopPurchaseAnalyticsSurface)(a3)
        end
    elseif a5 ~= nil then
        v3 = a5
    elseif a3 ~= nil then
        v3 = require(InExperienceShop.Analytics.getShopPurchaseAnalyticsSurface)(a3)
    end

    if v3 ~= nil then
        local u61 = {surface = v3}

        function initiatePurchaseForProductPayload(a1) -- Line: 84; upvalues: PurchasePrompt (upval), u61 (val)
            PurchasePrompt.initiatePurchaseForProductPayload(a1, u61)
        end
    end

    if a2 == "GamePass" then
        initiatePurchaseForProductPayload({
            kind = "Gamepass",
            id = a1,
            purchasePayload = v2,
            isFromInExperienceShop = if not FFlagSkipBuyDelayForExperienceShop then nil else true,
        })
        return
    end

    if a2 == "Product" then
        initiatePurchaseForProductPayload({
            kind = "Product",
            equipIfPurchased = false,
            id = a1,
            purchasePayload = v2,
            isFromInExperienceShop = if not FFlagSkipBuyDelayForExperienceShop then nil else true,
        })
    end
end