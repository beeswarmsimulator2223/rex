-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.lineItemToStatus
-- Decompile time: 0.66 ms

local u0 = {
    INSUFFICIENT_ROBUX = Enum.MarketplaceItemPurchaseStatus.InsufficientRobux,
    QUOTA_EXCEEDED = Enum.MarketplaceItemPurchaseStatus.QuotaExceeded,
    NOT_FOR_SALE = Enum.MarketplaceItemPurchaseStatus.NotForSale,
    NOT_AVAILABLE_FOR_PURCHASER = Enum.MarketplaceItemPurchaseStatus.NotAvailableForPurchaser,
    PRICE_MISMATCH = Enum.MarketplaceItemPurchaseStatus.PriceMismatch,
    SOLD_OUT = Enum.MarketplaceItemPurchaseStatus.SoldOut,
    PURCHASER_IS_SELLER = Enum.MarketplaceItemPurchaseStatus.PurchaserIsSeller,
    QUANTITY_LIMIT_EXCEEDED = Enum.MarketplaceItemPurchaseStatus.QuantityLimitExceeded,
    ALREADY_OWNED = Enum.MarketplaceItemPurchaseStatus.AlreadyOwned,
    INSUFFICIENT_MEMBERSHIP = Enum.MarketplaceItemPurchaseStatus.InsufficientMembership,
    PURCHASE_PLACE_INVALID = Enum.MarketplaceItemPurchaseStatus.PlaceInvalid,
}
return function(a1) -- Line: 20; upvalues: u0 (val); types: a1: table
    local v1 = u0[a1.errorReason]

    if a1.status == "SUCCEEDED" then
        return Enum.MarketplaceItemPurchaseStatus.Success
    end

    if v1 then
        return v1
    end

    return Enum.MarketplaceItemPurchaseStatus.SystemError
end