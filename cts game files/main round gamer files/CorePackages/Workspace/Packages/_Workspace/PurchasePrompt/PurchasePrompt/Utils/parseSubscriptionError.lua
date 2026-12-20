-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.parseSubscriptionError
-- Decompile time: 1.78 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local isErrorReasonPrefixWithEconomicRestrictions = (require(Parent.IAPExperience)).Utility.isErrorReasonPrefixWithEconomicRestrictions

return function(a1) -- Line: 8; upvalues: PurchaseError (val), isErrorReasonPrefixWithEconomicRestrictions (val)
    if a1 == "UserHasSpendLimitSet" then
        return PurchaseError.SubscriptionExceededUserSpendLimit
    end

    if a1 == "UnsupportedLocale" then
        return PurchaseError.SubscriptionUnsupportedLocale
    end

    if a1 == "RestrictedUser" then
        return PurchaseError.RestrictedUser
    end

    if a1 == "PurchasePlatformNotSupported" then
        return PurchaseError.SubscriptionPurchasePlatformNotSupported
    end

    if a1 == "InvalidSaleLocation" then
        return PurchaseError.SubscriptionInvalidSaleLocation
    end

    if a1 == "UserAlreadySubscribed" then
        return PurchaseError.AlreadySubscribed
    end

    if a1 == "ProductNotForSale" then
        return PurchaseError.SubscriptionNotForSale
    end

    if a1 == "VpcRequired" then
        return PurchaseError.VpcRequired
    end

    if a1 == "ExceedParentalSpendLimit" then
        return PurchaseError.ExceedParentalSpendLimit
    end

    if isErrorReasonPrefixWithEconomicRestrictions(a1) then
        return a1
    end

    return PurchaseError.UnknownFailure
end