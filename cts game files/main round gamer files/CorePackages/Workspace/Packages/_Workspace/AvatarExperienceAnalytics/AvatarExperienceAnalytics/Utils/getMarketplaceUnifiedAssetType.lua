-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedAssetType
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local UnifiedEventEnums = require(Parent.UnifiedEventEnums)

return function(a1) -- Line: 10; upvalues: UnifiedEventEnums (val)
    if a1 == nil then
        return nil
    end

    return UnifiedEventEnums.toAssetType((tonumber(a1)))
end