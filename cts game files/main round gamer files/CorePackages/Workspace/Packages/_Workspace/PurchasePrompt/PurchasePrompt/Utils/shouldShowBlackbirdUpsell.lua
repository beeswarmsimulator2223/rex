-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.shouldShowBlackbirdUpsell
-- Decompile time: 8.01 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local IAPExperience = require(Parent.IAPExperience)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local DiscountType = IAPExperience.DiscountType
local isRequestTypeHiddenFromBlackbirdUpsell = require(script.Parent.Parent.Utils.BlackbirdUpsellRequestTypeGating).isRequestTypeHiddenFromBlackbirdUpsell
local BlackbirdUpsellImpressionTracker = require(script.Parent.BlackbirdUpsellImpressionTracker)
local SharedFlags = require(Parent.SharedFlags)

require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateResaleAndTimedOption)

local FFlagBlackbirdUpsellGateTimedOption = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateTimedOption)
local FFlagBlackbirdUpsellGateResale = require(PurchasePrompt.Flags.FFlagBlackbirdUpsellGateResale)
local FFlagEnableBlackbirdUpsellImpressionGating = SharedFlags.FFlagEnableBlackbirdUpsellImpressionGating
local FFlagBlackbirdUpsellGateResalePurchaseType = SharedFlags.FFlagBlackbirdUpsellGateResalePurchaseType
local FFlagEnableRobuxUpsellPlusButtonExperiment = IAPExperience.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMaxPriceForDiscountInclusive

return function(a1, a2, a3, a4, a5)
    -- Line: 28
    -- upvalues: FFlagBlackbirdUpsellGateTimedOption (val), FFlagBlackbirdUpsellGateResalePurchaseType (val)
    -- upvalues: FFlagBlackbirdUpsellGateResale (val), getAppFeaturePolicies (val)
    -- upvalues: isRequestTypeHiddenFromBlackbirdUpsell (val), FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val), DiscountType (val)
    -- upvalues: FFlagEnableRobuxUpsellPlusButtonExperiment (val), FFlagEnableBlackbirdUpsellImpressionGating (val)
    -- upvalues: BlackbirdUpsellImpressionTracker (val)
    -- types: a3: boolean, a5: boolean?
    local discounts

    if a3 then
        return false
    end

    if FFlagBlackbirdUpsellGateTimedOption and a4 then
        local timedOptionDays = a4.timedOptionDays

        if timedOptionDays and timedOptionDays ~= 0 then
            return false
        end
    end

    if FFlagBlackbirdUpsellGateResalePurchaseType and a4 and a4.isPurchaseFromResale == true then
        return false
    end

    if FFlagBlackbirdUpsellGateResale and a4 then
        local collectibleItemInstanceId = a4.collectibleItemInstanceId

        if collectibleItemInstanceId and collectibleItemInstanceId ~= "" then
            return false
        end
    end

    if getAppFeaturePolicies().getDisableBlackbirdEntrypoints() then
        return false
    end

    if a2 and isRequestTypeHiddenFromBlackbirdUpsell(a2) then
        return false
    end

    if not a1 then
        if a1 then
            discounts = a1.discounts

            if discounts then
                for k, n in discounts do
                    if n.type ~= DiscountType.BlackbirdSubscription
                        and n.type ~= DiscountType.RobloxPlusSubscription then
                        continue
                    end

                    return false
                end
            end
        end

        if (not FFlagEnableRobuxUpsellPlusButtonExperiment or not a5)
            and FFlagEnableBlackbirdUpsellImpressionGating
            and BlackbirdUpsellImpressionTracker.hasReachedMaxImpressions() then
            return false
        end

        return true
    end

    local basePriceInRobux = a1.basePriceInRobux

    if basePriceInRobux <= FIntBlackbirdUpsellMinPriceForDiscountInclusive then
        return false
    end

    if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0
        and FIntBlackbirdUpsellMaxPriceForDiscountInclusive <= basePriceInRobux then
        return false
    end

    if a1 then
        discounts = a1.discounts

        if discounts then
            for i, j in discounts do
                if j.type ~= DiscountType.BlackbirdSubscription
                    and j.type ~= DiscountType.RobloxPlusSubscription then
                    continue
                end

                return false
            end
        end
    end

    if (not FFlagEnableRobuxUpsellPlusButtonExperiment or not a5)
        and FFlagEnableBlackbirdUpsellImpressionGating
        and BlackbirdUpsellImpressionTracker.hasReachedMaxImpressions() then
        return false
    end

    return true
end