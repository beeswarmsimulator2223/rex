-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.getShopUnifiedLoggingSurface
-- Decompile time: 0.88 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local Constants = require(script.Parent.Constants)

require(Parent.UnifiedEventEnums)

return function(a1) -- Line: 14; upvalues: Constants (val), UnifiedLoggingSurface (val); types: a1: string?
    if a1 == Constants.ShopPageType.Home then
        return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_HOME
    end

    if a1 == Constants.ShopPageType.Search then
        return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_SEARCH
    end

    return UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_DETAILS
end