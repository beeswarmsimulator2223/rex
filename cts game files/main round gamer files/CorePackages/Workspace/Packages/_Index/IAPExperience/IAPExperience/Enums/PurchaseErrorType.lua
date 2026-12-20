-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Enums.PurchaseErrorType
-- Decompile time: 0.75 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Unknown = "Unknown",
    AlreadyOwn = "AlreadyOwn",
    FailedGrant = "FailedGrant",
    FailedGrantUnknown = "FailedGrantUnknown",
    Limited = "Limited",
    NotEnoughRobux = "NotEnoughRobux",
    NotEnoughRobuxInApp = "NotEnoughRobuxInApp",
    NotForSale = "NotForSale",
    NotForSaleExperience = "NotForSaleExperience",
    PremiumOnly = "PremiumOnly",
    ThirdPartyDisabled = "ThirdPartyDisabled",
    Under13 = "Under13",
    PremiumPlatformUnavailable = "PremiumPlatformUnavailable",
    AlreadyPremium = "AlreadyPremium",
    PurchaseLimit = "PurchaseLimit",
    ParentalLimit = "ParentalLimit",
    AlreadySubscribed = "AlreadySubscribed",
    SubscriptionNotForSale = "SubscriptionNotForSale",
    SubscriptionExceededUserSpendLimit = "SubscriptionExceededUserSpendLimit",
    SubscriptionUnsupportedLocale = "SubscriptionUnsupportedLocale",
    RestrictedUser = "RestrictedUser",
    SubscriptionPurchasePlatformNotSupported = "SubscriptionPurchasePlatformNotSupported",
    SubscriptionInvalidSaleLocation = "SubscriptionInvalidSaleLocation",
    VpcRequired = "VpcRequired",
    FailedRobuxPurchase = "FailedRobuxPurchase",
    ExceedParentalSpendLimit = "ExceedParentalSpendLimit",
    EconomicRestriction = "EconomicRestriction",
}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2