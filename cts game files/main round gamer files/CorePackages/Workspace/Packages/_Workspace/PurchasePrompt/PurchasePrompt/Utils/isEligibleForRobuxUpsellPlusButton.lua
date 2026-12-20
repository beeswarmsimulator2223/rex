-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.isEligibleForRobuxUpsellPlusButton
-- Decompile time: 3.54 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local IAPExperience = require(Parent.IAPExperience)

require(Parent.RobloxSubscriptionPurchaseApp)

local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local FFlagEnableRobuxUpsellPlusButtonExperiment = IAPExperience.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment
local getBlackbirdUpsellBannerProductInfo = require(script.Parent.getBlackbirdUpsellBannerProductInfo)
local shouldShowBlackbirdUpsell = require(script.Parent.shouldShowBlackbirdUpsell)
local u28 = {
    [ProductTypeEnum.Asset] = true,
    [ProductTypeEnum.Bundle] = true,
    [ProductTypeEnum.Gamepass] = true,
    [ProductTypeEnum.Product] = true,
    [ProductTypeEnum.Look] = true,
}

return function(a1, a2, a3, a4, a5)
    -- Line: 27
    -- upvalues: getBlackbirdUpsellBannerProductInfo (val), u28 (val), FFlagEnableRobuxUpsellPlusButtonExperiment (val)
    -- upvalues: shouldShowBlackbirdUpsell (val)
    -- types: a1: boolean?, a3: table?
    if not a1 then
        return false
    end

    if type(a2) == "table" and #a2 ~= 0 then
        local v1 = getBlackbirdUpsellBannerProductInfo(a2)

        if v1 ~= nil and type(v1.initialDiscountPercentage) == "number" then
            if type(a4) == "table" and type(a4.basePriceInRobux) == "number" then
                if type(a3) ~= "table" then
                    return false
                end

                local kind = a3.kind

                if type(kind) == "string" and u28[kind] then
                    if not shouldShowBlackbirdUpsell(a4, a5, false, a3, if not FFlagEnableRobuxUpsellPlusButtonExperiment then nil else true) then
                        return false
                    end

                    return true
                end

                return false
            end

            return false
        end

        return false
    end

    return false
end