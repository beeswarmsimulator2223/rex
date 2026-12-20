-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedLookType
-- Decompile time: 1.13 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.UnifiedEventEnums)

local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)

return function(a1)
    -- Line: 12
    -- upvalues: UnifiedEventLogEnums (val), UnifiedEventLoggingUtils (val)
    -- types: a1: string?
    if a1 == nil then
        return nil
    end

    return UnifiedEventLogEnums.MarketplaceLookType[UnifiedEventLoggingUtils.formatLookTypeAttribute(a1)]
end