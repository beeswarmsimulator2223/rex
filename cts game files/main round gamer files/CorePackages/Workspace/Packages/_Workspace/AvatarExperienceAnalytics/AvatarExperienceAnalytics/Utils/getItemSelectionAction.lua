-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getItemSelectionAction
-- Decompile time: 0.76 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local MarketplaceUnifiedAction = require(AvatarExperienceAnalytics.UnifiedEventLogEnums).MarketplaceUnifiedAction

return function(a1) -- Line: 6; upvalues: MarketplaceUnifiedAction (val); types: a1: boolean
    if a1 then
        return MarketplaceUnifiedAction.ITEM_DESELECTED
    end

    return MarketplaceUnifiedAction.ITEM_SELECTED
end