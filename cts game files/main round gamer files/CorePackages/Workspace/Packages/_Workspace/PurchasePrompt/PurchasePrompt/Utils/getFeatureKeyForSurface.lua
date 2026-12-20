-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getFeatureKeyForSurface
-- Decompile time: 3.75 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local FFlagEnforceRobloxShopForAllSurfaces = require(PurchasePrompt.Flags.FFlagEnforceRobloxShopForAllSurfaces)
local u15 = {
    ProductPurchaseSurface.InExperienceShopHome,
    ProductPurchaseSurface.InExperienceShopSearch,
    ProductPurchaseSurface.InExperienceShopDetails,
}

return function(a1) -- Line: 20; upvalues: FFlagEnforceRobloxShopForAllSurfaces (val), u15 (val)
    if FFlagEnforceRobloxShopForAllSurfaces then
        return "ROBLOX_SHOP"
    end

    if a1 ~= nil and table.find(u15, a1) ~= nil then
        return "ROBLOX_SHOP"
    end

    return "DEVELOPER_SHOP"
end