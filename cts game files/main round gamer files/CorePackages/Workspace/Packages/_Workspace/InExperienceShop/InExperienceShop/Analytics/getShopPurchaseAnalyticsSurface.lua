-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.getShopPurchaseAnalyticsSurface
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local Constants = require(script.Parent.Constants)

return function(a1) -- Line: 11; upvalues: Constants (val), ProductPurchaseSurface (val); types: a1: string
    if a1 == Constants.ShopPageType.Home then
        return ProductPurchaseSurface.InExperienceShopHome
    end

    if a1 == Constants.ShopPageType.Search then
        return ProductPurchaseSurface.InExperienceShopSearch
    end

    return ProductPurchaseSurface.InExperienceShopDetails
end