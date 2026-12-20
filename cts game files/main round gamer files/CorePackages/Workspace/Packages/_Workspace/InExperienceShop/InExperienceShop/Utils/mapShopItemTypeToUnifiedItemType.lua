-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.mapShopItemTypeToUnifiedItemType
-- Decompile time: 0.95 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent

require(InExperienceShop.Types)
require(Parent.UnifiedEventEnums)

return function(a1) -- Line: 9; upvalues: Parent (val)
    local MarketplaceUnifiedItemType = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedItemType

    if a1 == "GamePass" then
        return MarketplaceUnifiedItemType.GAME_PASS
    end

    if a1 == "Product" then
        return MarketplaceUnifiedItemType.DEVELOPER_PRODUCT
    end

    if a1 == "Robux" then
        return MarketplaceUnifiedItemType.ROBUX
    end

    return nil
end