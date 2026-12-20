-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getMarketplaceUnifiedBundleType
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local BundleTypeIdStrings = require(Parent.AvatarExperienceModel).Constants.BundleTypeIdStrings
local UnifiedEventEnums = require(Parent.UnifiedEventEnums)

return function(a1) -- Line: 12; upvalues: UnifiedEventEnums (val), BundleTypeIdStrings (val); types: a1: string?
    if a1 == nil then
        return nil
    end

    return UnifiedEventEnums.toMarketplaceBundleType(tonumber(a1) or tonumber(BundleTypeIdStrings[a1]))
end