-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedItemType
-- Decompile time: 1.20 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.AvatarExperienceModel)
require(Parent.UnifiedEventEnums)

local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)

return function(a1) -- Line: 14; upvalues: UnifiedEventLogEnums (val)
    if a1 == "Look" then
        return UnifiedEventLogEnums.MarketplaceUnifiedItemType.LOOK
    end

    if a1 == "Asset" then
        return UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET
    end

    if a1 == "Bundle" then
        return UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE
    end

    return nil
end