-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.canUploadBundlesAsync
-- Decompile time: 1.72 ms

local HttpService = game:GetService("HttpService")
local UGCValidation = script:FindFirstAncestor("UGCValidation")
local APIUtil = require(UGCValidation.util.APIUtil)
local u14 = {
    [0] = "Unknown",
    "InvalidTargetType",
    "FailedToFetchPublishingFee",
    "ServiceUnavailable",
    "InvalidArgument",
    "NotFound",
    "FailedToGetCollectibleItemId",
    "FailedToGetCommissionRates",
    "NullParameterRequest",
    "PublishLimitExceeded",
    "AssetIsPendingValidation",
    "AssetContainsInvalidContent",
    "UserDoesNotHavePermissionsForGroupAsset",
    "AssetTypeCannotBeReleased",
    "AssetIsPendingReview",
    "AssetIsModerated",
    "ItemIsReleased",
    "UserDoesNotHavePermissionToRelease",
    "UserDoesNotOwnTheItem",
    "ItemPriceTooLow",
    "ItemPriceTooHigh",
    "InvalidAssetId",
    "InvalidAgent",
    "NoExperiencesListed",
    "NameIsModerated",
    "DescriptionIsModerated",
    "TextIsModerated",
    "FailedToFilterText",
    "AssetAlreadyReleasedAsUnlimited",
    "AssetInDelayedRelease",
    "InvalidIdempotencyToken",
    "InvalidAgreedPublishingFee",
    "GatewayCouldNotPublishItem",
    "GroupAssetNotSupported",
    "CouldNotFindInitialUserAsset",
    "InvalidQuantity",
    "SaleLocationCurrentlyNotSupported",
    "InvalidCollectibleItemId",
    "FailedToGetCollectibleItemInformation",
    "GroupItemsNotSupported",
    "FailedToUpdateCollectibleItem",
    "PublishQuotaUnavailable",
    "FailedToFetchMarketplaceFee",
    "QuantityLimitCurrentlyNotSupported",
    "InvalidQuantityLimit",
    "ExactCopyOfAssetHasBeenPublished",
    "ItemIsInBundle",
    "ResaleRestrictionCurrentlyNotSupported",
    "InvalidResaleRestriction",
    "FailedToUpdateCollectibleDescription",
    "InvalidBundleId",
    "BundleTypeCannotBeReleased",
    "BundleIsModerated",
    "BundleAlreadyReleasedAsUnlimited",
    "BundlesGatewayUnexpectedErrorCode",
    "CissUnexpectedException",
    "PublishingGatewayUnexpectedException",
    "NonLimitedPublishingNotSupported",
    "InvalidPublishingType",
    "InvalidPriceOffset",
    "InvalidMinimumPrice",
    "InvalidSaleStatus",
    "InvalidPriceConfiguration",
    "FailedToGetPriceConfiguration",
    "CannotBeFree",
    "UnexpectedPlaceIds",
    "MissingAuthenticatedUser",
    "InvalidCreatorType",
    "PermissionProviderNotEnabled",
    "InvalidGroupId",
    "InsufficientRobux",
    "ItemNotFound",
    "ItemIsModerated",
    "ItemModerationUnknown",
    "InvalidItemType",
    [101] = "CalendarQuotaExceeded",
    [102] = "CalendarQuotaUnavailable",
    [103] = "PublishingGatewayMissingReason",
    [104] = "PublishingGatewayUnexpectedReason",
    [105] = "PublishingGatewayUnexpectedAccessStatus",
    [106] = "MissingIdVerification",
    [107] = "CreationAccessBlocked",
    [108] = "MissingPremiumSubscriptionTier",
    [109] = "GroupOwnerMissingPremiumSubscriptionTier",
    [110] = "MissingCicRoleset",
}

return function(a1) -- Line: 193; upvalues: APIUtil (val), HttpService (val), u14 (val); types: a1: number?
    local v1, v2 = APIUtil.requestAndRetryGet((("https://itemconfiguration.%*/v1/collectibles/check-item-upload-access?targetType=1&groupId=%*"):format(APIUtil.getBaseDomain(), a1 or "")))

    if not v1 then
        return {type = "error", message = v2}
    end

    local v3 = HttpService:JSONDecode(v2)

    if v3.isAllowed then
        return {type = "allowed"}
    end

    assert(v3.isAllowed == false, "Luau")

    local v4 = {type = "notAllowed"}
    local deniedReason = u14[v3.deniedReason] or v3.deniedReason
    v4.denyReason = deniedReason

    return v4
end