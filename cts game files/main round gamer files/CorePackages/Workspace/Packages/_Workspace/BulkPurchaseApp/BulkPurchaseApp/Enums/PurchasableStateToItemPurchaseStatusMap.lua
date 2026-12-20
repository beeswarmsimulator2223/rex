-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Enums.PurchasableStateToItemPurchaseStatusMap
-- Decompile time: 0.44 ms

local PurchasableStateEnum = require(script.Parent.PurchasableStateEnum)
local v1 = {}
v1[PurchasableStateEnum.Unknown] = Enum.MarketplaceItemPurchaseStatus.SystemError
v1[PurchasableStateEnum.AlreadyOwned] = Enum.MarketplaceItemPurchaseStatus.AlreadyOwned
v1[PurchasableStateEnum.QuantityLimitExceeded] = Enum.MarketplaceItemPurchaseStatus.QuantityLimitExceeded
v1[PurchasableStateEnum.NotForSale] = Enum.MarketplaceItemPurchaseStatus.NotForSale
v1[PurchasableStateEnum.SoldOut] = Enum.MarketplaceItemPurchaseStatus.NotForSale

return v1