-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Enums.ItemStatusToErrorCodeMap
-- Decompile time: 0.71 ms

local ErrorCodeEnum = require(script.Parent.ErrorCodeEnum)
local v1 = {}
v1[Enum.MarketplaceItemPurchaseStatus.NotForSale] = ErrorCodeEnum.NotForSale
v1[Enum.MarketplaceItemPurchaseStatus.PriceMismatch] = ErrorCodeEnum.PriceMismatch
v1[Enum.MarketplaceItemPurchaseStatus.SoldOut] = ErrorCodeEnum.SoldOut
v1[Enum.MarketplaceItemPurchaseStatus.InsufficientRobux] = ErrorCodeEnum.InsufficientRobux
v1[Enum.MarketplaceItemPurchaseStatus.QuotaExceeded] = ErrorCodeEnum.QuotaExceeded
v1[Enum.MarketplaceItemPurchaseStatus.NotAvailableForPurchaser] = ErrorCodeEnum.NotAvailableForPurchaser
v1[Enum.MarketplaceItemPurchaseStatus.AlreadyOwned] = ErrorCodeEnum.AlreadyOwned
v1[Enum.MarketplaceItemPurchaseStatus.PurchaserIsSeller] = ErrorCodeEnum.PurchaserIsSeller
v1[Enum.MarketplaceItemPurchaseStatus.QuantityLimitExceeded] = ErrorCodeEnum.QuantityLimitExceeded
v1[Enum.MarketplaceItemPurchaseStatus.InsufficientMembership] = ErrorCodeEnum.InsufficientMembership
v1[Enum.MarketplaceItemPurchaseStatus.Success] = ErrorCodeEnum.Generic
v1[Enum.MarketplaceItemPurchaseStatus.SystemError] = ErrorCodeEnum.Generic
v1[Enum.MarketplaceItemPurchaseStatus.PlaceInvalid] = ErrorCodeEnum.PlaceInvalid

return v1